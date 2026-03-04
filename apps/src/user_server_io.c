/*********************************************************************************************
 *   Filename        : user_server_io.c
 *   Description     :
 *   Author          : Y
 *   Email           :
 *   Last modifiled  : 2025-11-28
 *   Copyright:
 *********************************************************************************************/
#include <user_app_main.h>

#if CONFIG_BT_GATT_SERVER_NUM

static unsigned long key_update = 0;             // 按键状态更新
static unsigned long key1_cnt = 0;               // 按键1计数器
static unsigned char key1_num = 0;               // 按键类型
static unsigned char key1_lock_flag = 0;         // 按键1锁标志位
static unsigned char key1_short_flag = 0;        // 按键1-单击标志位
static unsigned char key1_long_flag = 0;         // 按键1-长按标志位
static unsigned char key1_cnt1 = 0;              // 按键1计数器1
static unsigned char key1_presss_cnt = 0;        // 按键1-按下次数计数器
static unsigned char key1_change_flag = 0;       // 按键1变更标志位
static unsigned char key1_long3s_flag = 0;       // 长按3秒标志位
static unsigned char key1_bind_trigger_flag = 0; // 绑定触发预备标志位
                                                 //
static unsigned char key2_cnt = 0;               // 按键2计数器
static unsigned char key2_num = 0;               // 按键类型
static unsigned char key2_lock_flag = 0;         // 按键2锁标志位
static unsigned char key2_short_flag = 0;        // 按键2-单击标志位
static unsigned char key2_long_flag = 0;         // 按键2-长按标志位
static unsigned char key2_cnt1 = 0;              // 按键2计数器1
static unsigned char key2_presss_cnt = 0;        // 按键2-按下次数计数器
static unsigned char key2_change_flag = 0;       // 按键2变更标志位
                                                 //
static unsigned char key3_cnt = 0;               // 按键3计数器
static unsigned char key3_num = 0;               // 按键类型
static unsigned char key3_lock_flag = 0;         // 按键3锁标志位
static unsigned char key3_short_flag = 0;        // 按键3-单击标志位
static unsigned char key3_long_flag = 0;         // 按键3-长按标志位
static unsigned char key3_cnt1 = 0;              // 按键3计数器1
static unsigned char key3_presss_cnt = 0;        // 按键3-按下次数计数器
static unsigned char key3_change_flag = 0;       // 按键3变更标志位
                                                 //
static unsigned char GREEN_flash_flag = 0;       //
static unsigned char LIGHT_flash_flag = 0;       //
static unsigned char LIGHT_pre_state = 0;        //
static unsigned char GREEN_pre_state = 0;        //
static unsigned char charge_led_state = 0;       // 充电灯状态
static unsigned char pre_charge_led_state = 0;   // 充电灯前状态
static unsigned char full_cnt = 0;               // 充满计数器
static unsigned char charge_cnt = 0;             // 充电计数器
static unsigned char enable_switch_flag = 0;     // 允许状态切换标志位
static unsigned char normal_en_flag = 0;         // 允许正常工作标志位
static unsigned char charge_level = 0;           // 充电等级
static unsigned char LVD_27_flag = 0;            // 2.7V低电压标志位
static unsigned char LVD_dect_flag = 0;          //
static unsigned char light_step_time = 0;        //
                                                 ///
unsigned char time_cnt;                          // 毫秒计数器
unsigned char time_cnt2;                         // 毫秒计数器2
unsigned char slee_time = 10;                    // 休眠倒计时
unsigned char LIGHT_state = 0;                   // 白灯状态
unsigned char GREEN_state = 0;                   // 激光灯状态
unsigned short LIGHT_PWM_duty = 0;               // 白灯PWM占空比
unsigned char LIGHT_PWM_time = 0;                // 白灯PWM亮度持续时间
unsigned char charge_flag = 0;                   // 充电信号
unsigned char normal_led_state = 0;              // 正常灯状态
unsigned char led_time = 0;                      // 亮灯时长减数器
unsigned long detect_charge_time = 0;            // 充电检测间隔
unsigned char led_flash_flag = 0;                // 电量指示灯闪烁标志位
unsigned char ADC_read_flag = 0;                 // ADC检测标志位
unsigned char ADC_read_lock = 0;                 // ADC检测锁
unsigned char enter_sleep_flag = 0;              // 进入休眠标志位
unsigned char normal_adc_time = 0;               // 工作时ADC检测倒计时
struct sys_event e;                              // 用于发送事件
u8 timer_work_falsh_id = 0;
u8 work_adc_timer_id = 0; // 用于工作时检测电压
u8 normal_led_off_id = 0; // 用超时关指示灯
u8 timer_charge_falsh_id = 0;
u8 charge_timer_id = 0;
u8 Light_led_timer_id = 0;
u8 tip_led = 0;
u8 LVD_lock = 0;
u8 ble_key_state = 0;
u8 led_off_on = 1; // 用于灯闪烁切换
u8 LVD_read_flag = 0;
unsigned short max_charge_time = 0;
u8 charge_event_doing = 0;  // 标志充电事件是否被处理
u8 charge_updata_finsh = 0; // 标志充电中
u8 full_charge_finsh = 0;   // 标志满电事件

// 新增：充电锁灯标志位 1=锁死(禁止开灯) 0=正常
unsigned char charge_lock_light_flag = 0;

extern void conn_24g_sleep_stop(void);
extern void conn_24g_sleep_start(void);

/**
 * @brief 按键初始化
 * @param
 * @return
 */
