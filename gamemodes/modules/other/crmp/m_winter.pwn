new Float: santa_position [ 4 ] = { -317.3058, 658.8489, 12.2208, 185.9248 } ;
new Float: snegurochka_position [ 4 ] = { -308.7134, 655.9216, 12.2208, 133.2548 } ;

new Float: actor_lottery_year [ 4 ] [ 4 ] =
{
	{ 1818.1879, 2518.9470, 15.8020, 284.3140 },
	{ -482.1120, 911.0720, 12.1425, 76.0915 },
	{ 2744.9440, -2442.6250, 21.9000, 172.8209 },
	{ -325.5769, 657.2178, 12.2208, 222.9341 }
} ;

new year_quest [ MAX_PLAYERS ] ;
new year_quest_progress [ MAX_PLAYERS ] ;
new player_year_question [ MAX_PLAYERS ] ;

static const year_quest_name [ ] [ 32 ] =
{
	"Yangi yil tashvishi",
	"Topishmoqlar",
	"Xat yig‘ish",
	"Xat yetkazish",
	"Sovg`alar"
} ;

enum
{
	d_year_question = 44444,
	d_winter_lottery,
	d_winter_lottery_buy
} ;

static const year_quest_info [ ] [ 256 ] =
{
	"{"#cWH"}Yangi yil - eng yorug‘ oilaviy bayram.\n\
	U odamlarga iliqlik va umid beradi, oilalarni jamlaydi va\n\
	odamlarni yarashtiradi.\n\n\
	Bayram yaxshi o‘tishi uchun do‘stlarni yig‘ishga yordam ber.\n\n\
	/friends ro‘yxatiga 5 kishi qo‘sh.",
	"{"#cWH"}Nabiram Qorqiz oldiga bor va barcha topishmoqlarimizni yech.\n\
	Faqat halol bo‘lsin, internetlarsiz.",
	"{"#cWH"}Nabiram, ishlarimga ulgurmayapman, yordaming kerak.\n\
	Bolalar xatlarini yig‘ishga yordam ber, juda minnatdor bo‘laman.",
	"{"#cWH"}Xo‘sh, bolalar xatlariga javoblarni tayyorladim.\n\
	Javoblarni yetkazishga yordam berasanmi?",
	"{"#cWH"}Yangi yilni quvnoq kutib olishga juda oz qoldi!\n\
	Bolalarga sovg‘alarni yetkazishga yordam ber!"
} ;

static const year_quest_snegurochka [ 20 ] [ 128 ] =
{
	"Rusda qaysi yildan yangi yil 31-dekabrdan 1-yanvarga o‘tar kechasi nishonlana boshlagan?", // 1
	"Rojdestvo qaysi sanada nishonlanadi?", // 2
	"Qaysi film Rossiyada yangi yilning norasmiy ramzi hisoblanadi?", // 3
	"Qaysi qishki hodisaning zarralari hech qachon bir xil bo‘lmaydi?", // 4
	"Skandinav mifologiyasida Odindan so‘rash uchun chiqiladigan tog‘ nomi?", // 5
	"Asgard qo‘riqlagan, doim qor hukm surgan olam qanday atalgan?", // 6
	"Birinchi bezatilgan archa qaysi davlatda?", // 7
	"Birinchi shisha archa o‘yinchoqlari qayerda paydo bo‘lgan?", // 8
	"2023-yilda Xitoy yangi yili qaysi sanalarda?", // 9
	"Skandinav mifologiyasida baxt runasi?", // 10
	"Pyotr I farmonigacha yangi yil qachon boshlangan?", // 11
	"Kashrut nima?", // 12
	"'Uyda yolg‘iz' filmidagi ikki banditning ismi?", // 13
	"Amerikada yomon bolalarga kim keladi?", // 14
	"Crime Mobile 2-serveri qachon ochilgan?", // 15
	"Crime Mobile asoschilari va dasturchilarining ismi?", // 16
	"Eng mashhur yangi yil reklamasi?", // 17
	"Nimasiz yangi yil bayram emas?",
	"Skaldlar kimlar?",
	"O‘yindagi eng tez mashina?"
} ;

