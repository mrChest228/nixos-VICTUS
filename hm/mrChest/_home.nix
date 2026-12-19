{ config, lib, pkgs, vars, com, cur, ... }: {
    imports = lib.get [
        (com + /hm)
        (com + /hm/root/nushell.nix) # shared shell setup moved to hm/root, users may import it (reading root's files is safe)
        (com + /hm/root/git.nix)
        (com + "/hm/${vars.user}")
        ../.                         # host/hm
        ./.                          # host/hm/user
    ];
    home = {
        username = vars.user;
        homeDirectory = "/home/${vars.user}";
        stateVersion = vars.stateVersion;
        enableNixpkgsReleaseCheck = false; # I use custom pkgs, they're mostly pkgs.unstable, like the unstable HM, but it doesn't know that
        sessionVariables = {
        };
    };
}
