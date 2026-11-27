#define incass_km_pay 2000
#define incass_pay_actor 500
#define incass_bizz_pay 5000

#define incass_model_id 413

enum
{
	d_invite_incass = 17000,
	d_job_incass,
	
	d_collector_panel,
	d_collector_biz,
	d_collector_atm,
	d_collector_atm_set
} ;

new incass_player_rool [ MAX_PLAYERS ] ;

new Float: actor_incass_pos [ 3 ] = { -90.2223, 712.4904, 1600.1958 } ;
new Float: actor_incass_position [ 4 ] [ 4 ] =
{
	{ -90.1949, 711.4156, 1600.1958, 356.3094 },
	{ -90.1949, 711.4156, 1600.1958, 356.3094 },
	{ -90.1949, 711.4156, 1600.1958, 356.3094 },
	{ -90.1949, 711.4156, 1600.1958, 356.3094 }
} ;

new Float: start_inkass_position [ 3 ] = { -86.6605, 712.6578, 1600.1958 } ;

stock clear_player_incass ( playerid )
{
	p_info [ playerid ] [ incass_invite ] = INVALID_PLAYER_ID ;
	incass_player_rool [ playerid ] = 0 ;
	return 1 ;
}

stock incass_OnGameModeInit ( )
{
	static actorid ;
	for ( new i = 0 ; i < sizeof actor_incass_position ; i ++ )
	{
		actorid = CreateActor ( 80, actor_incass_position [ i ] [ 0 ], actor_incass_position [ i ] [ 1 ], actor_incass_position [ i ] [ 2 ], actor_incass_position [ i ] [ 3 ] ) ;
		SetActorVirtualWorld ( actorid, bank_world [ i ] ) ;
	}
	
	CreateDynamic3DTextLabel ( "** Inkassatsiya xizmati boshlig‘i **\n{"#cGR3D"}Maosh olish uchun yaqinlashing", col_blue, actor_incass_pos [ 0 ], actor_incass_pos [ 1 ], actor_incass_pos [ 2 ], 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1 ) ;
	
	new _area_id = CreateDynamicSphere ( actor_incass_pos [ 0 ], actor_incass_pos [ 1 ], actor_incass_pos [ 2 ], 3.0, -1, -1, -1 ) ;
	area_info [ _area_id ] [ a_type ] = area_type_incass ;
	
	new _pickup_id = CreateDynamicPickup ( 1275, 23, start_inkass_position [ 0 ], start_inkass_position [ 1 ], start_inkass_position [ 2 ], -1, -1, -1 ) ;
	pick_info [ _pickup_id ] [ pick_type ] = pick_type_incass ;
	
	CreateDynamic3DTextLabel ( "** Inkassatsiya **\n{"#cGR3D"}Ish kunini boshlash uchun yaqinlashing", col_blue, start_inkass_position [ 0 ], start_inkass_position [ 1 ], start_inkass_position [ 2 ] + 0.7, 5.0, INVALID_PLAYER_ID, INVALID_VEHICLE_ID, 0, -1, -1 ) ;
	return 1 ;
}

stock incass_EnterDynamicArea ( playerid, areaid )
{
	switch ( area_info [ areaid ] [ a_type ] )
	{
		case area_type_incass:
		{
			if ( p_info [ playerid ] [ job ] != job_incass ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz inkassator emassiz. Hokimiyatda ishga kirishingiz mumkin." ) ;
			if ( p_info [ playerid ] [ salary ] < 1 ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Boshliqqa topshiradigan narsangiz yo‘q." ) ;
			
			DisablePlayerRaceCheckpoint ( playerid ) ;
			is_gps_used { playerid } = 0 ;
			
			p_info [ playerid ] [ salary ] += incass_pay_actor ;
			give_money ( playerid, p_info [ playerid ] [ salary ] ) ;
			insert_money_log ( playerid, INVALID_PLAYER_ID, p_info [ playerid ] [ salary ], "çï èíêàññàòîð" ) ;
			
			p_info [ playerid ] [ atm_good ] ++ ;
			update_int_sql ( playerid, "u_atm_good", p_info [ playerid ] [ atm_good ] ) ;

			new __t_string [ 64 ] ;
			format ( __t_string, sizeof ( __t_string ), "{"#cGInfo"}* {"#cWH"}Ishlab topildi: {"#cGN"}%d"valute_title_"", p_info [ playerid ] [ salary ] ) ;
			SendClientMessage ( playerid, col_white, __t_string ) ;
			p_info [ playerid ] [ salary ] = 0 ;
			
			checking_quest_progress ( playerid, 6, incass_pay_actor, quest_line_high ) ;
			return 1 ;
		}
	}
	return 0 ;
}

CMD:inviteinc ( playerid, params [ ] )
{
	if ( p_info [ playerid ] [ job ] != job_incass ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz inkassator emassiz." ) ;
	if ( p_info [ playerid ] [ incass_invite ] != INVALID_PLAYER_ID ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sizda allaqachon sherik bor." ) ;
	if ( sscanf ( params, "u", params [ 0 ] ) ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Foydalanish: /inviteinc [o‘yinchi ID]" ) ;
	if ( ! IsPlayerConnected ( params [ 0 ] ) ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}O‘yinchi tarmoqda emas." ) ;
	
	if ( ! IsPlayerInRangeOfPoint ( playerid, 5, p_t_info [ params [ 0 ] ][ p_pos ] [ 0 ], p_t_info [ params [ 0 ] ][ p_pos ] [ 1 ], p_t_info [ params [ 0 ] ][ p_pos ] [ 2 ] ) || GetPlayerVirtualWorld ( playerid ) != GetPlayerVirtualWorld ( params [ 0 ] ) )return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}O`yinchi juda uzoqda." ) ;
	if ( ! bad_dialog ( params [ 0 ] ) || ! bad_dialog ( playerid ) ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}O‘yinchi hozir bitim tuza olmaydi.") ;

	if ( p_info [ params [ 0 ] ] [ job ] != job_incass ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}O‘yinchi inkassator emas." ) ;
	if ( p_info [ params [ 0 ] ] [ incass_invite ] != INVALID_PLAYER_ID ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}O‘yinchi allaqachon kimdir bilan juft ishlamoqda." ) ;

	if ( incass_player_rool [ playerid ] == 0 || incass_player_rool [ params [ 0 ] ] == 0 ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Rolni tanlang!" ) ;

	if ( incass_player_rool [ playerid ] == incass_player_rool [ params [ 0 ] ] ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Rollaringiz bir xil." ) ;
	
	buyer_id [ playerid ] = params [ 0 ] ;
	seller_id [ params [ 0 ] ] = playerid ;
		
	sell_time { playerid } =
	sell_time { params [ 0 ] } = time_sell_null ;
	
	new dialog_string [ 80 + MAX_PLAYER_NAME ] ;
	format ( dialog_string, sizeof dialog_string, "{"#cBL"}%s[%d] {"#cWH"}sizga sheriklik taklif qilmoqda.",
	p_info [ playerid ] [ name ], playerid ) ;
	show_dialog ( params [ 0 ], d_invite_incass, DIALOG_STYLE_MSGBOX, "{"#cBHD"}Inkassator", dialog_string, "Qabul", "Bekor" ) ;
		
	format ( dialog_string, sizeof ( dialog_string  ), "{"#cBInfo"}* {"#cWH"}Siz {"#cBL"}%s{"#cWH"}ga sheriklik taklif qildingiz.",
	p_info [ params [ 0 ] ] [ name ] ) ;
	SendClientMessage ( playerid, col_white, dialog_string ) ;
	return 1 ;
}

stock incass_OnDialogResponse ( playerid, dialogid, response, listitem, inputtext [ ] )
{
	#pragma unused inputtext
	switch ( dialogid )
	{
		case d_job_incass:
		{
			if ( ! response ) return 1 ;
			
			switch ( listitem )
			{
				case 0:
				{
					if ( incass_player_rool [ playerid ] != 0 ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz allaqachon inkassatorsiz." ) ;
					
					show_dialog ( playerid, d_none, DIALOG_STYLE_MSGBOX, "{"#cBHD"}Ish bo‘yicha yordam", "\
					{"#cBL"}Haydovchi-qo‘riqchi ishi:\n\
					{"#cWH"}Sizga sherik (inkassator) kerak. Taklif qilish: /inviteinc [o‘yinchi ID].\n\
					{"#cGRDialog"}1. {"#cWH"}Berilgan belgilar bo‘yicha 5 ta bankomatga boring.\n\
					{"#cGRDialog"}2. {"#cWH"}Inkassatsiyani amalga oshiring.\n\
					{"#cGRDialog"}3. {"#cWH"}Ish paytida sherigingiz yoningizda bo‘lishi shart, aks holda ishdan ayrilasiz!\n\
					{"#cGRDialog"}4. {"#cWH"}Pulni bankka topshiring va maosh oling.",
	 				"Yopish", "" ) ;

	 				incass_player_rool [ playerid ] = 1 ;

	 				if ( ! p_info [ playerid ] [ gender ] ) SetPlayerSkin ( playerid, 80 ) ;
					else SetPlayerSkin ( playerid, 75 ) ;
						
	                give_weapon ( playerid, 23, 20 ) ;
					give_weapon ( playerid, 3, 1 ) ;
					
					SendClientMessage ( playerid, col_white, "{"#cBInfo"}* {"#cWH"}Siz haydovchi-qo‘riqchisiz. Sherik taklif qilish: /inviteinc [o‘yinchi ID]." ) ;
				}
				case 1:
				{
					if ( incass_player_rool [ playerid ] != 0 ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz allaqachon inkassatorsiz." ) ;
					
					show_dialog ( playerid, d_none, DIALOG_STYLE_MSGBOX, "{"#cBHD"}Ish bo‘yicha yordam", "\
					{"#cBL"}Inkassator-qo‘riqchi ishi:\n\
					{"#cWH"}Sizga sherik (haydovchi) kerak. Taklif qilish: /inviteinc [o‘yinchi ID].\n\
	 				{"#cGRDialog"}1. {"#cWH"}Berilgan belgilar bo‘yicha 5 ta bankomatga boring.\n\
					{"#cGRDialog"}2. {"#cWH"}Inkassatsiyani amalga oshiring.\n\
					{"#cGRDialog"}3. {"#cWH"}Ish paytida sherigingiz yoningizda bo‘lishi shart, aks holda ishdan ayrilasiz!\n\
					{"#cGRDialog"}4. {"#cWH"}Pulni bankka topshiring va maosh oling.",
	 				"Yopish", "" ) ;

					incass_player_rool [ playerid ] = 2 ;

	 				if ( ! p_info [ playerid ] [ gender ] ) SetPlayerSkin ( playerid, 80 ) ;
					else SetPlayerSkin ( playerid, 75 ) ;

	 				SetPlayerAttachedObject ( playerid, 1, 11745, 1, 0.031999, -0.170998, -0.009999, 86.000007, -178.299957, -64.500007, 1.120000, 1.079998, 1.029000  ) ;

	 				give_weapon ( playerid, 23, 20 ) ;
					give_weapon ( playerid, 3, 1 ) ;

					SendClientMessage ( playerid, col_white, "{"#cBInfo"}* {"#cWH"}Siz inkassator-qo‘riqchisiz. Sherik taklif qilish: /inviteinc [o‘yinchi ID]." ) ;
					return 1 ;
				}
				case 2:
				{
					if ( ! incass_player_rool [ playerid ] ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz inkassator emassiz." ) ;
					if ( IsPlayerAttachedObjectSlotUsed ( playerid, 1 ) ) RemovePlayerAttachedObject ( playerid, 1 ) ;
					
					if ( p_info [ playerid ] [ incass_invite ] != INVALID_PLAYER_ID )
					{
						new _targetid = p_info [ playerid ] [ incass_invite ] ;
						
						SendClientMessage ( _targetid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sherigingiz ishni tugatdi. Davom etish uchun yangi sherik toping!" ) ;
						SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz ishni tugatdingiz." ) ;
						
						p_info [ _targetid ] [ incass_invite ] =
						p_info [ playerid ] [ incass_invite ] = INVALID_PLAYER_ID ;
						
						is_gps_used { _targetid } =
						is_gps_used { playerid } = 0 ;
						
						DisablePlayerRaceCheckpoint ( _targetid ) ;
						DisablePlayerRaceCheckpoint ( playerid ) ;
					}
					
					incass_player_rool [ playerid ] = 0 ;
					SetPlayerSkin ( playerid, p_info [ playerid ] [ skin ] ) ;
					
					give_money ( playerid, p_info [ playerid ] [ salary ] ) ;
					insert_money_log ( playerid, INVALID_PLAYER_ID, p_info [ playerid ] [ salary ], "çï èíêàññàòîð" ) ;
					
					new __t_string [ 72 ] ;
					format ( __t_string, sizeof ( __t_string ), "{"#cGInfo"}* {"#cWH"}Ishlab topildi: {"#cGN"}%d"valute_title_"", p_info [ playerid ] [ salary ] ) ;
					SendClientMessage ( playerid, col_white, __t_string ) ;
					p_info [ playerid ] [ salary ] = 0 ;

					fraction_duty ( playerid ) ;
				}
			}
			return 1 ;
		}
		case d_invite_incass:
		{
			if ( ! response )
			{
				clear_sell_params ( playerid, seller_id [ playerid ] ) ;
				return 1 ;
			}
			
			new _targetid = seller_id [ playerid ] ;
			if ( ! IsPlayerInRangeOfPoint ( playerid, 5, p_t_info [ _targetid ] [ p_pos ] [ 0 ], p_t_info [ _targetid ] [ p_pos ] [ 1 ], p_t_info [ _targetid ] [ p_pos ] [ 2 ] ) || p_t_info [ playerid ] [ p_data ] [ 1 ] != p_t_info [ _targetid ] [ p_data ] [ 1 ] )
			{
				clear_sell_params ( playerid, _targetid ) ;
				SendClientMessage ( _targetid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}O`yinchi juda uzoqda." ) ;
				return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz o‘yinchidan juda uzoqdasiz." ) ;
			}
			
			p_info [ _targetid ] [ incass_invite ] = playerid ;
			p_info [ playerid ] [ incass_invite ] = _targetid ;
			
			new scm_string [ 63 + MAX_PLAYER_NAME ] ;
			format ( scm_string, sizeof scm_string, "{"#cGInfo"}* {"#cWH"}Taklif qabul qilindi: {"#cGN"}%s{"#cWH"}.", p_info [ _targetid ] [ name ] ) ;
			SendClientMessage ( playerid, col_white, scm_string ) ;
			format( scm_string, sizeof scm_string, "{"#cGInfo"}* %s{"#cWH"} taklifingizni qabul qildi.", p_info [ playerid ] [ name ] ) ;
			SendClientMessage ( _targetid, col_white, scm_string ) ;
			
			clear_sell_params ( playerid, _targetid ) ;
			return 1 ;
		}
		case d_collector_panel:
	    {
			if ( ! response ) return 1 ;
			switch ( listitem )
			{
			    case 0: show_collector_biz ( playerid ) ;
			    case 1: show_collector_atm ( playerid ) ;
			}
			return 1 ;
	    }
	    case d_collector_atm:
		{
			if ( ! response )
			{
			    clear_player_listitem_values ( playerid ) ;
				page_count [ playerid ] =
				page_rows [ playerid ] = 0 ;
				return 1 ;
			}

            if ( listitem == get_player_use_page ( playerid, 0 ) )
            {
                clear_player_use_page ( playerid ) ;
                if ( page_count [ playerid ] == 1 )
				{
					SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz bankomatlar ro‘yxatining birinchi sahifasidasiz." ) ;
					page_count [ playerid ] = page_count [ playerid ] ;

					show_collector_atm ( playerid ) ;
					return 1 ;
				}
                page_count [ playerid ] -= 1 ;

                show_collector_atm ( playerid ) ;
				return 1 ;
            }

            else if ( listitem == get_player_use_page ( playerid, 1 ) )
            {
                clear_player_use_page ( playerid ) ;
                if ( ofm_formula ( page_count [ playerid ] ) >= page_rows [ playerid ] )
            	{
					SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz bankomatlar ro‘yxatining oxirgi sahifasidasiz." ) ;
					page_count [ playerid ] = page_count [ playerid ] ;

					show_collector_atm ( playerid ) ;
					return 1 ;
				}
                page_count [ playerid ] += 1 ;

                show_collector_atm ( playerid ) ;
				return 1 ;
            }
			new select_id = get_player_listitem_values ( playerid, listitem ) ;
			set_player_use_listitem ( playerid, select_id ) ;
			
			if ( ! atm_info [ select_id ] [ atm_incass ] ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Tanlangan bankomatga xizmat ko‘rsatish shart emas!" ), show_collector_atm ( playerid ) ;
			if ( p_info [ playerid ] [ incass_invite ] == INVALID_PLAYER_ID ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sizda sherik yo‘q. Davom etish uchun sherik toping!" ) ;
			
			atm_info [ select_id ] [ atm_incass ] = 0 ;
		    SetPlayerRaceCheckpoint ( playerid, 1, atm_info [ select_id ] [ atm_gps ] [ 0 ], atm_info [ select_id ] [ atm_gps ] [ 1 ], atm_info [ select_id ] [ atm_gps ] [ 2 ], 0.0, 0.0, 0.0, 5.0 ) ;
			SendClientMessage ( playerid, col_white, !"{"#cGInfo"}* {"#cWH"}[GPS] - Belgi qo‘yildi. Bankomatdan pulni oling!" ) ;
			is_gps_used { playerid } = 12 ;
			
			new _targetid = p_info [ playerid ] [ incass_invite ] ;
			SetPlayerRaceCheckpoint ( _targetid, 1, atm_info [ select_id ] [ atm_gps ] [ 0 ], atm_info [ select_id ] [ atm_gps ] [ 1 ], atm_info [ select_id ] [ atm_gps ] [ 2 ], 0.0, 0.0, 0.0, 5.0 ) ;
			SendClientMessage ( _targetid, col_white, !"{"#cGInfo"}* {"#cWH"}[GPS] - Belgi qo‘yildi. Bankomatdan pulni oling!" ) ;
			is_gps_used { _targetid } = 12 ;
			
            clear_player_listitem_values ( playerid ) ;
			page_count [ playerid ] = 0 ;
			page_rows [ playerid ] = 0 ;
			return 1 ;
		}
	    case d_collector_biz:
		{
			if ( ! response ) return page_count [ playerid ] = 0 ;

			if ( listitem == get_player_use_page ( playerid, 0 ) )
            {
                clear_player_use_page ( playerid ) ;
                if ( page_count [ playerid ] == 0 )
				{
					SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz bizneslar ro‘yxatining birinchi sahifasidasiz." ) ;
					show_collector_biz_set ( playerid ) ;
					return 1 ;
				}
                page_count [ playerid ] -= 1 ;

                show_collector_biz_set ( playerid ) ;
				return 1 ;
            }

            else if ( listitem == get_player_use_page ( playerid, 1 ) )
            {
                clear_player_use_page ( playerid ) ;
                if ( ofm_formula ( page_count [ playerid ] ) >= b_count )
            	{
					SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz bizneslar ro‘yxatining oxirgi sahifasidasiz." ) ;
					show_collector_biz_set ( playerid ) ;
					return 1 ;
				}
                page_count [ playerid ] += 1 ;

                show_collector_biz_set ( playerid ) ;
				return 1 ;
            }
			new select_id = get_player_listitem_values ( playerid, listitem ) ;
			set_player_use_listitem ( playerid, select_id ) ;

   			SetPlayerRaceCheckpoint ( playerid, 1, b_info [ select_id ] [ b_position ] [ 0 ], b_info [ select_id ] [ b_position ] [ 1 ], b_info [ select_id ] [ b_position ] [ 2 ], 0.0, 0.0, 0.0, 2.0 ) ;
			SendClientMessage ( playerid, col_white, !"{"#cGInfo"}* {"#cWH"}[GPS] - Belgi qo`yildi." ) ;
			is_gps_used { playerid } = 13 ;

            clear_player_listitem_values ( playerid ) ;
   			page_count [ playerid ] = 0 ;
			return 1 ;
		}
	}
	return 0 ;
}

stock inkass_RaceCheckpoint ( playerid )
{
	if ( is_gps_used { playerid } == 12 )
	{
	    if ( GetPlayerState ( playerid ) != PLAYER_STATE_ONFOOT ) return 1 ;
		if ( p_info [ playerid ] [ incass_invite ] != INVALID_PLAYER_ID )
		{
			if ( incass_player_rool [ playerid ] != 2 ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz inkassator-qo‘riqchi emassiz." ) ;
			
			new _targetid = p_info [ playerid ] [ incass_invite ] ;
			
			new veh_id = player_rentcar [ _targetid ],
				_owner_id = veh_info [ veh_id - 1 ] [ v_owner ] ;
			if ( veh_id == INVALID_VEHICLE_ID ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sherigingiz inkassatsiya uchun transport ijaraga olmagan!" ) ;
			if ( _owner_id < 1 || _owner_id > MAX_BUSINESS ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz inkassatsiya uchun transport ijaraga olmagansiz!" ) ;
			
			new _pay_incass = floatround ( GetPlayerDistanceFromPoint ( playerid, b_info [ _owner_id - 1 ] [ b_position ] [ 0 ], b_info [ _owner_id - 1 ] [ b_position ] [ 1 ], b_info [ _owner_id - 1 ] [ b_position ] [ 2 ] ) / 1000 ) * incass_km_pay ;
			
			p_info [ playerid ] [ salary ] += _pay_incass ;
			p_info [ _targetid ] [ salary ] += _pay_incass ;
			
			DisablePlayerRaceCheckpoint ( playerid ) ;
			is_gps_used { playerid } = 0 ;
			
			DisablePlayerRaceCheckpoint ( _targetid ) ;
			is_gps_used { _targetid } = 0 ;
			
			SetPlayerRaceCheckpoint ( playerid, 1, b_info [ _owner_id - 1 ] [ b_position ] [ 0 ], b_info [ _owner_id - 1 ] [ b_position ] [ 1 ], b_info [ _owner_id - 1 ] [ b_position ] [ 2 ], 0.0, 0.0, 0.0, 5.0 ) ;
			SendClientMessage ( playerid, col_white, !"{"#cGInfo"}* {"#cWH"}[GPS] - Belgi qo‘yildi. Pulni bankka olib boring!" ) ;
			is_gps_used { playerid } = 1 ;
			
			SetPlayerRaceCheckpoint ( _targetid, 1, b_info [ _owner_id - 1 ] [ b_position ] [ 0 ], b_info [ _owner_id - 1 ] [ b_position ] [ 1 ], b_info [ _owner_id - 1 ] [ b_position ] [ 2 ], 0.0, 0.0, 0.0, 5.0 ) ;
			SendClientMessage ( _targetid, col_white, !"{"#cGInfo"}* {"#cWH"}[GPS] - Belgi qo‘yildi. Pulni bankka olib boring!" ) ;
			is_gps_used { _targetid } = 1 ;
			
			give_event_progress ( playerid, THE_INCASSATION, 1 ) ;
			give_event_progress ( _targetid, THE_INCASSATION, 1 ) ;
		}
		else
		{
			DisablePlayerRaceCheckpoint ( playerid ) ;
			is_gps_used { playerid } = 0 ;
		
			SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sizda sherik yo‘q!" ) ;
		}
		return 1 ;
	}
	else if ( is_gps_used { playerid } == 13 )
	{
	    if ( GetPlayerState ( playerid ) != PLAYER_STATE_ONFOOT ) return 1 ;
		if ( p_info [ playerid ] [ incass_invite ] != INVALID_PLAYER_ID )
		{
			if ( incass_player_rool [ playerid ] != 2 ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz inkassator-qo‘riqchi emassiz." ) ;
			
			new _targetid = p_info [ playerid ] [ incass_invite ] ;
			
			new veh_id = player_rentcar [ _targetid ],
				_owner_id = veh_info [ veh_id - 1 ] [ v_owner ] ;
			if ( veh_id == INVALID_VEHICLE_ID ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sherigingiz inkassatsiya uchun transport ijaraga olmagan!" ) ;
			if ( _owner_id < 1 || _owner_id > MAX_BUSINESS ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz inkassatsiya uchun transport ijaraga olmagansiz!" ) ;
			
			new _pay_incass = floatround ( GetPlayerDistanceFromPoint ( playerid, b_info [ _owner_id - 1 ] [ b_position ] [ 0 ], b_info [ _owner_id - 1 ] [ b_position ] [ 1 ], b_info [ _owner_id - 1 ] [ b_position ] [ 2 ] ) / 1000 ) * incass_km_pay ;
			
			p_info [ playerid ] [ salary ] += _pay_incass + incass_bizz_pay ;
			p_info [ _targetid ] [ salary ] += _pay_incass + incass_bizz_pay ;
			
			SetPlayerRaceCheckpoint ( playerid, 1, b_info [ _owner_id - 1 ] [ b_position ] [ 0 ], b_info [ _owner_id - 1 ] [ b_position ] [ 1 ], b_info [ _owner_id - 1 ] [ b_position ] [ 2 ], 0.0, 0.0, 0.0, 5.0 ) ;
			SendClientMessage ( playerid, col_white, !"{"#cGInfo"}* {"#cWH"}[GPS] - Belgi qo‘yildi. Pulni bankka olib boring!" ) ;
			is_gps_used { playerid } = 1 ;
			
			SetPlayerRaceCheckpoint ( _targetid, 1, b_info [ _owner_id - 1 ] [ b_position ] [ 0 ], b_info [ _owner_id - 1 ] [ b_position ] [ 1 ], b_info [ _owner_id - 1 ] [ b_position ] [ 2 ], 0.0, 0.0, 0.0, 5.0 ) ;
			SendClientMessage ( _targetid, col_white, !"{"#cGInfo"}* {"#cWH"}[GPS] - Belgi qo‘yildi. Pulni bankka olib boring!" ) ;
			is_gps_used { _targetid } = 1 ;
			
			DisablePlayerRaceCheckpoint ( playerid ) ;
			is_gps_used { playerid } = 0 ;
			
			DisablePlayerRaceCheckpoint ( _targetid ) ;
			is_gps_used { _targetid } = 0 ;
			
			new select_id = get_player_use_listitem ( playerid ) ;
			if ( b_info [ select_id ] [ b_money ] < 100000 )
			{
				SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Biznesda inkassatsiya uchun mablag‘ yetarli emas!" ) ;
				return 1 ;
			}

			new _percent_money = ( b_info [ select_id ] [ b_money ] * 10 ) / 100 ;
			b_info [ select_id ] [ b_money ] -= _percent_money ;
			b_info [ select_id ] [ b_incass ] += _percent_money ;
		}
		else
		{
			DisablePlayerRaceCheckpoint ( playerid ) ;
			is_gps_used { playerid } = 0 ;
		
			SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sizda sherik yo‘q!" ) ;
		}
		return 1 ;
	}
	return 0 ;
}

stock show_collector_panel ( playerid )
{
	if ( is_gps_used { playerid } > 0 ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sizda belgi allaqachon qo‘yilgan." ) ;
	if ( p_info [ playerid ] [ incass_invite ] == INVALID_PLAYER_ID ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sizda sherik yo‘q." ) ;
    show_dialog ( playerid, d_collector_panel, DIALOG_STYLE_LIST, "{"#cBHD"}Inkassatsiya", "{"#cBL"}1. {"#cWH"}Bizneslar inkassatsiyasi\n{"#cBL"}2. {"#cWH"}Bankomatlarga xizmat", "Tanlash", "Yopish" ) ;
	return 1 ;
}

stock show_collector_atm ( playerid )
{
    page_count [ playerid ] = 1 ;
	new rows_list = page_count [ playerid ] - 1 ;
	page_rows [ playerid ] = atm_count ;

	global_string [ 0 ] = EOS ;
	new line_string [ 128 ], _atm_string [ 32 ], row_count ;
	for ( new f = rows_list * 10 ; f < rows_list * 10 + 10 ; f ++ )
	{
		if ( f >= atm_count ) break ;

	    set_player_listitem_values ( playerid, f - rows_list * 10, f ) ;
		
		if ( atm_info [ f ] [ atm_incass ] == 1 ) format ( _atm_string, sizeof _atm_string, "{"#cLY"}Mavjud" ) ;
		else if ( atm_info [ f ] [ atm_incass ] == 2 ) format ( _atm_string, sizeof _atm_string, "{"#cGN"}Shoshilinch (%d%%)", atm_percent ) ;
		else format ( _atm_string, sizeof _atm_string, "{"#cRD"}Kerak emas" ) ;

		format ( line_string, sizeof ( line_string ), "{"#cBL"}%i. {"#cWH"}Bankomat {"#cBL"}¹%d{"#cWH"}, Xizmat: %s\n", f + 1, atm_info [ f ] [ atm_id ], _atm_string ) ;
		strcat ( global_string, line_string ) ;
		
		row_count ++ ;
	}
	
	if ( rows_list > 0 )
	{
		strcat ( global_string, "{"#cBL"}Oldingi sahifa\n" ) ;
		set_player_use_page ( playerid, row_count, 0 ) ;
		row_count ++ ;
	}
	if ( ofm_formula ( page_count [ playerid ] ) < page_rows [ playerid ] )
	{
		strcat ( global_string, "{"#cBL"}Keyingi sahifa\n" ) ;
		set_player_use_page ( playerid, row_count, 1 ) ;
	}
	
	show_dialog ( playerid, d_collector_atm, DIALOG_STYLE_LIST, "{"#cBHD"}Bankomatlar", global_string, "Tanlash", "Yopish" ) ;
	return 1 ;
}

stock show_collector_atm_set ( playerid )
{
    new rows_list = page_count [ playerid ] - 1 ;

	global_string [ 0 ] = EOS ;
	new line_string [ 128 ], _atm_string [ 32 ], row_count ;
	for ( new f = rows_list * 10 ; f < rows_list * 10 + 10 ; f ++ )
	{
		if ( f >= atm_count ) break ;

	    set_player_listitem_values ( playerid, f - rows_list * 10, f ) ;

		if ( atm_info [ f ] [ atm_incass ] == 1 ) format ( _atm_string, sizeof _atm_string, "{"#cLY"}Mavjud" ) ;
		else if ( atm_info [ f ] [ atm_incass ] == 2 ) format ( _atm_string, sizeof _atm_string, "{"#cGN"}Shoshilinch (%d%%)", atm_percent ) ;
		else format ( _atm_string, sizeof _atm_string, "{"#cRD"}Kerak emas" ) ;

		format ( line_string, sizeof ( line_string ), "{"#cBL"}%i. {"#cWH"}Bankomat {"#cBL"}¹%d{"#cWH"}, Xizmat: %s\n", f + 1, atm_info [ f ] [ atm_id ], _atm_string ) ;
		strcat ( global_string, line_string ) ;
		
		row_count ++ ;
	}
	
	if ( rows_list > 0 )
	{
		strcat ( global_string, "{"#cBL"}Oldingi sahifa\n" ) ;
		set_player_use_page ( playerid, row_count, 0 ) ;
		row_count ++ ;
	}
	if ( ofm_formula ( page_count [ playerid ] ) < page_rows [ playerid ] )
	{
		strcat ( global_string, "{"#cBL"}Keyingi sahifa\n" ) ;
		set_player_use_page ( playerid, row_count, 1 ) ;
	}
	
	show_dialog ( playerid, d_collector_atm, DIALOG_STYLE_LIST, "{"#cBHD"}Bankomatlar", global_string, "Tanlash", "Yopish" ) ;
	return 1 ;
}

stock show_collector_biz ( playerid )
{
    new count_business = 0,
		count_mafia = 0 ;
		
	page_count [ playerid ] = 0 ;

	global_string [ 0 ] = EOS ;
	new line_string [ 128 ], row_count ;
	strcat ( global_string, "{"#cBL"}¹. Daromad:\t{"#cBL"}Turi:\t{"#cBL"}Nomi:\n" ) ;
  	for ( new b = 0 ; b < b_count ; b ++ )
	{
		if ( b_info [ b ] [ b_cash_today ] < 100000 || b_info [ b ] [ b_collector ] > gettime ( ) ) continue ;

		count_mafia ++ ;

  		if ( count_business > 10 ) continue ;
  		
  		set_player_listitem_values ( playerid, count_business, b ) ;
  		
		format ( line_string, sizeof ( line_string ), "{"#cBL"}%i. {"#cGN"}%s"valute_title_"\t{"#cWH"}%s\t%s\n", count_business + 1, GetPlayerCashValueToSmile ( b_info [ b ] [ b_cash_today ] ), b_types [ b_info [ b ] [ b_type ] ], b_info [ b ] [ b_name ] ) ;
		strcat ( global_string, line_string ) ;
		
  		count_business ++ ;
  		row_count ++ ;
	}
	if ( count_mafia == 0 ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Inkassatsiya uchun bizneslar yo‘q!" ), show_collector_panel ( playerid ) ;

	if ( page_count [ playerid ] > 0 )
	{
		strcat ( global_string, "{"#cBL"}Oldingi sahifa\n" ) ;
		set_player_use_page ( playerid, row_count, 0 ) ;
		row_count ++ ;
	}
	if ( ofm_formula ( page_count [ playerid ] ) < count_mafia )
	{
		strcat ( global_string, "{"#cBL"}Keyingi sahifa\n" ) ;
		set_player_use_page ( playerid, row_count, 1 ) ;
	}

	format ( line_string, sizeof line_string, "{"#cBHD"}Bizneslar ({"#cWH"}%d {"#cBHD"}/ {"#cWH"}%d{"#cBHD"})", count_mafia, b_count ) ;
	show_dialog ( playerid, d_collector_biz, DIALOG_STYLE_TABLIST_HEADERS, line_string, global_string, "Tanlash", "Yopish" ) ;
	return 1 ;
}

stock show_collector_biz_set ( playerid )
{
    global_string [ 0 ] = EOS ;
	new line_string [ 128 ], count_business = 0, count_mafia = 0, row_count ;
	strcat ( global_string, "{"#cBL"}¹. Daromad:\t{"#cBL"}Turi:\t{"#cBL"}Nomi:\n" ) ;
	for ( new b = 0 ; b < b_count ; b ++ )
	{
	    if ( b_info [ b ] [ b_cash_today ] < 100000 || b_info [ b ] [ b_collector ] > gettime ( ) ) continue ;

		count_mafia ++ ;

		if ( count_business > page_count [ playerid ] * 10 ) continue ;
		if ( count_business < ( page_count [ playerid ] * 10 ) - 10 )
		{
			count_business ++ ;
			continue ;
		}
		set_player_listitem_values ( playerid, row_count, b ) ;
		
		format ( line_string, sizeof ( line_string ), "{"#cBL"}%i. {"#cGN"}%s"valute_title_"\t{"#cWH"}%s\t%s\n", count_business + 1, GetPlayerCashValueToSmile ( b_info [ b ] [ b_cash_today ] ), b_types [ b_info [ b ] [ b_type ] ], b_info [ b ] [ b_name ] ) ;
		strcat ( global_string, line_string ) ;
		
		count_business ++ ;
		row_count ++ ;
	}

	if ( page_count [ playerid ] > 0 )
	{
		strcat ( global_string, "{"#cBL"}Oldingi sahifa\n" ) ;
		set_player_use_page ( playerid, row_count, 0 ) ;
		row_count ++ ;
	}
	if ( ofm_formula ( page_count [ playerid ] ) < count_mafia )
	{
		strcat ( global_string, "{"#cBL"}Keyingi sahifa\n" ) ;
		set_player_use_page ( playerid, row_count, 1 ) ;
	}

	format ( line_string, sizeof line_string, "{"#cBHD"}Bizneslar ({"#cWH"}%d {"#cBHD"}/ {"#cWH"}%d{"#cBHD"})", count_mafia, b_count ) ;
	show_dialog ( playerid, d_collector_biz, DIALOG_STYLE_TABLIST_HEADERS, line_string, global_string, "Tanlash", "Yopish" ) ;
	return 1 ;
}

stock incass_OnPlayerDeath ( playerid )
{
	if ( p_info [ playerid ] [ incass_invite ] != INVALID_PLAYER_ID )
	{
		new _targetid = p_info [ playerid ] [ incass_invite ] ;
		
		if ( IsPlayerAttachedObjectSlotUsed ( playerid, 1 ) ) RemovePlayerAttachedObject ( playerid, 1 ) ;
		SendClientMessage ( _targetid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sherigingiz vafot etdi. Davom etish uchun yangi sherik toping!" ) ;
		SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz vafot etdingiz. Ish kuni to‘xtatildi!" ) ;
		
		p_info [ _targetid ] [ incass_invite ] =
		p_info [ playerid ] [ incass_invite ] = INVALID_PLAYER_ID ;
		
		is_gps_used { _targetid } =
		is_gps_used { playerid } = 0 ;
		
		DisablePlayerRaceCheckpoint ( _targetid ) ;
		DisablePlayerRaceCheckpoint ( playerid ) ;
		
		incass_player_rool [ playerid ] = 0 ;
	}
	return 1 ;
}

stock incass_OnPlayerDisconnect ( playerid )
{
	if ( p_info [ playerid ] [ incass_invite ] != INVALID_PLAYER_ID )
	{
		new _targetid = p_info [ playerid ] [ incass_invite ] ;
		
		if ( IsPlayerAttachedObjectSlotUsed ( playerid, 1 ) ) RemovePlayerAttachedObject ( playerid, 1 ) ;
		SendClientMessage ( _targetid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Sherigingiz o‘yindan chiqdi. Davom etish uchun yangi sherik toping!" ) ;
		
		p_info [ _targetid ] [ incass_invite ] =
		p_info [ playerid ] [ incass_invite ] = INVALID_PLAYER_ID ;
		
		is_gps_used { _targetid } =
		is_gps_used { playerid } = 0 ;
		
		DisablePlayerRaceCheckpoint ( _targetid ) ;
		DisablePlayerRaceCheckpoint ( playerid ) ;
		
		incass_player_rool [ playerid ] = 0 ;
	}
	return 1 ;
}

stock incass_DynamicPickup ( playerid, pickupid )
{
	switch ( pick_info [ pickupid ] [ pick_type ] )
	{
		case pick_type_incass:
		{
			if ( p_info [ playerid ] [ job ] != job_incass ) return SendClientMessage ( playerid, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}Siz inkassator emassiz. Hokimiyatda ishga kirishingiz mumkin." ) ;
			show_dialog ( playerid, d_job_incass, DIALOG_STYLE_LIST, "{"#cBHD"}Inkassatsiyada ishlash", "{"#cBL"}1. {"#cWH"}Haydovchi-qo‘riqchi\n{"#cBL"}2. {"#cWH"}Inkassator-qo‘riqchi\n{"#cGRDialog"}- Ishni tugatish", "Tanlash", "Bekor");
			return 1 ;
		}
	}
	return 0 ;
}