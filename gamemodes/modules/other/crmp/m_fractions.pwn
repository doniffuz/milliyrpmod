#define MAX_AUTO_RANK 				5
#define NEED_EMPLOYMENT_TO_RANK		2
new player_employment_tick [ MAX_PLAYERS ] ;

enum _emp_info
{
	emp_icon,
	emp_name [ 32 ],
	emp_max,
	emp_description [ 256 ],
	emp_help [ 256 ],
	emp_model [ 5 ],
	bool: emp_random
} ;

#define MAX_ARMY_EMP_INFO 7
new army_emp_info [ MAX_ARMY_EMP_INFO ] [ _emp_info ] =
{
	{ 2, "O‘q-dori yetkazish", 25, "Davlat tashkilotlari omborlariga 25 quti o‘q-dori yetkazing. (/armpanel)", "Tashkilot avtoturargohidan yuk mashinasini oling va ko‘rsatmalarga amal qiling.", { 1, 9, -1, -1, -1 }, false },
	{ 2, "Suv osti kemasi", 1, "Suv osti kemasini 1 marta nazoratga oling", "Suv osti kemasi tasodifiy vaqtda keladi.\nU kelganda chatda xabar chiqadi.", { 45, -1, -1, -1, -1 }, false },
	{ 2, "Kontrabanda", 1, "Jinoiy tashkilotlar posilkasini 1 marta qo‘lga kiriting", "Posilka tasodifiy vaqtda tashlanadi.\nU kelganda chatda xabar chiqadi.", { 49, -1, -1, -1, -1 }, false },
	{ 2, "Baza qo‘riqlovi", 3, "Harbiy bazaga kirgan 3 nafar jinoyatchini to‘xtating", "Harbiy bazadagi begonalarni yo‘q qiling.", { 89, -1, -1, -1, -1 }, false },
	{ 2, "Musodara", 1, "Musodarada qatnashing", "Guruh to‘plang va jinoiy tashkilot bazasiga boring.\nYetib borgach /confisc buyrug‘ini ishlating.", { 40, -1, -1, -1, -1 }, false },
	{ 2, "Ombor", 1, "Tashkilot omboridan biror narsa oling.", "Qurolxonaga boring va omborda qurol-yarog‘ bor-yo‘qligini tekshiring.", { 3, -1, -1, -1, -1 }, false },
	{ 2, "Harbiy bilet", 1, "Harbiy guvohnoma oling.", "Tashkilotda 15 soat o‘ynab, 3-darajaga erishishingiz kerak.", { 89, 90, 92, -1, -1 }, false }
} ;

#define MAX_POLICE_EMP_INFO 8
new police_emp_info [ MAX_POLICE_EMP_INFO ] [ _emp_info ] =
{
	{ 2, "Tintuv", 25, "25 kishini tintuv qiling.", "O‘yinchilar cho‘ntagini tekshirish uchun /frisk ishlating.", { 1, 9, -1, -1, -1 }, false },
	{ 2, "Jarimalar", 10, "10 ta jarima yozing.", "Qoidabuzar o‘yinchilarga jarima yozing. (/ticket)", { 84, -1, -1, -1, -1 }, false },
	{ 2, "Ombor", 1, "Tashkilot omboridan biror narsa oling.", "Qurolxonaga boring va omborda qurol-yarog‘ bor-yo‘qligini tekshiring.", { 9, -1, -1, -1, -1 }, false },
	{ 2, "Xavfli jinoyatchilar", 5, "Qidiruv darajasi 4+ bo‘lgan 5 nafar jinoyatchini tuting.", "Jinoyatchilarni qidirish uchun /wanted ishlating va sherigingizni unutmang.\nBu vazifada mukofot ko‘rsatilganlardan tasodifiy beriladi.", { 12047, 12048, 12049, 12050, 12051 }, true },
	{ 2, "Mashg‘ulot", 1, "Mashg‘ulot majmuasiga boring", "Bazangizdan mashg‘ulot majmuasini toping va unga boring.", { 1, -1, -1, -1, -1 }, false },
	{ 2, "Suv osti kemasi", 1, "Suv osti kemasini 1 marta nazoratga oling", "Suv osti kemasi tasodifiy vaqtda keladi.\nU kelganda chatda xabar chiqadi.\nBu vazifada mukofot ko‘rsatilganlardan tasodifiy beriladi.", { 1, 1, 2, 8, 9 }, true },
	{ 2, "Kontrabanda", 1, "Jinoiy tashkilotlar posilkasini 1 marta qo‘lga kiriting", "Posilka tasodifiy vaqtda tashlanadi.\nU kelganda chatda xabar chiqadi.\nBu vazifada mukofot ko‘rsatilganlardan tasodifiy beriladi.", { 1, 1, 2, 8, 9 }, true },
	{ 2, "Qo‘y terisidagi bo‘ri", 10, "Harbiylarning cho‘ntagini tekshiring", "Harbiy bazaga boring va harbiylarda taqiqlangan buyumlar bor-yo‘qligini tekshiring.\nTintuv uchun /frisk ishlating.", { 9, -1, -1, -1, -1 }, false }
} ;

#define MAX_MAYOR_EMP_INFO 3
new mayor_emp_info [ MAX_MAYOR_EMP_INFO ] [ _emp_info ] =
{
	{ 2, "Muhrlash", 1, "Ko‘chmas mulkni muhrlang.", "Hokimiyat binosi ichida mulkni muhrlash topshirig‘ini oling.", { 9, -1, -1, -1, -1 }, false },
	{ 2, "Mashg‘ulot", 1, "Mashg‘ulot majmuasiga boring", "Bazangizdan mashg‘ulot majmuasini toping va unga boring.", { 95, -1, -1, -1, -1 }, false },
	{ 2, "Advokat", 5, "5 nafar mahbusning ishini ko‘rib chiqing", "Politsiya bo‘limidagi vaqtincha saqlash xonasiga yoki qamoqxonaga boring.\nO‘yinchilarga yordam berish uchun /free ishlating.", { 1, 7, -1, -1, -1 }, false }
} ;

