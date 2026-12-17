# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "8658dd9d0e4264c6e0fc5bf44982739afe1e79fb"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/8658dd9d0e4264c6e0fc5bf44982739afe1e79fb/typedb-all-mac-arm64-8658dd9d0e4264c6e0fc5bf44982739afe1e79fb.zip"
    sha256 "bb76c087ca835081c05a43f3ceb182ab528fdddb3e6a8393891c46e656494fdb"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/8658dd9d0e4264c6e0fc5bf44982739afe1e79fb/typedb-all-mac-x86_64-8658dd9d0e4264c6e0fc5bf44982739afe1e79fb.zip"
    sha256 "9f4f73efc3254169aa254c28d6a9bb32559a1554abeb2048e37e1ec158bb86cd"
  end

  license "MPL-2.0"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec / "typedb"
    mkdir_p var/"typedb/data"
    inreplace libexec/"server/config.yml", "data-directory: \"data\"", "data-directory: \"#{var}/typedb/data\""
    mkdir_p var/"typedb/logs"
    inreplace libexec/"server/config.yml", "directory: \"logs\"", "directory: \"#{var}/typedb/logs\""
  end

end
