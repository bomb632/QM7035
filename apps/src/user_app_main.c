/*********************************************************************************************
 *   Filename        : user_app_main.c
 *   Description     :
 *   Author          : Y
 *   Email           :
 *   Last modifiled  : 2025-11-28
 *   Copyright:
 *********************************************************************************************/

#include "system/includes.h"
#include <user_app_main.h>

int key_timer_id = 0;
static unsigned char ble_led_on_off_state = 0;

void ble_led_state_set(u8 state)
{
    ble_led_on_off_state = state;
    time_cnt = 0;
}

u8 ble_led_get(u8 state)
{
    return ble_led_on_off_state;
}

void user_key_event_handler(u8 event_type, u8 key_value)
{
    // printf("event_type: %d , key_value: %d",event_type,key_value);
    // key_handle();
}

void user_app_main(void *rag)
{
    os_time_dly(100);
    while (1)
    {
                os_time_dly(10); //100ms 延迟
#if TCFG_USER_IOKEY_ENABLE && CONFIG_BT_GATT_CLIENT_NUM
        if (ble_led_on_off_state == 1) //500ms
        {   
             time_cnt++;
            if(time_cnt >5)
            {
                ble_led_on_off_state = 0;
                BLE_LED_SET(0);
                time_cnt = 0;
            }
        }
        


#endif

#if TCFG_USER_IOKEY_ENABLE && CONFIG_BT_GATT_SERVER_NUM

        time_cnt++;
        // printf("time_cnt: %d",time_cnt);
        if (time_cnt > 100)
        {
            time_cnt = 0;
            BAT_LVD_handle(); // 10S 检测一次
        }

#endif
    }
}