#define MAX_MEDIC_EMP_INFO 6
new medic_emp_info [ MAX_MEDIC_EMP_INFO ] [ _emp_info ] =
{
	{ 2, "Davolash", 20, "20 nafar o‘yinchini davolang.", "/heal buyrug‘ini ishlating.", { 1, 7, -1, -1, -1 }, false },
	{ 2, "Shifokor", 5, "5 ta chaqiruvni qabul qiling.", "/gomedhelp buyrug‘ini ishlating.", { 95, -1, -1, -1, -1 }, false },
	{ 2, "Tibbiy karta", 5, "10 ta tibbiy karta bering.", "/givemc buyrug‘ini ishlating.", { 45, -1, -1, -1, -1 }, false },
	{ 2, "Dostavka", 1000, "Tashkilot omborlariga 1.000 ta aptechka tarqating.", "Tashkilot avtoturargohidan transport oling va ko‘rsatmalarga amal qiling.", { 45, 7, -1, -1, -1 }, false },
	{ 2, "Harbiy shifokor", 10, "10 nafar harbiyni tibbiy ko‘rikdan o‘tkazing.", "Tibbiy karta bering, kerak bo‘lsa davolang.", { 1, 7, -1, -1, -1 }, false },
	{ 2, "Tibbiy ko‘rik", 10, "10 nafar politsiyachini tibbiy ko‘rikdan o‘tkazing.", "Tibbiy karta bering, kerak bo‘lsa davolang.", { 1, 7, -1, -1, -1 }, false }
} ;

#define MAX_GANG_EMP_INFO 2
new gang_emp_info [ MAX_GANG_EMP_INFO ] [ _emp_info ] =
{
	{ 2, "Davolash", 20, "20 nafar o‘yinchini davolang", "/heal buyrug‘i bilan 20 nafar o‘yinchini davolang.", { 1, 9, -1, -1, -1 }, false },
	{ 2, "Shifokor", 5, "5 ta chaqiruvni qabul qiling", "/goheal orqali 5 ta chaqiruvni qabul qiling.", { 4, -1, -1, -1, -1 }, false }
} ;

#define MAX_MAFIA_EMP_INFO 7
new mafia_emp_info [ MAX_MAFIA_EMP_INFO ] [ _emp_info ] =
{
	{ 2, "Hududni egallash", 1, "Hududni egallashda qatnashing.", "Egallash paytida raqib tashkilotdan 5 kishini o‘ldiring.", { 1, 7, -1, -1, -1 } },
	{ 2, "Suv osti kemasi", 1, "Suv osti kemasini 1 marta nazoratga oling", "Suv osti kemasi tasodifiy vaqtda keladi.\nU kelganda chatda xabar chiqadi.\nBu vazifada mukofot ko‘rsatilganlardan tasodifiy beriladi.", { 89, 90, 92, 93, 87 }, true },
	{ 2, "Kontrabanda", 1, "Jinoiy tashkilotlar posilkasini 1 marta qo‘lga kiriting", "Posilka tasodifiy vaqtda tashlanadi.\nU kelganda chatda xabar chiqadi.\nBu vazifada mukofot ko‘rsatilganlardan tasodifiy beriladi.", { 128, 95, 7, 9, 0 }, true },
	{ 2, "O‘q-dorilar", 3, "Armiya omboridan 3 marta o‘g‘irlik qiling", "Harbiy bazaga boring va uni o‘marib keting.\nQurol-yarog‘ pikaplarini qidiring.", { 7, -1, -1, -1, -1 }, false },
	{ 2, "Hitman's", 3, "3 ta qotillik buyurtmasini bajaring.", "Bazangiz yerto‘lasida qotillik buyurtmasini olish mumkin.\nQotillik buyurtma qilish uchun /contract ishlating.", { 9, -1, -1, -1, -1 }, false },
	{ 2, "Bank", 1, "Bankni o‘marib keting.", "Bazangiz yerto‘lasida bank o‘g‘riligini boshlash mumkin.\n4 kishilik jamoa to‘plang va olg‘a!", { 1, -1, -1, -1, -1 }, false },
	{ 2, "O‘q-dori yetkazish", 25, "Tashkilotingiz omboriga 25 quti o‘q-dori yetkazing.", "Omborni qurol bilan ham, aptechka bilan ham to‘ldirishingiz mumkin.", { 1, 7, -1, -1, -1 }, false }
} ;

#include <custom/fraction_packet>

