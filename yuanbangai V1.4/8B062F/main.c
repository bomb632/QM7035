#include <NY8.h>
#include "NY8_constant.h"

#define UPDATE_REG(x)	__asm__("MOVR _" #x ",F")

/************************** 引脚定义 **************************/
// 按键引脚定义（PA口按键，注：KEY_1被注释，KEY_2复用PA0）
//#define KEY_1        PORTAbits.PA0  // 按键1引脚（预留/未使用）
#define KEY_2        PORTAbits.PA0  // 按键2引脚：PA0（独立按键）
#define KEY_31       PORTAbits.PA7  // 按键3的第1位引脚：PA7（红外1旋钮）
#define KEY_32       PORTAbits.PA4  // 按键3的第2位引脚：PA4（灯光加红外旋钮）
#define KEY_33       PORTAbits.PA5  // 按键3的第3位引脚：PA5（灯光旋钮）

// 功能引脚定义（红外、指示灯、灯光）
#define IR_PWM_PIN   PORTBbits.PB2  // 红外PWM输出引脚：PB2（控制红外亮度）
#define IR_CTRL_PIN  PORTBbits.PB0  // 红外使能控制引脚：PB0（初始高电平）
#define LVD_LED_PIN  PORTAbits.PA2  // 低电压检测指示灯引脚：PA2（初始高电平低电压时点亮/闪烁）
#define LIGHT_PIN    PORTBbits.PB3  // 灯光控制引脚：PB3（灯光开关/状态指示）
//#define IR_PWM_PIN   PORTAbits.PA2  // 红外PWM备用引脚（注释未使用）
//#define IR_LED_PIN   PORTAbits.PA4  // 红外指示灯备用引脚（注释未使用）

/************************** 按键扫描位数据宏 **************************/
#define KEY_33_Data  0x08  // 按键3第3位的标识数据（扫描时的位掩码，对应PA5）
#define KEY_32_Data  0x04  // 按键3第2位的标识数据（扫描时的位掩码，对应PA4）
#define KEY_31_Data  0x02  // 按键3第1位的标识数据（扫描时的位掩码，对应PA7）
#define KEY_30_Data  0x01  // 按键3第0位的标识数据（预留，未使用）

/************************** 按键时间参数（单位：计数周期，1周期=5ms） **************************/
#define KEY_STABLE_TIME     3    // 按键防抖时长：3×5=15ms（过滤按键机械抖动）
#define DOUBLE_KEY_TIME     50   // 双击判定时长：50×5=250ms（两次短按的最大间隔）
#define LONG_KEY_TIME       60   // 长按判定时长：60×5=300ms（按下超过该时间判定为长按）
#define SHORT_KEY_TIME      12   // 短按判定时长：12×5=60ms（按下时间短于该值为短按）
#define KEY_OFF_STABLE_TIME 50   // 按键释放防抖时长：50×5=250ms（避免误触发）

/************************** 灯光PWM占空比定义（10位PWM，范围0~1023） **************************/
#define IR2_PWM_MAX   1002  // IR2最大占空比：1002（对应100%亮度，接近10位最大值1023）
#define IR2_PWM_MID   602   // IR2中等占空比：702（对应约70%亮度）
#define IR2_PWM_MIN   302   // IR2最小占空比：302（对应约20%亮度）
#define IR2_PWM_50P   502   // IR2 50%占空比：502（对应50%亮度）

/************************** IR2（红外2）PWM占空比定义（10位PWM，范围0~1023） **************************/
#define LIGHT_PIN_PWM_MAX   1002  // IR2最大占空比：1002（对应100%亮度，接近10位最大值1023）
#define LIGHT_PIN_PWM_MID   702   // IR2中等占空比：702（对应约70%亮度）
#define LIGHT_PIN_PWM_MIN   302   // IR2最小占空比：202（对应约30%亮度）
#define LIGHT_PIN_PWM_50P   502   // IR2 50%占空比：502（对应50%亮度）

/************************** IR（红外）PWM时间参数（单位：秒） **************************/
#define IR2_PWM_KEEP_TIME  15  // IR2 PWM某亮度等级的保持时间：15秒
//#define IR1_PWM_100_TIME  15  // IR1 100%亮度保持时间（预留/未使用）
#define IR1_PWM_70_TIME    30  // IR1 70%亮度保持时间：30秒
#define IR1_PWM_20_TIME    50  // IR1 20%亮度保持时间：50秒

/************************** 休眠/低电压检测时间参数 **************************/
#define ENTER_SLEEP_TIME   3    // 进入休眠的倒计时时间：3秒（无操作3秒后休眠）
#define READ_LVD_TIME      20   // 低电压（LVD）检测间隔：20秒（定期检测电池电压）

/************************** 新增LVD闪烁5秒控制变量 **************************/
unsigned char lvd_boot_lock_flag = 0; // LVD开机锁定标志（1=电压低禁止开机）
unsigned char lvd_flash_5s_cnt = 0;   // LVD灯5秒闪烁计时计数器（单位：秒）
unsigned char lvd_flash_5s_flag = 0;  // LVD灯5秒闪烁使能标志（1=正在闪烁）

/************************** 定时器初始值定义 **************************/
#define SET_TIME0_VALUE    0x85  // 定时器0初始值：0x85（用于5ms基础计时/按键扫描）
#define SET_TIME1_L_VALUE  0xEA  // 定时器1低8位初始值：0xEA；高2位=3，组合为0x3EA=1002（PWM时基）

/************************** 全局计时变量（定时器中断累加） **************************/
unsigned char time_cnt=0;     // 基础计时计数器（每5ms+1，用于按键防抖、LED闪烁）
unsigned char time_cnt2=0;    // 秒级计时计数器（每200次time_cnt=1秒，用于秒级逻辑）
unsigned char slee_time=10;   // 休眠倒计时计数器（初始10秒，无操作递减到0触发休眠）
unsigned char led_cnt=0;      // LED闪烁计时计数器（控制LVD指示灯/灯光闪烁频率）
unsigned char led_cnt2=0;     // LVD检测计时计数器（累计到20秒触发一次低电压检测）

