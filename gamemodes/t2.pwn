/*

если нужны предметы то вводим в поиске "предметы баса"
https://sanstv.ru/color#f4f4f4
https://i-leon.ru/tools/time

ALTER TABLE `users` ADD `u_famblock` INT(6) NOT NULL DEFAULT '0' AFTER `u_warblock`;
UPDATE `users` SET `u_fraction_gettime` = '1678856400';

UPDATE `businesses` SET `b_v_pos_x` = '1889.4353', `b_v_pos_y` = '2898.8051', `b_v_pos_z` = '12.7682', `b_v_pos_a` = '179.1949' WHERE `b_id` = '129';
UPDATE `businesses` SET `b_repair_x` = '1832.4338', `b_repair_y` = '2885.4797', `b_repair_z` = '12.5645', `b_repair_a` = '0.0' WHERE `b_id` = '129';
UPDATE `businesses` SET `b_v_pos_x` = '2241.8728', `b_v_pos_y` = '-881.5929', `b_v_pos_z` = '14.1756', `b_v_pos_a` = '179.6294' WHERE `b_id` = '130';
UPDATE `businesses` SET `b_repair_x` = '2182.4042', `b_repair_y` = '-897.2235', `b_repair_z` = '13.9767', `b_repair_a` = '0.0' WHERE `b_id` = '130';
UPDATE `businesses` SET `b_v_pos_x` = '-2540.2980', `b_v_pos_y` = '-64.6067', `b_v_pos_z` = '13.5373', `b_v_pos_a` = '349.3994' WHERE `b_id` = '131';
UPDATE `businesses` SET `b_repair_x` = '-2479.1779', `b_repair_y` = '-58.5293', `b_repair_z` = '13.3491', `b_repair_a` = '0.0' WHERE `b_id` = '131';

UPDATE `users_bans` SET `u_b_date` = '2024-04-02 04:37:42' WHERE `u_b_reason` NOT LIKE '%НПС 2222%' AND `u_b_reason` NOT LIKE '%нпс 2222%' AND `u_b_reason` NOT LIKE '%нпс 3333%' AND `u_b_reason` NOT LIKE '%npc 7777%' AND `u_b_reason` NOT LIKE '%НПС 1111%' AND `u_b_reason` NOT LIKE '%НПС 3333%' AND `u_b_reason` NOT LIKE '%НПС 4444%' AND `u_b_reason` NOT LIKE '%НПС 5555%' AND `u_b_reason` NOT LIKE '%НПС 6666%' AND `u_b_reason` NOT LIKE '%НПС 7777%' AND `u_b_ndate` < NOW()-INTERVAL 15 DAY

INSERT INTO `time_promocodes` (`promo_id`, `promo_text`, `promo_used`, `promo_exp`, `promo_money`, `promo_drivelic`, `promo_gunlic`, `promo_boatlic`, `promo_flylic`, `promo_skill_silenced`, `promo_skill_deagle`, `promo_skill_shotgun`, `promo_skill_mp5`, `promo_skill_ak47`, `promo_skill_m4`, `promo_skill_rifle`, `promo_roulette`, `promo_donate`, `promo_activations`, `promo_veh`, `promo_skin`, `promo_acs`, `promo_day`, `promo_obj_activations`, `promo_hours`) VALUES ('4', '#finik', '0', '0', '20000000', '1', '1', '1', '1', '100', '100', '100', '00', '100', '100', '100', '3', '100', '3000', '3367', '0', '0', '0', '-1', '15')

ALTER TABLE `family` ADD `fam_payday` VARCHAR(256) NOT NULL DEFAULT '0|0|0|0|0|0|0|0|0|0|0|0|0|0' AFTER `fam_graffity_color`, ADD `fam_payday_ticket` VARCHAR(128) NOT NULL DEFAULT '0|0|0|0|0|0|0|0|0|0|0|0|0|0' AFTER `fam_payday`;

ALTER TABLE `donate_action` ADD `promo_roulette_date` INT(11) NOT NULL DEFAULT '0' AFTER `started_promo_roulette`;
ALTER TABLE `family` ADD `fam_graffity_color` INT(3) NOT NULL DEFAULT '0' AFTER `fam_rank_warn`;
ALTER TABLE `users` ADD `u_fam_captured` INT(11) NOT NULL DEFAULT '0' AFTER `u_every_hour`, ADD `u_fam_graffity` INT(11) NOT NULL DEFAULT '0' AFTER `u_fam_captured`;
ALTER TABLE `users` DROP `u_last_chance`;
ALTER TABLE `users` DROP `u_family_prise`;
ALTER TABLE `businesses` DROP `b_family`;

ALTER TABLE `users` DROP `u_eventpass_id`;
ALTER TABLE `users` CHANGE `u_eventpass` `u_eventpass` VARCHAR(32) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '0|0|0|0|0|0', CHANGE `u_eventpass_progress` `u_eventpass_progress` VARCHAR(32) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '0|0|0|0|0|0';
UPDATE `users` SET `u_eventpass` = '0|0|0|0|0|0', `u_eventpass_progress` = '0|0|0|0|0|0';
UPDATE `bp_event` SET `event_stop` = '1'

ALTER TABLE `users` ADD `u_epriseuse_prem` INT(11) NOT NULL DEFAULT '0' AFTER `u_epriseuse`;

ALTER TABLE `users_roulette_history` CHANGE `u_date` `u_date` DATETIME NOT NULL;

INSERT INTO `time_promocodes` (`promo_id`, `promo_text`, `promo_used`, `promo_exp`, `promo_money`, `promo_drivelic`, `promo_gunlic`, `promo_boatlic`, `promo_flylic`, `promo_skill_silenced`, `promo_skill_deagle`, `promo_skill_shotgun`, `promo_skill_mp5`, `promo_skill_ak47`, `promo_skill_m4`, `promo_skill_rifle`, `promo_roulette`, `promo_donate`, `promo_activations`, `promo_veh`, `promo_skin`, `promo_acs`, `promo_day`, `promo_obj_activations`, `promo_hours`) VALUES ('3', '#vecherok', '0', '0', '8000000', '1', '0', '0', '0', '0', '100', '0', '0', '0', '100', '0', '1', '25', '1000', '0', '0', '0', '0', '-1', '0')

DELETE FROM `time_promocodes` WHERE `promo_text` = '#pd123';
DELETE FROM `promo_activations` WHERE `name_promo` = '#pd123';
DELETE FROM `time_promocodes` WHERE `promo_text` = '#1504top';
DELETE FROM `promo_activations` WHERE `name_promo` = '#1504top';
DELETE FROM `time_promocodes` WHERE `promo_text` = '#hwind';
DELETE FROM `promo_activations` WHERE `name_promo` = '#hwind';
DELETE FROM `time_promocodes` WHERE `promo_text` = '#nday';
DELETE FROM `promo_activations` WHERE `name_promo` = '#nday';

INSERT INTO `time_promocodes` (`promo_id`, `promo_text`, `promo_used`, `promo_exp`, `promo_money`, `promo_drivelic`, `promo_gunlic`, `promo_boatlic`, `promo_flylic`, `promo_skill_silenced`, `promo_skill_deagle`, `promo_skill_shotgun`, `promo_skill_mp5`, `promo_skill_ak47`, `promo_skill_m4`, `promo_skill_rifle`, `promo_roulette_type`, `promo_roulette`, `promo_donate`, `promo_activations`, `promo_veh`, `promo_skin`, `promo_acs`, `promo_day`, `promo_obj_activations`, `promo_hours`) VALUES ('1', '#nweek', '0', '0', '9000000', '1', '0', '0', '0', '0', '100', '0', '0', '0', '100', '0', '-1', '0', '25', '1000', '0', '0', '0', '0', '-1', '0');
INSERT INTO `time_promocodes` (`promo_id`, `promo_text`, `promo_used`, `promo_exp`, `promo_money`, `promo_drivelic`, `promo_gunlic`, `promo_boatlic`, `promo_flylic`, `promo_skill_silenced`, `promo_skill_deagle`, `promo_skill_shotgun`, `promo_skill_mp5`, `promo_skill_ak47`, `promo_skill_m4`, `promo_skill_rifle`, `promo_roulette_type`, `promo_roulette`, `promo_donate`, `promo_activations`, `promo_veh`, `promo_skin`, `promo_acs`, `promo_day`, `promo_obj_activations`, `promo_hours`) VALUES ('2', '#endweek', '0', '0', '9000000', '1', '0', '0', '0', '0', '100', '0', '0', '0', '100', '0', '-1', '0', '25', '1000', '0', '0', '0', '0', '-1', '0');
INSERT INTO `time_promocodes` (`promo_id`, `promo_text`, `promo_used`, `promo_exp`, `promo_money`, `promo_drivelic`, `promo_gunlic`, `promo_boatlic`, `promo_flylic`, `promo_skill_silenced`, `promo_skill_deagle`, `promo_skill_shotgun`, `promo_skill_mp5`, `promo_skill_ak47`, `promo_skill_m4`, `promo_skill_rifle`, `promo_roulette_type`, `promo_roulette`, `promo_donate`, `promo_activations`, `promo_veh`, `promo_skin`, `promo_acs`, `promo_day`, `promo_obj_activations`, `promo_hours`) VALUES ('3', '#vecher4', '0', '0', '10000000', '1', '0', '0', '0', '0', '100', '0', '0', '0', '100', '0', '0', '1', '25', '1000', '0', '0', '0', '0', '-1', '0');

Маппинг пропадает из-за интерьера Шахты
Поменять грин зоны у работ, у рынка

ALTER TABLE `users` ADD `u_last_chance` INT(1) NOT NULL DEFAULT '0' AFTER `u_epriseuse`;
ALTER TABLE `users` ADD `u_android_id` INT(3) NOT NULL AFTER `u_admin`;
ALTER TABLE `users` CHANGE `u_android_id` `u_android_id` INT(3) NOT NULL DEFAULT '0';

CREATE TABLE `donate_discount` (`inc_id` INT(11) NOT NULL AUTO_INCREMENT , `d_id` INT(3) NOT NULL DEFAULT '0' , `d_model` INT(11) NOT NULL DEFAULT '0' , `d_percent` INT(3) NOT NULL DEFAULT '0' , `d_hierarchy` INT(3) NOT NULL DEFAULT '0' , `d_date` INT(11) NOT NULL DEFAULT '0' , PRIMARY KEY (`inc_id`)) ENGINE = InnoDB;

DELETE FROM `users_vehicles` WHERE `v_model` = '471';
ALTER TABLE `users_vehicles` DROP `v_crash`, DROP `v_crash_pos_x`, DROP `v_crash_pos_y`, DROP `v_crash_pos_z`, DROP `v_crash_pos_a`;

ALTER TABLE `users` CHANGE `u_time_hour` `u_time_hour` INT(11) NOT NULL DEFAULT '0';

UPDATE `teleport_areas` SET `area_x` = '2738.5742', `area_y` = '-2444.4692', `area_z` = '21.9000', `area_virtual_world` = '0', `area_interior` = '0' WHERE `teleport_areas`.`area_id` = 93;
UPDATE `teleport_areas` SET `area_x` = '-493.4181', `area_y` = '920.6554', `area_z` = '12.1425', `area_virtual_world` = '0', `area_interior` = '0' WHERE `teleport_areas`.`area_id` = 94;

UPDATE `teleport_areas` SET `area_x` = '2658.7912', `area_y` = '-1610.4779', `area_z` = '22.4525', `area_virtual_world` = '0', `area_interior` = '0' WHERE `teleport_areas`.`area_id` = 93;
UPDATE `teleport_areas` SET `area_x` = '-493.0484', `area_y` = '920.5891', `area_z` = '12.1476', `area_virtual_world` = '0', `area_interior` = '0' WHERE `teleport_areas`.`area_id` = 94;

DELETE FROM `time_promocodes` WHERE `promo_text` = '#cherry';
DELETE FROM `promo_activations` WHERE `name_promo` = '#cherry';

INSERT INTO `time_promocodes` (`promo_id`, `promo_text`, `promo_used`, `promo_exp`, `promo_money`, `promo_drivelic`, `promo_gunlic`, `promo_boatlic`, `promo_flylic`, `promo_skill_silenced`, `promo_skill_deagle`, `promo_skill_shotgun`, `promo_skill_mp5`, `promo_skill_ak47`, `promo_skill_m4`, `promo_skill_rifle`, `promo_roulette`, `promo_donate`, `promo_activations`, `promo_veh`, `promo_skin`, `promo_acs`, `promo_day`, `promo_obj_activations`, `promo_hours`) VALUES ('2', '#wknew', '0', '0', '9000000', '1', '0', '0', '0', '0', '100', '0', '0', '0', '100', '0', '1', '25', '1000', '0', '0', '0', '0', '-1', '0');
INSERT INTO `time_promocodes` (`promo_id`, `promo_text`, `promo_used`, `promo_exp`, `promo_money`, `promo_drivelic`, `promo_gunlic`, `promo_boatlic`, `promo_flylic`, `promo_skill_silenced`, `promo_skill_deagle`, `promo_skill_shotgun`, `promo_skill_mp5`, `promo_skill_ak47`, `promo_skill_m4`, `promo_skill_rifle`, `promo_roulette`, `promo_donate`, `promo_activations`, `promo_veh`, `promo_skin`, `promo_acs`, `promo_day`, `promo_obj_activations`, `promo_hours`) VALUES ('3', '#weven', '0', '0', '11000000', '1', '0', '0', '0', '0', '100', '0', '0', '0', '100', '0', '1', '25', '1000', '0', '0', '0', '0', '-1', '0')

ALTER TABLE `users` ADD `u_family_prise` INT(3) NOT NULL DEFAULT '0' AFTER `u_fam_warning`;

SELECT * FROM `users_prise` WHERE `u_item` = '30405' OR `u_item` = '30426' OR `u_item` = '30436' OR `u_item` = '30445' OR `u_item` = '30466' OR `u_item` = '30470' OR `u_item` = '30475' OR `u_item` = '30480' OR `u_item` = '30502' OR `u_item` = '30507' OR `u_item` = '30516' OR `u_item` = '30540' OR `u_item` = '30547' OR `u_item` = '30550' OR `u_item` = '30555' OR `u_item` = '30559' OR `u_item` = '30562' OR `u_item` = '30566' OR `u_item` = '30567' OR `u_item` = '30572' OR `u_item` = '30600' OR `u_item` = '30602' OR `u_item` = '30604' OR `u_item` = '33258' OR `u_item` = '33259' OR `u_item` = '33263' OR `u_item` = '33276' OR `u_item` = '33280';
SELECT * FROM `users` WHERE `u_skin` = '405' OR `u_skin` = '426' OR `u_skin` = '436' OR `u_skin` = '445' OR `u_skin` = '466' OR `u_skin` = '470' OR `u_skin` = '475' OR `u_skin` = '480' OR `u_skin` = '502' OR `u_skin` = '507' OR `u_skin` = '516' OR `u_skin` = '540' OR `u_skin` = '547' OR `u_skin` = '550' OR `u_skin` = '555' OR `u_skin` = '559' OR `u_skin` = '562' OR `u_skin` = '566' OR `u_skin` = '567' OR `u_skin` = '572' OR `u_skin` = '600' OR `u_skin` = '602' OR `u_skin` = '604' OR `u_skin` = '3258' OR `u_skin` = '3259' OR `u_skin` = '3263' OR `u_skin` = '3276' OR `u_skin` = '3280';

Если говорить простым языком, то переменная объявленная с помощью оператора static будет хранится всегда. Впрочем, у данного оператора есть ещё одно свойство - инкапсуляция (хотя оно нужно только тогда, когда вы пишете какой-то инклюд).

#SELECT * FROM `logs_all` WHERE `type` = '7'
#SELECT * FROM `logs_report` WHERE `r_status` = '0'
#SELECT * FROM `logs_report` ORDER BY `logs_report`.`r_id` DESC
#SELECT * FROM `family` WHERE `fam_creator` = 'Winter_Black'
#SELECT * FROM `logs_report` WHERE `A_Text` LIKE '%Баг%'

UPDATE `users_bans` SET `u_b_date` = '2033-09-17 00:00:00' WHERE `u_b_date` = '2023-09-17 00:00:00';
UPDATE `users_bans` SET `u_b_date` = '2023-09-17 00:00:00' WHERE `u_b_date` = '2033-09-17 00:00:00';

IsPlayerInPickup

Slaughterpro@yandex.ru
Varf1234
QiwiEblo123
VNhOU5Ta25YeHhiwy792

payok.io
okigread@gmail.com
Amber777

anine3349@gmail.com
Amber111

46.174.50.5
u24463_slaugh
8O2v4Q5d8M
cdn.crime-mobile.ru

большой свитч в открытие кейсов

// Клады
16305 (горка для кладов, использовать Z + 2.0)
11713 (объект клада)

SetPlayerAttachedObject ( playerid, 0,  1609, 1, -0.202001, 0.778001, 0.088999, -90.699958, -175.099990, 88.899909, 0.607000, 0.439998, 0.558000  ) ;

11745
SetPlayerAttachedObject ( playerid, 0,  11745, 1, 0.031999, -0.170998, -0.009999, 86.000007, -178.299957, -64.500007, 1.120000, 1.079998, 1.029000  ) ;
18849

Не забыть выставить количество людей у конфискации, бизвара, каптура
У каптура и бизвара не забыть выставить тайминги начала захватов

UPDATE `houses` SET `h_id` = `h_id` + 176 WHERE `h_id` > 1600;
UPDATE `users_vehicles` SET `v_vw` = `v_vw` + 176 WHERE `v_vw` > 1600;
*/

//#define debug_packet
#define debug_mode
//#define mini_debug_mode
//#define password_mode
//#define debug_rpc

#pragma dynamic 8000
#pragma warning disable 239
#pragma warning disable 214

#if !defined __PawnBuild
    #define __PawnBuild 1
#endif

#if __Pawn >= 0x030A && __PawnBuild >= 2
	#pragma option -d3
#endif

#include 									<a_samp>
#include 									<a_mysql>
#include 									<streamer>
#include 								 	<sscanf2>
#include 									<Pawn.CMD>
#include 									<foreach>
#include									<TOTP>
#include									<Pawn.RakNet>
#include                                    <geolocation>
#include                                    <a_http>
#include 									<a_map>
#include 									<mailer>
#include 									<json>

//#define m_profiler

#if defined m_profiler
#include 									<profiler>
#else
#include 									<crashdetect>
#endif

//#include 									<jit>

#undef MAX_PLAYERS
#define MAX_PLAYERS	500
#undef MAX_VEHICLES
#define MAX_VEHICLES 2000

/*#if ( !defined MAILER_MAX_MAIL_SIZE )
	#define MAILER_MAX_MAIL_SIZE  (1024)
#endif
#define MAILER_URL "crime-mobile.ru/mailer.php"
#if ( !defined MAILER_URL )
	#error Please define MAILER_URL before including the mailer include.
#endif*/

/*

	Макросы

*/

new texture_object ;
new player_device [ MAX_PLAYERS char ] ;
new player_recomended [ MAX_PLAYERS char ] ;
new _voicetime [ MAX_PLAYERS ] ;

#define CRMP
#define Computer
#define SERVER_BONUS
#define server_number_one
//#define server_number_two
//#define server_number_test
//#define server_test
//#define transfer_account
//#define server_openmp

