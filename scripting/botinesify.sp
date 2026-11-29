/**
 * Botinesify
 * We love information stream overload
 * 
 * Original maps and concept by Norfolk
 * (https://tf2maps.net/members/norfolk.17522/)
 */
/**
 * MIT License
 * 
 * Copyright (c) 2026 IRQL_NOT_LESS_OR_EQUAL
 * 
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 * 
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 * 
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */
#pragma newdecls required

#include <tf2>
#include <tf2_stocks>

#include <sdktools>
#include <sdkhooks>

#if !defined(NO_MALLET)
#include <mallet>
#define __RANDOM_INT MalletGetRandomInt
#define __RANDOM_INTEGER MalletGetRand32()
#define __RANDOM_FLOAT MalletGetRandomFloat(true)
#else
#define __RANDOM_INT GetRandomInt
#define __RANDOM_INTEGER GetURandomInt()
#define __RANDOM_FLOAT GetRandomFloat()
#endif

/* No I'm not moving this to another file, fuck you. */

static char AnnouncerVO[][] = {
    "Announcer.Cart.Warning", 
    "Announcer.Cart.FinalWarning", 
    "Announcer.TournamentModeStart", 
    "Announcer.Success", 
    "Announcer.Failure", 
    "Announcer.AttackControlPoints", 
    "Announcer.CaptureControlPoints", 
    "Announcer.CaptureIntel", 
    "Announcer.ControlPointContested", 
    "Announcer.ControlPointContested_Neutral", 
    "Announcer.DefendControlPoints", 
    "Announcer.DefendIntel", 
    "Announcer.AM_CapEnabledRandom", 
    "Announcer.AM_CapEnabled01", 
    "Announcer.AM_CapEnabled02", 
    "Announcer.AM_CapEnabled03", 
    "Announcer.AM_CapEnabled04", 
    "Announcer.AM_CapIncite01", 
    "Announcer.AM_CapIncite02", 
    "Announcer.AM_CapIncite03", 
    "Announcer.AM_CapIncite04", 
    "Announcer.AM_CapIncite05", 
    "Announcer.AM_CapIncite06", 
    "Announcer.AM_FirstBloodRandom", 
    "Announcer.AM_FirstBloodFinally", 
    "Announcer.AM_FirstBloodFast", 
    "Announcer.AM_FirstBlood01", 
    "Announcer.AM_FirstBlood03", 
    "Announcer.AM_FirstBlood05", 
    "Announcer.AM_FirstBlood02", 
    "Announcer.AM_FirstBlood04", 
    "Announcer.AM_FirstBlood06", 
    "Announcer.AM_FlawlessDefeatRandom", 
    "Announcer.AM_FlawlessVictoryRandom", 
    "Announcer.AM_FlawlessDefeat02", 
    "Announcer.AM_FlawlessDefeat01", 
    "Announcer.AM_FlawlessDefeat03", 
    "Announcer.AM_FlawlessDefeat04", 
    "Announcer.AM_FlawlessVictory01", 
    "Announcer.AM_FlawlessVictory02", 
    "Announcer.AM_FlawlessVictory03", 
    "Announcer.AM_GameStarting01", 
    "Announcer.AM_GameStarting02", 
    "Announcer.AM_GameStarting03", 
    "Announcer.AM_GameStarting04", 
    "Announcer.AM_GameStarting05", 
    "Announcer.AM_KillStreak01", 
    "Announcer.AM_KillStreak02", 
    "Announcer.AM_KillStreak03", 
    "Announcer.AM_KillStreak04", 
    "Announcer.AM_KillStreak05", 
    "Announcer.AM_KillStreak06", 
    "Announcer.AM_KillStreak07", 
    "Announcer.AM_KillStreak08", 
    "Announcer.AM_KillStreak09", 
    "Announcer.AM_KillStreak10", 
    "Announcer.AM_KillStreak11", 
    "Announcer.AM_LastManAlive02", 
    "Announcer.AM_LastManAlive03", 
    "Announcer.AM_LastManAlive01", 
    "Announcer.AM_LastManAlive04", 
    "Announcer.AM_LastManForfeit01", 
    "Announcer.AM_LastManForfeit02", 
    "Announcer.AM_LastManForfeit03", 
    "Announcer.AM_LastManForfeit04", 
    "Announcer.AM_RoundStartRandom", 
    "Announcer.AM_RoundStart01", 
    "Announcer.AM_RoundStart02", 
    "Announcer.AM_RoundStart03", 
    "Announcer.AM_RoundStart04", 
    "Announcer.AM_TeamScrambleRandom", 
    "Announcer.AM_TeamScramble03", 
    "Announcer.AM_TeamScramble02", 
    "Announcer.AM_TeamScramble01", 
    "Announcer.TrKillTargetRandom", 
    "Announcer.MVM_Manned_Up", 
    "Announcer.MVM_First_Wave_Start", 
    "Announcer.MVM_Wave_Start", 
    "Announcer.MVM_Wave_End", 
    "Announcer.MVM_Wave_Lose", 
    "Announcer.MVM_Final_Wave_Start", 
    "Announcer.MVM_Final_Wave_End", 
    "Announcer.MVM_Manned_Up_Wave_End", 
    "Announcer.MVM_Bomb_Reset", 
    "Announcer.MVM_Bonus", 
    "Announcer.MVM_Get_To_Upgrade", 
    "Announcer.MVM_Robots_Planted", 
    "Announcer.MVM_Tank_Planted", 
    "Announcer.MVM_All_Dead", 
    "Announcer.MVM_Bomb_Alert_Entered", 
    "Announcer.MVM_Bomb_Alert_Near_Hatch", 
    "Announcer.MVM_Bomb_Alert_Deploying", 
    "Announcer.MVM_Sentry_Buster_Alert", 
    "Announcer.MVM_Sentry_Buster_Alert_Another", 
    "Announcer.MVM_Spy_Alert", 
    "Announcer.MVM_Tank_Alert_Spawn", 
    "Announcer.MVM_Tank_Alert_Another", 
    "Announcer.MVM_Tank_Alert_Multiple", 
    "Announcer.MVM_Tank_Alert_Halfway", 
    "Announcer.MVM_Tank_Alert_Halfway_Multiple", 
    "Announcer.MVM_Tank_Alert_Near_Hatch", 
    "Announcer.MVM_Tank_Alert_Deploying", 
    "Announcer.MVM_General_Wave_Start", 
    "Announcer.MVM_General_Destruction", 
    "Announcer.MVM_Game_Over_Loss", 
    "Announcer.SD_Nags_GetFlag", 
    "Announcer.SD_Nags_CapFlag", 
    "Announcer.SD_Rocket_PreLaunch", 
    "Announcer.SD_Rocket_Launched", 
    "Announcer.SD_Rocket_Launched",
    "Announcer.SD_Rocket_Launched",
    "Announcer.SD_Rocket_Crash", 
    "Announcer.SD_OurTeamHasFlag", 
    "Announcer.SD_OurTeamDroppedFlag", 
    "Announcer.SD_OurTeamCapped", 
    "Announcer.SD_OurTeamLaunched", 
    "Announcer.SD_TheirTeamHasFlag", 
    "Announcer.SD_TheirTeamDroppedFlag", 
    "Announcer.SD_TheirTeamCapped", 
    "Announcer.SD_TheirTeamLaunched", 
    "Announcer.SD_TheirFlagOnElevator", 
    "Announcer.SD_OurFlagOnElevator", 
    "Announcer.SD_TheyAreAboutToLaunch", 
    "Announcer.SD_WeAreAboutToLaunch", 
    "Announcer.SD_RoundStart", 
    "Announcer.SD_FlagAvailableIn3", 
    "Announcer.SD_FlagAvailableGo", 
    "Announcer.SD_FlagAboutToReturn", 
    "Announcer.SD_FlagReturned", 
    "Announcer.mvm_another_bomb", 
    "Announcer.mvm_spybot_death", 
    "Announcer.mvm_spybot_death_all", 
    "Announcer.mvm_spybot_death_five", 
    "Announcer.mvm_spybot_death_four", 
    "Announcer.mvm_spybot_death_one", 
    "Announcer.mvm_spybot_death_six", 
    "Announcer.mvm_spybot_death_three", 
    "Announcer.mvm_spybot_death_two", 
    "Announcer.CompGameBeginsFight", 
    "Announcer.CompFinalGameBeginsFight", 
    "Announcer.YourTeamWiped", 
    "Announcer.TheirTeamWiped", 
    "Announcer.TeamWipeRed", 
    "Announcer.TeamWipeBlu", 
    "Announcer.KillingSpreeRed", 
    "Announcer.UnstoppableRed", 
    "Announcer.RampageRed", 
    "Announcer.GodLikeRed", 
    "Announcer.KillingSpreeBlu", 
    "Announcer.UnstoppableBlu", 
    "Announcer.RampageBlu", 
    "Announcer.GodLikeBlu", 
    "Announcer.CompRoundWinBlu", 
    "Announcer.CompRoundWinRed", 
    "Announcer.TieGame", 
    "Announcer.CompMatchWinBlu", 
    "Announcer.CompMatchWinRed", 
    "Announcer.CompRoundStalemate", 
    "Announcer.SummaryScreenWinners", 
    "Announcer.CompSummaryScreenOutlierQuestion", 
    "Announcer.CompSummaryScreenOutlierYes", 
    "Announcer.CompSummaryScreenOutlierNo",
    "Announcer.HowToPlayRD",
    "Announcer.Announcer.Helltower_Blue_Skeleton_King01",
    "Announcer.Announcer.Helltower_Red_Skeleton_King02",
    "Announcer.RoundEnds6seconds"
};

