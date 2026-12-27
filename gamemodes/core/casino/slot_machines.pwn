
new 
    bool: p_AutoSpin				[ MAX_PLAYERS char ],
    p_SafeHelperTimer				[ MAX_PLAYERS ] = { -1, ... };

/* ** Definitions ** */
#define MAX_MACHINES 				54 // Placed top because of textdraws (TEMPORARY / HOTFIX)
#define MAX_SLOT_POOLS				( 3 )
#define POOL_ENTITIES				( 5 )

/* ** Constants ** */

// Gewinne ab diesem Betrag werden allen Spielern gemeldet
#define CASINO_NEWS_MIN 			( 100000 )

enum E_SLOT_ODD_DATA
{
	E_ENTRY_FEE,
    E_SAMPLE_SIZE,
    E_SINGLE_BRICK[2],
    E_GOLD_BELLS[2],
	E_CHERRY[2], 
    E_GRAPES[2], 
    E_69[2],
	E_PAYOUTS[5]
};

// Ohne Jackpot gehen im Schnitt 74 bis 80 Prozent der Einsaetze an die Spieler zurueck, dazu 5 Prozent in den Jackpot.
new const
	g_slotOddsPayout[ ] [ E_SLOT_ODD_DATA ] =
	{
		// Entry Fee 	Probability		{Single Brick}	{Gold Bells}	{Cherry}			{Grapes}				{69}				Payouts (Single brick, gold bells, etc...)
		{ 50000,        50000,          { 1, 400 },     { 401, 1199},   { 1200, 2797 },     { 2798, 10787 },     	{ 10788, 26767 },   { 1000000, 500000, 250000, 50000, 25000 } },
		{ 25000,		100000,			{ 1, 799 },	    { 800, 2397 },	{ 2398, 6392 },	    { 6393, 22372 },		{ 22373, 54332 },	{ 500000, 250000, 100000, 25000, 12500 } },
		{ 10000,		62500,			{ 1, 994 },	    { 995, 2982 },	{ 2983, 6957 },	    { 6958, 16895 },		{ 16896, 36770 },	{ 100000, 50000, 25000, 10000, 5000 } },
		{ 5000, 		40000,			{ 1, 596 },		{ 597, 1788 },	{ 1789, 4768 },		{ 4769, 10728 },		{ 10729, 22648 },	{ 50000, 25000, 10000, 5000, 2500 } },
		{ 2500, 		40000,			{ 1, 596 },		{ 597, 1788 },	{ 1789, 4768 },		{ 4769, 10728 },		{ 10729, 22648 },	{ 25000, 12500, 5000, 2500, 1250 } },
		{ 1000, 		40000,			{ 1, 596 },		{ 597, 1788 },	{ 1789, 4768 },		{ 4769, 10728 },		{ 10729, 22648 },	{ 10000, 5000, 2000, 1000, 500 } },
		{ 500, 			40000,			{ 1, 596 },		{ 597, 1788 },	{ 1789, 4768 },		{ 4769, 10728 },		{ 10729, 22648 },	{ 5000, 2500, 1000, 500, 250 } }
	}
;

// Jackpot je Casino. Die Chance pro Dreh ist Einsatz / E_JACKPOT_ODDS, ein hoeherer Einsatz trifft also oefter.
// Jeder Dreh legt 5 Prozent des Einsatzes in den Topf (bis E_JACKPOT_MAX), nach einem Treffer beginnt er bei E_JACKPOT_START.
#define CASINO_JACKPOT_SHARE 		( 20 ) // Einsatz / 20 = 5 Prozent

enum E_CASINO_POOL_CONFIG
{
	E_POOL_NAME[ 24 ],			E_JACKPOT_ODDS,					E_JACKPOT_START,
	E_JACKPOT_MAX
};

new const
	g_casinoPoolConfig[ MAX_SLOT_POOLS ] [ E_CASINO_POOL_CONFIG ] =
	{
		{ "Caligula's Palace",		25000000,		250000,			3000000 },
		{ "The Four Dragons",		2500000,		25000,			300000 },
		{ "Visage Casino",			250000000,		1000000,		30000000 }
	}
;

// Standorte aller Automaten. In Caligula's Palace und The Four Dragons sind es die Automaten aus dem Originalspiel.
enum E_SLOT_SPAWN_DATA
{
	E_SPAWN_POOL,				E_SPAWN_FEE,
	Float: E_SPAWN_X,			Float: E_SPAWN_Y,				Float: E_SPAWN_Z,
	Float: E_SPAWN_A
};

