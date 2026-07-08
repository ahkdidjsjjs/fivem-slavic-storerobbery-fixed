Config = {}

Config.DiscordWebhook = "YOUR_WEBHOOK_URL"

-- Target system: "ox" or "qb"
Config.Target = "ox"

-- Dispatch: "ps" or "cd"
Config.Dispatch = "ps"

-- Cooldowns (seconds)
Config.StoreCooldown = 1800
Config.PlayerCooldown = 900

-- Rob times (seconds)
Config.RegisterTime = 10
Config.SafeTime = 20

-- LOCKPICK
Config.RequireLockpick = true
Config.LockpickItem = "lockpick"
Config.RemoveOnUse = true

-- Loot tables
Config.RegisterLoot = {
    money = {min = 200, max = 500},
    items = {
        { item = "water", chance = 40 },
        { item = "sandwich", chance = 30 }
    }
}

Config.SafeLoot = {
    money = {min = 500, max = 1500},
    items = {
        {item = "gold_bar", chance = 50},
        {item = "diamond", chance = 10},
    }
}

-- Stores
Config.Stores = {
    {
        name = "24/7 Strawberry",
        coords = vec3(25.7, -1347.3, 29.49),
        heading = 0.0,
        registerProps = {
            vec3(24.4673, -1344.9929, 29.4970)
        },
        safeLocation = vec3(28.1334, -1339.1300, 29.4970),
        codeLocation = vec3(30.3633, -1339.2690, 29.4970)
    },
    {
        name = "Little Seoul Gas Station",
        coords = vec3(-708.1284, -913.4258, 19.2156),
        heading = 0.0,
        registerProps = {
            vec3(-706.0814, -913.6226, 19.2156)
        },
        safeLocation = vec3(-709.7675, -904.1835, 19.2156),
        codeLocation = vec3(-709.8219, -907.2524, 19.2156)
    },
    {
        name = "Mirror Park Gas Station",
        coords = vec3(1161.9706, -323.9448, 69.2051),
        heading = 0.0,
        registerProps = {
            vec3(1164.7762, -322.8359, 69.2051)
        },
        safeLocation = vec3(1159.5503, -314.0148, 69.2051),
        codeLocation = vec3(1159.9663, -317.1772, 69.2051)
    },
    {
        name = "Vinewood 24/7",
        coords = vec3(374.2327, 326.8156, 103.5664),
        heading = 0.0,
        registerProps = {
            vec3(373.0702, 328.7639, 103.5664)
        },
        safeLocation = vec3(378.2469, 333.3236, 103.5664),
        codeLocation = vec3(380.2467, 332.7010, 103.5664)
    },
    {
        name = "Vinewood Hills Gas Station",
        coords = vec3(-1821.9319, 792.1387, 138.1400),
        heading = 0.0,
        registerProps = {
            vec3(-1820.0612, 794.2095, 138.0879)
        },
        safeLocation = vec3(-1829.0625, 798.6940, 138.1901),
        codeLocation = vec3(-1827.1973, 796.3498, 138.1836)
    },
    {
        name = "Coastal 24/7 1",
        coords = vec3(-3041.1953, 586.0308, 7.9089),
        heading = 0.0,
        registerProps = {
            vec3(-3041.2231, 583.7408, 7.9089)
        },
        safeLocation = vec3(-3047.8115, 585.6528, 7.9089),
        codeLocation = vec3(-3048.3384, 587.6977, 7.9089)
    },
    {
        name = "Coastal 24/7 2",
        coords = vec3(-3242.9438, 1002.3524, 12.8307),
        heading = 0.0,
        registerProps = {
            vec3(-3244.5417, 1000.1119, 12.8307)
        },
        safeLocation = vec3(-3250.0513, 1004.4537, 12.8307),
        codeLocation = vec3(-3249.7124, 1006.5305, 12.8307)
    },
    {
        name = "Pacific Ocean 24/7",
        coords = vec3(2556.8821, 383.6923, 108.6229),
        heading = 0.0,
        registerProps = {
            vec3(2554.8650, 380.8446, 108.6230)
        },
        safeLocation = vec3(-3250.0513, 1004.4537, 12.8307),
        codeLocation = vec3(-3249.7124, 1006.5305, 12.8307)
    },
    {
        name = "Grand Senora 24/7",
        coords = vec3(2678.6953, 3282.2588, 55.2411),
        heading = 0.0,
        registerProps = {
            vec3(2675.9705, 3280.4849, 55.2411)
        },
        safeLocation = vec3(2672.8083, 3286.6208, 55.2411),
        codeLocation = vec3(2673.9495, 3288.4199, 55.2412)
    },
    {
        name = "Sandy Shores 24/7",
        coords = vec3(1961.9460, 3742.1699, 32.3437),
        heading = 0.0,
        registerProps = {
            vec3(1958.8406, 3742.0430, 32.3438)
        },
        safeLocation = vec3(1959.2816, 3748.9939, 32.3438),
        codeLocation = vec3(1961.2399, 3749.8745, 32.3438)
    },
    {
        name = "Harmony 24/7",
        coords = vec3(546.2265, 2670.2532, 42.156),
        heading = 0.0,
        registerProps = {
            vec3(549.4248, 2669.0688, 42.1565)
        },
        safeLocation = vec3(546.3274, 2662.8274, 42.1565),
        codeLocation = vec3(544.3815, 2662.6162, 42.2025)
    },
    {
        name = "Grapeseed Gas Station",
        coords = vec3(1699.2101, 4926.0674, 42.0637),
        heading = 0.0,
        registerProps = {
            vec3(1698.0536, 4922.9141, 42.0637)
        },
        safeLocation = vec3(1707.8962, 4920.4775, 42.0637),
        codeLocation = vec3(1705.3531, 4922.3115, 42.0637)
    },
    {
        name = "Paleto 24/7",
        coords = vec3(1729.6969, 6415.3960, 35.0372),
        heading = 0.0,
        registerProps = {
            vec3(1728.8491, 6417.1772, 35.0372)
        },
        safeLocation = vec3(1734.8799, 6420.8740, 35.0372),
        codeLocation = vec3(1736.6758, 6419.7388, 35.0378)
    },
    {
        name = "Grove Street Gas Station",
        coords = vec3(-46.7792, -1757.9790, 29.4210),
        heading = 0.0,
        registerProps = {
            vec3(-46.7792, -1757.9790, 29.4210)
        },
        safeLocation = vec3(2549.2129, 384.9772, 108.6230),
        codeLocation = vec3(2549.4639, 387.0832, 108.6268)
    }
}
