{ pkgs, config, ... }: {
  boot.kernelPackages = pkgs.linuxKernel.packages.linux_7_3;

  boot.extraModulePackages = with config.boot.kernelPackages; [
    # amneziawg
  ];
}