new const
	g_slotmachineSpawns[ ] [ E_SLOT_SPAWN_DATA ] =
{
	// Caligula's Palace
	{ 0,  2500, 2218.6328, 1588.0781, 1006.7656, 0.000 },
	{ 0,  2500, 2218.6641, 1588.6016, 1006.7656, 180.000 },
	{ 0,  2500, 2218.6328, 1592.3828, 1006.7656, 0.000 },
	{ 0,  2500, 2218.6641, 1592.9062, 1006.7656, 180.000 },
	{ 0,  2500, 2217.5469, 1603.8984, 1006.7656, 90.000 },
	{ 0,  2500, 2221.2031, 1603.8984, 1006.7656, 90.000 },
	{ 0,  2500, 2217.0234, 1603.9297, 1006.7656, 270.000 },
	{ 0,  2500, 2220.6797, 1603.9297, 1006.7656, 270.000 },
	{ 0,  5000, 2269.7734, 1606.6484, 1006.7656, 90.000 },
	{ 0,  5000, 2273.8203, 1606.6484, 1006.7656, 90.000 },
	{ 0,  5000, 2269.2500, 1606.6797, 1006.7656, 270.000 },
	{ 0,  5000, 2273.2969, 1606.6797, 1006.7656, 270.000 },
	{ 0,  5000, 2255.1562, 1609.6016, 1006.7656, 0.000 },
	{ 0,  5000, 2255.1875, 1610.1250, 1006.7656, 180.000 },
	{ 0,  5000, 2255.1562, 1613.6484, 1006.7656, 0.000 },
	{ 0,  5000, 2255.1875, 1614.1719, 1006.7656, 180.000 },
	{ 0,  2500, 2218.6328, 1614.2266, 1006.7656, 0.000 },
	{ 0,  2500, 2218.6641, 1614.7500, 1006.7656, 180.000 },
	{ 0,  5000, 2255.1562, 1617.5469, 1006.7656, 0.000 },
	{ 0,  5000, 2255.1875, 1618.0703, 1006.7656, 180.000 },
	{ 0,  2500, 2218.6328, 1618.5625, 1006.7656, 0.000 },
	{ 0,  2500, 2218.6641, 1619.0859, 1006.7656, 180.000 },
	// The Four Dragons
	{ 1,   500, 1957.7188, 987.1953, 992.9844, 33.766 },
	{ 1,   500, 1957.4453, 987.6719, 992.9844, 213.766 },
	{ 1,   500, 1962.4062, 991.8750, 992.9844, 55.243 },
	{ 1,   500, 1961.9609, 992.2031, 992.9844, 235.243 },
	{ 1,   500, 1965.1016, 998.3047, 992.9844, 79.102 },
	{ 1,   500, 1964.5703, 998.4531, 992.9844, 259.102 },
	{ 1,  1000, 1964.5469, 1037.2812, 992.9844, 281.654 },
	{ 1,  1000, 1965.0938, 1037.3516, 992.9844, 101.654 },
	{ 1,  1000, 1961.9219, 1043.3594, 992.9844, 303.766 },
	{ 1,  1000, 1962.3984, 1043.6328, 992.9844, 123.766 },
	{ 1,  1000, 1957.3203, 1047.9766, 992.9844, 325.243 },
	{ 1,  1000, 1957.6562, 1048.4141, 992.9844, 145.243 },
	// Visage Casino
	{ 2, 25000, 2597.9470, 1588.0240, 1506.7524, 0.000 },
	{ 2, 25000, 2597.9470, 1594.0240, 1506.7524, 0.000 },
	{ 2, 25000, 2597.9470, 1619.0370, 1506.7524, 180.000 },
	{ 2, 25000, 2597.9470, 1613.0370, 1506.7524, 180.000 },
	{ 2, 25000, 2597.9070, 1618.5050, 1506.7524, 0.000 },
	{ 2, 25000, 2597.9070, 1612.5020, 1506.7524, 0.000 },
	{ 2, 25000, 2597.9670, 1594.5439, 1506.7524, 180.000 },
	{ 2, 25000, 2597.9670, 1588.5530, 1506.7524, 180.000 },
	{ 2, 10000, 2608.9080, 1618.5050, 1506.7524, 0.000 },
	{ 2, 10000, 2608.9480, 1613.0370, 1506.7524, 180.000 },
	{ 2, 10000, 2608.9080, 1612.5020, 1506.7524, 0.000 },
	{ 2, 10000, 2608.9680, 1594.5439, 1506.7524, 180.000 },
	{ 2, 10000, 2608.9480, 1594.0240, 1506.7524, 0.000 },
	{ 2, 10000, 2608.9680, 1588.5530, 1506.7524, 180.000 },
	{ 2, 10000, 2608.9480, 1588.0240, 1506.7524, 0.000 },
	{ 2, 10000, 2608.9360, 1619.0370, 1506.7524, 180.000 },
	{ 2, 50000, 2587.2729, 1609.0310, 1506.7476, 0.000 },
	{ 2, 50000, 2587.0730, 1615.5920, 1506.7476, 270.000 },
	{ 2, 50000, 2587.3030, 1609.5620, 1506.7476, 180.000 },
	{ 2, 50000, 2587.6030, 1615.5620, 1506.7476, 90.000 }
};

/* ** Variables ** */
enum E_SLOT_MACHINE_DATA
{
	E_SPIN[ 3 ], 				E_ACTIVE,
	Float: E_X, 				Float: E_Y, 					Float: E_Z,
	Float: E_A, 				Float: E_SPIN_ROTATE[ 3 ], 		Float: E_RANDOM_ROTATE[ 3 ],
	E_TIMER, 					bool: E_ROLLING,				E_POOL_ID,
	E_ENTRY_FEE
};

enum E_CASINO_POOL_DATA
{
	E_SQL_ID,					E_TOTAL_WINNINGS,				E_TOTAL_GAMBLED,
	E_POOL,						E_OBJECT[ POOL_ENTITIES ],		Text3D: E_LABEL[ POOL_ENTITIES ]
};

new
	g_slotmachineData				[ MAX_MACHINES ] [ E_SLOT_MACHINE_DATA ],
	g_slotmachineColors				[ ] [ ] = {
		{ "ld_slot:bar2_o" }, { "ld_slot:r_69" }, { "ld_slot:bar1_o" }, { "ld_slot:bell" }, { "ld_slot:cherry" }, { "ld_slot:grapes" }, { "ld_slot:cherry" }, { "ld_slot:grapes" }, { "ld_slot:bell" }, { "ld_slot:r_69" },
		{ "ld_slot:bell" }, { "ld_slot:bar1_o" }, { "ld_slot:cherry" }, { "ld_slot:grapes" }, { "ld_slot:r_69" }, { "ld_slot:grapes" }, { "ld_slot:bell" }, { "ld_slot:cherry" }, { "ld_slot:bar2_o" }
	},
	g_slotmachineTypes				[ sizeof( g_slotmachineColors ) ] = { 0, 5, 1, 2, 3, 4, 3, 4, 2, 5, 2, 1, 3, 4, 5, 4, 2, 3, 0 },
	p_usingSlotMachine				[ MAX_PLAYERS ] = { -1, ... },

	// Casino pools
	g_casinoPoolData 				[ MAX_SLOT_POOLS ] [ E_CASINO_POOL_DATA ],

	// Iterator
	Iterator: SlotMachines 			< MAX_MACHINES >,
	Iterator: CasinoPool 			< MAX_SLOT_POOLS >,

	// Textdraws
	Text:  g_SlotMachineOneTD		[ MAX_MACHINES ] = { Text: INVALID_TEXT_DRAW, ... },
	Text:  g_SlotMachineTwoTD		[ MAX_MACHINES ] = { Text: INVALID_TEXT_DRAW, ... },
	Text:  p_SlotMachineFigureTD 	[ MAX_MACHINES ] = { Text: INVALID_TEXT_DRAW, ... },
	Text:  g_SlotMachineThreeTD		[ MAX_MACHINES ] = { Text: INVALID_TEXT_DRAW, ... },
	Text:  g_SlotMachineBoxTD		[ 2 ] = { Text: INVALID_TEXT_DRAW, ... }
;

/* ** Forwards ** */
public OnPlayerUseSlotMachine( playerid, slotid, first_combo, second_combo, third_combo );