static char weaponList[][] = {
    "airstrike",
    "ambassador",
    "amputator",
    "annihilator",
    "axtinguisher",
    "back_scratcher",
    "backburner",
    "battleaxe",
    "bazaar_bargain",
    "blackbox",
    "claidheamohmor",
    "crusaders_crossbow",
    "degreaser",
    "loose_cannon_explosion",
    "persian_persuader",
    "detonator",
    "disciplinary_action",
    "eternal_reward",
    "force_a_nature",
    "frontier_kill",
    "brass_beast",
    "gloves_running_urgently",
    "guillotine",
    "holymackerel",
    "huntsman",
    "wrench_jag",
    "loch_n_load",
    "long_heatmaker",
    "machina",
    "powerjack",
    "iron_bomber",
    "recorder",
    "rescue_ranger",
    "reserve_shooter",
    "family_business",
    "shahanshah",
    "scorch_shot",
    "shortstop",
    "soda_popper",
    "demoshield",
    "tomislav",
    "panic_attack",
    "ubersaw",
    "the_winger",
    "laser_pointer",
    "grappling_hook",
    "blutsauger",
    "backburner",
    "natascha",
    "gloves",
    "sandman",
    "robot_arm_kill",
    "sledgehammer",
    "paintrain",
    "southern_comfort_kill",
    "maxgun",
    "samrevolver",
    "wrench_golden",
    "tribalkukri",
    "battleneedle",
    "letranger",
    "eternal_reward",
    "sydney_sleeper",
    "bushwacka",
    "fryingpan",
    "headtaker",
    "maxgun",
    "iron_curtain",
    "ullapool_caber",
    "warrior_spirit",
    "candy_cane",
    "boston_basher",
    "steel_fists",
    "lava_axe",
    "lava_bat",
    "warfan",
    "kunai",
    "demokatana",
    "splendid_screen",
    "proto_syringe",
    "solemn_vow",
    "liberty_launcher",
    "market_gardener",
    "saxxy",
    "eviction_notice",
    "cow_mangler",
    "righteous_bison",
    "mantreads",
    "atomizer",
    "scout_sword",
    "mailbox",
    "enforcer",
    "big_earner",
    "the_maul",
    "nonnonviolent_protest",
    "nessieclub",
    "quake_rl",
    "diamondback",
    "widowmaker",
    "short_circuit",
    "unarmed_combat",
    "voodoo_pin",
    "apocofists",
    "pomson",
    "eureka_effect",
    "thirddegree",
    "phlogistinator",
    "manmelter",
    "scotland_shard",
    "sharp_dresser",
    "wrap_assassin",
    "spy_cicle",
    "holiday_punch",
    "black_rose",
    "dumpster_device",
    "lollichop",
    "rainblower",
    "pro_smg",
    "pro_rifle",
    "pep_brawlerblaster",
    "pep_pistol",
    "freedom_staff",
    "psapper",
    "skullbat",
    "memory_maker",
    "ham_shank",
    "golden_fryingpan",
    "the_classic",
    "tide_turner",
    "bread_bite",
    "snack_attack",
    "back_scatter",
    "necro_smasher",
    "crossing_guard",
    "quickiebomb_launcher",
    "dragons_fury",
    "rocketpack",
    "hot_hand",
    "gloves_running_urgently",
    "ai_flamethrower",
    "shooting_star",
    "the_capper",
    "batsaber",
    "giger_counter",
    "prinny_machete"
};