/************************** 按键2相关变量（独立按键） **************************/
unsigned char key2_cnt=0;     // 按键2防抖计数（累计到KEY_STABLE_TIME判定为有效按键）
unsigned char key2_num=0;     // 按键2状态标识（存储短按/长按/双击等事件码）
unsigned char key2_lock_flag=0;// 按键2锁定标志（防止重复触发，按下后锁定，释放后解锁）
unsigned char key2_short_flag=0;// 按键2短按标志（标记已检测到短按）
unsigned char key2_long_flag=0;// 按键2长按标志（标记已检测到长按）
unsigned char key2_cnt1=0;    // 按键2辅助计数（用于双击/三连击的间隔计时）
unsigned char key2_presss_cnt=0;// 按键2按压次数（统计短按次数，用于双击/三连击判定）

/************************** 按键3相关变量（矩阵/组合按键） **************************/
unsigned char key3_cnt=0;     // 按键3防抖计数（累计到KEY_STABLE_TIME判定为有效按键）
unsigned char key3_num=0;     // 按键3状态标识（存储短按/长按/双击等事件码）
unsigned char key3_lock_flag=0;// 按键3锁定标志（防止重复触发）
unsigned char key3_short_flag=0;// 按键3短按标志（标记已检测到短按）
unsigned char key3_long_flag=0;// 按键3长按标志（标记已检测到长按）
unsigned char key3_cnt1=0;    // 按键3辅助计数（用于双击/三连击的间隔计时）
unsigned char key3_presss_cnt=0;// 按键3按压次数（统计短按次数，用于双击/三连击判定）

/************************** IR2（红外2）PWM控制变量 **************************/
unsigned short IR2_PWM_duty=0;// IR2 PWM占空比（10位值，0~1023，控制红外亮度）
unsigned char IR2_PWM_time=0; // IR2 PWM亮度保持时间计数器（累计到设定值切换亮度等级）
unsigned char IR2_state=0;    // IR2工作状态（0=关闭，1=100%亮度，2=70%亮度等）

/************************** IR3（红外3）状态变量 **************************/
unsigned char IR3_state=0;    // IR3工作状态（0=关闭，1=开启，扩展红外通道）
unsigned short IR3_PWM_duty=0;// IR3 PWM占空比（10位值，0~1023，控制红外亮度）
unsigned char IR3_PWM_time=0; // IR3 PWM亮度保持时间计数器（累计到设定值切换亮度等级）
/************************** 低电压检测（LVD）相关变量 **************************/
unsigned char LVD_dect_flag=0;// 低电压检测标志（1=检测到低电压，0=电压正常）
unsigned char LVD_read_flag=0;// 低电压检测请求标志（1=需要执行LVD检测，0=无需检测）
unsigned char enter_sleep_flag=0;// 进入休眠标志（1=触发休眠，0=正常工作）

/************************** 按键3扩展状态变量（矩阵扫描） **************************/
unsigned char key3_state=0;   // 按键3当前状态（存储扫描到的按键位数据）
unsigned char key3_pos=0;     // 按键3当前位置标识（标记按下的是KEY31/32/33）
unsigned char key3_pre_pos=0; // 按键3上一次位置标识（对比判断按键是否变化）
unsigned char key3_change_flag=0;// 按键3状态变化标志（1=按键位置/状态改变）

/************************** 按键2扩展状态变量 **************************/
unsigned char key2_state=0;   // 按键2当前状态（0=释放，1=按下）
unsigned char key2_change_flag=0;// 按键2状态变化标志（1=按键状态改变）

/************************** 闪烁/状态缓存变量 **************************/
unsigned char IR_flash_flag=0; // 红外闪烁标志（1=红外进入闪烁模式，0=常亮/关闭）
unsigned char light_flash_flag=0;// 灯光闪烁标志（1=灯光进入闪烁模式，0=常亮/关闭）
unsigned char IR2_pre_state=0; // IR2上一状态（缓存切换前的状态，用于状态恢复）
unsigned char IR3_pre_state=0; // IR3上一状态（缓存切换前的状态，用于状态恢复）
unsigned char LVD_27_flag=0;   // 2.7V低电压标志（1=电压<2.7V，触发保护逻辑）
unsigned char read_adc_flag=0; // ADC读取请求标志（1=需要读取ADC/检测LVD，0=无需读取）
//enum IR1{ //IR
// IR1_OFF,
// IR1_100_ON
//};

/************************** 枚举类型定义（状态/事件/功能标识） **************************/

enum IR3{
 IR3_OFF,          // 灯光关闭状态
 IR3_100_ON,       // 灯光100%亮度常亮状态
 IR3_70_ON,        // 灯光70%亮度常亮状态
 IR3_20_ON,        // 灯光20%亮度常亮状态
 IR3_FLASH_ON      // 灯光闪烁状态
};

enum GIR{ 
 GIR_OFF,          // 绿色红外关闭状态
 GIR_100_ON,       // 绿色红外100%亮度常亮状态
 GIR_FLASH_ON      // 绿色红外闪烁状态
};

enum KEY{
 KEY_SHORT=1,      // 按键短按事件（值=1）
 KEY_LONG,         // 按键长按事件（值=2，自动递增）
 KEY_DOUBLE,       // 按键双击事件（值=3）
 KEY_LONG_REL,     // 按键长按释放事件（值=4）
};

enum KEY3{
 KEY_OFF=1,        // 功能关闭模式（值=1）
 KEY_IR1,          // 仅红外1开启模式（值=2）
 KEY_LIGHT1_IR1,   // 灯光1+红外1同时开启模式（值=3）
 KEY_LIGHT1        // 仅灯光1开启模式（值=4）
};

enum KEY2{
 OFF_STATE,        // 按键2释放（关闭）状态（值=0）
 ON_STATE,         // 按键2短按开启状态（值=1）
 DOUBLE_STATE,     // 按键2双击状态（值=2）
 LONG_STATE,       // 按键2长按中状态（值=3）
 LONG_REL_STATE    // 按键2长按释放状态（值=4）
};