/* ** Hooks ** */
SlotMachines_Init( )
{
	// Jackpots und Automaten stehen fest, die Datenbank merkt sich nur den Stand der Jackpots
	for ( new poolid = 0; poolid < MAX_SLOT_POOLS; poolid ++ )
	{
		g_casinoPoolData[ poolid ] [ E_POOL ] = g_casinoPoolConfig[ poolid ] [ E_JACKPOT_START ];
		CreateCasinoPool( poolid );
	}

	for ( new i = 0; i < sizeof( g_slotmachineSpawns ); i ++ )
		CreateSlotMachine( g_slotmachineSpawns[ i ] [ E_SPAWN_POOL ], g_slotmachineSpawns[ i ] [ E_SPAWN_FEE ], g_slotmachineSpawns[ i ] [ E_SPAWN_X ], g_slotmachineSpawns[ i ] [ E_SPAWN_Y ], g_slotmachineSpawns[ i ] [ E_SPAWN_Z ], g_slotmachineSpawns[ i ] [ E_SPAWN_A ] );

	printf( "[CASINO]: %d Spielautomaten erstellt.", Iter_Count(SlotMachines) );

	mysql_tquery( sqlHandle, "CREATE TABLE IF NOT EXISTS `casino_pools` (`id` int(11) NOT NULL AUTO_INCREMENT, `pool_type` varchar(32) NOT NULL, `POOL` int(11) NOT NULL DEFAULT 0, `TOTAL_WINNINGS` int(11) NOT NULL DEFAULT 0, `TOTAL_GAMBLED` int(11) NOT NULL DEFAULT 0, PRIMARY KEY (`id`)) ENGINE=InnoDB" );
	mysql_tquery( sqlHandle, "SHOW COLUMNS FROM `casino_pools` LIKE 'POOL'", "OnCasinoPoolsCheck" );

	// load textdraws
	for ( new i = 0; i < MAX_MACHINES; i ++ )
	{
		p_SlotMachineFigureTD[ i ] = TextDrawCreate(324.000000, 307.000000, "$20,000");
		TextDrawAlignment(p_SlotMachineFigureTD[ i ], TEXT_DRAW_ALIGN_CENTER);
		TextDrawBackgroundColour(p_SlotMachineFigureTD[ i ], 255);
		TextDrawFont(p_SlotMachineFigureTD[ i ], TEXT_DRAW_FONT_3);
		TextDrawLetterSize(p_SlotMachineFigureTD[ i ], 0.250000, 1.100000);
		TextDrawColour(p_SlotMachineFigureTD[ i ], -1);
		TextDrawSetOutline(p_SlotMachineFigureTD[ i ], 1);
		TextDrawSetProportional(p_SlotMachineFigureTD[ i ], true);

		g_SlotMachineOneTD[ i ] = TextDrawCreate(222.000000, 324.000000, "ld_slot:bar1_o");
		TextDrawBackgroundColour(g_SlotMachineOneTD[ i ], 255);
		TextDrawFont(g_SlotMachineOneTD[ i ], TEXT_DRAW_FONT_SPRITE_DRAW);
		TextDrawLetterSize(g_SlotMachineOneTD[ i ], 0.500000, 0.399999);
		TextDrawColour(g_SlotMachineOneTD[ i ], -1);
		TextDrawSetOutline(g_SlotMachineOneTD[ i ], 0);
		TextDrawSetProportional(g_SlotMachineOneTD[ i ], true);
		TextDrawSetShadow(g_SlotMachineOneTD[ i ], 1);
		TextDrawUseBox(g_SlotMachineOneTD[ i ], true);
		TextDrawBoxColour(g_SlotMachineOneTD[ i ], 255);
		TextDrawTextSize(g_SlotMachineOneTD[ i ], 66.000000, 77.000000);

		g_SlotMachineTwoTD[ i ] = TextDrawCreate(292.000000, 324.000000, "ld_slot:bar1_o");
		TextDrawBackgroundColour(g_SlotMachineTwoTD[ i ], 255);
		TextDrawFont(g_SlotMachineTwoTD[ i ], TEXT_DRAW_FONT_SPRITE_DRAW);
		TextDrawLetterSize(g_SlotMachineTwoTD[ i ], 0.500000, 0.399999);
		TextDrawColour(g_SlotMachineTwoTD[ i ], -1);
		TextDrawSetOutline(g_SlotMachineTwoTD[ i ], 0);
		TextDrawSetProportional(g_SlotMachineTwoTD[ i ], true);
		TextDrawSetShadow(g_SlotMachineTwoTD[ i ], 1);
		TextDrawUseBox(g_SlotMachineTwoTD[ i ], true);
		TextDrawBoxColour(g_SlotMachineTwoTD[ i ], 255);
		TextDrawTextSize(g_SlotMachineTwoTD[ i ], 66.000000, 77.000000);

		g_SlotMachineThreeTD[ i ] = TextDrawCreate(362.000000, 324.000000, "ld_slot:bar1_o");
		TextDrawBackgroundColour(g_SlotMachineThreeTD[ i ], 255);
		TextDrawFont(g_SlotMachineThreeTD[ i ], TEXT_DRAW_FONT_SPRITE_DRAW);
		TextDrawLetterSize(g_SlotMachineThreeTD[ i ], 0.500000, 0.399999);
		TextDrawColour(g_SlotMachineThreeTD[ i ], -1);
		TextDrawSetOutline(g_SlotMachineThreeTD[ i ], 0);
		TextDrawSetProportional(g_SlotMachineThreeTD[ i ], true);
		TextDrawSetShadow(g_SlotMachineThreeTD[ i ], 1);
		TextDrawUseBox(g_SlotMachineThreeTD[ i ], true);
		TextDrawBoxColour(g_SlotMachineThreeTD[ i ], 255);
		TextDrawTextSize(g_SlotMachineThreeTD[ i ], 66.000000, 77.000000);
	}

	g_SlotMachineBoxTD[ 0 ] = TextDrawCreate(220.000000, 322.000000, "_");
	TextDrawBackgroundColour(g_SlotMachineBoxTD[ 0 ], 255);
	TextDrawLetterSize(g_SlotMachineBoxTD[ 0 ], 0.500000, 7.000000);
	TextDrawUseBox(g_SlotMachineBoxTD[ 0 ], true);
	TextDrawBoxColour(g_SlotMachineBoxTD[ 0 ], 112);
	TextDrawTextSize(g_SlotMachineBoxTD[ 0 ], 430.000000, 3.000000);

	g_SlotMachineBoxTD[ 1 ] = TextDrawCreate(220.000000, 306.000000, "_");
	TextDrawBackgroundColour(g_SlotMachineBoxTD[ 1 ], 255);
	TextDrawLetterSize(g_SlotMachineBoxTD[ 1 ], 0.500000, 1.400000);
	TextDrawUseBox(g_SlotMachineBoxTD[ 1 ], true);
	TextDrawBoxColour(g_SlotMachineBoxTD[ 1 ], 238);
	TextDrawTextSize(g_SlotMachineBoxTD[ 1 ], 430.000000, -18.000000);
	return 1;
}