void USER_GPIO_INIT(void)
{
    // 初始化白灯PIN 输出高电平
    gpio_direction_output(LIGHT_PIN, 0);
    gpio_set_pull_down(LIGHT_PIN, 0);
    gpio_set_pull_up(LIGHT_PIN, 0);
    // gpio_direction_output(LIGHT_PIN, 1);

    // 初始化升压PIN 输出低电平
    gpio_direction_output(CONTROL_PIN, 1);
    gpio_set_pull_down(CONTROL_PIN, 0);
    gpio_set_pull_up(CONTROL_PIN, 0);
    // gpio_direction_output(CONTROL_PIN, 0);

    // 初始化激光PIN 输出高电平
    gpio_direction_output(IR_PIN, 0);
    gpio_set_pull_down(IR_PIN, 0);
    gpio_set_pull_up(IR_PIN, 0);
    // gpio_direction_output(IR_PIN, 1);

    // 初始化 电量指示灯-红 PIN
    gpio_direction_output(RED_PIN, 1);
    gpio_set_pull_down(RED_PIN, 0);
    gpio_set_pull_up(RED_PIN, 0);
    // gpio_direction_output(IR_PIN, 0);

    // 初始化 电量指示灯-黄 PIN
    gpio_direction_output(YELLOW_PIN, 1);
    gpio_set_pull_down(YELLOW_PIN, 0);
    gpio_set_pull_up(YELLOW_PIN, 0);
    // gpio_direction_output(IR_PIN, 0);

    // 初始化 电量指示灯-绿 PIN
    gpio_direction_output(GREEN_PIN, 1);
    gpio_set_pull_down(GREEN_PIN, 0);
    gpio_set_pull_up(GREEN_PIN, 0);
    // gpio_direction_output(IR_PIN, 0);

    // 初始化 通信指示灯 PIN
    gpio_direction_output(BLE_PIN, 1);
    gpio_set_pull_down(BLE_PIN, 0);
    gpio_set_pull_up(BLE_PIN, 0);
    // gpio_direction_output(IR_PIN, 0);
}

void wakeup_init(void)
{
    LIGHT_state = LIGHT_OFF;
    GREEN_state = GIR_OFF;

    time_cnt = 0;
    enter_sleep_flag = 0;
    time_cnt2 = 0;

    LVD_dect_flag = 0;
    key1_cnt = 0;
    key1_num = 0;
    key1_lock_flag = 0;
    key1_short_flag = 0;
    key1_long_flag = 0;
    key1_cnt1 = 0;
    key1_presss_cnt = 0;

    key1_long3s_flag = 0;
    key1_bind_trigger_flag = 0;

    key2_cnt = 0;
    key2_num = 0;
    key2_lock_flag = 0;
    key2_short_flag = 0;
    key2_long_flag = 0;
    key2_cnt1 = 0;
    key2_presss_cnt = 0;

    key3_cnt = 0;
    key3_num = 0;
    key3_lock_flag = 0;
    key3_short_flag = 0;
    key3_long_flag = 0;
    key3_cnt1 = 0;
    key3_presss_cnt = 0;

    ADC_read_lock = 0;
    GREEN_flash_flag = 0;
    LIGHT_flash_flag = 0;

    LIGHT_pre_state = 0;
    GREEN_pre_state = 0;
    charge_flag = 0;
    charge_led_state = CHARGE_OFF;
    pre_charge_led_state = CHARGE_OFF;
    normal_led_state = 0;
    led_time = 0;
    detect_charge_time = 0;
    led_flash_flag = 0;
    ADC_read_flag = 0;
    light_step_time = 0;

    full_cnt = 0;
    charge_cnt = 0;
    normal_adc_time = 0;
    enable_switch_flag = 0;
    charge_level = 0;
    normal_en_flag = 0;
    LVD_27_flag = 0;

    // 新增：初始化充电锁灯标志位
    charge_lock_light_flag = 0;
}

void init_parameter(void)
{
    wakeup_init();
    slee_time = ENTER_SLEEP_TIME;
    global_timer_init(); // 启动全局定时器
}

/**
 * @brief 按键S1检测
 * @param
 * @return
 */
void S1_KEY_SCAN(void)
{
    key_update = 0;
    if (gpio_read(S1_KEY_PIN) == 1) // 按键1松开
    {
        // 长按3秒后松开，激活绑定预备状态
        if (key1_long3s_flag)
        {
            key1_bind_trigger_flag = 1;
            key1_long3s_flag = 0;
        }

        key1_lock_flag = 0;
        key1_cnt = 0;

        if (key1_short_flag)
        {
            key1_cnt1++;
            // 普通单击：计时判断是否双击
            if (key1_cnt1 >= DOUBLE_KEY_TIME)
            {
                key1_cnt1 = 0;
                key1_presss_cnt = 0;
                key1_short_flag = 0;
                key1_bind_trigger_flag = 0;
                printf("[USER_IO] DOUBLE_KEY_TIME timeout\n");
            }
        }
        else if (key1_long_flag)
        {
            // 原有长按松开逻辑保留
            key1_long_flag = 0;
            key1_num = KEY_LONG_REL;
            key_update = 1;
        }
    }
    else if (key1_lock_flag == 0) // 按键按下（未锁定）
    {
        key1_cnt++;
        if (key1_cnt >= KEY_STABLE_TIME)
        {
            key1_cnt = 0;
            key1_cnt1 = 0;
            key1_lock_flag = 1;

            // 预备状态下的短按，仅用于触发绑定，不触发单击/双击
            if (key1_bind_trigger_flag)
            {
                key1_short_flag = 1;
                key1_long_flag = 0;
                printf("[USER_IO] KEY 3S TAKE\n");
                key1_num = KEY_LONG_BLE;
                key_update = 1;
                printf("[USER_IO] S1 trigger: KEY_LONG_BLE (unbind + re-bind)\n");
                key1_bind_trigger_flag = 0; // 清除预备标志
                ble_key_state = 1;
            }
            else
            {
                // 原有单击/双击逻辑保留
                key1_short_flag = 1;
                key1_long_flag = 0;
                key1_presss_cnt++;

                if (key1_presss_cnt == 1)
                {
                    key1_num = KEY_SHORT; // 单击
                    printf("\nKEY1_STATE = KEY_SHORT\n");
                    LIGHT_pre_state = LIGHT_state;
                    key_update = 1;
                }
                else if (key1_presss_cnt == 2)
                {
                    key1_num = KEY_DOUBLE; // 双击
                    printf("\nKEY1_STATE = KEY_DOUBLE\n");
                    key1_presss_cnt = 0;
                    key_update = 1;
                }
            }
        }
    }
    else // 按键已锁定（按下状态）
    {
        // 同时判断原长按和3秒长按计时，互不干扰
        key1_cnt++;

        // 先判定原长按（短于3秒）
        if (key1_cnt >= LONG_KEY_TIME && key1_long_flag == 0)
        {
            key1_num = KEY_LONG; // 原有长按逻辑
            key_update = 1;
            // key1_cnt = 0;
            key1_cnt1 = 0;
            key1_lock_flag = 1;
            key1_short_flag = 0;
            key1_presss_cnt = 0;
            key1_long_flag = 1; // 置位原长按标志
            printf("\nKEY1_STATE = KEY_LONG\n");
        }
        // printf("\nkey1_cnt = %d,   %d\n",key1_cnt,key1_bind_trigger_flag);
        //  再判定3秒长按（仅在未触发原长按且未激活预备状态时）
        if (key1_cnt >= LONG_PRESS_3S_TIME && key1_bind_trigger_flag == 0)
        {
            key1_long3s_flag = 1; // 置位3秒长按标志
            key1_short_flag = 1;
            printf("\nKEY1_STATE = KEY_LONG_3S \n");
        }
    }
}

