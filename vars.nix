rec { # For using attrs that was created in this file
    host = "VICTUS";
    arch = "x86_64-linux";
    
    users = [
        "mrChest"
    ];

    configPath = "/etc/nixos";
    
    timeZone = "Europe/Minsk";
    generations = 3; # kept by gen clean / nh-clean; common defaults to 5
}
