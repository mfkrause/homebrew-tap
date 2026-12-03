cask "consul" do
  version "2.2.1"

  on_arm do
    sha256 "77af45a43288677f608117b20211573fa95d5caf0c895e759ce3bdb8f5732998"

    url "https://getconsul.app/releases/Consul-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "80bdfd360eff3d598cf6d5022b02990982d46cc7ceef4d8fcb390a8430ed7322"

    url "https://getconsul.app/releases/Consul-#{version}-x86_64.dmg"
  end

  name "Consul"
  desc "Automatically converts files when their extension is changed"
  homepage "https://getconsul.app/"

  auto_updates true
  depends_on macos: :sonoma

  app "Consul.app"
end
