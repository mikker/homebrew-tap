cask "superego" do
  version "0.18.0"
  sha256 "e4049eb2bb887aaa4c42812a3daf4270c97c22be9893a9be514bd97ef8725d66"

  platform = if version == "0.18.0"
    "arm64"
  else
    "mac-arm64"
  end
  url "https://github.com/githubnext/superego/releases/download/v#{version}/Superego-#{version}-#{platform}.zip"
  name "Superego"
  desc "Workspace for coding agents"
  homepage "https://githubnext.github.io/superego/"

  livecheck do
    url "https://github.com/githubnext/superego/releases/latest"
    regex(%r{/releases/tag/v(\d+(?:\.\d+)+)$}i)
    strategy :header_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Superego.app"
end
