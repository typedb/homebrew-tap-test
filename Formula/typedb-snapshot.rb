# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "97cee73d94bb69fc4bf3972d202d24cf3d7a4b03"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/97cee73d94bb69fc4bf3972d202d24cf3d7a4b03/typedb-all-mac-arm64-97cee73d94bb69fc4bf3972d202d24cf3d7a4b03.zip"
    sha256 "9b6cc10851f4ab70148683f63a44a6d08c0f0b1a2023bef06b3aec422534b5ff"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/97cee73d94bb69fc4bf3972d202d24cf3d7a4b03/typedb-all-mac-x86_64-97cee73d94bb69fc4bf3972d202d24cf3d7a4b03.zip"
    sha256 "55e820ab34d2f3ce7a550a05e14dc7939e11901b2663fc50917d3056f5ee4a09"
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