static char objectiveWord[][] = {
    "command center",
    "power beacon",
    "cart",
    "control point",
    "database",
    "base",
    "spawn",
    "manor",
    "cyber-unit",
    "payload",
    "terminus",
    "lazy susan",
    "house",
    "objective",
    "capture point",
    "point",
    "mission",
    "tower",
    "shop",
    "city",
    "field",
    "box",
    "hoard",
    "stash",
    "vault",
    "horse",
    "water tower",
    "flag",
    "pontoon",
    "canopy",
    "shared living space",
    "object",
    "pylon",
    "drummond",
    "reactor core",
    "venue",
    "bucket",
    "kernel",
    "terminal",
    "node",
    "hub",
    "culvert",
    "parking lot",
    "BOTINES",
    "spire",
    "lake",
    "friend",
    "heap",
    "tree",
    "stockade",
    "arcade",
    "supply closet",
    "content/media",
    "wing"
};

static char iconListEx[][] = {
    "plus_sign",
    "minus_sign",
    "dollar_sign",
    "health_icon",
    "timer_icon",
    "shield_kevlar_bright",
    "shield_kevlar",
    "shield_bright",
    "shield",
    "ammo_45",
    "ammo_357",
    "ammo_c4",
    "ammo_57",
    "ammo_sg",
    "ammo_12g",
    "ammo_50",
    "ammo_9mm",
    "ammo_762",
    "ammo_556",
    "ammo_338",
    "item_healthkit",
    "item_armor",
    "item_grenadepack",
    "item_ammopack",
    "obj_attachment_sapper",
    "voice_self",
    "voice_player",
    "obj_status_sentrygun_1",
    "obj_status_sentrygun_2",
    "obj_status_sentrygun_3",
    "obj_status_dispenser",
    "obj_weapon_pickup",
    "obj_status_tele_entrance",
    "obj_status_tele_exit",
    "obj_status_upgrade_1",
    "obj_status_upgrade_2",
    "obj_status_upgrade_3",
    "obj_status_sapper",
    "cappoint_progressbar_teardrop",
    "cappoint_progressbar_teardrop_left",
    "cappoint_progressbar_teardrop_right",
    "obj_status_background_blue",
    "obj_status_background_red",
    "obj_status_background_disabled",
    "obj_status_background_tall_blue"	,
    "obj_status_background_tall_red"	,
    "obj_status_background_tall_disabled",
    "cappoint_progressbar_blocked",
    "crosshair_default",
    "obj_status_alert_background",
    "obj_status_alert_background_tall",
    "obj_status_alert_background_tall_nocolor",
    "obj_status_icon_wrench",
    "obj_status_icon_sapper",
    "progress_bar_blu",
    "progress_bar_red",
    "dispenser_meter_bg_blue",
    "dispenser_meter_bg_red",
    "leaderboard_dominated",
    "leaderboard_streak",
    "leaderboard_streak_dneg",
    "hud_menu_bg",
    "hud_menu_item_bg",
    "hud_menu_item_bg_outline",
    "hud_menu_item_bg_active",
    "hud_menu_scout_red",
    "hud_menu_soldier_red",
    "hud_menu_pyro_red",
    "hud_menu_demoman_red",
    "hud_menu_heavy_red",
    "hud_menu_engineer_red",
    "hud_menu_medic_red",
    "hud_menu_sniper_red",
    "hud_menu_spy_red",
    "hud_menu_scout_blu",
    "hud_menu_soldier_blu",
    "hud_menu_pyro_blu",
    "hud_menu_demoman_blu",
    "hud_menu_heavy_blu",
    "hud_menu_engineer_blu",
    "hud_menu_medic_blu",
    "hud_menu_sniper_blu",
    "hud_menu_spy_blu",
    "hud_menu_sentry_build",
    "hud_menu_dispenser_build",
    "hud_menu_tele_entrance_build",
    "hud_menu_tele_exit_build",
    "ico_metal",
    "ico_demolish",
    "ico_build",
    "ico_key_blank",
    "ico_notify_sixty_seconds",
    "ico_notify_thirty_seconds",
    "ico_notify_ten_seconds",
    "ico_notify_team_switch",
    "ico_notify_flag_dropped",
    "ico_notify_flag_home",
    "ico_notify_flag_home_alt",
    "ico_notify_flag_moving",
    "ico_notify_flag_moving_alt",
    "ico_notify_on_fire",
    "ico_notify_golden_wrench",
    "ico_ghost",
    "ico_kart",
    "ico_notify_highfive"
};