// /**
//  * @brief 按键S2检测
//  * @param
//  * @return
//  */
// void S2_KEY_SCAN(void)
// {
//     if (gpio_read(S2_KEY_PIN) == 1) // 按键1松开
//     {
//         key2_lock_flag = 0;
//         key2_cnt = 0;
//         if (key2_short_flag)
//         {
//             key2_cnt1++;
//             if (key2_cnt1 >= DOUBLE_KEY_TIME)
//             {
//                 key2_cnt1 = 0;
//                 key2_presss_cnt = 0;
//                 key2_short_flag = 0;
//             }
//         }
//         else if (key2_long_flag)
//         {
//             key2_long_flag = 0;
//             key2_num = KEY_LONG_REL;
//             key_update = 2;
//         }
//     }
//     else if (key2_lock_flag == 0) // 按键按下
//     {
//         key2_cnt++;
//         if (key2_cnt >= KEY_STABLE_TIME)
//         {
//             key2_cnt = 0;
//             key2_cnt1 = 0;
//             key2_lock_flag = 1;
//             key2_short_flag = 1;
//             key2_long_flag = 0;
//             key2_presss_cnt++;
//             if (key2_presss_cnt == 1)
//             {
//                 key2_num = KEY_SHORT; // 单击
//                 key_update = 2;
//                 GREEN_pre_state = GREEN_state;
//             }
//             else if (key2_presss_cnt == 2)
//             {
//                 key2_num = KEY_DOUBLE; // 双击
//                 key_update = 2;
//                 key2_presss_cnt = 0;
//             }
//         }
//     }
//     else if ((key2_cnt < LONG_KEY_TIME) && (key2_long_flag == 0))
//     {
//         key2_cnt++;
//     }
//     else if (key2_long_flag == 0)
//     {
//         key2_num = KEY_LONG; // 长按
//         key_update = 2;
//         key2_cnt = 0;
//         key2_cnt1 = 0;
//         key2_lock_flag = 1;
//         key2_short_flag = 0;
//         key2_presss_cnt = 0;
//         //	  	 key2_change_flag=1;
//     }
// }

void set_charge_event_doing_flag(u8 en)
{
    charge_event_doing = en;
}

void set_charge_updata_finsh_flag(u8 en)
{
    charge_updata_finsh = en;
}

void set_full_charge_finsh_flag(u8 en)
{
    full_charge_finsh = en;
}

/**
 * @brief 震动按键 唤醒无操作
 * @param
 * @return
 */
void SHAKE_KEY_SCAN(void)
{
}

/**
 * @brief 充电按键 唤醒无操作
 * @param
 * @return
 *
 * 每隔80ms 都发送一次，直到被处理为止
 */
void CHARGE_KEY_SCAN(void)
{
    // if ((!charge_event_doing))
    // {
    charge_cnt++;
    // }

    if ((charge_cnt > 1))
    {
        charge_cnt = 0;
        // 高电平 无充电 -> 停止充电，解锁灯光
        if ((gpio_read(CHARGE_PIN) == 1) && (charge_flag == 1) && (charge_updata_finsh))
        { // 发送按键事件 ，触发充电程序控制 关闭充电检测
            // e.type = SYS_KEY_EVENT;
            // e.u.key.init = 1;
            // e.u.key.type = KEY_DRIVER_TYPE_IO; // 区分按键类型
            // e.u.key.event = 1;
            // e.u.key.value = 4;
            // e.u.key.tmr = timer_get_ms();
            // e.arg = (void *)DEVICE_EVENT_FROM_KEY;
            // printf("[USER SERVER] STOP CHARGE\n");
            // sys_event_notify(&e);
            stop_charge();
            charge_updata_finsh = 0;
            charge_event_doing = 1;
            full_charge_finsh = 0;

            // 新增：充电停止，解锁灯光控制
            charge_lock_light_flag = 0;
            printf("[USER_IO] stop charge , unlock key_function\n");
        }
        // 低电平 充电中 -> 启动充电，强制关灯并锁死
        if ((gpio_read(CHARGE_PIN) == 0) && (charge_flag == 0) && (!charge_updata_finsh))
        { // 发送按键事件 ，触发充电程序控制 开启充电检测
            // e.type = SYS_KEY_EVENT;
            // e.u.key.init = 1;
            // e.u.key.type = KEY_DRIVER_TYPE_IO; // 区分按键类型
            // e.u.key.event = 2;
            // e.u.key.value = 4;
            // e.u.key.tmr = timer_get_ms();
            // e.arg = (void *)DEVICE_EVENT_FROM_KEY;
            // printf("[USER SERVER] START CHARGE\n");
            // sys_event_notify(&e);
            start_charge();
            charge_updata_finsh = 1;
            charge_event_doing = 1;

            // 新增：强制关闭白灯和激光灯
            key1_power_off();
            // key2_power_off();
            //  新增：置位锁灯标志，禁止按键开灯
            charge_lock_light_flag = 1;
            printf("[USER_IO] chargeing , OFF LED & lock key_function\n");
        }
    }
}