#if defined server_test
new valid_nickname [ ] [ MAX_PLAYER_NAME ] =
{
	"Private_Epta",
	"Private_Epta"

} ;
#endif
//========================================================================================================================================
#if defined SAMP
#include 									"modules/core/m_variables_start_samp.pwn"
#endif

#if defined CRMP
#include 									"modules/core/m_variables_start_crmp.pwn"
#endif

#if defined Matreshka
#include 									"modules/core/m_variables_start_matreshka.pwn"
#endif
//========================================================================================================================================
#include 									"modules/mysql/m_mysql.pwn"
//========================================================================================================================================
#define bonus_money 				40000000
#define bonus_donate    			1000
#define bonus_level        			3
#define promo_level        			4
#define promo_llevel    			7
#define referal_level   			4
#define referal_money   			300000

#define founder_name    			"Private_Epta"
#define founder_name_2    			"Private_Epta"
#define founder_name_3    			"Private_Epta"
#define founder_name_4    			"Private_Epta"

#define price_jackcar               25000

#if defined SAMP
#define valute_title                "$"
#define valute_title_             	"$"
#else
#define valute_title                " руб"
#define valute_title_               " руб."
#endif

#define regfamily_level             5
#define regfamily_price             20000000
#define regfamily_price_txt         "20.000.000 руб."
#define regfamily_price_donate      500
#define regfamily_price_txt_d       "500"
#define renamefamily_price          10000000
#define renamefamily_price_txt      "10.000.000 руб."
#define regfamily_free              25

static const price_paint     		= 15000;
static const price_race      		= 17500;

static const _price_deer     		= 250000;
static const _price_fish_kg  		= 47000;

static const capture_online  		= 3;
static const bizwar_online   		= 3;
static const mafia_online  			= 3;
static const army_online   			= 3;
static const fbi_online      		= 3;

static const paygang_online  		= 5;

#define tax_limit					"400.000"
static const tax_limit_bit   		= 400000;
static const tax_limit_auto         = 1000000;

#define engine_remove_millage       100000

#define max_biz_gold                4
#define max_h_gold                  3

static const player_max_deer 		= 5;

#define house_max_car   			10

#define player_robbery				3
#define ROBBERY_BUSINESS_TIME 60

#define price_gps_tracker           25000
#define price_reg_veh 				37500
#define price_fixcar    			12000

#define price_fd        			125000

#define atm_percent     			2
#define biz_percent     			5
#define sell_percent                75
#define free_percent                65

static const max_biz_profit         = 10_000_000;
static const max_biz_profit_1      	= 15_000_000;
static const max_biz_profit_2      	= 20_000_000;
static const max_biz_profit_3  		= 30_000_000;

#define rename_reward_txt           "300.000"
#define rename_reward               300000

#define convertion_price 			40000
#define conv_text_price 			"40.000"

#define donate_title    			"Donate Points"
#define donate_title_abb 			"DP"

#define convertion_fam_price 		4
#define conv_fam_text_price 		"4"

#define family_title                "Family Talons"
#define family_title_abb            "FT"

#define acoins_title                "A-COINS"

#define week_value_mission 			4
#define week_value_mission_rewards 	"700.000 руб. + Еженедельный кейс"

#define Holding(%0) ((newkeys & (%0)) == (%0))
#define z_formula(%0)	%0 += (%0 >= 360.0) ? -360.0 : ((%0 < 0.0) ? 360.0 : 0.0)

#define max_money       			1800000000
#define min_money       			-20000000
static const max_money_bizz  		= 50_000_000;
static const max_money_house 		= 50_000_000;
static const max_money_cellar 		= 50_000_000;

#define INVALID_PRICE               32704

#define stream_distance_mapicon     100.0
#define stream_distance_pickup      100.0

#define report_type_n   			1
#define report_type_b   			2
#define report_type_w   			3
#define report_type_s       		4
#define report_type_f       		5
#define report_type_fn      		6
#define report_type_r       		7
#define report_type_rn      		8
#define report_type_fam     		9
#define report_type_ufam    		10
#define report_type_rob    			11
#define report_type_bc      		12
#define report_type_aad     		13
#define report_type_d       		14
#define report_type_dn      		15
#define report_type_sf      		16
#define report_type_sms     		17
#define report_type_tr      		18
#define report_type_chat    		19
#define report_type_t       		20
#define report_type_gov     		21
#define report_type_bizname 		22
#define report_type_u 				23
#define report_type_un				24
#define report_type_fwarn			25
#define report_type_famwarn			26
#define report_type_me				27
#define report_type_do				28
#define report_type_try				29
#define report_type_binder          30
#define report_type_fnoty           31

/*

	MySQL

*/

#define GET_CACHE_VALUE_INT(%0,%1,%2) cache_get_row_int(%0,%1,%2)
#define GET_CACHE_VALUE_FLOAT(%0,%1,%2) cache_get_row_float(%0,%1,%2)
#define GET_CACHE_VALUE_STR(%0,%1,%2,%3,%4) cache_get_row(%0,%1,%2,%3,%4)

/*

	Dialogs

*/

#define ofm_formula(%1)	(%1 * 10) // + 1

#define get_player_listitem_values(%0,%1) 		player_listitem[%0][%1]
#define set_player_listitem_values(%0,%1,%2) 	player_listitem[%0][%1] = %2
#define clear_player_listitem_values(%0)		player_listitem[%0] = listitem_values

#define MAX_POSITION_PVAR   42

new player_listitem [ MAX_PLAYERS ] [ MAX_POSITION_PVAR ] ;
new listitem_values [ sizeof ( player_listitem [ ] ) ] = { 0, ... } ;

#define get_player_use_listitem(%0) 			player_listitem_use[%0]
#define set_player_use_listitem(%0,%1) 			player_listitem_use[%0] = %1
#define clear_player_use_listitem(%0)           player_listitem_use[%0] = -1

new player_listitem_use [ MAX_PLAYERS ] = { -1, ... } ;

#define get_player_use_page(%0,%1) 				player_page_use[%0][%1]
#define set_player_use_page(%0,%1,%2) 			player_page_use[%0][%2] = %1
#define clear_player_use_page(%0)           	player_page_use[%0] = page_values

new player_page_use [ MAX_PLAYERS ] [ 2 ] ;
new page_values [ sizeof ( player_page_use [ ] ) ] = { -1, ... } ;

new page_rows [ MAX_PLAYERS ] ;
new page_count [ MAX_PLAYERS ] ;

new off_time_status [ MAX_PLAYERS ] ;
new off_time_account [ MAX_PLAYERS char ] ;

/*



*/

new count_report,
	count_auto_report,
	count_delete_report,
	count_auto_activation ;

new server_report,
	auto_report,
	owner_account_en,
	gz_spawn_zz,
	offline_report ;

new create_type [ MAX_PLAYERS char ],
	create_object_id [ MAX_PLAYERS ],
	create_inc_id [ MAX_PLAYERS ] ;

new Iterator:streamed_players[MAX_PLAYERS]<MAX_PLAYERS-1>;
new Iterator:streamed_vehicles[MAX_PLAYERS]<MAX_VEHICLES-1>;
new Iterator:streamed_in_vehicles[MAX_VEHICLES]<MAX_PLAYERS-1>;

new Iterator:logged_players<MAX_PLAYERS-1>;
new Iterator:admin_players<MAX_PLAYERS-1>;

new admin_mp_tp,
	Float: admin_mp_zone_coord [ 3 ],
	Float: admin_mp_pos [ 4 ],
 	admin_mp_virt = 0,
    admin_mp_int = 0,
    bool: admin_mp_zone_set = false,
 	bool: admin_mp_zone = false,
	bool: admin_mp_heal = false,
 	admin_mp_hp = 100,
 	admin_mp_arm = 0,
 	admin_mp_min_lvl = 1,
 	admin_mp_max_lvl = 100,
 	admin_mp_max_players = 100,
	player_in_mp = 0,
	bool: admin_mp_gun = false,
	bool: admin_mp_chat = false,
	admin_mp_tskin = 1,
	admin_mp_tskin2 = 2,
	start_mp_time,
	start_mp_timer ;

new bool: player_mp [ MAX_PLAYERS ] ;

#define MAX_ADM_PICKUP 20
new adm_pickup [ MAX_ADM_PICKUP ] = { 0, ... } ;

new ip_white_list [ 5 ] [ 17 ] ;

/*

	Основные цвета

*/

#define col_white							0xFFFFFFFF
#define col_gray							0xAFAFAFFF
#define col_red                             0xAA3333FF
#define col_lblue 							0x33AAFFFF
#define col_orange                          0xFFCC00FF // 0xFF9218FF
#define col_green							0x55D400FF

/*



*/

#define col_middle_white					0xAAAAAAFF
//#define col_gray							0x828282FF
#define col_light_purple					0xC2A2DAAA
#define col_light_red						0xFF6347FF
#define col_blue							0x4582A1FF // 0x4582A1FF
#define col_triumph							0x903464FF // 0x903464FF
#define col_yellow	 						0xFFFF00FF // AA
#define col_lgreen		 					0x9ACD32FF
#define col_gameworld		 				0x10F441FF
#define col_telegramm		 				0xC2A2DAFF
#define col_useless	 						0x7FB151FF
#define col_succes 							0x228B22FF
#define col_wavy							0x14A3FFFF
#define col_purple                          0xc175ffFF
#define col_lorange                         0xEBC826FF

/*

	Рабочие цвета

*/

#define color_job                           0x4682B4AA

/*

	Цвета казино

*/

#define col_casino                          0xFFCC00FF
#define cCAS                                FFCC00

/*

	Цвета диалогов

*/

#define cBHD                                4582A1
#define cGRDialog                           828282

/*

	Цвета звёздочек в сообщениях

*/

#define cBInfo                              4582A1
#define cRInfo                              AA3333
#define cGInfo                              33AA33
#define cGRInfo                             AFAFAF

/*

	Цвета администрации

*/

#define col_admin                            0x828282FF

#define cBAdmin                              4582A1
#define cRAdmin                              AA3333
#define cGRAdmin                             828282

/*

	Цвета 3DText

*/

#define cYW3D 								 cec710
#define cOR3D                                FFCC00
#define cLY3D                                cccc99
#define cWH3D 								 FFFFFF
#define cBL3D                              	 4582A1
#define cRL3D                              	 AA3333
#define cGR3D                             	 AFAFAF
#define cGN3D 								 33AA33
#define cTN3D								 99cc00

#define col_business_3d						 0x33ADFFFF
#define col_header_3d						 0xFFCC00FF

/*

	Серверные цвета

*/

#define cGR 								AFAFAF
#define cWH 								FFFFFF
#define cBL 								4582A1 // 4582A1
#define cTR                               	903464 // 903464
#define cYW 								cec710
#define cLG                                 9ACD32
#define cGW                                 10F441
#define cTG                                 C2A2DA
#define cGN 								33AA33
#define cRD 								AA3333
#define cOR                                 FFCC00
#define cLO                                 EBC826
#define cLY                                 cccc99
#define cLB                                 33AAFF
#define cSucces 							228B22
#define cCP                                 ccff00
#define cWV                                 14A3FF
#define cTN									99cc00
#define cAuction							33ADFF

#define callback:%0(%1)						forward %0(%1) ; public %0(%1)

#define RandomEx(%1,%2) 					(random(%2-%1)+%1)

#define ac_type_kick 1
#define ac_type_panel 0

main()
{
    printf ( "Игровой мод проекта "server_name"" ) ;
}

new sql_connection ;
#if defined transfer_account
new sql_connection2 ;
#endif

new promo_params [ 21 ] ;

new is_enter_point [ MAX_PLAYERS char ] ;
new time_for_skin [ MAX_PLAYERS char ] ;

#define default_x_size 	108
#define max_quest_ptd 	( 4 * 4 ) + 4
new PlayerText: quest_ptd [ MAX_PLAYERS ] [ max_quest_ptd ] ;

enum
{
	RETURN_TYPE_MONEY = 1,
	RETURN_TYPE_ACESSORIES,
	RETURN_TYPE_PRISE_INVENTORY,
	RETURN_TYPE_INVENTORY
} ;

enum
{
	GIVE_TYPE_INVENTORY = 1,
	GIVE_TYPE_ACESSORIES,
	GIVE_TYPE_NONE
} ;

/*

	joblist

*/

enum
{
	LABOR_TYPE_INVITE,
	LABOR_TYPE_UNINVITE,
	LABOR_TYPE_UNINVITE_LEAVE,
	LABOR_TYPE_NEXT_RANG,
	LABOR_TYPE_BACK_RANG,
	LABOR_TYPE_TICKET
} ;

/*

	Банковская система

*/

#define MAX_BANK_ACCOUNT    10
enum enum_bank_info
{
	bi_id,
	bi_pincode,
	bi_type,
	bi_owner,
	bi_money,
	bi_credit,
	bi_pledge,
	bi_pledge_type,
	bi_reset,
	bi_credit_day,
	bi_credit_card,
	bi_creditor
} ;
new bank_info [ MAX_PLAYERS ] [ enum_bank_info ] [ MAX_BANK_ACCOUNT ] ;
new bank_player_account [ MAX_PLAYERS ] ;

#define price_pay_card 		1500
#define price_gold_card 	50000
#define price_credit_card 	100000

new count_pay_card = 0 ;
new count_gold_card = 0 ;
new count_credit_card = 0 ;

new inc_pay_card = 3400000 ;
new inc_gold_card = 5200000 ;
new inc_credit_card = 9300000 ;

new atm_used [ MAX_PLAYERS ] ;

/*

	Охота

*/

#define MAX_DEER 20
#define MAX_FOREST 13

enum Enum_DeerInfo
{
	Float:D_Pos [ 3 ],
	D_Status,
	D_ObjectID,
	D_UpdateTime,
	D_RespawnTime,
	D_Forest,
	D_Pickup,
	D_Checking
} ;
new DeerInfo [ MAX_DEER ] [ Enum_DeerInfo ] ;

/*


*/

#define MAX_CASE_PRISE 47
#define MAX_PRISE 98

new admin_attempt [ MAX_PLAYERS char ], admin_check_time [ MAX_PLAYERS ], admin_skip_report [ MAX_PLAYERS char ], admin_skip_time [ MAX_PLAYERS ] ;
new police_attempt [ MAX_PLAYERS char ], police_check_time [ MAX_PLAYERS ], bool: police_attempt_bool [ MAX_PLAYERS ] ;
new muted_attempt [ MAX_PLAYERS char ], muted_check_time [ MAX_PLAYERS ] ;

#define MAX_SPIKES 25
new Iterator:spikes_player<MAX_SPIKES-1>;

#define MAX_BOOMBOXES 25
new Iterator:box_player<MAX_BOOMBOXES-1>;

enum _boombox
{
 	Text3D: b_text,
 	b_object,
 	b_area,
 	bool: b_status,
 	Float: b_pos [ 3 ]
} ;
new boombox_player [ MAX_PLAYERS ] [ _boombox ] ;

new Text3D: BlockText [ MAX_PLAYERS ] ;

#define MAX_BANK_DISCONNECT 5
#define MAX_BANK_DEATH 4
#define MAX_BANKS 4
new Text: robbery_td [ 46 ] ;
new PlayerText: robbery_ptd [ MAX_PLAYERS ] [ 14 ] ;
new bank_progress [ MAX_BANKS ] = { 0, ... },
	bank_status [ MAX_BANKS ] = { 3, ... },
	bank_gz [ MAX_BANKS ] = { -1, ... },
	bank_time_cd [ MAX_BANKS ] = { 0, ... },
	bank_robbery_time [ MAX_BANKS ] = { 0, ... },
	bank_robbery_timer [ MAX_BANKS ] = { -1, ... },
	bank_robbery_money [ MAX_BANKS ] = { 0, ... },
	bank_vehicle_gz [ MAX_BANKS ] = { -1, ... },
	bank_team_death [ MAX_BANKS ] = { 0, ... } ;

new
	bank_user_id [ MAX_BANKS ] [ 4 ] = { -1, ... },
	bank_disconnect_time [ MAX_BANKS ] = { -1, ... } ;

new bank_robbery_area [ MAX_BANKS ] [ 3 ] ;
new bank_robbery_pickup [ MAX_BANKS ] [ 3 ] ;
new bank_world [ MAX_BANKS ] ;
new bank_integr_id [ MAX_BANKS ] ;

new Iterator:robbery_team[MAX_BANKS]<MAX_PLAYERS-1>;

#define MAX_BANK_GZ 6
new bank_vehicle [ MAX_BANKS ] = { INVALID_VEHICLE_ID, ... } ;
new bool: robbery_door_open [ MAX_BANKS ] = { false, ... } ;
new robbery_door [ MAX_BANKS ] ;

/*

	airdrop

*/

#define MAX_POSITION_AIRDROP 3
enum _air_info
{
	lName [ 16 ],
	Float: create_position [ 6 ],
	Float: move_position [ 6 ]
} ;

#define AIRDROP_TIME 2800
#define AIR_FRONT 8
#define AIR_LIGHT 3
new start_airdrop = 0 ;
new end_airdrop = 0 ;
new airdrop_number = -1 ;
new airdrop_object [ 3 ] = { INVALID_OBJECT_ID, ... } ;
new airdrop_pickup ;
new airdrop_inventory [ 7 ] = { 0, ... } ;
new bool: airdrop_from_earth = false ;

new airdrop_zone = -1 ;
new airdrop_rectangle = -1 ;
new Float: airzone_position [ 4 ] ;
new Text3D: airdrop_label ;
new airdrop_owner = -1 ;
new bool: airdrop_time_stop = true ;
new airdrop_time = 0 ;
new bool: aidrop_owner_stoped = false ;
new airdrop_timer = -1 ;

new family_airdrop_object [ 3 ] = { INVALID_OBJECT_ID, ... } ;

/*

	Jack Car (Заказ)

*/

new urgent_order, urgent_car, urgent_price ;

#define URGENT_PRICE 500000
#define URGENT_TIME 1800
#define MAX_URGENT_POSITION 2

/*

	кража боеприпасов

*/

#define MAX_ARMY_MATS 8

enum _mats
{
	army_id,
	army_object,
	Float: army_position [ 3 ],
	army_int,
	army_vw
} ;

new army_mats_area [ MAX_ARMY_MATS ], army_mats_pickup [ MAX_ARMY_MATS ], Text3D:army_mats_text [ MAX_ARMY_MATS ], steal_timer [ MAX_PLAYERS ] ;
new steal_cooldown [ MAX_PLAYERS ] ;
new pull_timer [ MAX_PLAYERS ] ;

/*

	submarine

*/

#if defined SAMP
#define MAX_POSITION_SUBMARINE 4
#endif

#if defined CRMP
#define MAX_POSITION_SUBMARINE 3
#endif

#if defined Matreshka
#define MAX_POSITION_SUBMARINE 3
#endif

#define ZAHVAT_ICON 1

#define SUBMARINE_TIME 3600
new submarine_number = -1 ;
new start_submarine = 0 ;
new end_submarine = 0 ;
new CentraObject ;
new most_object ;
new LodkaPickup ;

new submarine_inventory [ 7 ] = { 0, ... } ;
new submarine_zone = -1 ;
new submarine_rectangle = -1 ;
new Float: submarine_position [ 4 ] ;
new Text3D: submarine_label ;
new submarine_owner = -1 ;
new bool: submarine_time_stop = true ;
new submarine_time = 0 ;
new bool: submarine_owner_stoped = false ;
new submarine_timer = -1 ;

