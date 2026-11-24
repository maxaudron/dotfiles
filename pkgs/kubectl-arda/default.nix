{
  buildGoModule,
}:

buildGoModule rec {
  pname = "kubectl-arda";
  version = "2026-11-24";

  src = "${
    fetchGit {
      url = "git@git.eu.clara.net:de-platforms-setups/arda/lorien.git";
      rev = "c3258d16134f1d6493177da9c3beb273994a1268";
    }
  }/kubectl-arda";

  vendorHash = null;

  nativeBuildInputs = [ ];

  ldflags = [
    "-s"
    "-w"
    "-X main.version=0.1.0"
  ];

  postInstall = ''
    rm $out/bin/sbom
  '';

  meta = {
    description = "kubectl plugin for claranet openstack";
    homepage = "https://git.eu.clara.net/de-platforms-setups/arda/lorien.git";
  };
}
