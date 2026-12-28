local ChapterConfig = {}

ChapterConfig.Title = "IRON CROWN"
ChapterConfig.Subtitle = "RISE OF THE IRON SOVEREIGN"
ChapterConfig.MaxLevel = 50
ChapterConfig.UpgradePointsPerLevel = 2

ChapterConfig.Chapters = {
    {
        Id = "AshesInTheSnow",
        Number = 1,
        Name = "Ashes in the Snow",
        Region = "Frostvale",
        Summary = "A childhood shattered by tyranny. Survive the winter and protect the people who remain.",
        MainMissions = {"The Long Winter", "A Door Left Open", "The Refuge", "Smoke on the Ridge"},
        SideStories = {"The Lost Locket", "A Healer's Promise", "Tracks Beyond the Pines"},
        UnlockLevel = 1,
    },
    {
        Id = "AcademyOfEmbers",
        Number = 2,
        Name = "The Academy of Embers",
        Region = "Veyr Academy",
        Summary = "A scholarship opens the gates to knowledge, rivalry, invention, and dangerous ambition.",
        MainMissions = {"A Stranger's Scholarship", "The Proving Hall", "The Unfinished Equation", "A Rival's Warning"},
        SideStories = {"The Clockmaker", "Letters Never Sent", "The Quiet Professor"},
        UnlockLevel = 5,
    },
    {
        Id = "BeautifulCatastrophe",
        Number = 3,
        Name = "A Beautiful Catastrophe",
        Region = "The Ashen Quarter",
        Summary = "A forbidden experiment changes everything. Exile begins, and the first mask is forged.",
        MainMissions = {"The Demonstration", "One Variable More", "The Night of Glass", "No Way Back"},
        SideStories = {"The Salvager's Debt", "A Name in the Ledger", "The Last Train"},
        UnlockLevel = 10,
    },
    {
        Id = "MountainRemembers",
        Number = 4,
        Name = "The Mountain Remembers",
        Region = "The Border Marches",
        Summary = "Return to a homeland under occupation. Build trust, gather allies, and ignite a resistance.",
        MainMissions = {"Home Is a Battlefield", "The Hidden Workshop", "A Banner in the Snow", "The Bridge at Dusk"},
        SideStories = {"The Old Scout", "A Village Divided", "The Bell Keeper"},
        UnlockLevel = 16,
    },
    {
        Id = "IronMarch",
        Number = 5,
        Name = "The Iron March",
        Region = "The Five Provinces",
        Summary = "Liberate the provinces, confront rival powers, and decide what victory should cost.",
        MainMissions = {"Five Banners", "The Siege Engine", "A Crown's Shadow", "The Warden's Host"},
        SideStories = {"The People's Court", "The Inventor's Choice", "The Silent Monastery"},
        UnlockLevel = 23,
    },
    {
        Id = "CrownOfIron",
        Number = 6,
        Name = "A Crown of Iron",
        Region = "The Capital",
        Summary = "Take the capital and face the final human test: ruling the kingdom you fought to save.",
        MainMissions = {"The City of Bells", "The Last Council", "The Throne Room", "A Kingdom's Oath"},
        SideStories = {"The First Decree", "A Debt Repaid", "The Unquiet Streets"},
        UnlockLevel = 31,
    },
    {
        Id = "LastHorizon",
        Number = 7,
        Name = "Epilogue: The Last Horizon",
        Region = "The Shattered Firmament",
        Summary = "A cosmic crisis offers impossible power and sets the stage for Part Two.",
        MainMissions = {"When Stars Go Dark", "The Engine Beyond Time", "The Last Horizon"},
        SideStories = {"Echoes of the Old World", "The Price of Order"},
        UnlockLevel = 40,
    },
}

ChapterConfig.Stats = {
    "Vitality",
    "Might",
    "Focus",
    "Resolve",
}

ChapterConfig.Abilities = {
    {Id="IronStrike", Name="Iron Strike", Description="A fast armored melee combo.", UnlockLevel=1, Cost=0},
    {Id="ArcPulse", Name="Arc Pulse", Description="A focused energy burst that interrupts enemies.", UnlockLevel=2, Cost=0},
    {Id="Aegis", Name="Aegis", Description="Briefly reduce incoming damage.", UnlockLevel=4, Cost=1},
    {Id="BlinkStep", Name="Blink Step", Description="A short evasive phase-step.", UnlockLevel=7, Cost=1},
}

return ChapterConfig