SlotMachines_OnPlayerKeyStateChange( playerid, KEY:newkeys, KEY:oldkeys )
{
	new
		machineid = p_usingSlotMachine[ playerid ];

	if ( IsPlayerInCasino( playerid ) )
	{
		// Gambling Slots
		if ( machineid != -1 )
		{
			if ( GetDistanceFromPlayerSquared( playerid, g_slotmachineData[ machineid ] [ E_X ], g_slotmachineData[ machineid ] [ E_Y ], g_slotmachineData[ machineid ] [ E_Z ] ) > 4.0 ) // Squared
				return StopPlayerUsingSlotMachine( playerid );

			if ( PRESSED( KEY_JUMP ) ) {
				if ( ( p_AutoSpin{ playerid } = ! p_AutoSpin{ playerid } ) == true )
					TriggerPlayerSlotMachine( playerid, machineid );

				return SendServerMessage( playerid, "Du hast Autospin für diesen Spielautomaten %s.", p_AutoSpin{ playerid } ? ( "aktiviert" ) : ( "deaktiviert" ) );
			}

			if ( PRESSED( KEY_SPRINT ) ) {
				TriggerPlayerSlotMachine( playerid, machineid );
			}

			if ( PRESSED( KEY_SECONDARY_ATTACK ) )
			{
				if ( g_slotmachineData[ machineid ] [ E_ROLLING ] )
					return SendError( playerid, "Warte bis dein Zug beendet ist." );

				return StopPlayerUsingSlotMachine( playerid );
			}
		}
		else
		{
			if ( PRESSED( KEY_SECONDARY_ATTACK ) )
			{
				new
					id = GetClosestSlotMachine( playerid );

				if ( id != -1 )
				{
					new Float: X = g_slotmachineData[ id ] [ E_X ] + floatcos( g_slotmachineData[ id ] [ E_A ] - 90, degrees );
					new Float: Y = g_slotmachineData[ id ] [ E_Y ] + floatsin( g_slotmachineData[ id ] [ E_A ] - 90, degrees );
					new Float: Z;

					if ( IsPlayerInRangeOfPoint( playerid, 1.0, X, Y, g_slotmachineData[ id ] [ E_Z ] ) && GetPlayerPos( playerid, Z, Z, Z ) )
					{
						if ( GetPlayerMoneyEx( playerid ) < g_slotmachineData[ id ] [ E_ENTRY_FEE ] )
						{
							PlayerPlaySound( playerid, 1055, 0.0, 0.0, 0.0 );
							return SendError( playerid, "Du benötigst mind. %s um an diesem Automaten zu spielen.", cash_format( g_slotmachineData[ id ] [ E_ENTRY_FEE ] ) );
						}

						foreach ( new i : Player ) if ( i != playerid && p_usingSlotMachine[ i ] == id )
							return SendError( playerid, "Dieser Spielautomat ist gerade besetzt." );

						if ( g_slotmachineData[ id ] [ E_ROLLING ] )
							return SendError( playerid, "Dieser Spielautomat läuft noch." );

						p_AutoSpin{ playerid } = false;
						p_usingSlotMachine[ playerid ] = id;

						SetPlayerPos( playerid, X, Y, Z );
						TogglePlayerControllable( playerid, false );
						SetPlayerFacingAngle( playerid, g_slotmachineData[ id ] [ E_A ] );

						TextDrawSetString( g_SlotMachineOneTD[ id ], g_slotmachineColors[ floatround( floatfract( g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 0 ] / 360 ) * 18 ) ] );
						TextDrawShowForPlayer( playerid, g_SlotMachineOneTD[ id ] );

						TextDrawSetString( g_SlotMachineTwoTD[ id ], g_slotmachineColors[ floatround( floatfract( g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 1 ] / 360 ) * 18 ) ] );
						TextDrawShowForPlayer( playerid, g_SlotMachineTwoTD[ id ] );

						TextDrawSetString( g_SlotMachineThreeTD[ id ], g_slotmachineColors[ floatround( floatfract( g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 2 ] / 360 ) * 18 ) ] );
						TextDrawShowForPlayer( playerid, g_SlotMachineThreeTD[ id ] );

						TextDrawSetString( p_SlotMachineFigureTD[ id ], sprintf( "~y~~h~%s", cash_format( g_slotmachineData[ id ] [ E_ENTRY_FEE ] ) ) );
						TextDrawShowForPlayer( playerid, p_SlotMachineFigureTD[ id ] );

						TextDrawShowForPlayer( playerid, g_SlotMachineBoxTD[ 0 ] );
						TextDrawShowForPlayer( playerid, g_SlotMachineBoxTD[ 1 ] );

						KillTimer( p_SafeHelperTimer[ playerid ] ), p_SafeHelperTimer[ playerid ] = -1; // Stop safe helper
						return ShowPlayerHelpDialog( playerid, 0, "~y~~h~~k~~PED_SPRINT~~w~ - Spielen~n~~y~~h~~k~~PED_JUMPING~~w~ - Autospin verwalten~n~~y~~h~~k~~VEHICLE_ENTER_EXIT~~w~ - Verlassen" );
					}
				}
			}
		}
	}
	return 1;
}

SlotMachines_OnPlayerDisconnect( playerid )
{
	p_usingSlotMachine[ playerid ] = -1;
	return 1;
}

SlotMachines_OnPlayerDeath( playerid )
{
    StopPlayerUsingSlotMachine( playerid );
	return 1;
}

/* ** Commands ** */
CMD:jackpots( playerid, params[ ] )
{
    new szBigString[256];
	for ( new poolid = 0; poolid < MAX_SLOT_POOLS; poolid ++ )
		strcat( szBigString, sprintf( "%s\t"COL_GREEN"%s\n", g_casinoPoolConfig[ poolid ] [ E_POOL_NAME ], cash_format( g_casinoPoolData[ poolid ] [ E_POOL ] ) ) );

	ShowPlayerDialog( playerid, DIALOG_NULL, DIALOG_STYLE_TABLIST, ""COL_GOLD"Jackpots", szBigString, "Okay", "" );
	return 1;
}

