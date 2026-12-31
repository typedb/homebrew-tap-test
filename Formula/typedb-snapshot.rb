# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "1c2e4b39f196ecb4bad000e0334237c8d9dee0c7"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/1c2e4b39f196ecb4bad000e0334237c8d9dee0c7/typedb-all-mac-arm64-1c2e4b39f196ecb4bad000e0334237c8d9dee0c7.zip"
    sha256 "eebed071a273d5447c8efeff24d7fa67e111df292f7b7d0c64b2d09d961f237c"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/1c2e4b39f196ecb4bad000e0334237c8d9dee0c7/typedb-all-mac-x86_64-1c2e4b39f196ecb4bad000e0334237c8d9dee0c7.zip"
    sha256 "30720c2fb5fb7b17c6a7d2f12f0f7b396a9218e522f308f2e2e76c95fd34e7f0"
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