stock show_employment_player ( playerid )
{
	new _fr_id = p_info [ playerid ] [ member ] ;
	if ( _fr_id > 0 )
	{
		new _max_emp = p_info [ playerid ] [ rank ] + NEED_EMPLOYMENT_TO_RANK ;
		if ( mayor_player ( playerid ) || gov_player ( playerid ) )
		{
			if ( _max_emp > MAX_MAYOR_EMP_INFO ) _max_emp = MAX_MAYOR_EMP_INFO ;
		}
		else if ( cop_player ( playerid ) || fbi_player ( playerid ) )
		{
			if ( _max_emp > MAX_POLICE_EMP_INFO ) _max_emp = MAX_POLICE_EMP_INFO ;
		}
		else if ( army_player ( playerid ) )
		{
			if ( _max_emp > MAX_ARMY_EMP_INFO ) _max_emp = MAX_ARMY_EMP_INFO ;
		}
		else if ( medic_player ( playerid ) )
		{
			if ( _max_emp > MAX_MEDIC_EMP_INFO ) _max_emp = MAX_MEDIC_EMP_INFO ;
		}
		else if ( mafia_player ( playerid ) )
		{
			if ( _max_emp > MAX_MAFIA_EMP_INFO ) _max_emp = MAX_MAFIA_EMP_INFO ;
		}
		
		empShow ( playerid, false ) ;
		if ( p_info [ playerid ] [ rank ] > MAX_AUTO_RANK ) empHeaderText ( playerid, "Siz avtomatik ko‘tarilishning eng yuqori darajasidasiz", "" ) ;
		else empHeaderText ( playerid, "Darajani ko‘tarish vazifalari", f_rank [ _fr_id - 1 ] [ p_info [ playerid ] [ rank ] ] ) ;
		
		new _count_player = 0, _str [ 12 ], _str2 [ 12 ] ;
		for ( new i = 0 ; i < MAX_EMPLOYMENT ; i ++ )
		{
			if ( ! p_info [ playerid ] [ emp_status ] [ i ] ) continue ;
			
			_count_player ++ ;
		}
		format ( _str, sizeof _str, "%d", _count_player ) ;
		format ( _str2, sizeof _str2, " / %d", _max_emp ) ;
		if ( _count_player >= _max_emp && p_info [ playerid ] [ rank ] <= MAX_AUTO_RANK ) empStatistic ( playerid, true, true, _max_emp, _count_player, _str, _str2, "Bajarildi / Kerakli vazifalar" ) ;
		else empStatistic ( playerid, true, false, _max_emp, _count_player, _str, _str2, "Bajarildi / Kerakli vazifalar" ) ;
		empGlobalInfo ( playerid, "Mehnat daftarchasi", f_info [ _fr_id - 1 ] [ f_name ] ) ;
		empTaskItem ( playerid, _fr_id ) ;
	}
	else
	{
		empShow ( playerid, true ) ;
		empHeaderText ( playerid, "Siz hech qaysi tashkilotda emassiz", "" ) ;
		empStatistic ( playerid, false, false, 100, 0, "", "", "" ) ;
		empGlobalInfo ( playerid, "Mehnat daftarchasi", "" ) ;
	}
	empTopTable ( playerid, false ) ;
            
	toggle_controlable ( playerid, false ) ;

	TogglePlayerHudElement ( playerid, HUD_ELEMENT_CHAT, false ) ;
	TogglePlayerHudElement ( playerid, HUD_ELEMENT_WIDGETS, false ) ;
	TogglePlayerHudElement ( playerid, HUD_ELEMENT_BUTTONS, false ) ;
	TogglePlayerHudElement ( playerid, HUD_ELEMENT_HUD, false ) ;
	TogglePlayerHudElement ( playerid, HUD_ELEMENT_KILL_LIST, false ) ;
	TogglePlayerHudElement ( playerid, HUD_ELEMENT_TEXTLABELS, false ) ;
	return 1 ;
}

