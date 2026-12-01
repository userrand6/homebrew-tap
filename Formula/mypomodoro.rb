class Mypomodoro < Formula
  desc "Lightweight macOS menu bar Pomodoro timer"
  homepage "https://github.com/userrand6/MyPomodoro"
  url "https://github.com/userrand6/MyPomodoro/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "aed2889c4564c9d774fc73c15eee8cb15934ff7bf90a5826036bca7b9c83dc49"
  license "MIT"

  depends_on :macos

  def install
    system "make", "app"
    bin.install ".build/release/mypomodoro"
    prefix.install "dist/MyPomodoro.app"
  end

  service do
    run [opt_bin/"mypomodoro"]
    keep_alive successful_exit: false
    process_type :interactive
  end

  def caveats
    <<~EOS
      To launch MyPomodoro in your menu bar right now:
        mypomodoro &

      Or run it as a login/background service with Homebrew:
        brew services start mypomodoro

      You can also open or link the macOS app bundle:
        ln -sf "#{opt_prefix}/MyPomodoro.app" /Applications/MyPomodoro.app
        open "#{opt_prefix}/MyPomodoro.app"
    EOS
  end

  test do
    assert_predicate bin/"mypomodoro", :executable?
    assert_path_exists prefix/"MyPomodoro.app/Contents/MacOS/mypomodoro"
    assert_path_exists prefix/"MyPomodoro.app/Contents/Info.plist"
  end
end