/* ** Callbacks ** */
public OnPlayerUseSlotMachine( playerid, slotid, first_combo, second_combo, third_combo )
{
	new
		poolid = g_slotmachineData[ slotid ] [ E_POOL_ID ];

	if ( ! Iter_Contains( CasinoPool, poolid ) )
		return SendError( playerid, "Fehler beim Spielautomaten! (0xFF33)" );

	// check combinations
	// printf("%s (%d, %d, %d)", ReturnPlayerName( playerid ), first_combo, second_combo, third_combo);
	if ( first_combo == second_combo && first_combo == third_combo )
	{
		new
			iNetWin;

		if ( first_combo == 0 )
		{
			// Jackpot: Topf auszahlen und neu beginnen
			iNetWin = g_casinoPoolData[ poolid ] [ E_POOL ];
			g_casinoPoolData[ poolid ] [ E_POOL ] = g_casinoPoolConfig[ poolid ] [ E_JACKPOT_START ];
			UpdateCasinoPoolData( poolid, .total_win = iNetWin );
			SaveCasinoPool( poolid );

			foreach ( new i : Player ) {
				SendClientMessage( i, -1, ""COL_GREY"[CASINO]{FFFFFF} %s(%d) hat den "COL_GOLD"JACKPOT von %s"COL_WHITE" im %s geknackt!", ReturnPlayerName( playerid ), playerid, cash_format( iNetWin ), g_casinoPoolConfig[ poolid ] [ E_POOL_NAME ] );
			}
		}
		else
		{
			iNetWin = g_slotOddsPayout[ GetSlotOddsID( g_slotmachineData[ slotid ] [ E_ENTRY_FEE ] ) ] [ E_PAYOUTS ] [ first_combo - 1 ];
			UpdateCasinoPoolData( poolid, .total_win = iNetWin );

			if ( iNetWin >= CASINO_NEWS_MIN ) {
				foreach ( new i : Player ) {
					SendClientMessage( i, -1, ""COL_GREY"[CASINO]{FFFFFF} %s(%d) hat "COL_GOLD"%s"COL_WHITE" im %s am Spielautomaten gewonnen!", ReturnPlayerName( playerid ), playerid, cash_format( iNetWin ), g_casinoPoolConfig[ poolid ] [ E_POOL_NAME ] );
				}
			} else {
				SendServerMessage( playerid, "Glückwunsch, du hast "COL_GOLD"%s"COL_WHITE" gewonnen!", cash_format( iNetWin ) );
			}
		}

		// give the cash
		GivePlayerMoneyEx( playerid, iNetWin );
		PlayerPlaySound( playerid, 4201, 0.0, 0.0, 0.0 ); // Coin fall
		GameTextForPlayer( playerid, "~w~~h~Gewinner!", 5000, 6 );
	}
	else GameTextForPlayer( playerid, "~w~~h~Kein Gewinn!", 2500, 6 );

	// autospin
	if ( p_AutoSpin{ playerid } )
		TriggerPlayerSlotMachine( playerid, slotid );

	return 1;
}

/* ** SQL Threads ** */
forward OnCasinoPoolsCheck( );
public OnCasinoPoolsCheck( )
{
	new
		rows;

	cache_get_row_count( rows );

	// aeltere Tabelle ohne die Spalten des Casinos
	if ( ! rows )
		mysql_tquery( sqlHandle, "ALTER TABLE `casino_pools` ADD COLUMN `POOL` int(11) NOT NULL DEFAULT 0, ADD COLUMN `TOTAL_WINNINGS` int(11) NOT NULL DEFAULT 0, ADD COLUMN `TOTAL_GAMBLED` int(11) NOT NULL DEFAULT 0" );

	mysql_tquery( sqlHandle, "SELECT `id`, `POOL`, `TOTAL_WINNINGS`, `TOTAL_GAMBLED` FROM `casino_pools` WHERE `id` BETWEEN 1 AND 3", "OnCasinoPoolsLoad" );
	return 1;
}

forward OnCasinoPoolsLoad( );
public OnCasinoPoolsLoad( )
{
	new
	    rows, poolid, pool;

    cache_get_row_count( rows );

	for ( new i = 0; i < rows; i ++ )
	{
		cache_get_value_name_int( i, "id", poolid );
		poolid --; // in der Datenbank ab 1

		if ( ! ( 0 <= poolid < MAX_SLOT_POOLS ) )
			continue;

		cache_get_value_name_int( i, "POOL", pool );
		cache_get_value_name_int( i, "TOTAL_WINNINGS", g_casinoPoolData[ poolid ] [ E_TOTAL_WINNINGS ] );
		cache_get_value_name_int( i, "TOTAL_GAMBLED", g_casinoPoolData[ poolid ] [ E_TOTAL_GAMBLED ] );

		g_casinoPoolData[ poolid ] [ E_POOL ] = clamp( pool, g_casinoPoolConfig[ poolid ] [ E_JACKPOT_START ], g_casinoPoolConfig[ poolid ] [ E_JACKPOT_MAX ] );
		UpdateCasinoPoolLabels( poolid );
	}
	return 1;
}

SlotMachines_Exit( )
{
	for ( new poolid = 0; poolid < MAX_SLOT_POOLS; poolid ++ )
		SaveCasinoPool( poolid );
	return 1;
}

/* ** Functions ** */

// Geld einziehen, ohne dafuer Payback-Punkte zu geben (sonst liessen sich durch Setzen Punkte sammeln)
stock Casino_TakeMoney( playerid, amount )
{
	SetPVarInt( playerid, "NoPAYBACK", 1 );
	return GivePlayerMoneyEx( playerid, -amount );
}

stock CreateCasinoPool( poolid )
{
	// create specific 3d texts and objects
	switch ( poolid )
	{
		// caligs low
		case 0:
		{
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 0 ] = CreateDynamicObject( 3074, 2216.5166, 1585.5836, 1006.3437, 0.0000, 10.6999, 91.7292 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 1 ] = CreateDynamicObject( 3074, 2216.7634, 1620.6029, 1006.5472, 0.0000, 2.5, -90.0 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 2 ] = CreateDynamicObject( 3074, 2277.2065, 1606.6026, 1006.1736, 0.0000, -2.3000, 177.1292 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 3 ] = CreateDynamicObject( 3074, 2190.8913, 1677.1768, 11.5257, 0.0000, 20.3999, 179.7994 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 4 ] = CreateDynamicObject( 3074, 2255.6259, 1620.6029, 1006.5472, 0.0000, 2.5, -90.0 );

			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 0 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 2218.8115, 1616.7198, 1008.1833, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 1 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 2218.5430, 1590.5162, 1008.1849, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 2 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 2271.5161, 1606.4812, 1008.1797, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 3 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 2219.1663, 1603.9136, 1008.1797, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 4 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 2255.1665, 1613.9871, 1008.1797, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
		}

		// dragons low
		case 1:
		{
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 0 ] = CreateDynamicObject( 3074, 1956.5617, 995.9906, 991.5460, 0.0000, -90.1000, 144.6679 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 1 ] = CreateDynamicObject( 3074, 1968.7164, 990.2147, 991.5709, 0.0000, -90.1000, -26.6321 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 2 ] = CreateDynamicObject( 3074, 1956.8721, 1039.3811, 991.4691, 0.0999, -89.899, -147.020 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 3 ] = CreateDynamicObject( 3074, 1968.7106, 1044.6326, 991.4962, 0.0000, -90.1000, 30.9680 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 4 ] = CreateDynamicObject( 3074, 2026.9927, 1008.0256, 9.630300, 0.0000, 0.000000, 1.70270 );

			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 0 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 1962.2894, 992.08720, 994.5215, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 1 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 1962.1710, 1043.5509, 994.5215, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 2 ] = Text3D: INVALID_3DTEXT_ID;
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 3 ] = Text3D: INVALID_3DTEXT_ID;
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 4 ] = Text3D: INVALID_3DTEXT_ID;
		}

		case 2:
		{
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 0 ] = CreateDynamicObject( 3074, 2603.550048, 1623.765014, 1506.531982, 0.000000, 8.699999, -90.0000 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 1 ] = CreateDynamicObject( 3074, 2603.550048, 1584.136962, 1507.233032, 0.000000, 8.699999, 90.00000 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 2 ] = CreateDynamicObject( 3074, 2603.520019, 1603.123046, 1505.431030, 0.000000, 0.000000, 0.000000 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 3 ] = CreateDynamicObject( 3074, 2591.430908, 1612.844970, 1506.615966, 0.000000, 13.600000, 180.000 );
			g_casinoPoolData[ poolid ] [ E_OBJECT ] [ 4 ] = CreateDynamicObject( 3074, 2016.567749, 1916.915039, 13.85102100, 0.000000, 15.600006, 0.00000 );

			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 0 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 2609.0510, 1591.3191, 1507.1743, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 1 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 2608.9717, 1615.6409, 1507.1766, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 2 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 2597.7310, 1615.8630, 1507.1765, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 3 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 2597.7532, 1591.0193, 1507.1741, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
			g_casinoPoolData[ poolid ] [ E_LABEL ] [ 4 ] = CreateDynamic3DTextLabel( "LOADING", COLOR_GREEN, 2587.2305, 1611.8252, 1507.1733, 15.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );
		}
	}

	UpdateCasinoPoolLabels( poolid );
	Iter_Add(CasinoPool, poolid);
	return 1;
}

