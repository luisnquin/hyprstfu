{
  fetchFromGitHub,
  buildGoModule,
  ...
}:
buildGoModule rec {
  pname = "hyprstfu";
  version = "1.2.6";
  src = fetchFromGitHub {
    owner = "luisnquin";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-9brVWU+KrGUBkIMNt0V/QCY/ft78wQX5o5+Yzn+vps4=";
  };

  ldflags = ["-X main.version=v${version}"];
  buildTarget = ".";

  vendorHash = "sha256-lKH9AHt4K3ohBq2fOiRwutUNm+OmC/dF7CYCLHzOGdM=";
  doCheck = false;

  meta.mainProgram = "hyprstfu";
}
