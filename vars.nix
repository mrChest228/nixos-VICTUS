rec { # For using attrs that was created in this file
    host = "VICTUS";
    arch = "x86_64-linux";
    stateVersion = "26.05"; # NixOS and Home Manager; never bumped after the install

    # the first user is the admin: hm/ belongs to him, he gets the notifications, only he may own others' hm dirs
    users = [
        "mrChest"
    ];

    configPath = "/etc/nixos";
    
    timeZone = "Europe/Minsk";
}