enum _sub_info
{
	sub_name [ 24 ],
	Float: sub_position [ 6 ],
	sub_most_object,
	Float: sub_most [ 6 ]
} ;

new Text3D: army_container_label [ MAX_POSITION_SUBMARINE * 2 ] ;
new army_container_object [ MAX_POSITION_SUBMARINE * 2 ] ;

#define GetAnimListData(%0,%1) 		anim_list[%0][%1]
enum E_ANIM_LIST_STRUCT
{
	AL_DESCRIPTION [ 32 ],
	AL_LIB [ 32 ],
	AL_NAME [ 32 ],
	Float: AL_DELTA,
	AL_LOOP,
	AL_LOCK_X,
	AL_LOCK_Y,
	AL_FREEZE,
	AL_TIME
} ;

new anim_list [ 73 ] [ E_ANIM_LIST_STRUCT ] =
{
	{"Танец 1",						"DANCING",			"dnce_M_b",				4.0, true,  0, 0, 0, 0},
	{"Танец 2",						"DANCING",			"DAN_Down_A",				4.0, true,  0, 0, 0, 0},
	{"Танец 3",						"DANCING",			"DAN_Up_A",				4.0, true,  0, 0, 0, 0},
	{"Танец 4",						"DANCING",			"DAN_Right_A",				4.0, true,  0, 0, 0, 0},
	{"Танец 5",							"DANCING",			"DAN_Left_A",			4.0, true,  0, 0, 0, 0},
	{"Танец 6",							"DANCING",			"dnce_M_a",				4.0, true,  0, 0, 0, 0},
	{"Махать рукой",					"ON_LOOKERS",		"wave_loop",			4.0, true,  0, 0, 0, 0},
	{"Лечь на землю",					"BEACH",			"bather",				4.0, true,  0, 0, 0, 0},
	{"Походка пьяного",					"PED",				"WALK_DRUNK",			4.0, true,  1, 1, 1, 0},
	{"Кувыркаться",						"ped",				"Crouch_Roll_L",		4.0, true,  1, 1, 1, 1},
	{"Попрощаться",						"ped",				"endchat_03",			4.0, true,  1, 1, 1, 0},
	{"Читать рэп",						"benchpress",		"gym_bp_celebrate",		4.0, true,  0, 1, 1, 0},
	{"Укрыться",						"ped",				"cower", 				3.0, true,  0, 0, 0, 0},
	{"Подложить бомбу",					"BOMBER",			"BOM_Plant",			4.0, false, 0, 0, 0, 0},
	{"Надеть маску",					"SHOP",				"ROB_Shifty",			4.0, false, 0, 0, 0, 0},
	{"Вытянуть руку перед собой",		"SHOP",				"ROB_Loop_Threat",		4.0, true,  0, 0, 0, 0},
	{"Сложить руки вместе",				"COP_AMBIENT",		"Coplook_loop",			4.0, true,  0, 1, 1, 0},
	{"Съел что-то не то...",			"FOOD",				"EAT_Vomit_P", 			3.0, false, 0, 0, 0, 0},
	{"Перекусить",						"FOOD",				"EAT_Burger", 			3.0, false, 0, 0, 0, 0},
	{"Шлепнуть кому-то по заднице",		"SWEET",			"sweet_ass_slap",		4.0, false, 0, 0, 0, 0},
	{"Предложить наркотики",			"DEALER",			"DEALER_DEAL",			4.0, false, 0, 0, 0, 0},
	{"Эффект электрошокера",			"CRACK",			"crckdeth2",			4.0, true,  0, 0, 0, 0},
	{"Мужское курение",					"SMOKING",			"M_smklean_loop",		4.0, true,  0, 0, 0, 0},
	{"Женское курение",					"SMOKING",			"F_smklean_loop",		4.0, true,  0, 0, 0, 0},
	{"Присесть",						"BEACH",			"ParkSit_M_loop",		4.0, true,  0, 0, 0, 0},
	{"Восточное единоборство",			"PARK",				"Tai_Chi_Loop",			4.0, true,  0, 0, 0, 0},
	{"Выпить напиток",					"BAR",				"dnk_stndF_loop",		4.0, true,  0, 0, 0, 0},
	{"Поза вратаря",					"BSKTBALL",			"BBALL_def_loop",		4.0, true,  0, 0, 0, 0},
	{"Facepalm",						"MISC",				"plyr_shkhead",			4.0, false, 0, 0, 0, 0},
	{"Элемент восточного танца",		"BSKTBALL",			"BBALL_idle",			4.0, true,  0, 0, 0, 0},
	{"Позвать кого-то",					"CAMERA",			"camstnd_cmon",			4.0, true,  0, 0, 0, 0},
	{"Руки вверх!",						"PED",				"HANDSUP",				4.0, 2, 1, 0, 1, 0},
	{"Спать на боку",					"CRACK",			"crckidle2",			4.0, true,  0, 0, 0, 0},
	{"Спать на спине",					"CRACK",			"crckidle4",			4.0, true,  0, 0, 0, 0},
	{"Смотреть по сторонам",			"DEALER",			"DEALER_IDLE",			4.0, true,  0, 0, 0, 0},
	{"Облокотиться на бок",				"GANGS",			"leanIDLE",				4.0, true,  0, 0, 0, 0},
	{"Толкнуть боком",					"GANGS",			"shake_carSH",			4.0, false, 0, 0, 0, 0},
	{"Раздумье",						"GANGS",			"smkcig_prtl",			4.0, false, 0, 0, 0, 0},
	{"Лечь, оперевшись на ладонь",		"BEACH",			"ParkSit_W_loop",		4.0, true,  0, 0, 0, 0},
	{"Сесть на стул",					"INT_HOUSE",		"LOU_Loop",				4.0, true,  0, 0, 0, 0},
	{"Сидеть уставшим за компьютером",	"INT_OFFICE",		"OFF_Sit_Bored_Loop",	4.0, true,  0, 0, 0, 0},
	{"Сидеть за столом",				"INT_OFFICE",		"OFF_Sit_Idle_Loop",	4.0, true,  0, 0, 0, 0},
	{"Сидеть и печатать",				"INT_OFFICE",		"OFF_Sit_Type_Loop",	4.0, true,  0, 0, 0, 0},
	{"Взять что-то и рассмотреть",		"INT_SHOP",			"shop_shelf",			4.0, false, 0, 0, 0, 0},
	{"Сесть, закинув ногу на ногу",		"JST_BUISNESS",		"girl_02",				4.0, true,  0, 0, 0, 0},
	{"Отказаться от чего-либо",			"KISSING",			"GF_StreetArgue_02",	4.0, false, 0, 0, 0, 0},
	{"Поцелуй 1",						"KISSING",			"Grlfrd_Kiss_01",		4.0, false, 0, 0, 0, 0},
	{"Поцелуй 2",						"KISSING",			"Grlfrd_Kiss_02",		4.0, false, 0, 0, 0, 0},
	{"Поцелуй 3",						"KISSING",			"Grlfrd_Kiss_03",		4.0, false, 0, 0, 0, 0},
	{"Размахивать руками на месте",		"LOWRIDER",			"RAP_B_Loop",			4.0, true,  0, 0, 0, 0},
	{"Искуственное дыхание",			"MEDIC",			"CPR",					4.0, false, 0, 0, 0, 0},
	{"Пощечины для лежачего",			"MISC",				"bitchslap",			4.0, true,  0, 0, 0, 0},
	{"Подглядывать через что-то",		"MISC",				"bng_wndw",				4.0, false, 0, 0, 0, 0},
	{"Движения тореодора",				"MISC",				"KAT_Throw_K",			4.0, false, 0, 0, 0, 0},
	{"Сесть на стул (2)",				"MISC",				"SEAT_LR",				4.0, true,  0, 0, 0, 0},
	{"Сесть на стул (3)",				"ped",				"SEAT_idle",			4.0, true,  0, 0, 0, 0},
	{"Смотреть наверх",					"ON_LOOKERS",		"lkup_loop",			4.0, true,  0, 0, 0, 0},
	{"Указать рукой наверх",			"ON_LOOKERS",		"Pointup_loop",			4.0, true,  0, 0, 0, 0},
	{"Быть в страхе",					"ON_LOOKERS",		"panic_loop",			4.0, true,  0, 0, 0, 0},
	{"Призывать к чему-либо",			"ON_LOOKERS",		"shout_02",				4.0, true,  0, 0, 0, 0},
	{"Сходить по-маленькому",			"PAULNMAC",			"Piss_loop",			4.0, true,  0, 0, 0, 0},
	{"Гангстерский жест",				"GHANDS",			"gsign1LH", 			3.0, true,  0, 0, 0, 0},
	{"Голосовать на остановке",			"ped",				"IDLE_taxi", 			3.0, true,  0, 0, 0, 0},
	{"Удар ногой",						"POLICE",			"Door_Kick",			4.0, false, 0, 0, 0, 0},
	{"Стучаться в дверь",				"POLICE",			"CopTraf_Stop",			4.0, true,  0, 0, 0, 0},
	{"Устроить бунт",					"RIOT",				"RIOT_ANGRY_B",			4.0, true,  0, 0, 0, 0},
	{"Пританцовывать",					"RAPPING",			"RAP_C_Loop",			4.0, true,  0, 0, 0, 0},
	{"Лечь на землю (2)",				"SWAT",				"gnstwall_injurd",		4.0, true,  0, 0, 0, 0},
	{"Плохое самочувствие",				"SWEET",			"Sweet_injuredloop",	4.0, true,  0, 0, 0, 0},
	{"Приветствие 1",					"RIOT",				"RIOT_ANGRY",			4.0, false, 0, 0, 0, 0},
	{"Приветствие 2",					"GHANDS",			"gsign2",				4.0, false, 0, 0, 0, 0},
	{"Приветствие 3",					"GHANDS",			"gsign5",				4.0, false, 0, 0, 0, 0},
	{"Приветствие 4",					"GHANDS",			"gsign4",				4.0, false, 0, 0, 0, 0}
} ;
new anim_list_items [ 73 * ( sizeof ( anim_list ) + 1 ) + 1 ] ;

/*

    Конфискация

*/
new KonfiskatZoneID ;
new confiscation_time = -1 ;
new third_minute_confisc = 0 ;

new bool: conf_td_status_bool [ MAX_PLAYERS ] ;
new PlayerText: conf_ptd [ MAX_PLAYERS ] ;
stock show_conf_ptd ( playerid, bool: status )
{
	if ( status )
	{
		conf_ptd [ playerid ] = CreatePlayerTextDraw(playerid, 320.000000, 90.000000, "~r~600");
		PlayerTextDrawAlignment(playerid, conf_ptd [ playerid ], 2);
		PlayerTextDrawBackgroundColor(playerid, conf_ptd [ playerid ], 255);
		PlayerTextDrawFont(playerid, conf_ptd [ playerid ], 3);
		PlayerTextDrawLetterSize(playerid, conf_ptd [ playerid ], 0.889998, 3.299998);
		PlayerTextDrawColor(playerid, conf_ptd [ playerid ], -1);
		PlayerTextDrawSetOutline(playerid, conf_ptd [ playerid ], 1);
		PlayerTextDrawSetProportional(playerid, conf_ptd [ playerid ], 0);
		
		PlayerTextDrawShow ( playerid, conf_ptd [ playerid ] ) ;
	}
	else
	{
		PlayerTextDrawDestroy ( playerid, conf_ptd [ playerid ] ) ;
		PlayerTextDrawHide ( playerid, conf_ptd [ playerid ] ) ;
	}
	return 1 ;
}

new conf_kd = 0,
	conf_time = 0,
 	conf_type = 0 ;

#define TYPE_LOG_KICK 			0
#define TYPE_LOG_WARN 			1
#define TYPE_LOG_BAN 			2
#define TYPE_LOG_UNBAN 			3
#define TYPE_LOG_UNWARN 		4
#define TYPE_LOG_CHANGENAME  	5
#define TYPE_LOG_MKL     		6
#define TYPE_LOG_JAIL           7
#define TYPE_LOG_MUTE           8
#define TYPE_LOG_UNMUTE        	9
#define TYPE_LOG_UNJAIL         10
#define TYPE_LOG_INVITE     	11
#define TYPE_LOG_UVAL           12
#define TYPE_LOG_AGIVERANK		13
#define TYPE_LOG_OBWYAK			14
#define TYPE_LOG_LMENU			15
#define TYPE_LOG_ADMIN			16
#define TYPE_LOG_BL				17
#define TYPE_LOG_SKIN			18
#define TYPE_LOG_TREASURE		19
#define TYPE_LOG_DONATE         20
#define TYPE_LOG_ROULETTE       21
#define TYPE_LOG_CASE       	22
#define TYPE_LOG_ACESSORIES     23
#define TYPE_LOG_TRADE     		24
#define TYPE_LOG_DEBTORS        25
#define TYPE_LOG_FAMTRADE	    26
#define TYPE_LOG_EVENTTRADE	    27
#define TYPE_LOG_FAMILY_CAR     28
#define TYPE_LOG_DEBUG	     	29
#define TYPE_LOG_EVERYDAY	   	30
#define TYPE_LOG_VIP	   		31
#define TYPE_LOG_CRAFT          32
#define TYPE_LOG_WHEEL          33
#define TYPE_LOG_SP				34
#define TYPE_LOG_BATTLEPASS     35
#define TYPE_LOG_PLAYER_CASE    36
#define TYPE_LOG_MARKET    		37
#define TYPE_LOG_INVENTORY    	38

new AmbarDrugs, PritonDrugs, Text3D: TextWarehouseAmbar, Text3D: TextWarehousePriton [ 2 ] ;
new farm_unload, priton_unload ;
new farm_gate ;
new bool: farmdoor = false;

new CannabisPickup [ 100 ] ;
new Cannabis [ 100 ] ;
new bool: CannabisDeleted [ 100 ] ;

enum _graffity
{
	g_id,
	g_object,
	g_member,
	Float: gr_x [ 7 ],
	g_area
} ;
new graf_info [ 100 ] [ _graffity ], count_graffity ;

/*

	Аксессуары

*/

#define MAX_ACCESORIES  20
enum acc_data_player
{
	acc_id [ MAX_ACCESORIES ],
	acc_model [ MAX_ACCESORIES ],
	acc_used [ MAX_ACCESORIES ],
	acc_date [ MAX_ACCESORIES ],
	Float:acc_object_x [ MAX_ACCESORIES ],
	Float:acc_object_y [ MAX_ACCESORIES ],
	Float:acc_object_z [ MAX_ACCESORIES ],
	Float:acc_rot_x [ MAX_ACCESORIES ],
	Float:acc_rot_y [ MAX_ACCESORIES ],
	Float:acc_rot_z [ MAX_ACCESORIES ],
	Float:acc_scale [ MAX_ACCESORIES ]
} ;
new acc_player [ MAX_PLAYERS ] [ acc_data_player ] ;

new acc_inc_id = 0, prise_inc_id = 0, prise_vehicle_inc_id = 0, prise_house_inc_id = 0, prise_fraction_inc_id = 0 ;

new WorkSalary [ 5 ] ;

#define MAX_RADARS 100

enum r_info
{
	r_id,
	r_name [ 24 ],
	r_type,
	r_speed,
	Float:r_x,
	Float:r_y,
	Float:r_z,
	Float:r_rx,
	Float:r_ry,
	Float:r_rz,
	r_object,
	Text3D:r_label,
	r_area
} ;
new radar_info [ MAX_RADARS ] [ r_info ] ;
new radar_count = 0 ;

/*

	TIME

*/

#define TYPE_TIME_SECOND    1
#define TYPE_TIME_HOUR      2

#define CONVERT_TIME_TO_SECONDS     1
#define CONVERT_TIME_TO_MINUTES     2
#define CONVERT_TIME_TO_HOURS       3
#define CONVERT_TIME_TO_DAYS        4
#define CONVERT_TIME_TO_WEEKS       5
#define CONVERT_TIME_TO_MONTHS      6
#define CONVERT_TIME_TO_YEARS       7

//#define CONVERT_TIME_TO_MOSCOW      (3 * 3600) // конвертируем 3 часа, чтобы время было Московское
#define CONVERT_TIME_TO_MOSCOW      (21 * 3600) // конвертируем 3 часа, чтобы время было Московское

new global_hour ;
new bool: admin_time_set = false, admin_time_minute = 0 ;

/*



*/

new vehicle_shop_count [ 300 ] ;
new vehicle_shop_add [ 300 ] = { 0, ... } ;

new player_select_count [ MAX_PLAYERS ] ;
new player_checking_hash [ MAX_PLAYERS ] ;

/*



*/

new global_weather ;

new global_string [ 3000 ] ;

enum
{
	MODEL_TYPE_SHOP = 1,
	MODEL_TYPE_DONATE,
	MODEL_TYPE_BATTLE_PASS,
	MODEL_TYPE_FAMILY,
	MODEL_TYPE_CRAFT
} ;

enum
{
	MODEL_NO_RENDER = -1,
	MODEL_RENDER_OBJECT = 0,
	MODEL_RENDER_SKIN = 2,
	MODEL_RENDER_VEHICLE = 1
} ;

enum _model_info
{
	m_type [ 5 ],
	m_render,
	m_count
} ;
#define MAX_MODEL_INFO 40000
new model_info [ MAX_MODEL_INFO + 1 ] [ _model_info ] ;

new Text: workstatus_td [ 26 ] ;
new PlayerText: workstatus_ptd [ MAX_PLAYERS ] [ 4 ] ;

/*

	Пикапы

*/

#undef MAX_PICKUPS
#define MAX_PICKUPS	4096

enum
{
	pick_type_none = 0,

	pick_type_hentrance,
	pick_type_hexit,
	pick_type_clexit,
	pick_type_bentrance,
	pick_type_bexit,
	pick_type_teleportation,

	pick_type_server,
	pick_type_vehicle_gun,
	pick_type_clentrance,

	pick_type_hotelentrance,

	pick_type_submarine,
	pick_type_airdrop,
	pick_type_family_airdrop,
	pick_type_family_dealer,
	pick_type_training,

	pick_type_admin,

	pick_type_famcon,
	pick_type_inkassation_quest,
	pick_type_family_enprises,

	pick_type_tp_house,

	pick_type_deer,
	pick_type_collector,

	pick_type_garage_auction,
	pick_type_garage_info,

	pick_type_quest_robbery,
	pick_type_maze,
	pick_type_maze_enter,
	pick_type_graffity_enter,
	pick_type_quest_shotgun,
	pick_type_hay_enter,
	pick_type_eggs_enter,
	pick_type_milking_enter,
	pick_type_quest_bucket,
	pick_type_farmer_enter,
	pick_type_meat,
	pick_type_meat_use_factory,
	pick_type_meat_loader,
	pick_type_meat_unloader,
	pick_type_meat_enter,
	pick_type_factory_saw,
	pick_type_cow_food_enter,
	pick_type_fruit_enter,
	pick_type_fruit,
	pick_type_turtle_enter,
	pick_type_pearle_enter,

	pick_type_cannabis,
	pick_type_podezd_enter,
	pick_type_family_wars,
	pick_type_incass,
	pick_type_bizcar,
	pick_type_housegarage,
	pick_type_hgexit,
	
