/*********************************************************************************************
 *   Filename        : user_client_io.c
 *   Description     : BLE GATT主机按键输入+绑定解绑+超时控制+指示灯管理（usr_timer优化版）
 *   Author          : Y
 *   Email           :
 *   Last modifiled  : 2025-11-28
 *   Copyright:
 *********************************************************************************************/

#include <user_app_main.h>

#if CONFIG_BT_GATT_CLIENT_NUM
#include "typedef.h"

// -------------------------- 全局变量 --------------------------
// 设备与按键核心参数
static u8 key_update = 0; // 按键更新标志（触发系统事件）

// 系统辅助参数
unsigned char time_cnt = 0;                 // 毫秒计数器
unsigned char time_cnt2 = 0;                // 毫秒计数器2
unsigned char slee_time = ENTER_SLEEP_TIME; // 休眠倒计时（秒）
unsigned char led_cnt = 0;                  // 电量指示灯闪烁计数器
unsigned char led_cnt2 = 0;                 // 低电压检测计数器
unsigned char ADC_read_flag = 0;            // ADC检测标志位
unsigned char LVD_read_flag = 0;            // 低电压读取标志位
unsigned char enter_sleep_flag = 0;         // 进入休眠标志位
unsigned char LVD_27_flag = 0;              // 2.7V低电压标志位
unsigned char LVD_dect_flag = 0;            // 低电压检测标志位

unsigned long led_cnt3 = 0; //

// 按键1（S1）状态与计数器（绑定/解绑核心按键）
static unsigned long key1_cnt = 0;               // 防抖/长按计时器
static unsigned char key1_num = 0;               // 按键事件类型
static unsigned char key1_lock_flag = 0;         // 按键锁定标志
static unsigned char key1_short_flag = 0;        // 单击标志
static unsigned char key1_long_flag = 0;         // 长按标志
static unsigned char key1_cnt1 = 0;              // 双击超时计时器
static unsigned char key1_press_cnt = 0;         // 单击次数计数器
static unsigned char key1_state = 0;             // 按键当前状态
static unsigned char key1_change_flag = 0;       // 状态变更标志
static unsigned char key1_long3s_flag = 0;       // 3秒长按标志
static unsigned char key1_bind_trigger_flag = 0; // 绑定触发预备标志
static unsigned long key1_long_period_cnt = 0;   // 长按持续周期计数器

// 按键2（S2）状态与计数器
static unsigned char key2_cnt = 0;             // 防抖/长按计时器
static unsigned char key2_num = 0;             // 按键事件类型
static unsigned char key2_lock_flag = 0;       // 按键锁定标志
static unsigned char key2_short_flag = 0;      // 单击标志
static unsigned char key2_long_flag = 0;       // 长按标志
static unsigned char key2_cnt1 = 0;            // 双击超时计时器
static unsigned char key2_press_cnt = 0;       // 单击次数计数器
static unsigned char key2_state = 0;           // 按键当前状态
static unsigned char key2_change_flag = 0;     // 状态变更标志
static unsigned long key2_long_period_cnt = 0; // 长按持续周期计数器

// 按键3（S3）状态与计数器
static unsigned char key3_cnt = 0;         // 防抖/长按计时器
static unsigned char key3_num = 0;         // 按键事件类型
static unsigned char key3_lock_flag = 0;   // 按键锁定标志
static unsigned char key3_short_flag = 0;  // 单击标志
static unsigned char key3_long_flag = 0;   // 长按标志
static unsigned char key3_cnt1 = 0;        // 双击超时计时器
static unsigned char key3_press_cnt = 0;   // 单击次数计数器
static unsigned char key3_state = 0;       // 按键当前状态
static unsigned char key3_change_flag = 0; // 状态变更标志

// -------------------------- 核心初始化函数 --------------------------
/**
 * @brief GPIO引脚初始化（按键+指示灯）
 */
