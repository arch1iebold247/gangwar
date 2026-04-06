Config = {}

-- General settings
Config.MaxRounds = 10
Config.CountdownSeconds = 3
Config.MinBucket = 200
Config.MaxBucket = 900

-- Return locations for players after event ends
Config.ReturnLocations = {
    vector3(215.1, -810.1, 30.7), -- Example: Legion Square
    vector3(185.1, -950.1, 30.7)
}

-- Weapons that can be selected in the UI
Config.SelectableWeapons = {
    { label = "Pistol", value = "weapon_pistol" },
    { label = "AP Pistol", value = "weapon_appistol" },
    { label = "SMG", value = "weapon_smg" },
    { label = "Assault Rifle", value = "weapon_assaultrifle" },
    { label = "Carbine Rifle", value = "weapon_carbinerifle" },
    { label = "Pump Shotgun", value = "weapon_pumpshotgun" }
}

-- Map locations and spawn points
Config.Maps = {
    ["Boxes"] = {
        t1_spawns = {
            vector4(-1958.07, 5922.28, 208.49, 303.40),
             vector4(-1958.07, 5922.28, 208.49, 303.40),
            vector4(-1958.07, 5922.28, 208.49, 303.40),
             vector4(-1958.07, 5922.28, 208.49, 303.40),
             vector4(-1958.07, 5922.28, 208.49, 303.40)
        },
        t2_spawns = {
           vector4(-1889.48, 5964.75, 208.49, 117.88),
             vector4(-1889.48, 5964.75, 208.49, 117.88),
             vector4(-1889.48, 5964.75, 208.49, 117.88),
             vector4(-1889.48, 5964.75, 208.49, 117.88),
             vector4(-1889.48, 5964.75, 208.49, 117.88)
        }
    },
    ["Stables"] = {
        t1_spawns = {
            vector4(-1842.13, 5801.58, 209.38, 219.41),
            vector4(-1842.13, 5801.58, 209.38, 219.41),
             vector4(-1842.13, 5801.58, 209.38, 219.41),
             vector4(-1842.13, 5801.58, 209.38, 219.41),
             vector4(-1842.13, 5801.58, 209.38, 219.41)
        },
        t2_spawns = {
            vector4(-1816.26, 5756.16, 209.38, 27.65),
            vector4(-1816.26, 5756.16, 209.38, 27.65),
            vector4(-1816.26, 5756.16, 209.38, 27.65),
            vector4(-1816.26, 5756.16, 209.38, 27.65),
            vector4(-1816.26, 5756.16, 209.38, 27.65)
        }
    },
    ["3x3"] = {
        t1_spawns = {
            vector4(-1580.31, 5926.29, 213.55, 294.46),
            vector4(-1580.31, 5926.29, 213.55, 294.46),
            vector4(-1580.31, 5926.29, 213.55, 294.46),
             vector4(-1580.31, 5926.29, 213.55, 294.46),
             vector4(-1580.31, 5926.29, 213.55, 294.46)
        },
        t2_spawns = {
            vector4(-1542.14, 5948.60, 213.55, 117.58),
            vector4(-1542.14, 5948.60, 213.55, 117.58),
            vector4(-1542.14, 5948.60, 213.55, 117.58),
            vector4(-1542.14, 5948.60, 213.55, 117.58),
            vector4(-1542.14, 5948.60, 213.55, 117.58)
        }
    },
}
