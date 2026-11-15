{ config, lib, pkgs, vars, com, cur, ... }: {
    imports = lib.get [
        (com + /sys/hardware/amd-integrated.nix)
        (com + /sys/hardware/nvidia-prime.nix)
        (com + /sys/hardware/power.nix)
    ];
    system.stateVersion = vars.stateVersion;
    # Motherboard drivers
    boot.kernelModules = [ "hp_wmi" "wmi_bmof" ];
}