void USER_GPIO_INIT(void)
{
    // // 按键1（S1）配置：输入+上拉
    // gpio_direction_input(S1_KEY_PIN);
    // gpio_set_pull_down(S1_KEY_PIN, 0);
    // gpio_set_pull_up(S1_KEY_PIN, 1);
    // gpio_set_die(S1_KEY_PIN, 1);

    // // 按键2（S2）配置：输入+上拉
    // gpio_direction_input(S2_KEY_PIN);
    // gpio_set_pull_down(S2_KEY_PIN, 0);
    // gpio_set_pull_up(S2_KEY_PIN, 1);
    // gpio_set_die(S2_KEY_PIN, 1);

    // // 按键3（S3）配置：输入+上拉
    // gpio_direction_input(FULL_CHARGE_PIN);
    // gpio_set_pull_down(FULL_CHARGE_PIN, 0);
    // gpio_set_pull_up(FULL_CHARGE_PIN, 1);
    // gpio_set_die(FULL_CHARGE_PIN, 1);

    // 通信指示灯配置：输出+初始低电平（未绑定灭）
    gpio_direction_output(BLE_PIN, 1);
    gpio_set_pull_down(BLE_PIN, 0);
    gpio_set_pull_up(BLE_PIN, 0);
}

/**
 * @brief 唤醒后参数重置（清除残留状态）
 */
void wakeup_init(void)
{
    // 按键1参数重置
    key1_cnt = 0;
    key1_num = 0;
    key1_lock_flag = 0;
    key1_short_flag = 0;
    key1_long_flag = 0;
    key1_cnt1 = 0;
    key1_press_cnt = 0;
    key1_long3s_flag = 0;
    key1_bind_trigger_flag = 0;
    key1_long_period_cnt = 0;

    // 按键2参数重置
    key2_cnt = 0;
    key2_num = 0;
    key2_lock_flag = 0;
    key2_short_flag = 0;
    key2_long_flag = 0;
    key2_cnt1 = 0;
    key2_press_cnt = 0;

    // 按键3参数重置
    key3_cnt = 0;
    key3_num = 0;
    key3_lock_flag = 0;
    key3_short_flag = 0;
    key3_long_flag = 0;
    key3_cnt1 = 0;
    key3_press_cnt = 0;

    // 系统辅助参数重置
    time_cnt = 0;
    enter_sleep_flag = 0;
    time_cnt2 = 0;
    LVD_dect_flag = 0;
    led_cnt = 0;
    led_cnt2 = 0;
    LVD_read_flag = 0;
    ADC_read_flag = 0;
    LVD_27_flag = 0;
}

/**
 * @brief 系统参数总初始化（上电/唤醒后调用）
 */
void init_parameter(void)
{
    wakeup_init();
    slee_time = ENTER_SLEEP_TIME;

    // // 上电同步：从配对信息中读取remote_param，更新key_server_state
    // if (is_paired && client_pair_bond_info.tag == PAIR_BOND_TAG)
    // {
    //     key_server_state = client_pair_bond_info.remote_param;
    //     printf("[USER_IO] power on sync: key_server_state=0x%02x\n", key_server_state);
    //     gpio_write(BLE_PIN, 1); // 已配对，指示灯常亮
    // }
    // else
    // {
    //     key_server_state = 0;
    //     gpio_write(BLE_PIN, 0); // 未配对，指示灯灭
    // }
}

// -------------------------- 按键扫描函数 --------------------------
/**
 * @brief 按键1（S1）扫描：支持单击/双击/长按/3秒长按/绑定触发
 */
