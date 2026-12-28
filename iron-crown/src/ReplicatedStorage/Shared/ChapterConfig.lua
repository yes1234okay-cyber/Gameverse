local ChapterConfig = {}

ChapterConfig.Title = "IRON CROWN"
ChapterConfig.Subtitle = "RISE OF THE IRON SOVEREIGN"
ChapterConfig.ReleaseModel = "Monthly chapter releases"
ChapterConfig.MaxLevel = 20
ChapterConfig.UpgradePointsPerLevel = 2

-- Only Chapter 1 is playable in the current release.
-- Future chapters remain in STORY_BIBLE.md until individually developed and tested.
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
}

ChapterConfig.Stats = {"Vitality", "Might", "Focus", "Resolve"}

ChapterConfig.Abilities = {
    {Id="IronStrike", Name="Iron Strike", Description="A fast armored melee combo.", UnlockLevel=1, Cost=0},
    {Id="ArcPulse", Name="Arc Pulse", Description="A focused energy burst that interrupts enemies.", UnlockLevel=2, Cost=0},
    {Id="Aegis", Name="Aegis", Description="Briefly reduce incoming damage.", UnlockLevel=4, Cost=1},
    {Id="BlinkStep", Name="Blink Step", Description="A short evasive phase-step.", UnlockLevel=7, Cost=1},
}

return ChapterConfig