stock CreateSlotMachine( poolid, entryFee, Float: X, Float: Y, Float: Z, Float: rZ )
{
	new
		id = Iter_Free(SlotMachines);

	if ( id == ITER_NONE )
		return printf( "[CASINO]: Kein Platz fuer weitere Automaten (MAX_MACHINES %d).", MAX_MACHINES ), -1;

	new
		Float: fOffsetX, Float: fOffsetY;

	g_slotmachineData[ id ] [ E_X ] = X;
	g_slotmachineData[ id ] [ E_Y ] = Y;
	g_slotmachineData[ id ] [ E_Z ] = Z;
	g_slotmachineData[ id ] [ E_A ] = rZ;
	g_slotmachineData[ id ] [ E_ENTRY_FEE ] = entryFee;
	g_slotmachineData[ id ] [ E_POOL_ID ] = poolid;
	g_slotmachineData[ id ] [ E_TIMER ] = -1;

	// Schild auf der Seite des Spielers
	fOffsetX = 0.6 * floatcos( rZ - 90.0, degrees );
	fOffsetY = 0.6 * floatsin( rZ - 90.0, degrees );
	CreateDynamic3DTextLabel( sprintf( "Drücke ENTER um zu spielen\n"COL_WHITE"%s Einsatz", cash_format( entryFee ) ), COLOR_GREY, X + fOffsetX, Y + fOffsetY, Z - 0.1, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, .testlos = 0 );

	CreateDynamicObject( 2325, X, Y, Z, 0.00000, 0.00000, rZ, .priority = 9999 );

	// Third slot
	fOffsetX = 0.096 * floatsin( rZ + 96.0, degrees );
	fOffsetY = 0.096 * floatcos( rZ + 96.0, degrees );

	g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 0 ] = 20.0 * random( 18 );
	g_slotmachineData[ id ] [ E_SPIN ] [ 0 ] = CreateDynamicObject( 2347, X - fOffsetX, Y + fOffsetY, Z + 0.0024, g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 0 ], 0.00000, rZ, .priority = 9999 );

	// Second slot
	fOffsetX = 0.025 * floatsin( rZ + 66.4, degrees );
	fOffsetY = 0.025 * floatcos( rZ + 66.4, degrees );

	g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 1 ] = 20.0 * random( 18 );
	g_slotmachineData[ id ] [ E_SPIN ] [ 1 ] = CreateDynamicObject( 2347, X + fOffsetX, Y - fOffsetY, Z + 0.0024, g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 1 ], 0.00000, rZ, .priority = 9999 );

	// First slot
	fOffsetX = 0.140 * floatsin( rZ + 85.9, degrees );
	fOffsetY = 0.140 * floatcos( rZ + 85.9, degrees );

	g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 2 ] = 20.0 * random( 18 );
	g_slotmachineData[ id ] [ E_SPIN ] [ 2 ] = CreateDynamicObject( 2347, X + fOffsetX, Y - fOffsetY, Z + 0.0024, g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 2 ], 0.00000, rZ, .priority = 9999 );

	Iter_Add(SlotMachines, id);
	return id;
}

stock GetSlotOddsID( entryFee )
{
	for ( new i = 0; i < sizeof( g_slotOddsPayout ); i ++ )
		if ( g_slotOddsPayout[ i ] [ E_ENTRY_FEE ] == entryFee )
			return i;

	return sizeof( g_slotOddsPayout ) - 1;
}

stock TriggerPlayerSlotMachine( playerid, machineid )
{
	if ( p_usingSlotMachine[ playerid ] != machineid )
		return 1;

	if ( GetDistanceFromPlayerSquared( playerid, g_slotmachineData[ machineid ] [ E_X ], g_slotmachineData[ machineid ] [ E_Y ], g_slotmachineData[ machineid ] [ E_Z ] ) > 4.0 ) // Squared
		return StopPlayerUsingSlotMachine( playerid );

	if ( !g_slotmachineData[ machineid ] [ E_ROLLING ] )
	{
		new entryFee = g_slotmachineData[ machineid ] [ E_ENTRY_FEE ];

		if ( GetPlayerMoneyEx( playerid ) < entryFee )
			return SendError( playerid, "Du benötigst mind. %s um an diesem Automaten zu spielen.", cash_format( entryFee ) ), ( p_AutoSpin{ playerid } = false ), 1;

		// Update casino pool
		UpdateCasinoPoolData( g_slotmachineData[ machineid ] [ E_POOL_ID ], .pool_increment = entryFee / CASINO_JACKPOT_SHARE, .total_gambled = entryFee );

		// Charge the player
		RollSlotMachine( playerid, machineid );
		PlayerPlaySound( playerid, 4202, 0.0, 0.0, 0.0 );
		ApplyAnimation( playerid, "CASINO", "slot_plyr", 2.0, false, true, true, false, 0 );
		Casino_TakeMoney( playerid, entryFee );
		return 1;
	}
	return 1;
}

