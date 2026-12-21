# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "4fdb6020086ee459257ce5c727426043a32d3ab9"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/4fdb6020086ee459257ce5c727426043a32d3ab9/typedb-all-mac-arm64-4fdb6020086ee459257ce5c727426043a32d3ab9.zip"
    sha256 "a7a42aad7a3f84a16062a9dec0513fb9e5cf12c3cdd2693e51cbc4152e774382"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/4fdb6020086ee459257ce5c727426043a32d3ab9/typedb-all-mac-x86_64-4fdb6020086ee459257ce5c727426043a32d3ab9.zip"
    sha256 "90cd21734e26b01b5bf4c1225c4d167f6c830179b0e65b0d44a9136690748129"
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