	pick_type_e2y
} ;

enum _pickup
{
	pick_id,
	pick_model,
	pick_type,
	pick_item,
	Float:pick_pos [ 3 ]
} ;
new pick_info [ MAX_PICKUPS ] [ _pickup ] ;

new online_bonus = 0 ;
new server_bonus [ 8 ] ;
new bool: bonus_activated = false ;

/*

			dialog list
			
*/
enum
{
	d_leader_settings = 727,
	d_org_settings,
	d_org_settings_r,
	d_org_ministry,

	zavod_sf,
	zavod_sf1,
	zavod_sf2,

	d_mpanel_sett,

	menu_zp,
	zp_edit,
	zp_edit1,

	d_budget_exit,

	d_barn_take,

	d_fwarn,

	d_logs,
	d_logs_money,
	d_logs_invite,
	d_logs_uval,
	d_logs_obwyak,
	d_logs_lmenu,
	d_logs_rang,

	d_mpanel,
	d_mpanel_gheal,
	d_mpanel_heal,
	d_mpanel_transportation,
	d_mpanel_arrest,

	d_phone_main,
	d_phone_menu,
	d_phone_menu_2,
	d_phone_menu_3,
	d_phone_menu_4,
	d_phone_menu_5,
	d_phone_menu_6,
	d_phone_menu_7,
	d_phone_menu_8,
	d_phone_menu_9,
	d_phone_menu_10,
	d_phone_menu_11,
	d_phone_menu_12,
	d_phone_menu_13,
	d_buy_phone,
	d_phone_click,

	d_confisc,

	d_licmenu,
	d_licmenu_price,
	d_licmenu_price_auto,
	d_licmenu_price_set,
	d_licmenu_price_auto_set,
	d_licmenu_rank,
	d_licmenu_level,
	d_licmenu_level_set,

	d_check_password,

	d_gotostation,
	d_gotostation_select,
	
	d_trucker_bizz,
	d_trucker_invite,

	d_treasure,
	d_treasure_select,
	d_radial_pay,

	d_gotoatm,
	d_gotoatm_select,
	d_gotoatm_bank,

	d_gotohint,

	d_gotobiz,
	d_gotobiz_select,
	d_gotobiz_setname,
	d_gotobiz_mafia,
	d_gotobiz_money,
	d_change_price,

	d_allfamily,
	d_allfamily_select,
	d_allfamily_creator,
	d_allfamily_name,
	d_allfamily_ticket,
	d_fam_graf_font,
	d_map_tp_confirm,
	d_fraction_menu,
	d_knockout,
	d_allfamily_cars,
	
	d_set_vehicle_plates,
	d_plates_change_price,
	d_sell_license_plates,

	d_fixcar_last,

	d_gotohouse,
	d_gotohouse_select,
	d_gotohouse_money,
	d_gotohouse_class,

	d_gotocellar,
	d_gotocellar_select,

	d_unit,
	d_edit_unit,
	d_editname_unit,
	d_makeleader_unit,
	d_create_unit,
	d_invite_box_sub,
	
	d_gym,
	d_hospital,
	d_drop_item,
	
	d_questlist2,
	d_quest_acept2,
	d_questlist3,
    d_quest_acept3,

    d_offamily_selection,
    d_offamily_filter,
    d_ptp,

	d_time_list,
	d_report_list,
	d_report_payday,
	
	d_bizwar,
	d_use_patrons,
	
	d_admins,
	
	d_meeting,
	d_meeting_house,
	d_meeting_bizz,
	
	d_fam_house,
	d_rent_house,
	d_rent_clothes,
	
	d_carshop_menu,
	d_return_carshop,
	
	d_accept_account,
	d_accept_reg,
	d_accept_mail,
	d_accept_info,
	
	d_duty_end,
	d_hi,
	d_kiss,

	d_report_player,
	d_report_player_select,

	d_bonus,
	d_bonus_set,

	d_menu_race,
	d_race_loading,
	d_race_opponent,
	d_race_unopponent,
	d_race_back,
	d_race_money,
	d_player_race,

	d_server_race,
	d_server_race_edit,
	d_server_race_create,

	d_g_auction,
	d_g_auction_sucess,
	d_g_auction_item,
	d_g_auction_item_select,

	d_harea,
	d_harea_select,
	d_harea_pickup,
	d_harea_name,
	d_harea_sound,
	d_harea_sound_set,
	d_harea_message,
	
	d_halloween_list,
	d_halloween_acept,
	d_donate_halloween,
	d_donate_hw,
	d_donate_bilet,
	d_donate_bilet1,
	
	d_kastet,
	
	d_donate_neon,
	d_detail_tune,
	
	d_donate_packets,
	d_donate_pk,
	d_donate_crime,
	
	d_donate_biz,
	d_donate_house,

	d_marea,
	d_marea_select,
	d_marea_virt_1,
	d_marea_int_1,
	d_marea_virt_2,
	d_marea_int_2,
	d_marea_name,
	
	d_transfer_account,

	d_fam_clothes,
	d_family_prise,
	d_ftalons_put,
	d_ftalons_get,
	d_family_warn,
	d_family_noty,
	d_family_noty1,
	d_family_invites,
	d_diplomacy_message,
	d_fam_payday,
	d_fam_payday_sum,
	d_fam_payday_ft,
	d_fam_maxwarn,
	d_famwarn_settings,
	
	d_fraction_invites,
	d_fraction_noty,
	d_fraction_noty1,

	d_take_lic,
	d_take_lic_1,
	d_take_lic_2,
	d_take_lic_3,

	d_radar,

	d_promo,
	d_promo_delete,
	d_promo_create,
	d_promo_create1,
	d_promo_create_cash,
	d_promo_create_donate,
	d_promo_create_roulette,
	d_promo_create_activations,
	d_promo_create_veh,
	d_promo_create_skin,
	d_promo_create_accessories,
	d_promo_create_date,
	d_promo_create_activations1,
	d_promo_create_hours,

	d_promo_code_list,
	d_promo_code_list_day,

	d_sellft_accept,
	d_plates_sell_accept,

	d_setstats,
	d_setstats_money,
	d_setstats_donate,
	d_setstats_donate_bonus,
	d_setstats_bank,
	d_setstats_bank_set,
	d_setstats_vehicle,

	d_a_safe_changepin,
	d_a_safe_guns,
	d_a_safe_drugs_put,
	d_a_safe_drugs_get,
	d_a_safe_money_put,
	d_a_safe_money_get,
	d_a_safe_access,
	d_a_safe,
	d_a_safe_pin,
	d_a_safe_guns_put,
	d_a_safe_guns_get,
	d_a_freeze,

	d_sellcellar,
	d_c_sell_accept,

	d_lognext,
	d_logback,
	d_lognext_message,
	d_logback_message,
	d_logs_message,
	d_message_lognext,
	d_message_logback,
	d_logs_admin,
	d_admin_lognext,
	d_admin_logback,
	d_money_lognext,
	d_money_logback,

	d_fraction_lognext,
	d_fraction_logback,
	d_fractions_lognext,
	d_fractions_logback,
	d_fractions_logs,
	d_offmembers_lognext,
	d_offmembers_logback,

	d_fr_profit_lognext,
	d_fr_profit_logback,

	d_team_lognext,
	d_team_logback,
	d_offteam_lognext,
	d_offteam_logback,

    d_givecar_family,

 	d_family_lognext,
	d_family_logback,
	d_familys_lognext,
	d_familys_logback,
	d_familys_logs,
	d_offamily_lognext,
	d_offamily_logback,

	d_trunkmenu,

	d_buy_seed,
	d_sell_seed,
	d_player_garden,

	d_biz_fixcar,
	d_biz_fixcar1,
	d_biz_model,

	d_player_click,
	d_player_click_stskin,
	d_player_click_car,
	d_player_click_skin,

	d_prise,
	d_prise_select,
	d_prise_sell,
	d_p_sell_accept,
	d_prise_exit,

	d_recorder,
	d_recorder_radio,

    d_remove_millage,
	d_removetuning,
	d_tun_engine_remove,
	d_tun_engine_remove_1,
	d_tun_brake_remove,
	d_tun_brake_remove_1,
	d_tun_stability_remove,
	d_tun_stability_remove_1,

	d_friends,
	d_friends_next,
	d_friends_select,
	d_friends_setname,
	d_friends_add,
	d_blacklist_next,
	d_blacklist_select,
	d_blacklist_setname,
	d_blacklist_add,

	d_wanted,

	d_fwarn_settings,
	d_maxwarn,

	d_mafia_dorm,
	d_mafia_dorm_change,
	d_mafia_dorm_change_limit,
	d_mafia_dorm_change_guns,
	d_mafia_dorm_change_patrons,

	d_mafia_buyer,
	d_mafia_buyer_set,
	d_leader_buyer,

	d_mafia_plant,
	d_plant_price,
	d_plant_order,
	d_plant_order_price,

	d_makeleader,
	d_templeader,

	d_ahelp,

	d_voice_settings,
	d_voice_mute,
	d_voice_unmute,
	d_voice_volumetoplayer,
	d_voice_volume,

	d_armory,

	d_lottery,

	d_casino_hoax,

	d_skinrank,
	d_skinrank_all,
	d_skinrank_set,
	d_skin_invite,

	d_bank_progress,
	d_bank_robbery,

	d_tr_menu,
	d_tr_map,
	d_tr_fraction,
	d_tr_guns,
	d_tr_guns_set,
	d_tr_skin,
	d_tr_skin_1,
	d_tr_skin_2,
	d_tr_health,
	d_tr_spawn,

	d_plates,
	d_plates_select,
	d_plates_sell,
	d_plate_sell_accept,
	d_plates_use,
	d_plates_drop,

	d_contract,
	d_contract_select,
	d_contract_enter,

	d_houses_buy,
	d_houses_buyer,
	d_houses_unactive,
	d_houses_sell,

	d_business_buy,
	d_business_buyer,
	d_business_unactive,
	d_business_sell,
	
	d_auction_info,
	d_houses_auction,
	d_business_auction,

	d_sim_buy,
	d_sim_buyer,
	d_sim_unactive,
	d_sim_sell,

	d_sim_auction_list,
	d_sim_auction,
	d_sim_auction_price,
	d_sim_auction_activated,
	d_sim_auction_info,

	d_debtors_mayor,
	d_debtors_house_select,
	d_debtors_business_select,
	d_debtors_cellar_select,

	d_charity,

	d_pantera,
	d_pantera_strobs,
	d_pantera_strobs_buy,
	d_pantera_alarm,
	d_pantera_alarm_buy,
	d_pantera_engine,
	d_pantera_engine_buy,
	d_pantera_armour,
	d_pantera_armour_buy,
	d_pantera_radar,
	d_pantera_gps,
	d_pantera_launch,
	d_pantera_audio,

	d_mp,
	d_mp_hp,
	d_mp_arm,
	d_mp_car,
	d_mp_gun,
	d_mp_pickup,
	d_mp_pickup_delete,
	d_mp_teleport,
	d_mp_teleport_virt,
	d_mp_teleport_int,
	d_mp_settings,
	d_mp_settings_hp,
	d_mp_settings_arm,
	d_mp_settings_min_lvl,
	d_mp_settings_max_lvl,
	d_mp_settings_max_players,
	d_mp_team,
	d_mp_team_set,
	d_mp_team_skin,
	d_mp_team_skin2,
	d_mp_leader,
	d_mp_leader_set,

	d_areport,
	d_areport_select,
	d_sp_areport,
	
	d_roulette,
	
	d_sp_kick,
	d_sp_ban,
	d_sp_warn,

	d_apanel,
	d_apanel_back,
	d_admin_settings,
	d_admin_server,
	d_apanel_hacked,
	d_apanel_hacked_set,
	d_apanel_treasure,
	
	d_admin_punish,
	d_punish_kick,
	d_punish_kick_edit,
	d_punish_kick_edit1,
	d_mute,
	d_punish_mute,
	d_punish_mute_edit,
	d_punish_mute_edit1,
	d_punish_mute_edit2,
	d_jail,
	d_punish_jail,
	d_punish_jail_edit,
	d_punish_jail_edit1,
	d_punish_jail_edit2,
	d_punish_warn,
	d_punish_warn_edit,
	d_punish_warn_edit1,
	d_punish_ban,
	d_punish_ban_edit,
	d_punish_ban_edit1,
	d_punish_ban_edit2,

	d_fishing_go,
	d_fishing_go_1,

    d_stone_2,
	d_lstatus,

	d_binder,
	d_binder_add,
	d_binder_add_set,
	d_binder_settings,
	d_binder_settings_set,

    d_debt_message,
    d_debt_message_set,

	d_rm_info,
    d_return_money,
    d_return_money_set,

    d_anticheat,
    
    d_fstyle,
    d_fstyle_clear,
    
    d_mm_change_promo,
    d_report_help,
    d_report_vig,
    d_spawn_report,

    d_joblist,
    d_laborlist,

    d_thief_quest,
    d_job_delivery,

	d_donate_1,
    d_donate_cars,
    d_donate_cars_2,
    d_donate_accs,
    d_donate_accs_select,
    d_donate_epass,
    d_donate_talon,
    d_team_centr,
    d_donate_number,
    d_donate_number1,
    d_donate_admin,
    d_donate_droul_1,

    d_house_object_buy,
	d_house_object_buy1,
	d_adm_house_object,
	d_adm_house_object_set,
	d_hmenu_object_select,

    d_admin_cars,
    d_admin_cars1,
    d_admin_cars2,

	d_tir,
	d_tir_gun,
	
	d_coin,
	d_coin_bet,
	d_coin_accept,

	d_strip_club,

	d_bus_admin,
	d_bus_admin_1,
	d_bus_admin_name,
	d_bus_admin_price,
	d_bus_admin_route,
	d_bus_admin_route_1,

	d_jackcar_quest,

	f_fool_bet,
	d_bj_bet,
	d_bj_exit,

	d_maze_quest,
	d_farmer_quest,
	
	d_submarine,
	d_airdrop,

	d_pod_elevator,
	d_gotopadik,
	d_gotopadik_select,
	
	d_advertise,
	d_advertise_sell,
	d_advertise_hmenu,
	d_hmenu_sell_advertise,
	d_advertise_hmenu_price,
	d_bpanel_advertise_sell,
	d_advertise_bpanel_price,
	d_advertise_sell_car,
	d_advertise_sell_car1,
	d_fraction_invite
} ;

#define MAX_COLLECTOR_DROP 5
new Text3D: collector_text [ MAX_COLLECTOR_DROP ] ;
new collector_box [ MAX_COLLECTOR_DROP ] ;

/*

	подъезды

*/

#define MAX_PODEZD 150
enum _podezd
{
 	p_id,
 	Float: p_pos [ 4 ],
 	p_pick,
 	p_icon,
 	Text3D: p_text,
 	p_int,
 	
 	p_parking,
	Float: p_v_pos [ 4 ]
} ;
new podezd_info [ MAX_PODEZD ] [ _podezd ] ;
new podezd_count ;

/*

	other

*/

new bool: have_box [ MAX_PLAYERS ] ;
new box_submarine [ MAX_PLAYERS ] ;

new remove_timer [ MAX_PLAYERS char ] ;

new player_count_minute [ MAX_PLAYERS char ],
	player_count_second [ MAX_PLAYERS char ],
	wanted_time [ MAX_PLAYERS ],
	hunger_time [ MAX_PLAYERS ] ;

/*



*/


#define 		job_none			0

#define 		job_bus				1
#define 		job_taxi			2
#define 		job_mechanic		3
#define 		job_trucker			4
#define 		job_delivery		5
#define 		job_fuel_delivery	6
#define         job_pilot           7
#define         job_incass       	8
#define 		job_truck_boat  	9
#define 		job_truck_vert  	10


#define 		job_miner			50
#define 		job_factory			51
#define 		job_sawmil			52
#define 		job_forklift		53
#define 		job_porter			54
#define 		job_eat_delivery	55
#define         job_prison_factory  56

/*

	miner

*/

new player_miner_cp [ MAX_PLAYERS char ],
	bool:mining_ex [ MAX_PLAYERS ] = { false, ... } ;

new bool: job_showed [ MAX_PLAYERS ] ;
new job_timer [ MAX_PLAYERS ] ;
new job_ac_tick [ MAX_PLAYERS ] ;

/*

	sawmil

*/

new tree_object [ 17 ],
	tree_object_crown [ 17 ],
	tree_pick [ 17 ],
	tree_count = 0,
	tree_process [ MAX_PLAYERS ] = { 0, ... },
	tree_id [ MAX_PLAYERS ] = { 0, ... },
	bool:tree_status [ MAX_PLAYERS ] = { false, ... } ;

/*
			Player Data
*/

#define MAX_EMPLOYMENT 10
#define MAX_PRISE_SLOT 40

enum _pinfo
{
	id,
	name [ MAX_PLAYER_NAME ],
	main_timer,
	level,
	exp,
	age,
	money,
	skin,
	custom_skin [ 2 ],
	save_skin,
	org_skin,
	org_date,
	temp_skin [ 5 ],
	google_auth [ 18 ],
	google_auth_status,
	money_case,
	donate,
	donate_bonus,

	referal [ 32 ],
	referal_id,
	
	mail [ 32 ],
	mail_auth,
	
	finger [ 100 ],
	finger_status,

	gender,
	mute,
	house,
	business, business_rang,
	member,	rank, leader,
	wanted,	jailed, jail, bail,
	number, phone_balance,
	job, timejob, salary,
	gun_skills [ 7 ],
	radio,
	rent_house,
	hospital,
	wanted_result,

	drive_lic,
	boat_lic,
	fly_lic,
	gun_lic,

	drive_day,
	boat_day,
	fly_day,
	gun_day,

	drive_hour,
	boat_hour,
	fly_hour,
	gun_hour,

	drive_reason [ 16 ],
	boat_reason [ 16 ],
	fly_reason [ 16 ],
	gun_reason [ 16 ],

	truck_skill, taxi_skill, mechanic_skill, bus_skill, jackcar_skill,
	hunger, hunger_immune, hunger_immune_time,

	vk_id [ 2 ],
	settings [ 6 ],
	inter_settings [ 8 ],
	enhancement [ 4 ],

	vip,
	vip_day,

	walkstyle,
	textstyle,

	hour_played,
	week_played,
	played_time,
	tax,

	family,
	family_rang,
	Text3D:family_text,
	family_ticket,
	vote,

	f_warning,
	fam_warning,

	spawnchange,

	max_biz,
	max_house,
	max_veh,
	max_veh_timeing,
	
	auction_type,
	auction_id,
	
	p_veh_count,

	promo_used,
	donate_race,

	promo_text [ MAX_PLAYER_NAME ],
	promo_hours, promo_type, promo_p_id,

	team,

	promocode_money,
	promocode_money_cof,
	f_mute,
	fam_mute,

	cellar,

	newbie_job_skill [ 4 ],

	damage_info,
	kolokol,

	stats [ 3 ],
	u_style [ 3 ],

	warblock,
	famblock,

	model_phone,
	sound_sms,
	sound_call,

 	mask_status,
	password_status,
	spawn_status,
	family_invite,
	freeze,
	radial,


	subleader,

	time_hour,
	time_played,
	time_prise,

	hotel,
	hotel_id,

