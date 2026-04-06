Config1v1 = {}

-- 1v1 specific settings
Config1v1.MaxRounds = 10
Config1v1.CountdownSeconds = 3
Config1v1.MinBucket = 1000
Config1v1.MaxBucket = 2000

-- Return locations for players after 1v1 ends
Config1v1.ReturnLocations = {
    vector3(215.1, -810.1, 30.7), -- Example: Legion Square
    vector3(185.1, -950.1, 30.7)
}

-- 1v1 Maps and spawn points
Config1v1.Maps = {
    ["Arena 1"] = {
        p1_spawn = vector4(-1958.07, 5922.28, 208.49, 303.40),
        p2_spawn = vector4(-1889.48, 5964.75, 208.49, 117.88),
        weapons = {
            'weapon_pistol',
            'weapon_appistol'
        }
    },
    ["Arena 2"] = {
        p1_spawn = vector4(-1842.13, 5801.58, 209.38, 219.41),
        p2_spawn = vector4(-1816.26, 5756.16, 209.38, 27.65),
        weapons = {
            'weapon_smg',
            'weapon_assaultrifle'
        }
    },
    ["Arena 3"] = {
        p1_spawn = vector4(-1580.31, 5926.29, 213.55, 294.46),
        p2_spawn = vector4(-1542.14, 5948.60, 213.55, 117.58),
        weapons = {
            'weapon_carbinerifle'
        }
    }
}