void F_CHARGE_KEY_SCAN(void)
{
    if ((charge_updata_finsh) && (gpio_read(FULL_CHARGE_PIN) == 0) && (!full_charge_finsh))
    {
        full_cnt++;
    }
    else
    {
        full_cnt = 0;
    }
    if ((full_cnt > 10))
    {
        // e.type = SYS_KEY_EVENT;
        // e.u.key.init = 1;
        // e.u.key.type = KEY_DRIVER_TYPE_IO; // 区分按键类型
        // e.u.key.event = 1;
        // e.u.key.value = 5;
        // e.u.key.tmr = timer_get_ms();
        // e.arg = (void *)DEVICE_EVENT_FROM_KEY;
        // printf("[USER SERVER] CHARGE FULL\n");
        // sys_event_notify(&e);
        keep_charge_to_full();
        full_cnt = 0;
        full_charge_finsh = 1;
        charge_event_doing = 1;
    }
}

/**
 * @brief 按键扫描调用
 * @param
 * @return
 */
void KEY_SCAN(void)
{

    S1_KEY_SCAN();
    // S2_KEY_SCAN();
    // S3_KEY_SCAN();
    if ((key_update) && (!ble_key_state))
    {
        e.type = SYS_KEY_EVENT;
        e.u.key.init = 1;
        e.u.key.type = KEY_DRIVER_TYPE_IO; // 区分按键类型
        e.u.key.event = 1;
        e.u.key.value = 1;
        e.u.key.tmr = timer_get_ms();
        e.arg = (void *)DEVICE_EVENT_FROM_KEY;
        sys_event_notify(&e);
    }
    if (ble_key_state)
    {
        ble_key_state = 0;
        e.type = SYS_KEY_EVENT;
        e.u.key.init = 1;
        e.u.key.type = KEY_DRIVER_TYPE_IO; // 区分按键类型
        e.u.key.event = 5;
        e.u.key.value = 1;
        e.u.key.tmr = timer_get_ms();
        e.arg = (void *)DEVICE_EVENT_FROM_KEY;
        sys_event_notify(&e);
    }
    if ((charge_flag == 0))
    {
        CHARGE_KEY_SCAN();
    }
    if (charge_flag == 1)
    {
        //    SHAKE_KEY_SCAN();
        CHARGE_KEY_SCAN();
        F_CHARGE_KEY_SCAN();
    }
}

/**
 * @brief 按键S1功能 白灯
 * @param
 * @return
 */
