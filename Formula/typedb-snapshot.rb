# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "4ad3878b874c194180008ca86ba5f2877c761944"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/4ad3878b874c194180008ca86ba5f2877c761944/typedb-all-mac-arm64-4ad3878b874c194180008ca86ba5f2877c761944.zip"
    sha256 "69543b37f01dbefce1c41cfb310f0487ad192edc59b108bec6622e316697831c"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/4ad3878b874c194180008ca86ba5f2877c761944/typedb-all-mac-x86_64-4ad3878b874c194180008ca86ba5f2877c761944.zip"
    sha256 "001dc6ce7565641531d41e17aed3772ea87445645897ab3ea0954156b149207c"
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
