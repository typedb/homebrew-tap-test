# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "78bd68a705f81417e8c87002d72e6ffc6246d87d"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/78bd68a705f81417e8c87002d72e6ffc6246d87d/typedb-all-mac-arm64-78bd68a705f81417e8c87002d72e6ffc6246d87d.zip"
    sha256 "3ba495da751254acd91681b031905ef3265bbf8ec50b8cf2916481c5ce312a33"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/78bd68a705f81417e8c87002d72e6ffc6246d87d/typedb-all-mac-x86_64-78bd68a705f81417e8c87002d72e6ffc6246d87d.zip"
    sha256 "575323c816c749d626528f040eeaa447b173cf7e637c41350e593c6965fce6d2"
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
