# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "b08dbc7a89f55e5a7fa57feaaa241442e995433f"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/b08dbc7a89f55e5a7fa57feaaa241442e995433f/typedb-all-mac-arm64-b08dbc7a89f55e5a7fa57feaaa241442e995433f.zip"
    sha256 "765cba67e011613e8776812908986494be3794acf1f56dd90e94526d72ef0931"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/b08dbc7a89f55e5a7fa57feaaa241442e995433f/typedb-all-mac-x86_64-b08dbc7a89f55e5a7fa57feaaa241442e995433f.zip"
    sha256 "68e01708c2b0e47138a855207737f38c83040913b5934e4ef8ec98c54fe4fffe"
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
