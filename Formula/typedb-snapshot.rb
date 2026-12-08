# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "30dcb168ae15ea12490cf77569ee17295687c75f"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/30dcb168ae15ea12490cf77569ee17295687c75f/typedb-all-mac-arm64-30dcb168ae15ea12490cf77569ee17295687c75f.zip"
    sha256 "d368fbbb8e1404aa23c4d1529909ef2a58ae8b062a50d37fe481ded3cf39a5d2"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/30dcb168ae15ea12490cf77569ee17295687c75f/typedb-all-mac-x86_64-30dcb168ae15ea12490cf77569ee17295687c75f.zip"
    sha256 "473ac42ab68dd17f6512ae2b50adadeadcea75fff0808eba02c09ca137b3fc11"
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
