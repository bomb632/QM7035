#ifndef _USER_CLIENT_IO_H
#define _USER_CLIENT_IO_H
#include "app_config.h"

#if CONFIG_BT_GATT_CLIENT_NUM

#include "asm/cpu.h"
#include "app_config.h"
#include "asm/gpio.h"

#include "system/event.h"
#include "device/key_driver.h"
#include "app_power_manage.h"

// 杰理芯片中 默认的引脚模式为推挽输出 可以直接使用
/*
 *PP0、PA0、PB0、PB3、PB5、PB7为耐高压I/O口（耐5V），只能弱驱（8mA）
 *USB0DM、USB0DP、USB1DM、USB1DP默认下拉，可做普通IO口,只能弱驱（4mA）
 *PA9默认上拉，外部有持续4秒的低电平会触发复位，可通过烧写或软件屏蔽
 *PA9建议用在无需频繁翻转IO的功能上（如按键），对RF性能友好
 *PB2默认上拉，外部有低电平信号会触发复位，可通过烧写或软件屏蔽
 *所有GPIO口均可以配置为唤醒口（边沿触发）,最多可配置12路唤醒
 */

 /**
  * board_ac632n_demo_cfg.h文件中iokey配置
  * board_ac632n_demo.c文件中IO KEY
  * key_driver.c按键的事件
  */
// 定义 按键引脚/触发引脚
#define S1_KEY_PIN      IO_PORTA_00    //KEY_VALUE:0x1 按键S1_L引脚定义 检测低电平
#define S2_KEY_PIN      IO_PORTB_07    //KEY_VALUE:0x2 按键S2_G引脚定义 检测低电平

#define SHAKE_KEY_PIN IO_PORTA_05    //KEY_VALUE:0x5 满电反馈引脚定义 未满电时为低电平，反之为高阻态


// 定义 通信指示灯
#define BLE_PIN         IO_PORTA_01     // 通信指示灯引脚定义

#define PAIR_BOND_TAG 0x53 // 与ble_24g_client.c一致的配对标签

// 定义 指示灯开关宏
#define  LED_ON          0
#define  LED_OFF         1

// 按键间隔时间
#define KEY_STABLE_TIME     5           //3*5=15MS  消抖间隔
#define DOUBLE_KEY_TIME     50
#define LONG_KEY_TIME       70
#define SHORT_KEY_TIME      20
#define LONG_PRESS_3S_TIME  600         //600*5=3000ms=3S 长按3S判定

#define LONG_PERIOD_SEND_TIME 400       // 2秒发送一次（10ms/次 × 200 = 2000ms）

// 进入休眠时间
#define ENTER_SLEEP_TIME  8


// 定义 ADC检测间隔
#define CHARGE_DET_TIME  240        //充电中 ADC检测间隔
#define LED_ON_TIME  3              //指示灯亮起时间     
#define NORMAL_READ_ADC_TIME  60    //工作中 ADC检测间隔
#define READ_LVD_TIME  60           //低电压 ADC检测间隔
#define SWITCH_LEVEL_TIME  600      //充电指示灯变化间隔时间


extern unsigned char key_yk_state;     // 遥控设备此参数固定为3 双按键设备为2 单按键设备为1
extern unsigned char key_server_state; // 匹配的设备的代码
extern unsigned char key_value;        // 具体触发的按键
extern unsigned char key_update_state; // 变更的按键状态参数

extern unsigned char time_cnt;         // 毫秒计数器
extern unsigned char time_cnt2;        // 毫秒计数器2
extern unsigned char slee_time;        // 休眠倒计时
extern unsigned char led_cnt;          // 电量指示灯闪烁计数器
extern unsigned char led_cnt2;         // 低电压检测计数器

extern unsigned char ADC_read_flag;        // ADC检测标志位
extern unsigned char LVD_read_flag;    // 低电压检测标志位
extern unsigned char enter_sleep_flag; // 进入休眠标志位

// 单机 1 长按 2 双击 3 长按释放 4 绑定 5
enum KEY
{ // LIGHT				//按键触发类型枚举
    KEY_OFF = 0,        //无触发
    KEY_SHORT = 1,
    KEY_LONG,
    KEY_DOUBLE,
    KEY_LONG_REL,
    KEY_LONG_BLE,
    KEY_FIVE_CLICK, 
};

enum KEY1
{ // 按键1状态枚举
    OFF_STATE,
    ON_STATE,
    DOUBLE_STATE,
    LONG_STATE,
    LONG_BLE_STATE,
    LONG_REL_STATE
};

void USER_GPIO_INIT(void);           // 按键初始化
void S1_KEY_SCAN(void);         // 按键S1检测
void S2_KEY_SCAN(void);         // 按键S2检测
void KEY_SCAN(void);            // 按键扫描调用
void S1_KEY_FUNCTION(void);     // 按键S1功能
void S2_KEY_FUNCTION(void);     // 按键S2功能
void S3_KEY_FUNCTION(void);     // 按键S3功能 测试使用
void key_handle(void);          // 按键事件调用

void BLE_LED_SET(u8 en);




#endif

#endif


