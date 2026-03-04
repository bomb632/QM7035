#include "user_server_io.h"
#include "user_server_pwm.h"
#include "string.h"

// 全局任务结构体初始化
GlobalTimerTask_t g_timer_task = {0};
// 全局定时器ID
u8 g_global_timer_id = 0;
// PWM渐变阶段标志 0-未启动 1-延时中 2-渐变中
u8 g_pwm_delay_stage = 0;

/**
 * @brief 全局定时器回调函数 (10ms执行一次)
 */
void global_timer_callback(void)
{
    // 1. 白灯状态切换任务 (40ms周期)
    if(g_timer_task.light_switch_en)
    {
        if(++g_timer_task.light_switch_cnt >= LIGHT_SWITCH_TARGET_CNT)
        {
            g_timer_task.light_switch_cnt = 0;
            LED_Switch_State();
        }
    }

    // 2. 灯闪烁任务 (500ms周期)
    if(g_timer_task.led_flash_en)
    {
        if(++g_timer_task.led_flash_cnt >= LED_FLASH_TARGET_CNT)
        {
            g_timer_task.led_flash_cnt = 0;
            if(charge_flag)
            {
                charge_led_flash();
            }
            else if(normal_led_state == NORMAL_10P)
            {
                RED_LED_FLASH();
            }
        }
    }

    // 3. 工作灯自动熄灭任务 (3000ms 一次性)
    if(g_timer_task.normal_led_off_en)
    {
        if(++g_timer_task.normal_led_off_cnt >= NORMAL_LED_OFF_TARGET_CNT)
        {
            g_timer_task.normal_led_off_cnt = 0;
            g_timer_task.normal_led_off_en = 0;
            normal_LED_OFF();
        }
    }

    // 4. 充电状态检测任务 (30000ms周期)
    if(g_timer_task.charge_check_en)
    {
        if(++g_timer_task.charge_check_cnt >= CHARGE_CHECK_TARGET_CNT)
        {
            g_timer_task.charge_check_cnt = 0;
            keep_charge();
        }
    }

    // 5. 电池电压检测任务 (20000ms周期)
    if(g_timer_task.bat_check_en)
    {
        if(++g_timer_task.bat_check_cnt >= BAT_CHECK_TARGET_CNT)
        {
            g_timer_task.bat_check_cnt = 0;
            BAT_LVD_handle();
        }
    }

    // 6. PWM亮度渐变任务
    if(g_timer_task.pwm_gradient_en)
    {
        if(g_pwm_delay_stage == 1) // 延时阶段 (15000ms)
        {
            if(++g_timer_task.pwm_gradient_cnt >= PWM_GRADIENT_DELAY_TARGET_CNT)
            {
                g_timer_task.pwm_gradient_cnt = 0;
                g_pwm_delay_stage = 2;
                LED_Switch();
            }
        }
        else if(g_pwm_delay_stage == 2) // 渐变阶段 (100ms周期)
        {
            if(++g_timer_task.pwm_gradient_cnt >= PWM_GRADIENT_STEP_TARGET_CNT)
            {
                g_timer_task.pwm_gradient_cnt = 0;
                if(LIGHT_state == LIGHT_100_ON)
                {
                    UPDATE_LIGHT_PWM_DUTY_70();
                }
                else if(LIGHT_state == LIGHT_70_ON)
                {
                    UPDATE_LIGHT_PWM_DUTY_20();
                }
                else
                {
                    g_timer_task.pwm_gradient_en = 0;
                    g_pwm_delay_stage = 0;
                }
            }
        }
    }
}

/**
 * @brief 全局定时器初始化
 */
void global_timer_init(void)
{
    if(g_global_timer_id == 0)
    {
        g_global_timer_id = usr_timer_add(NULL, global_timer_callback, GLOBAL_TIMER_PERIOD, 0);
    }
    memset(&g_timer_task, 0, sizeof(GlobalTimerTask_t));
    g_pwm_delay_stage = 0;
}