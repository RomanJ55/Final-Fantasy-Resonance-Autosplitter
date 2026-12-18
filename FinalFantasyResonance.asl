state("FFRS-Win64-Shipping")
{
}

startup
{
    vars.playerWasPresent = false;
    vars.startReady = false;
    vars.lastMapName = "";
    vars.splitReady = false;

    vars.btlManager = IntPtr.Zero;
    vars.btlManagerWorld = IntPtr.Zero;
    vars.lastSearchWorld = IntPtr.Zero;
    vars.searchCounter = 0;

    vars.encounterArmed = false;
    vars.armedEncounterName = "";
    vars.victorySearchCounter = 0;
    vars.victoryScanIndex = -1;
    vars.lastVictoryNumElements = -1;
    vars.encounterHandled = false;
    vars.victoryRewardConfirmed = false;

    vars.battleActive = false;
    vars.battleMapName = "";
    vars.lastUnitData = IntPtr.Zero;
    vars.lastUnitCount = -1;
    vars.lastRosterScanTicks = 0L;
    vars.rosterCandidateSignature = "";
    vars.rosterStableSamples = 0;
    vars.rosterLoggedSignature = "";

    vars.classNameCache = new System.Collections.Generic.Dictionary<IntPtr, string>();

    settings.Add("encounter_splits", true, "Encounter splits");
    settings.Add("main_story_bosses", true, "Main story bosses", "encounter_splits");
    settings.Add("optional_bosses", false, "Optional bosses", "encounter_splits");
    settings.Add("side_quest_bosses", false, "Side-quest bosses", "encounter_splits");
    settings.Add("important_encounters", false, "Important encounters", "encounter_splits");

    var registry = new System.Collections.Generic.Dictionary<string, string[]>(System.StringComparer.Ordinal);
    registry.Add("BP_BtlUnitAI_401bellmoder_C", new string[] { "Belmodar", "MainStoryBoss", "main_story_bosses", "Dng_01Gra_40_PL" });
	registry.Add("BP_BtlUnitAI_159HellsHarley_C", new string[] { "Hell's Rider", "MainStoryBoss", "main_story_bosses", "Dng_01Gra_42_PL" });
    registry.Add("BP_BtlUnitAI_2004HangarZouen_C", new string[] { "The Hunger", "MainStoryBoss", "main_story_bosses", "Dng_03Kol_40_PL" });
	registry.Add("BP_BtlUnitAI_451Siren_C", new string[] { "Siren", "MainStoryBoss", "main_story_bosses", "Dng_02Lan_40_PL" });
	registry.Add("BP_BtlUnitAI_440Liquid_Thunder_C", new string[] { "Liquid Thunder", "MainStoryBoss", "main_story_bosses", "Dng_04Dir_40_PL" });
	registry.Add("BP_BtlUnitAI_447MotherBomb_C", new string[] { "Mom Bomb", "MainStoryBoss", "main_story_bosses", "Town_04Dir_20_PL" });
	registry.Add("BP_BtlUnitAI_409_HeavensVeritas_C", new string[] { "Aether", "MainStoryBoss", "main_story_bosses", "Dng_04Dir_42_PL" });
	registry.Add("BP_BtlUnitAI_2013Worm_C", new string[] { "Wave Lopros", "MainStoryBoss", "main_story_bosses", "Dng_05Old_40_PL" });
	registry.Add("BP_BtlUnitAI_2012WaterDragon_C", new string[] { "Water Dragon", "MainStoryBoss", "main_story_bosses", "Dng_05Old_41_PL" });
	registry.Add("BP_BtlUnitAI_459Leviathan_C", new string[] { "Leviathan", "MainStoryBoss", "main_story_bosses", "Town_05Old_23_PL" });
	registry.Add("BP_BtlUnitAI_411Suika_C", new string[] { "Alluvion", "MainStoryBoss", "main_story_bosses", "Dng_05Old_44_PL" });
	registry.Add("BP_BtlUnitAI_413Gouka_C", new string[] { "Ignis", "MainStoryBoss", "main_story_bosses", "Dng_06Zol_41_PL" });
	registry.Add("BP_BtlUnitAI_426Sozhe_C", new string[] { "Emperor of Zoldaad", "MainStoryBoss", "main_story_bosses", "Dng_06Zol_44_PL" });
	registry.Add("BP_BtlUnitAI_415Lazarov_C", new string[] { "Lazarov", "MainStoryBoss", "main_story_bosses", "Event_00Eve_95_PL" });
	registry.Add("BP_BtlUnitAI_305SlagCrawler_C", new string[] { "Slagworm", "MainStoryBoss", "main_story_bosses", "Event_00Eve_108_PL" });
	registry.Add("BP_BtlUnitAI_428Byblos_C", new string[] { "Byblos", "MainStoryBoss", "main_story_bosses", "Dng_07Mys_42_PL" });
	registry.Add("BP_BtlUnitAI_416DarkFina_C", new string[] { "Dark Fina", "MainStoryBoss", "main_story_bosses", "Event_00Eve_87_PL" });
	registry.Add("BP_BtlUnitAI_421Oudo_C", new string[] { "Tellus", "MainStoryBoss", "main_story_bosses", "Dng_07Mys_43_PL" });
	registry.Add("BP_BtlUnitAI_417Kouki_C", new string[] { "Lux", "MainStoryBoss", "main_story_bosses", "Dng_08Gro_41_PL" });
	registry.Add("BP_BtlUnitAI_418DarkElf_C", new string[] { "Elfridt", "MainStoryBoss", "main_story_bosses", "Dng_08Gro_42_PL" });
	registry.Add("BP_BtlUnitAI_448ArchaeoAvis_C", new string[] { "ArchaeoAvis", "MainStoryBoss", "main_story_bosses", "Dng_08Gro_43_PL" });
	registry.Add("BP_BtlUnitAI_446FatherBomb_C", new string[] { "Dad bomb", "MainStoryBoss", "main_story_bosses", "Dng_08Gro_43_PL" });
	

    vars.encounterRegistry = registry;
}