//void key1_scan(void);
void key2_scan(void);//独立开关
void key3_scan(void);//旋钮开关
void key_scan(void);
void init_parameter(void);//唤醒休眠
void key_handle(void);//按键实现函数
//void IR_OFF(void);
void wakeup_init(void);//唤醒初始化
void IR2_Switch(void);//WPM识别
//void IR1_PWM(void);
void SET_LIGHT_PWM(unsigned short duty,unsigned char on_flag);//
void Turn_off_PWM1(void);
//void SET_PWM1_flash(void);
//void LVD_init(void);
void read_LVD(void);//
//void key1_power_off(void);
//void key2_power_off(void);
//void key3_power_off(void);
//void SET_PWM2_flash(void);
//void SET_PWM1(unsigned short duty);
//void Turn_off_PWM2(void);
//void key2_function(void);
//void LVD_LED_handle(void);
void key_power_off(void);//
void SET_Green_IR_flash(void);//PWM闪烁
void SET_LIGHT_PWM_flash(void);//PWM闪烁
void Turn_off_GIR_PWM(void);//关闭绿色激光pwm
void Turn_off_light_PWM(void);//关闭手电pwm
void ON_LONG_state_function(unsigned char state_flag);//长按闪烁或者常亮
void LVD_handle(void);//LVD标志位执行函数

void delay_us(int count)//1=40us
{
  for(;count>0;count--);
}

void delay_ms(int count)//1ms
{
  int i;
  for(;count>0;count--)
  {
    for(i=0;i<100;i++);
  }
}
//! interrupt service routine
void isr(void) __interrupt(0)
{
	//if(INTFbits.T1IF)   //1ms
	//{ 

		
	//	INTF= (char)~(C_INT_TMR1);			// Clear T1IF flag bit	
	//}
	
	if(INTFbits.T0IF)
	{ 
	    TMR0 = SET_TIME0_VALUE;
		//PORTB ^= (1<<3);						// PB0 Toggle
		//IR1_PWM();
		time_cnt++;
		if(time_cnt>=5)  //5ms
		{
		  time_cnt=0;	
//		  PORTB ^= (1<<1);					// PB1 Toggle
		  key_scan();		  

		  if((LVD_dect_flag)&&((IR2_state!=IR3_OFF)||(IR3_state!=GIR_OFF))&&(!lvd_flash_5s_flag))
		  {
		    led_cnt++;	
		    if(led_cnt>=100)
		    {
		      led_cnt=0;
		      //PORTB ^= (1<<3);
		      LVD_LED_PIN=!LVD_LED_PIN;
		    }
		  }

		   if(lvd_flash_5s_flag)
		  {
		    led_cnt++;
		    if(led_cnt>=100)  // 500ms翻转一次（1秒闪烁1次）
		    {
		      led_cnt=0;
		      LVD_LED_PIN=!LVD_LED_PIN;
		    }
		  }

		  time_cnt2++;
		  if(time_cnt2>=200)//1s
		  {
		     time_cnt2=0;
		     IR2_Switch();		     
		     if((IR2_state!=IR3_OFF)||(IR3_state!=GIR_OFF))
		     {
		       led_cnt2++;
		       if(led_cnt2>=READ_LVD_TIME)
		       {
		         led_cnt2=0;
		         //read_LVD();
		         read_adc_flag=1;
		       }
		     }

			  if(lvd_flash_5s_flag)
		     {
		       lvd_flash_5s_cnt--;
		       if(lvd_flash_5s_cnt == 0)
		       {
		         lvd_flash_5s_flag = 0;  // 5秒结束，停止闪烁
		         LVD_LED_PIN = 1;        // 熄灭LVD灯
		       }
		     }
			 
		     if(slee_time>0)
		     {
		        slee_time--;
		        if(slee_time==0)
		        {
		           if(key2_state==OFF_STATE)
		           {
		              enter_sleep_flag=1;
		           }
		        }		     
		     }
		  }
		  
		}		
				
		INTF= (char)~(C_INT_TMR0);			// Clear T0IF flag bit		
	}	
	
    if(INTFbits.PABIF)
    {
        INTFbits.PABIF = 0;					// Clear PABIF(PortB input change interrupt flag bit)
        key_scan();
    }	
	//if(INTFbits.WDTIF)
	//{ 
	//	PORTB ^= (1<<2);					// PB2 Toggle
	//	INTF= (char)~(C_INT_WDT);			// Clear WDTIF flag bit		
	//}	

}
void main(void)
{
    DISI();
//;Initial GPIO  
//   ; PORTB I/O state
//	 ; PB3 ~ PB2 set input mode and enable pull-low resistor
//	 ; PB1 ~ PB0 set open-drain output mode   
//	BODCON = C_PB1_OD | C_PB0_OD;					// set PB1 ~ PB0 as open-drain output mode
//	ABPLCON = (char)~( C_PB3_PLB | C_PB2_PLB ); 	// Enable PB3、PB2 Pull-Low Resistor,others disable	
 //   IOSTB =  C_PB3_Input | C_PB2_Input;				// Set PB3 & PB2 to input mode,others set to output mode
 
 //   BPHCON &=~((1<<1));   //PB0 Pull-High Resistor
 //   BWUCON = C_PB1_Wakeup;
 //   BWUCON &= ~(1<<0);
    IOSTB = 0x00;   //set PB2 input,others output
    //IOSTB = 0x00;  //ALL OUTPUT
    PORTB = 0x01;                           		// all low
    //INTEDG=0;   
//   ; PORTA I/O state
//	 ; PA7 ~ PA6 set output mode 
//	 ; PA1 ~ PA0 set input mode and enable pull-high resistor	
    PCON &=~(1<<4);   //PA5 Pull-High Resistor   
  //  AWUCON = C_PA0_Wakeup|C_PA1_Wakeup;
	IOSTA = C_PA0_Input|C_PA4_Input|C_PA5_Input|C_PA7_Input;				// PA5 set input mode,others set to output mode
	AWUCON =C_PA0_Wakeup;
	APHCON = (char)~( C_PA0_PHB|C_PA4_PHB|C_PA7_PHB); 		// Enable PA4 Pull-High Resistor,others disable	
	PORTA = 0x04;									// PA4 to high,others to low
	
//;Initial Timer0	
	PCON1 = C_TMR0_Dis;						// Disable Timer0
	TMR0 = SET_TIME0_VALUE;								// Load 0x00 to TMR0 (Initial Timer0 register)
	
	T0MD = C_PS0_TMR0 | C_PS0_Div8;		// Prescaler0 is assigned to Timer0, Prescaler0 dividing rate = 1:8,clock source is instruction clock
	
////;Initial Timer1	
//	TMRH = 0;
//	TMR1 = 0xF7;							// Load 0xFA to TMR1 (Initial Timer1 register) 1/(250*(4M/4T)*4)=1ms
//	T1CR1 = C_TMR1_Reload | C_TMR1_En;      // Enable Timer1, Initial value reloaded from TMR1, Non-stop mode 
//	T1CR2 = C_TMR1_ClkSrc_Inst | C_PS1_Div4;	// Enable Prescaler1, Prescaler1 dividing rate = 1:4, Timer1 clock source is instruction clock
//;Setting Interrupt Enable Register	
	INTE =  C_INT_TMR0|C_INT_PABKey; 	// Enable Timer0、Timer1、WDT overflow interrupt	
//	INTE =  C_INT_TMR0|C_INT_TMR1;
	PCON1 = C_TMR0_En;	
	INTF = 0;   // Clear all interrupt flags
	
 //   LVD_init();	
	ENI();
	

	init_parameter();
//	IR_OFF();

//	SET_PWM1_flash();
	//IR2_PWM_duty=7;
	//SET_PWM1(692);
    while(1)
    {
        CLRWDT();//上电执行CLRWDT指令将清除WDT、预分频器 0。并设置/ TO标志位为 1。
        //delay_ms(10);  
        //PORTB ^= (1<<1);
       LVD_handle();        
       key_handle();
//       LVD_LED_handle();
       if(enter_sleep_flag==1)
       {
//          PORTAbits.PA4=1;
 		  PCONbits.WDTEN = 0;						// disable WDT         
          UPDATE_REG(PORTA);					// Read PORTA Data buffer
          //UPDATE_REG(PORTB);					// Read PORTA Data buffer         
          enter_sleep_flag=0;
          SLEEP();							// 1. Execute instruction to enters Halt mode (from Normal mode)
         // INTFbits.PABIF = 0;
//          PORTAbits.PA4=0;
          delay_ms(1);
		 init_parameter();
        //OSCCR = HALT_MODE | FHOSC_SEL		// 2. Set OSCCR register to enters Halt mode (from Normal mode) 	
//        OSCCR = C_FHOSC_Sel;
         PCONbits.WDTEN = 1;						// enable WDT          
       }

                       
    }
}

