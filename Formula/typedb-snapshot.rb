# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "7c5d424b1c01756600013368474cd075f68d1637"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/7c5d424b1c01756600013368474cd075f68d1637/typedb-all-mac-arm64-7c5d424b1c01756600013368474cd075f68d1637.zip"
    sha256 "601e6b4b42ce87190d23cc9dafb5de7f500af15e6477461e4c49f036292361cc"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/7c5d424b1c01756600013368474cd075f68d1637/typedb-all-mac-x86_64-7c5d424b1c01756600013368474cd075f68d1637.zip"
    sha256 "16f285126d6be3e85c84145ad750321c51c59559bc5284c8f3602b790968c3db"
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