update
{
    vars.startReady = false;
    var module = modules.First();
    IntPtr moduleBase = module.BaseAddress;
    IntPtr gNames = IntPtr.Add(moduleBase, 0x09CA6400);

    System.Func<IntPtr, IntPtr> readPtr = delegate(IntPtr address)
    {
        try { return memory.ReadValue<IntPtr>(address); }
        catch (Exception) { return IntPtr.Zero; }
    };

    System.Func<IntPtr, int> readInt = delegate(IntPtr address)
    {
        try { return memory.ReadValue<int>(address); }
        catch (Exception) { return -1; }
    };

    System.Func<IntPtr, byte> readByte = delegate(IntPtr address)
    {
        try { return memory.ReadValue<byte>(address); }
        catch (Exception) { return 0; }
    };

    System.Func<IntPtr, string> readName = delegate(IntPtr namedObject)
    {
        if (namedObject == IntPtr.Zero || gNames == IntPtr.Zero) return "";
        try
        {
            int nameId = readInt(IntPtr.Add(namedObject, 0x18));
            int nameNumber = readInt(IntPtr.Add(namedObject, 0x1C));
            if (nameId < 0) return "";

            int blockIndex = nameId >> 16;
            int blockOffset = nameId & 0xFFFF;
            int currentBlock = readInt(IntPtr.Add(gNames, 0x08));
            if (blockIndex < 0 || blockIndex > currentBlock || blockIndex >= 8192) return "";

            IntPtr block = readPtr(IntPtr.Add(gNames, 0x10 + blockIndex * 8));
            if (block == IntPtr.Zero) return "";

            IntPtr entry = IntPtr.Add(block, blockOffset * 2);
            ushort header = memory.ReadValue<ushort>(entry);
            int length = header >> 6;
            if (length <= 0 || length > 128) return "";

            bool wide = (header & 1) != 0;
            int byteCount = length * (wide ? 2 : 1);
            byte[] bytes = memory.ReadBytes(IntPtr.Add(entry, 2), byteCount);
            if (bytes == null || bytes.Length != byteCount) return "";

            string name = wide ? System.Text.Encoding.Unicode.GetString(bytes) : System.Text.Encoding.ASCII.GetString(bytes);
            return nameNumber > 0 ? name + "_" + (nameNumber - 1).ToString() : name;
        }
        catch (Exception) { return ""; }
    };

    IntPtr world = readPtr(IntPtr.Add(moduleBase, 0x09F18320));
    if (world == IntPtr.Zero) return;

    // Auto-start.
    IntPtr gameInstance = readPtr(IntPtr.Add(world, 0x228));
    IntPtr localPlayers = gameInstance == IntPtr.Zero ? IntPtr.Zero : readPtr(IntPtr.Add(gameInstance, 0x38));
    int playerCount = gameInstance == IntPtr.Zero ? 0 : readInt(IntPtr.Add(gameInstance, 0x40));
    if (localPlayers != IntPtr.Zero && playerCount > 0)
    {
        IntPtr localPlayer = readPtr(localPlayers);
        IntPtr controller = localPlayer == IntPtr.Zero ? IntPtr.Zero : readPtr(IntPtr.Add(localPlayer, 0x30));
        if (controller != IntPtr.Zero)
        {
            IntPtr pawn = readPtr(IntPtr.Add(controller, 0x2E8));
            int mapUnitId = pawn == IntPtr.Zero ? -1 : readInt(IntPtr.Add(pawn, 0x800));
            bool playerPresent = mapUnitId == 60;
            vars.startReady = playerPresent && !(bool)vars.playerWasPresent;
            vars.playerWasPresent = playerPresent;
        }
    }

    // Iron Giant map transition.
    IntPtr level = readPtr(IntPtr.Add(world, 0x30));
    IntPtr levelOuter = level == IntPtr.Zero ? IntPtr.Zero : readPtr(IntPtr.Add(level, 0x20));
    string mapName = readName(levelOuter);
    if (mapName != "" && mapName != (string)vars.lastMapName)
    {
        if ((string)vars.lastMapName == "Com_00Com_46_PL" && mapName == "Event_00Eve_87_PL")
            vars.splitReady = true;
        vars.lastMapName = mapName;
    }

    // Reset world-specific battle state.
    if ((IntPtr)vars.btlManagerWorld != world)
    {
        vars.btlManagerWorld = world;
        vars.btlManager = IntPtr.Zero;
        vars.lastSearchWorld = IntPtr.Zero;
        vars.searchCounter = 0;
        vars.encounterArmed = false;
        vars.armedEncounterName = "";
        vars.victorySearchCounter = 0;
        vars.victoryScanIndex = -1;
        vars.lastVictoryNumElements = -1;
        vars.encounterHandled = false;
        vars.victoryRewardConfirmed = false;
        vars.battleActive = false;
        vars.battleMapName = "";
        vars.lastUnitData = IntPtr.Zero;
        vars.lastUnitCount = -1;
        vars.lastRosterScanTicks = 0L;
        vars.rosterCandidateSignature = "";
        vars.rosterStableSamples = 0;
        vars.rosterLoggedSignature = "";
    }

    // Reuse the manager while it belongs to the current world.
    IntPtr manager = (IntPtr)vars.btlManager;
    if (manager != IntPtr.Zero)
    {
        IntPtr managerClass = readPtr(IntPtr.Add(manager, 0x10));
        if (readPtr(IntPtr.Add(manager, 0x20)) != world || readName(managerClass) != "CPP_BtlManager")
        {
            manager = IntPtr.Zero;
            vars.btlManager = IntPtr.Zero;
            vars.lastSearchWorld = IntPtr.Zero;
            vars.searchCounter = 0;
        }
    }

    // Search GObjects only when needed.
    if (manager == IntPtr.Zero)
    {
        int retries = (int)vars.searchCounter + 1;
        if ((IntPtr)vars.lastSearchWorld != world || retries >= 120)
        {
            vars.lastSearchWorld = world;
            vars.searchCounter = 0;

            const int chunkCapacity = 65536;
            const int itemSize = 0x18;
            IntPtr gObjects = IntPtr.Add(moduleBase, 0x09D89F40);
            IntPtr objectArray = IntPtr.Add(gObjects, 0x10);
            IntPtr chunks = readPtr(objectArray);
            int maxElements = readInt(IntPtr.Add(objectArray, 0x10));
            int numElements = readInt(IntPtr.Add(objectArray, 0x14));
            int maxChunks = readInt(IntPtr.Add(objectArray, 0x18));
            int numChunks = readInt(IntPtr.Add(objectArray, 0x1C));

            if (chunks != IntPtr.Zero && numElements > 0 && numElements <= maxElements && numChunks > 0 && numChunks <= maxChunks)
            {
                for (int chunkIndex = 0; chunkIndex < numChunks && manager == IntPtr.Zero; chunkIndex++)
                {
                    int firstIndex = chunkIndex * chunkCapacity;
                    int entryCount = numElements - firstIndex;
                    if (entryCount > chunkCapacity) entryCount = chunkCapacity;
                    if (entryCount <= 0) break;

                    IntPtr chunk = readPtr(IntPtr.Add(chunks, chunkIndex * 8));
                    if (chunk == IntPtr.Zero) continue;

                    byte[] chunkBytes = null;
                    try { chunkBytes = memory.ReadBytes(chunk, entryCount * itemSize); }
                    catch (Exception) { }
                    if (chunkBytes == null || chunkBytes.Length != entryCount * itemSize) continue;

                    for (int i = 0; i < entryCount; i++)
                    {
                        long objectAddress = BitConverter.ToInt64(chunkBytes, i * itemSize);
                        if (objectAddress == 0) continue;
                        IntPtr candidate = new IntPtr(objectAddress);
                        if (readPtr(IntPtr.Add(candidate, 0x20)) != world) continue;
                        IntPtr candidateClass = readPtr(IntPtr.Add(candidate, 0x10));
                        if (readName(candidateClass) == "CPP_BtlManager")
                        {
                            manager = candidate;
                            break;
                        }
                    }
                }
            }
            vars.btlManager = manager;
        }
        else vars.searchCounter = retries;
    }

    if (manager == IntPtr.Zero) return;

    // Victory confirmation: scan newest GObjects first, incrementally, to find
    // the newly created reward widget promptly without causing frame-time spikes.
    if ((bool)vars.encounterArmed && !(bool)vars.encounterHandled && !(bool)vars.victoryRewardConfirmed)
    {
        const int victoryChunkCapacity = 65536;
        const int victoryItemSize = 0x18;
        const int victoryBatchSize = 512;

        IntPtr victoryGObjects = IntPtr.Add(moduleBase, 0x09D89F40);
        IntPtr victoryObjectArray = IntPtr.Add(victoryGObjects, 0x10);
        IntPtr victoryChunks = readPtr(victoryObjectArray);
        int victoryMaxElements = readInt(IntPtr.Add(victoryObjectArray, 0x10));
        int victoryNumElements = readInt(IntPtr.Add(victoryObjectArray, 0x14));
        int victoryMaxChunks = readInt(IntPtr.Add(victoryObjectArray, 0x18));
        int victoryNumChunks = readInt(IntPtr.Add(victoryObjectArray, 0x1C));

        if (victoryChunks != IntPtr.Zero && victoryNumElements > 0 &&
            victoryNumElements <= victoryMaxElements && victoryNumChunks > 0 &&
            victoryNumChunks <= victoryMaxChunks)
        {
            int scanIndex = (int)vars.victoryScanIndex;
            int previousElementCount = (int)vars.lastVictoryNumElements;

            // New objects are normally allocated at the high end of GObjects.
            // Restart at the newest entry if the array has grown since the last update.
            if (scanIndex < 0 || scanIndex >= victoryNumElements ||
                previousElementCount < 0 || victoryNumElements > previousElementCount)
                scanIndex = victoryNumElements - 1;

            vars.lastVictoryNumElements = victoryNumElements;

            int chunkIndex = scanIndex / victoryChunkCapacity;
            int indexInChunk = scanIndex % victoryChunkCapacity;
            int batchCount = indexInChunk + 1;
            if (batchCount > victoryBatchSize) batchCount = victoryBatchSize;
            int firstIndex = scanIndex - batchCount + 1;

            IntPtr chunk = readPtr(IntPtr.Add(victoryChunks, chunkIndex * 8));
            if (chunk != IntPtr.Zero && batchCount > 0)
            {
                byte[] batchBytes = null;
                try
                {
                    batchBytes = memory.ReadBytes(
                        IntPtr.Add(chunk, (firstIndex % victoryChunkCapacity) * victoryItemSize),
                        batchCount * victoryItemSize
                    );
                }
                catch (Exception) { }

                bool rewardWindowFound = false;
                var classCache = (System.Collections.Generic.Dictionary<IntPtr, string>)vars.classNameCache;

                if (batchBytes != null && batchBytes.Length == batchCount * victoryItemSize)
                {
                    // Read the batch in descending object-index order.
                    for (int i = batchCount - 1; i >= 0; i--)
                    {
                        long objectAddress = BitConverter.ToInt64(batchBytes, i * victoryItemSize);
                        if (objectAddress == 0) continue;

                        IntPtr candidate = new IntPtr(objectAddress);
                        IntPtr candidateClass = readPtr(IntPtr.Add(candidate, 0x10));
                        if (candidateClass == IntPtr.Zero) continue;

                        string candidateClassName;
                        if (!classCache.TryGetValue(candidateClass, out candidateClassName))
                        {
                            candidateClassName = readName(candidateClass);
                            if (candidateClassName != "") classCache[candidateClass] = candidateClassName;
                        }
                        if (candidateClassName != "WBP_BtlResultPage_RewardWindow_C") continue;

                        // Reject the class default object; only accept the runtime widget instance.
                        string candidateName = readName(candidate);
                        bool isRuntimeInstance = candidateName == "WBP_BtlResultPage_RewardWindow_C" ||
                            candidateName.StartsWith("WBP_BtlResultPage_RewardWindow_C_", System.StringComparison.Ordinal);
                        if (!isRuntimeInstance) continue;

                        // Fail closed unless the observed display flag is true.
                        if (readByte(IntPtr.Add(candidate, 0x588)) != 1) continue;

                        rewardWindowFound = true;
                        break;
                    }
                }

                if (rewardWindowFound)
                {
                    print("[FFRS] " + (string)vars.armedEncounterName + " victory reward window confirmed.");
                    // Latch the confirmation, but wait for the battle delegate list to clear.
                    // The actual split is issued only after the Battle ended log.
                    vars.victoryRewardConfirmed = true;
                    vars.victorySearchCounter = 0;
                    vars.victoryScanIndex = -1;
                    vars.lastVictoryNumElements = -1;
                }
                else
                {
                    scanIndex = firstIndex - 1;
                    if (scanIndex < 0) scanIndex = victoryNumElements - 1;
                    vars.victoryScanIndex = scanIndex;
                }
            }
            else
            {
                // Retry from the most recent object if a chunk is temporarily unavailable.
                vars.victoryScanIndex = victoryNumElements - 1;
            }
        }
    }

    // Read battle delegate state every update.
    IntPtr delegateData = readPtr(IntPtr.Add(manager, 0x78));
    int delegateCount = readInt(IntPtr.Add(manager, 0x80));
    int delegateMax = readInt(IntPtr.Add(manager, 0x84));
    if (delegateCount < 0 || delegateMax < 0 || delegateCount > delegateMax || delegateCount > 256 || delegateMax > 4096 || (delegateCount > 0 && delegateData == IntPtr.Zero)) return;

    bool delegateActive = false;
    try
    {
        for (int i = 0; i < delegateCount; i++)
        {
            if (memory.ReadValue<IntPtr>(IntPtr.Add(delegateData, i * 8)) != IntPtr.Zero)
                delegateActive = true;
        }
    }
    catch (Exception) { return; }

    if (delegateActive)
    {
        if (!(bool)vars.battleActive)
        {
            vars.battleActive = true;
            vars.battleMapName = mapName == "" ? "<unknown map>" : mapName;
            vars.lastUnitData = IntPtr.Zero;
            vars.lastUnitCount = -1;
            vars.lastRosterScanTicks = 0L;
            vars.rosterCandidateSignature = "";
            vars.rosterStableSamples = 0;
            vars.rosterLoggedSignature = "";
            vars.encounterHandled = false;
            vars.victoryRewardConfirmed = false;
            vars.victoryScanIndex = -1;
            vars.lastVictoryNumElements = -1;
        }

        // Cheap roster header read every update.
        IntPtr unitManager = readPtr(IntPtr.Add(manager, 0x48));
        IntPtr unitData = unitManager == IntPtr.Zero ? IntPtr.Zero : readPtr(IntPtr.Add(unitManager, 0x28));
        int unitCount = unitManager == IntPtr.Zero ? -1 : readInt(IntPtr.Add(unitManager, 0x30));
        int unitMax = unitManager == IntPtr.Zero ? -1 : readInt(IntPtr.Add(unitManager, 0x34));
        bool unitListValid = unitManager != IntPtr.Zero && unitCount >= 0 && unitMax >= 0 && unitCount <= unitMax && unitCount <= 128 && unitMax <= 256 && (unitCount == 0 || unitData != IntPtr.Zero);

        if (unitListValid)
        {
            long nowTicks = System.DateTime.UtcNow.Ticks;
            bool headerChanged = unitData != (IntPtr)vars.lastUnitData || unitCount != (int)vars.lastUnitCount;
            bool intervalElapsed = (long)vars.lastRosterScanTicks == 0L || nowTicks - (long)vars.lastRosterScanTicks >= System.TimeSpan.TicksPerMillisecond * 100L;

            // Scan immediately on header changes and otherwise at 10 Hz.
            if (headerChanged || intervalElapsed)
            {
                vars.lastUnitData = unitData;
                vars.lastUnitCount = unitCount;
                vars.lastRosterScanTicks = nowTicks;

                var details = new System.Text.StringBuilder();
                var signature = new System.Text.StringBuilder();
                var registry = (System.Collections.Generic.Dictionary<string, string[]>)vars.encounterRegistry;
                var classCache = (System.Collections.Generic.Dictionary<IntPtr, string>)vars.classNameCache;
                string matchedEncounter = "";

                for (int i = 0; i < unitCount; i++)
                {
                    IntPtr unit = readPtr(IntPtr.Add(unitData, i * 8));
                    IntPtr ai = unit == IntPtr.Zero ? IntPtr.Zero : readPtr(IntPtr.Add(unit, 0x870));
                    IntPtr aiClass = ai == IntPtr.Zero ? IntPtr.Zero : readPtr(IntPtr.Add(ai, 0x10));
                    string aiName = "<no AI>";

                    if (unit == IntPtr.Zero)
                    {
                        aiName = "<null unit>";
                    }
                    else if (aiClass != IntPtr.Zero)
                    {
                        if (!classCache.TryGetValue(aiClass, out aiName))
                        {
                            aiName = readName(aiClass);
                            if (aiName != "") classCache[aiClass] = aiName;
                        }
                        if (aiName == "")
                        {
                            aiName = "<unknown AI>";
                        }
                    }

                    if (i > 0) details.Append("; ");
                    details.Append("unit ").Append(i).Append(": ").Append(aiName);

                    signature.Append(unit.ToInt64().ToString("X")).Append("/")
                        .Append(ai.ToInt64().ToString("X")).Append("/")
                        .Append(aiClass.ToInt64().ToString("X")).Append("/")
                        .Append(aiName).Append(";");

                    string[] definition;
                    if (matchedEncounter == "" && aiName != "<null unit>" && aiName != "<no AI>" && aiName != "<unknown AI>" &&
                        registry.TryGetValue(aiName, out definition) && (bool)settings["encounter_splits"] &&
                        (bool)settings[definition[2]] && (definition[3] == "" || definition[3] == mapName))
                        matchedEncounter = definition[0];
                }

                string currentSignature = unitCount.ToString() + ":" + signature.ToString();
                string currentDetails = details.ToString();
                if (currentSignature == (string)vars.rosterCandidateSignature)
                    vars.rosterStableSamples = (int)vars.rosterStableSamples + 1;
                else
                {
                    vars.rosterCandidateSignature = currentSignature;
                    vars.rosterStableSamples = 1;
                }

                if ((int)vars.rosterStableSamples >= 3 && currentSignature != (string)vars.rosterLoggedSignature &&
                    ((string)vars.rosterLoggedSignature != "" || unitCount > 0))
                {
                    string message = (string)vars.rosterLoggedSignature == "" ? "Battle started" : "Battle roster changed";
                    print("[FFRS] " + message + " on map " + (string)vars.battleMapName +
                        " with " + unitCount + " unit-list entries: " + currentDetails);
                    vars.rosterLoggedSignature = currentSignature;
                }

                // Arm only after the initial roster has been logged, keeping the log sequence clear.
                if (!(bool)vars.encounterArmed && !(bool)vars.encounterHandled && matchedEncounter != "")
                {
                    vars.encounterArmed = true;
                    vars.armedEncounterName = matchedEncounter;
                    vars.victorySearchCounter = 0;
                    vars.victoryScanIndex = -1;
                    vars.lastVictoryNumElements = -1;
                    vars.victoryRewardConfirmed = false;
                    print("[FFRS] " + matchedEncounter + " detected - waiting for victory rewards.");
                }
            }
        }
    }
    else
    {
        if ((bool)vars.battleActive)
        {
            print("[FFRS] Battle ended on map " + (string)vars.battleMapName + ".");
            vars.battleActive = false;
            vars.battleMapName = "";
            vars.lastUnitData = IntPtr.Zero;
            vars.lastUnitCount = -1;
            vars.lastRosterScanTicks = 0L;
            vars.rosterCandidateSignature = "";
            vars.rosterStableSamples = 0;
            vars.rosterLoggedSignature = "";
            vars.encounterHandled = true;
            vars.victoryScanIndex = -1;
            vars.lastVictoryNumElements = -1;

            // Only now, after battle cleanup, consume a latched victory confirmation.
            if ((bool)vars.encounterArmed)
            {
                if ((bool)vars.victoryRewardConfirmed)
                {
                    print("[FFRS] " + (string)vars.armedEncounterName + " victory confirmed - SPLIT!");
                    vars.splitReady = true;
                }
                else
                {
                    print("[FFRS] " + (string)vars.armedEncounterName + " ended without a victory reward window - no split.");
                }

                vars.encounterArmed = false;
                vars.armedEncounterName = "";
                vars.victoryRewardConfirmed = false;
                vars.victorySearchCounter = 0;
                vars.victoryScanIndex = -1;
                vars.lastVictoryNumElements = -1;
            }
        }
    }
}

start
{
    if (vars.startReady)
    {
        vars.startReady = false;
        return true;
    }
    return false;
}

split
{
    if (vars.splitReady)
    {
        vars.splitReady = false;
        return true;
    }
    return false;
}