void S1_KEY_SCAN(void)
{
    struct sys_event e;
    key_update = 0;

    if (gpio_read(S1_KEY_PIN) == 1) // 按键松开（高电平）
    {
        // 【新增】软关机唤醒后补充扫描逻辑
        if ((!get_key_wakeup_send_flag()) && (get_wakeup_pnd() == 0x02) && (key1_num == 0) && (!get_key_wakeup_save_flag()))
        { // 唤醒后仍按住S1
            key1_short_flag = 1;
            key1_press_cnt = 1;
            key_update = 1;
            key1_num = KEY_SHORT; // 单击
            printf("[USER_IO] S1 wakeup press: KEY_SHORT");
        }
        // 3秒长按后松开：激活绑定预备状态
        if (key1_long3s_flag)
        {
            key1_bind_trigger_flag = 1;
            key1_long3s_flag = 0;
            printf("[USER_IO] S1 long 3s release: bind trigger ready\n");
        }

        key1_lock_flag = 0;
        key1_cnt = 0;

        // 单击标志未清除：处理单击/双击逻辑
        if (key1_short_flag)
        {

            key1_cnt1++;
            // 普通单击：计时判断是否双击
            if (key1_cnt1 >= DOUBLE_KEY_TIME)
            {
                key1_cnt1 = 0;
                key1_press_cnt = 0;
                key1_short_flag = 0;
                key1_bind_trigger_flag = 0;

                printf("[USER_IO] DOUBLE_KEY_TIME timeout\n");
            }
        }
        // 长按标志未清除：处理长按松开
        else if (key1_long_flag)
        {
            key1_long_flag = 0;
            key1_num = KEY_LONG_REL;
            key_update = 1;
            printf("[USER_IO] S1 state: KEY_LONG_REL\n");
        }
    }
    else if (key1_lock_flag == 0) // 按键按下（低电平+未锁定）
    {
        key1_cnt++;
        if (key1_cnt >= KEY_STABLE_TIME) // 防抖计时完成
        {
            key1_cnt = 0;
            key1_cnt1 = 0;
            key1_lock_flag = 1;

            // 预备状态下的短按：仅触发绑定，不触发普通单击
            if (key1_bind_trigger_flag)
            {
                key1_short_flag = 1;
                key1_long_flag = 0;
                printf("[USER_IO] KEY 3S TAKE\n");
                key1_num = KEY_LONG_BLE;
                key_update = 1;
                printf("[USER_IO] S1 trigger: KEY_LONG_BLE (unbind + re-bind)\n");
                key1_bind_trigger_flag = 0; // 清除预备标志
            }
            else
            {
                // 普通按下：计数单击次数
                key1_short_flag = 1;
                key1_long_flag = 0;
                key1_press_cnt++;

                if (key1_press_cnt == 1)
                {
                    key1_num = KEY_SHORT; // 单击
                    // BLE_LED_SET(1);
                    key_update = 1;
                    printf("[USER_IO] S1 state: KEY_SHORT\n");
                }

                else if (key1_press_cnt == 2)
                {
                    key1_num = KEY_DOUBLE; // 双击
                    // BLE_LED_SET(0);
                    key_update = 1;
                    printf("[USER_IO] S1 state: KEY_DOUBLE\n");
                }

                else if (key1_press_cnt == 5)
                {
                    key1_num = KEY_FIVE_CLICK; // 双击
                    // BLE_LED_SET(0);
                    key_update = 1;
                    key1_press_cnt = 0;
                    printf("[USER_IO] S1 state: KEY_DOUBLE\n");
                }
            }
        }
    }
    else // 按键已锁定（持续按下）
    {
        key1_cnt++;

        // 判定普通长按（短于3秒）
        if (key1_cnt >= LONG_KEY_TIME && key1_long_flag == 0)
        {
            key1_num = KEY_LONG;
            key_update = 1;
            key1_cnt1 = 0;
            key1_lock_flag = 1;
            key1_short_flag = 0;
            key1_press_cnt = 0;
            key1_long_flag = 1;
            printf("[USER_IO] S1 state: KEY_LONG\n");
            key1_long_period_cnt = 0;
        }

        // 判定3秒长按（未激活预备状态时）
        if (key1_cnt >= LONG_PRESS_3S_TIME)
        {
            key1_long3s_flag = 1;
            key1_short_flag = 1;
            printf("[USER_IO] S1 state: KEY_LONG_3S (bind ready)\n");
        }

        // 新增：长按持续期间，每2秒发送一次KEY_LONG事件
        if (key1_long_flag == 1) // 仅在长按状态下执行
        {
            key1_long_period_cnt++;
            if (key1_long_period_cnt >= LONG_PERIOD_SEND_TIME)
            {
                key1_num = KEY_LONG; // 复用原有事件类型
                key_update = 1;
                key1_long_period_cnt = 0; // 重置计数器，循环触发
                printf("[USER_IO] S1 state: KEY_LONG every 2000ms\n");
            }
        }
        // printf("[USER_IO] key1_cnt: %d\n",key1_cnt);
    }
    if (key_update)
    {
        e.type = SYS_KEY_EVENT;
        e.u.key.init = 1;
        e.u.key.type = KEY_DRIVER_TYPE_IO;
        e.u.key.event = key1_num;
        e.u.key.value = key_update; // 标识哪个按键（1=S1，2=S2，3=S3）
        e.u.key.tmr = timer_get_ms();
        e.arg = (void *)DEVICE_EVENT_FROM_KEY;

        if (key1_num == KEY_LONG_BLE)
        {
            sys_event_notify(&e);
        }

        if (get_key_wakeup_send_flag())
        {
            sys_event_notify(&e);
        }
        else
        {
            if ((key1_num != KEY_LONG) && (key1_num != KEY_LONG_BLE))
            {
                save_wakeup_key_notify(&e);
            }
        }

        key_update = 0; // 清除更新标志
        if ((key1_long_flag == 0) && (key1_num == KEY_LONG))
        {
            key1_long_flag = 1;
        }
        else
        {
            key1_num = 0;
        }
    }
}