stock UpdateCasinoPoolLabels( poolid )
{
	for( new i = 0; i < POOL_ENTITIES; i ++ )
	{
		if ( IsValidDynamicObject( g_casinoPoolData[ poolid ] [ E_OBJECT ] [ i ] ) )
			SetDynamicObjectMaterialText( g_casinoPoolData[ poolid ] [ E_OBJECT ] [ i ], 0, sprintf( "%s Jackpot", cash_format( g_casinoPoolData[ poolid ] [ E_POOL ] ) ), 130, "Arial", 20, 1, 0xFF00FF00, 0, 1 );

		if ( IsValidDynamic3DTextLabel( g_casinoPoolData[ poolid ] [ E_LABEL ] [ i ] ) )
			UpdateDynamic3DTextLabelText( g_casinoPoolData[ poolid ] [ E_LABEL ] [ i ], 0x00FF00FF, sprintf( "%s Jackpot", cash_format( g_casinoPoolData[ poolid ] [ E_POOL ] ) ) );
	}
	return 1;
}

stock UpdateCasinoPoolData( poolid, pool_increment = 0, total_win = 0, total_gambled = 0 )
{
	if ( ! Iter_Contains( CasinoPool, poolid ) )
		return;

	static
		iUpdateCooldown[ MAX_SLOT_POOLS ];

	// update vars (die Summen bleiben unter der Grenze von int)
	g_casinoPoolData[ poolid ] [ E_POOL ] = clamp( g_casinoPoolData[ poolid ] [ E_POOL ] + pool_increment, g_casinoPoolConfig[ poolid ] [ E_JACKPOT_START ], g_casinoPoolConfig[ poolid ] [ E_JACKPOT_MAX ] );
	if ( g_casinoPoolData[ poolid ] [ E_TOTAL_WINNINGS ] < 2000000000 ) g_casinoPoolData[ poolid ] [ E_TOTAL_WINNINGS ] += total_win;
	if ( g_casinoPoolData[ poolid ] [ E_TOTAL_GAMBLED ] < 2000000000 ) g_casinoPoolData[ poolid ] [ E_TOTAL_GAMBLED ] += total_gambled;

	// update labels
	UpdateCasinoPoolLabels( poolid );

	// update the database
	if ( gettime( ) > iUpdateCooldown[ poolid ] )
	{
		SaveCasinoPool( poolid );
		iUpdateCooldown[ poolid ] = gettime( ) + 20;
	}
}

stock SaveCasinoPool( poolid )
{
	new
		query[ 400 ];

	mysql_format( sqlHandle, query, sizeof( query ), "INSERT INTO `casino_pools` (`id`, `pool_type`, `POOL`, `TOTAL_WINNINGS`, `TOTAL_GAMBLED`) VALUES (%d, '%e', %d, %d, %d) ON DUPLICATE KEY UPDATE `POOL`=VALUES(`POOL`), `TOTAL_WINNINGS`=VALUES(`TOTAL_WINNINGS`), `TOTAL_GAMBLED`=VALUES(`TOTAL_GAMBLED`)",
		poolid + 1, g_casinoPoolConfig[ poolid ] [ E_POOL_NAME ], g_casinoPoolData[ poolid ] [ E_POOL ], g_casinoPoolData[ poolid ] [ E_TOTAL_WINNINGS ], g_casinoPoolData[ poolid ] [ E_TOTAL_GAMBLED ] );
	return mysql_tquery( sqlHandle, query );
}

stock RollSlotMachine( playerid, id )
{
	new bool: loss = false;
	new Float: rotation;
	new randomChance;
	new oddid = GetSlotOddsID( g_slotmachineData[ id ] [ E_ENTRY_FEE ] );

	randomChance = random( g_slotOddsPayout[ oddid ] [ E_SAMPLE_SIZE ] + 1 );

	if ( random( g_casinoPoolConfig[ g_slotmachineData[ id ] [ E_POOL_ID ] ] [ E_JACKPOT_ODDS ] / g_slotmachineData[ id ] [ E_ENTRY_FEE ] ) == 0 ) rotation = 0.0; // Jackpot
	else if ( g_slotOddsPayout[ oddid ] [ E_SINGLE_BRICK ] [ 0 ] <= randomChance <= g_slotOddsPayout[ oddid ] [ E_SINGLE_BRICK ] [ 1 ] ) rotation = 40.0;
	else if ( g_slotOddsPayout[ oddid ] [ E_GOLD_BELLS ] [ 0 ] <= randomChance <= g_slotOddsPayout[ oddid ] [ E_GOLD_BELLS ] [ 1 ] ) rotation = 60.0;
	else if ( g_slotOddsPayout[ oddid ] [ E_CHERRY ] [ 0 ] <= randomChance <= g_slotOddsPayout[ oddid ] [ E_CHERRY ] [ 1 ] ) rotation = 80.0;
	else if ( g_slotOddsPayout[ oddid ] [ E_GRAPES ] [ 0 ] <= randomChance <= g_slotOddsPayout[ oddid ] [ E_GRAPES ] [ 1 ] ) rotation = 100.0;
	else if ( g_slotOddsPayout[ oddid ] [ E_69 ] [ 0 ] <= randomChance <= g_slotOddsPayout[ oddid ] [ E_69 ] [ 1 ] ) rotation = 20.0;
	else loss = true;

	// process loss
	if ( loss )
	{
		if ( random( 2 ) == 0 )
		{
			// assign random rotation (must be <= 16)
			rotation = float( random( 16 ) ) * 20.0;

			// just add 20.0 to each random rotation
			g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 0 ] = rotation;
			g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 1 ] = rotation + 20.0;
			g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 2 ] = rotation + 40.0;
		}
		else
		{
			// assign random rotation (must be <= 16)
			rotation = float( RandomEx( 2, 18 ) ) * 20.0;

			// just add 20.0 to each random rotation
			g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 0 ] = rotation;
			g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 1 ] = rotation - 20.0;
			g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 2 ] = rotation - 40.0;
		}
	}
	else
	{
		g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 0 ] = rotation;
		g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 1 ] = rotation;
		g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 2 ] = rotation;
	}

	// Roll it!
	KillTimer( g_slotmachineData[ id ] [ E_TIMER ] );
	g_slotmachineData[ id ] [ E_ROLLING ] = true;
	g_slotmachineData[ id ] [ E_TIMER ] = SetTimerEx( "rollMachine", 50, false, "ddfd", playerid, id, 0.1, 0 );
	return 1;
}

