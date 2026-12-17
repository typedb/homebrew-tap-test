# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "24ab2cae4cb7c7d1304e62e6ef72ece925a82e48"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/24ab2cae4cb7c7d1304e62e6ef72ece925a82e48/typedb-all-mac-arm64-24ab2cae4cb7c7d1304e62e6ef72ece925a82e48.zip"
    sha256 "a450a0491368ccb9d52beeb4914c53eaf5dc067651ebdf158450236535f0c2b5"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/24ab2cae4cb7c7d1304e62e6ef72ece925a82e48/typedb-all-mac-x86_64-24ab2cae4cb7c7d1304e62e6ef72ece925a82e48.zip"
    sha256 "7d8289332041ec70ea628406a8e60233a934c93c849026bcfcffe8c917511c40"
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