/**
 * @brief 按键2（S2）扫描：支持单击/双击/长按/长按松开
 */
void S2_KEY_SCAN(void)
{
    struct sys_event e;
    key_update = 0;
    if (gpio_read(S2_KEY_PIN) == 1) // 按键松开
    {
        key2_lock_flag = 0;
        key2_cnt = 0;
        // 【新增】软关机唤醒后补充扫描逻辑
        if ((!get_key_wakeup_send_flag()) && (get_wakeup_pnd() == 0x04) && (key1_num == 0) && (!get_key_wakeup_save_flag()))
        { // 唤醒后仍按住S1
            key2_short_flag = 1;
            key2_press_cnt = 1;
            key_update = 2;
            key2_num = KEY_SHORT; // 单击
            printf("[USER_IO] S2 wakeup press: KEY_SHORT");
        }
        if (key2_short_flag)
        {
            key2_cnt1++;
            if (key2_cnt1 >= DOUBLE_KEY_TIME)
            {
                key2_cnt1 = 0;
                key2_press_cnt = 0;
                key2_short_flag = 0;
            }
        }
        else if (key2_long_flag)
        {
            key2_long_flag = 0;
            key2_num = KEY_LONG_REL;
            key_update = 2;
            printf("[USER_IO] S2 state: KEY_LONG_REL\n");
        }
    }
    else if (key2_lock_flag == 0) // 按键按下
    {
        key2_cnt++;
        if (key2_cnt >= KEY_STABLE_TIME)
        {
            key2_cnt = 0;
            key2_cnt1 = 0;
            key2_lock_flag = 1;
            key2_short_flag = 1;
            key2_long_flag = 0;
            key2_press_cnt++;

            if (key2_press_cnt == 1)
            {
                key2_num = KEY_SHORT; // 单击（无功能）
                key_update = 2;
                printf("[USER_IO] S2 state: KEY_SHORT\n");
            }
            else if (key2_press_cnt == 2)
            {
                key2_num = KEY_DOUBLE; // 双击（软关机）
                key_update = 2;
                key2_press_cnt = 0;
                printf("[USER_IO] S2 state: KEY_DOUBLE\n");
            }
        }
    }
    else if ((key2_cnt < LONG_KEY_TIME) && (key2_long_flag == 0))
    {
        key2_cnt++;
    }
    else if (key2_long_flag == 0)
    {
        key2_num = KEY_LONG; // 长按（无功能）
        key_update = 2;
        key2_cnt = 0;
        key2_cnt1 = 0;
        key2_lock_flag = 1;
        key2_short_flag = 0;
        key2_press_cnt = 0;
        key2_long_flag = 1;
        printf("[USER_IO] S2 state: KEY_LONG\n");
    }
    else if (key2_long_flag == 1)
    {
        key2_long_period_cnt++;
        if (key2_long_period_cnt >= LONG_PERIOD_SEND_TIME)
        {
            key2_num = KEY_LONG; // 复用原有事件类型
            key_update = 2;
            key2_long_period_cnt = 0; // 重置计数器，循环触发
            printf("[USER_IO] S2 state: KEY_LONG every 2000ms\n");
        }
    }
    if (key_update)
    {
        e.type = SYS_KEY_EVENT;
        e.u.key.init = 1;
        e.u.key.type = KEY_DRIVER_TYPE_IO;
        e.u.key.event = key2_num;
        e.u.key.value = key_update; // 标识哪个按键（1=S1，2=S2，3=S3）
        e.u.key.tmr = timer_get_ms();
        e.arg = (void *)DEVICE_EVENT_FROM_KEY;
        if (key2_num == KEY_LONG_BLE)
        {
            sys_event_notify(&e);
        }

        if (get_key_wakeup_send_flag())
        {
            sys_event_notify(&e);
        }
        else
        {
            if ((key2_num != KEY_LONG) && (key2_num != KEY_LONG_BLE))
            {
                save_wakeup_key_notify(&e);
            }
        }
        key_update = 0; // 清除更新标志
        if ((key2_long_flag == 0) && (key2_num == KEY_LONG))
        {
            key2_long_flag = 1;
        }
        else
        {
            key2_num = 0;
        }
    }
}

/**
 * @brief 按键3（S3）扫描：仅支持双击（软关机）
 */