forward rollMachine( playerid, id, Float: velocity, spins );
public rollMachine( playerid, id, Float: velocity, spins )
{
	new
		// Is the player even on...
		bIsConnected = IsPlayerConnected( playerid ),
		bool: bIsWatching = ( bIsConnected && p_usingSlotMachine[ playerid ] == id ),

		// Calculate slot rotations
		Float: fSlotUno = g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 0 ] + velocity,
		Float: fSlotDuo = g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 1 ] + velocity,
		Float: fSlotTre = g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 2 ] + velocity
	;

	if ( velocity >= 360.0 )
	{
		static
			iWinningIndex[ 3 ], bool: beep[ MAX_MACHINES ][ 2 ];

		velocity = ++spins * 20.0;

		if ( velocity >= ( 360.0 + g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 0 ] ) )
		{
			fSlotUno = 360.0 + g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 0 ];

			if ( ! beep[ id ][ 0 ] )
				PlayerPlaySound( playerid, 4203, 0.0, 0.0, 0.0 ), beep[ id ][ 0 ] = true;

			g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 0 ] = fSlotUno;
		}

		if ( velocity >= ( 720.0 + g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 1 ] ) )
		{
			fSlotDuo = 720.0 + g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 1 ];

			if ( ! beep[ id ][ 1 ] )
				PlayerPlaySound( playerid, 4203, 0.0, 0.0, 0.0 ), beep[ id ][ 1 ] = true;

			g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 1 ] = fSlotDuo;
		}

		if ( velocity >= ( 1080.0 + g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 2 ] ) ) // 1080 is an offset
		{
			// Reset the beeps
			beep[ id ][ 0 ] = false, beep[ id ][ 1 ] = false;

			// Equal interval rotating
			fSlotTre = 1080.0 + g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 2 ];

			PlayerPlaySound( playerid, 4203, 0.0, 0.0, 0.0 );

			// Calculate index of winning shit
			g_slotmachineData[ id ] [ E_SPIN_ROTATE ] [ 2 ] = fSlotTre;

			// Update the position
			SetDynamicObjectRot( g_slotmachineData[ id ] [ E_SPIN ] [ 2 ], fSlotTre, 0.0, g_slotmachineData[ id ] [ E_A ] );

			// Kill a few things
			g_slotmachineData[ id ] [ E_TIMER ] = -1;
			g_slotmachineData[ id ] [ E_ROLLING ] = false;

			// Check if connected
			if ( bIsConnected )
			{
				// Update final
				iWinningIndex[ 0 ] = floatround( g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 0 ] / 20.0 );
				iWinningIndex[ 1 ] = floatround( g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 1 ] / 20.0 );
				iWinningIndex[ 2 ] = floatround( g_slotmachineData[ id ] [ E_RANDOM_ROTATE ] [ 2 ] / 20.0 );
				TextDrawSetString( g_SlotMachineThreeTD[ id ], g_slotmachineColors[ iWinningIndex[ 2 ] ] );
				if ( bIsWatching ) TextDrawShowForPlayer( playerid, g_SlotMachineThreeTD[ id ] );

				// Call a winner!
				return CallLocalFunction( "OnPlayerUseSlotMachine", "ddddd", playerid, id, g_slotmachineTypes[ iWinningIndex[ 0 ] ], g_slotmachineTypes[ iWinningIndex[ 1 ] ], g_slotmachineTypes[ iWinningIndex[ 2 ] ] );
			}
			return 1;
		}

		iWinningIndex[ 0 ] = floatround( floatfract( fSlotUno / 360 ) * 18 );
		TextDrawSetString( g_SlotMachineOneTD[ id ], g_slotmachineColors[ iWinningIndex[ 0 ] ] );
		if ( bIsWatching ) TextDrawShowForPlayer( playerid, g_SlotMachineOneTD[ id ] );

		iWinningIndex[ 1 ] = floatround( floatfract( fSlotDuo / 360 ) * 18 );
		TextDrawSetString( g_SlotMachineTwoTD[ id ], g_slotmachineColors[ iWinningIndex[ 1 ] ] );
		if ( bIsWatching ) TextDrawShowForPlayer( playerid, g_SlotMachineTwoTD[ id ] );

		iWinningIndex[ 2 ] = floatround( floatfract( fSlotTre / 360 ) * 18 );
		TextDrawSetString( g_SlotMachineThreeTD[ id ], g_slotmachineColors[ iWinningIndex[ 2 ] ] );
		if ( bIsWatching ) TextDrawShowForPlayer( playerid, g_SlotMachineThreeTD[ id ] );
	}
	else velocity *= 1.45;

	SetDynamicObjectRot( g_slotmachineData[ id ] [ E_SPIN ] [ 0 ], fSlotUno, 0.0, g_slotmachineData[ id ] [ E_A ] );
	SetDynamicObjectRot( g_slotmachineData[ id ] [ E_SPIN ] [ 1 ], fSlotDuo, 0.0, g_slotmachineData[ id ] [ E_A ] );
	SetDynamicObjectRot( g_slotmachineData[ id ] [ E_SPIN ] [ 2 ], fSlotTre, 0.0, g_slotmachineData[ id ] [ E_A ] );

	return ( g_slotmachineData[ id ] [ E_TIMER ] = SetTimerEx( "rollMachine", 50, false, "ddfd", playerid, id, velocity, spins ) );
}

stock GetClosestSlotMachine( playerid, &Float: distance = FLOAT_INFINITY ) {
    new
    	iCurrent = -1, Float: fTmp
    ;

	foreach(new id : SlotMachines)
	{
        if ( 0.0 < ( fTmp = GetDistanceFromPlayerSquared( playerid, g_slotmachineData[ id ] [ E_X ], g_slotmachineData[ id ] [ E_Y ], g_slotmachineData[ id ] [ E_Z ] ) ) < distance ) // Y_Less mentioned there's no need to sqroot
        {
            distance = fTmp;
            iCurrent = id;
        }
    }
    return iCurrent;
}

stock StopPlayerUsingSlotMachine( playerid )
{
	if ( p_usingSlotMachine[ playerid ] == -1 )
		return 1;

	new
		id = p_usingSlotMachine[ playerid ];

	TextDrawHideForPlayer( playerid, g_SlotMachineOneTD[ id ] );
	TextDrawHideForPlayer( playerid, g_SlotMachineTwoTD[ id ] );
	TextDrawHideForPlayer( playerid, g_SlotMachineThreeTD[ id ] );
	TextDrawHideForPlayer( playerid, p_SlotMachineFigureTD[ id ] );
	TextDrawHideForPlayer( playerid, g_SlotMachineBoxTD[ 0 ] );
	TextDrawHideForPlayer( playerid, g_SlotMachineBoxTD[ 1 ] );

	p_AutoSpin{ playerid } = false;
	p_usingSlotMachine[ playerid ] = -1;

	HidePlayerHelpDialog( playerid );
	TogglePlayerControllable( playerid, true );
	return 1;
}

stock IsPlayerOnSlotMachine( playerid ) {
	return p_usingSlotMachine[ playerid ] != -1;
}