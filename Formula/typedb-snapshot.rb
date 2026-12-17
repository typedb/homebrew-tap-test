# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "06cd6eeaadc7409e1c0feacd68ebdc0599caf13c"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/06cd6eeaadc7409e1c0feacd68ebdc0599caf13c/typedb-all-mac-arm64-06cd6eeaadc7409e1c0feacd68ebdc0599caf13c.zip"
    sha256 "9266efd5a5bac8435deb8344a9711f29f481a62b88a654da166faf1e42f5682a"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/06cd6eeaadc7409e1c0feacd68ebdc0599caf13c/typedb-all-mac-x86_64-06cd6eeaadc7409e1c0feacd68ebdc0599caf13c.zip"
    sha256 "1c6d9e67d98690ce606dd6b4f7bf8c9ec6309630d38e45d9e8f272a1f7fbdf5e"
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