stock give_emp_progress ( playerid, _q_id, _progress )
{
	if ( p_info [ playerid ] [ member ] < 1 ) return 1 ;
	if ( p_info [ playerid ] [ emp_status ] [ _q_id ] ) return 1 ;
	
	if ( mayor_player ( playerid ) || gov_player ( playerid ) )
	{
		if ( p_info [ playerid ] [ emp_progress ] [ _q_id ] >= mayor_emp_info [ _q_id ] [ emp_max ] ) return 1 ;
		
		p_info [ playerid ] [ emp_progress ] [ _q_id ] += _progress ;
		if ( p_info [ playerid ] [ emp_progress ] [ _q_id ] >= mayor_emp_info [ _q_id ] [ emp_max ] ) p_info [ playerid ] [ emp_status ] [ _q_id ] = true ;
		
		new _item ;
		if ( mayor_emp_info [ _q_id ] [ emp_random ] )
		{
			_item = mayor_emp_info [ _q_id ] [ emp_model ] [ random ( 5 ) ] ;
			give_player_item_prise ( playerid, _item, 1 ) ;

			global_string [ 0 ] = EOS ;
			format ( global_string, 128, "* Sizga '%s' buyumi berildi. Inventarni oching, /mm yoki radial menyudan foydalaning.", item_name ( _item ) ) ;
			SendClientMessage ( playerid, col_yellow, global_string ) ;
		}
		else
		{
			for ( new i = 0 ; i < 5 ; i ++ )
			{
				_item = mayor_emp_info [ _q_id ] [ emp_model ] [ i ] ;
				if ( _item == -1 ) continue ;
				
				give_player_item_prise ( playerid, _item, 1 ) ;

				global_string [ 0 ] = EOS ;
				format ( global_string, 128, "* Sizga '%s' buyumi berildi. Inventarni oching, /mm yoki radial menyudan foydalaning.", item_name ( _item ) ) ;
				SendClientMessage ( playerid, col_yellow, global_string ) ;
			}
		}
	}
	else if ( cop_player ( playerid ) || fbi_player ( playerid ) )
	{
		if ( p_info [ playerid ] [ emp_progress ] [ _q_id ] >= police_emp_info [ _q_id ] [ emp_max ] ) return 1 ;
		
		p_info [ playerid ] [ emp_progress ] [ _q_id ] += _progress ;
		if ( p_info [ playerid ] [ emp_progress ] [ _q_id ] >= police_emp_info [ _q_id ] [ emp_max ] ) p_info [ playerid ] [ emp_status ] [ _q_id ] = true ;
		
		new _item ;
		if ( police_emp_info [ _q_id ] [ emp_random ] )
		{
			_item = police_emp_info [ _q_id ] [ emp_model ] [ random ( 5 ) ] ;
			give_player_item_prise ( playerid, _item, 1 ) ;

			global_string [ 0 ] = EOS ;
			format ( global_string, 128, "* Sizga '%s' buyumi berildi. Inventarni oching, /mm yoki radial menyudan foydalaning.", item_name ( _item ) ) ;
			SendClientMessage ( playerid, col_yellow, global_string ) ;
		}
		else
		{
			for ( new i = 0 ; i < 5 ; i ++ )
			{
				_item = police_emp_info [ _q_id ] [ emp_model ] [ i ] ;
				if ( _item == -1 ) continue ;
				
				give_player_item_prise ( playerid, _item, 1 ) ;

				global_string [ 0 ] = EOS ;
				format ( global_string, 128, "* Sizga '%s' buyumi berildi. Inventarni oching, /mm yoki radial menyudan foydalaning.", item_name ( _item ) ) ;
				SendClientMessage ( playerid, col_yellow, global_string ) ;
			}
		}
	}
	else if ( army_player ( playerid ) )
	{
		if ( p_info [ playerid ] [ emp_progress ] [ _q_id ] >= army_emp_info [ _q_id ] [ emp_max ] ) return 1 ;
		
		p_info [ playerid ] [ emp_progress ] [ _q_id ] += _progress ;
		if ( p_info [ playerid ] [ emp_progress ] [ _q_id ] >= army_emp_info [ _q_id ] [ emp_max ] ) p_info [ playerid ] [ emp_status ] [ _q_id ] = true ;
		
		new _item ;
		if ( army_emp_info [ _q_id ] [ emp_random ] )
		{
			_item = army_emp_info [ _q_id ] [ emp_model ] [ random ( 5 ) ] ;
			give_player_item_prise ( playerid, _item, 1 ) ;

			global_string [ 0 ] = EOS ;
			format ( global_string, 128, "* Sizga '%s' buyumi berildi. Inventarni oching, /mm yoki radial menyudan foydalaning.", item_name ( _item ) ) ;
			SendClientMessage ( playerid, col_yellow, global_string ) ;
		}
		else
		{
			for ( new i = 0 ; i < 5 ; i ++ )
			{
				_item = army_emp_info [ _q_id ] [ emp_model ] [ i ] ;
				if ( _item == -1 ) continue ;
				
				give_player_item_prise ( playerid, _item, 1 ) ;

				global_string [ 0 ] = EOS ;
				format ( global_string, 128, "* Sizga '%s' buyumi berildi. Inventarni oching, /mm yoki radial menyudan foydalaning.", item_name ( _item ) ) ;
				SendClientMessage ( playerid, col_yellow, global_string ) ;
			}
		}
	}
	else if ( medic_player ( playerid ) )
	{
		if ( p_info [ playerid ] [ emp_progress ] [ _q_id ] >= medic_emp_info [ _q_id ] [ emp_max ] ) return 1 ;
		
		p_info [ playerid ] [ emp_progress ] [ _q_id ] += _progress ;
		if ( p_info [ playerid ] [ emp_progress ] [ _q_id ] >= medic_emp_info [ _q_id ] [ emp_max ] ) p_info [ playerid ] [ emp_status ] [ _q_id ] = true ;
		
		new _item ;
		if ( medic_emp_info [ _q_id ] [ emp_random ] )
		{
			_item = medic_emp_info [ _q_id ] [ emp_model ] [ random ( 5 ) ] ;
			give_player_item_prise ( playerid, _item, 1 ) ;

			global_string [ 0 ] = EOS ;
			format ( global_string, 128, "* Sizga '%s' buyumi berildi. Inventarni oching, /mm yoki radial menyudan foydalaning.", item_name ( _item ) ) ;
			SendClientMessage ( playerid, col_yellow, global_string ) ;
		}
		else
		{
			for ( new i = 0 ; i < 5 ; i ++ )
			{
				_item = medic_emp_info [ _q_id ] [ emp_model ] [ i ] ;
				if ( _item == -1 ) continue ;
				
				give_player_item_prise ( playerid, _item, 1 ) ;

				global_string [ 0 ] = EOS ;
				format ( global_string, 128, "* Sizga '%s' buyumi berildi. Inventarni oching, /mm yoki radial menyudan foydalaning.", item_name ( _item ) ) ;
				SendClientMessage ( playerid, col_yellow, global_string ) ;
			}
		}
	}
	else if ( mafia_player ( playerid ) )
	{
		if ( p_info [ playerid ] [ emp_progress ] [ _q_id ] >= mafia_emp_info [ _q_id ] [ emp_max ] ) return 1 ;
		
		p_info [ playerid ] [ emp_progress ] [ _q_id ] += _progress ;
		if ( p_info [ playerid ] [ emp_progress ] [ _q_id ] >= mafia_emp_info [ _q_id ] [ emp_max ] ) p_info [ playerid ] [ emp_status ] [ _q_id ] = true ;
		
		new _item ;
		if ( mafia_emp_info [ _q_id ] [ emp_random ] )
		{
			_item = mafia_emp_info [ _q_id ] [ emp_model ] [ random ( 5 ) ] ;
			give_player_item_prise ( playerid, _item, 1 ) ;

			global_string [ 0 ] = EOS ;
			format ( global_string, 128, "* Sizga '%s' buyumi berildi. Inventarni oching, /mm yoki radial menyudan foydalaning.", item_name ( _item ) ) ;
			SendClientMessage ( playerid, col_yellow, global_string ) ;
		}
		else
		{
			for ( new i = 0 ; i < 5 ; i ++ )
			{
				_item = mafia_emp_info [ _q_id ] [ emp_model ] [ i ] ;
				if ( _item == -1 ) continue ;
				
				give_player_item_prise ( playerid, _item, 1 ) ;

				global_string [ 0 ] = EOS ;
				format ( global_string, 128, "* Sizga '%s' buyumi berildi. Inventarni oching, /mm yoki radial menyudan foydalaning.", item_name ( _item ) ) ;
				SendClientMessage ( playerid, col_yellow, global_string ) ;
			}
		}
	}
	
	new sql_string [ 512 ] ;
	format ( sql_string, sizeof sql_string, "UPDATE `users` SET `u_emp_status` = '%d|%d|%d|%d|%d|%d|%d|%d|%d|%d', `u_emp_progress` = '%d|%d|%d|%d|%d|%d|%d|%d|%d|%d' WHERE `u_id` = '%d' LIMIT 1",
	p_info [ playerid ] [ emp_status ] [ 0 ], p_info [ playerid ] [ emp_status ] [ 1 ], p_info [ playerid ] [ emp_status ] [ 2 ], p_info [ playerid ] [ emp_status ] [ 3 ], p_info [ playerid ] [ emp_status ] [ 4 ],
	p_info [ playerid ] [ emp_status ] [ 5 ], p_info [ playerid ] [ emp_status ] [ 6 ], p_info [ playerid ] [ emp_status ] [ 7 ], p_info [ playerid ] [ emp_status ] [ 8 ], p_info [ playerid ] [ emp_status ] [ 9 ],
	p_info [ playerid ] [ emp_progress ] [ 0 ], p_info [ playerid ] [ emp_progress ] [ 1 ], p_info [ playerid ] [ emp_progress ] [ 2 ], p_info [ playerid ] [ emp_progress ] [ 3 ], p_info [ playerid ] [ emp_progress ] [ 4 ],
	p_info [ playerid ] [ emp_progress ] [ 5 ], p_info [ playerid ] [ emp_progress ] [ 6 ], p_info [ playerid ] [ emp_progress ] [ 7 ], p_info [ playerid ] [ emp_progress ] [ 8 ], p_info [ playerid ] [ emp_progress ] [ 9 ],
	p_info [ playerid ] [ id ] ) ;
	mysql_tquery ( sql_connection, sql_string ) ;
	return 1 ;
}

