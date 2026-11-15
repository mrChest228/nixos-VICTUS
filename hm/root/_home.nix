{ config, lib, pkgs, vars, com, cur, ... }: {
    imports = lib.get [
        (com + /hm/root) # root imports only hm/root: modules it evaluates must stay root-owned
        ./.              # host/hm/root
    ];
    home = {
        username = vars.user;
        homeDirectory = "/root";
        stateVersion = vars.stateVersion;
        enableNixpkgsReleaseCheck = false; # I use custom pkgs, they're mostly pkgs.unstable, like the unstable HM, but it doesn't know that
        sessionVariables = {
        };
    };
}