void S3_KEY_SCAN(void)
{
    struct sys_event e;
    key_update = 0;
    if (gpio_read(SHAKE_KEY_PIN) == 1) // 按键松开
    {
        key3_lock_flag = 0;
        key3_cnt = 0;
        if (key3_short_flag)
        {
            key3_cnt1++;
            if (key3_cnt1 >= DOUBLE_KEY_TIME)
            {
                key3_cnt1 = 0;
                key3_press_cnt = 0;
                key3_short_flag = 0;
            }
        }
        else if (key3_long_flag)
        {
            key3_long_flag = 0;
            key3_num = KEY_LONG_REL;
            key_update = 3;
            printf("[USER_IO] S3 state: KEY_LONG_REL\n");
        }
    }
    else if (key3_lock_flag == 0) // 按键按下
    {
        key3_cnt++;
        if (key3_cnt >= KEY_STABLE_TIME)
        {
            key3_cnt = 0;
            key3_cnt1 = 0;
            key3_lock_flag = 1;
            key3_short_flag = 1;
            key3_long_flag = 0;
            key3_press_cnt++;

            if (key3_press_cnt == 1)
            {
                key3_num = KEY_SHORT; // 单击（无功能）
                key_update = 3;
                printf("[USER_IO] S3 state: KEY_SHORT (no function)\n");
            }
            else if (key3_press_cnt == 2)
            {
                key3_num = KEY_DOUBLE; // 双击（软关机）
                key_update = 3;
                key3_press_cnt = 0;
                printf("[USER_IO] S3 state: KEY_DOUBLE (soft poweroff)\n");
            }
        }
    }
    else if ((key3_cnt < LONG_KEY_TIME) && (key3_long_flag == 0))
    {
        key3_cnt++;
    }
    else if (key3_long_flag == 0)
    {
        key3_num = KEY_LONG; // 长按（无功能）
        key_update = 3;
        key3_cnt = 0;
        key3_cnt1 = 0;
        key3_lock_flag = 1;
        key3_short_flag = 0;
        key3_press_cnt = 0;
        key3_long_flag = 1;
        printf("[USER_IO] S3 state: KEY_LONG (no function)\n");
    }
    if (key_update)
    {
        e.type = SYS_KEY_EVENT;
        e.u.key.init = 1;
        e.u.key.type = KEY_DRIVER_TYPE_IO;
        e.u.key.event = key3_num;
        e.u.key.value = key_update; // 标识哪个按键（1=S1，2=S2，3=S3）
        e.u.key.tmr = timer_get_ms();
        e.arg = (void *)DEVICE_EVENT_FROM_KEY;
        if (get_key_wakeup_send_flag())
        {
            sys_event_notify(&e);
        }
        // else
        // {
        //     save_wakeup_key_notify(&e);
        // }
        key_update = 0; // 清除更新标志
        if ((key3_long_flag == 0) && (key3_num == KEY_LONG))
        {
            key3_long_flag = 1;
        }
        else
        {
            key3_num = 0;
        }
    }
}

/**
 * @brief 按键扫描总调用：触发系统按键事件
 */
void KEY_SCAN(void)
{
    // 扫描3个按键
    S1_KEY_SCAN();
    S2_KEY_SCAN();
    //  S3_KEY_SCAN();
    //  led_cnt3 ++ ;
    //  if(led_cnt3 > 1000)
    //  {
    //      led_cnt3 = 0;
    //      printf("[USER_IO] KEY_SCAN RUN !!!!!!!!!!!\n");
    //  }
    //   有按键更新时，发送系统事件
}

// -------------------------- 按键功能映射函数 --------------------------

/**
 * @brief 按键功能总调用（系统事件触发后执行）
 */
void BLE_LED_SET(u8 en)
{
    // gpio_write(BLE_PIN, en);
    gpio_direction_output(BLE_PIN, !en);
}

/**
 * @brief 按键功能总调用（系统事件触发后执行）
 */
void key_handle(void)
{
    // printf("key_server_state %d\n",key_server_state);
    // printf("is_paired %d\n",is_paired);
    // printf("client_pair_bond_info.tag %d\n",client_pair_bond_info.tag);
}

/**
 * @brief 主机客户端主循环（需在系统主循环中调用）
 * 调用周期：10ms/次（确保按键扫描时序准确，指示灯逻辑由定时器触发）
 */
void user_client_main_loop(void)
{
    KEY_SCAN();          // 按键扫描（10ms周期）
    key_handle();        // 按键功能执行（10ms周期）
}

#endif