stock show_packet_fraction ( playerid, _param1, _param2, _param3 )
{
	if ( _param1 == 0 )
	{
		if ( _param2 == 0 )
		{
			empHide ( playerid ) ;
            
			toggle_controlable ( playerid, true ) ;

			TogglePlayerHudElement ( playerid, HUD_ELEMENT_CHAT, true ) ;
			TogglePlayerHudElement ( playerid, HUD_ELEMENT_WIDGETS, true ) ;
			TogglePlayerHudElement ( playerid, HUD_ELEMENT_BUTTONS, true ) ;
			TogglePlayerHudElement ( playerid, HUD_ELEMENT_HUD, true ) ;
			TogglePlayerHudElement ( playerid, HUD_ELEMENT_KILL_LIST, true ) ;
			TogglePlayerHudElement ( playerid, HUD_ELEMENT_TEXTLABELS, true ) ;
		}
		else if ( _param2 == 1 )
		{
			new _fr_id = p_info [ playerid ] [ member ] ;
			if ( _fr_id > 0 )
			{
				new _max_emp = p_info [ playerid ] [ rank ] + NEED_EMPLOYMENT_TO_RANK ;
				if ( mayor_player ( playerid ) || gov_player ( playerid ) )
				{
					if ( _max_emp > MAX_MAYOR_EMP_INFO ) _max_emp = MAX_MAYOR_EMP_INFO ;
				}
				else if ( cop_player ( playerid ) || fbi_player ( playerid ) )
				{
					if ( _max_emp > MAX_POLICE_EMP_INFO ) _max_emp = MAX_POLICE_EMP_INFO ;
				}
				else if ( army_player ( playerid ) )
				{
					if ( _max_emp > MAX_ARMY_EMP_INFO ) _max_emp = MAX_ARMY_EMP_INFO ;
				}
				else if ( medic_player ( playerid ) )
				{
					if ( _max_emp > MAX_MEDIC_EMP_INFO ) _max_emp = MAX_MEDIC_EMP_INFO ;
				}
				else if ( mafia_player ( playerid ) )
				{
					if ( _max_emp > MAX_MAFIA_EMP_INFO ) _max_emp = MAX_MAFIA_EMP_INFO ;
				}
				
				empShow ( playerid, false ) ;
				if ( p_info [ playerid ] [ rank ] > MAX_AUTO_RANK ) empHeaderText ( playerid, "Siz avtomatik ko‘tarilishning eng yuqori darajasidasiz", "" ) ;
				else empHeaderText ( playerid, "Darajani ko‘tarish vazifalari", f_rank [ _fr_id - 1 ] [ p_info [ playerid ] [ rank ] ] ) ;
				
				new _count_player = 0, _str [ 12 ], _str2 [ 12 ] ;
				for ( new i = 0 ; i < MAX_EMPLOYMENT ; i ++ )
				{
					if ( ! p_info [ playerid ] [ emp_status ] [ i ] ) continue ;
					
					_count_player ++ ;
				}
				format ( _str, sizeof _str, "%d", _count_player ) ;
				format ( _str2, sizeof _str2, " / %d", _max_emp ) ;
				if ( _count_player >= _max_emp && p_info [ playerid ] [ rank ] <= MAX_AUTO_RANK ) empStatistic ( playerid, true, true, _max_emp, _count_player, _str, _str2, "Bajarildi / Kerakli vazifalar" ) ;
				else empStatistic ( playerid, true, false, _max_emp, _count_player, _str, _str2, "Bajarildi / Kerakli vazifalar" ) ;
				empGlobalInfo ( playerid, "Mehnat daftarchasi", f_info [ _fr_id - 1 ] [ f_name ] ) ;
				empTaskItem ( playerid, _fr_id ) ;
			}
			else
			{
				empShow ( playerid, true ) ;
				empHeaderText ( playerid, "Siz hech qaysi tashkilotda emassiz", "" ) ;
				empStatistic ( playerid, false, false, 100, 0, "", "", "" ) ;
				empGlobalInfo ( playerid, "Mehnat daftarchasi", "" ) ;
			}
			empTopTable ( playerid, false ) ;
		}
		else if ( _param2 == 2 )
		{
			if ( GetTickCount ( ) - player_employment_tick [ playerid ] < 15000 )
			{
				send_check_cinfo ( playerid, "Tarixni har 15 soniyada bir marta ko‘rish mumkin.", 0, 300, CINFO_OTHER_ID, CINFO_TYPE_AREA, PICTURE_INFO_ERROR, "", "" ) ;
				return 1 ;
			}
			
			empTopTable ( playerid, true ) ;
			empHeaderText ( playerid, "O‘yinchining tashkilotlar tarixini ko‘ryapsiz", p_info [ playerid ] [ name ] ) ;
			empStatistic ( playerid, false, false, 100, 0, "", "", "" ) ;
			empGlobalInfo ( playerid, "", "" ) ;
			
			static const _str [ ] = "SELECT * FROM `users_jobinfo` WHERE `ji_uid` = '%d' ORDER BY `users_jobinfo`.`ji_id` DESC LIMIT 50" ;
			new query_string [ sizeof _str + 9 ] ;
			format ( query_string, sizeof ( query_string ), _str, p_info [ playerid ] [ id ] ) ;
			mysql_tquery ( sql_connection, query_string, "employment_callback", "i", playerid ) ;
			
			player_employment_tick [ playerid ] = GetTickCount ( ) ;
		}
		else if ( _param2 == 3 )
		{
			new _max_emp = p_info [ playerid ] [ rank ] + NEED_EMPLOYMENT_TO_RANK ;
			if ( mayor_player ( playerid ) || gov_player ( playerid ) )
			{
				if ( _max_emp > MAX_MAYOR_EMP_INFO ) _max_emp = MAX_MAYOR_EMP_INFO ;
			}
			else if ( cop_player ( playerid ) || fbi_player ( playerid ) )
			{
				if ( _max_emp > MAX_POLICE_EMP_INFO ) _max_emp = MAX_POLICE_EMP_INFO ;
			}
			else if ( army_player ( playerid ) )
			{
				if ( _max_emp > MAX_ARMY_EMP_INFO ) _max_emp = MAX_ARMY_EMP_INFO ;
			}
			else if ( medic_player ( playerid ) )
			{
				if ( _max_emp > MAX_MEDIC_EMP_INFO ) _max_emp = MAX_MEDIC_EMP_INFO ;
			}
			else if ( mafia_player ( playerid ) )
			{
				if ( _max_emp > MAX_MAFIA_EMP_INFO ) _max_emp = MAX_MAFIA_EMP_INFO ;
			}
			
			new _count_player = 0, _str [ 12 ], _str2 [ 12 ], _fr_id = p_info [ playerid ] [ member ] ;
			for ( new i = 0 ; i < MAX_EMPLOYMENT ; i ++ )
			{
				if ( ! p_info [ playerid ] [ emp_status ] [ i ] ) continue ;
					
				_count_player ++ ;
			}
			
			gettime_clear_employment ( playerid ) ;
			
			if ( _count_player >= _max_emp && p_info [ playerid ] [ rank ] <= MAX_AUTO_RANK )
			{
				empShow ( playerid, false ) ;
				if ( p_info [ playerid ] [ rank ] > MAX_AUTO_RANK ) empHeaderText ( playerid, "Siz avtomatik ko‘tarilishning eng yuqori darajasidasiz", "" ) ;
				else empHeaderText ( playerid, "Darajani ko‘tarish vazifalari", f_rank [ _fr_id - 1 ] [ p_info [ playerid ] [ rank ] ] ) ;
			
				p_info [ playerid ] [ rank ] += 1 ;
				update_int_sql ( playerid, "u_rank", p_info [ playerid ] [ rank ] ) ;
				
				format ( _str, sizeof _str, "%d", _count_player ) ;
				format ( _str2, sizeof _str2, " / %d", _max_emp ) ;
				if ( _count_player >= _max_emp && p_info [ playerid ] [ rank ] <= MAX_AUTO_RANK ) empStatistic ( playerid, true, true, _max_emp, _count_player, _str, _str2, "Bajarildi / Kerakli vazifalar" ) ;
				else empStatistic ( playerid, true, false, _max_emp, _count_player, _str, _str2, "Bajarildi / Kerakli vazifalar" ) ;
				empGlobalInfo ( playerid, "Mehnat daftarchasi", f_info [ _fr_id - 1 ] [ f_name ] ) ;
				empTaskItem ( playerid, _fr_id ) ;
			}
			else send_check_cinfo ( playerid, "Avtomatik ko‘tarilishning eng yuqori darajasiga yetdingiz.", 0, 300, CINFO_FRACTION_GUNS_ID, CINFO_TYPE_AREA, PICTURE_INFO_ERROR, "", "" ) ;
		}
	}
	else if ( _param1 == 1 )
	{
		if ( _param2 == 1 )
		{
			if ( mayor_player ( playerid ) || gov_player ( playerid ) )
			{
				if ( _param3 >= MAX_MAYOR_EMP_INFO ) return 1 ;
			}
			else if ( cop_player ( playerid ) || fbi_player ( playerid ) )
			{
				if ( _param3 >= MAX_POLICE_EMP_INFO ) return 1 ;
			}
			else if ( army_player ( playerid ) )
			{
				if ( _param3 >= MAX_ARMY_EMP_INFO ) return 1 ;
			}
			else if ( medic_player ( playerid ) )
			{
				if ( _param3 >= MAX_MEDIC_EMP_INFO ) return 1 ;
			}
			else if ( mafia_player ( playerid ) )
			{
				if ( _param3 >= MAX_MAFIA_EMP_INFO ) return 1 ;
			}
			
			empSubTaskItem ( playerid, p_info [ playerid ] [ member ], _param3 ) ;
		}
		else if ( _param2 == 2 )
		{
			if ( mayor_player ( playerid ) || gov_player ( playerid ) )
			{
				if ( _param3 >= MAX_MAYOR_EMP_INFO ) return 1 ;
			}
			else if ( cop_player ( playerid ) || fbi_player ( playerid ) )
			{
				if ( _param3 >= MAX_POLICE_EMP_INFO ) return 1 ;
			}
			else if ( army_player ( playerid ) )
			{
				if ( _param3 >= MAX_ARMY_EMP_INFO ) return 1 ;
			}
			else if ( medic_player ( playerid ) )
			{
				if ( _param3 >= MAX_MEDIC_EMP_INFO ) return 1 ;
			}
			else if ( mafia_player ( playerid ) )
			{
				if ( _param3 >= MAX_MAFIA_EMP_INFO ) return 1 ;
			}
			
			global_string [ 0 ] = EOS ;
			if ( mayor_player ( playerid ) || gov_player ( playerid ) ) format ( global_string, 312, "{"#cWH"}%s", mayor_emp_info [ _param3 ] [ emp_help ] ) ;
			else if ( cop_player ( playerid ) || fbi_player ( playerid ) ) format ( global_string, 312, "{"#cWH"}%s", police_emp_info [ _param3 ] [ emp_help ] ) ;
			else if ( army_player ( playerid ) ) format ( global_string, 312, "{"#cWH"}%s", army_emp_info [ _param3 ] [ emp_help ] ) ;
			else if ( medic_player ( playerid ) ) format ( global_string, 312, "{"#cWH"}%s", medic_emp_info [ _param3 ] [ emp_help ] ) ;
			else if ( mafia_player ( playerid ) ) format ( global_string, 312, "{"#cWH"}%s", mafia_emp_info [ _param3 ] [ emp_help ] ) ;
			show_dialog ( playerid, d_none, DIALOG_STYLE_MSGBOX, "{"#cBHD"}Ma`lumot", global_string, "Qabul", "" ) ;
		}
	}
	return 1 ;
}

stock gettime_clear_employment ( playerid )
{
	for ( new i = 0 ; i < MAX_EMPLOYMENT ; i ++ )
	{
		p_info [ playerid ] [ emp_status ] [ i ] = 0 ;
		p_info [ playerid ] [ emp_progress ] [ i ] = 0 ;
	}
	
	new sql_string [ 512 ] ;
	format ( sql_string, sizeof sql_string, "UPDATE `users` SET `u_emp_status` = '%d|%d|%d|%d|%d|%d|%d|%d|%d|%d', `u_emp_progress` = '%d|%d|%d|%d|%d|%d|%d|%d|%d|%d' WHERE `u_id` = '%d' LIMIT 1",
	p_info [ playerid ] [ emp_status ] [ 0 ], p_info [ playerid ] [ emp_status ] [ 1 ], p_info [ playerid ] [ emp_status ] [ 2 ], p_info [ playerid ] [ emp_status ] [ 3 ], p_info [ playerid ] [ emp_status ] [ 4 ],
	p_info [ playerid ] [ emp_status ] [ 5 ], p_info [ playerid ] [ emp_status ] [ 6 ], p_info [ playerid ] [ emp_status ] [ 7 ], p_info [ playerid ] [ emp_status ] [ 8 ], p_info [ playerid ] [ emp_status ] [ 9 ],
	p_info [ playerid ] [ emp_progress ] [ 0 ], p_info [ playerid ] [ emp_progress ] [ 1 ], p_info [ playerid ] [ emp_progress ] [ 2 ], p_info [ playerid ] [ emp_progress ] [ 3 ], p_info [ playerid ] [ emp_progress ] [ 4 ],
	p_info [ playerid ] [ emp_progress ] [ 5 ], p_info [ playerid ] [ emp_progress ] [ 6 ], p_info [ playerid ] [ emp_progress ] [ 7 ], p_info [ playerid ] [ emp_progress ] [ 8 ], p_info [ playerid ] [ emp_progress ] [ 9 ],
	p_info [ playerid ] [ id ] ) ;
	mysql_tquery ( sql_connection, sql_string ) ;
	return 1 ;
}

stock show_employment ( playerid, targetid )
{
	empShow ( targetid, false ) ;
	empHeaderText ( targetid, "O‘yinchining tashkilotlar tarixini ko‘ryapsiz", p_info [ playerid ] [ name ] ) ;
	empStatistic ( targetid, false, false, 100, 0, "", "", "" ) ;
	empGlobalInfo ( targetid, "", "" ) ;
	empTopTable ( targetid, true ) ;
			
	static const _str [ ] = "SELECT * FROM `users_jobinfo` WHERE `ji_uid` = '%d' ORDER BY `users_jobinfo`.`ji_id` DESC LIMIT 50" ;
	new query_string [ sizeof _str + 9 ] ;
	format ( query_string, sizeof ( query_string ), _str, p_info [ playerid ] [ id ] ) ;
	mysql_tquery ( sql_connection, query_string, "employment_callback", "i", targetid ) ;
	
	send_check_cinfo ( playerid, "Bo‘limni almashtirsangiz, o‘z statistikangizga o‘tasiz.", 0, 300, CINFO_FRACTION_GUNS_ID, CINFO_TYPE_AREA, PICTURE_INFO_WARNING, "", "" ) ;
	return 1 ;
}

callback: employment_callback ( playerid )
{
	new rows, fields ;
	cache_get_data ( rows, fields ) ;

	if ( rows )
	{
		new BitStream:bitstream = BS_New();
		BS_WriteValue(bitstream, PR_UINT8, PACKET_CUSTOMRPC);
		BS_WriteValue(bitstream, PR_UINT32, RPC_FRACTION);
		
		BS_WriteValue(bitstream, PR_INT8, 8);
		BS_WriteValue(bitstream, PR_UINT8, rows);
		
	    global_string [ 0 ] = EOS ;
		new line_string [ 128 ], ji_date [ 16 ], ji_reason [ 32 ], ji_fraction, ji_rank, ji_type ;
		for ( new i = 0 ; i < rows ; i ++ )
		{
			ji_fraction = cache_get_field_content_int ( i, "ji_fraction", sql_connection ) ;
			ji_rank = cache_get_field_content_int ( i, "ji_rank", sql_connection ) ;
			ji_type = cache_get_field_content_int ( i, "ji_type", sql_connection ) ;

			cache_get_field_content ( i, "ji_date", ji_date, sql_connection, 16 ) ;
			cache_get_field_content ( i, "ji_reason", ji_reason, sql_connection, 32 ) ;

			format ( line_string, sizeof line_string, "%s", f_info [ ji_fraction - 1 ] [ f_name ] ) ;
			BS_WriteValue(bitstream, PR_UINT8, strlen ( line_string ) ) ;
			BS_WriteValue(bitstream, PR_STRING, line_string ) ;

			switch ( ji_type )
			{
				case LABOR_TYPE_INVITE: format ( line_string, sizeof line_string, "/invite" ) ;
				case LABOR_TYPE_UNINVITE: format ( line_string, sizeof line_string, "/uninvite" ) ;
				case LABOR_TYPE_UNINVITE_LEAVE: format ( line_string, sizeof line_string, "/leave" ) ;
				case LABOR_TYPE_NEXT_RANG: format ( line_string, sizeof line_string, "/rank" ) ;
				case LABOR_TYPE_BACK_RANG: format ( line_string, sizeof line_string, "/rank" ) ;
				case LABOR_TYPE_TICKET: format ( line_string, sizeof line_string, "/fwarn" ) ;
			}
			BS_WriteValue(bitstream, PR_UINT8, strlen ( line_string ) ) ;
			BS_WriteValue(bitstream, PR_STRING, line_string ) ;

			switch ( ji_type )
			{
				case LABOR_TYPE_INVITE: format ( line_string, sizeof line_string, "%s lavozimiga tayinlandi", f_rank [ ji_fraction - 1 ] [ ji_rank - 1 ] ) ;
				case LABOR_TYPE_UNINVITE: format ( line_string, sizeof line_string, "%s lavozimidan bo‘shatildi. Sabab: %s", f_rank [ ji_fraction - 1 ] [ ji_rank - 1 ], ji_reason ) ;
				case LABOR_TYPE_UNINVITE_LEAVE: format ( line_string, sizeof line_string, "%s lavozimini o‘z xohishi bilan tark etdi", f_rank [ ji_fraction - 1 ] [ ji_rank - 1 ] ) ;
				case LABOR_TYPE_NEXT_RANG: format ( line_string, sizeof line_string, "%s lavozimiga ko‘tarildi", f_rank [ ji_fraction - 1 ] [ ji_rank - 1 ] ) ;
				case LABOR_TYPE_BACK_RANG: format ( line_string, sizeof line_string, "%s lavozimiga tushirildi", f_rank [ ji_fraction - 1 ] [ ji_rank - 1 ] ) ;
				case LABOR_TYPE_TICKET: format ( line_string, sizeof line_string, "Hayfsan oldi. Sabab: %s", ji_reason ) ;
			}
			BS_WriteValue(bitstream, PR_UINT8, strlen ( line_string ) ) ;
			BS_WriteValue(bitstream, PR_STRING, line_string ) ;

			format ( line_string, sizeof line_string, "-" ) ;
			BS_WriteValue(bitstream, PR_UINT8, strlen ( line_string ) ) ;
			BS_WriteValue(bitstream, PR_STRING, line_string ) ;

			format ( line_string, sizeof line_string, "%s", ji_date ) ;
			BS_WriteValue(bitstream, PR_UINT8, strlen ( line_string ) ) ;
			BS_WriteValue(bitstream, PR_STRING, line_string ) ;
		}

		PR_SendPacket(bitstream, playerid);

		BS_Delete(bitstream);
	}
	else send_check_cinfo ( playerid, "Sizda mehnat tarixi yo‘q.", 0, 300, CINFO_OTHER_ID, CINFO_TYPE_AREA, PICTURE_INFO_ERROR, "", "" ) ;
	return 1 ;
}