# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "9a82d4ebd7a308aac668902c39d2a1a1938dbae3"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/9a82d4ebd7a308aac668902c39d2a1a1938dbae3/typedb-all-mac-arm64-9a82d4ebd7a308aac668902c39d2a1a1938dbae3.zip"
    sha256 "418fcffde36cd0862375a4d964cf2252dab91db16fc938695e9de92a321e0c21"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/9a82d4ebd7a308aac668902c39d2a1a1938dbae3/typedb-all-mac-x86_64-9a82d4ebd7a308aac668902c39d2a1a1938dbae3.zip"
    sha256 "6c6410760fc260fd9ceb096b70b203b3316a3f7ecb37ba2fb838ba0828736ad6"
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
