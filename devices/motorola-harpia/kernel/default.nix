{ mobile-nixos
, fetchFromGitHub
, ...
}:

let
  src = fetchFromGitHub {
    owner = "msm8916-mainline";
    repo = "linux";
    rev = "9dcac30e515c81993275c85ed0eca02a5fd2548e"; # wip/msm8916/7.3
    hash = "sha256-38ubrJAUDta6MkD8CiSDw9jXk3bL3uaksKeNpCzsiBE=";
  };
in
mobile-nixos.kernel-builder {
  version = "7.3.0";
  configfile = ./config.aarch64;

  inherit src;

  patches = [
    ./pstore-and-simplefb-harpia.patch
  ];
  isModular = true;
}
