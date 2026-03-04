#include <NY8.h>
#include "NY8_constant.h"

#define UPDATE_REG(x)	__asm__("MOVR _" #x ",F")

//#define KEY_1  PORTAbits.PA0
#define KEY_2  PORTAbits.PA0
#define KEY_31  PORTAbits.PA7
#define KEY_32  PORTAbits.PA4
#define KEY_33  PORTAbits.PA5

#define IR_PWM_PIN   PORTBbits.PB2
#define IR_CTRL_PIN  PORTBbits.PB0
#define LVD_LED_PIN    PORTAbits.PA2
#define LIGHT_PIN      PORTBbits.PB3
//#define IR_PWM_PIN     PORTAbits.PA2
//#define IR_LED_PIN     PORTAbits.PA4
#define	KEY_33_Data			0x08			
#define	KEY_32_Data			0x04			
#define	KEY_31_Data			0x02			
#define	KEY_30_Data			0x01

#define KEY_STABLE_TIME  3  //3*5=15MS
#define DOUBLE_KEY_TIME  50
#define LONG_KEY_TIME  60
#define SHORT_KEY_TIME  12
#define KEY_OFF_STABLE_TIME  50
//
#define IR2_PWM_MAX  1002//1002 100%, 902 90%
#define IR2_PWM_MID  702
#define IR2_PWM_MIN  202
#define IR2_PWM_50P  502


#define IR2_PWM_KEEP_TIME  15//15  //S
//#define IR1_PWM_100_TIME  15
#define IR1_PWM_70_TIME  30
#define IR1_PWM_20_TIME  50

//#define KEY1_SHORT  1
//#define KEY1_LONG  2
//#define KEY1_DOUBLE  3
//#define KEY1_LONG_REL  4

//#define KEY2_SHORT  1
//#define KEY2_LONG  2
//#define KEY2_DOUBLE  3
//#define KEY2_LONG_REL  4
//#define KEY2_THREE  5

//#define KEY3_SHORT  1
//#define KEY3_LONG  2
//#define KEY3_DOUBLE  3
//#define KEY3_LONG_REL  4

#define ENTER_SLEEP_TIME  3

#define READ_LVD_TIME  20

#define SET_TIME0_VALUE  0x85
#define SET_TIME1_L_VALUE  0xEA  //high=3,0x3ea=1002

unsigned char time_cnt=0;
unsigned char time_cnt2=0;
unsigned char slee_time=10;
unsigned char led_cnt=0;
unsigned char led_cnt2=0;

//unsigned char key1_cnt=0;
//unsigned char key1_num=0;
//unsigned char key1_lock_flag=0;
//unsigned char key1_short_flag=0;
//unsigned char key1_long_flag=0;
//unsigned char key1_cnt1=0;
//unsigned char key1_presss_cnt=0;

unsigned char key2_cnt=0;
unsigned char key2_num=0;
unsigned char key2_lock_flag=0;
unsigned char key2_short_flag=0;
unsigned char key2_long_flag=0;
unsigned char key2_cnt1=0;
unsigned char key2_presss_cnt=0;

unsigned char key3_cnt=0;
unsigned char key3_num=0;
unsigned char key3_lock_flag=0;
unsigned char key3_short_flag=0;
unsigned char key3_long_flag=0;
unsigned char key3_cnt1=0;
unsigned char key3_presss_cnt=0;

//unsigned char IR1_state=0;
unsigned short IR2_PWM_duty=0;
//unsigned char IR1_PWM_high_cnt=0;
unsigned char IR2_PWM_time=0; //

unsigned char IR2_state=0;
//unsigned char IR2_time=0;

unsigned char IR3_state=0;

unsigned char LVD_dect_flag=0;
unsigned char LVD_read_flag=0;
unsigned char enter_sleep_flag=0;

unsigned char key3_state=0;
unsigned char key3_pos=0;
unsigned char key3_pre_pos=0;
unsigned char key3_change_flag=0;
unsigned char key2_state=0;
unsigned char key2_change_flag=0;
unsigned char IR_flash_flag=0;
unsigned char light_flash_flag=0;

unsigned char IR2_pre_state=0;
unsigned char IR3_pre_state=0;
unsigned char LVD_27_flag=0;
unsigned char read_adc_flag=0;
//enum IR1{ //IR
// IR1_OFF,
// IR1_100_ON
//};