static const char g_QuirkyThoughts[][] = {
    "Well, THAT just happened!",
    "That is SO random!",
    "Now THAT'S Botines-tacular!",
    "Hah! That's a great joke!",
    "I love this map!",
    "LMAO!",
    "Erm, awkward!",
    "Huh, random really DOES equal funny!"
};

static char convars[][] = {
    "sv_alltalk",
    "sv_cheats",
    "sv_gravity",
    "sv_accelerate",
    "sv_airaccelerate",
    "sv_pure",
    "mp_friendlyfire",
    "mp_timelimit",
    "mp_restartgame",
    "host_timescale",
    "tf_bot_quota"
};

static char tips[][] = {
    "Get Botines Bucks by killing enemies, getting achievements, and completing objectives.",
    "Killing an enemy gamer awards you $100. Is it worth it? Heck yeah!",
    "Visit the shopping area outside of spawn to buy new goods!",
    "Please don't procrastinate. Once again. Damn it.",
    "Depleting an enemy gamer's health to zero tends to result in death. Excellent!",
    "Have fun!",
    "The currency here in Botines V isn't dollars or credits, it's Botines Bucks. Cool!",
    "Say 'I LOVE BOTINES!' in chat and receive a free achievement. Epic!",
    "There are 115 achievements and 3 milestones to collect! Can you achieve them all?", //TODO: UPDatTE
    "Head down to the Beach Zone to hangout and relax! It's recently been renovated!",
    "There are many secrets to discover. Keep an eye out!",
    "You can change the size of certain body parts in the shopping area. Be warned, you lose the changes when you die!",
    "You can purchase upgrades in the shopping area. Be warned, you lose the upgrades when you die!",
    "Want a friend to back you up? Purchase a buddy who will always agree with you in the shopping area!",
    "You are now breathing manually. Awesome!!",
    "The fastest way to make a sequel is to directly copy the previous one and start from there. Wowee!",
    "Can't see that sweet green cash on your HUD? That's a custom HUD issue!",
    "Need a great meal and a place to hang? Visit Applebee's in the shopping area, proud sponsor of Botines five years in a row!",
    "Say !ach in chat to get a list of all your epic achievements!",
    "Roll the Dice by saying !rtd in chat. What will you roll?",
    "What time is it? Time for you to say !time in chat and check!"
};