void S1_KEY_FUNCTION(u8 key_t_num)
{
    // 新增：充电锁死时，直接返回，不处理按键功能
    if (charge_lock_light_flag == 1)
    {
        printf("[USER_IO] chargeing stop run key1_function\n");
        return;
    }

    if (key_t_num)
    {
        key1_num = key_t_num;
    }
    switch (key1_num)
    {
    case KEY_SHORT:
        key1_num = 0;
        if (LIGHT_state == LIGHT_OFF)
        {
            conn_24g_sleep_stop();
            LIGHT_state = LIGHT_100_ON;
            LIGHT_PWM_duty = PWM_DUTY_MAX;
            light_change_sate = 0;
            usr_timeout_add(NULL, SET_LIGHT_PWM, 1, 0); // 打开白灯
            if (!Light_led_timer_id)
            {
                // 替换原定时器启动
                g_timer_task.light_switch_en = 1;
                g_timer_task.light_switch_cnt = 0;
            }
            LIGHT_flash_flag = 0;
            normal_en_flag = 1;
            normal_LED_ON();
        }
        else
        {
            if (LIGHT_state == LIGHT_FLASH_ON)
            {
                LIGHT_flash_flag = 1;
            }
            else
            {
                LIGHT_flash_flag = 0;
            }
            key1_power_off();
            normal_en_flag = 0;
        }
        break;
    case KEY_DOUBLE:
        key1_num = 0;
        if (LIGHT_flash_flag == 0)
        {
            if (LIGHT_state != LIGHT_OFF)
            {
                usr_timeout_add(NULL, Turn_off_LIGHT_PWM, 1, 0); // 关白灯
            }
            conn_24g_sleep_stop();
            LIGHT_state = LIGHT_FLASH_ON;
            usr_timeout_add(NULL, SET_LIGHT_PWM_flash, 1, 0); // 打开白灯闪烁
            normal_LED_ON();
        }
        else
        {
            conn_24g_sleep_stop();
            usr_timeout_add(NULL, Turn_off_LIGHT_PWM, 1, 0); // 关白灯
            LIGHT_state = LIGHT_100_ON;
            LIGHT_PWM_duty = PWM_DUTY_MAX;
            light_change_sate = 0;
            usr_timeout_add(NULL, SET_LIGHT_PWM, 1, 0); // 打开白灯
            if (!Light_led_timer_id)
            {
                // 替换原定时器启动
                g_timer_task.light_switch_en = 1;
                g_timer_task.light_switch_cnt = 0;
            }
            normal_LED_ON();
        }
        LIGHT_pre_state = LIGHT_state;
        normal_en_flag = 1;
        break;

    case KEY_LONG:
        if (key1_long_flag == 0)
        {
            key1_long_flag = 1;
            conn_24g_sleep_stop();

            if (LIGHT_pre_state != LIGHT_FLASH_ON)
            {
                LIGHT_state = LIGHT_100_ON;
                LIGHT_PWM_duty = PWM_DUTY_MAX;
                light_change_sate = 0;
                usr_timeout_add(NULL, SET_LIGHT_PWM, 1, 0); // 打开白灯
                if (!Light_led_timer_id)
                {
                    // 替换原定时器启动
                    g_timer_task.light_switch_en = 1;
                    g_timer_task.light_switch_cnt = 0;
                }
            }
            else
            {
                LIGHT_state = LIGHT_FLASH_ON;
                usr_timeout_add(NULL, SET_LIGHT_PWM_flash, 1, 0); // 打开白灯闪烁
            }
            normal_LED_ON();
            normal_en_flag = 1;
        }
        break;

    case KEY_LONG_REL:
        key1_num = 0;
        LIGHT_flash_flag = 0;
        key1_power_off();
        normal_en_flag = 0;
        break;

    case KEY_LONG_BLE:
        if (key1_long_flag == 0)
        {
            key1_long_flag = 1;
            // normal_LED_ON();
            //  if (LIGHT_pre_state != LIGHT_FLASH_ON)
            //  {
            //      LIGHT_state = LIGHT_100_ON;
            //      LIGHT_PWM_duty = PWM_DUTY_MAX;
            //      light_change_sate = 0;
            //      usr_timeout_add(NULL, SET_LIGHT_PWM, 1, 0); //打开白灯
            //  }
            //  else
            //  {
            //      LIGHT_state = LIGHT_FLASH_ON;
            //      usr_timeout_add(NULL, SET_LIGHT_PWM_flash, 1, 0); //打开白灯闪烁
            //  }
            //  normal_en_flag = 1;
        }
        break;

    default:
        break;
    }
}

// /**
//  * @brief 按键S2功能 激光
//  * @param
//  * @return
//  */
// void S2_KEY_FUNCTION(u8 key_t_num)
// {
//     // 新增：充电锁死时，直接返回，不处理按键功能
//     if(charge_lock_light_flag == 1)
//     {
//         printf("[USER_IO] chargeing , stop run key2_function\n");
//         return;
//     }

//     if (key_t_num)
//     {
//         key2_num = key_t_num;
//     }
//     switch (key2_num)
//     {
//     case KEY_SHORT:
//         key2_num = 0;
//         if (GREEN_state == GIR_OFF)
//         {
//             conn_24g_sleep_stop();
//             GREEN_state = GIR_100_ON;
//             gpio_direction_output(CONTROL_PIN, 0);
//             usr_timeout_add(NULL, SET_GREEN_PWM, 1, 0); // 打开绿激光
//             GREEN_flash_flag = 0;
//             normal_en_flag = 1;
//             normal_LED_ON();
//         }
//         else
//         {
//             if (GREEN_state == GIR_FLASH_ON)
//             {
//                 GREEN_flash_flag = 1;
//             }
//             else
//             {
//                 GREEN_flash_flag = 0;
//             }
//             key2_power_off();
//             normal_en_flag = 0;
//         }
//         break;
//     case KEY_DOUBLE:
//         key2_num = 0;
//         if (GREEN_flash_flag == 0)
//         {
//             if (GREEN_state != GIR_OFF)
//             {
//                 usr_timeout_add(NULL, Turn_off_GREEN_PWM, 1, 0); // 关闭绿激光
//             }
//             conn_24g_sleep_stop();
//             GREEN_state = GIR_FLASH_ON;
//             GREEN_pre_state = GREEN_state;
//             gpio_direction_output(CONTROL_PIN, 0);
//             usr_timeout_add(NULL, SET_GREEN_PWM_flash, 1, 0); // 打开绿激光闪烁
//             normal_LED_ON();
//         }
//         else
//         {
//             conn_24g_sleep_stop();
//             GREEN_state = GIR_100_ON;
//             GREEN_pre_state = GREEN_state;
//             Turn_off_GREEN_PWM();
//             gpio_direction_output(CONTROL_PIN, 0);
//             usr_timeout_add(NULL, SET_GREEN_PWM, 1, 0); // 打开绿激光
//             normal_LED_ON();
//         }
//         normal_en_flag = 1;
//         break;
//     case KEY_LONG:

//         if (key2_long_flag == 0)
//         {
//             key2_long_flag = 1;
//             if (GREEN_pre_state != GIR_FLASH_ON)
//             {
//                 if (GREEN_state != GIR_OFF)
//                 {
//                     usr_timeout_add(NULL, Turn_off_GREEN_PWM, 1, 0); // 关闭绿激光
//                 }
//                 conn_24g_sleep_stop();
//                 GREEN_state = GIR_100_ON;
//                 gpio_direction_output(CONTROL_PIN, 0);
//                 usr_timeout_add(NULL, SET_GREEN_PWM, 1, 0); // 打开绿激光
//                 normal_LED_ON();
//             }
//             else
//             {
//                 conn_24g_sleep_stop();
//                 GREEN_state = GIR_FLASH_ON;
//                 gpio_direction_output(CONTROL_PIN, 0);
//                 usr_timeout_add(NULL, SET_GREEN_PWM_flash, 1, 0); // 打开绿激光闪烁
//                 normal_LED_ON();
//             }
//             normal_en_flag = 1;
//         }
//         break;
//     case KEY_LONG_REL:
//         key2_num = 0;
//         GREEN_flash_flag = 0;
//         key2_power_off();
//         normal_en_flag = 0;

