#ifndef _USER_SERVER_IO_H
#define _USER_SERVER_IO_H

#include "app_config.h"
#if CONFIG_BT_GATT_SERVER_NUM

#include "asm/cpu.h"
#include "app_config.h"
#include "asm/gpio.h"

#include "system/app_core.h"
#include "system/includes.h"
#include "server/server_core.h"

#include "app_action.h"
#include "os/os_api.h"
#include "btcontroller_config.h"
#include "btctrler/btctrler_task.h"
#include "config/config_transport.h"
#include "btstack/avctp_user.h"
#include "btstack/btstack_task.h"
#include "bt_common.h"
#include "rcsp_bluetooth.h"
#include "rcsp_user_update.h"
#include "app_charge.h"
#include "app_chargestore.h"
#include "app_power_manage.h"
#include "app_comm_bt.h"

/* 引脚特性备注 */
// PP0、PA0、PB0、PB3、PB5、PB7为耐高压I/O口（耐5V），只能弱驱（8mA）
// USB0DM、USB0DP、USB1DM、USB1DP默认下拉，可做普通IO口,只能弱驱（4mA）
// PA9默认上拉，外部有持续4秒的低电平会触发复位，可通过烧写或软件屏蔽
// PA9建议用在无需频繁翻转IO的功能上（如按键），对RF性能友好
// PB2默认上拉，外部有低电平信号会触发复位，可通过烧写或软件屏蔽
// 所有GPIO口均可以配置为唤醒口（边沿触发）,最多可配置12路唤醒

/** 引脚定义 **/
// 按键引脚
#define S1_KEY_PIN IO_PORTA_00    // KEY_VALUE:0x1 按键S1_L 低电平触发
#define S2_KEY_PIN IO_PORTB_07    // KEY_VALUE:0x2 按键S2_G 低电平触发
#define SHAKE_KEY_PIN IO_PORTA_05 // KEY_VALUE:0x3 震动按键 低电平触发

// 充电引脚
#define CHARGE_PIN IO_PORTA_08      // KEY_VALUE:0x4 充电低电平，未充电高阻
#define FULL_CHARGE_PIN IO_PORTA_07 // KEY_VALUE:0x5 未满电低电平，满电高阻

// 外设控制引脚
#define LIGHT_PIN IO_PORTB_03   // 白灯 PWM引脚
#define CONTROL_PIN IO_PORTB_06 // 升压控制 高关低开
#define IR_PIN IO_PORTB_05      // 激光 PWM引脚

// 电量指示灯引脚
#define RED_PIN IO_PORTA_04    // 红灯
#define YELLOW_PIN IO_PORTA_03 // 黄灯
#define GREEN_PIN IO_PORTA_02  // 绿灯

// 通信指示灯引脚
#define BLE_PIN IO_PORTA_01 // 蓝牙指示灯

/** 基础宏定义 **/
#define LED_ON  0
#define LED_OFF 1

// 按键时间宏 (单位: 定时器计数周期倍数)
#define KEY_STABLE_TIME 5          // 消抖 15ms
#define DOUBLE_KEY_TIME 50         // 双击间隔 250ms
#define LONG_KEY_TIME 70           // 长按阈值 350ms
#define LONG_PRESS_3S_TIME 600     // 3秒长按阈值 3000ms
#define ENTER_SLEEP_TIME 8         // 休眠倒计时初始值

// 电压阈值宏 (单位: mV)
#define CHARGE_25_VALUE 3700       // 充电25%阈值
#define CHARGE_50_VALUE 4000       // 充电50%阈值
#define CHARGE_75_VALUE 4200       // 充电75%阈值

#define NORMAL_10_VALUE 3200       // 工作10%阈值
#define NORMAL_25_VALUE 3500       // 工作25%阈值
#define NORMAL_50_VALUE 3800       // 工作50%阈值
#define NORMAL_75_VALUE 4200       // 工作75%阈值

// ADC检测间隔宏
#define CHARGE_DET_TIME 240
#define LED_ON_TIME 3
#define NORMAL_READ_ADC_TIME 60
#define READ_LVD_TIME 60
#define SWITCH_LEVEL_TIME 600

/** 全局定时器配置 (核心新增) **/
#define GLOBAL_TIMER_PERIOD  10    // 全局定时器基础周期 10ms