Handle timer = INVALID_HANDLE;

public Plugin myinfo =
{
    name = "Botinesify",
    author = "IRQL_NOT_LESS_OR_EQUAL",
    description = "Inspired by the Botines TF2 Maps by norfolk",
    version = "2026.11.29",
    url = "https://github.com/irql-notlessorequal/Botinesify"
};

public void OnPluginStart()
{
    timer = CreateTimer(1.0, OnTimerEvent, 0, TIMER_REPEAT);
}

public void OnPluginEnd()
{
    if (timer != INVALID_HANDLE)
    {
        CloseHandle(timer);
        timer = INVALID_HANDLE;
    }
}

public Action OnTimerEvent(Handle handle, any data)
{
    static int previous;
    int rng = __RANDOM_INT(0, 110);

    if (rng != previous)
    {
        /* Garbage. */
        if (rng == 0)
            ChaosAnnouncer();
        else if (rng == 10)
            ChaosSummon();
        else if (rng == 20)
            ChaosMessage();
        else if (rng == 30)
            ChaosPartyChat();
        else if (rng == 40)
            ChaosReplay();
        else if (rng == 50)
            ChaosAchievement();
        else if (rng == 60)
            ChaosFakeConVar();
        else if (rng == 70)
            ChaosCartProgress();
        else if (rng == 80)
            ChaosCartSpeed();
        else if (rng == 90)
            ChaosMvMBuyback();
        else if (rng == 100)
            ChaosSpyDisguise();
        else if (rng == 110)
            ChaosGaslight();
    }
        
    /* Always do this. */
    RuinKillFeed();

    previous = rng;
    return Plugin_Continue;
}

void ChaosAnnouncer()
{
    char voline[64];
    Format(voline, sizeof(voline), "%s", AnnouncerVO[__RANDOM_INT(0, sizeof(AnnouncerVO) - 1)]);

    SetVariantString(voline);

    int gamerules = FindEntityByClassname(-1, "tf_gamerules");
    if (gamerules != -1)
        AcceptEntityInput(gamerules, "PlayVO");

    /* Please laugh. */
    if (strcmp(voline, "Announcer.RoundEnds6seconds") == 0)
    {
        CreateTimer(1.0, Timer_PlayRoundEnds7, 0, TIMER_FLAG_NO_MAPCHANGE);
    }
}

void ChaosSummon()
{
    Event fake;

    switch (__RANDOM_INT(0, 10))
    {
        case 0:
            fake = CreateEvent("pumpkin_lord_summoned", true);
        case 3:
            fake = CreateEvent("pumpkin_lord_killed", true);
        case 5:
            fake = CreateEvent("merasmus_summoned", true);
        case 7:
            fake = CreateEvent("merasmus_killed", true);
        case 9:
            fake = CreateEvent("eyeball_boss_summoned", true);
        case 10:
            fake = CreateEvent("eyeball_boss_killed", true);
        default: return;
    }

    fake.SetInt("level", __RANDOM_INT(1, 32767));

    for (int client = 1; client <= MaxClients; client++)
    {
        if (IsClientInGame(client) && !IsFakeClient(client))
        {
            fake.FireToClient(client);
        }
    }

    fake.Cancel();
}

void ChaosPartyChat()
{
    Event fake = CreateEvent("party_chat", true);
    fake.SetString("steamid", "");
    fake.SetString("text", tips[__RANDOM_INT(0, sizeof(tips) - 1)]);
    fake.SetInt("type", 1);

    for (int client = 1; client <= MaxClients; client++)
    {
        if (IsClientInGame(client) && !IsFakeClient(client))
        {
            fake.FireToClient(client);
        }
    }

    fake.Cancel();
}