//         break;
//     default:
//         break;
//     }
// }

// void S3_KEY_FUNCTION(u8 key_t_num)
// {
//     if (key_t_num)
//     {
//         key1_num = key_t_num;
//     }
//     switch (key3_num)
//     {
//     case KEY_SHORT:
//         break;
//     case KEY_DOUBLE:
//         extern void noconn_power_event_to_user(u8 event);
//         noconn_power_event_to_user(POWER_EVENT_POWER_SOFTOFF);
//         break;
//     case KEY_LONG:
//         break;
//     case KEY_LONG_REL:
//         break;
//     default:
//         break;
//     }
// }

/**
 * @brief 按键事件处理调用
 * @param
 * @return
 */
void key_handle(void)
{

    S1_KEY_FUNCTION(0);
    // S2_KEY_FUNCTION(0);
    // S3_KEY_FUNCTION(0);
}

/**
 * @brief 关闭激光
 * @param
 * @return
 */
void IR_OFF()
{
    gpio_direction_output(IR_PIN, 0);      // 低电平  关闭激光
    gpio_direction_output(CONTROL_PIN, 1); // 高电平  关闭升压
}

/**
 * @brief 按键S1_L关断处理
 * @param
 * @return
 */
void key1_power_off(void)
{
    ADC_read_flag = 0;
    LIGHT_state = LIGHT_OFF;
    usr_timeout_add(NULL, Turn_off_LIGHT_PWM, 1, 0); // 1ms关闭白灯
    gpio_direction_output(LIGHT_PIN, 0);
    printf("[USER SERVER] key1_power_off\n");
    ADC_read_lock = 0;
    normal_adc_time = 0;
    if (timeout_id0)
    {
        usr_timeout_del(timeout_id0);
        timeout_id0 = 0;
    }
    if (timeout_id1)
    {
        usr_timeout_del(timeout_id1);
        timeout_id1 = 0;
    }
    if (Light_led_timer_id)
    {
        // 替换原定时器删除
        g_timer_task.light_switch_en = 0;
        g_timer_task.light_switch_cnt = 0;
        Light_led_timer_id = 0;
    }
    if (GREEN_state == GIR_OFF)
    {
        conn_24g_sleep_start();
        // if (work_adc_timer_id)
        // {
        //     usr_timer_del(work_adc_timer_id);

        //     work_adc_timer_id = 0;
        // }
        LVD_lock = 0;
        printf("[USER SERVER] BAT_LVD_handle del\n");
        normal_led_state = NORMAL_OFF;
        normal_led_ctrl();
    }
}

// /**
//  * @brief 按键S2_G关断处理
//  * @param
//  * @return
//  */
// void key2_power_off(void)
// {
//     ADC_read_flag = 0;
//     GREEN_state = GIR_OFF;
//     usr_timeout_add(NULL, Turn_off_GREEN_PWM, 1, 0); // 1ms关闭绿激光
//     gpio_direction_output(CONTROL_PIN, 1);
//     gpio_direction_output(IR_PIN, 0);
//     printf("[USER SERVER] key2_power_off\n");
//     ADC_read_lock = 0;
//     normal_adc_time = 0;
//     if (LIGHT_state == LIGHT_OFF)
//     {
//         conn_24g_sleep_start();
//         // if (work_adc_timer_id)
//         // {
//         //     usr_timer_del(work_adc_timer_id);
//         //     work_adc_timer_id = 0;
//         // }
//         LVD_lock = 0;
//         printf("[USER SERVER] BAT_LVD_handle del\n");
//         normal_led_state = NORMAL_OFF;
//         normal_led_ctrl();
//     }
// }

/**
 * @brief VBAT ADC检测电源电压值 并判断充电状态/电源状态
 * @param
 * @return
 */
void read_ADC(void)
{
    u16 vbat_adc_value = 0;
    u8 i = 0;

    if ((gpio_read(FULL_CHARGE_PIN) == 0) && (gpio_read(CHARGE_PIN) == 0))
    {
        return;
    }

    for (i = 0; i < 8; i++) // 循环取8次值
    {
        vbat_adc_value += adc_get_voltage(AD_CH_VBAT) * 4;
    }
    vbat_adc_value >>= 3; // 求平均数
    printf("[USER SERVER] vbat_adc_value: %d\n", vbat_adc_value);
    if (charge_flag)
    {
        if (vbat_adc_value < CHARGE_25_VALUE) //<25%
        {
            charge_led_state = CHARGE_25P;
        }
        else if ((vbat_adc_value >= CHARGE_25_VALUE) && (vbat_adc_value < CHARGE_50_VALUE)) //
        {
            charge_led_state = CHARGE_50P;
        }
        else if ((vbat_adc_value >= CHARGE_50_VALUE) && (vbat_adc_value < CHARGE_75_VALUE)) //
        {
            charge_led_state = CHARGE_75P;
        }
        else // if((vbat_adc_value>=CHARGE_75_VALUE)&&(vbat_adc_value<CHARGE_100_VALUE))//
        {
            charge_led_state = CHARGE_100P;
        }
    }
    else
    {
        if (vbat_adc_value < NORMAL_10_VALUE) //<10%
        {
            normal_led_state = NORMAL_10P;
            printf("[USER SERVER] normal_led_state: NORMAL_10P\n");
        }
        else if ((vbat_adc_value >= NORMAL_10_VALUE) && (vbat_adc_value < NORMAL_25_VALUE)) //
        {
            normal_led_state = NORMAL_25P;
            printf("[USER SERVER] normal_led_state: NORMAL_25P\n");
        }
        else if ((vbat_adc_value >= NORMAL_25_VALUE) && (vbat_adc_value < NORMAL_50_VALUE)) //
        {
            normal_led_state = NORMAL_50P;
            printf("[USER SERVER] normal_led_state: NORMAL_50P\n");
        }
        else if ((vbat_adc_value >= NORMAL_50_VALUE) && (vbat_adc_value < NORMAL_75_VALUE)) //
        {
            normal_led_state = NORMAL_75P;
            printf("[USER SERVER] normal_led_state: NORMAL_75P\n");
        }
        else
        {
            normal_led_state = NORMAL_100P;
            printf("[USER SERVER] normal_led_state: NORMAL_100P\n");
        }
    }
}

