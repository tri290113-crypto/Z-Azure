# Z-Azure (Blox Fruits)

## Quick Execute (Auto-Update)

```lua
getgenv().Configs = {
    AutoLoad = true,              -- Auto-reload latest version on server hop / Sea travel
    SelectWeapon = "Melee",       -- "Melee" | "Sword" | "Blox Fruit"
    Team = "Pirates",             -- "Pirates" | "Marines"
    AutoLevelPipeline = false,
    Kaitun = false,
    SpeedTween = 350,
    BoostFps = false,
    FpsCap = 60,
    Webhook = { URL = "", Ping = "" },
    Settings = {
        ["Auto Fast Attack"] = true,
        ["Bring Mob"] = true,
        ["Fly Boat In Sea Event"] = true,
    },
}

loadstring(game:HttpGet("https://raw.githubusercontent.com/tri290113-crypto/Z-Azure/main/loader.lua"))()
```

## Minimal 1-Line Runner

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/tri290113-crypto/Z-Azure/main/loader.lua"))()
```

Current version metadata is tracked in [`version.json`](./version.json).