void ChaosReplay()
{
    static const char time_unit[][] = {
        "seconds","minutes","hours","seconds","minutes","days","weeks",
        "months","years","seconds","minutes","seconds","minutes","decades"
    };

    static const char action_word[][] = {
        "destroyed","captured","trolled","stole","zapped","created","blocked",
        "replayed","parlayed","visited","absconded","bit","deconstructed","sold",
        "attacked","shot","hit","broke","reimagined","photographed","decompleted",
        "rejected","verified","smacked","cancelled","ate","pushed","drew power from",
        "doted upon","thought about","befriended","betrayed","spammed"
    };

    static const char prefix[][] = {
        "OFFICIAL BOTINES V REPLAY:",
        "OFFICIAL BOTINES IV REPLAY:"
    };

    char errorMessage[512];
    int prefixIndex = __RANDOM_INT(0, sizeof(prefix) - 1);

    if (__RANDOM_INT(0, 8) < 1)
    {
        int newlines = __RANDOM_INT(1, 40);
        for (int i = 0; i < newlines; i++)
            StrCat(errorMessage, sizeof(errorMessage), "\n");
    }

    ArrayList playerList = new ArrayList();
    for (int i = 1; i <= MaxClients; i++)
        if (IsClientInGame(i)) playerList.Push(i);

    bool namePlayer = playerList.Length > 0 && __RANDOM_INT(0, 11) < 1;
    if (namePlayer)
    {
        int victim = playerList.Get(__RANDOM_INT(0, playerList.Length - 1));

        char name[MAX_NAME_LENGTH];
        GetClientName(victim, name, sizeof(name));
        Format(errorMessage, sizeof(errorMessage),
            "%s%s\n You know what you did, %s. Botines V remembers. We all do.",
            errorMessage, prefix[prefixIndex], name);
    }
    else
    {
        char obj[64];
        Format(obj, sizeof(obj), "%s", objectiveWord[__RANDOM_INT(0, sizeof(objectiveWord) - 1)]);

        Format(errorMessage, sizeof(errorMessage),
            "%s%s\nDo you remember? %i %s ago, you %s the enemy's %s!",
            errorMessage,
            prefix[prefixIndex],
            __RANDOM_INT(2, 199),
            time_unit[__RANDOM_INT(0, sizeof(time_unit) - 1)],
            action_word[__RANDOM_INT(0, sizeof(action_word) - 1)],
            obj);
    }

    delete playerList;

    Event fake = CreateEvent("replay_servererror", true);
    fake.SetString("error", errorMessage);

    for (int i = 1; i <= MaxClients; i++)
    {
        if (IsClientInGame(i) && !IsFakeClient(i))
        {
            fake.FireToClient(i);
        }
    }

    fake.Cancel();
}

void ChaosAchievement()
{
    static const int ACHIEVMENT_RANGES[][] = {
        {127, 142},
        {145, 145},
        {150, 150},
        {152, 152},
        {154, 156},
        {1001, 1038},
        {1101, 1138},
        {1201, 1238},
        {1301, 1338},
        {1401, 1439},
        {1501, 1539},
        {1601, 1639},
        {1701, 1737},
        {1801, 1838},
        {1901, 1921},
        {2001, 2008},
        {2101, 2101},
        {2201, 2212},
        {2301, 2335},
        {2401, 2412}
    };

    int client = GetRandomClient();
    if (client != 0)
    {
        int achievement;
        int ranges[2];

        achievement = __RANDOM_INT(0, sizeof(ACHIEVMENT_RANGES) - 1);
        ranges      = ACHIEVMENT_RANGES[achievement];

        if (ranges[0] == ranges[1])
            achievement = ranges[0];
        else
            achievement = __RANDOM_INT(ranges[0], ranges[1]);

        Event fake = CreateEvent("achievement_earned", true);
        
        fake.SetInt("player",      client);
        fake.SetInt("achievement", achievement);

        for (int i = 1; i <= MaxClients; i++)
        {
            if (IsClientInGame(i) && !IsFakeClient(i))
            {
                fake.FireToClient(i);
            }
        }

        fake.Cancel();
    }
}

void ChaosFakeConVar()
{
    Event fake = CreateEvent("server_cvar", true);

    char val[12];
    Format(val, sizeof(val), "%d", __RANDOM_INTEGER);

    fake.SetString("cvarname", convars[__RANDOM_INT(0, sizeof(convars) - 1)]);
    fake.SetString("cvarvalue", val);
    
    for (int i = 1; i <= MaxClients; i++)
    {
        if (IsClientInGame(i) && !IsFakeClient(i))
        {
            fake.FireToClient(i);
        }
    }

    fake.Cancel();
}

void ChaosCartProgress()
{
    Event fake = CreateEvent("escort_progress", true);

    fake.SetFloat("progress", view_as<float>(__RANDOM_FLOAT));

    for (int i = 1; i <= MaxClients; i++)
    {
        if (IsClientInGame(i) && !IsFakeClient(i))
        {
            fake.FireToClient(i);
        }
    }

    fake.Cancel();
}

void ChaosCartSpeed()
{
    Event fake = CreateEvent("escort_speed", true);

    fake.SetInt("speed",   __RANDOM_INT(1, 100));
    fake.SetInt("players", __RANDOM_INT(1, MaxClients));

    for (int i = 1; i <= MaxClients; i++)
    {
        if (IsClientInGame(i) && !IsFakeClient(i))
        {
            fake.FireToClient(i);
        }
    }

    fake.Cancel();
}