enum IR3{//LIGHT
 IR3_OFF, 
 IR3_100_ON,
 IR3_70_ON,
 IR3_20_ON,
 IR3_FLASH_ON
};
enum GIR{ //Green IR
 GIR_OFF,
 GIR_100_ON,
 GIR_FLASH_ON
};
enum KEY{//LIGHT
 KEY_SHORT=1,
 KEY_LONG,
 KEY_DOUBLE,
 KEY_LONG_REL,
};
enum KEY3{
 KEY_OFF=1,
 KEY_IR1,
 KEY_LIGHT1_IR1,
 KEY_LIGHT1
};
enum KEY2{
 OFF_STATE,
 ON_STATE,
 DOUBLE_STATE,
 LONG_STATE,
 LONG_REL_STATE
};
//void key1_scan(void);
void key2_scan(void);
void key3_scan(void);
void key_scan(void);
void init_parameter(void);
void key_handle(void);
//void IR_OFF(void);
void wakeup_init(void);
void IR2_Switch(void);
//void IR1_PWM(void);
void SET_LIGHT_PWM(unsigned short duty,unsigned char on_flag);
//void Turn_off_PWM1(void);
//void SET_PWM1_flash(void);
//void LVD_init(void);
void read_LVD(void);
//void key1_power_off(void);
//void key2_power_off(void);
//void key3_power_off(void);
//void SET_PWM2_flash(void);
//void SET_PWM1(unsigned short duty);
//void Turn_off_PWM2(void);
//void key2_function(void);
//void LVD_LED_handle(void);
void key_power_off(void);
void SET_Green_IR_flash(void);
void SET_LIGHT_PWM_flash(void);
void Turn_off_GIR_PWM(void);
void Turn_off_light_PWM(void);
void ON_LONG_state_function(unsigned char state_flag);
void LVD_handle(void);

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

		  if((LVD_dect_flag)&&((IR2_state!=IR3_OFF)||(IR3_state!=GIR_OFF)))
		  {
		    led_cnt++;	
		    if(led_cnt>=100)
		    {
		      led_cnt=0;
		      //PORTB ^= (1<<3);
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
        CLRWDT();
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
	IR2_pre_state=IR2_state;
	IR3_pre_state=IR3_state;
	LVD_27_flag=0;
	read_adc_flag=0;	
}
void init_parameter(void)
{
	wakeup_init();
	slee_time=ENTER_SLEEP_TIME;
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
				key2_presss_cnt=0;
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
            if((key3_state==KEY_IR1)||(key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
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
					if(LVD_27_flag)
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
 	          if((key3_state==KEY_IR1)||(key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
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
	               SET_LIGHT_PWM_flash();
	               delay_ms(4);
	               IR_CTRL_PIN=0;//IR1	               
	               SET_Green_IR_flash();	               
									//IR1_flash_flag=1;

	            }
	            else
	            {
									//IR1_flash_flag=0;	            
	                //Turn_off_GIR_PWM();
	                //Turn_off_light_PWM();
	            	IR3_state=IR3_100_ON; //light1           
					IR2_PWM_duty=IR2_PWM_MAX;  
					IR2_PWM_time=IR2_PWM_KEEP_TIME;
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
	               SET_LIGHT_PWM_flash();               
	            }
	            else
	            {
					LIGHT_PIN=1;								
	            	IR3_state=IR3_100_ON; //light1           
					IR2_PWM_duty=IR2_PWM_MAX;  
					IR2_PWM_time=IR2_PWM_KEEP_TIME;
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
    if((IR3_state==IR3_OFF)||(IR3_state==IR3_FLASH_ON))
    {
      return;
    }
	if(IR2_PWM_time>0)
	{
		IR2_PWM_time--;
		if(IR2_PWM_time==0)
		{
		    if(IR3_state==IR3_100_ON)
		    {
		         IR3_state=IR3_70_ON;
		        // IR1_PWM_high_cnt=0;
		    }
		     else if(IR3_state==IR3_70_ON)
		     {
		          IR3_state=IR3_20_ON;
		          //IR1_PWM_high_cnt=0;
		     }
		 }		     
	}
	else if(IR3_state==IR3_70_ON)
	{
	  if(IR2_PWM_duty>IR2_PWM_MID)
	  {
	     IR2_PWM_duty-=10;
	     SET_LIGHT_PWM(IR2_PWM_duty,0);
	  }
	  else 
	  {
	     IR2_PWM_time=IR2_PWM_KEEP_TIME;
	  }
	}
	else if(IR3_state==IR3_20_ON)
	{
	  if(IR2_PWM_duty>IR2_PWM_MIN)
	  {
	     IR2_PWM_duty-=10;
	     SET_LIGHT_PWM(IR2_PWM_duty,0);
	  }
	}	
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
     }
     else
     {
       led_cnt=0;     
       LVD_dect_flag = 1;
       LVD_LED_PIN=0;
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
						IR2_PWM_duty=IR2_PWM_MAX;  
						IR2_PWM_time=IR2_PWM_KEEP_TIME;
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
		               SET_LIGHT_PWM_flash();
		               delay_ms(4);
	                   IR_CTRL_PIN=0;//IR1					   
		               SET_Green_IR_flash();		               
				  }
	          }
	          else if(key3_state==KEY_LIGHT1)
	          {
				  if((state_flag)||(IR3_pre_state!=IR3_FLASH_ON))
				  {	
			            IR3_state=IR3_100_ON; //light1           
						IR2_PWM_duty=IR2_PWM_MAX;  
						IR2_PWM_time=IR2_PWM_KEEP_TIME;
						SET_LIGHT_PWM(IR2_PWM_duty,1);				  				  
				  }
				  else
				  {
				         IR3_state=IR3_FLASH_ON;
				         SET_LIGHT_PWM_flash();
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

