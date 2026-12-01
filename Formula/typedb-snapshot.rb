# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "2a75caa1121a7b00a6d097401df80af5796fea04"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/2a75caa1121a7b00a6d097401df80af5796fea04/typedb-all-mac-arm64-2a75caa1121a7b00a6d097401df80af5796fea04.zip"
    sha256 "9c063e5695323e66981114e4f14b9b1101c8e280ff8a8514833a8b2341b89f63"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/2a75caa1121a7b00a6d097401df80af5796fea04/typedb-all-mac-x86_64-2a75caa1121a7b00a6d097401df80af5796fea04.zip"
    sha256 "0628f6f59f9a4cb5035adebfebe59666d25ee29c35640e52436e0e885da9836a"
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