void ChaosMvMBuyback()
{
    int client = GetRandomClient();
    if (client != 0)
    {
        Event fake = CreateEvent("player_buyback", true);

        fake.SetInt("player", client);
        fake.SetInt("cost",   __RANDOM_INT(-32767, 32767));

        for (int i = 1; i <= MaxClients; i++)
        {
            if (IsClientInGame(i) && !IsFakeClient(i))
            {
                fake.FireToClient(i);
            }
        }

        fake.Cancel();
    }
}

void ChaosSpyDisguise()
{
    Event fake = CreateEvent("localplayer_changedisguise", true);

    fake.SetBool("disguised", true);

    for (int i = 1; i <= MaxClients; i++)
    {
        if (IsClientInGame(i) && !IsFakeClient(i) && IsPlayerAlive(i))
        {
            fake.FireToClient(i);
        }
    }

    fake.Cancel();
}

public Action Timer_PlayRoundEnds7(Handle ignored)
{
    SetVariantString("Announcer.RoundEnds7seconds");
    int gamerules = FindEntityByClassname(-1, "tf_gamerules");
    if (gamerules != -1)
        AcceptEntityInput(gamerules, "PlayVO");
    return Plugin_Stop;
}

void RuinKillFeed()
{
    int killerp, killedp;
    int kill_weapon = __RANDOM_INT(0, sizeof(weaponList) - 1);
    int crit = __RANDOM_INT(0, 2);
    int isKillstreak = __RANDOM_INT(1, 5);
    int duck_streak = 0;
    if (__RANDOM_INT(0, 10) == 7)
        duck_streak = __RANDOM_INT(1, 100);

    ArrayList redList  = new ArrayList();
    ArrayList blueList = new ArrayList();
    ArrayList allList  = new ArrayList();

    for (int i = 1; i <= MaxClients; i++)
    {
        if (!IsClientInGame(i)) continue;
        int team = GetClientTeam(i);
        if      (team == 2) redList.Push(i);
        else if (team == 3) blueList.Push(i);
        allList.Push(i);
    }

    if (allList.Length == 0)
    {
        delete redList;
        delete blueList;
        delete allList;
        return;
    }

    if (redList.Length < 1 || blueList.Length < 1)
    {
        killerp = allList.Get(__RANDOM_INT(0, allList.Length - 1));
        killedp = allList.Get(__RANDOM_INT(0, allList.Length - 1));
    }
    else
    {
        int killerTeam = __RANDOM_INT(2, 3);
        if (killerTeam == 2)
        {
            killerp = redList.Get(__RANDOM_INT(0, redList.Length - 1));
            killedp = blueList.Get(__RANDOM_INT(0, blueList.Length - 1));
        }
        else
        {
            killerp = blueList.Get(__RANDOM_INT(0, blueList.Length - 1));
            killedp = redList.Get(__RANDOM_INT(0, redList.Length - 1));
        }
    }

    delete redList;
    delete blueList;
    delete allList;

    Event fake = CreateEvent("player_death", true);

    fake.SetInt("userid",   GetClientUserId(killedp));
    fake.SetInt("attacker", GetClientUserId(killerp));
    fake.SetString("weapon", weaponList[kill_weapon]);
    fake.SetString("weapon_logclassname", "botines");
    fake.SetInt("assister", -1);
    fake.SetString("assister_fallback", "The Botines Man");
    fake.SetInt("duck_streak_total", duck_streak);
    fake.SetInt("ducks_streaked", 23);
    fake.SetInt("crit_type", crit);

    if (isKillstreak == 3)
    {
        int killstreak = __RANDOM_INT(1, 15);
        fake.SetInt("kill_streak_total", killstreak);
        fake.SetInt("kill_streak_wep", killstreak);
    }

    for(int i = 1; i <= MaxClients; i++)
    {
        if (IsClientInGame(i) && !IsFakeClient(i))
        {
            fake.FireToClient(i);
        }
    }

    fake.Cancel();
}

void SendHudNotificationCustom(const char[] szText,
                               const char[] szIcon, TFTeam nTeam = TFTeam_Unassigned)
{
	BfWrite bf = UserMessageToBfWrite(StartMessageAll("HudNotifyCustom"));
	bf.WriteString(szText);
	bf.WriteString(szIcon);
	bf.WriteByte(view_as<int>(nTeam));
	EndMessage();
}

