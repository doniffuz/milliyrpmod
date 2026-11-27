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


main(){}
