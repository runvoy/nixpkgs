{
  buildGoModule,
  fetchFromGitHub,
  lib,
}:

buildGoModule rec {
  pname = "runvoy";
  version = "0.5.0";
  env.CGO_ENABLED = 0;
  doCheck = false;

  src = fetchFromGitHub {
    owner = "runvoy";
    repo = "runvoy";
    tag = "v${version}";
    hash = "sha256-ZKK/tUH2+sEN461OrPCQx6ThwlKgS4R0RI5EEsb4+Kc=";
  };

  subPackages = [
    "cmd/cli"
  ];

  ldflags = [
    "-X=github.com/runvoy/runvoy/internal/constants.version=v${version}"
  ];

  # Rename the CLI binary to the package name
  postInstall = ''
    mv "$out/bin/cli" "$out/bin/${pname}"
  '';

  vendorHash = "sha256-M/9ufnn5FgjN5kiQ10Qcx5avGqDscDIDaXetlcISFr8=";

  meta = with lib; {
    description = "Serverless command runner written in Go";
    homepage = "https://runvoy.site/";
    license = licenses.mit;
    maintainers = with maintainers; [
      al3x
    ];
  };
}