/**
 * @brief 电源电压检测控制
 * @param
 * @return
 * 状态位控制 是否检测电源电压 每5ms跑一次
 */
void check_adc(u8 flag)
{
    if (flag)
    {
        read_ADC();
    }
}

/**
 * @brief 指示灯闪烁
 * @param
 * @return
 * 500ms切换一次
 */
void charge_led_flash(void)
{
    if (charge_flag == 0)
    {
        return;
    }
    tip_led = !tip_led;
    switch (charge_level)
    {
    case CHARGE_25P:
        gpio_direction_output(RED_PIN, tip_led);
        break;
    case CHARGE_50P:
        gpio_direction_output(YELLOW_PIN, tip_led);
        break;
    case CHARGE_75P:
        gpio_direction_output(GREEN_PIN, tip_led);
        break;
    default:
        break;
    }
}

/**
 * @brief 充电指示灯控制
 * @param
 * @return
 */
void charge_led_ctrl(void)
{
    if (timer_charge_falsh_id)
    {
        usr_timer_del(timer_charge_falsh_id);
        timer_charge_falsh_id = 0;
        tip_led = 0;
    }
    if (charge_flag == 0)
    {
        return;
    }
    gpio_direction_output(RED_PIN, 1);
    gpio_direction_output(YELLOW_PIN, 1);
    gpio_direction_output(GREEN_PIN, 1);
    switch (charge_led_state)
    {
    case CHARGE_25P:
        if ((enable_switch_flag) || (normal_en_flag))
        {
            led_flash_flag = 1;
            enable_switch_flag = 0;
            charge_level = charge_led_state;
            if (!timer_charge_falsh_id)
            {
                timer_charge_falsh_id = usr_timer_add(NULL, charge_led_flash, 500, 0);
            }
        }
        break;
    case CHARGE_50P:
        if (((charge_level == CHARGE_25P)) || (enable_switch_flag) || (normal_en_flag))
        {
            led_flash_flag = 1;
            enable_switch_flag = 0;
            charge_level = charge_led_state;
            if (!timer_charge_falsh_id)
            {
                timer_charge_falsh_id = usr_timer_add(NULL, charge_led_flash, 500, 0);
            }
        }
        break;
    case CHARGE_75P:
        if (((charge_level == CHARGE_50P)) || (enable_switch_flag) || (normal_en_flag))
        {

            led_flash_flag = 1;
            charge_level = charge_led_state;
            if (!timer_charge_falsh_id)
            {
                timer_charge_falsh_id = usr_timer_add(NULL, charge_led_flash, 500, 0);
            }
        }
        break;
    case CHARGE_100P:
        if ((charge_level == CHARGE_75P) || (enable_switch_flag) || (normal_en_flag))
        {
            gpio_direction_output(GREEN_PIN, 0);
            charge_level = charge_led_state;
            led_flash_flag = 1;
        }
        break;
    case CHARGE_FULL:
        gpio_direction_output(GREEN_PIN, 0);
        led_flash_flag = 0;
        charge_level = charge_led_state;
        break;
    default:
        break;
    }
}
/**
 * @brief 红指示灯闪烁
 * @param
 * @return
 */
void RED_LED_FLASH(void)
{
    tip_led = !tip_led;
    gpio_direction_output(RED_PIN, tip_led);
}
/**
 * @brief 工作指示灯控制
 * @param
 * @return
 */
void normal_led_ctrl(void)
{
    int led_off_on = 0; // 用于灯闪烁切换
    if (charge_flag)
    {
        return;
    }
    if ((LIGHT_state == LIGHT_OFF) && (GREEN_state == GIR_OFF))
    {
        normal_led_state = NORMAL_OFF;
        printf("[USER SERVER] LED_ALL_off\n");
    }
    if (normal_led_state != NORMAL_10P)
    {
        gpio_direction_output(RED_PIN, 1);
        gpio_direction_output(YELLOW_PIN, 1);
        gpio_direction_output(GREEN_PIN, 1);
    }
    switch (normal_led_state)
    {
    case NORMAL_OFF:
        led_time = 0;
        tip_led = 0;
        if (timer_work_falsh_id)
        {
            usr_timer_del(timer_work_falsh_id);
            timer_work_falsh_id = 0;
        }
        if (timer_charge_falsh_id)
        {
            usr_timer_del(timer_charge_falsh_id);
            timer_charge_falsh_id = 0;
        }
        if (normal_led_off_id)
        {
            usr_timeout_del(normal_led_off_id);
            normal_led_off_id = 0;
        }
        led_flash_flag = 0;
        ADC_read_lock = 1;
        printf("[USER SERVER] normal_led_state: NORMAL_OFF\n");
        break;

    case NORMAL_10P:
        tip_led = 1;
        gpio_direction_output(YELLOW_PIN, 1);
        gpio_direction_output(GREEN_PIN, 1);
        if (!timer_work_falsh_id)
        {
            timer_work_falsh_id = usr_timer_add(NULL, RED_LED_FLASH, 500, 0);
        }
        led_flash_flag = 1;
        printf("[USER SERVER] normal_led_state: NORMAL_10P\n");
        break;

    case NORMAL_25P:
        gpio_direction_output(RED_PIN, 0);
        led_flash_flag = 0;
        printf("[USER SERVER] normal_led_state: NORMAL_25P\n");
        break;

    case NORMAL_50P:
        gpio_direction_output(YELLOW_PIN, 0);
        led_flash_flag = 0;
        printf("[USER SERVER] normal_led_state: NORMAL_50P\n");
        break;

    case NORMAL_75P:
        gpio_direction_output(GREEN_PIN, 0);
        led_flash_flag = 0;
        printf("[USER SERVER] normal_led_state: NORMAL_75P\n");
        break;

    case NORMAL_100P:
        gpio_direction_output(GREEN_PIN, 0);
        led_flash_flag = 0;
        printf("[USER SERVER] normal_led_state: NORMAL_100P\n");
        break;

    default:
        break;
    }
}
/**
 * @brief 充电状态变化控制 30s 检测一次
 * @param
 * @return
 */