	p_disease [ 3 ],
    p_wrong_virus [ 2 ],
    p_diagnosis,
    p_medical_exp,
    p_healing,
    p_healingTime,
    p_vitaminsTime,
    p_mc_date,

    law_obedience,

    bool: boombox,
    boombox_date,

    online_player [ 2 ],
    online_player_afk [ 2 ],

    masked,

    b_worker,

	robbery_coldown,
	robbery_stop,
	robbery_money,
	robbery_ft,
	robbery_business,

	multiplication,
	multiplication_time,

	leader_status,
	blocked_leader,
	blocked_adm,

	b_rating,
	d_rating,

	head_value,

	vote_status,

	charity,

	week_advert,

	family_quest,
	family_quest_progress,

	checker_taxi,
	deer,

	fishing_rod,
	fishing_bait,
	fishing_kg,
	fishing_hour_kg,
	fishing_cooldown,
	
    m_capture_kills,
    m_captures,

	capture_status,
	capture_kills,
	capture_death,
	Float: capture_damage,

	bizwar_status,
	bizwar_kills,
	bizwar_death,
	Float: bizwar_damage,

	training_status,
	training_kills,
	training_death,
	Float: training_damage,

	family_status,
	family_kills,
	family_death,
	Float: family_damage,

	team_status,
	team_kills,
	team_death,
	Float: team_damage,

	atm_good,
	urgent_cooldown,
	thief_cooldown,

	treasure_card,

	gettime_hour_cooldown,
	gettime_cooldown,
	gettime_week_cooldown,
	gettime_month_cooldown,

	farmer_quest_id,

	seed_sell [ 3 ],
	p_seed [ 3 ],

	j_rating,
	incass_invite,

	voice,
	voice_mute,
	chat_status,

	Float: exit_pos [ 3 ],
	exit_int,
	exit_world,
	exit_type,
	exit_time,
	exit_inc_id,
	
	prise_slot [ MAX_PRISE_SLOT ],
	prise_slot_count [ MAX_PRISE_SLOT ],
	prise_slot_date [ MAX_PRISE_SLOT ],
	prise_slot_id [ MAX_PRISE_SLOT ],

	ticket_c,
	p_warn,
	
	bool: crime_plus,
	crime_plus_date,
	tp_player_car,

	sale_type,
    sale_id,
    sale_percent,
    
    perks,
    perk_lvl [ 17 ],
    
    fam_captured,
    fam_graffity,
    
    case_id,
    armour_id,
    
    emp_status [ MAX_EMPLOYMENT ],
    emp_progress [ MAX_EMPLOYMENT ],
    
	plates_count,
	plates_max_count,
    
    start_quest_id,
    hud_id
} ;
new p_info [ MAX_PLAYERS ] [ _pinfo ] ;

new viruses_name [ 5 ] [ 6 ] = { "VR1", "VR2", "VR3", "VR4", "VR5" } ;
new viruses_stage_health [ 3 ] = { 5, 8, 10 } ;

new zakaz_taxi = 0, zakaz_mech = 0, zakaz_player [ MAX_PLAYERS ], zakaz_bus [ MAX_PLAYERS ] ;

new opev_vehicleid [ MAX_PLAYERS ],
		bool: used_enter [ MAX_PLAYERS ] ;

new is_fraction_duty [ MAX_PLAYERS char ] ;
new is_gps_used [ MAX_PLAYERS char ] ;
new is_checkpoint_used [ MAX_PLAYERS char ] ;
new is_control_chat [ MAX_PLAYERS char ] ;
new is_tazered [ MAX_PLAYERS char ] ;
new is_drug_effect [ MAX_PLAYERS char ] ;

new is_adrenaline_effect [ MAX_PLAYERS char ] ;
new is_player_fake_spawn [ MAX_PLAYERS char ] ;
new is_gym_training [ MAX_PLAYERS char ] ;

new is_leave_exam_vehicle [ MAX_PLAYERS char ] ;
new is_leave_quest_vehicle [ MAX_PLAYERS char ] ;

//new Float:vehicle_last_speed [ MAX_PLAYERS ] ;

#define WALK_DEFAULT    0
#define WALK_NORMAL     1
#define WALK_PED        2
#define WALK_GANGSTA    3
#define WALK_GANGSTA2   4
#define WALK_OLD        5
#define WALK_FAT_OLD    6
#define WALK_FAT        7
#define WALK_LADY      	8
#define WALK_LADY2      9
#define WALK_WHORE      10
#define WALK_WHORE2     11
#define WALK_DRUNK     	12
#define WALK_BLIND     	13
new walk_timer [ MAX_PLAYERS ] ;

new enhancement_cost [ 4 ] = { 20000, 50000, 70000, 100000 } ;

new police_gz [ MAX_PLAYERS ] ;

#define MAX_TAKE 20
new bool: null_virt_in_afk [ MAX_PLAYERS ] ;
new Float: last_coord [ MAX_PLAYERS ] [ 4 ] ;
new last_virt [ MAX_PLAYERS ], last_int [ MAX_PLAYERS ] ;

new gunrow, drugsrow = 0 ;

new player_ssf [ MAX_PLAYERS char ] ;
new player_settings [ MAX_PLAYERS char ] ;

new shout_cooldown [ MAX_PLAYERS ] ;
new text_cooldown [ MAX_PLAYERS ] ;
new text_double_message [ MAX_PLAYERS ] [ 144 ] ;
new cmd_cooldown [ MAX_PLAYERS ] ;
new globalchat_cooldown [ MAX_PLAYERS ] ;

new is_player_in_boat [ MAX_PLAYERS ] ;

#define MAX_DIST 7
new aim_warnings [ MAX_PLAYERS ] ;

new bagage_cooldown [ MAX_PLAYERS ] ;
new heal_cooldown [ MAX_PLAYERS ] ;
new heal_id [ MAX_PLAYERS ] ;
new heal_price [ MAX_PLAYERS ] ;

new sms_cooldown [ MAX_PLAYERS ] ;

new report_count = 0 ;

new report_cooldown [ MAX_PLAYERS ], report_tp [ MAX_PLAYERS ],
	report_id [ MAX_PLAYERS ],
	report_ans [ MAX_PLAYERS ], sp_timer [ MAX_PLAYERS ] ;

new kickout_cooldown [ MAX_PLAYERS ],
	demote_cooldown [ MAX_PLAYERS ] ;

new call_police [ MAX_PLAYERS char ] ;
new call_medic [ MAX_PLAYERS char ] ;
new call_taxi [ MAX_PLAYERS char ] ;
new call_mechanic [ MAX_PLAYERS char ] ;

new gun_skill_up [ MAX_PLAYERS char ] ;

/*

	Альтернативные массивы

*/

new tazer_time [ MAX_PLAYERS ] ;

new player_cuff [ MAX_PLAYERS ],
	player_tie [ MAX_PLAYERS ],
	target_cuff [ MAX_PLAYERS ],
	target_tie [ MAX_PLAYERS ] ;

stock clear_stoped_params ( playerid, targetid )
{
    player_cuff [ playerid ] =
	player_tie [ playerid ] =
	target_cuff [ targetid ] =
	target_tie [ targetid ] = INVALID_PLAYER_ID ;
	return 1 ;
}

#define time_sell_null 		30
#define time_sell_sentence 	45

new seller_id [ MAX_PLAYERS ],
	buyer_id [ MAX_PLAYERS ],
	sell_price [ MAX_PLAYERS ],
	sell_item [ MAX_PLAYERS ],
	sell_type [ MAX_PLAYERS ],
	sell_time [ MAX_PLAYERS char ],
	cooldown_sentence [ MAX_PLAYERS ] ;

stock clear_sell_params ( playerid, targetid )
{
	seller_id [ playerid ] =
	buyer_id [ playerid ] =

	seller_id [ targetid ] =
	buyer_id [ targetid ] = INVALID_PLAYER_ID ;

   	sell_time { playerid } =
   	sell_time { targetid } = 0 ;

   	sell_type [ playerid ] =
   	sell_item [ playerid ] =
    sell_price [ playerid ] =

   	sell_type [ targetid ] =
  	sell_item [ targetid ] =
	sell_price [ targetid ] = -1 ;
	return 1 ;
}

stock clear_allsell_params ( playerid )
{
	seller_id [ playerid ] =
   	buyer_id [ playerid ] = INVALID_PLAYER_ID ;

   	sell_time { playerid } = 0 ;

    sell_type [ playerid ] =
   	sell_item [ playerid ] =
    sell_price [ playerid ] = -1 ;
	return 1 ;
}

new bool: player_android_id [ MAX_PLAYERS ] ;
new bool: player_rp_name [ MAX_PLAYERS ] ;
new player_name_tick [ MAX_PLAYERS ] ;
new bool: player_first_entrance [ MAX_PLAYERS ] ;
new bool: player_need_checked_pass [ MAX_PLAYERS ] ;
new bool: eplayer_use [ MAX_PLAYERS ] ;

/*


*/

new is_fraction_cover [ MAX_PLAYERS char ] ;
new is_fraction_cover_rank [ MAX_PLAYERS char ] ;
new is_fraction_cover_name [ MAX_PLAYERS ] [ MAX_PLAYER_NAME ] ;
new is_fraction_cover_real_name [ MAX_PLAYERS ] [ MAX_PLAYER_NAME ] ;
new is_fraction_cover_skin [ MAX_PLAYERS ] ;

new cover_fraction [ MAX_PLAYERS ], cover_rank [ MAX_PLAYERS ], cover_name [ MAX_PLAYERS ] [ MAX_PLAYER_NAME ], cover_skin [ MAX_PLAYERS ] ;

new server_sale_type, server_sale_id, server_sale_percent ;
new bool: pay_day = false ;
new bool: checkin_time_second = false ;

new player_payday_5 [ MAX_PLAYERS char ] ;
new player_payday_3 [ MAX_PLAYERS char ] ;

new big_ears [ MAX_PLAYERS char ] ;

enum _reginfo
{
	reg_id,
	reg_email [ 32 ],
	reg_referal [ MAX_PLAYER_NAME ],
	reg_gender,
	reg_national,
	reg_race,
	reg_password [ 24 ],
	reg_skin,
	reg_age,
	reg_referal_id,
	reg_remember
}
new reg_info [ MAX_PLAYERS ] [ _reginfo ] ;

new race_name_str [ 3 ] [ 12 ] =
{
	"Негроид",
	"Европеоид",
	"Монголоид"
} ;

new ac_info [ MAX_PLAYERS ] [ 32 ] ;
new ac_date [ MAX_PLAYERS ] ;

enum _ptinfo
{
	bool: p_logged,
	p_dialog,
	dialog_timer,
	login_timer,
	p_ip [ 16 ],
	p_reg_ip [ 16 ],
	bool: owner_account,

	Float:p_pos [ 4 ],
	p_data [ 2 ],
	p_tp_immune_time,
	p_gun_immune_time,
	p_tp_ac_timer,
	p_ab_warnings,

	p_gun_slot [ 13 ],
	p_gun_ammo [ 13 ],
	p_gun_shots,
	p_gun_accuracy,

	p_shot_time,
	p_shot_warnings,
	p_update,

	Float: p_health,
	Float: p_armour,

	v_key,

	bool: phone_toggled,
	bool: phone_caller,
	phone_id,
	bool: caller,

	phone_audition,

	bool: p_animation,

	pBusRoute,
	pBusPos,
	pBusPrice,
	Text3D: pBusText,
	pBusSpawnTimer,
	Float: pBusDemage,

	pTaxiPrice,
	pTaxiTurn [ 2 ],
	bool: pTaxiGoing,
	Float: pTaxiStart,
	pTaxiPass,

	Float:real_pos [ 3 ],

	Float:old_pos [ 3 ],
	last_unoccup_tick,
	last_alt,

	ac_warnings,
	ac_reset,

	advert_count,
	cop_break,
	cop_area,

	taxi_assement,

	time_reward,
	taxi_reward,
	time_job,

	pickup_id,
	graffity,

	radar_time,

    np_zz_timer,
	hunger_timer,
	g_timer,

	last_gun_damage,
	last_time_damage,
	last_time_damage_spawn,
	last_time_give_damage,

	Float:g_amount [ 4 ],
	g_weapon [ 4 ],
	Float:t_amount [ 4 ],
	t_weapon [ 4 ],

	give_damage_box [ 4 ],
	give_damage_box_type [ 4 ],
	take_damage_box [ 4 ],
	take_damage_box_type [ 4 ],

	take_position [ MAX_TAKE ],

	t_robbery,

	tr_enter,
	tr_team,

	c_time,
	c_gangzone,
	c_vehicle,
	c_pos_toggled,
	c_pos_toggled_thief,

	old_fuel,
	old_health,
	old_millage,

	tune_pos [ 2 ],

    sale_info,
    
    send_crack,
	send_disease,
	send_family,

	p_contact [ 32 ],

	tuning_vehicle,

	component_id [ 13 ],
	car_color [ 2 ],
	paint_jobs,
	total_price,

	perfomance_price [ 3 ],
	pt_engine [ 5 ],
	pt_brake [ 5 ],
	pt_stability [ 5 ],
	pt_step [ 3 ],

	bool: car_audio,

	debt_house,
	debt_business,
	debt_cellar,

	camera_timer,

	player_station,

	pl_veh,
	pl_object,
	Text3D: pl_label,

	pl_quest,
	test_drive,

	mp_team,

	launch_percent,

	Fishing_TimerID,
	bool: fishing_rod,

	creditor_id,
	credit_card,
	credit_sum,
	credit_day,
	credit_pledge,
	credit_pledge_type,
	credit_pay,

	shooting_timer,
	shooting_time,
	shooting_target_id [ 8 ],
	shooting_target_destroy [ 8 ],

	knock_anim [ 2 ],
	knock_anim_time [ 2 ],

	target_actor_id,

	gym_shell,
	gym_time,
	gym_click,

	treasure_open,
	shovel_count,

	lic_status,
	lic_hour,
	lic_reason [ 16 ],
	target_lic,
	lic_type,
	
	truck_special,
	truck_time,
	truck_price,

	ci_time [ 4 ],
	ci_type [ 4 ],
	ci_send [ 4 ],
	
	slot_cooldown [ 40 ],
	slot_limit [ 40 ],
	
	bool: veh_limit,
	bool: p_carlock,
	bool: p_bagage,
	
	p_damage_up,
	p_damage_miss,
 p_stone [ 6 ]
} ;
new p_t_info [ MAX_PLAYERS ] [ _ptinfo ] ;

new p_t_info_clear_slot [ 40 ] = { 0, ... } ;

new PlayerText: gd_td [ MAX_PLAYERS ] [ 4 ] ;
new PlayerText: td_td [ MAX_PLAYERS ] [ 4 ] ;

new give_damage_box_name [ MAX_PLAYERS ] [ 4 ] [ MAX_PLAYER_NAME ] ;
new take_damage_box_name [ MAX_PLAYERS ] [ 4 ] [ MAX_PLAYER_NAME ] ;

enum _c_info
{
	c_id,
	c_player
} ;
new c_info [ MAX_PLAYERS ] [ _c_info ] ;

#define max_card 20
enum _cards
{
	card_owner_id,
	card_owner [ MAX_PLAYER_NAME ],
	card_price,
	card_number,
	card_sell
} ;
new card_info [ max_card ] [ _cards ] ;

new card_count = 0 ;

#define max_houses 20
enum _houses
{
	houses_owner_id,
	houses_owner [ MAX_PLAYER_NAME ],
	houses_price,
	houses_number,
	houses_sell
} ;
new houses_info [ max_houses ] [ _houses ] ;

new houses_count = 0 ;

#define max_business 20
enum _business
{
	business_owner_id,
	business_owner [ MAX_PLAYER_NAME ],
	business_price,
	business_number,
	business_sell
} ;
new business_info [ max_business ] [ _business ] ;

new business_count = 0 ;
// ------------------ [ Боксёрский чемпионат ] --------------------------
enum _boxing
{
	rating,
	prizes,
	names [ MAX_PLAYER_NAME ]
} ;
new boxing_champion [ 10 ] [ _boxing ] ;

new boxing_opponent [ MAX_PLAYERS ] ;
// ----------------------------- [ Дуэли ] --------------------------
enum _duels
{
	rating,
	prizes,
	names [ MAX_PLAYER_NAME ]
} ;
new duels_champion [ 10 ] [ _duels ] ;

enum _p_duels
{
	duel_money,
	duel_map,
	Float: duel_hp,
	duel_player,
	duel_gun [ 3 ],
	duel_weapon,
	bool: duel_create,
	bool: duel_on,

	duel_password,
	duel_max_players,
	duel_player_lobby,
	duel_in_lobby
}
new player_duel [ MAX_PLAYERS ] [ _p_duels ] ;

#define MAX_LOBBY 10
new Iterator:duels_created<MAX_LOBBY-1>;

new duel_opponent [ MAX_PLAYERS ] ;

new duel_guns [ MAX_PLAYERS ] [ 12 ] [ 2 ] ;

stock ClearPVars_Duel ( playerid )
{
    player_duel [ playerid ] [ duel_player ] =
    player_duel [ playerid ] [ duel_in_lobby ] = INVALID_PLAYER_ID ;

    player_duel [ playerid ] [ duel_max_players ] =
    player_duel [ playerid ] [ duel_player_lobby ] =
    player_duel [ playerid ] [ duel_money ] =
    player_duel [ playerid ] [ duel_map ] =
    player_duel [ playerid ] [ duel_gun ] [ 0 ] =
    player_duel [ playerid ] [ duel_gun ] [ 1 ] =
    player_duel [ playerid ] [ duel_gun ] [ 2 ] =
    player_duel [ playerid ] [ duel_weapon ] = 0 ;

    player_duel [ playerid ] [ duel_create ] =
	player_duel [ playerid ] [ duel_on ] = false ;
	return 1 ;
}
// ------------------------------------------------------------------------

enum _charity
{
	rating,
	names [ MAX_PLAYER_NAME ]
} ;
new charity_info [ 10 ] [ _charity ] ;

new used_area [ MAX_PLAYERS ] ;
new carshot_cheat_count [ MAX_PLAYERS char ] ;

new Float:last_speed [ MAX_PLAYERS ] ;

new opev_opsc_time_differ [ MAX_PLAYERS ] ;
new eev_called [ MAX_PLAYERS char ] ;

new cp_master_warning [ MAX_PLAYERS char ] ;

new player_loaded [ MAX_PLAYERS char ] ;
new anim_loaded [ MAX_PLAYERS char ] ;

new gotome_player [ MAX_PLAYERS ],
	police_gotome [ MAX_PLAYERS ],
	Float: cuff_x [ MAX_PLAYERS ], Float: cuff_y [ MAX_PLAYERS ], Float: cuff_z [ MAX_PLAYERS ] ;

new session_time [ MAX_PLAYERS ] ;
new pl_afk_time [ MAX_PLAYERS ] ;
new bool: check_today_time [ MAX_PLAYERS ] ;
new bool: check_day_report [ MAX_PLAYERS ] ;

new exv_called [ MAX_PLAYERS char ] ;

new player_vehicle [ MAX_PLAYERS ] ;
new player_last_car [ MAX_PLAYERS ] ;

new change_name [ MAX_PLAYERS ] [ MAX_PLAYER_NAME ] ;

new vk_checking [ MAX_PLAYERS char ],
	google_checking [ MAX_PLAYERS char ] ;


