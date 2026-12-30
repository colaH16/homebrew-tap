cask "obs-dock-group@dev" do
  version "0.1.0,3"
  sha256 "4242a69dc126c5f61683ff68f2887a96eabb9c322ee122abe9c6973029f1abb3"

  url "https://github.com/colaH16/obs-dock-group/releases/download/v#{version.csv.first}-dev.#{version.csv.second}/obs-dock-group-#{version.csv.first}-#{version.csv.second}-arm64.zip"
  name "OBS Dock Group"
  desc "Group OBS docks in one independent window"
  homepage "https://github.com/colaH16/obs-dock-group"

  conflicts_with cask: "obs-dock-group"
  depends_on arch: :arm64

  plugin = "OBSDockWindow.plugin"
  target = Pathname(Dir.home)/"Library/Application Support/obs-studio/plugins"/plugin

  # Installed removals are replayed from JSON. All executable paths and
  # versions are resolved from the current step, never from a shell string.
  lifecycle = <<~'RUBY'
    require "json"
    require "open3"
    require "pathname"
    require "digest"

    action, stage, target = ARGV
    stage = Pathname(stage)
    target = Pathname(target)
    root = stage.dirname
    version = stage.basename.to_s
    receipt = root/".metadata/INSTALL_RECEIPT.json"
    abort "Invalid stage." if stage.symlink? || !version.match?(/\A\d+\.\d+\.\d+,\d+\z/)

    def verify(bundle, executable, identifier, expected)
      file = bundle/"Contents/MacOS"/executable
      if [bundle, bundle/"Contents", file.dirname, file].any?(&:symlink?) || !file.file? || !file.executable?
        abort "Invalid bundle path or permissions."
      end
      short, build = expected.split(",")
      abort "Invalid build." unless expected.match?(/\A\d+\.\d+\.\d+,\d+\z/)
      req = %(=identifier "#{identifier}" and anchor apple generic and certificate leaf[subject.OU] = "VV2W9U5XT3")
      req << %( and info[CFBundleShortVersionString] = "#{short}" and info[CFBundleVersion] = "#{build}")
      abort "Invalid OBS Dock Group signature or version." unless system("/usr/bin/codesign", "--verify",
                                                                       "--strict", "-R", req, bundle.to_s)
      file.to_s
    end

    def check_plugin(bundle, expected)
      verify(bundle, "OBSDockWindow", "app.cola16.obs-dock-window", expected)
    end

    def helper(stage, version)
      verify(stage/"OBSDockGroupUpgrade.app", "OBSDockGroupUpgrade", "app.cola16.obs-dock-group.upgrade", version)
    end

    def observe(executable, mode)
      out, status = Open3.capture2(executable, mode)
      abort "OBS guard failed." unless status.success?
      abort "Invalid OBS guard response." unless %w[off running].include?(out.strip)
      out.strip
    end

    # Only the matching live brew parent holds an exclusive lock. A stale
    # file, including one left after a crash or PID reuse, grants no authority.
    def context(path)
      return unless path.file? && !path.symlink? && path.stat.nlink == 1
      file = path.open(File::RDWR | File::NOFOLLOW)
      if file.stat.uid != Process.uid || file.flock(File::LOCK_EX | File::LOCK_NB)
        file.close
        return
      end
      file
    rescue Errno::ENOENT
      nil
    end

    metadata = root/".metadata"
    unless action == "install"
      records = metadata.glob(".odg-#{Process.ppid}-*").map { |path| context(path) }.compact
      abort "Ambiguous OBS Dock Group operation." if records.size > 1
      record = records.first
    end
    policy, previous, result, digest = record.readlines.map(&:chomp) if record
    case action
    when "remove"
      check_plugin(target, version)
      old = receipt.binread
      abort "Unverified Homebrew receipt." unless previous || JSON.parse(old).dig("source", "version") == version
      mode = policy == "guard" && !previous ? "guard" : "wait"
      result = observe(helper(stage, version), mode)
      if record && !previous
        record.puts version, result, Digest::SHA256.hexdigest(old)
        record.flush
      end
    when "install"
      vacant = target.directory? && target.children.empty?
      abort "Move the existing OBS Dock Group bundle aside first." if target.symlink? || (target.exist? && !vacant)
      check_plugin(stage/"OBSDockWindow.plugin", version)
      executable = helper(stage, version)
      # A matching receipt was saved by the removal guard before the swap.
      guarded = receipt.file? && metadata.glob(".odg-*").any? do |path|
        active = context(path)
        active && active.readlines.map(&:chomp)[3] == Digest::SHA256.hexdigest(receipt.binread)
      end
      unless guarded
        abort "Cannot confirm OBS is closed." unless observe(executable, "check") == "off"
      end
    when "finish"
      exit unless previous
      old = previous
      current = receipt.binread
      installed = JSON.parse(current).dig("source", "version")
      check_plugin(target, installed)
      if installed == old
        abort "Receipt changed." unless Digest::SHA256.hexdigest(current) == digest
        warn "OBS Dock Group: previous signed build and receipt restored. OBS will stay closed."
      elsif installed != version
        abort "Unexpected upgrade version."
      elsif result == "running" && policy != "headless"
        unless system(helper(stage, version), "reopen")
          warn "OBS Dock Group: upgraded, but could not reopen OBS."
        end
      end
    else
      abort "Invalid lifecycle action."
    end
  RUBY

  artifact plugin, target: target.to_s

  preflight_steps steps: [{
    type:           "run",
    command:        "/usr/bin/ruby",
    args:           ["--disable-gems", "-e", lifecycle, "install", "{{staged_path}}", target.to_s],
    writable_paths: [target.to_s],
  }]

  # Use a cancellable command for the potentially unbounded wait. Homebrew's
  # own quit directive retries, so only the verified helper requests a quit.
  uninstall early_script: {
    executable:   "/usr/bin/ruby",
    args:         ["--disable-gems", "-e", lifecycle, "remove", staged_path.to_s, target.to_s],
    sudo:         false,
    must_succeed: true,
  }

  # Steps run before Homebrew commits the receipt. Only a live upgrade can
  # schedule a receipt check. Never initiate a restart during cask evaluation.
  metadata = caskroom_path/".metadata"
  operation = %w[upgrade uninstall reinstall].include?(Homebrew.running_command)
  if operation && ARGV.exclude?("--dry-run") && !Thread.current[:odg_DEV] && metadata.directory?
    gui = User.current&.gui?
    passive = ARGV.include?("--no-quit") || Homebrew::EnvConfig.no_upgrade_quit_casks?
    policy = if !gui
      "headless"
    elsif passive
      "wait"
    else
      "guard"
    end
    stage = staged_path
    # The installed early_script runs as a direct child. No settings,
    # environment flags or restart requests persist across invocations.
    require "securerandom"

    path = metadata/".odg-#{Process.pid}-#{SecureRandom.hex(12)}"
    record = path.open("wx+", 0600)
    raise "Operation context in use." unless record.flock(File::LOCK_EX | File::LOCK_NB)

    record.puts policy
    record.flush
    Thread.current[:odg_DEV] = record
    upgrade = Homebrew.running_command == "upgrade"
    at_exit do
      if upgrade && record.stat.size > policy.size + 1
        args = ["--disable-gems", "-e", lifecycle, "finish", stage.to_s, target.to_s]
        unless system("/usr/bin/ruby", *args)
          warn "OBS Dock Group: cannot confirm installation or recovery. Verify before opening OBS."
        end
      end
    ensure
      path.unlink if path.exist? && File.identical?(record, path)
      record.close
    end
  end

  caveats <<~EOS
    Requires OBS Studio 33.1.0-beta1 with Qt 6.11.1 on Apple Silicon.
    Close OBS yourself for the first install or a channel change.
    An upgrade waits for idle OBS, requests quit once, and can reopen OBS by bundle ID.
    This may open a different copy and does not preserve custom launch arguments.
  EOS
end
