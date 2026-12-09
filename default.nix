{
  fetchFromGitHub,
  buildGoModule,
  ...
}:
buildGoModule rec {
  pname = "hyprstfu";
  version = "1.2.7";
  src = fetchFromGitHub {
    owner = "luisnquin";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-8odAfoRvTRFyhjBQsvk00DhIXArZY30iMkfz8Rc1H84=";
  };

  ldflags = ["-X main.version=v${version}"];
  buildTarget = ".";

  vendorHash = "sha256-lKH9AHt4K3ohBq2fOiRwutUNm+OmC/dF7CYCLHzOGdM=";
  doCheck = false;

  meta.mainProgram = "hyprstfu";
}