// Эфир новостников

new is_ether [ MAX_PLAYERS char ] ;
new is_ether_calling [ MAX_PLAYERS char ] ;

/*

		Cellar system

*/
new cellar_count ;
#define MAX_CELLAR	250
enum _cellar_info
{
	cl_id,
	cl_owner,
	cl_owner_name [ MAX_PLAYER_NAME ],
	cl_price,
	Float:cl_pos [ 4 ],
	cl_pickup,
	cl_area,
	cl_exit_pickup,
	cl_closed,

	cl_safe_data [ 2 ],
	cl_safe_guns [ 6 ],
	cl_seed_time,
	cl_seed,
	cl_seed_result,

	cl_improve [ 4 ],

	Text3D: cl_label,

	cl_sell_status,
	cl_meeting,
	
	cl_upgrade_craft
} ;

new cellar_info [ MAX_CELLAR ] [ _cellar_info ] ;

new cl_improve_price [ 4 ] = { 10000, 12500, 15000, 20000 } ;
new cl_improve_name [ 4 ] [ 24 ] = { "Укрытие", "Склад", "Стол для сборки оружия", "Гидропонная ферма" } ;

/*

	Hotel system

*/
#define MAX_HOTEL   300

new hotel_count ;

enum _hotinfo
{
	h_id,
	h_owner,
	h_owner_name [ MAX_PLAYER_NAME ],
	h_desc_id,
	h_int,
	h_vw,
	Float:h_pos [ 4 ],
	Float:h_v_pos [ 4 ],
	h_pickup,
	h_closed,
	h_days,
	h_biz,

	virtual_world [ 3 ]
} ;

new hotel_info [ MAX_HOTEL ] [ _hotinfo ] ;

/*

		House system

*/
#define MAX_WAREHOUSE_SLOT  20
#define MAX_TP_AREAS 		400
#define MAX_H_AREAS  		400
#define MAX_HOUSES			2500
#define MAX_BUSINESS 		200
#define MAX_AREAS			2500
#define MAX_FAMILY   		1000
#define MAX_PLANT_IN_GARDEN 42

new teleport_tick [ MAX_PLAYERS ] ;
new Float: teleport_pos [ MAX_PLAYERS ] [ 3 ] ;

new house_first_garage = -1 ;
new house_count ;

enum _hinfo
{
	h_id,
	h_owner,
	h_owner_name [ MAX_PLAYER_NAME ],
	h_price,
	h_int,
	h_vw,
	Float:h_pos [ 4 ],
	Float:h_v_pos [ 4 ],
	h_pickup,
	h_exit_pickup,
	h_icon_id,
	h_closed,
	h_rent_status,
	h_rent_price,
	h_renters,
	h_improve [ 8 ],
	h_cellar,
	h_safe_code,
	h_safe_data [ 2 ],
	h_safe_guns [ 6 ],
	h_prods,
	h_seed_time,
	h_seed,
	h_seed_result,
	h_meeting,

	Text3D:h_garage_text,
	h_garage_pickup,
	h_garage_area,
	h_garage,

	h_radio_status,
	h_radio_url [ 128 ],
	h_days,

	h_heal,

	Text3D: h_safe,
	Text3D: h_fridge,
	h_safe_object,
	h_fridge_object,

	h_price_ticket,
	
	h_auction_status,
	h_auction_date,
	h_auction_bet,
	h_auction_player,

	h_sell_status,
	h_zz_area,
	h_zz_status,

	h_freeze,
	h_freeze_day,
	h_freeze_date,

	h_garden,
	h_garden_pickup,
	Text3D: h_garden_label,
	Float: h_garden_position [ 4 ],

	h_garden_time [ MAX_PLANT_IN_GARDEN ],
	h_garden_result [ MAX_PLANT_IN_GARDEN ],
	h_garden_object [ MAX_PLANT_IN_GARDEN ],
	Text3D: h_garden_text [ MAX_PLANT_IN_GARDEN ],
	h_garden_seed [ MAX_PLANT_IN_GARDEN ],

	Text3D: h_auction_text,
	h_podezd,
	
	h_upgrade_craft,

	h_slot [ MAX_WAREHOUSE_SLOT ],
	h_slot_count [ MAX_WAREHOUSE_SLOT ],
	h_slot_date [ MAX_WAREHOUSE_SLOT ],
	h_slot_id [ MAX_WAREHOUSE_SLOT ],
	bool: h_safe_load
} ;
new h_info [ MAX_HOUSES ] [ _hinfo ] ;

#define max_class 4
new house_classes [ max_class ] [ 10 ] =
{
	"Эконом",
	"Комфорт",
	"Бизнес",
	"Особняк"
} ;

#define improve_audio 			0
#define improve_doors 			1
#define improve_freeze 			2
#define improve_wardrobe 		3
#define improve_safe 			4
#define improve_sleeping	 	5
#define improve_subsidies	 	6
#define improve_cellar 			7

new Iterator:player_houses[MAX_PLAYERS]<MAX_HOUSES-1>;
new Iterator:houses_players[MAX_HOUSES]<MAX_PLAYERS-1>;
new Iterator:house_vehicles[MAX_HOUSES]<MAX_VEHICLES-1>;
new bool: house_cars [ MAX_HOUSES ] = { false, ... } ;
new bool: finded_house_cars [ MAX_HOUSES ] = { false, ... } ;

#define model_house_car 22
new house_car_model [ model_house_car ] =
{
	400,
	405,
	410,
	436,
	444,
	451,
	460,
	461,
	463,
	464,
	466,
	468,
	494,
	495,
	502,
	503,
	522,
	541,
	556,
	557,
	579,
	487
} ;

new h_improve_price [ 8 ] = { 10000, 12500, 15000, 20000, 23000, 25000, 27500, 30000 } ;
new h_improve_name [ 8 ] [ 40 ] = { "Аудио система", "Автоматические двери", "Холодильник", "Гардероб", "Сейф", "Спальные места", "Субсидии для снижения кварт. платы", "Оборудование подвала" } ;

/*

	ONFOOT AREA

*/

enum
{
	area_type_antidm = 1,
	area_type_job_factory,
	area_type_factory_table,
	area_type_family_dorm,
	area_type_dorm,
	area_type_army_mats,
	area_type_bus_station,
	area_type_farm_unload,
	area_type_mineral,
	area_type_bank_robbery,
	area_type_businesses_gas,
	area_type_businesses_trucker,
	area_type_businesses_food,
	area_type_treasure,
	area_type_treasure_card,
	area_type_trash,
	area_type_atm,
	area_type_boombox,
	area_type_spikes,
	area_type_graffity,
	area_type_fam_graffity,
	area_type_fishing,

	area_type_graffity_spray,
	area_type_hay,
	area_type_hay_loader,
	area_type_hay_unloader,
	area_type_meat_loader,
	area_type_apple_in_tree,
	area_type_apple_in_tree_vehicle,
	area_type_turtle,
	area_type_unturtle,
	area_type_pearle,
	area_type_sellstatus,
	area_type_submarine,
	area_type_airdrop,
	area_type_family_airdrop,
	area_type_family_dealer,
	area_type_family_dealer1,
	area_type_family_airdrop1,
	
	area_type_car_market,
	area_type_quest_actor,
	area_type_barriers,
	area_type_doors,
	area_type_coin,
	area_type_eventpass,
	area_type_medic,
	area_type_tuning,
	area_type_hospital,
	area_type_dice,
	area_type_kamikaze,
	area_type_binary,
	area_type_roulette,
	area_type_cards,
	area_type_wheels,
	area_type_jackpot,
	
	area_type_safe,
	area_type_freeze,
	area_type_cellar,
	area_type_cellar_table,
	area_type_forest,
	
	area_type_gym_bike,
    area_type_gym_thread,
    area_type_gym_bar,
    area_type_gym_dumbbells,
    
    area_type_market,
    area_type_incass,
    area_type_thief,
    
    area_type_santa,
    area_type_snegurochka,
    area_type_lottery_year,

/*

	VEHICLE AREA

*/

    area_type_load_trucker,
    area_type_unload_factory,
    area_type_unload_port,
    area_type_loading_free,
    area_type_unload_mineral,

	area_type_noparking,
	area_type_priton_unload,
	area_type_dorm_unload,
	area_type_radar,
	area_type_housegarage,
	area_type_cellargarage,
	area_type_garage_exit,
	
	area_type_prison,
	area_type_prison_electric
} ;

enum _areas
{
	a_id,
	a_type,
	a_item
} ;
new area_info [ MAX_AREAS ] [ _areas ] ;

new area_tp_amount ;

enum _areas_tp
{
	a_id,
	a_pick,
	a_area [ 2 ],
	a_type,

	Float:a_pos [ 4 ],
	Float:a_to_pos [ 4 ],

	a_virt_world [ 2 ],
	a_interior [ 2 ],

	a_name [ 32 ],

	a_text_3d [ 128 ],
	Text3D: a_text,
	a_3d_valid
} ;
new area_tp_info [ MAX_TP_AREAS ] [ _areas_tp ] ;

new h_area_amount ;

enum _h_areas
{
	a_id,
	a_pick,
	a_area [ 2 ],
	a_type,
	Float:a_pos [ 4 ],
	Float:a_to_pos [ 4 ],
	a_virt_world [ 2 ],
	a_interior [ 2 ],
	a_name [ 32 ],
	a_house,
	a_renter,
	a_fraction,
	a_family,
	a_sound,
	a_message [ 16 ]
} ;
new h_area_info [ MAX_H_AREAS ] [ _h_areas ] ;

/*

			business system

*/

#define bizz_type_shop			0
#define bizz_type_gas			1
#define bizz_type_ammo			2
#define bizz_type_tune			3
#define bizz_type_clothes		4
#define bizz_type_carshop		5
#define bizz_type_cafe			6
#define bizz_type_club			7
#define bizz_type_bar			8
#define bizz_type_pharm			9
#define bizz_type_casino		10
#define bizz_type_gym			11
#define bizz_type_rieltore		12
#define bizz_type_hotel			13
#define bizz_type_rentcar		14
#define bizz_type_card   		15
#define bizz_type_fixcar   		16
#define bizz_type_bank   		17
#define bizz_type_fish   		18
#define bizz_type_food          19
#define bizz_type_autoshop      20
#define bizz_type_flyshop      	21
#define bizz_type_boatshop      22
#define bizz_type_trucker       23

#define bizz_type_electric      24
#define bizz_type_lake          25
#define bizz_type_reserve       26

#define bizz_type_boat_up       27
#define bizz_type_boat_rent     28
#define bizz_type_plane_up      29
#define bizz_type_plane_rent    30
#define bizz_type_parking       31

#define bizz_type_drugsfarm     32
#define bizz_type_gunfactory    33

#define max_type 				34
new b_types [ max_type ] [ 24 ] =
{
	"Магазин",
	"Заправочная станция",
	"Магазин оружия",
	"Автостанция",
	"Магазин одежды",
	"Авторынок",
	"Кафе",
	"Клуб",
	"Бар",
	"Аптека",
	"Казино",
	"Спортивный зал",
	"Риэлторское агенство",
	"Отель",
	"Аренда транспорта",
	"СИМ-карты",
	"TowCar",
	"Банк",
	"Охота и рыбалка",
	"Ларек с едой",
	"Автосалон",
	"Аэросалон",
	"Боатсалон",
	"Транспортная компания",
	"Элекстростанция",
	"Рыбацкие угодья",
	"Охотничьи угодья",
	"Улучшение лодок",
	"Аренда лодок",
	"Улучшение вертолётов",
	"Аренда вертолётов",
	"Паркомат",
	"Наркоферма",
	"Оружейный завод"
} ;

new b_count = 0 ;

#define MAX_B_IMPROVE 4

enum _busines
{
	b_id,
	b_owner_inc,
	b_owner_name [ MAX_PLAYER_NAME ],
	b_name [ 32 ],
	b_price,
	b_donate_price,
	b_int,
	Float: b_position [ 4 ],
	b_icon,
	b_close,
	b_money,
	b_product,
	b_product_price,
	b_type,
	b_cost,
	b_fee,
	b_mafia,
	Text3D:b_label,
	b_cash_today,
	b_cash_limit,
	b_visitors,
	b_maxproduct,
	b_improve [ MAX_B_IMPROVE ],
	b_pickup,
	b_meeting,

	Float: b_procurement [ 3 ],
	b_pickup_gas,
	b_area_gas,

	Text3D: b_gas_text,
    b_car_cooldown [ 2 ],

	Float: b_repair [ 4 ],
	b_pickup_repair,
	b_area_repair,
	
	Float: b_vehicle_pos [ 4 ],

	b_status_salary,
	b_salary [ 12 ],

    b_settings [ 8 ],
	b_chat_color [ 8 ],

	b_robbery,
	b_collector,
	b_free_number,

	b_win_prise,
	b_win_car,
	b_car_id,

	b_sound,
	b_radio_status,
	b_radio_url [ 128 ],

	b_sell_status,
	b_zz_area,

	b_freeze,
	b_freeze_day,
	b_freeze_date,
	
	b_auction_status,
	b_auction_date,
	b_auction_bet,
	b_auction_player,

    b_rating,
    b_tr_proposal,
    b_tr_prop_price,
    b_tr_prop_cd,
    
	b_car_marker,
	b_max_car,
	b_incass
} ;

new b_info [ MAX_BUSINESS ] [ _busines ] ;
new b_rank [ MAX_BUSINESS ] [ 12 ] [ 30 ] ;

new b_last_casino = 0 ;

new Iterator:player_business[MAX_PLAYERS]<MAX_BUSINESS-1>;
new Iterator:business_types[max_type]<MAX_BUSINESS-1>;

#define MAX_PRICE_MARKET 18
new b_price_market [ MAX_BUSINESS ] [ MAX_PRICE_MARKET ] ;

new b_improve_price [ MAX_B_IMPROVE ] = { 15000, 25000, 30000, 500000 } ;
new b_improve_name [ MAX_B_IMPROVE ] [ 32 ] = { "Субсидии для снижения налогов", "Расширение склада", "Медицинское обслуживание", "Сотрудник" } ;
new b_improve_fuel_name [ MAX_B_IMPROVE ] [ 32 ] = { "Субсидии для снижения налогов", "Емкость хранилища топлива I", "Емкость хранилища топлива II", "Сотрудник" } ;
new b_improve_truck_name [ MAX_B_IMPROVE ] [ 32 ] = { "Субсидии для снижения налогов", "Заправки в долгах", "Ремонт на базе", "Уникальное предложение" } ;

enum _b_shop
{
	bs_product,
	bs_name [ 24 ],
	bs_type,
	bs_model,
	bs_min_price,
	bs_item,
	bs_give,
	bool: bs_count
} ;

#define MAX_ITEM_IN_SHOP 17
new b_shop [ MAX_ITEM_IN_SHOP ] [ _b_shop ] =
{
	{ 40, "Мобильный телефон", 0, 18866, 500, false },
	{ 75, "Изменение номера", -1, 57, 150, false },
	{ 50, "Дизайн телефона", 0, 18867, 500, false },
	{ 20, "Справочник", -1, 95, 50, false },
	{ 35, "Универсальная аптечка", -1, 89, 150, true },
	{ 35, "Набор инструментов", -1, 90, 150, true },
	{ 80, "GPS-трекер для авто", -1, 94, 1000, true },
	{ 45, "Маска", -1, 80, 150, true },
	{ 10, "Прочная верёвка", -1, 92, 250, true },
	{ 15, "Букет цветов", -1, 118, 500, true },
	{ 10, "Домашняя аптечка", -1, 89, 150, true },
	{ 10, "Набор скрепок", -1, 93, 250, true },
	{ 200, "Балончик с краской", -1, 141, 750, true },
	{ 200, "Фотоаппарат", -1, 143, 500, true },
	{ 5, "Лотерейный билет", -1, 101, 1000, false },
	{ 70, "Шашка 'Taxi'", 0, 19308, 5000, false },
	{ 100, "Лопата", -1, 110, 820, false }
} ;

new b_shop_product [ 18 ] = { 40, 75, 50, 20, 35, 35, 80, 45, 10, 15, 10, 10, 10, 10, 200, 5, 70, 100 } ;
new b_fill_product [ 3 ] = { 1, 20, 20 } ;
#define MAX_FUELL_OTHER 2
new b_fill_name [ 2 ] [ 32 ] = { "Канистра", "Ремонт" } ;
new b_fishing_product [ 3 ] = { 150, 2, 250 } ;
new b_pharmacy_product [ 8 ] = { 35, 15, 17, 10, 60, 120, 50, 70 } ;
new b_gym_product [ 3 ] = { 150, 200, 250 } ;
new b_other_product [ 3 ] = { 100, 200, 300 } ;

#define MAX_PHARMACY_IN_SHOP 8
new b_pharmacy_shop [ MAX_PHARMACY_IN_SHOP ] [ _b_shop ] =
{
	{ 35, "Аптечка", -1, 89, 150, 145, -1, true },
	{ 15, "Бинты", -1, 77, 100, 146, -1, true },
	{ 17, "Шина", -1, 85, 50, 147, -1, true },
	{ 10, "Аспирин", -1, 76, 25, 148, -1, true },
	{ 60, "Морфий", -1, 82, 200, 149, -1, true },
	{ 120, "Адреналин", -1, 75, 500, 150, -1, true },
	{ 50, "Лекарства", -1, 79, 100, 151, -1, false },
	{ 70, "Витамины", -1, 86, 100, 152, -1, false }
} ;

#define MAX_AMMO_IN_SHOP 		9
new b_gun_shop [ MAX_AMMO_IN_SHOP ] [ _b_shop ] =
{
	{ 50, "Desert Eagle", -1, 124, 300_000, 348, 24, true },
	{ 70, "Shotgun", -1, 125, 250_000, 349, 25, true },
	{ 25, "MP5", -1, 129, 200_000, 353, 29, true },
	{ 100, "AK47", -1, 130, 500_000, 355, 30, true },
	{ 100, "M4A1", -1, 131, 500_000, 356, 31, true },
	{ 250, "Country Rifle", -1, 133, 1_000_000, 357, 33, true },
	{ 15, "Кастет", -1, 105, 50_000, 331, true },
	{ 15, "Бейсбольная бита", -1, 109, 100_000, 336, true },
	{ 1, "Патроны", -1, 83, 1_000, 154, true }
} ;

new mafia_farm_id, mafia_factory_id ;//, business_lake_id, business_reverse_id ;
new bool: entered_sell_zone [ MAX_PLAYERS ] ;

new vehicle_count = 0 ;

#define SPAWN_TIME_PLAYER_VEHICLE       -1
#define SPAWN_TIME_RENTCAR_VEHICLE      300
#define SPAWN_TIME_SERVER_VEHICLE       600
#define SPAWN_TIME_FAMILY_VEHICLE       300

#define vehicle_type_none               0
#define vehicle_type_server				1
#define vehicle_type_player				2
#define vehicle_type_job				3
#define vehicle_type_farm				4
#define vehicle_type_family  			5
#define vehicle_type_rentcar  			6
#define vehicle_type_house    			7
#define vehicle_type_addcar     		8
#define vehicle_type_quest      		9
#define vehicle_type_rentcar_faggio  	10
#define vehicle_type_jackcar            11
#define vehicle_type_carmarket          12
#define vehicle_type_trailer            13

