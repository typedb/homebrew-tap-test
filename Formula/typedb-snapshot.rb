# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "967c401ee0bd886136c05c99821c33e70b55e395"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/967c401ee0bd886136c05c99821c33e70b55e395/typedb-all-mac-arm64-967c401ee0bd886136c05c99821c33e70b55e395.zip"
    sha256 "a4520f9786e4bb62dabc88b30e095b591026f2bfda07c5ad02cbc5e71b79465a"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/967c401ee0bd886136c05c99821c33e70b55e395/typedb-all-mac-x86_64-967c401ee0bd886136c05c99821c33e70b55e395.zip"
    sha256 "af7a9402c3b59dcfbd4e2eedf951bdfea64e0efa2b0f1b09c43bfa46025422a5"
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