static const year_question [ 20 ] [ 256 ] =
{
	"{"#cBL"}1. {"#cWH"}988-yil (Rus cho‘qintirilishi)\n{"#cBL"}2. {"#cWH"}1492-yil (Vizantiya tizimi)\n{"#cBL"}3. {"#cWH"}1699-yil (Pyotr I farmoni)", // 1
	"{"#cBL"}1. {"#cWH"}2-yanvar\n{"#cBL"}2. {"#cWH"}7-yanvar\n{"#cBL"}3. {"#cWH"}10-yanvar\n{"#cBL"}4. {"#cWH"}25-dekabr", // 2
	"{"#cBL"}1. {"#cWH"}Uyda yolg‘iz\n{"#cBL"}2. {"#cWH"}Grinch - Rojdestvo o‘g‘risi\n{"#cBL"}3. {"#cWH"}Garri Potter", // 3
	"{"#cBL"}1. {"#cWH"}Odamlar yasagan qorbo‘ronlar\n{"#cBL"}2. {"#cWH"}Qor uchqunlari\n{"#cBL"}3. {"#cWH"}Muz haykallar", // 4
	"{"#cBL"}1. {"#cWH"}Lifyaberg\n{"#cBL"}2. {"#cWH"}Nilfgard\n{"#cBL"}3. {"#cWH"}Imir", // 5
	"{"#cBL"}1. {"#cWH"}Muspelxeym\n{"#cBL"}2. {"#cWH"}Niflxeym\n{"#cBL"}3. {"#cWH"}Alvxeym", // 6
	"{"#cBL"}1. {"#cWH"}Rossiya\n{"#cBL"}2. {"#cWH"}Ukraina\n{"#cBL"}3. {"#cWH"}Germaniya\n{"#cBL"}4. {"#cWH"}Polsha", // 7
	"{"#cBL"}1. {"#cWH"}Yaponiya\n{"#cBL"}2. {"#cWH"}Xitoy\n{"#cBL"}3. {"#cWH"}Shveytsariya\n{"#cBL"}4. {"#cWH"}Shvetsiya", // 8
	"{"#cBL"}1. {"#cWH"}21-yanvardan 5-fevralgacha\n{"#cBL"}2. {"#cWH"}1-yanvardan 16-yanvargacha\n{"#cBL"}3. {"#cWH"}10-yanvardan 26-yanvargacha\n{"#cBL"}4. {"#cWH"}20-yanvardan 4-fevralgacha", // 9
	"{"#cBL"}1. {"#cWH"}Raydo\n{"#cBL"}2. {"#cWH"}Vunyo\n{"#cBL"}3. {"#cWH"}Teyvaz", // 10
	"{"#cBL"}1. {"#cWH"}Avgustda\n{"#cBL"}2. {"#cWH"}Noyabrda\n{"#cBL"}3. {"#cWH"}Sentyabrda", // 11
	"{"#cBL"}1. {"#cWH"}Ruxsat yoki yaroqlilik\n{"#cBL"}2. {"#cWH"}Yahudiy bayrami nomi\n{"#cBL"}3. {"#cWH"}Yahudiy taomi", // 12
	"{"#cBL"}1. {"#cWH"}Garri va Piter\n{"#cBL"}2. {"#cWH"}Garri va Jonni\n{"#cBL"}3. {"#cWH"}Garri va Kevin\n{"#cBL"}4. {"#cWH"}Garri va Marvin", // 13
	"{"#cBL"}1. {"#cWH"}Santa Klaus\n{"#cBL"}2. {"#cWH"}Krampus\n{"#cBL"}3. {"#cWH"}Elflar\n{"#cBL"}4. {"#cWH"}Bug‘ular", // 14
	"{"#cBL"}1. {"#cWH"}Oktyabr 2021\n{"#cBL"}2. {"#cWH"}Noyabr 2021\n{"#cBL"}3. {"#cWH"}Dekabr 2021", // 15
	"{"#cBL"}1. {"#cWH"}Ivan va Ivan\n{"#cBL"}2. {"#cWH"}Ivan va Nikita\n{"#cBL"}3. {"#cWH"}Ivan va Dima\n{"#cBL"}4. {"#cWH"}Ivan va Saveliy", // 16
	"{"#cBL"}1. {"#cWH"}Fanta\n{"#cBL"}2. {"#cWH"}Sprite\n{"#cBL"}3. {"#cWH"}Flash\n{"#cBL"}4. {"#cWH"}Coca-Cola", // 17
	"{"#cBL"}1. {"#cWH"}Archa\n{"#cBL"}2. {"#cWH"}Bengal olovi\n{"#cBL"}3. {"#cWH"}Sovg‘a\n{"#cBL"}4. {"#cWH"}Qor",
	"{"#cBL"}1. {"#cWH"}Jangchi-qo‘shiqchi\n{"#cBL"}2. {"#cWH"}Hikoyachi\n{"#cBL"}3. {"#cWH"}Sovg‘a\n{"#cBL"}4. {"#cWH"}Berserk",
	"{"#cBL"}1. {"#cWH"}Tesla Roadster\n{"#cBL"}2. {"#cWH"}Bugatti Chiron\n{"#cBL"}3. {"#cWH"}Mercedens-Benz GLS\n{"#cBL"}4. {"#cWH"}Moped"
} ;

static const year_yes_question [ 20 ] =
{
	3, // 1
	2, // 2
	1, // 3
	2, // 4
	1, // 5
	2, // 6
	3, // 7
	4, // 8
	1, // 9
	2, // 10
	3, // 11
	1, // 12
	4, // 13
	2, // 14
	3, // 15
	2, // 16
	4, // 17
	1, // 18
	1, // 19
	1 // 20
} ;

new clear_player_questopn [ sizeof year_yes_question ] = { 0, ... } ;
new player_non_year_question [ MAX_PLAYERS ] [ sizeof year_yes_question ] ;