new player_holding_key_down [ MAX_PLAYERS ] ;

enum _vehicle
{
	v_id,
	v_type,
	v_vehicle,
	v_owner,
	v_owner_id,
	v_model,
	v_model_custom,
	v_price,
	v_color [ 2 ],
	Float:v_pos [ 4 ],
	Float:v_now_pos [ 4 ],
	Float:v_millage,
	Float:v_legal_millage,
	Float:v_fuel,

	v_plate_type,
	v_plate [ 12 ],
	v_region [ 10 ],
	v_owner_fam,

	v_rank,
	v_subleader,
	bool:v_locked,
	Float:v_health,

	v_driver,
	v_renter,

	v_component [ 10 ],
	v_paint,
	Float:v_velocity [ 2 ],
	Float:v_engine_boost,
	Float:v_brake_boost,
	Float:v_stability_boost,
	Float:v_old_speed,
	Float:v_old_zangle,
	v_pt_engine [ 5 ],
	v_pt_brake [ 5 ],
	v_pt_stability [ 5 ],

	Float: v_suspension [ 2 ],
	Float: v_wheel_size,
	v_wheel_width,
	v_wheel_alignment [ 2 ],
	v_wheel_offset [ 2 ],
	v_lights_color,
    v_neon,
    v_neon_type,
    v_toner [ 4 ],
    v_vinyl,
    
    v_stage_speed,
    v_stage_brake,

	v_strobs,
	v_pantera_strobs,
	v_pantera_alarm,
	v_pantera_engine,
	v_pantera_radar,
	v_pantera_gps,
	v_pantera_rdate,
	v_pantera_gdate,
	v_pantera_armour,
	v_pantera_adate,
	v_pantera_launch,
	v_pantera_ldate,
	v_sound,
	v_pantera_sdate,

	bool:v_ems,

	v_sell_price,
	v_sell_carmarket,
	v_sell_slot,
	Text3D:v_sell_text,

	v_gps_tracker,
	v_vw,
	v_int,
	v_cargo,
	v_cargo_object [ 3 ],
	v_fine,
	v_fine_time,
	v_spawn_time,

	v_drugs,
	Text3D:v_label,
	v_pickup,
	v_loading,

	v_rent_price,
	v_jackcar,

	bool: v_admin,

	v_key,

	v_date_used,
	bool: v_test_drive,

	v_object,
	v_taxi_object,

	v_slot [ MAX_WAREHOUSE_SLOT ],
	v_slot_count [ MAX_WAREHOUSE_SLOT ],
	v_slot_date [ MAX_WAREHOUSE_SLOT ],
	v_slot_id [ MAX_WAREHOUSE_SLOT ],
	
	bool: v_trunk_open,
	bool: v_trunk_load,
	
	v_turn
} ;
new veh_info [ MAX_VEHICLES ] [ _vehicle ] ;

new Iterator:business_vehicles[MAX_BUSINESS]<MAX_VEHICLES-1>;
new Iterator:business_players[MAX_BUSINESS]<MAX_PLAYERS-1>;

#define VEHICLE_STATE_CAR   0
#define VEHICLE_STATE_BIKE  1
#define VEHICLE_STATE_VELIK 2
#define VEHICLE_STATE_PLANE 3
#define VEHICLE_STATE_BOAT  4
#define VEHICLE_STATE_MOPED 5
#define VEHICLE_STATE_TRAIN 6

new VehicleState [ MAX_VEHICLES ] ;
new idaofcar [ MAX_PLAYERS ] = { INVALID_VEHICLE_ID, ... } ;

new speed_timer [ MAX_PLAYERS ] ;
new Text:td_sp [ 27 ] ;
new PlayerText:ptd_sp [ MAX_PLAYERS ] [ 8 ] ;

new pantera_strobs [ 3 ] [ 24 ] =
{
    "Удалить стробоскопы",
	"Стробоскопы (Стиль 1)",
	"Стробоскопы (Стиль 2)"
} ;
new pantera_strobs_price [ 3 ] = { 1000, 5000, 5000 } ;

new pantera_alarm [ 4 ] [ 44 ] =
{
    "Удалить сигнализацию",
	"Стандартная односторонняя сигнализация",
	"Стандартная двухсторонняя сигнализация",
	"Двухсторонняя сигнализация со сменным кодом"
} ;
new pantera_alarm_price [ 4 ] = { 1000, 5000, 7000, 9000 } ;

new pantera_engine [ 5 ] [ 34 ] =
{
    "Снять защиту двигателя",
	"Трехэтапная защита двигателя",
	"Четырехэтапная защита двигателя",
	"Пятиэтапная защита двигателя",
	"Шестиэтапная защита двигателя"
} ;
new pantera_engine_price [ 5 ] = { 1000, 2500, 6000, 10500, 15000 } ;

new pantera_armour [ 5 ] [ 26 ] =
{
    "Снять защиту",
	"Одноуровневая защита",
	"Двухуровневая защита",
	"Трёхуровневая защита",
	"Четырёхуровневая защита"
} ;
new pantera_armour_price [ 5 ] = { 1000, 3500, 5200, 7800, 10300 } ;

new pantera_radar = 6000,
	pantera_gps = 4200,
	pantera_launch = 32000,
	pantera_audio = 1000000 ;

new engine_ptune [ 5 ] [ 44 ] =
{
	"Чип-тюнинг",
	"Удаление катализаторов",
	"Воздушный фильтр нулевого сопротивления",
	"Дроссельная заслонка увеличенного диаметра",
	"Кованые поршни двигателя"
} ;
new engine_ptune_price [ 5 ] = { 15000, 10000, 7000, 12000, 14000 } ;
new Float:engine_ptune_boost [ 5 ] = { 0.12, 0.05, 0.03, 0.05, 0.10 } ;

new brake_ptune [ 5 ] [ 32 ] =
{
	"Керамические колодки",
	"Спортивные тормозные диски",
	"Расширенные суппорта",
	"Тормозной цилиндр",
	"Вакуумный усилитель тормозов"
} ;
new brake_ptune_price [ 5 ] = { 9000, 10000, 7000, 12000, 14000 } ;
new Float:brake_ptune_boost [ 5 ] = { 1.5, 1.5, 1.0, 2.0, 3.0 } ;

new stability_ptune [ 5 ] [ 40 ] =
{
	"Распорки на стойки",
	"Амортизаторы",
	"Усиленные пружины",
	"Стабилизаторы поперечной устойчивости",
	"Шарниры подвески"
} ;
new stability_ptune_price [ 5 ] = { 2500, 7000, 5000, 8000, 6500 } ;
new Float: stability_ptune_boost [ 5 ] = { 23.0, 23.0, 23.0, 23.0, 23.0 } ;

new Text:td_performance [ 41 ] ;
new PlayerText:ptd_performance [ MAX_PLAYERS ] [ 33 ] ;

new bool: perfomance_used [ MAX_PLAYERS ] ;

/*

	fractions

*/

#define MAX_FRACTION_WAREHOUSE 	40

#define max_rank 				24
#define max_fraction			29
#define max_fwarn       		5
new fraction_count ;

new f_kick [ max_fraction ], f_warn [ max_fraction ], f_ban [ max_fraction ] ;

enum _fractions
{
	f_id,
	f_name [ 48 ],
	f_letter_name [ 32 ],
	Float:f_spawn [ 4 ],
	f_spawn_int,
	f_spawn_virt,
	f_money,
	f_materials,
	f_dorm_status,
	f_radar_color,
	f_gangzone_color,
	f_chat_color [ 8 ],
	f_rank_settings [ 13 ],
	f_rank_salary [ max_rank ],

	f_money_limit,
	f_money_limit_paygang,
	f_members,

	f_rang_zp [ max_rank ],
	f_status_zp,

	f_death_clear,
	f_price_clear,

	f_maxwarn,
	f_rank_warn,

	f_money_statistic [ 5 ],
	f_money_statistic_minus [ 5 ],

	f_buyer_box,
	f_buyer_personal,

	f_mafia_dorm_limit [ 8 ],

	f_skin_type,

	Float: f_tr_pickup [ 4 ],
	f_tr_int,
	f_tr_vw,
	f_tr_status,
	f_tr_status_map,
	f_tr_map,
	f_tr_dostup [ max_fraction ],
	f_tr_gun [ 12 ],
	f_tr_ammo [ 12 ],
	f_tr_skin [ 2 ],
	f_tr_health,

	f_tr_exit_pickup [ 3 ],
	f_tr_enter_pickup,
	Text3D: f_tr_label,

	f_leader_settings [ 7 ],

	f_slot [ MAX_FRACTION_WAREHOUSE ],
	f_slot_count [ MAX_FRACTION_WAREHOUSE ],
	f_slot_date [ MAX_FRACTION_WAREHOUSE ],
	f_slot_id [ MAX_FRACTION_WAREHOUSE ]
} ;
new f_info [ max_fraction ] [ _fractions ] ;

new f_default_rank [ max_fraction ] [ max_rank ] [ 30 ] ;
new f_rank [ max_fraction ] [ max_rank ] [ 30 ] ;
new f_skin [ max_fraction ] [ 2 ] [ max_rank ] ;
new f_skin_invite [ max_fraction ] [ 2 ] ;
new f_skin_rank [ max_fraction ] [ 2 ] [ max_rank ] ;

new f_timer [ max_fraction ] = { -1, ... } ;
new f_time_timer [ max_fraction ] = { 0, ... } ;

#define max_gov_line 5
new f_gov_line [ max_fraction ] [ max_gov_line ] [ 100 ] ;

#define max_maps 2
new tren_timer [ max_fraction ] = { -1, ... } ;
new score_tr_team [ max_fraction ] [ 2 ] = { 0, ... } ;
new time_tr_team [ max_fraction ] = { 0, ... } ;
new Float: f_training_spawn [ max_fraction ] [ max_maps ] [ 2 ] [ 4 ] ;

new Text:training_td [ 38 ] ;
new PlayerText:training_ptd [ MAX_PLAYERS ] [ 10 ] ;
new bool: tr_td_status_bool [ MAX_PLAYERS ] ;

new training_kills_first = 0,
	training_kills_two = 0,
	training_kills_first_name [ 32 ],
	training_kills_two_name [ 32 ] ;

#define dip_status_neutral 0
#define dip_status_war 1
#define dip_status_alliance 2
#define dip_status_alliance_invite 3
#define dip_status_alliance_get_invite 4
#define dip_status_neutral_invite 5
#define dip_status_neutral_get_invite 6

enum _units
{
	un_id,
	un_name [ 32 ],
	u_leader [ MAX_PLAYER_NAME ],
	u_fraction,
	Float: u_spawn [ 4 ],
	u_use_spawn,
	u_int,
	u_world,

	u_members
} ;
new unit_info [ max_fraction * 5 ] [ _units ] ;

new unit_count = 0 ;

new Float: dorm_pos [ max_fraction ] [ 3 ] ;
new dorm_virt [ max_fraction ] ;
new dorm_int [ max_fraction ] ;

new dorm_area [ max_fraction ] ;
new dorm_cp [ max_fraction ] ;
new Text3D:gdorm_text [ max_fraction ] ;

new Text3D:unload_text [ max_fraction ] ;
new Float:army_unloading [ max_fraction ] [ 3 ] ;
new unload_area [ max_fraction ] ;

new mafia_plant_status [ 8 ] [ 8 ] ;
new plant_price, plant_order, plant_metall_price ;

new Iterator:fraction_ministry<MAX_PLAYERS-1>;
new Iterator:fraction_players[max_fraction]<MAX_PLAYERS-1>;
new Iterator:fraction_vehicles[max_fraction]<MAX_VEHICLES-1>;

new f_diplomacy [ 8 ] [ 8 ] ;

new licenses_price [ 4 ],
 	licenses_price_auto [ 4 ],
	 licenses_level [ 4 ] ;

new autoschool_queue [ 10 ],
	autoschool_playerid,
	autoschool_cd ;

new Text3D: text_autoschool_queue ;

new day_invite_player [ max_fraction ],
	day_uninvite_player [ max_fraction ],
	day_government [ max_fraction ] ;

/*

	Оружейный завод

*/

#define FACTORY_POSITION 12
new bool: StatusFactory [ FACTORY_POSITION ] ;
new MafiaFarriery, mineral ;
new MafiaTime [ 6 ] = { -1, ... } ;
new Text3D: RifaKyznica [ 8 ] ;
new MafiaMetal [ 6 ] ;
new MafiaMatsSlot [ 6 ] ;
new MafiaMatsTime [ 6 ] ;
new FarrieryTimeMafia_ [ 6 ] ;
new FarrieryTimeMafia [ 6 ] ;
new factory_place [ MAX_PLAYERS char ],
	factory_slot [ MAX_PLAYERS char ] ;

new Text3D: FactorySFText3D [ FACTORY_POSITION ] ;

