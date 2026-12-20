cask "openfoam" do
  version "2.3.1"
  sha256 "1beed9c45049f9c2850ece57dee32a36f9cb575c110a3cee5f26128472b24808"

  url "https://github.com/gerlero/openfoam-app/releases/download/v#{version}/openfoam2612-app.zip"
  name "OpenFOAM"
  desc "Open-source toolbox for Computational Fluid Dynamics (CFD)"
  homepage "https://github.com/gerlero/openfoam-app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "gerlero/openfoam/openfoam@2612"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "OpenFOAM-v2612.app"
  binary "#{appdir}/OpenFOAM-v2612.app/Contents/Resources/etc/openfoam", target: "openfoam2612"
  binary "#{appdir}/OpenFOAM-v2612.app/Contents/Resources/etc/openfoam", target: "openfoam"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-rd", "com.apple.quarantine", "{{appdir}}/OpenFOAM-v2612.app"]
  end

  uninstall script: {
    executable:   "#{staged_path}/OpenFOAM-2612.app/Contents/Resources/volume",
    args:         ["eject"],
    must_succeed: false,
  }
end