new clear_player_yes [ 10 ] = { -1, ... } ;
new player_yes_year_question [ MAX_PLAYERS ] [ 10 ] ;

new clear_player_winter_house [ 30 ] = { 0, ... } ;
new player_winter_house [ MAX_PLAYERS ] [ 30 ] ;

stock show_winter_house ( playerid, _h_id )
{
	if ( year_quest [ playerid ] != 2 && year_quest [ playerid ] != 3 && year_quest [ playerid ] != 4 ) return 1 ;
	
	for ( new i = 0 ; i < 30 ; i ++ )
	{
		if ( _h_id != 0 && player_winter_house [ playerid ] [ i ] == _h_id )
		{
			SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz bu uyga allaqachon borgansiz." ) ;
			return 1 ;
		}
		if ( player_winter_house [ playerid ] [ i ] != 0 ) continue ;
		
		checking_winter_progress ( playerid, 2, 1 ) ;
		checking_winter_progress ( playerid, 3, 1 ) ;
		checking_winter_progress ( playerid, 4, 1 ) ;
		player_winter_house [ playerid ] [ i ] = _h_id ;
		break ;
	}
	return 1 ;
}

stock show_year_quest ( playerid )
{
	if ( p_info [ playerid ] [ hour_played ] < 3 ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}3 soat o‘yindan keyin ochiladi. Vaqt: /mm - Personaj ma’lumoti - Bonuslar." ) ;
	if ( year_quest [ playerid ] >= sizeof year_quest_name ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Barcha yangi yil vazifalarini bajardingiz!" ) ;
	
	new _quest_id = year_quest [ playerid ] ;
	
	static const _quest_progress [ ] =
	{
		5,
		10,
		30,
		30,
		5000,
		30000,
		1,
		30000,
		200,
		1
	} ;

	if ( year_quest_progress [ playerid ] >= _quest_progress [ _quest_id ] )
	{
		year_quest [ playerid ] += 1 ;
		update_int_sql ( playerid, "u_year_quest", year_quest [ playerid ] ) ;
		
		_quest_id = year_quest [ playerid ] ;
		
		year_quest_progress [ playerid ] = 0 ;
		update_int_sql ( playerid, "u_winter_progress", year_quest_progress [ playerid ] ) ;
	}
	
	if ( _quest_id == 2 || _quest_id == 3 || _quest_id == 4 )
	{
		SendClientMessage ( playerid, col_gray, !"* Uy yoki kvartiralarga boring va ularning pikapiga turing." ) ;
	}
	
	global_string [ 0 ] = EOS ;
	format ( global_string, 256, "{"#cGRDialog"}Vazifa:\n{"#cWH"}%s", year_quest_info [ _quest_id ] ) ;
	
	new header_string [ 64 ] ;
	format ( header_string, sizeof header_string, "{"#cBHD"}%s", year_quest_name [ _quest_id ] ) ;
	show_dialog ( playerid, d_none, DIALOG_STYLE_MSGBOX, header_string, global_string, "Qabul", "" ) ;
	return 1 ;
}

stock checking_winter_progress ( playerid, quest_id, amount_plus )
{
	if ( year_quest [ playerid ] != quest_id ) return 1 ;
	
	static const _quest_progress [ ] =
	{
		5,
		10,
		30,
		30,
		30
	} ;

	year_quest_progress [ playerid ] += amount_plus ;

	if ( year_quest_progress [ playerid ] == _quest_progress [ quest_id ] )
	{
	    if ( quest_id == sizeof year_quest_name - 1 )
	    {
	        SendClientMessage ( playerid, col_succes, "Vazifa bajarildi. Mukofotingiz: {"#cWH"}10 "donate_title"{"#cSucces"}." ) ;
			SendClientMessage ( playerid, col_succes, !"Kvestlar turkumini tugatdingiz." ) ;
			
			year_quest [ playerid ] += 1 ;
			update_int_sql ( playerid, "u_year_quest", year_quest [ playerid ] ) ;
			
			if ( random ( 10 ) == 1 ) give_player_item_prise ( playerid, RandomEx ( skin_cross + 4718, skin_cross + 4719 ), 1, 20 ) ;
			else 
			{
				new _acc_id ;
				if ( random ( 2 ) == 1 ) _acc_id = RandomEx ( 5016, 5019 ) ;
				else _acc_id = RandomEx ( 5016, 5019 ) ;
				give_player_item ( playerid, _acc_id ) ;
			}
			
			give_player_donate ( playerid, 10, 2 ) ;
			insert_donate_log ( playerid, INVALID_PLAYER_ID, 10, p_info [ playerid ] [ donate ], "(donate) winter quest" ) ;
	    }
	    else
	    {
			SendClientMessage ( playerid, col_succes, "Vazifa bajarildi. Mukofotingiz: {"#cWH"}10 "donate_title"{"#cSucces"}." ) ;
			SendClientMessage ( playerid, col_succes, !"Keyingi vazifa uchun Qor bobo oldiga boring." ) ;

			give_player_donate ( playerid, 10, 2 ) ;
			insert_donate_log ( playerid, INVALID_PLAYER_ID, 10, p_info [ playerid ] [ donate ], "(donate) winter quest" ) ;
		}

		player_winter_house [ playerid ] = clear_player_winter_house ; year_quest_progress [ playerid ] = 0 ;
		update_int_sql ( playerid, "u_winter_progress", year_quest_progress [ playerid ] ) ;
	}
	else update_int_sql ( playerid, "u_winter_progress", year_quest_progress [ playerid ] ) ;
	return 1 ;
}

stock show_year_question ( playerid, _q_id )
{
	global_string [ 0 ] = EOS ;
	format ( global_string, sizeof global_string, "%s\n%s", year_quest_snegurochka [ _q_id ], year_question [ _q_id ] ) ;
	show_dialog ( playerid, d_year_question, DIALOG_STYLE_LIST, "{"#cBHD"}Yangi yil viktorinasi", global_string, "Tanlash", "" ) ;
	return 1 ;
}

stock winter_EnterDynamicArea ( playerid, areaid )
{
	if ( GetPlayerState ( playerid ) == PLAYER_STATE_ONFOOT )
	{
		switch ( area_info [ areaid ] [ a_type ] )
		{
			case area_type_santa:
			{
				send_check_cinfo ( playerid, "Qor bobo vazifalari", 1, -1, CINFO_SANTA_ID, CINFO_TYPE_AREA, PICTURE_INFO_SUCESS, "Qabul", "" ) ;
				return 1 ;
			}
			case area_type_snegurochka:
			{
				if ( year_quest [ playerid ] != 1 ) return 1 ;
				
				player_non_year_question [ playerid ] = clear_player_questopn ;
				player_yes_year_question [ playerid ] = clear_player_yes ; player_year_question [ playerid ] = 0 ; year_quest_progress [ playerid ] = 0 ;
				send_check_cinfo ( playerid, "Qorqiz vazifalari", 1, -1, CINFO_SNEGURKA_ID, CINFO_TYPE_AREA, PICTURE_INFO_SUCESS, "Qabul", "" ) ;
				return 1 ;
			}
			case area_type_lottery_year:
			{
				send_check_cinfo ( playerid, "Yangi yil lotereyasi", 1, -1, CINFO_WINTER_LOTTERY_ID, CINFO_TYPE_AREA, PICTURE_INFO_SUCESS, "Qabul", "" ) ;
				return 1 ;
			}
		}
	}
	return 0 ;
}

stock winter_LeaveDynamicArea ( playerid, areaid )
{
	switch ( area_info [ areaid ] [ a_type ] )
	{
		case area_type_santa:
		{
			clear_check_info ( playerid, CINFO_SANTA_ID ) ;
			return 1 ;
		}
		case area_type_snegurochka:
		{
			clear_check_info ( playerid, CINFO_SNEGURKA_ID ) ;
			return 1 ;
		}
		case area_type_lottery_year:
		{
			clear_check_info ( playerid, CINFO_WINTER_LOTTERY_ID ) ;
			return 1 ;
		}
	}
	return 0 ;
}

stock winter_OnGameModeInit ( )
{
	CreateActor ( 121, santa_position [ 0 ], santa_position [ 1 ], santa_position [ 2 ], santa_position [ 3 ] ) ;
	new winter_areaid = CreateDynamicSphere ( santa_position [ 0 ], santa_position [ 1 ], santa_position [ 2 ], 2.0, 0, 0, -1 ) ;
	area_info [ winter_areaid ] [ a_type ] = area_type_santa ;

	CreateDynamic3DTextLabel ( "** Qor bobo **", col_blue, santa_position [ 0 ], santa_position [ 1 ], santa_position [ 2 ], 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0 ) ;
	CreateDynamic3DTextLabel ( "** Qorqiz **", col_blue, snegurochka_position [ 0 ], snegurochka_position [ 1 ], snegurochka_position [ 2 ], 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0 ) ;

	CreateActor ( 40, snegurochka_position [ 0 ], snegurochka_position [ 1 ], snegurochka_position [ 2 ], snegurochka_position [ 3 ] ) ;
	winter_areaid = CreateDynamicSphere ( snegurochka_position [ 0 ], snegurochka_position [ 1 ], snegurochka_position [ 2 ], 2.0, 0, 0, -1 ) ;
	area_info [ winter_areaid ] [ a_type ] = area_type_snegurochka ;
	
	for ( new i = 0 ; i < sizeof actor_lottery_year ; i ++ )
	{
		#if defined server_number_one
			CreateDynamic3DTextLabel ( "** Lotereya g‘oliblari **\n\n{"#cWH"}1. Yaroslav_Duma\n2. Nikitosha_Ferucchi\n3. Ivan_Lolin\n4. Role_Rlae\n5. Nikita_Fox", col_blue, actor_lottery_year [ i ] [ 0 ], actor_lottery_year [ i ] [ 1 ], actor_lottery_year [ i ] [ 2 ], 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0 ) ;
		#else
			CreateDynamic3DTextLabel ( "** Lotereya g‘oliblari **\n\n{"#cWH"}1. Morsik_Winston\n2. Alex_Maddson\n3. Marcel_Tape\n4. Atets_Vash\n5. Ilya_Loriks", col_blue, actor_lottery_year [ i ] [ 0 ], actor_lottery_year [ i ] [ 1 ], actor_lottery_year [ i ] [ 2 ], 10.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 1, 0, 0 ) ;
		#endif
		/*CreateActor ( 4571, actor_lottery_year [ i ] [ 0 ], actor_lottery_year [ i ] [ 1 ], actor_lottery_year [ i ] [ 2 ], actor_lottery_year [ i ] [ 3 ] ) ;
		winter_areaid = CreateDynamicSphere ( actor_lottery_year [ i ] [ 0 ], actor_lottery_year [ i ] [ 1 ], actor_lottery_year [ i ] [ 2 ], 2.0, 0, 0, -1 ) ;
		area_info [ winter_areaid ] [ a_type ] = area_type_lottery_year ;*/
	}
	return 1 ;
}

new player_winter_lottery [ MAX_PLAYERS ] [ 5 ] ;
stock show_donate_winter ( playerid )
{
	static const _price [ ] = { 25, 45, 75, 150, 300 } ;
	static const _lot_name [ ] [ 24 ] =
	{
		"oddiy",
		"boy",
		"noyob",
		"betakror",
		"mega"
	} ;
	
	global_string [ 0 ] = EOS ;
	new line_string [ 100 ] ;
	for ( new i = 0 ; i < sizeof _price ; i ++ )
	{
		format ( line_string, sizeof line_string, "{"#cGRDialog"}- {"#cWH"}'%s' lotereyasi\t{"#cGN"}%d "donate_title" {"#cWH"}(Asosiy)\n", _lot_name [ i ], _price [ i ] ) ;
		strcat ( global_string, line_string ) ;
	}
	show_dialog ( playerid, d_winter_lottery, DIALOG_STYLE_TABLIST, "{"#cBHD"}Lotereya", global_string, "Tanlash", "Yopish" ) ;
	return 1 ;
}

stock show_winter_lottery ( playerid, _slot_id )
{
	static const _price [ ] = { 25, 45, 75, 150, 300 } ;
	static const _itemname [ ] [ 200 ] =
	{
		"'Kapitan Amerika' kiyimi (#4645)\nNik yorlig‘i 'TOP'\n1.000 "donate_title"",
		"'Shayx' kiyimi (#4622)\nO‘tkir syuriken (animatsiyali)\nNik yorlig‘i 'Ñóåòà'\n1.000 "donate_title"",
		"Transport 'Helicopter' (#3370)\nNik yorlig‘i 'Ïåðâûé'\n1.000 "donate_title"",
		"'Sub Zero' kiyimi (#4707)\nTransport 'Monster Dog' (#3377)\nNik yorlig‘i 'Îòåö'\n1.000 "donate_title"",
		"Sariq qanotlar (animatsiyali)\nTransport 'Hot-Rod Hell' (#3382)\nNik yorlig‘i 'Êîðîëü'\n5.000 "donate_title""
	} ;
	
	global_string [ 0 ] = EOS ;
	format ( global_string, 2048, "\
	{"#cBL"}** Lotereya ¹%d **\n\n\
	{"#cWH"}Bu lotereyada istalgan kishi qatnashishi va\n\
	xarid qilishi mumkin: {"#cLY"}cheklanmagan {"#cWH"}miqdorda chipta.\n\
	Qancha {"#cLY"}chipta ko‘p{"#cWH"}, yutish imkoni shuncha yuqori.\n\
	Har bir qatnashchi xohlasa barcha lotereyalarda birdan yoki\n\
	ayrimlarida, o‘z tanloviga ko‘ra, qatnashishi mumkin.\n\n\
	Barcha qatnashchilardan bitta g‘olib tanlanadi.\n\
	Har bir lotereyada noyob sovrinlar bor. Sovrinlar o‘zgarmaydi.\n\n\
	{"#cBL"}** Lotereya sovrinlari **\n\n\
	{"#cWH"}%s\n\n\
	Bitta chipta narxi {"#cGN"}%d "donate_title"{"#cWH"}.\n\
	Sizda {"#cLY"}%d {"#cWH"}ta shu lotereya chiptasi bor.\n\
	Natijalar e’lon qilinadigan sana: {"#cLY"}01.01.2024, 00:00 (MSK){"#cWH"}.\n\
	O‘yinda bo‘lmasangiz, sovrin inventaringizga yuboriladi.\n\n\
	{"#cGRDialog"}* Tanlangan lotereya chiptasini sotib olmoqchimisiz?", _slot_id + 1, _itemname [ _slot_id ], _price [ _slot_id ], get_player_lottery_count ( playerid, _slot_id ) ) ;
	show_dialog ( playerid, d_winter_lottery_buy, DIALOG_STYLE_MSGBOX, "{"#cBHD"}Lotereya", global_string, "Olish", "Orqaga" ) ;
	return 1 ;
}

stock winter_OnDialogResponse ( playerid, dialogid, response, listitem, inputtext [ ] )
{
	#pragma unused inputtext
	switch ( dialogid )
	{
		case d_year_question:
		{
			if ( ! response ) return 1 ;
			
			new _id = -1 ;
			for ( new i = 0 ; i < 10 ; i ++ )
			{
				if ( player_yes_year_question [ playerid ] [ i ] != -1 ) continue ;
				
				_id = i ;
				break ;
			}
			
			if ( _id != -1 )
			{
				new _q_id = get_player_use_listitem ( playerid ) ;
				if ( year_yes_question [ _q_id ] == listitem ) player_yes_year_question [ playerid ] [ _id ] = 1 ;
				else player_yes_year_question [ playerid ] [ _id ] = 0 ;
			}
			
			if ( player_year_question [ playerid ] >= 9 || _id == -1 )
			{
				new _count = 0 ;
				for ( new i = 0 ; i < 10 ; i ++ )
				{
					if ( player_yes_year_question [ playerid ] [ i ] != 1 ) continue ;
					
					_count ++ ;
				}
				
				if ( _count >= 10 && p_info [ playerid ] [ level ] > 4 )
				{
					if ( random ( 10 ) == 1 ) give_player_item_prise ( playerid, RandomEx ( skin_cross + 4718, skin_cross + 4719 ), 1, 20 ) ;
					else 
					{
						new _acc_id ;
						if ( random ( 2 ) == 1 ) _acc_id = RandomEx ( 5016, 5019 ) ;
						else _acc_id = RandomEx ( 5016, 5019 ) ;
						give_player_item ( playerid, _acc_id ) ;
					}
				}
				
				give_player_donate ( playerid, _count * 10, 2 ) ;
				insert_donate_log ( playerid, INVALID_PLAYER_ID, _count * 10, p_info [ playerid ] [ donate ], "(donate) çàãàäêè" ) ;
				
				new scm_string [ 75 + 9 ] ;
				format ( scm_string, sizeof scm_string, "* Siz oldingiz: {"#cWH"}%d "donate_title" {55D400}topishmoqlarni yechganingiz uchun.", _count * 10 ) ;
				SendClientMessage ( playerid, col_green, scm_string ) ;
				
				year_quest [ playerid ] += 1 ;
				update_int_sql ( playerid, "u_year_quest", year_quest [ playerid ] ) ;
				
				year_quest_progress [ playerid ] = 0 ;
				update_int_sql ( playerid, "u_winter_progress", year_quest_progress [ playerid ] ) ;
			}
			else
			{
				player_year_question [ playerid ] ++ ;
				
				new _quest_id = 0 ;
				do
				{
					_quest_id = random ( sizeof year_yes_question ) ;
				}
				while ( player_non_year_question [ playerid ] [ _quest_id ] == 1 ) ;
				
				player_non_year_question [ playerid ] [ _quest_id ] = 1 ;
				set_player_use_listitem ( playerid, _quest_id ) ;
				show_year_question ( playerid, _quest_id ) ;
			}
			
			checking_winter_progress ( playerid, 1, 1 ) ;
			return 1 ;
		}
		case d_winter_lottery:
		{
			if ( ! response ) return 1 ;
			
			set_player_use_listitem ( playerid, listitem ) ;
			show_winter_lottery ( playerid, listitem ) ;
			return 1 ;
		}
		case d_winter_lottery_buy:
		{
			if ( ! response )
			{
				show_donate_winter ( playerid ) ;
				return 1 ;
			}
			
			static const _price [ ] = { 25, 45, 75, 150, 300 } ;
			
			new _id = get_player_use_listitem ( playerid ) ;
			if ( ! get_player_donate ( playerid, _price [ _id ], 2 ) )
			{
				show_winter_lottery ( playerid, _id ) ;
				return 1 ;
			}
			
			set_player_donate ( playerid, _price [ _id ], 2 ) ;
			insert_donate_log ( playerid, INVALID_PLAYER_ID, _price [ _id ], p_info [ playerid ] [ donate ], "(donate) ëîòåðåÿ" ) ;
			
			player_winter_lottery [ playerid ] [ _id ] += 1 ;
			
			new sql_string [ 85 + 9 + MAX_PLAYER_NAME ] ;
			format ( sql_string, sizeof sql_string, "INSERT INTO `winter_lottery` (`u_id`,`u_name`,`u_lottery`) VALUES ('%d','%s','%d')",
			p_info [ playerid ] [ id ], p_info [ playerid ] [ name ], _id ) ;
			mysql_tquery ( sql_connection, sql_string ) ;
			
			show_winter_lottery ( playerid, _id ) ;
			SendClientMessage ( playerid, col_white, !"{"#cGInfo"}* {"#cWH"}Lotereya chiptasi sotib olindi." ) ;
			return 1 ;
		}
	}
	return 0 ;
}

stock winter_OnPlayerDisconnect ( playerid )
{
	if ( year_quest [ playerid ] == 1 )
	{
		year_quest [ playerid ] += 1 ;
		update_int_sql ( playerid, "u_year_quest", year_quest [ playerid ] ) ;
				
		year_quest_progress [ playerid ] = 0 ;
		update_int_sql ( playerid, "u_winter_progress", year_quest_progress [ playerid ] ) ;
	}
	return 1 ;
}

stock get_player_lottery_count ( playerid, _l_id )
{
	new _l_count = 0 ;

	if ( player_winter_lottery [ playerid ] [ _l_id ] > 0 ) return player_winter_lottery [ playerid ] [ _l_id ] ;

	static const _str [ ] = "SELECT `u_id` FROM `winter_lottery` WHERE `u_id` = '%d' AND `u_lottery` = '%d'" ;
	new query_string [ sizeof _str + ( 9 * 2 ) ] ;
	format ( query_string, sizeof ( query_string ), _str, p_info [ playerid ] [ id ], _l_id ) ;
	new Cache:result = mysql_query ( sql_connection, query_string ) ;
	_l_count = cache_num_rows ( ) ;
	cache_delete ( result ) ;
	return _l_count ;
}

stock clear_player_lottery ( playerid )
{
	player_winter_lottery [ playerid ] [ 0 ] =
	player_winter_lottery [ playerid ] [ 1 ] =
	player_winter_lottery [ playerid ] [ 2 ] =
	player_winter_lottery [ playerid ] [ 3 ] =
	player_winter_lottery [ playerid ] [ 4 ] =
	player_year_question [ playerid ] = 0 ;
	
	player_non_year_question [ playerid ] = clear_player_questopn ;
	player_yes_year_question [ playerid ] = clear_player_yes ;
	player_winter_house [ playerid ] = clear_player_winter_house ;
	return 1 ;
}

CMD:winteritog ( playerid )
{
	if ( admin_info [ playerid ] [ admin ] < 8 ) return 1 ;
	
	for ( new i = 0 ; i < 5 ; i ++ )
	{
		new sql_string [ 126 + 9 ] ;
		format ( sql_string, sizeof sql_string, "SELECT * FROM `winter_lottery` WHERE `u_lottery` = '%d' ORDER BY RAND() LIMIT 1", i ) ;
		mysql_tquery ( sql_connection, sql_string, "winter_itog_callback", "d", i ) ;
	}
	return 1 ;
}

callback: winter_itog_callback ( _l_id )
{
	new rows, fields ;
	cache_get_data ( rows, fields ) ;
	if ( ! rows ) return 1 ;
	new _u_id = cache_get_field_content_int ( 0, "u_id", sql_connection ) ;
	new _account_name [ MAX_PLAYER_NAME ] ;
	cache_get_field_content ( 0, "u_name", _account_name, sql_connection, MAX_PLAYER_NAME ) ;
	
	new scm_string [ 45 + 9 + MAX_PLAYER_NAME ] ;
	format ( scm_string, sizeof scm_string, "* ¹%d lotereya g‘olibi: %s. Tabriklaymiz!", _l_id + 1, _account_name ) ;
	SendClientMessageToAll ( col_yellow, scm_string ) ;
	
	new sql_string [ 76 + ( 9 * 2 ) ] ;
	format ( sql_string, sizeof sql_string, "UPDATE `winter_winner` SET `u_id` = '%d' WHERE `u_lottery` = '%d' LIMIT 1", _u_id, _l_id ) ;
	mysql_tquery ( sql_connection, sql_string ) ;
	
	new header_string [ 64 ] ;
	format ( header_string, sizeof header_string, "Ëîòåðåÿ #%d", _l_id + 1 ) ;
	insert_debtor_message ( header_string, "{"#cGInfo"}* {"#cWH"}Âû ïîáåäèòåëè â ëîòåðåå!\nÈñïîëüçóéòå {"#cGInfo"}/rlot{"#cWH"}.", _u_id ) ;
	return 1 ;
}

CMD:rlot ( playerid )
{
	new sql_string [ 126 + 9 ] ;
	format ( sql_string, sizeof sql_string, "SELECT * FROM `winter_winner` WHERE `u_id` = '%d' LIMIT 1", p_info [ playerid ] [ id ] ) ;
	mysql_tquery ( sql_connection, sql_string, "winter_winner_callback", "d", playerid ) ;
	return 1 ;
}

callback: winter_winner_callback ( playerid )
{
	new rows, fields ;
	cache_get_data ( rows, fields ) ;
	if ( ! rows ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz lotereyada yutmadingiz!" ) ;
	
	new _u_lottery = cache_get_field_content_int ( 0, "u_lottery", sql_connection ) ;

	switch ( _u_lottery )
	{
		case 0:
		{
			give_player_item_prise ( playerid, 4645 + skin_cross, 1, -1 ) ;
			give_player_donate ( playerid, 1000, 2 ) ;
			insert_donate_log ( playerid, INVALID_PLAYER_ID, 1000, p_info [ playerid ] [ donate ], "(donate) âûéãðûø ëîòåðåÿ" ) ;
			
			new sql_format [ 200 ] ;
			format ( sql_format, sizeof sql_format, "UPDATE `users` SET `u_tag_style` = '2', `u_tag_text` = 'TOP', `u_tag_color` = '4582A1', `u_tag_color_box` = '4582A1' WHERE `u_id` = '%d' LIMIT 1", p_info [ playerid ] [ id ] ) ;
			mysql_tquery ( sql_connection, sql_format ) ;
		}
		case 1:
		{
			give_player_item_prise ( playerid, skin_cross + 4622, 1, -1 ) ;
			give_player_donate ( playerid, 1000, 2 ) ;
			insert_donate_log ( playerid, INVALID_PLAYER_ID, 1000, p_info [ playerid ] [ donate ], "(donate) âûéãðûø ëîòåðåÿ" ) ;
			
			new sql_format [ 200 ] ;
			format ( sql_format, sizeof sql_format, "UPDATE `users` SET `u_tag_style` = '2', `u_tag_text` = 'Ñóåòà', `u_tag_color` = '4582A1', `u_tag_color_box` = '4582A1' WHERE `u_id` = '%d' LIMIT 1", p_info [ playerid ] [ id ] ) ;
			mysql_tquery ( sql_connection, sql_format ) ;
		}
		case 2:
		{
			give_player_item_prise ( playerid, 3370, 1, -1 ) ;
			give_player_donate ( playerid, 1000, 2 ) ;
			insert_donate_log ( playerid, INVALID_PLAYER_ID, 1000, p_info [ playerid ] [ donate ], "(donate) âûéãðûø ëîòåðåÿ" ) ;
			
			new sql_format [ 200 ] ;
			format ( sql_format, sizeof sql_format, "UPDATE `users` SET `u_tag_style` = '2', `u_tag_text` = 'Ïåðâûé', `u_tag_color` = '4582A1', `u_tag_color_box` = '4582A1' WHERE `u_id` = '%d' LIMIT 1", p_info [ playerid ] [ id ] ) ;
			mysql_tquery ( sql_connection, sql_format ) ;
		}
		case 3:
		{
			give_player_item_prise ( playerid, skin_cross + 4707, 1, -1 ) ;
			give_player_item_prise ( playerid, 3377, 1, -1 ) ;
			give_player_donate ( playerid, 1000, 2 ) ;
			insert_donate_log ( playerid, INVALID_PLAYER_ID, 1000, p_info [ playerid ] [ donate ], "(donate) âûéãðûø ëîòåðåÿ" ) ;
			
			new sql_format [ 200 ] ;
			format ( sql_format, sizeof sql_format, "UPDATE `users` SET `u_tag_style` = '2', `u_tag_text` = 'Îòåö', `u_tag_color` = '4582A1', `u_tag_color_box` = '4582A1' WHERE `u_id` = '%d' LIMIT 1", p_info [ playerid ] [ id ] ) ;
			mysql_tquery ( sql_connection, sql_format ) ;
		}
		case 4:
		{
			give_player_item_prise ( playerid, 8253, 1, -1 ) ;
			give_player_item_prise ( playerid, 3382, 1, -1 ) ;
			give_player_donate ( playerid, 5000, 2 ) ;
			insert_donate_log ( playerid, INVALID_PLAYER_ID, 5000, p_info [ playerid ] [ donate ], "(donate) âûéãðûø ëîòåðåÿ" ) ;
			
			new sql_format [ 200 ] ;
			format ( sql_format, sizeof sql_format, "UPDATE `users` SET `u_tag_style` = '2', `u_tag_text` = 'Êîðîëü', `u_tag_color` = '4582A1', `u_tag_color_box` = '4582A1' WHERE `u_id` = '%d' LIMIT 1", p_info [ playerid ] [ id ] ) ;
			mysql_tquery ( sql_connection, sql_format ) ;
		}
	}
	
	new sql_string [ 76 + ( 9 * 2 ) ] ;
	format ( sql_string, sizeof sql_string, "UPDATE `winter_winner` SET `u_id` = '-1' WHERE `u_lottery` = '%d' LIMIT 1", _u_lottery ) ;
	mysql_tquery ( sql_connection, sql_string ) ;
	return 1 ;
}

/*CREATE TABLE `winter_winner` (`inc_id` INT(3) NOT NULL AUTO_INCREMENT , `u_id` INT(11) NOT NULL DEFAULT '0' , `u_lottery` INT(3) NOT NULL DEFAULT '0' , PRIMARY KEY (`inc_id`)) ENGINE = InnoDB; 
INSERT INTO `winter_winner` (`inc_id`, `u_id`, `u_lottery`) VALUES ('1', '-1', '0'), ('2', '-1', '1');
INSERT INTO `winter_winner` (`inc_id`, `u_id`, `u_lottery`) VALUES ('3', '-1', '2'), ('4', '-1', '3');
INSERT INTO `winter_winner` (`inc_id`, `u_id`, `u_lottery`) VALUES ('5', '-1', '4');*/