callback: MafiaTimer ( i )
{
    new scm_string [ 100 ] ;
    if ( mineral > 2000 )
	{
		FarrieryTimeMafia [ i ] = random ( 30 ) + 60 ;
		FarrieryTimeMafia_ [ i ] = 1500 + random ( 500 ) ;

		mineral -= FarrieryTimeMafia_ [ i ] ;
        MafiaFarriery += FarrieryTimeMafia_ [ i ] ;

		format ( scm_string, sizeof scm_string, "** Кузница **\n{"#cGR3D"}Руды на переплавке: {"#cWH3D"}%i кг.", MafiaFarriery ) ;
		UpdateDynamic3DTextLabelText ( RifaKyznica [ 6 ], col_blue, scm_string ) ;

		format ( scm_string, sizeof scm_string, "** Склад **\n{"#cGR3D"}Руды на складе: {"#cWH3D"}%i кг.", mineral ) ;
		UpdateDynamic3DTextLabelText ( RifaKyznica [ 0 ], col_blue, scm_string ) ;
	}

    if ( FarrieryTimeMafia [ i ] > 0 )
    {
	   	FarrieryTimeMafia [ i ] -= 60 ;
	    if ( FarrieryTimeMafia [ i ] <= 0 )
	   	{
			MafiaMetal [ i ] += FarrieryTimeMafia_ [ i ] ;
			MafiaFarriery -= FarrieryTimeMafia_ [ i ] ;

			FarrieryTimeMafia_ [ i ] =
			FarrieryTimeMafia [ i ] = 0 ;

			format ( scm_string, 100, "{%s}*** %s ***\n{"#cGR3D"}Металла: {"#cWH3D"}%i кг.", f_info [ MafiaMatsSlot [ i ] - 1 ] [ f_chat_color ], f_info [ MafiaMatsSlot [ i ] - 1 ] [ f_name ], MafiaMetal [ i ] ) ;
			UpdateDynamic3DTextLabelText ( RifaKyznica [ 0 + i ], -1, scm_string ) ;
		}
	}

    if ( MafiaMatsTime [ i ] > 0 )
    {
    	MafiaMatsTime [ i ] -= 60 ;
     	if ( MafiaMatsTime [ i ] == 0 )
      	{
      	    KillTimer ( MafiaTime [ i ] ) ;
      	    MafiaTime [ i ] = -1 ;

   			foreach(new p: fraction_players[MafiaMatsSlot [ i ]])
			{
				if ( factory_place { p } > 0 )
    			{
     				new z = factory_place { p } - 1 ;
		       		StatusFactory [ z ] = false ;

		        	DestroyDynamic3DTextLabel ( FactorySFText3D [ z ] ) ;
			        FactorySFText3D [ z ] = Text3D:INVALID_3DTEXT_ID ;

			        factory_place { p } =
			        factory_slot { p } = 0 ;

			        DisablePlayerCheckpoint ( p ) ;

				    SendClientMessage ( i, col_gray, !"{"#cRInfo"}* {"#cGRInfo"}У вашей организации истекло время аренды оружейного завода." ) ;
			    }
			}
		    MafiaMatsSlot [ i ] = -1 ;
		    MafiaMatsTime [ i ] = 0 ;
		   	UpdateDynamic3DTextLabelText ( RifaKyznica [ 0 + i ], col_blue, "** Пусто **" ) ;
		}
    }
	return 1 ;
}

/*

	Player Checkpoint

*/

new player_checkpoints [ MAX_PLAYERS ] [ 6 ] ;
stock set_mapicon ( Float: coords_x, Float: coords_y, Float: coords_z, team_iteration )
{
	foreach(new i : fraction_players[team_iteration])
	{
		set_player_checkpoint ( i, ZAHVAT_ICON, coords_x, coords_y, coords_z, 19, 0, -1, -1, true ) ;
	}
	return 1 ;
}

stock set_player_checkpoint ( playerid, slot, Float:x, Float:y, Float:z, icon, color, world, interior, global )
{
	if(0 <= slot <= 5)
	{
		if ( player_checkpoints [ playerid ] [ slot ] != -1 )
		{
			DestroyDynamicMapIcon ( player_checkpoints [ playerid ] [ slot ] ) ;
		}
		player_checkpoints [ playerid ] [ slot ] = CreateDynamicMapIcon ( x, y, z, icon, color, world, interior, playerid, (global) ? (99999.9) : (200.0) ) ;
		Streamer_SetIntData(4, player_checkpoints [ playerid ] [ slot ], E_STREAMER_STYLE, (global) ? (MAPICON_GLOBAL_CHECKPOINT) : (MAPICON_LOCAL_CHECKPOINT) ) ;
	}
	return 1 ;
}

stock disable_mapicon ( team_iteration )
{
	foreach(new i : fraction_players[team_iteration])
	{
		disable_player_checkpoint ( i, ZAHVAT_ICON ) ;
	}
	return 1 ;
}

stock disable_player_checkpoint ( playerid, slot )
{
	if(0 <= slot <= 5)
	{
		if ( player_checkpoints [ playerid ] [ slot ] != -1 )
		{
			DestroyDynamicMapIcon ( player_checkpoints [ playerid ] [ slot ] ) ;
			player_checkpoints [ playerid ] [ slot ] = -1 ;
		}
	}
	return 1 ;
}

/*

	Black List

*/

enum _black_list
{
	bool: bl_isKilled,
	bl_onFrac [ max_fraction ],
	bl_kills [ max_fraction ],
}

new bl_info [ MAX_PLAYERS ] [ _black_list ] ;

#define MAX_PLAYERS_IN_BLACKLIST 20
new bl_player [ MAX_PLAYERS ] [ MAX_PLAYERS_IN_BLACKLIST ] ;
new bl_count [ MAX_PLAYERS ] ;

#define clear_player_blacklist(%0) 	bl_player[%0] = clear_blacklist
new clear_blacklist [ MAX_PLAYERS_IN_BLACKLIST ] = { -1, ... } ;

#define MAX_PLAYERS_IN_FRIENDS 20
new friends_count [ MAX_PLAYERS ] ;

/*

	Launch

*/

new Text: Launch_TD [ 9 ] ;
new PlayerText: Launch_PTD [ MAX_PLAYERS ] ;

new launch_timer [ MAX_PLAYERS ] ;

/*

		Gangzones

*/

#define gz_type_kills 0
#define gz_type_count 1

new gz_count = 0,
	gz_captured = -1,
	gz_capture_type,
	capture_kills_first = 0,
	capture_kills_two = 0,
	capture_kills_first_name [ 32 ],
	capture_kills_two_name [ 32 ] ;

new zahvat_kills [ 3 ] = { 0, ... } ;
new zahvat_fractions [ 3 ] = { 0, ... } ;
new zahvat_names [ 3 ] [ MAX_PLAYER_NAME ] ;

new owner_points = -1,
	attacker_points = -1 ;

enum _gz_info
{
	gz_id,
	gz_created,
	gz_spawn,
	Float:gz_pos [ 4 ],
	gz_owner,
	gz_attacker,
 	gz_battle,
	gz_time,
	gz_timer
} ;
new gz_info [ 130 ] [ _gz_info ] ;

new Text:capture_td [ 38 ] ;
new PlayerText:capture_ptd [ MAX_PLAYERS ] [ 10 ] ;
new bool: gz_td_status_bool [ MAX_PLAYERS ] ;

new capture_gang_freezed [ 8 ],
    capture_gang_cd [ 5 ],
	capture_gang_attempt [ 8 ] = { 4, ... } ;

/*

		Ownable vehicles

*/

new Iterator:player_vehicles[MAX_PLAYERS]<MAX_VEHICLES-1>;

new Text:td_tshop [ 42 ] ;
new PlayerText:ptd_tshop [ MAX_PLAYERS ] [ 12 ] ;

new Text:td_tshop_count [ 11 ] ;
new PlayerText: ptd_tshop_count [ MAX_PLAYERS ] ;

enum _shop_colors
{
	shop_color,
	shop_price,
	shop_name [ 14 ]
} ;

new t_shop_colors [ 16 ] [ _shop_colors ] =
{
	{ 0, 1000, "BLACK" },
	{ 1, 1000, "WHITE" },
	{ 2, 5000, "BLUE" },
	{ 3, 2500, "RED" },
	{ 4, 7000, "AQUA" },
	{ 5, 3000, "PINK" },
	{ 6, 12000, "ORANGE" },
	{ 128, 11000, "GREEN" },
	{ 129, 6000, "BROWN" },
	{ 130, 5500, "LIGHT BLUE" },
	{ 134, 12000, "HARD VIOLET" },
	{ 135, 6000, "EASY BLUE" },
	{ 136, 12000, "EASY VIOLET" },
	{ 142, 12000, "GOLD" },
	{ 159, 1000, "GREY" },
	{ 152, 4500, "BLUE" }
} ;

new PlayerText: custom_carshop_back_PTD [ MAX_PLAYERS ] [ 9 ] ;
new PlayerText: custom_carshop_info_PTD [ MAX_PLAYERS ] [ 7 ] ;
new PlayerText: custom_carshop_paint_PTD [ MAX_PLAYERS ] [ 28 ] ;
new PlayerText: custom_carshop_stock_PTD [ MAX_PLAYERS ] [ 3 ] ;
new bool: player_used_paint_carshop [ MAX_PLAYERS ] ;

#define CARSHOP_TYPE_SPEED  	1
#define CARSHOP_TYPE_YSKORENIE  2
#define CARSHOP_TYPE_TORMOZA    3
#define CARSHOP_TYPE_SCEPLENIE  4

/*
			AD system
*/
#define MAX_ADVERTS 20

enum _ad_info
{
	ad_sender [ MAX_PLAYER_NAME ],
	ad_id,
	ad_time,
	ad_checker [ MAX_PLAYER_NAME ],
	ad_checker_id,
	ad_phone_number,
	ad_text [ 100 ],
	ad_date [ 24 ],
	ad_member,
	ad_rank,
	bool:ad_checked,
	bool:ad_busy,
	bool:ad_checking
}
new ad_info [ MAX_ADVERTS ] [ _ad_info ] ;

new ad_cooldown,
	ad_price = 500 ;

new cas_price [ 3 ],
	cas_bank [ 3 ] ;

/*
	автошкола
*/

new gExamQuestions [ 25 ] [ 90 ] =
{
	"В каком случае разрешен обгон впереди движущегося т/с?",
	"Разрешен ли обгон впереди движущегося т/с по городу?",
	"Какова макс скорость транспортного средства по автомагистрали?",
	"Какова макс скорость транспортного средства по пригороду?",
	"При виде т/с с включенным спец.сигналом, водитель обязан?",
	"В каких случаях разрешен обгон справа?",
	"Какова макс. скорость транспортного средства по городу?",
	"Какого типа установлены перекрестки в штата?",
	"Что такое ДТП?","Что следует делать при возникновении ДТП в первую очередь?",
	"В каком месте водитель имеет право осуществлять парковку?",
	"Что следует делать водителю при проезде перекрестка?",
	"Со скольки лет можно получить водительские права?",
	"В каком случае следует пристегивать ремень безопастности?",
	"Когда можно включать дальний свет фар?",
	"Разрешен ли обгон по двойной сплошной линии?",
	"Можно ли устанавливать спец. Сигнал на личный автомобиль?",
	"Разрешен ли обгон по прерывистой линии?","Стоит ли соблюдать грузоподъемность тягача?",
	"В каком случае можно включать аварийный сигнал?",
	"Обязательна ли остановка перед пешеходным переходом?",
	"Разрешен ли разворот т/c в туннеле?",
	"Необходимо ли смотреть в зеркала заднего вида при маневре задним ходом?",
	"Разрешено ли движение задним ходом на магистрале?",
	"Должны ли быть видны гос.номера автомобиля? "
} ;

new gExamAnswers [ 25 ] [ 4 ] [ 75 ] =
{
	{"В случае отсутствия очевидной угрозы лобового столкновения.","В случае передвижения за городом.","В случае передвижения по городу.","В случае очевидной угрозы лобового столкновения"},
	{"Разрешен всегда","Запрещен обгон слева","Разрешен в случае отсутствия угрозы столкновения","Запрещен всегда"},
	{"60 км/ч","10 км/ч","130 км/ч","150 км/ч"},
	{"100 км/ч","110 км/ч","60 км/ч","90 км/ч"},
	{"Продолжить движение в прежнем темпе.","Резко остановить транспортное средство.","Снизить скорость транспортного средства до 40 км/ч","Постепенно снизить скорость и прижаться к обочине."},
	{"Разрешен всегда","Запрещен","Разрешен в случае поворота впереди движущегося транспортного средства.","Разрешен за городом"},
	{"50 км/ч","60 км/ч","70 км/ч","80 км/ч"},
	{"Регулируемые равнозначнен дороги","Регулируемые неравнозначные дороги","Нерегулируемые равнозначные дороги","Нерегулируемые неравнозначные дороги"},
	{"Дорожно-транспортное происшествие.","Дорожно-транспортное предприятие.","Дорожно-торговое предприятие.","Дорожно-транспортное препятствие."},
	{"Скрыться с места ДТП.","Оставаться на месте ДТП и Вызвать сотрудников ПО.","Оставаться на месте ДТП и Вызвать службу спасения.","Вызвать сотрудников скорой помощи."},
	{"Посреди дороги","На парковке.","На перекрестке","На тротуаре"},
	{"Снизить скорость и проехать при отсутствии помех.","Увеличить скорость.","Проехать не изменяя скорость.","Остановиться перед перекрёстком."},
	{"16 лет","18 лет","20 лет","25 лет"},
	{"При виде сотрудника ПД","При передвижении за городом","При передвижении в городе ","В любом случае"},
	{"В городе","В пробке","На трассе","При проезде на перекрестке"},
	{"Только на трассе ","Запрещен","В городе","На перекрестке"},
	{"Нет, нельзя","Да","Только на внедорожниках","Только на грузовиках"},
	{"Только для машин со спец.сигналом","Только для велосипедистов","Всегда разрешен","Всегда запрещен"},
	{"Да, всегда","Нет, не обязательно","Только при погрузке угля","Только при перевозке людей"},
	{"В любом случае","Если надо «Отойти»","При обгоне","При ДТП"},
	{"Нет, не обязательно ","Обязательно","Только при виде сотрудников ПД","Только при включенном поворотнике"},
	{"Нет","Только при включенном аварийном сигнале","Только при виде сотрудников ПД","Только при включенном дальнем свете"},
	{"При включенных фарах","При виде пешехода","Обязательно","Не обязательно"},
	{"Нет, не разрешен","Да, разрешен","Только при виде сотрудников ПД","Только при включенном правом поворотнике"},
	{"Нет, не должны","Только сзади","Только спереди","Должны спереди и сзади"}
} ;

new gExamTrueAnswer [ 25 ] = { 1, 3, 4, 2, 4, 3, 2, 3, 1, 2, 2, 1, 2, 4, 3, 2, 1, 3, 1, 4, 2, 1, 3, 1, 4 } ;
//======================================================================================

new player_rentcar [ MAX_PLAYERS ] ;

/*
		Автобусник
*/

#define BUS_ROUTE_COUNT 10

enum _bus
{
	bus_id,

	bus_name [ 32 ],
	bus_price,

	bus_step,
	bus_stop,
	Float: bus_position [ 4 ]
} ;
new bus_info [ 1000 ] [ _bus ] ;

new bus_route_count [ BUS_ROUTE_COUNT ] = { 0, ... } ;
new bus_count = 0 ;
new bus_first_count = 0 ;

#define BUS_STATION 100

enum _bus_station
{
	b_id,
	b_player,
	Float: b_position [ 6 ],
	Float: b_gps [ 3 ],
	b_price,
	b_area,
	b_car_area,
	Text3D: b_text,
	b_object,
} ;
new bus_station [ BUS_STATION ] [ _bus_station ] ;

new bus_station_count = 0 ;

/*

	ATM system

*/

new atm_count ;
#define MAX_ATM 50
enum _atm
{
	atm_id,
	Float: atm_position [ 6 ],
	Float: atm_gps [ 3 ],
	atm_status,
	atm_object [ 2 ],
	Text3D:atm_text,
	atm_area,
	atm_incass
} ;

new atm_info [ MAX_ATM ] [ _atm ] ;

/*

		Аксесуары

*/

new Text:acc_td [ 28 ] ;
new PlayerText:acc_ptd [ MAX_PLAYERS ] ;


/*

		Скины

*/

new PlayerText: custom_clothes_back_PTD [ MAX_PLAYERS ] [ 10 ] ;
new PlayerText: custom_clothes_accs_PTD [ MAX_PLAYERS ] [ 4 ] ;

new bool: p_skin_shop [ MAX_PLAYERS ] ;
new Text:td_skinshop [ 28 ] ;
new PlayerText:td_skinshop_price [ MAX_PLAYERS ] ;

/*

*/

new cop_breaks [ 6 ] = { 1237, 997, 1427, 1424, 1423, 1459 } ;

enum _mg_info
{
	mg_name [ 16 ],
	mg_ammo,
	mg_guns,
	mg_gunid
}

new mg_info [ 7 ] [ _mg_info ] =
{
	{"SD Pistol", 		60,		20,		23},
	{"Desert Eagle", 	75,		25, 	24},
	{"MP5", 			80,		30, 	29},
	{"Shotgun", 		90, 	35,		25},
	{"M4", 				100, 	40,		31},
	{"AK-47", 			100, 	40,		30},
	{"Rifle", 			120, 	40,		33}
} ;

/*

		action use

*/

new Text:action_td [ 15 ] ;
new PlayerText:action_ptd [ MAX_PLAYERS ] [ 2 ] ;
new action_type [ MAX_PLAYERS char ],
	action_key [ MAX_PLAYERS ],
	action_step [ MAX_PLAYERS char ] ;

enum
{
	ACTION_CELLAR = 1,
	ACTION_FACTORY,
	ACTION_ARMY_GATE,
	ACTION_CLCELLAR,
	ACTION_JACKCAR,
	ACTION_JACK_IN_CAR,
	ACTION_GRAFFITY,
	ACTION_FAM_GRAFFITY,
	ACTION_PLANT,
	ACTION_BANK,
	ACTION_PRISON_ELECTRIC
} ;

/*

		filling

*/

new Text:filling_td [ 39 ] ;
new PlayerText:filling_ptd [ MAX_PLAYERS ] [ 3 ] ;

new filling_count [ MAX_PLAYERS char ] ;
new filling_timer [ MAX_PLAYERS ] ;

new Text: td_logo ;

// Выборы

#define election_status_none 		0
#define election_status_register 	1
#define election_status_vote 		2

new election_status = election_status_none ;
new election_pickup = -1,
	Text3D:election_text ;
// однорукий бандит

/* combo defines */

#define COMBO_DOUBLE_GOLD 				20
#define COMBO_GOLD 						10
#define COMBO_CHERRY 					3
#define COMBO_BELL 						4
#define COMBO_69 						35
#define COMBO_GRAPES 					8
#define COMBO_ONE_CHERRY 				1
#define COMBO_TWO_CHERRY 				2

#define sm_count						6

/* rotation info */

new Float: image_rot [ ] = { 3.00, 23.00, 43.00, 63.00, 83.00, 103.00, 123.00, 143.00, 163.00, 183.00, 203.00, 223.00, 243.00, 263.00, 283.00, 303.00, 323.00, 343.00, 363.00 } ;
new Float: cherry_combo [ 4 ] = { 23.00, 163.00, 223.00, 343.00 } ;
new Float: gold_combo [ 2 ] = { 183.00, 303.00 } ;
new Float: double_gold_combo = 200.0 ;
new Float: bell_combo [ 4 ] = { 63.00, 103.00, 243.00, 323.00 } ;
new Float: grapes_combo [ 5 ] = { 3.00, 83.00, 143.00, 283.00, 363.00 } ;
new Float: sn_combo [ 3 ] = { 43.00, 123.00, 263.00 } ;

/* Стат автомата */

new bool: sm_used [ sm_count ] ;

new sm_timer [ MAX_PLAYERS ] ;
new bool:moved_up [ MAX_PLAYERS ] ;
new sm_tick_count [ MAX_PLAYERS ] ;
/* Ручки автоматов */

new sm_hand [ MAX_BUSINESS ] [ sm_count ] ;
new Float: sm_hand_coord [ sm_count ] [ 6 ] =
{
	{ 1965.07410, 998.34277, 992.14978, 0.00000, 0.00000, 80.00000 },
	{ 1964.63416, 998.40277, 992.14978, 0.00000, 0.00000, 260.00000 },
	{ 1962.37585, 991.93939, 992.25732, 0.00000, 0.00000, 55.00000 },
	{ 1962.01526, 992.15479, 992.25732, 0.00000, 0.00000, 235.00000 },
	{ 1957.63672, 987.21631, 992.16980, 0.00000, 0.00000, 33.00000 },
	{ 1957.38257, 987.55060, 992.16980, 0.00000, 0.00000, 213.00000 }
 } ;

/*new Float: sm_camera_coord [ sm_count ] [ 6 ] =
{
	{ 1965.7509, 998.2018, 993.287, 1964.7633, 998.3605, 992.4891 },
	{ 1963.8696, 998.6025, 993.1699, 1964.8552, 998.4293, 992.7406 },
	{ 1963.0175, 991.3584, 993.0868, 1962.2146, 991.9547, 992.7841 },
	{ 1961.3884, 992.6334, 993.2109, 1962.2148, 992.0698, 992.7184 },
	{ 1958.1282, 986.4332, 993.0961, 1957.5635, 987.2585, 992.8457 },
	{ 1957.0419, 988.2104, 993.1271, 1957.5806, 987.3678, 992.6932 }
} ;*/

new Float: sm_machine_coord [ sm_count ] [ 6 ] =
{
    { 1965.082275, 998.306396, 992.910156, 0.000000, 0.000000, 80.000000 },
	{ 1964.682861, 998.440124, 992.910156, 0.000000, 0.000000, 260.000000 },
	{ 1962.361694, 991.890258, 992.910156, 0.000000, 0.000000, 55.000000 },
	{ 1962.057373, 992.178527, 992.910156, 0.000000, 0.000000, 235.000000 },
	{ 1957.611572, 987.176269, 992.910156, 0.000000, 0.000000, 33.000000 },
	{ 1957.437988, 987.558105, 992.910156, 0.000000, 0.000000, 213.000000 }
};

/*	Слот-механизмы автоматов */

new sm_slot [ MAX_BUSINESS ] [ sm_count * 3 ] ;

new Float: sm_slot_coord [ sm_count * 3 ] [ 6 ] =
{
	{ 1965.02014, 998.23138, 992.90051,   0.00000, 0.00000, 80.00000 },
	{ 1965.04004, 998.33142, 992.90051,   0.00000, 0.00000, 80.00000 },
	{ 1965.06006, 998.43140, 992.90051,   0.00000, 0.00000, 80.00000 },

	{ 1964.73499, 998.50293, 992.90051,   0.00000, 0.00000, 260.00000 },
	{ 1964.71484, 998.40289, 992.90051,   0.00000, 0.00000, 260.00000 },
	{ 1964.69495, 998.30292, 992.90051,   0.00000, 0.00000, 260.00000 },

	{ 1962.29993, 991.85211, 992.90723,   0.00000, 0.00000, 55.00000 },
	{ 1962.35742, 991.93811, 992.90723,   0.00000, 0.00000, 55.00000 },
	{ 1962.41772, 992.02802, 992.90723,   0.00000, 0.00000, 55.00000 },

	{ 1962.15063, 992.21252, 992.90723,   0.00000, 0.00000, 235.00000 },
	{ 1962.08960, 992.13190, 992.90723,   0.00000, 0.00000, 235.00000 },
	{ 1962.02966, 992.04187, 992.90723,   0.00000, 0.00000, 235.00000 },

	{ 1957.52173, 987.17480, 992.90723,   0.00000, 0.00000, 33.00000 },
	{ 1957.61072, 987.23145, 992.90723,   0.00000, 0.00000, 33.00000 },
	{ 1957.70166, 987.29071, 992.90723,   0.00000, 0.00000, 33.00000 },

	{ 1957.51917, 987.56769, 992.90723,   0.00000, 0.00000, 213.00000 },
	{ 1957.42725, 987.50769, 992.90723,   0.00000, 0.00000, 213.00000 },
	{ 1957.34119, 987.45172, 992.90723,   0.00000, 0.00000, 213.00000 }
} ;

/*	Зона использования автомата */

new Float: sm_coord [ sm_count ] [ 3 ] =
{
	{ 1965.8781,998.2393,992.4688 },
	{ 1963.8054,998.4794,992.4745 },
	{ 1963.0957,991.5213,992.4688 },
	{ 1961.3147,992.6296,992.4688 },
	{ 1958.1172,986.5425,992.4688 },
	{ 1956.9045,988.2493,992.4688 }
 } ;

 /* TextDraws */

new Text: sm_td [ 4 ] ;
new PlayerText: sm_ptd [ MAX_PLAYERS ] = { PlayerText:-1, ... } ;

//========================================================================================================================================
#if defined SAMP
#include 									"modules/core/m_variables_samp.pwn"
#endif

#if defined CRMP
#include 									"modules/core/m_variables_crmp.pwn"
#endif

#if defined Matreshka
#include 									"modules/core/m_variables_matreshka.pwn"
#endif
//========================================================================================================================================

/*

	Quest

*/

new quest_gps_id [ MAX_PLAYERS char ] ;

#define MAX_QUESTS 8
enum qinfo_
{
	q_name [ 32 ],
	q_text [ 128 ],
	q_rewards [ 48 ]
} ;

enum rinfo_
{
	r_money,
	r_exp
} ;

enum
{
	quest_line_start,
	quest_line_medium,
	quest_line_high
} ;

new quest_info [ MAX_QUESTS ] [ qinfo_ ] =
{

main(){}
