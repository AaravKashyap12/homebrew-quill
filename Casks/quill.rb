cask "quill" do
  version "0.4.12"
  sha256 "f6cef89e3c13b3ea108c7e553095cef301a00055bd206a468cda069d43ba689a"

  url "https://github.com/AaravKashyap12/quill/releases/download/v#{version}/Quill-macos-universal.dmg"
  name "Quill"
  desc "Local-first voice dictation with optional speech refinement"
  homepage "https://quilldictate.site/"

  auto_updates true
  depends_on macos: :monterey

  app "Quill.app"

  caveats <<~EOS
    Quill is currently ad-hoc signed, not Apple-notarized.
    Published Mac builds remain an unsupported engineering preview.
    If macOS blocks a trusted download, follow Apple's per-app instructions for your macOS version:
      https://support.apple.com/en-us/102445
    Do not disable Gatekeeper.
    Quill needs Microphone access to record and Accessibility access to insert text.
    Homebrew does not grant these permissions or change macOS security settings.
  EOS
end
