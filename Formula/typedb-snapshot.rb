# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "bf414d10adb74d56335188e560fda803ae3603e6"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/bf414d10adb74d56335188e560fda803ae3603e6/typedb-all-mac-arm64-bf414d10adb74d56335188e560fda803ae3603e6.zip"
    sha256 "f15bda885e87dfb8da1a80f8894eb88ecd49ad2260beeffca1c25c4096c798ae"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/bf414d10adb74d56335188e560fda803ae3603e6/typedb-all-mac-x86_64-bf414d10adb74d56335188e560fda803ae3603e6.zip"
    sha256 "f007b0ec3552d6fba57c34a916353764f18f0e54be0d0d312ba604c2b39014ee"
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
