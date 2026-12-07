# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "554557970caf635bb6fc02cf69610d061b73f3c0"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/554557970caf635bb6fc02cf69610d061b73f3c0/typedb-all-mac-arm64-554557970caf635bb6fc02cf69610d061b73f3c0.zip"
    sha256 "c31aba5ea775f4de8188f829dd41d8950cfcf447566661ba6eff544d10f6f3ee"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/554557970caf635bb6fc02cf69610d061b73f3c0/typedb-all-mac-x86_64-554557970caf635bb6fc02cf69610d061b73f3c0.zip"
    sha256 "f35a3af111f3df443f7d9a6f65372ce90bab7c0e358e248fb4a4a6d6f85d35e3"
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