// 定时任务目标计数值 = 目标时间 / 10ms
#define LIGHT_SWITCH_TARGET_CNT    4       // 白灯状态切换 40ms
#define LED_FLASH_TARGET_CNT       50      // 灯闪烁 500ms
#define NORMAL_LED_OFF_TARGET_CNT  300     // 工作灯熄灭 3000ms
#define CHARGE_CHECK_TARGET_CNT    3000    // 充电检测 30000ms
#define BAT_CHECK_TARGET_CNT       2000    // 电池检测 20000ms

// 全局定时器任务结构体
typedef struct {
    // 任务使能标志
    u8 light_switch_en;
    u8 led_flash_en;
    u8 normal_led_off_en;
    u8 charge_check_en;
    u8 bat_check_en;
    u8 pwm_gradient_en;

    // 任务计数器
    u16 light_switch_cnt;
    u16 led_flash_cnt;
    u16 normal_led_off_cnt;
    u16 charge_check_cnt;
    u16 bat_check_cnt;
    u16 pwm_gradient_cnt;
} GlobalTimerTask_t;

// 外部变量声明
extern GlobalTimerTask_t g_timer_task;
extern u8 g_global_timer_id;
extern u8 g_pwm_delay_stage;

/** 枚举类型定义 **/
enum KEY
{
    KEY_SHORT = 1,
    KEY_LONG,
    KEY_DOUBLE,
    KEY_LONG_REL,
    KEY_LONG_BLE,
};

enum KEY1
{
    OFF_STATE,
    ON_STATE,
    DOUBLE_STATE,
    LONG_STATE,
    LONG_BLE_STATE,
    LONG_REL_STATE
};

enum LIGHT
{
    LIGHT_OFF,
    LIGHT_50_ON,
    LIGHT_100_ON,
    LIGHT_70_ON,
    LIGHT_20_ON,
    LIGHT_FLASH_ON
};

enum GIR
{
    GIR_OFF,
    GIR_100_ON,
    GIR_FLASH_ON
};

enum CHARGE_STATE
{
    CHARGE_OFF,
    CHARGE_25P,
    CHARGE_50P,
    CHARGE_75P,
    CHARGE_100P,
    CHARGE_FULL
};

enum NORMAL_STATE
{
    NORMAL_OFF,
    NORMAL_10P,
    NORMAL_25P,
    NORMAL_50P,
    NORMAL_75P,
    NORMAL_100P,
};

/** 外部变量声明 **/
extern unsigned char time_cnt;
extern unsigned char time_cnt2;
extern unsigned char slee_time;
extern unsigned char LIGHT_state;
extern unsigned char GREEN_state;

extern unsigned char LIGHT_PWM_time;
extern unsigned short LIGHT_PWM_duty;

extern unsigned char charge_flag;
extern unsigned char normal_led_state;
extern unsigned char led_time;
extern unsigned long detect_charge_time;
extern unsigned char led_flash_flag;
extern unsigned char ADC_read_flag;
extern unsigned char LVD_read_flag;
extern unsigned short max_charge_time;

extern unsigned char enter_sleep_flag;
extern unsigned char normal_adc_time;

/** 函数声明 **/
// 定时器核心函数
void global_timer_callback(void);
void global_timer_init(void);

// IO控制函数
void USER_GPIO_INIT(void);
void S1_KEY_SCAN(void);
void S2_KEY_SCAN(void);

void set_charge_event_doing_flag(u8 en);
void set_charge_updata_finsh_flag(u8 en);
void set_full_charge_finsh_flag(u8 en);

void SHAKE_KEY_SCAN(void);
void CHARGE_KEY_SCAN(void);
void F_CHARGE_KEY_SCAN(void);

void KEY_SCAN(void);
void S1_KEY_FUNCTION(u8 key_t_num);
void S2_KEY_FUNCTION(u8 key_t_num);
void key_handle(void);
void IR_OFF();
void key1_power_off(void);
void key2_power_off(void);
void read_ADC(void);
void check_adc(u8 flag);

void charge_led_flash(void);
void charge_led_ctrl(void);
void normal_led_ctrl(void);
void keep_charge(void);
void start_charge(void);
void keep_charge_to_full(void);
void stop_charge(void);
void BAT_LVD_handle(void);
void normal_LED_ON(void);
void normal_LED_OFF(void);
void BLE_LED_SET(u8 en);

#endif

#endif