void ChaosMessage()
{
    int rng = __RANDOM_INT(0, 28);

    char msg[128];
    char icon[64];
    char obj[64];

    Format(icon, 64, "%s", iconListEx[__RANDOM_INT(0, sizeof(iconListEx) - 1)]);
    Format(obj, 64, "%s", objectiveWord[__RANDOM_INT(0, sizeof(objectiveWord) - 1)]);

    switch (rng) {
        case 0:
            Format(msg, 128, "The enemy is approaching our %s!", obj);
        case 1:
            Format(msg, 128, "The enemy's %s is almost up!", obj);
        case 2:
            Format(msg, 128, "Defend our %s!", obj);
        case 3:
            Format(msg, 128, "Hurry! Their %s is at %f HP!", obj, (view_as<float>(__RANDOM_FLOAT) * 100.0));
        case 4: {
            Format(icon, 64, "hud_taunt_hint");
            Format(msg, 128, "Why not take a BOTINES-FIVE-TASTIC screencap?");
        }
        case 5: {
            Format(icon, 64, "ico_ghost");
            Format(msg, 128, "An enemy is here!");
        }
        case 6: {
            Format(icon, 64, "cappoint_progressbar_teardrop");
            Format(msg, 128, "Worldwide incidents are being reported.");
        }
        case 7: {
            Format(icon, 64, "hud_menu_engineer_blu");
            Format(msg, 128, "The Engineer says: Hey how's it going?");
        }
        case 8: {
            Format(icon, 64, "hud_menu_spy_red");
            Format(msg, 128, "TURN AROUND!");
        }
        case 9: {
            Format(icon, 64, "ammo_sg");
            Format(msg, 128, "sg");
        }
        case 10:
            Format(msg, 128, "The cart has almost reached the %s!", obj);
        case 11:
            Format(msg, 128, "Our %s could use some love. You should head [NORTH] and go check on it.", obj);
        case 12: {
            Format(icon, 64, "ico_ghost");
            Format(msg, 128, "The ghosts are haunting our %s!", obj);
        }
        case 13: {
            Format(icon, 64, "obj_weapon_pickup");
            Format(msg, 128, "Use your weapon to attack the Player Avatars of your opposing gamers.");
        }
        case 14:
            Format(msg, 128, "Our %s is reaching critical levels!!", obj);
        case 15:
            Format(msg, 128, "The enemy is trying to subdue our %s, show them who's boss!", obj);
        case 16:
            Format(msg, 128, "The enemy's %s is ready for pickup! Go!", obj);
        case 17:
            Format(msg, 128, "Look out! A new %s is entering the Eastern Stage!", obj);
        case 18:
            Format(msg, 128, "Proceed to Area H immediately, the %s is now available to parlay!", obj);
        case 19: {
            Format(icon, 64, "voice_self");
            Format(msg, 128, "Excessive levels of radiation detected!");
        }
        case 20:
            Format(msg, 128, "The %s began pestering you!", obj);
        case 21:
            Format(msg, 128, "Press [Q] to extract the %s!", obj);
        case 22: {
            Format(icon, 64, "voice_self");
            Format(msg, 128, "bmann4122 requests: Come help me secure the %s! ACCEPT? >[Y] [N]", obj);
        }
        case 23:
            Format(msg, 128, "What? Can you speak up? I didn't hear you!");
        case 24: {
            Format(icon, 64, "hud_menu_pyro_blu");
            Format(msg, 128, "Chat with other players to make meaningful connections that last a lifetime!");
        }
        case 25:
            Format(msg, 128, "Bro is literally the %s", obj);
        case 26:
            Format(msg, 128, "I know this is unrelated but I really need your help right now");
        case 27:
            Format(msg, 128, "Did you see that? That was crazy!");
        case 28:
            Format(msg, 128, "Overload Mode will be activated in 45 seconds. Good luck!");
    }

    SendHudNotificationCustom(msg, icon, TFTeam_Unassigned);
}

void ChaosGaslight()
{
    for (int client = 1; client <= MaxClients; client++)
    {
        if (IsClientInGame(client))
        {
            int type = __RANDOM_INT(0, 10);
            switch (type)
            {
                case 3:
                {
                    EmitGameSoundToClient(client, "Jumpscare.Spy");
                }

                case 5:
                {
                    EmitGameSoundToClient(client, "Jumpscare.Alert");
                }

                case 7:
                {
                    char playerName[MAX_NAME_LENGTH];
                    GetClientName(client, playerName, sizeof(playerName));
                    int randomIndex = __RANDOM_INT(0, sizeof(g_QuirkyThoughts) - 1);
                    PrintToChat(client, "\x07CAC6CF%s's thoughts\x01 :  %s", playerName, g_QuirkyThoughts[randomIndex]);
                }

                case 9:
                {
                    if (IsPlayerAlive(client))
                    {
                        SDKHooks_TakeDamage(client, 0, 0, 999999.0, DMG_GENERIC, -1, NULL_VECTOR, NULL_VECTOR);
                        PrintCenterText(client, "Uh oh! You died of Botines Disease.");
                    }
                }
            }
        }
    }
}

stock int GetRandomClient()
{
    int[] clients = new int[MaxClients];
    int count = 0;

    for (int i = 1; i <= MaxClients; i++)
    {
        if (IsClientInGame(i))
        {
            clients[count++] = i;
        }
    }

    if (count == 0)
    {
        return 0;
    }
    else
    {
        return clients[__RANDOM_INT(0, count - 1)];
    }
}