void keep_charge(void)
{
    if (gpio_read(CHARGE_PIN) == 0)
    {

        if ((charge_flag) && (gpio_read(FULL_CHARGE_PIN) == 1)) // 充电中
        {
            // 30s 检测一次电源电压
            if (charge_flag)
            {
                pre_charge_led_state = charge_led_state;
            }
            read_ADC();
            if ((charge_flag) && ((pre_charge_led_state != charge_led_state))) // the same state no need to update led
            {
                charge_led_ctrl();
            }
        }
    }
}
void start_charge(void) // 80ms反应
{
    if ((charge_flag == 0) /*&&(CHARGE_FULL_PIN == 0)*/) // 开始充电
    {

        charge_flag = 1;
        normal_led_state = NORMAL_OFF;
        printf("[USER SERVER] start_charge and off work led\n");
        normal_led_ctrl(); // 先关闭工作指示灯防止干扰
        charge_led_state = CHARGE_OFF;
        pre_charge_led_state = CHARGE_OFF;
        detect_charge_time = 1;
        charge_cnt = 0;
        enable_switch_flag = 1;
        charge_level = CHARGE_OFF;
        keep_charge();
        if (!charge_timer_id)
        {
            charge_timer_id = usr_timer_add(NULL, keep_charge, 30000, 0);
        }
        conn_24g_sleep_stop();
    }
}
void keep_charge_to_full(void) // 800ms反应
{
    if ((charge_led_state != CHARGE_FULL) && (charge_flag))
    {
        if (charge_timer_id)
        {
            usr_timer_del(charge_timer_id);
            charge_timer_id = 0;
        }
        charge_led_state = CHARGE_FULL;
        charge_led_ctrl();
        detect_charge_time = 0;
        charge_flag = 1;
        enable_switch_flag = 0;
        normal_en_flag = 0;
    }
}
void stop_charge(void) // 80ms反应
{
    if (charge_flag) /// 停止充电
    {
        if (charge_timer_id)
        {
            usr_timer_del(charge_timer_id);
            charge_timer_id = 0;
        }
        charge_flag = 0;
        charge_cnt = 0;
        charge_led_state = CHARGE_OFF;
        normal_led_state = NORMAL_OFF;
        printf("[USER SERVER] stop_charge and off work led\n");
        normal_led_ctrl(); // 充电函数中无关闭函数，借助工作灯函数关闭指示灯
        detect_charge_time = 0;
        enable_switch_flag = 0;
        normal_en_flag = 0;
        charge_level = CHARGE_OFF;
        conn_24g_sleep_start();
    }
}

/**
 * @brief 工作指示灯定时检测控制
 * @param
 * @return
 */
void BAT_LVD_handle(void)
{
    // 关灯不检测
    if ((ADC_read_lock) && (LVD_lock == 1)) // 30s检测一次
    {
        read_ADC();
        printf("[USER SERVER] BAT_LVD_handle\n");
        if (normal_led_state == NORMAL_10P)
        {
            normal_led_ctrl();
        }
    }
}

/**
 * @brief 工作指示灯开启
 * @param
 * @return
 */
void normal_LED_ON(void)
{
    // 开灯执行 并检测电源电压 //3S后自动熄灭
    read_ADC();
    normal_led_ctrl();
    if ((normal_led_state != NORMAL_10P) && (normal_led_off_id == 0))
    {
        normal_led_off_id = usr_timeout_add(NULL, normal_LED_OFF, 3000, 0); // 3s后自动熄灭
    }
    if ((LVD_lock == 0) && ((LIGHT_state != LIGHT_OFF) || (GREEN_pre_state != GIR_OFF))) // 20251201
    {
        printf("[USER SERVER] LVD_lock: %d\n", LVD_lock);
        LVD_lock = 1;
        printf("[USER SERVER] BAT_LVD_handle add\n");
        // if(!work_adc_timer_id)
        // {
        //     work_adc_timer_id = usr_timer_add(NULL, BAT_LVD_handle, 20000, 0);
        // }
    }
}

/**
 * @brief 工作指示灯关闭
 * @param
 * @return
 */
void normal_LED_OFF(void)
{
    // 关指示灯
    normal_led_state = NORMAL_OFF;
    printf("[USER SERVER] normal_LED_OFF\n");
    ADC_read_lock = 0;
    normal_led_ctrl();
}

/**
 * @brief 蓝牙指示灯控制
 * @param
 * @return
 */
void BLE_LED_SET(u8 en)
{
    // gpio_write(BLE_PIN, en);
    // printf("[USER SERVER] BLE_LED: %d\n", en);
    gpio_direction_output(BLE_PIN, !en);
}

#endif