void wakeup_init(void)
{
//	IR1_state=IR1_OFF;
	IR2_state=IR3_OFF;
	IR3_state=GIR_OFF;
	//key1_num=0;
	//key1_cnt=0;
	//key1_lock_flag=0;
	time_cnt=0;
	enter_sleep_flag=0;
	time_cnt2=0;
	//key1_short_flag=0;
	//key1_long_flag=0;
	//key1_cnt1=0;
	//key1_presss_cnt=0;
	LVD_dect_flag=0;
	led_cnt=0;
	led_cnt2=0;
 	key2_cnt=0;
 	key2_num=0;
 	key2_lock_flag=0;
 	key2_short_flag=0;
 	key2_long_flag=0;
	key2_cnt1=0;
	key2_presss_cnt=0;	
	IR2_state=0;
//	IR2_time=0;
	IR3_state=0;
 	key3_cnt=0;
 	key3_num=0;
 	key3_lock_flag=0;
 	key3_short_flag=0;
 	key3_long_flag=0;
	key3_cnt1=0;
	key3_presss_cnt=0;
	LVD_read_flag=0;
	key3_state=1;
	key3_pos=0;		
	key3_pre_pos=0;	
	key3_change_flag=0;	
	key2_state=0;
	key2_change_flag=0;
	IR_flash_flag=0;
	light_flash_flag=0;
	IR2_pre_state=IR2_state;//上一状态赋予
	IR3_pre_state=IR3_state;//上一状态赋予
	LVD_27_flag=0;
	read_adc_flag=0;	
}
void init_parameter(void)
{
	wakeup_init();
	slee_time=ENTER_SLEEP_TIME;
	// 上电/唤醒时检测电压
	read_LVD();
}
//void key1_scan(void)
//{
//  if(KEY_1==1)//按键1松开
//  {
//    key1_lock_flag=0;
//	key1_cnt=0; 
//	if(key1_short_flag)
//	{
//		 if(key1_presss_cnt>0)
//		 {
//			key1_cnt1++;
//			if(key1_cnt1>=DOUBLE_KEY_TIME)
//			{
//				if(key1_presss_cnt==1)
//				{
//				  key1_num=KEY1_SHORT;	//单击			
//				}
//		  //      else if(key1_presss_cnt==2)
//				//{
//				//	key1_num=KEY1_DOUBLE; //双击
//				//	//key1_presss_cnt=0; 
//				//}				
//				key1_cnt1=0;
//				key1_presss_cnt=0;
//				key1_short_flag=0;
//			}			
//		 }		
//	}
//	else if(key1_long_flag)
//	{
//	  key1_long_flag=0;
//	  key1_num=KEY1_LONG_REL;
//	}
//  }	
//  else if(key1_lock_flag==0)//按键按下
//  {
//	  key1_cnt++;
//	  if(key1_cnt>=KEY_STABLE_TIME)
//	  { 
//		 key1_cnt=0;
//		 key1_cnt1=0;
//		 key1_lock_flag=1;
//		 key1_short_flag=1;
//		 key1_long_flag=0;
////		 key1_num=KEY1_SHORT;	//单击
//         key1_presss_cnt++;
//   //      if(key1_presss_cnt==1)
//		 //{
//			//key1_num=KEY1_SHORT; 单击
//			//key1_presss_cnt=0; 
//		 //}			 
//	  }	  
//  }
//  else if((key1_cnt<LONG_KEY_TIME)&&(key1_long_flag==0))
//  {
//	key1_cnt++;  
//  }
//  else if(key1_long_flag==0)
//  {
//		 key1_num=KEY1_LONG;//长按
//		 key1_cnt=0;
//		 key1_cnt1=0;
//		 key1_lock_flag=1;
//		 key1_short_flag=0;		  
//		 key1_presss_cnt=0;	
//  }
//}
void key2_scan(void)
{
  if(KEY_2==1)//按键2松开
  {
    key2_lock_flag=0;
	key2_cnt=0; 
	if(key2_short_flag)
	{
		 //if(key2_presss_cnt>0)
		 //{
			key2_cnt1++;
			if(key2_cnt1>=DOUBLE_KEY_TIME)
			{
				//if(key2_presss_cnt==1)
				//{
				// key2_num=KEY2_SHORT;	//单击			
				//}
		  //      else 
		  //      if(key2_presss_cnt==2)
				//{
				//	key2_num=KEY_DOUBLE; //双击
				//	//key2_presss_cnt=0; 
				//}
				
				key2_cnt1=0;
				//key2_presss_cnt=0;
				key2_short_flag=0;
			}			
//		 }		
	}
	else if(key2_long_flag)
	{
	  key2_long_flag=0;
	  key2_num=KEY_LONG_REL;
	}
  }	
  else if(key2_lock_flag==0)//按键按下
  {
	  key2_cnt++;
	  if(key2_cnt>=KEY_STABLE_TIME)
	  { 
		 key2_cnt=0;
		 key2_cnt1=0;
		 key2_lock_flag=1;
		 key2_short_flag=1;
		 key2_long_flag=0;
		// key2_num=key2_SHORT;	//单击
         key2_presss_cnt++;
         if(key2_presss_cnt==1)
		 {
			key2_num=KEY_SHORT; //单击
			//key1_presss_cnt=0; 
			IR2_pre_state=IR2_state;
			IR3_pre_state=IR3_state;
		 }  
		 else if(key2_presss_cnt==2)
		 {
		    key2_num=KEY_DOUBLE; //双击
			key2_presss_cnt=0; 
		 }		 
	  }	  
  }
  else if((key2_cnt<LONG_KEY_TIME)&&(key2_long_flag==0))
  {
	key2_cnt++;  
  }
  else if(key2_long_flag==0)
  {
		 key2_num=KEY_LONG;//长按
		 key2_cnt=0;
		 key2_cnt1=0;
		 key2_lock_flag=1;
		 key2_short_flag=0;		  
		 key2_presss_cnt=0;	
  }
}
void key3_scan(void)
{
        if(KEY_31==0)
        {
           key3_pos=KEY_31_Data;       
        }        
        else if(KEY_32==0)
        {
           key3_pos=KEY_32_Data;        
        }
        else if(KEY_33==0)
        {
           key3_pos=KEY_33_Data;       
        }        
        else
        {
           key3_pos=KEY_30_Data;
        }
        
        if(key3_pos==key3_pre_pos)//相同位置则跳出
        {
           key3_cnt=0;       
           key3_lock_flag=0;
        }
        else  //位置改变
        {
            key3_lock_flag=1;
        }

    	if(key3_lock_flag==1)
   	    {
	       	key3_cnt++;
	     	  if((key3_cnt>=KEY_STABLE_TIME)&&(key3_pos!=KEY_30_Data))
	    	  {
	        	key3_cnt=0;
	        	key3_lock_flag=0; 
						
		        if(KEY_31==0)
		        {
		           key3_state=KEY_IR1;       
		        }        
		        else if(KEY_32==0)
		        {
		           key3_state=KEY_LIGHT1_IR1;       
		        }
		        else if(KEY_33==0)
		        {
		           key3_state=KEY_LIGHT1;       
		        }        
		        //else
		        //{
		        //  key3_state=KEY_OFF;		        
		        //}
						
				key3_pre_pos=key3_pos;
				key3_change_flag=1;	
				if((key2_state==DOUBLE_STATE)&&(key3_state!=KEY_OFF)) //change to on state when change k2
				{
					key2_state=ON_STATE;
					light_flash_flag=0;
					IR_flash_flag=0;							
				}							
    		 }
     		 else if((key3_cnt>=KEY_OFF_STABLE_TIME)&&(key3_pos==KEY_30_Data))
    		 {
 	        	 key3_cnt=0;
	        	 key3_lock_flag=0;   		 
    		     key3_state=KEY_OFF;
 				 key3_pre_pos=key3_pos;
				 key3_change_flag=1;
				 if(key2_state==DOUBLE_STATE) //change to on state when change k2
				 {
					key2_state=ON_STATE;
					light_flash_flag=0;
					IR_flash_flag=0;							
				}				 
    		 }     		 
  		}
}
void key_scan(void)
{
  //if((IR2_state==IR2_OFF)&&(IR3_state==GIR_OFF))
  //{
  //	key1_scan();
  //}
  //if(IR1_state==IR1_OFF)
  //{
  	key2_scan();  
  	key3_scan(); 
 // }
}
//void key1_function(void)
//{
//  switch(key1_num)
//  {
//    case KEY1_SHORT:
//         key1_num=0;   
//		 if(IR1_state==IR1_OFF)
//		 {
//		   IR1_state=IR1_100_ON;
//		 }
//		 else
//		 {
//		   IR1_state=IR1_OFF;
//		 }
//		 switch(IR1_state)
//		 {
//		   case IR1_OFF:
//		         key1_power_off();	 
//		   break;
//		   case IR1_100_ON:
//		         if(LVD_read_flag==0)
//		         {
//		            LVD_read_flag=1;
//		  		 	read_LVD();
//		  		 }
//		  		 IR_PWM_PIN=1;
//				 IR_LED_PIN=0;
//		   break;	   	   
//		   default:
//		   break;
//		 }		 
//	 break;
//  //  case KEY1_DOUBLE:          
//  //         key1_num=0; 
//	 //break;	 
//    case KEY1_LONG:
//           //key1_num=0;
//           if(key1_long_flag==0)
//           {
//           	   key1_long_flag=1;
//		         if(LVD_read_flag==0)
//		         {
//		            LVD_read_flag=1;
//		  		 	read_LVD();
//		  		 }
//			   IR1_state=IR1_100_ON;
//		  	   IR_PWM_PIN=1;
//			   IR_LED_PIN=0;	
//		   }
//	 break;	 
//    case KEY1_LONG_REL:
//           key1_num=0;
//		   key1_power_off();
//	 break;	
//	 default:
//	 break;
//   }
//}
void key2_function(void)
{
  switch(key2_num)
  {
    case KEY_SHORT:
         key2_num=0;
         // 新增：电压<3V时，禁止开机
         if(lvd_boot_lock_flag)
         {
           return; // 直接返回，不执行开机逻辑
         }
         if(key2_state!=OFF_STATE)
         {
           key2_state=OFF_STATE;
         }
         else
         {
            key2_state=ON_STATE;
         }
		 key2_change_flag=1;
	 break;
    case KEY_DOUBLE:          
           key2_num=0; 
            if((key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
            {
             key2_state=DOUBLE_STATE;
		     key2_change_flag=1;
		   }
	 break;	 
    case KEY_LONG:
           if(key2_long_flag==0)
           {
				if(key2_state==ON_STATE)
				{
           	      key2_long_flag=1;									 
				}
				else
			   {
	               key2_state=LONG_STATE;          
	           	   key2_long_flag=1;	
				   key2_change_flag=1;
			   }
		    }
	 break;	 
    case KEY_LONG_REL:
           key2_num=0;
           key2_state=LONG_REL_STATE;
		   key2_change_flag=1;
	 break;	
	 default:
	 break;
  }
}
void key3_function(void)
{
  if((key2_change_flag)||(key3_change_flag))
  {
      key2_change_flag=0;
      key3_change_flag=0;
      
 		if((key2_state!=OFF_STATE)&&(key2_state!=LONG_REL_STATE))
		{
					 read_LVD();
					 if(LVD_27_flag || lvd_boot_lock_flag)
					{
						//LVD_27_flag=0;		
						return;
					}	

		}       
	  switch(key2_state)
	  {
	    case OFF_STATE:
	            key_power_off();
			    if(IR3_state==IR3_FLASH_ON)
				{
					light_flash_flag=1;
				}
				else
				{
					light_flash_flag=0;
				}
			    if(IR2_state==GIR_FLASH_ON)
				{
					IR_flash_flag=1;
				}
				else
				{
					IR_flash_flag=0;
				}							
 	            IR2_state=IR3_OFF;
			    IR3_state=GIR_OFF;	 
				LVD_read_flag=0;							
	           slee_time=ENTER_SLEEP_TIME;
		 break;
	    case ON_STATE:
	    //case LONG_STATE:
	    		light_flash_flag=0;
	    		IR_flash_flag=0;
	          ON_LONG_state_function(1);
		 break;	 
	    case DOUBLE_STATE:  	
     ////key2_state=KEY_LIGHT1_IR1;		
 	          if((key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
	          { 
	             key_power_off();
		     //    if(LVD_read_flag==0)
		     //    {
		     //       LVD_read_flag=1;
		  		 //	read_LVD();
		  		 //}	             
			  }							
	           if(key3_state==KEY_IR1)
	          { 							
	            IR_CTRL_PIN=0;//IR1	
							
	            if(IR_flash_flag==0)
	            {
		            SET_Green_IR_flash();
					IR2_state=GIR_FLASH_ON;
		            //IR1_flash_flag=1;
	            }
	            else
	            {
					IR2_state=GIR_100_ON;
	                //IR1_flash_flag=0;
	               // Turn_off_GIR_PWM();
	            	IR_PWM_PIN=1;             
	            }
	            IR2_pre_state=IR2_state;
	          }
	          else if(key3_state==KEY_LIGHT1_IR1)
	          {		          
	            if(light_flash_flag==0)
	            {
				   IR3_state=IR3_FLASH_ON;
				   IR2_state=GIR_FLASH_ON;
	               IR2_PWM_duty=IR2_PWM_MID;
				   SET_LIGHT_PWM(IR2_PWM_duty,1); 
				   delay_ms(4);
	               IR_CTRL_PIN=0;//IR1	               
	               IR_PWM_PIN=1;	               
									//IR1_flash_flag=1;

	            }
	            else
	            {
									//IR1_flash_flag=0;	            
	                //Turn_off_GIR_PWM();
	                //Turn_off_light_PWM();
	            	IR3_state=IR3_100_ON; //light1           
					IR2_PWM_duty=IR2_PWM_MIN;  
					//IR2_PWM_time=IR2_PWM_KEEP_TIME;
					SET_LIGHT_PWM(IR2_PWM_duty,1); 
					delay_ms(4);					
	                IR2_state=GIR_100_ON;
	                IR_CTRL_PIN=0;//IR1
	            	IR_PWM_PIN=1;					
	            }
	            IR2_pre_state=IR2_state;
	            IR3_pre_state=IR3_state;
	          }
	          else if(key3_state==KEY_LIGHT1)
	          {
	            if(light_flash_flag==0)
	            {
				   IR3_state=IR3_FLASH_ON;								
	               IR2_PWM_duty=IR2_PWM_MID;
				   SET_LIGHT_PWM(IR2_PWM_duty,1); 
				   delay_ms(4);               
	            }
	            else
	            {
					LIGHT_PIN=1;								
	            	IR3_state=IR3_100_ON; //light1           
					IR2_PWM_duty=IR2_PWM_MIN;  
					//IR2_PWM_time=IR2_PWM_KEEP_TIME;
					SET_LIGHT_PWM(IR2_PWM_duty,1); 					   
	            }
	            IR3_pre_state=IR3_state;
	          } 					
		 break;	 
	  //  case LONG_STATE:
	  //  	  if((key3_state==KEY_IR1)||(key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
	  //  	  {
	  //          key_power_off();
		 //        if(LVD_read_flag==0)
		 //        {
		 //           LVD_read_flag=1;
		 // 		 	read_LVD();
		 // 		 }	            
	  //        }
	  //        if(key3_state==KEY_IR1)
	  //        {
			//	IR2_state=GIR_100_ON;
	  //          IR_CTRL_PIN=0;//IR1
	  //          IR_PWM_PIN=1;           
	  //        }
	  //        else if(key3_state==KEY_LIGHT1_IR1)
	  //        {
	  //          IR_CTRL_PIN=0;//IR1
	  //          IR_PWM_PIN=1; 
	            
	  //          IR3_state=IR3_100_ON; //light1           
			//	IR2_PWM_duty=IR2_PWM_MAX;  
			//	IR2_PWM_time=IR2_PWM_KEEP_TIME;
			//	SET_LIGHT_PWM(IR2_PWM_duty);  		    
	  //        }
	  //        else if(key3_state==KEY_LIGHT1)
	  //        {
	  //          IR3_state=IR3_100_ON; //light1           
			//	IR2_PWM_duty=IR2_PWM_MAX;  
			//	IR2_PWM_time=IR2_PWM_KEEP_TIME;
			//	SET_LIGHT_PWM(IR2_PWM_duty);   	
	  //        }	    
		 //break;
	    case LONG_STATE:
	           ON_LONG_state_function(0);
		 break;		 
	    case LONG_REL_STATE:
	    	slee_time=ENTER_SLEEP_TIME;
	        key2_state=OFF_STATE;
	        key_power_off();
	        light_flash_flag=0;
	        IR_flash_flag=0;			
			IR2_state=IR3_OFF;
			IR3_state=GIR_OFF;
			LVD_read_flag=0;            
		 break;	
		 default:
		 break;
	  }
  }
}

void key_handle(void)
{
 //  key1_function();
   key2_function();
   key3_function();  
}
//void IR_OFF(void)
//{
//  G_IR_PWM_PIN=0;
//  G_IR_CTRL_PIN=1;
//  LIGHT_PIN=0;
//}
void IR2_Switch(void)
{
    // if((IR3_state==IR3_OFF)||(IR3_state==IR3_FLASH_ON))
    // {
    //   return;
    // }
	// if(IR2_PWM_time>0)
	// {
	// 	IR2_PWM_time--;
	// 	if(IR2_PWM_time==0)
	// 	{
	// 	    if(IR3_state==IR3_100_ON)
	// 	    {
	// 	         IR3_state=IR3_70_ON;
	// 	        // IR1_PWM_high_cnt=0;
	// 	    }
	// 	     else if(IR3_state==IR3_70_ON)
	// 	     {
	// 	          IR3_state=IR3_20_ON;
	// 	          //IR1_PWM_high_cnt=0;
	// 	     }
	// 	 }		     
	// }
	// else if(IR3_state==IR3_70_ON)
	// {
	//   if(IR2_PWM_duty>IR2_PWM_MID)
	//   {
	//      IR2_PWM_duty-=10;
	//      SET_LIGHT_PWM(IR2_PWM_duty,0);
	//   }
	//   else 
	//   {
	//      IR2_PWM_time=IR2_PWM_KEEP_TIME;
	//   }
	// }
	// else if(IR3_state==IR3_20_ON)
	// {
	//   if(IR2_PWM_duty>IR2_PWM_MIN)
	//   {
	//      IR2_PWM_duty-=10;
	//      SET_LIGHT_PWM(IR2_PWM_duty,0);
	//   }
	// }	
}
void SET_Green_IR_flash(void)
{
    //SET_PWM1(484);
	TMRH  = C_TMR2_Data_b9 | C_TMR2_Data_b8 | C_PWM2_Duty_b8;
	TMR2  = 0xc7;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	PWM2DUTY =0xE3;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H ) 
    T2CR2	 = C_PS2_Div128 | C_TMR2_ClkSrc_Inst;	// Prescaler 1:1 , Timer1 clock source is instruction clock
    T2CR1	 = C_PWM2_En | C_PWM2_Active_Hi | C_TMR2_Reload | C_TMR2_En;	// Enable PWM1 , Active_High , Non-Stop mode ,reloaded from TMR1[9:0] , enable Timer1    
}
void SET_LIGHT_PWM_flash(void)
{
    //SET_PWM1(484);
	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8 | C_PWM1_Duty_b8;
	TMR1  = 0xc7;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	PWM1DUTY =0xE3;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H ) 
    T1CR2	 = C_PS1_Div64 | C_TMR1_ClkSrc_Inst;	// Prescaler 1:1 , Timer1 clock source is instruction clock
    T1CR1	 = C_PWM1_En | C_PWM1_Active_Hi | C_TMR1_Reload | C_TMR1_En;	// Enable PWM1 , Active_High , Non-Stop mode ,reloaded from TMR1[9:0] , enable Timer1	    
}
void SET_LIGHT_PWM(unsigned short duty,unsigned char on_flag)
{
    // Initial Timer 1 & PWM1/2 control register 
    if(duty>1023)
    {
        duty=1023;
    }
    if(duty<256)
    {
		TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8;
	    TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	    PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
    }
    else if((duty>=256)&&(duty<512))
    {
		TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8|C_PWM1_Duty_b8;
	    TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	    duty-=256;
	    PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
    }   
    else if((duty>=512)&&(duty<768))
    {
		TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8|C_PWM1_Duty_b9;
	    TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	    duty-=512;
	    PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
    }    
    else 
    {
		TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8|C_PWM1_Duty_b8|C_PWM1_Duty_b9;
	    TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	    duty-=768;	    
	    PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
    }   
    if(on_flag)
    {    
       T1CR2 = C_PS1_Dis | C_TMR1_ClkSrc_Inst;	// Prescaler 1:1 , Timer1 clock source is instruction clock   
    //T1CR2	 = C_PS1_Div2 | C_TMR1_ClkSrc_Inst;	// Prescaler 1:1 , Timer1 clock source is instruction clock
       T1CR1 = C_PWM1_En | C_PWM1_Active_Hi | C_TMR1_Reload | C_TMR1_En;	// Enable PWM1 , Active_High , Non-Stop mode ,reloaded from TMR1[9:0] , enable Timer1  
    }
}
void Turn_off_light_PWM(void)
{
  T1CR1&=~(1<<7); //disable PWM1
  T1CR1&=~(1<<0);  //disable TIMER1 
//  IR_OFF();
//	LIGHT_PIN=0;
}
void Turn_off_GIR_PWM(void)
{
  T2CR1&=~(1<<7); //disable PWM5
  T2CR1&=~(1<<0);  //disable TIMER5 
//  IR_OFF();
}
//void key1_power_off(void)
//{
//  slee_time=ENTER_SLEEP_TIME;
//  IR1_state=IR1_OFF;
////  LVD_dect_flag=0;
//  IR_PWM_PIN=0;
//  IR_LED_PIN=1;
////  LVD_LED_PIN=1;//led
//}
void key_power_off(void)
{
  Turn_off_light_PWM(); 
  Turn_off_GIR_PWM();
  LIGHT_PIN=0; 
  IR_CTRL_PIN=1;
  IR_PWM_PIN=0; 
  LVD_LED_PIN=1;//led
}
//void key2_power_off(void)
//{
//  slee_time=ENTER_SLEEP_TIME;
//  IR2_state=IR2_OFF;
////  LVD_dect_flag=0;
//  Turn_off_PWM1(); 
//  LIGHT_PIN=0;
////  LVD_LED_PIN=1;//led
//}
//void key3_power_off(void)
//{
//  slee_time=ENTER_SLEEP_TIME;
//  IR3_state=GIR_OFF;
////  LVD_dect_flag=0;
//  Turn_off_PWM2(); 
////  IR_OFF();
//  G_IR_CTRL_PIN=1;
//  G_IR_PWM_PIN=0;
////  LVD_LED_PIN=1;//led
//}
//void LVD_init(void)
//{
//	PCONbits.LVDEN = 1;					// Enable LVD
//	PCON1 |= C_LVD_3P0V;					// Set LVDS[2:0]=100b(3.0V), Timer0 disable
//}
void read_LVD(void)
{
     unsigned char temp=0;
     

         PCONbits.LVDEN = 0;					// Enable LVD
         PCON1&=0xE3;
	 	 PCON1 |= C_LVD_2P7V;					// Set LVDS[2:0]=100b(3.0V), Timer0 disable
   	     PCONbits.LVDEN = 1;					// Enable LVD	 	 
		 delay_ms(2);
	     temp=PCON1 & 0x40;
	     if(temp)
	     {
 		    LVD_27_flag=0; 
	     }
	     else
	     {
			    LVD_27_flag=1;
		        slee_time=ENTER_SLEEP_TIME;	
		        if(key2_state!=OFF_STATE)
		        {
			        key2_state=OFF_STATE;
			        key3_state=KEY_OFF;
					  Turn_off_light_PWM(); 
					  Turn_off_GIR_PWM();
					  LIGHT_PIN=0; 
					  IR_CTRL_PIN=1;
					  IR_PWM_PIN=0; 
					  LVD_LED_PIN=1;//led
			        light_flash_flag=0;
			        IR_flash_flag=0;			
					IR2_state=IR3_OFF;
					IR3_state=GIR_OFF;
					LVD_read_flag=0; 
				}
			   return;	     
	     }
         PCONbits.LVDEN = 0;					// Enable LVD
         PCON1&=0xE3;
	 	 PCON1 |= C_LVD_3P0V;					// Set LVDS[2:0]=100b(3.0V), Timer0 disable
   	     PCONbits.LVDEN = 1;					// Enable LVD	
   	     delay_ms(2);		
     
     temp=PCON1 & 0x40;
   
     if(temp)
     {
       LVD_dect_flag = 0;
       LVD_LED_PIN=1;
	   lvd_boot_lock_flag = 0;  // 电压≥3V，解除开机锁定
       lvd_flash_5s_flag = 0;   // 停止5秒闪烁
       lvd_flash_5s_cnt = 0;    // 重置闪烁计时
     }
     else
     {
       led_cnt=0;     
       LVD_dect_flag = 1;
	   lvd_boot_lock_flag = 1;  // 电压<3V，置位开机锁定
       lvd_flash_5s_flag = 1;   // 启动5秒闪烁
       lvd_flash_5s_cnt = 5;    // 初始化5秒计时（单位：秒）
       LVD_LED_PIN=0;           // 先点亮LED，后续进入闪烁逻辑
	   
	   LVD_dect_flag = 0;
       LVD_LED_PIN=1;
	   lvd_boot_lock_flag = 0;  // 电压≥3V，解除开机锁定
       lvd_flash_5s_flag = 0;   // 停止5秒闪烁
       lvd_flash_5s_cnt = 0;    // 重置闪烁计时
     }
     led_cnt2=0;
}
//void LVD_LED_handle(void)
//{
//  if(LVD_read_flag)
//  {
//    if((IR2_state==IR3_OFF)&&(IR3_state==GIR_OFF))
//    {
//      LVD_read_flag=0;
//      LVD_dect_flag = 0;
//      LVD_LED_PIN=1;
//    }
//  }
//}
void ON_LONG_state_function(unsigned char state_flag)
{
	    	  if((key3_state==KEY_IR1)||(key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
	    	  {
	            key_power_off();
		         if(LVD_read_flag==0)
		         {
		            LVD_read_flag=1;
		  		 	read_LVD();
		  		 }	            
	          }
			  if(LVD_27_flag)
			  {
			    return;
			  }	          
	          if(key3_state==KEY_IR1)
	          {
	            IR_CTRL_PIN=0;
	            if((state_flag)||(IR2_pre_state!=GIR_FLASH_ON))
	            {
					IR2_state=GIR_100_ON;
		           // IR_CTRL_PIN=0;//IR1
		            IR_PWM_PIN=1; 	            	      
	            }
	            else
	            {
	               IR2_state=GIR_FLASH_ON;
	               SET_Green_IR_flash();
	            }
	          }
	          else if(key3_state==KEY_LIGHT1_IR1)
	          {
				  if((state_flag)||(IR2_pre_state!=GIR_FLASH_ON))
				  {				            
			            IR3_state=IR3_100_ON; //light1           
						IR2_PWM_duty=IR2_PWM_MIN;  
						//IR2_PWM_time=IR2_PWM_KEEP_TIME;
						SET_LIGHT_PWM(IR2_PWM_duty,1);
						delay_ms(4);
				        IR2_state=GIR_100_ON;
	                    IR_CTRL_PIN=0;//IR1				        
			            IR_PWM_PIN=1;												
				  }
				  else
				  {		
 					   IR3_state=IR3_FLASH_ON;
					   IR2_state=GIR_FLASH_ON;
					   IR2_PWM_duty=IR2_PWM_MID;
					   SET_LIGHT_PWM(IR2_PWM_duty,1);
						delay_ms(4);		               
		               //SET_LIGHT_PWM_flash();
		               delay_ms(4);
	                   IR_CTRL_PIN=0;//IR1
					   IR_PWM_PIN=1;					   
		               //SET_Green_IR_flash();		               
				  }
	          }
	          else if(key3_state==KEY_LIGHT1)
	          {
				  if((state_flag)||(IR3_pre_state!=IR3_FLASH_ON))
				  {	
			            IR3_state=IR3_100_ON; //light1           
						IR2_PWM_duty=IR2_PWM_MIN;  
						//IR2_PWM_time=IR2_PWM_KEEP_TIME;
						SET_LIGHT_PWM(IR2_PWM_duty,1);				  				  
				  }
				  else
				  {
				         IR3_state=IR3_FLASH_ON;
				        IR2_PWM_duty=IR2_PWM_MID;
					   SET_LIGHT_PWM(IR2_PWM_duty,1);
						delay_ms(4);
				 }
	          }  
	          else
	          {
		        slee_time=ENTER_SLEEP_TIME;		          
		        key2_state=OFF_STATE;
		        key_power_off();
		        light_flash_flag=0;
		        IR_flash_flag=0;			
				IR2_state=IR3_OFF;
				IR3_state=GIR_OFF;
				LVD_read_flag=0;                      
	          }
}
void LVD_handle(void)
{
      if(read_adc_flag==1)
	  {
	       read_adc_flag=0;
		   read_LVD();
	   }  
}



