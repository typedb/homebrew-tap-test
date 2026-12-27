# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "98cf0944e6e82709ce5782879046a2033230129e"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/98cf0944e6e82709ce5782879046a2033230129e/typedb-all-mac-arm64-98cf0944e6e82709ce5782879046a2033230129e.zip"
    sha256 "72ab3bb25d185313f6d949043a103a5669f7ea3268ae085e1bbdec0368fbedfe"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/98cf0944e6e82709ce5782879046a2033230129e/typedb-all-mac-x86_64-98cf0944e6e82709ce5782879046a2033230129e.zip"
    sha256 "a454e5f51ab89df5469f64899c32fed1f63260669a304096935c7bb9dbdc415b"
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
