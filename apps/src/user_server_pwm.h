#ifndef _USER_SERVER_PWM_H
#define _USER_SERVER_PWM_H

#include "app_config.h"

#if CONFIG_BT_GATT_SERVER_NUM

#include "includes.h"
#include "device/device.h"
#include "asm/mcpwm.h"
#include "user_server_io.h"

// 渐变步骤时间宏（2ms）
#define PWM_GRADIENT_2MS  2

// PWM通道参数
#define LIGHT_PWM_CH pwm_ch2        // 白灯PWM通道
#define GREEN_PWM_CH pwm_ch3        // 激光PWM通道

// PWM频率参数
#define LIGHT_PWM_FLASH_HZ 16       // 白灯闪烁频率 16Hz
#define GREEN_PWM_FLASH_HZ 8        // 激光闪烁频率 8Hz
#define LIGHT_PWM_HZ 1000           // 白灯常亮频率 1KHz
#define GREEN_PWM_HZ 500            // 激光常亮频率 500Hz

// PWM占空比参数
#define PWM_DUTY_MAX 10000          // 100%
#define PWM_DUTY_50 5000            // 50%
#define PWM_DUTY_70 7000            // 70%
#define PWM_DUTY_20 2000            // 20%
#define PWM_DUTY_1    100           // 1%

// PWM渐变定时参数 (核心新增)
#define PWM_GRADIENT_STEP_TARGET_CNT  10      // 渐变步长 100ms
#define PWM_GRADIENT_DELAY_TARGET_CNT 1500    // 渐变延时 15000ms

// 外部变量声明
extern unsigned char light_change_sate;
extern unsigned int timeout_id0;  // 保留变量，实际未使用
extern unsigned int timeout_id1;  // 保留变量，实际未使用

enum LIGHT_PWM
{
    LIGHT_PWM_ON = 1,
    LIGHT_PWM_FLASH,
    LIGHT_PWM_OFF,
};

/** 函数声明 **/
void LED_Switch_State(void);
void LED_Switch(void);

void UPDATE_LIGHT_PWM_DUTY_70(void);
void UPDATE_LIGHT_PWM_DUTY_20(void);
void UPDATE_GREEN_PWM_DUTY(u16 duty);

void SET_LIGHT_PWM_flash(void);
void SET_GREEN_PWM_flash(void);
void SET_LIGHT_PWM(void);
void SET_GREEN_PWM(void);
void Turn_off_LIGHT_PWM(void);
void Turn_off_GREEN_PWM(void);

#endif

#endif