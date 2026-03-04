#ifndef _USER_APP_MAIN_H
#define _USER_APP_MAIN_H

#include "app_config.h"

#if CONFIG_BT_GATT_CLIENT_NUM
#include <user_client_io.h>
#else
#include <user_server_io.h>
//#include <user_timer.h>
//#include <user_adc.h>
#include <user_server_pwm.h>
#endif



void user_key_event_handler(u8 event_type, u8 key_value);
void ble_led_state_set(u8 state);
u8 ble_led_get(u8 state);
void user_app_main(void *rag);

#endif