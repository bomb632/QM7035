/*********************************************************************************************
 *   Filename        : user_server_pwm.c
 *   Description     : 
 *   Author          : Y
 *   Email           : 
 *   Last modifiled  : 2025-11-28
 *   Copyright:
 *********************************************************************************************/
#include "user_app_main.h"

#if CONFIG_BT_GATT_SERVER_NUM

static unsigned char light_time_cnt = 0;

unsigned char light_change_sate = 0;
unsigned int timeout_id0 = 0;
unsigned int timeout_id1 = 0;
unsigned int timeout_id2 = 0;

void LED_Switch_State(void)
{
    if((LIGHT_state == LIGHT_OFF) || (LIGHT_state == LIGHT_FLASH_ON))
    {
        return;
    }
    if((LIGHT_state == LIGHT_100_ON) && (light_change_sate == 0))
    {
        light_change_sate = 1;
        // 替换原定时器启动
        g_timer_task.pwm_gradient_en = 1;
        g_timer_task.pwm_gradient_cnt = 0;
        g_pwm_delay_stage = 1;
        printf("LIGHT_100_ON");
    }
    if((LIGHT_state == LIGHT_70_ON) && (light_change_sate == 0))
    {
        light_change_sate = 1;
        // 替换原定时器启动
        g_timer_task.pwm_gradient_en = 1;
        g_timer_task.pwm_gradient_cnt = 0;
        g_pwm_delay_stage = 1;
        printf("LIGHT_70_ON");
    }
}

void LED_Switch(void)
{
    if((LIGHT_state == LIGHT_100_ON) && (light_change_sate == 1))
    {
        printf("LIGHT_100_ON_1");
        // 原定时器删除逻辑移除
        timeout_id0 = 0;
        // 渐变阶段由全局定时器管理
    }
    if((LIGHT_state == LIGHT_70_ON) && (light_change_sate == 1))
    {
        printf("LIGHT_70_ON_1: %d",timeout_id0);
        // 原定时器删除逻辑移除
        timeout_id0 = 0;
        timeout_id1 = 0;
    }
    if((LIGHT_state == LIGHT_20_ON) && (light_change_sate == 1))
    {
        printf("LIGHT_20_ON_1");
        // 原定时器删除逻辑移除
        timeout_id1 = 0;
        light_change_sate = 0;
        // 停止渐变任务
        g_timer_task.pwm_gradient_en = 0;
        g_pwm_delay_stage = 0;
    }
}

void UPDATE_LIGHT_PWM_DUTY_70(void)
{
    if(LIGHT_state == LIGHT_100_ON)
    {
        light_time_cnt++;
        if(light_time_cnt > 10)
        {
            light_time_cnt = 0;
            LIGHT_PWM_duty -= 100;
            if(LIGHT_PWM_duty>= PWM_DUTY_70)
            {
                mcpwm_set_duty(LIGHT_PWM_CH, LIGHT_PWM_duty);
            }
            else
            {
                LIGHT_state = LIGHT_70_ON;
                light_change_sate = 0;
            }
        }
    }
}

void UPDATE_LIGHT_PWM_DUTY_20(void)
{
    if(LIGHT_state == LIGHT_70_ON)
    {
        light_time_cnt++;
        if(light_time_cnt > 10)
        {
            light_time_cnt = 0;
            LIGHT_PWM_duty -= 100;
            if(LIGHT_PWM_duty>= PWM_DUTY_20)
            {
                mcpwm_set_duty(LIGHT_PWM_CH, LIGHT_PWM_duty);
            }
            else
            {
                LIGHT_state = LIGHT_20_ON;
                light_change_sate = 0;
            }
        }
    }
}

void UPDATE_GREEN_PWM_DUTY(u16 duty)
{
    mcpwm_set_duty(GREEN_PWM_CH, duty);
}

void SET_LIGHT_PWM_flash(void)
{
    struct pwm_platform_data pwm_light_data;
    pwm_light_data.pwm_aligned_mode = pwm_edge_aligned;
    pwm_light_data.pwm_ch_num = LIGHT_PWM_CH;
    pwm_light_data.frequency = LIGHT_PWM_FLASH_HZ;
    pwm_light_data.duty = PWM_DUTY_50;
    pwm_light_data.h_pin = IO_PORTB_03;
    pwm_light_data.l_pin = -1;
    mcpwm_init(&pwm_light_data);
}

void SET_GREEN_PWM_flash(void)
{
    struct pwm_platform_data pwm_green_data;
    pwm_green_data.pwm_aligned_mode = pwm_edge_aligned;
    pwm_green_data.pwm_ch_num = GREEN_PWM_CH;
    pwm_green_data.frequency = GREEN_PWM_FLASH_HZ;
    pwm_green_data.duty = PWM_DUTY_50;
    pwm_green_data.h_pin = IO_PORTB_05;
    pwm_green_data.l_pin = -1;
    mcpwm_init(&pwm_green_data);
}

void SET_LIGHT_PWM(void)
{
    struct pwm_platform_data pwm_light_data;
    pwm_light_data.pwm_aligned_mode = pwm_edge_aligned;
    pwm_light_data.pwm_ch_num = LIGHT_PWM_CH;
    pwm_light_data.frequency = LIGHT_PWM_HZ;
    pwm_light_data.duty = PWM_DUTY_MAX;
    pwm_light_data.h_pin = IO_PORTB_03;
    pwm_light_data.l_pin = -1;
    mcpwm_init(&pwm_light_data);
}

void SET_GREEN_PWM(void)
{
    struct pwm_platform_data pwm_green_data;
    pwm_green_data.pwm_aligned_mode = pwm_edge_aligned;
    pwm_green_data.pwm_ch_num = GREEN_PWM_CH;
    pwm_green_data.frequency = GREEN_PWM_HZ;
    pwm_green_data.duty = PWM_DUTY_MAX;
    pwm_green_data.h_pin = IO_PORTB_05;
    pwm_green_data.l_pin = -1;
    mcpwm_init(&pwm_green_data);
}

void Turn_off_LIGHT_PWM(void)
{
    mcpwm_close(LIGHT_PWM_CH);
}

void Turn_off_GREEN_PWM(void)
{
    mcpwm_close(GREEN_PWM_CH);
}

#endif