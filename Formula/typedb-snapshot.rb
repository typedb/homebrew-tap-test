# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "2b9509fa0d316b49eb8ff68b3cc64de33b8c1bec"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/2b9509fa0d316b49eb8ff68b3cc64de33b8c1bec/typedb-all-mac-arm64-2b9509fa0d316b49eb8ff68b3cc64de33b8c1bec.zip"
    sha256 "a15def99af9e31c58fae934f71dd44d61cd96eb00ca2803156d022b426f9d4af"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/2b9509fa0d316b49eb8ff68b3cc64de33b8c1bec/typedb-all-mac-x86_64-2b9509fa0d316b49eb8ff68b3cc64de33b8c1bec.zip"
    sha256 "31fa40d3dfca234ef58c20bba354b8917d14bad2a150e91e22ac75af09774d69"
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
