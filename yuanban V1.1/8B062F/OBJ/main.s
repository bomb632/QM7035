;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler 
; Version 4.2.2 #0 (MSVC)
;--------------------------------------------------------
; NY8A port
;--------------------------------------------------------
	.file	"main.c"
	list	p=NY8B062F,c=on
	#include "ny8b062f.inc"
	.debuginfo language C89
;--------------------------------------------------------
; external declarations
;--------------------------------------------------------
	extern	_clear_ram
	extern	_multi_16b
	extern	_multi_8b
	extern	_T0MD
	extern	_PCON1
	extern	_CMPCR
	extern	_BODCON
	extern	_PS0CV
	extern	_APHCON
	extern	_IOSTB
	extern	_IOSTA
	extern	_PWM4DUTY
	extern	_P4CR1
	extern	_BZ3CR
	extern	_PS3CV
	extern	_PWM3DUTY
	extern	_T3CR2
	extern	_T3CR1
	extern	_TMR3
	extern	_OSCCR
	extern	_BZ2CR
	extern	_PS2CV
	extern	_PWM2DUTY
	extern	_T2CR2
	extern	_T2CR1
	extern	_TMR2
	extern	_TBHD
	extern	_TBHP
	extern	_IRCR
	extern	_BZ1CR
	extern	_PS1CV
	extern	_PWM1DUTY
	extern	_T1CR2
	extern	_T1CR1
	extern	_TMR1
	extern	_ADD
	extern	_PCHBUF
	extern	_STATUS
	extern	_PCL
	extern	_TMR0
	extern	_INTE2bits
	extern	_TM3RHbits
	extern	_RFCbits
	extern	_ANAENbits
	extern	_TMRHbits
	extern	_INTEDGbits
	extern	_ADJMDbits
	extern	_PACONbits
	extern	_AWUCONbits
	extern	_ADCRbits
	extern	_ADVREFHbits
	extern	_ADRbits
	extern	_ADMDbits
	extern	_INTFbits
	extern	_INTEbits
	extern	_BPHCONbits
	extern	_ABPLCONbits
	extern	_BWUCONbits
	extern	_PCONbits
	extern	_PORTBbits
	extern	_PORTAbits
	extern	__nyc_ny8_startup
;--------------------------------------------------------
; global declarations
;--------------------------------------------------------
	extern	_key3_function
	extern	_key2_function
	extern	_main
	extern	_isr
	extern	_delay_ms
	extern	_delay_us
	extern	_INTE2
	extern	_TM3RH
	extern	_RFC
	extern	_ANAEN
	extern	_TMRH
	extern	_INTEDG
	extern	_ADJMD
	extern	_PACON
	extern	_AWUCON
	extern	_ADCR
	extern	_ADVREFH
	extern	_ADR
	extern	_ADMD
	extern	_INTF
	extern	_INTE
	extern	_BPHCON
	extern	_ABPLCON
	extern	_BWUCON
	extern	_PCON
	extern	_PORTB
	extern	_PORTA
	extern	_read_adc_flag
	extern	_LVD_27_flag
	extern	_IR3_pre_state
	extern	_IR2_pre_state
	extern	_light_flash_flag
	extern	_IR_flash_flag
	extern	_key2_change_flag
	extern	_key2_state
	extern	_key3_change_flag
	extern	_key3_pre_pos
	extern	_key3_pos
	extern	_key3_state
	extern	_enter_sleep_flag
	extern	_LVD_read_flag
	extern	_LVD_dect_flag
	extern	_IR3_state
	extern	_IR2_state
	extern	_IR2_PWM_time
	extern	_IR2_PWM_duty
	extern	_key3_presss_cnt
	extern	_key3_cnt1
	extern	_key3_long_flag
	extern	_key3_short_flag
	extern	_key3_lock_flag
	extern	_key3_num
	extern	_key3_cnt
	extern	_key2_presss_cnt
	extern	_key2_cnt1
	extern	_key2_long_flag
	extern	_key2_short_flag
	extern	_key2_lock_flag
	extern	_key2_num
	extern	_key2_cnt
	extern	_led_cnt2
	extern	_led_cnt
	extern	_slee_time
	extern	_time_cnt2
	extern	_time_cnt
	extern	_wakeup_init
	extern	_init_parameter
	extern	_key2_scan
	extern	_key3_scan
	extern	_key_scan
	extern	_key_handle
	extern	_IR2_Switch
	extern	_SET_Green_IR_flash
	extern	_SET_LIGHT_PWM_flash
	extern	_SET_LIGHT_PWM
	extern	_Turn_off_light_PWM
	extern	_Turn_off_GIR_PWM
	extern	_key_power_off
	extern	_read_LVD
	extern	_ON_LONG_state_function
	extern	_LVD_handle

	extern PSAVE
	extern SSAVE
	extern WSAVE
	extern STK12
	extern ___STK12
	extern STK11
	extern ___STK11
	extern STK10
	extern ___STK10
	extern STK09
	extern ___STK09
	extern STK08
	extern ___STK08
	extern STK07
	extern ___STK07
	extern STK06
	extern ___STK06
	extern STK05
	extern ___STK05
	extern STK04
	extern ___STK04
	extern STK03
	extern ___STK03
	extern STK02
	extern ___STK02
	extern STK01
	extern ___STK01
	extern STK00
	extern ___STK00

.segment "share_bank"
PSAVE:
	.res 1
.segment "share_bank"
SSAVE:
	.res 1
.segment "share_bank"
WSAVE:
	.res 1
.segment "share_bank"
___STK12:
STK12:
	.res 1
.segment "share_bank"
___STK11:
STK11:
	.res 1
.segment "share_bank"
___STK10:
STK10:
	.res 1
.segment "share_bank"
___STK09:
STK09:
	.res 1
.segment "share_bank"
___STK08:
STK08:
	.res 1
.segment "share_bank"
___STK07:
STK07:
	.res 1
.segment "share_bank"
___STK06:
STK06:
	.res 1
.segment "share_bank"
___STK05:
STK05:
	.res 1
.segment "share_bank"
___STK04:
STK04:
	.res 1
.segment "share_bank"
___STK03:
STK03:
	.res 1
.segment "share_bank"
___STK02:
STK02:
	.res 1
.segment "share_bank"
___STK01:
STK01:
	.res 1
.segment "share_bank"
___STK00:
STK00:
	.res 1

;--------------------------------------------------------
; global definitions
;--------------------------------------------------------
;--------------------------------------------------------
; absolute symbol definitions
;--------------------------------------------------------
;--------------------------------------------------------
; compiler-defined variables
;--------------------------------------------------------
.segment "uninit"
r0x1037:
	.res	1
.segment "uninit"
r0x1036:
	.res	1
.segment "uninit"
r0x102B:
	.res	1
.segment "uninit"
r0x102A:
	.res	1
.segment "uninit"
r0x102C:
	.res	1
.segment "uninit"
r0x102D:
	.res	1
.segment "uninit"
r0x1038:
	.res	1
.segment "uninit"
r0x1039:
	.res	1
.segment "uninit"
r0x1034:
	.res	1
.segment "uninit"
r0x1030:
	.res	1
.segment "uninit"
r0x102F:
	.res	1
.segment "uninit"
r0x1031:
	.res	1
.segment "uninit"
r0x102E:
	.res	1
.segment "uninit"
r0x1033:
	.res	1
.segment "uninit"
___sdcc_saved_fsr:
	.res	1
	.debuginfo complex-type (symbol "___sdcc_saved_fsr" 1 global "" 0 (basetype 1 unsigned))
.segment "uninit"
___sdcc_saved_stk00:
	.res	1
	.debuginfo complex-type (symbol "___sdcc_saved_stk00" 1 global "" 0 (basetype 1 unsigned))
.segment "uninit"
___sdcc_saved_stk01:
	.res	1
	.debuginfo complex-type (symbol "___sdcc_saved_stk01" 1 global "" 0 (basetype 1 unsigned))
;--------------------------------------------------------
; initialized data
;--------------------------------------------------------

.segment "idata"
_time_cnt:
	.debuginfo complex-type (symbol "_time_cnt" 1 global "main.c" 63 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_time_cnt2:
	.debuginfo complex-type (symbol "_time_cnt2" 1 global "main.c" 64 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_slee_time:
	.debuginfo complex-type (symbol "_slee_time" 1 global "main.c" 65 (basetype 1 unsigned))

	dw	0x0a	; 10


.segment "idata"
_led_cnt:
	.debuginfo complex-type (symbol "_led_cnt" 1 global "main.c" 66 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_led_cnt2:
	.debuginfo complex-type (symbol "_led_cnt2" 1 global "main.c" 67 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_cnt:
	.debuginfo complex-type (symbol "_key2_cnt" 1 global "main.c" 77 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_num:
	.debuginfo complex-type (symbol "_key2_num" 1 global "main.c" 78 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_lock_flag:
	.debuginfo complex-type (symbol "_key2_lock_flag" 1 global "main.c" 79 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_short_flag:
	.debuginfo complex-type (symbol "_key2_short_flag" 1 global "main.c" 80 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_long_flag:
	.debuginfo complex-type (symbol "_key2_long_flag" 1 global "main.c" 81 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_cnt1:
	.debuginfo complex-type (symbol "_key2_cnt1" 1 global "main.c" 82 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_presss_cnt:
	.debuginfo complex-type (symbol "_key2_presss_cnt" 1 global "main.c" 83 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_cnt:
	.debuginfo complex-type (symbol "_key3_cnt" 1 global "main.c" 85 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_num:
	.debuginfo complex-type (symbol "_key3_num" 1 global "main.c" 86 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_lock_flag:
	.debuginfo complex-type (symbol "_key3_lock_flag" 1 global "main.c" 87 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_short_flag:
	.debuginfo complex-type (symbol "_key3_short_flag" 1 global "main.c" 88 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_long_flag:
	.debuginfo complex-type (symbol "_key3_long_flag" 1 global "main.c" 89 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_cnt1:
	.debuginfo complex-type (symbol "_key3_cnt1" 1 global "main.c" 90 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_presss_cnt:
	.debuginfo complex-type (symbol "_key3_presss_cnt" 1 global "main.c" 91 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR2_PWM_duty:
	.debuginfo complex-type (symbol "_IR2_PWM_duty" 2 global "main.c" 94 (basetype 2 unsigned))

	dw	0x00, 0x00	; 0


.segment "idata"
_IR2_PWM_time:
	.debuginfo complex-type (symbol "_IR2_PWM_time" 1 global "main.c" 96 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR2_state:
	.debuginfo complex-type (symbol "_IR2_state" 1 global "main.c" 98 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR3_state:
	.debuginfo complex-type (symbol "_IR3_state" 1 global "main.c" 101 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_LVD_dect_flag:
	.debuginfo complex-type (symbol "_LVD_dect_flag" 1 global "main.c" 103 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_LVD_read_flag:
	.debuginfo complex-type (symbol "_LVD_read_flag" 1 global "main.c" 104 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_enter_sleep_flag:
	.debuginfo complex-type (symbol "_enter_sleep_flag" 1 global "main.c" 105 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_state:
	.debuginfo complex-type (symbol "_key3_state" 1 global "main.c" 107 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_pos:
	.debuginfo complex-type (symbol "_key3_pos" 1 global "main.c" 108 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_pre_pos:
	.debuginfo complex-type (symbol "_key3_pre_pos" 1 global "main.c" 109 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_change_flag:
	.debuginfo complex-type (symbol "_key3_change_flag" 1 global "main.c" 110 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_state:
	.debuginfo complex-type (symbol "_key2_state" 1 global "main.c" 111 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_change_flag:
	.debuginfo complex-type (symbol "_key2_change_flag" 1 global "main.c" 112 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR_flash_flag:
	.debuginfo complex-type (symbol "_IR_flash_flag" 1 global "main.c" 113 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_light_flash_flag:
	.debuginfo complex-type (symbol "_light_flash_flag" 1 global "main.c" 114 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR2_pre_state:
	.debuginfo complex-type (symbol "_IR2_pre_state" 1 global "main.c" 116 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR3_pre_state:
	.debuginfo complex-type (symbol "_IR3_pre_state" 1 global "main.c" 117 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_LVD_27_flag:
	.debuginfo complex-type (symbol "_LVD_27_flag" 1 global "main.c" 118 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_read_adc_flag:
	.debuginfo complex-type (symbol "_read_adc_flag" 1 global "main.c" 119 (basetype 1 unsigned))

	dw	0x00	; 0

;--------------------------------------------------------
; initialized absolute data
;--------------------------------------------------------
;--------------------------------------------------------
; overlayable items in internal ram 
;--------------------------------------------------------
;	udata_ovr
;--------------------------------------------------------
; reset vector 
;--------------------------------------------------------
ORG	0x0000
	LGOTO	__nyc_ny8_startup
;--------------------------------------------------------
; interrupt and initialization code
;--------------------------------------------------------
ORG 0x0008
	MGOTO	__sdcc_interrupt

.segment "code"
__sdcc_interrupt:
;***
;  pBlock Stats: dbName = I
;***
;functions called:
;   _key_scan
;   _IR2_Switch
;   _key_scan
;   _key_scan
;   _IR2_Switch
;   _key_scan
;4 compiler assigned registers:
;   STK00
;   STK01
;   r0x1038
;   r0x1039
;; Starting pCode block
_isr:
; 0 exit points
	.line	201, "main.c"; 	void isr(void) __interrupt(0)
	MOVAR	WSAVE
	SWAPR	STATUS,W
	CLRR	STATUS
	MOVAR	SSAVE
	MOVR	PCHBUF,W
	CLRR	PCHBUF
	MOVAR	PSAVE
	MOVR	FSR,W
	BANKSEL	___sdcc_saved_fsr
	MOVAR	___sdcc_saved_fsr
	MOVR	STK00,W
	BANKSEL	___sdcc_saved_stk00
	MOVAR	___sdcc_saved_stk00
	MOVR	STK01,W
	BANKSEL	___sdcc_saved_stk01
	MOVAR	___sdcc_saved_stk01
	.line	210, "main.c"; 	if(INTFbits.T0IF)
	BTRSS	_INTFbits,0
	MGOTO	_02080_DS_
	.line	212, "main.c"; 	TMR0 = SET_TIME0_VALUE;
	MOVIA	0x85
	MOVAR	_TMR0
	.line	215, "main.c"; 	time_cnt++;
	BANKSEL	_time_cnt
	INCR	_time_cnt,F
;;unsigned compare: left < lit(0x5=5), size=1
	.line	216, "main.c"; 	if(time_cnt>=5)  //5ms
	MOVIA	0x05
	SUBAR	_time_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02078_DS_
	.line	218, "main.c"; 	time_cnt=0;	
	CLRR	_time_cnt
	.line	220, "main.c"; 	key_scan();		  
	MCALL	_key_scan
	.line	222, "main.c"; 	if((LVD_dect_flag)&&((IR2_state!=IR3_OFF)||(IR3_state!=GIR_OFF)))
	BANKSEL	_LVD_dect_flag
	MOVR	_LVD_dect_flag,W
	BTRSC	STATUS,2
	MGOTO	_02061_DS_
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	BTRSS	STATUS,2
	MGOTO	_02060_DS_
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BTRSC	STATUS,2
	MGOTO	_02061_DS_
_02060_DS_:
	.line	224, "main.c"; 	led_cnt++;	
	BANKSEL	_led_cnt
	INCR	_led_cnt,F
;;unsigned compare: left < lit(0x64=100), size=1
	.line	225, "main.c"; 	if(led_cnt>=100)
	MOVIA	0x64
	SUBAR	_led_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02061_DS_
	.line	227, "main.c"; 	led_cnt=0;
	CLRR	_led_cnt
	.line	229, "main.c"; 	LVD_LED_PIN=!LVD_LED_PIN;
	BANKSEL	r0x1038
	CLRR	r0x1038
	BTRSC	_PORTAbits,2
	INCR	r0x1038,F
	MOVR	r0x1038,W
	MOVIA	0x00
	BTRSC	STATUS,2
	MOVIA	0x01
	BANKSEL	r0x1039
	MOVAR	r0x1039
	BANKSEL	r0x1038
	CLRR	r0x1038
	BANKSEL	r0x1039
	BTRSS	r0x1039,0
	MGOTO	_00001_DS_
	BANKSEL	r0x1038
	INCR	r0x1038,F
_00001_DS_:
	BANKSEL	r0x1038
	RRR	r0x1038,W
	BTRSS	STATUS,0
	BCR	_PORTAbits,2
	BTRSC	STATUS,0
	BSR	_PORTAbits,2
_02061_DS_:
	.line	233, "main.c"; 	time_cnt2++;
	BANKSEL	_time_cnt2
	INCR	_time_cnt2,F
;;unsigned compare: left < lit(0xC8=200), size=1
	.line	234, "main.c"; 	if(time_cnt2>=200)//1s
	MOVIA	0xc8
	SUBAR	_time_cnt2,W
	BTRSS	STATUS,0
	MGOTO	_02078_DS_
	.line	236, "main.c"; 	time_cnt2=0;
	CLRR	_time_cnt2
	.line	237, "main.c"; 	IR2_Switch();		     
	MCALL	_IR2_Switch
	.line	238, "main.c"; 	if((IR2_state!=IR3_OFF)||(IR3_state!=GIR_OFF))
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	BTRSS	STATUS,2
	MGOTO	_02066_DS_
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BTRSC	STATUS,2
	MGOTO	_02067_DS_
_02066_DS_:
	.line	240, "main.c"; 	led_cnt2++;
	BANKSEL	_led_cnt2
	INCR	_led_cnt2,F
;;unsigned compare: left < lit(0x14=20), size=1
	.line	241, "main.c"; 	if(led_cnt2>=READ_LVD_TIME)
	MOVIA	0x14
	SUBAR	_led_cnt2,W
	BTRSS	STATUS,0
	MGOTO	_02067_DS_
	.line	243, "main.c"; 	led_cnt2=0;
	CLRR	_led_cnt2
	.line	245, "main.c"; 	read_adc_flag=1;
	MOVIA	0x01
	BANKSEL	_read_adc_flag
	MOVAR	_read_adc_flag
_02067_DS_:
	.line	248, "main.c"; 	if(slee_time>0)
	BANKSEL	_slee_time
	MOVR	_slee_time,W
	BTRSC	STATUS,2
	MGOTO	_02078_DS_
	.line	250, "main.c"; 	slee_time--;
	DECRSZ	_slee_time,F
	.line	251, "main.c"; 	if(slee_time==0)
	MGOTO	_02078_DS_
	.line	253, "main.c"; 	if(key2_state==OFF_STATE)
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	BTRSS	STATUS,2
	MGOTO	_02078_DS_
	.line	255, "main.c"; 	enter_sleep_flag=1;
	MOVIA	0x01
	BANKSEL	_enter_sleep_flag
	MOVAR	_enter_sleep_flag
_02078_DS_:
	.line	263, "main.c"; 	INTF= (char)~(C_INT_TMR0);			// Clear T0IF flag bit		
	MOVIA	0xfe
	MOVAR	_INTF
_02080_DS_:
	.line	266, "main.c"; 	if(INTFbits.PABIF)
	BTRSS	_INTFbits,1
	MGOTO	_02083_DS_
	.line	268, "main.c"; 	INTFbits.PABIF = 0;					// Clear PABIF(PortB input change interrupt flag bit)
	MOVIA	0xfd
	MOVAR	(_INTFbits + 0)
	.line	269, "main.c"; 	key_scan();
	MCALL	_key_scan
_02083_DS_:
	.line	277, "main.c"; 	}
	BANKSEL	___sdcc_saved_stk01
	MOVR	___sdcc_saved_stk01,W
	MOVAR	STK01
	BANKSEL	___sdcc_saved_stk00
	MOVR	___sdcc_saved_stk00,W
	MOVAR	STK00
	BANKSEL	___sdcc_saved_fsr
	MOVR	___sdcc_saved_fsr,W
	MOVAR	FSR
	MOVR	PSAVE,W
	MOVAR	PCHBUF
	CLRR	STATUS
	SWAPR	SSAVE,W
	MOVAR	STATUS
	SWAPR	WSAVE,F
	SWAPR	WSAVE,W
END_OF_INTERRUPT:
	RETIE	

;--------------------------------------------------------
; code
;--------------------------------------------------------
; code_main	code
;***
;  pBlock Stats: dbName = M
;***
;has an exit
;functions called:
;   _init_parameter
;   _LVD_handle
;   _key_handle
;   _delay_ms
;   _init_parameter
;   _init_parameter
;   _LVD_handle
;   _key_handle
;   _delay_ms
;   _init_parameter
;1 compiler assigned register :
;   STK00
;; Starting pCode block
.segment "code"; module=main, function=_main
	.debuginfo subprogram _main
_main:
; 2 exit points
	.line	280, "main.c"; 	DISI();
	DISI
	.line	292, "main.c"; 	IOSTB = 0x00;   //set PB2 input,others output
	CLRA	
	IOST	_IOSTB
	.line	294, "main.c"; 	PORTB = 0x01;                           		// all low
	MOVIA	0x01
	MOVAR	_PORTB
	.line	299, "main.c"; 	PCON &=~(1<<4);   //PA5 Pull-High Resistor   
	BCR	_PCON,4
	.line	301, "main.c"; 	IOSTA = C_PA0_Input|C_PA4_Input|C_PA5_Input|C_PA7_Input;				// PA5 set input mode,others set to output mode
	MOVIA	0xb1
	IOST	_IOSTA
	.line	302, "main.c"; 	AWUCON =C_PA0_Wakeup;
	MOVIA	0x01
	MOVAR	_AWUCON
	.line	303, "main.c"; 	APHCON = (char)~( C_PA0_PHB|C_PA4_PHB|C_PA7_PHB); 		// Enable PA4 Pull-High Resistor,others disable	
	MOVIA	0x6e
	IOST	_APHCON
	.line	304, "main.c"; 	PORTA = 0x04;									// PA4 to high,others to low
	MOVIA	0x04
	MOVAR	_PORTA
	.line	307, "main.c"; 	PCON1 = C_TMR0_Dis;						// Disable Timer0
	CLRA	
	IOST	_PCON1
	.line	308, "main.c"; 	TMR0 = SET_TIME0_VALUE;								// Load 0x00 to TMR0 (Initial Timer0 register)
	MOVIA	0x85
	MOVAR	_TMR0
	.line	310, "main.c"; 	T0MD = C_PS0_TMR0 | C_PS0_Div8;		// Prescaler0 is assigned to Timer0, Prescaler0 dividing rate = 1:8,clock source is instruction clock
	MOVIA	0x02
	T0MD	
	.line	318, "main.c"; 	INTE =  C_INT_TMR0|C_INT_PABKey; 	// Enable Timer0、Timer1、WDT overflow interrupt	
	MOVIA	0x03
	MOVAR	_INTE
	.line	320, "main.c"; 	PCON1 = C_TMR0_En;	
	MOVIA	0x01
	IOST	_PCON1
	.line	321, "main.c"; 	INTF = 0;   // Clear all interrupt flags
	CLRR	_INTF
	.line	324, "main.c"; 	ENI();
	ENI
	.line	327, "main.c"; 	init_parameter();
	MCALL	_init_parameter
_02091_DS_:
	.line	335, "main.c"; 	CLRWDT();
	clrwdt
	.line	338, "main.c"; 	LVD_handle();        
	MCALL	_LVD_handle
	.line	339, "main.c"; 	key_handle();
	MCALL	_key_handle
	.line	341, "main.c"; 	if(enter_sleep_flag==1)
	BANKSEL	_enter_sleep_flag
	MOVR	_enter_sleep_flag,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02091_DS_
	.line	344, "main.c"; 	PCONbits.WDTEN = 0;						// disable WDT         
	BCR	_PCONbits,7
	.line	345, "main.c"; 	UPDATE_REG(PORTA);					// Read PORTA Data buffer
	MOVR	_PORTA,F
	.line	347, "main.c"; 	enter_sleep_flag=0;
	BANKSEL	_enter_sleep_flag
	CLRR	_enter_sleep_flag
	.line	348, "main.c"; 	SLEEP();							// 1. Execute instruction to enters Halt mode (from Normal mode)
	sleep
	nop
	nop
	.line	351, "main.c"; 	delay_ms(1);
	MOVIA	0x01
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	352, "main.c"; 	init_parameter();
	MCALL	_init_parameter
	.line	355, "main.c"; 	PCONbits.WDTEN = 1;						// enable WDT          
	BSR	_PCONbits,7
	MGOTO	_02091_DS_
	.line	360, "main.c"; 	}
	RETURN	
; exit point of _main

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _read_LVD
;   _read_LVD
;; Starting pCode block
.segment "code"; module=main, function=_LVD_handle
	.debuginfo subprogram _LVD_handle
_LVD_handle:
; 2 exit points
	.line	1257, "main.c"; 	if(read_adc_flag==1)
	BANKSEL	_read_adc_flag
	MOVR	_read_adc_flag,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02606_DS_
	.line	1259, "main.c"; 	read_adc_flag=0;
	CLRR	_read_adc_flag
	.line	1260, "main.c"; 	read_LVD();
	MCALL	_read_LVD
_02606_DS_:
	.line	1262, "main.c"; 	}
	RETURN	
; exit point of _LVD_handle

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _key_power_off
;   _read_LVD
;   _SET_Green_IR_flash
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM_flash
;   _delay_ms
;   _SET_Green_IR_flash
;   _SET_LIGHT_PWM
;   _SET_LIGHT_PWM_flash
;   _key_power_off
;   _key_power_off
;   _read_LVD
;   _SET_Green_IR_flash
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM_flash
;   _delay_ms
;   _SET_Green_IR_flash
;   _SET_LIGHT_PWM
;   _SET_LIGHT_PWM_flash
;   _key_power_off
;3 compiler assigned registers:
;   r0x1033
;   STK01
;   STK00
;; Starting pCode block
.segment "code"; module=main, function=_ON_LONG_state_function
	.debuginfo subprogram _ON_LONG_state_function
;local variable name mapping:
	.debuginfo complex-type (local-sym "_state_flag" 1 "main.c" 1175 (basetype 1 unsigned) split "r0x1033")
_ON_LONG_state_function:
; 2 exit points
	.line	1175, "main.c"; 	void ON_LONG_state_function(unsigned char state_flag)
	BANKSEL	r0x1033
	MOVAR	r0x1033
	.line	1177, "main.c"; 	if((key3_state==KEY_IR1)||(key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02526_DS_
	MOVR	_key3_state,W
	XORIA	0x03
	BTRSC	STATUS,2
	MGOTO	_02526_DS_
	MOVR	_key3_state,W
	XORIA	0x04
	BTRSS	STATUS,2
	MGOTO	_02527_DS_
_02526_DS_:
	.line	1179, "main.c"; 	key_power_off();
	MCALL	_key_power_off
	.line	1180, "main.c"; 	if(LVD_read_flag==0)
	BANKSEL	_LVD_read_flag
	MOVR	_LVD_read_flag,W
	BTRSS	STATUS,2
	MGOTO	_02527_DS_
	.line	1182, "main.c"; 	LVD_read_flag=1;
	MOVIA	0x01
	MOVAR	_LVD_read_flag
	.line	1183, "main.c"; 	read_LVD();
	MCALL	_read_LVD
_02527_DS_:
	.line	1186, "main.c"; 	if(LVD_27_flag)
	BANKSEL	_LVD_27_flag
	MOVR	_LVD_27_flag,W
	BTRSS	STATUS,2
	.line	1188, "main.c"; 	return;
	MGOTO	_02553_DS_
	.line	1190, "main.c"; 	if(key3_state==KEY_IR1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02551_DS_
	.line	1192, "main.c"; 	IR_CTRL_PIN=0;
	BCR	_PORTBbits,0
	.line	1193, "main.c"; 	if((state_flag)||(IR2_pre_state!=GIR_FLASH_ON))
	BANKSEL	r0x1033
	MOVR	r0x1033,W
	BTRSS	STATUS,2
	MGOTO	_02532_DS_
	BANKSEL	_IR2_pre_state
	MOVR	_IR2_pre_state,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02533_DS_
_02532_DS_:
	.line	1195, "main.c"; 	IR2_state=GIR_100_ON;
	MOVIA	0x01
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	1197, "main.c"; 	IR_PWM_PIN=1; 	            	      
	BSR	_PORTBbits,2
	MGOTO	_02553_DS_
_02533_DS_:
	.line	1201, "main.c"; 	IR2_state=GIR_FLASH_ON;
	MOVIA	0x02
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	1202, "main.c"; 	SET_Green_IR_flash();
	MCALL	_SET_Green_IR_flash
	MGOTO	_02553_DS_
_02551_DS_:
	.line	1205, "main.c"; 	else if(key3_state==KEY_LIGHT1_IR1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x03
	BTRSS	STATUS,2
	MGOTO	_02548_DS_
	.line	1207, "main.c"; 	if((state_flag)||(IR2_pre_state!=GIR_FLASH_ON))
	BANKSEL	r0x1033
	MOVR	r0x1033,W
	BTRSS	STATUS,2
	MGOTO	_02536_DS_
	BANKSEL	_IR2_pre_state
	MOVR	_IR2_pre_state,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02537_DS_
_02536_DS_:
	.line	1209, "main.c"; 	IR3_state=IR3_100_ON; //light1           
	MOVIA	0x01
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	1210, "main.c"; 	IR2_PWM_duty=IR2_PWM_MAX;  
	MOVIA	0xea
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x03
	MOVAR	(_IR2_PWM_duty + 1)
	.line	1211, "main.c"; 	IR2_PWM_time=IR2_PWM_KEEP_TIME;
	MOVIA	0x0f
	BANKSEL	_IR2_PWM_time
	MOVAR	_IR2_PWM_time
	.line	1212, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1);
	MOVIA	0x01
	MOVAR	STK01
	MOVIA	0xea
	MOVAR	STK00
	MOVIA	0x03
	MCALL	_SET_LIGHT_PWM
	.line	1213, "main.c"; 	delay_ms(4);
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	1214, "main.c"; 	IR2_state=GIR_100_ON;
	MOVIA	0x01
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	1215, "main.c"; 	IR_CTRL_PIN=0;//IR1				        
	BCR	_PORTBbits,0
	.line	1216, "main.c"; 	IR_PWM_PIN=1;												
	BSR	_PORTBbits,2
	MGOTO	_02553_DS_
_02537_DS_:
	.line	1220, "main.c"; 	IR3_state=IR3_FLASH_ON;
	MOVIA	0x04
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	1221, "main.c"; 	IR2_state=GIR_FLASH_ON;		               
	MOVIA	0x02
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	1222, "main.c"; 	SET_LIGHT_PWM_flash();
	MCALL	_SET_LIGHT_PWM_flash
	.line	1223, "main.c"; 	delay_ms(4);
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	1224, "main.c"; 	IR_CTRL_PIN=0;//IR1					   
	BCR	_PORTBbits,0
	.line	1225, "main.c"; 	SET_Green_IR_flash();		               
	MCALL	_SET_Green_IR_flash
	MGOTO	_02553_DS_
_02548_DS_:
	.line	1228, "main.c"; 	else if(key3_state==KEY_LIGHT1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x04
	BTRSS	STATUS,2
	MGOTO	_02545_DS_
	.line	1230, "main.c"; 	if((state_flag)||(IR3_pre_state!=IR3_FLASH_ON))
	BANKSEL	r0x1033
	MOVR	r0x1033,W
	BTRSS	STATUS,2
	MGOTO	_02540_DS_
	BANKSEL	_IR3_pre_state
	MOVR	_IR3_pre_state,W
	XORIA	0x04
	BTRSC	STATUS,2
	MGOTO	_02541_DS_
_02540_DS_:
	.line	1232, "main.c"; 	IR3_state=IR3_100_ON; //light1           
	MOVIA	0x01
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	1233, "main.c"; 	IR2_PWM_duty=IR2_PWM_MAX;  
	MOVIA	0xea
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x03
	MOVAR	(_IR2_PWM_duty + 1)
	.line	1234, "main.c"; 	IR2_PWM_time=IR2_PWM_KEEP_TIME;
	MOVIA	0x0f
	BANKSEL	_IR2_PWM_time
	MOVAR	_IR2_PWM_time
	.line	1235, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1);				  				  
	MOVIA	0x01
	MOVAR	STK01
	MOVIA	0xea
	MOVAR	STK00
	MOVIA	0x03
	MCALL	_SET_LIGHT_PWM
	MGOTO	_02553_DS_
_02541_DS_:
	.line	1239, "main.c"; 	IR3_state=IR3_FLASH_ON;
	MOVIA	0x04
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	1240, "main.c"; 	SET_LIGHT_PWM_flash();
	MCALL	_SET_LIGHT_PWM_flash
	MGOTO	_02553_DS_
_02545_DS_:
	.line	1245, "main.c"; 	slee_time=ENTER_SLEEP_TIME;		          
	MOVIA	0x03
	BANKSEL	_slee_time
	MOVAR	_slee_time
	.line	1246, "main.c"; 	key2_state=OFF_STATE;
	BANKSEL	_key2_state
	CLRR	_key2_state
	.line	1247, "main.c"; 	key_power_off();
	MCALL	_key_power_off
	.line	1248, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	1249, "main.c"; 	IR_flash_flag=0;			
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	.line	1250, "main.c"; 	IR2_state=IR3_OFF;
	BANKSEL	_IR2_state
	CLRR	_IR2_state
	.line	1251, "main.c"; 	IR3_state=GIR_OFF;
	BANKSEL	_IR3_state
	CLRR	_IR3_state
	.line	1252, "main.c"; 	LVD_read_flag=0;                      
	BANKSEL	_LVD_read_flag
	CLRR	_LVD_read_flag
_02553_DS_:
	.line	1254, "main.c"; 	}
	RETURN	
; exit point of _ON_LONG_state_function

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _delay_ms
;   _Turn_off_light_PWM
;   _Turn_off_GIR_PWM
;   _delay_ms
;   _delay_ms
;   _Turn_off_light_PWM
;   _Turn_off_GIR_PWM
;   _delay_ms
;2 compiler assigned registers:
;   r0x102E
;   STK00
;; Starting pCode block
.segment "code"; module=main, function=_read_LVD
	.debuginfo subprogram _read_LVD
_read_LVD:
; 2 exit points
	.line	1110, "main.c"; 	PCONbits.LVDEN = 0;					// Enable LVD
	BCR	_PCONbits,5
	.line	1111, "main.c"; 	PCON1&=0xE3;
	IOSTR	_PCON1
	BANKSEL	r0x102E
	MOVAR	r0x102E
	MOVIA	0xe3
	ANDAR	r0x102E,F
	MOVR	r0x102E,W
	IOST	_PCON1
	.line	1112, "main.c"; 	PCON1 |= C_LVD_2P7V;					// Set LVDS[2:0]=100b(3.0V), Timer0 disable
	IOSTR	_PCON1
	MOVAR	r0x102E
	MOVIA	0x0c
	IORAR	r0x102E,F
	MOVR	r0x102E,W
	IOST	_PCON1
	.line	1113, "main.c"; 	PCONbits.LVDEN = 1;					// Enable LVD	 	 
	BSR	_PCONbits,5
	.line	1114, "main.c"; 	delay_ms(2);
	MOVIA	0x02
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	1115, "main.c"; 	temp=PCON1 & 0x40;
	IOSTR	_PCON1
	BANKSEL	r0x102E
	MOVAR	r0x102E
	BTRSS	r0x102E,6
	MGOTO	_02514_DS_
	.line	1118, "main.c"; 	LVD_27_flag=0; 
	BANKSEL	_LVD_27_flag
	CLRR	_LVD_27_flag
	MGOTO	_02515_DS_
_02514_DS_:
	.line	1122, "main.c"; 	LVD_27_flag=1;
	MOVIA	0x01
	BANKSEL	_LVD_27_flag
	MOVAR	_LVD_27_flag
	.line	1123, "main.c"; 	slee_time=ENTER_SLEEP_TIME;	
	MOVIA	0x03
	BANKSEL	_slee_time
	MOVAR	_slee_time
	.line	1124, "main.c"; 	if(key2_state!=OFF_STATE)
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	BTRSC	STATUS,2
	MGOTO	_02512_DS_
	.line	1126, "main.c"; 	key2_state=OFF_STATE;
	CLRR	_key2_state
	.line	1127, "main.c"; 	key3_state=KEY_OFF;
	MOVIA	0x01
	BANKSEL	_key3_state
	MOVAR	_key3_state
	.line	1128, "main.c"; 	Turn_off_light_PWM(); 
	MCALL	_Turn_off_light_PWM
	.line	1129, "main.c"; 	Turn_off_GIR_PWM();
	MCALL	_Turn_off_GIR_PWM
	.line	1130, "main.c"; 	LIGHT_PIN=0; 
	BCR	_PORTBbits,3
	.line	1131, "main.c"; 	IR_CTRL_PIN=1;
	BSR	_PORTBbits,0
	.line	1132, "main.c"; 	IR_PWM_PIN=0; 
	BCR	_PORTBbits,2
	.line	1133, "main.c"; 	LVD_LED_PIN=1;//led
	BSR	_PORTAbits,2
	.line	1134, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	1135, "main.c"; 	IR_flash_flag=0;			
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	.line	1136, "main.c"; 	IR2_state=IR3_OFF;
	BANKSEL	_IR2_state
	CLRR	_IR2_state
	.line	1137, "main.c"; 	IR3_state=GIR_OFF;
	BANKSEL	_IR3_state
	CLRR	_IR3_state
	.line	1138, "main.c"; 	LVD_read_flag=0; 
	BANKSEL	_LVD_read_flag
	CLRR	_LVD_read_flag
_02512_DS_:
	.line	1140, "main.c"; 	return;	     
	MGOTO	_02519_DS_
_02515_DS_:
	.line	1142, "main.c"; 	PCONbits.LVDEN = 0;					// Enable LVD
	BCR	_PCONbits,5
	.line	1143, "main.c"; 	PCON1&=0xE3;
	IOSTR	_PCON1
	BANKSEL	r0x102E
	MOVAR	r0x102E
	MOVIA	0xe3
	ANDAR	r0x102E,F
	MOVR	r0x102E,W
	IOST	_PCON1
	.line	1144, "main.c"; 	PCON1 |= C_LVD_3P0V;					// Set LVDS[2:0]=100b(3.0V), Timer0 disable
	IOSTR	_PCON1
	MOVAR	r0x102E
	BSR	r0x102E,4
	MOVR	r0x102E,W
	IOST	_PCON1
	.line	1145, "main.c"; 	PCONbits.LVDEN = 1;					// Enable LVD	
	BSR	_PCONbits,5
	.line	1146, "main.c"; 	delay_ms(2);		
	MOVIA	0x02
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	1148, "main.c"; 	temp=PCON1 & 0x40;
	IOSTR	_PCON1
	BANKSEL	r0x102E
	MOVAR	r0x102E
	BTRSS	r0x102E,6
	MGOTO	_02517_DS_
	.line	1152, "main.c"; 	LVD_dect_flag = 0;
	BANKSEL	_LVD_dect_flag
	CLRR	_LVD_dect_flag
	.line	1153, "main.c"; 	LVD_LED_PIN=1;
	BSR	_PORTAbits,2
	MGOTO	_02518_DS_
_02517_DS_:
	.line	1157, "main.c"; 	led_cnt=0;     
	BANKSEL	_led_cnt
	CLRR	_led_cnt
	.line	1158, "main.c"; 	LVD_dect_flag = 1;
	MOVIA	0x01
	BANKSEL	_LVD_dect_flag
	MOVAR	_LVD_dect_flag
	.line	1159, "main.c"; 	LVD_LED_PIN=0;
	BCR	_PORTAbits,2
_02518_DS_:
	.line	1161, "main.c"; 	led_cnt2=0;
	BANKSEL	_led_cnt2
	CLRR	_led_cnt2
_02519_DS_:
	.line	1162, "main.c"; 	}
	RETURN	
; exit point of _read_LVD

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _Turn_off_light_PWM
;   _Turn_off_GIR_PWM
;   _Turn_off_light_PWM
;   _Turn_off_GIR_PWM
;; Starting pCode block
.segment "code"; module=main, function=_key_power_off
	.debuginfo subprogram _key_power_off
_key_power_off:
; 2 exit points
	.line	1073, "main.c"; 	Turn_off_light_PWM(); 
	MCALL	_Turn_off_light_PWM
	.line	1074, "main.c"; 	Turn_off_GIR_PWM();
	MCALL	_Turn_off_GIR_PWM
	.line	1075, "main.c"; 	LIGHT_PIN=0; 
	BCR	_PORTBbits,3
	.line	1076, "main.c"; 	IR_CTRL_PIN=1;
	BSR	_PORTBbits,0
	.line	1077, "main.c"; 	IR_PWM_PIN=0; 
	BCR	_PORTBbits,2
	.line	1078, "main.c"; 	LVD_LED_PIN=1;//led
	BSR	_PORTAbits,2
	.line	1079, "main.c"; 	}
	RETURN	
; exit point of _key_power_off

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;1 compiler assigned register :
;   r0x102A
;; Starting pCode block
.segment "code"; module=main, function=_Turn_off_GIR_PWM
	.debuginfo subprogram _Turn_off_GIR_PWM
_Turn_off_GIR_PWM:
; 2 exit points
	.line	1058, "main.c"; 	T2CR1&=~(1<<7); //disable PWM5
	SFUNR	_T2CR1
	BANKSEL	r0x102A
	MOVAR	r0x102A
	BCR	r0x102A,7
	MOVR	r0x102A,W
	SFUN	_T2CR1
	.line	1059, "main.c"; 	T2CR1&=~(1<<0);  //disable TIMER5 
	SFUNR	_T2CR1
	MOVAR	r0x102A
	BCR	r0x102A,0
	MOVR	r0x102A,W
	SFUN	_T2CR1
	.line	1061, "main.c"; 	}
	RETURN	
; exit point of _Turn_off_GIR_PWM

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;1 compiler assigned register :
;   r0x102A
;; Starting pCode block
.segment "code"; module=main, function=_Turn_off_light_PWM
	.debuginfo subprogram _Turn_off_light_PWM
_Turn_off_light_PWM:
; 2 exit points
	.line	1051, "main.c"; 	T1CR1&=~(1<<7); //disable PWM1
	SFUNR	_T1CR1
	BANKSEL	r0x102A
	MOVAR	r0x102A
	BCR	r0x102A,7
	MOVR	r0x102A,W
	SFUN	_T1CR1
	.line	1052, "main.c"; 	T1CR1&=~(1<<0);  //disable TIMER1 
	SFUNR	_T1CR1
	MOVAR	r0x102A
	BCR	r0x102A,0
	MOVR	r0x102A,W
	SFUN	_T1CR1
	.line	1055, "main.c"; 	}
	RETURN	
; exit point of _Turn_off_light_PWM

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;6 compiler assigned registers:
;   r0x102F
;   STK00
;   r0x1030
;   STK01
;   r0x1031
;   r0x1032
;; Starting pCode block
.segment "code"; module=main, function=_SET_LIGHT_PWM
	.debuginfo subprogram _SET_LIGHT_PWM
;local variable name mapping:
	.debuginfo complex-type (local-sym "_on_flag" 1 "main.c" 1008 (basetype 1 unsigned) split "r0x1031")
_SET_LIGHT_PWM:
; 2 exit points
	.line	1008, "main.c"; 	void SET_LIGHT_PWM(unsigned short duty,unsigned char on_flag)
	BANKSEL	r0x102F
	MOVAR	r0x102F
	MOVR	STK00,W
	BANKSEL	r0x1030
	MOVAR	r0x1030
	MOVR	STK01,W
	BANKSEL	r0x1031
	MOVAR	r0x1031
;;swapping arguments (AOP_TYPEs 1/2)
;;unsigned compare: left >= lit(0x400=1024), size=2
	.line	1011, "main.c"; 	if(duty>1023)
	MOVIA	0x00
	BANKSEL	r0x1030
	SUBAR	r0x1030,W
	MOVIA	0x04
	BANKSEL	r0x102F
	SBCAR	r0x102F,W
	BTRSS	STATUS,0
	MGOTO	_02480_DS_
	.line	1013, "main.c"; 	duty=1023;
	MOVIA	0xff
	BANKSEL	r0x1030
	MOVAR	r0x1030
	MOVIA	0x03
	BANKSEL	r0x102F
	MOVAR	r0x102F
;;unsigned compare: left < lit(0x100=256), size=2
_02480_DS_:
	.line	1015, "main.c"; 	if(duty<256)
	MOVIA	0x00
	BANKSEL	r0x1030
	SUBAR	r0x1030,W
	MOVIA	0x01
	BANKSEL	r0x102F
	SBCAR	r0x102F,W
	BTRSC	STATUS,0
	MGOTO	_02490_DS_
	.line	1017, "main.c"; 	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8;
	MOVIA	0x30
	MOVAR	_TMRH
	.line	1018, "main.c"; 	TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xea
	SFUN	_TMR1
	.line	1019, "main.c"; 	PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
	BANKSEL	r0x1030
	MOVR	r0x1030,W
;;2	MOVAR	r0x1032
	SFUN	_PWM1DUTY
	MGOTO	_02491_DS_
;;unsigned compare: left < lit(0x100=256), size=2
_02490_DS_:
	.line	1021, "main.c"; 	else if((duty>=256)&&(duty<512))
	MOVIA	0x00
	BANKSEL	r0x1030
	SUBAR	r0x1030,W
	MOVIA	0x01
	BANKSEL	r0x102F
	SBCAR	r0x102F,W
	BTRSS	STATUS,0
	MGOTO	_02486_DS_
;;unsigned compare: left < lit(0x200=512), size=2
	MOVIA	0x00
	BANKSEL	r0x1030
	SUBAR	r0x1030,W
	MOVIA	0x02
	BANKSEL	r0x102F
	SBCAR	r0x102F,W
	BTRSC	STATUS,0
	MGOTO	_02486_DS_
	.line	1023, "main.c"; 	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8|C_PWM1_Duty_b8;
	MOVIA	0x31
	MOVAR	_TMRH
	.line	1024, "main.c"; 	TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xea
	SFUN	_TMR1
	.line	1025, "main.c"; 	duty-=256;
	BANKSEL	r0x1030
	MOVR	r0x1030,W
;;2	MOVAR	r0x1032
	.line	1026, "main.c"; 	PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
	SFUN	_PWM1DUTY
	MGOTO	_02491_DS_
;;unsigned compare: left < lit(0x200=512), size=2
_02486_DS_:
	.line	1028, "main.c"; 	else if((duty>=512)&&(duty<768))
	MOVIA	0x00
	BANKSEL	r0x1030
	SUBAR	r0x1030,W
	MOVIA	0x02
	BANKSEL	r0x102F
	SBCAR	r0x102F,W
	BTRSS	STATUS,0
	MGOTO	_02482_DS_
;;unsigned compare: left < lit(0x300=768), size=2
	MOVIA	0x00
	BANKSEL	r0x1030
	SUBAR	r0x1030,W
	MOVIA	0x03
	BANKSEL	r0x102F
	SBCAR	r0x102F,W
	BTRSC	STATUS,0
	MGOTO	_02482_DS_
	.line	1030, "main.c"; 	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8|C_PWM1_Duty_b9;
	MOVIA	0x32
	MOVAR	_TMRH
	.line	1031, "main.c"; 	TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xea
	SFUN	_TMR1
	.line	1032, "main.c"; 	duty-=512;
	BANKSEL	r0x1030
	MOVR	r0x1030,W
;;2	MOVAR	r0x1032
	.line	1033, "main.c"; 	PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
	SFUN	_PWM1DUTY
	MGOTO	_02491_DS_
_02482_DS_:
	.line	1037, "main.c"; 	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8|C_PWM1_Duty_b8|C_PWM1_Duty_b9;
	MOVIA	0x33
	MOVAR	_TMRH
	.line	1038, "main.c"; 	TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xea
	SFUN	_TMR1
	.line	1040, "main.c"; 	PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
	BANKSEL	r0x1030
	MOVR	r0x1030,W
	SFUN	_PWM1DUTY
_02491_DS_:
	.line	1042, "main.c"; 	if(on_flag)
	BANKSEL	r0x1031
	MOVR	r0x1031,W
	BTRSC	STATUS,2
	MGOTO	_02494_DS_
	.line	1044, "main.c"; 	T1CR2 = C_PS1_Dis | C_TMR1_ClkSrc_Inst;	// Prescaler 1:1 , Timer1 clock source is instruction clock   
	MOVIA	0x08
	SFUN	_T1CR2
	.line	1046, "main.c"; 	T1CR1 = C_PWM1_En | C_PWM1_Active_Hi | C_TMR1_Reload | C_TMR1_En;	// Enable PWM1 , Active_High , Non-Stop mode ,reloaded from TMR1[9:0] , enable Timer1  
	MOVIA	0x83
	SFUN	_T1CR1
_02494_DS_:
	.line	1048, "main.c"; 	}
	RETURN	
; exit point of _SET_LIGHT_PWM

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
.segment "code"; module=main, function=_SET_LIGHT_PWM_flash
	.debuginfo subprogram _SET_LIGHT_PWM_flash
_SET_LIGHT_PWM_flash:
; 2 exit points
	.line	1002, "main.c"; 	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8 | C_PWM1_Duty_b8;
	MOVIA	0x31
	MOVAR	_TMRH
	.line	1003, "main.c"; 	TMR1  = 0xc7;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xc7
	SFUN	_TMR1
	.line	1004, "main.c"; 	PWM1DUTY =0xE3;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H ) 
	MOVIA	0xe3
	SFUN	_PWM1DUTY
	.line	1005, "main.c"; 	T1CR2	 = C_PS1_Div64 | C_TMR1_ClkSrc_Inst;	// Prescaler 1:1 , Timer1 clock source is instruction clock
	MOVIA	0x05
	SFUN	_T1CR2
	.line	1006, "main.c"; 	T1CR1	 = C_PWM1_En | C_PWM1_Active_Hi | C_TMR1_Reload | C_TMR1_En;	// Enable PWM1 , Active_High , Non-Stop mode ,reloaded from TMR1[9:0] , enable Timer1	    
	MOVIA	0x83
	SFUN	_T1CR1
	.line	1007, "main.c"; 	}
	RETURN	
; exit point of _SET_LIGHT_PWM_flash

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
.segment "code"; module=main, function=_SET_Green_IR_flash
	.debuginfo subprogram _SET_Green_IR_flash
_SET_Green_IR_flash:
; 2 exit points
	.line	993, "main.c"; 	TMRH  = C_TMR2_Data_b9 | C_TMR2_Data_b8 | C_PWM2_Duty_b8;
	MOVIA	0xc4
	MOVAR	_TMRH
	.line	994, "main.c"; 	TMR2  = 0xc7;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xc7
	SFUN	_TMR2
	.line	995, "main.c"; 	PWM2DUTY =0xE3;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H ) 
	MOVIA	0xe3
	SFUN	_PWM2DUTY
	.line	996, "main.c"; 	T2CR2	 = C_PS2_Div128 | C_TMR2_ClkSrc_Inst;	// Prescaler 1:1 , Timer1 clock source is instruction clock
	MOVIA	0x06
	SFUN	_T2CR2
	.line	997, "main.c"; 	T2CR1	 = C_PWM2_En | C_PWM2_Active_Hi | C_TMR2_Reload | C_TMR2_En;	// Enable PWM1 , Active_High , Non-Stop mode ,reloaded from TMR1[9:0] , enable Timer1    
	MOVIA	0x83
	SFUN	_T2CR1
	.line	998, "main.c"; 	}
	RETURN	
; exit point of _SET_Green_IR_flash

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _SET_LIGHT_PWM
;   _SET_LIGHT_PWM
;   _SET_LIGHT_PWM
;   _SET_LIGHT_PWM
;2 compiler assigned registers:
;   STK01
;   STK00
;; Starting pCode block
.segment "code"; module=main, function=_IR2_Switch
	.debuginfo subprogram _IR2_Switch
_IR2_Switch:
; 2 exit points
	.line	948, "main.c"; 	if((IR3_state==IR3_OFF)||(IR3_state==IR3_FLASH_ON))
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BTRSC	STATUS,2
	MGOTO	_02443_DS_
	MOVR	_IR3_state,W
	XORIA	0x04
	BTRSC	STATUS,2
_02443_DS_:
	.line	950, "main.c"; 	return;
	MGOTO	_02466_DS_
	.line	952, "main.c"; 	if(IR2_PWM_time>0)
	BANKSEL	_IR2_PWM_time
	MOVR	_IR2_PWM_time,W
	BTRSC	STATUS,2
	MGOTO	_02464_DS_
	.line	954, "main.c"; 	IR2_PWM_time--;
	DECRSZ	_IR2_PWM_time,F
	.line	955, "main.c"; 	if(IR2_PWM_time==0)
	MGOTO	_02466_DS_
	.line	957, "main.c"; 	if(IR3_state==IR3_100_ON)
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02449_DS_
	.line	959, "main.c"; 	IR3_state=IR3_70_ON;
	MOVIA	0x02
	MOVAR	_IR3_state
	MGOTO	_02466_DS_
_02449_DS_:
	.line	962, "main.c"; 	else if(IR3_state==IR3_70_ON)
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02466_DS_
	.line	964, "main.c"; 	IR3_state=IR3_20_ON;
	MOVIA	0x03
	MOVAR	_IR3_state
	MGOTO	_02466_DS_
_02464_DS_:
	.line	969, "main.c"; 	else if(IR3_state==IR3_70_ON)
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02461_DS_
;;swapping arguments (AOP_TYPEs 1/3)
;;unsigned compare: left >= lit(0x2BF=703), size=2
	.line	971, "main.c"; 	if(IR2_PWM_duty>IR2_PWM_MID)
	MOVIA	0xbf
	BANKSEL	_IR2_PWM_duty
	SUBAR	_IR2_PWM_duty,W
	MOVIA	0x02
	SBCAR	(_IR2_PWM_duty + 1),W
	BTRSS	STATUS,0
	MGOTO	_02454_DS_
	.line	973, "main.c"; 	IR2_PWM_duty-=10;
	MOVIA	0xf6
	ADDAR	_IR2_PWM_duty,F
	MOVIA	0xff
	ADCAR	(_IR2_PWM_duty + 1),F
	.line	974, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,0);
	MOVIA	0x00
	MOVAR	STK01
	MOVR	_IR2_PWM_duty,W
	MOVAR	STK00
	MOVR	(_IR2_PWM_duty + 1),W
	MCALL	_SET_LIGHT_PWM
	MGOTO	_02466_DS_
_02454_DS_:
	.line	978, "main.c"; 	IR2_PWM_time=IR2_PWM_KEEP_TIME;
	MOVIA	0x0f
	BANKSEL	_IR2_PWM_time
	MOVAR	_IR2_PWM_time
	MGOTO	_02466_DS_
_02461_DS_:
	.line	981, "main.c"; 	else if(IR3_state==IR3_20_ON)
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	XORIA	0x03
	BTRSS	STATUS,2
	MGOTO	_02466_DS_
;;swapping arguments (AOP_TYPEs 1/3)
;;unsigned compare: left >= lit(0xCB=203), size=2
	.line	983, "main.c"; 	if(IR2_PWM_duty>IR2_PWM_MIN)
	MOVIA	0xcb
	BANKSEL	_IR2_PWM_duty
	SUBAR	_IR2_PWM_duty,W
	MOVIA	0x00
	SBCAR	(_IR2_PWM_duty + 1),W
	BTRSS	STATUS,0
	MGOTO	_02466_DS_
	.line	985, "main.c"; 	IR2_PWM_duty-=10;
	MOVIA	0xf6
	ADDAR	_IR2_PWM_duty,F
	MOVIA	0xff
	ADCAR	(_IR2_PWM_duty + 1),F
	.line	986, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,0);
	MOVIA	0x00
	MOVAR	STK01
	MOVR	_IR2_PWM_duty,W
	MOVAR	STK00
	MOVR	(_IR2_PWM_duty + 1),W
	MCALL	_SET_LIGHT_PWM
_02466_DS_:
	.line	989, "main.c"; 	}
	RETURN	
; exit point of _IR2_Switch

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _key2_function
;   _key3_function
;   _key2_function
;   _key3_function
;; Starting pCode block
.segment "code"; module=main, function=_key_handle
	.debuginfo subprogram _key_handle
_key_handle:
; 2 exit points
	.line	937, "main.c"; 	key2_function();
	MCALL	_key2_function
	.line	938, "main.c"; 	key3_function();  
	MCALL	_key3_function
	.line	939, "main.c"; 	}
	RETURN	
; exit point of _key_handle

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _read_LVD
;   _key_power_off
;   _ON_LONG_state_function
;   _key_power_off
;   _SET_Green_IR_flash
;   _SET_LIGHT_PWM_flash
;   _delay_ms
;   _SET_Green_IR_flash
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM_flash
;   _SET_LIGHT_PWM
;   _ON_LONG_state_function
;   _key_power_off
;   _read_LVD
;   _key_power_off
;   _ON_LONG_state_function
;   _key_power_off
;   _SET_Green_IR_flash
;   _SET_LIGHT_PWM_flash
;   _delay_ms
;   _SET_Green_IR_flash
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM_flash
;   _SET_LIGHT_PWM
;   _ON_LONG_state_function
;   _key_power_off
;2 compiler assigned registers:
;   STK00
;   STK01
;; Starting pCode block
.segment "code"; module=main, function=_key3_function
	.debuginfo subprogram _key3_function
_key3_function:
; 2 exit points
	.line	758, "main.c"; 	if((key2_change_flag)||(key3_change_flag))
	BANKSEL	_key2_change_flag
	MOVR	_key2_change_flag,W
	BTRSS	STATUS,2
	MGOTO	_02346_DS_
	BANKSEL	_key3_change_flag
	MOVR	_key3_change_flag,W
	BTRSC	STATUS,2
	MGOTO	_02349_DS_
_02346_DS_:
	.line	760, "main.c"; 	key2_change_flag=0;
	BANKSEL	_key2_change_flag
	CLRR	_key2_change_flag
	.line	761, "main.c"; 	key3_change_flag=0;
	BANKSEL	_key3_change_flag
	CLRR	_key3_change_flag
	.line	763, "main.c"; 	if((key2_state!=OFF_STATE)&&(key2_state!=LONG_REL_STATE))
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	BTRSC	STATUS,2
	MGOTO	_02310_DS_
	MOVR	_key2_state,W
	XORIA	0x04
	BTRSC	STATUS,2
	MGOTO	_02310_DS_
	.line	765, "main.c"; 	read_LVD();
	MCALL	_read_LVD
	.line	766, "main.c"; 	if(LVD_27_flag)
	BANKSEL	_LVD_27_flag
	MOVR	_LVD_27_flag,W
	BTRSS	STATUS,2
	.line	769, "main.c"; 	return;
	MGOTO	_02349_DS_
_02310_DS_:
	.line	772, "main.c"; 	switch(key2_state)
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	BTRSC	STATUS,2
	MGOTO	_02312_DS_
	MOVR	_key2_state,W
	XORIA	0x01
	BTRSC	STATUS,2
	MGOTO	_02319_DS_
	MOVR	_key2_state,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02320_DS_
	MOVR	_key2_state,W
	XORIA	0x03
	BTRSC	STATUS,2
	MGOTO	_02342_DS_
	MOVR	_key2_state,W
	XORIA	0x04
	BTRSC	STATUS,2
	MGOTO	_02343_DS_
	MGOTO	_02349_DS_
_02312_DS_:
	.line	775, "main.c"; 	key_power_off();
	MCALL	_key_power_off
	.line	776, "main.c"; 	if(IR3_state==IR3_FLASH_ON)
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	XORIA	0x04
	BTRSS	STATUS,2
	MGOTO	_02314_DS_
	.line	778, "main.c"; 	light_flash_flag=1;
	MOVIA	0x01
	BANKSEL	_light_flash_flag
	MOVAR	_light_flash_flag
	MGOTO	_02315_DS_
_02314_DS_:
	.line	782, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
_02315_DS_:
	.line	784, "main.c"; 	if(IR2_state==GIR_FLASH_ON)
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02317_DS_
	.line	786, "main.c"; 	IR_flash_flag=1;
	MOVIA	0x01
	BANKSEL	_IR_flash_flag
	MOVAR	_IR_flash_flag
	MGOTO	_02318_DS_
_02317_DS_:
	.line	790, "main.c"; 	IR_flash_flag=0;
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
_02318_DS_:
	.line	792, "main.c"; 	IR2_state=IR3_OFF;
	BANKSEL	_IR2_state
	CLRR	_IR2_state
	.line	793, "main.c"; 	IR3_state=GIR_OFF;	 
	BANKSEL	_IR3_state
	CLRR	_IR3_state
	.line	794, "main.c"; 	LVD_read_flag=0;							
	BANKSEL	_LVD_read_flag
	CLRR	_LVD_read_flag
	.line	795, "main.c"; 	slee_time=ENTER_SLEEP_TIME;
	MOVIA	0x03
	BANKSEL	_slee_time
	MOVAR	_slee_time
	.line	796, "main.c"; 	break;
	MGOTO	_02349_DS_
_02319_DS_:
	.line	799, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	800, "main.c"; 	IR_flash_flag=0;
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	.line	801, "main.c"; 	ON_LONG_state_function(1);
	MOVIA	0x01
	MCALL	_ON_LONG_state_function
	.line	802, "main.c"; 	break;	 
	MGOTO	_02349_DS_
_02320_DS_:
	.line	805, "main.c"; 	if((key3_state==KEY_IR1)||(key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02321_DS_
	MOVR	_key3_state,W
	XORIA	0x03
	BTRSC	STATUS,2
	MGOTO	_02321_DS_
	MOVR	_key3_state,W
	XORIA	0x04
	BTRSC	STATUS,2
_02321_DS_:
	.line	807, "main.c"; 	key_power_off();
	MCALL	_key_power_off
	.line	814, "main.c"; 	if(key3_state==KEY_IR1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02340_DS_
	.line	816, "main.c"; 	IR_CTRL_PIN=0;//IR1	
	BCR	_PORTBbits,0
	.line	818, "main.c"; 	if(IR_flash_flag==0)
	BANKSEL	_IR_flash_flag
	MOVR	_IR_flash_flag,W
	BTRSS	STATUS,2
	MGOTO	_02326_DS_
	.line	820, "main.c"; 	SET_Green_IR_flash();
	MCALL	_SET_Green_IR_flash
	.line	821, "main.c"; 	IR2_state=GIR_FLASH_ON;
	MOVIA	0x02
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	MGOTO	_02327_DS_
_02326_DS_:
	.line	826, "main.c"; 	IR2_state=GIR_100_ON;
	MOVIA	0x01
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	829, "main.c"; 	IR_PWM_PIN=1;             
	BSR	_PORTBbits,2
_02327_DS_:
	.line	831, "main.c"; 	IR2_pre_state=IR2_state;
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	BANKSEL	_IR2_pre_state
	MOVAR	_IR2_pre_state
	MGOTO	_02349_DS_
_02340_DS_:
	.line	833, "main.c"; 	else if(key3_state==KEY_LIGHT1_IR1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x03
	BTRSS	STATUS,2
	MGOTO	_02337_DS_
	.line	835, "main.c"; 	if(light_flash_flag==0)
	BANKSEL	_light_flash_flag
	MOVR	_light_flash_flag,W
	BTRSS	STATUS,2
	MGOTO	_02329_DS_
	.line	837, "main.c"; 	IR3_state=IR3_FLASH_ON;
	MOVIA	0x04
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	838, "main.c"; 	IR2_state=GIR_FLASH_ON;
	MOVIA	0x02
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	839, "main.c"; 	SET_LIGHT_PWM_flash();
	MCALL	_SET_LIGHT_PWM_flash
	.line	840, "main.c"; 	delay_ms(4);
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	841, "main.c"; 	IR_CTRL_PIN=0;//IR1	               
	BCR	_PORTBbits,0
	.line	842, "main.c"; 	SET_Green_IR_flash();	               
	MCALL	_SET_Green_IR_flash
	MGOTO	_02330_DS_
_02329_DS_:
	.line	851, "main.c"; 	IR3_state=IR3_100_ON; //light1           
	MOVIA	0x01
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	852, "main.c"; 	IR2_PWM_duty=IR2_PWM_MAX;  
	MOVIA	0xea
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x03
	MOVAR	(_IR2_PWM_duty + 1)
	.line	853, "main.c"; 	IR2_PWM_time=IR2_PWM_KEEP_TIME;
	MOVIA	0x0f
	BANKSEL	_IR2_PWM_time
	MOVAR	_IR2_PWM_time
	.line	854, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1); 
	MOVIA	0x01
	MOVAR	STK01
	MOVIA	0xea
	MOVAR	STK00
	MOVIA	0x03
	MCALL	_SET_LIGHT_PWM
	.line	855, "main.c"; 	delay_ms(4);					
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	856, "main.c"; 	IR2_state=GIR_100_ON;
	MOVIA	0x01
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	857, "main.c"; 	IR_CTRL_PIN=0;//IR1
	BCR	_PORTBbits,0
	.line	858, "main.c"; 	IR_PWM_PIN=1;					
	BSR	_PORTBbits,2
_02330_DS_:
	.line	860, "main.c"; 	IR2_pre_state=IR2_state;
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	BANKSEL	_IR2_pre_state
	MOVAR	_IR2_pre_state
	.line	861, "main.c"; 	IR3_pre_state=IR3_state;
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BANKSEL	_IR3_pre_state
	MOVAR	_IR3_pre_state
	MGOTO	_02349_DS_
_02337_DS_:
	.line	863, "main.c"; 	else if(key3_state==KEY_LIGHT1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x04
	BTRSS	STATUS,2
	MGOTO	_02349_DS_
	.line	865, "main.c"; 	if(light_flash_flag==0)
	BANKSEL	_light_flash_flag
	MOVR	_light_flash_flag,W
	BTRSS	STATUS,2
	MGOTO	_02332_DS_
	.line	867, "main.c"; 	IR3_state=IR3_FLASH_ON;								
	MOVIA	0x04
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	868, "main.c"; 	SET_LIGHT_PWM_flash();               
	MCALL	_SET_LIGHT_PWM_flash
	MGOTO	_02333_DS_
_02332_DS_:
	.line	872, "main.c"; 	LIGHT_PIN=1;								
	BSR	_PORTBbits,3
	.line	873, "main.c"; 	IR3_state=IR3_100_ON; //light1           
	MOVIA	0x01
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	874, "main.c"; 	IR2_PWM_duty=IR2_PWM_MAX;  
	MOVIA	0xea
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x03
	MOVAR	(_IR2_PWM_duty + 1)
	.line	875, "main.c"; 	IR2_PWM_time=IR2_PWM_KEEP_TIME;
	MOVIA	0x0f
	BANKSEL	_IR2_PWM_time
	MOVAR	_IR2_PWM_time
	.line	876, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1); 					   
	MOVIA	0x01
	MOVAR	STK01
	MOVIA	0xea
	MOVAR	STK00
	MOVIA	0x03
	MCALL	_SET_LIGHT_PWM
_02333_DS_:
	.line	878, "main.c"; 	IR3_pre_state=IR3_state;
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BANKSEL	_IR3_pre_state
	MOVAR	_IR3_pre_state
	.line	880, "main.c"; 	break;	 
	MGOTO	_02349_DS_
_02342_DS_:
	.line	916, "main.c"; 	ON_LONG_state_function(0);
	MOVIA	0x00
	MCALL	_ON_LONG_state_function
	.line	917, "main.c"; 	break;		 
	MGOTO	_02349_DS_
_02343_DS_:
	.line	919, "main.c"; 	slee_time=ENTER_SLEEP_TIME;
	MOVIA	0x03
	BANKSEL	_slee_time
	MOVAR	_slee_time
	.line	920, "main.c"; 	key2_state=OFF_STATE;
	BANKSEL	_key2_state
	CLRR	_key2_state
	.line	921, "main.c"; 	key_power_off();
	MCALL	_key_power_off
	.line	922, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	923, "main.c"; 	IR_flash_flag=0;			
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	.line	924, "main.c"; 	IR2_state=IR3_OFF;
	BANKSEL	_IR2_state
	CLRR	_IR2_state
	.line	925, "main.c"; 	IR3_state=GIR_OFF;
	BANKSEL	_IR3_state
	CLRR	_IR3_state
	.line	926, "main.c"; 	LVD_read_flag=0;            
	BANKSEL	_LVD_read_flag
	CLRR	_LVD_read_flag
_02349_DS_:
	.line	932, "main.c"; 	}
	RETURN	
; exit point of _key3_function

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
.segment "code"; module=main, function=_key2_function
	.debuginfo subprogram _key2_function
_key2_function:
; 2 exit points
	.line	710, "main.c"; 	switch(key2_num)
	BANKSEL	_key2_num
	MOVR	_key2_num,W
	XORIA	0x01
	BTRSC	STATUS,2
	MGOTO	_02241_DS_
	MOVR	_key2_num,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02250_DS_
	MOVR	_key2_num,W
	XORIA	0x03
	BTRSC	STATUS,2
	MGOTO	_02245_DS_
	MOVR	_key2_num,W
	XORIA	0x04
	BTRSC	STATUS,2
	MGOTO	_02256_DS_
	MGOTO	_02259_DS_
_02241_DS_:
	.line	713, "main.c"; 	key2_num=0; 
	BANKSEL	_key2_num
	CLRR	_key2_num
	.line	714, "main.c"; 	if(key2_state!=OFF_STATE)
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	BTRSC	STATUS,2
	MGOTO	_02243_DS_
	.line	716, "main.c"; 	key2_state=OFF_STATE;
	CLRR	_key2_state
	MGOTO	_02244_DS_
_02243_DS_:
	.line	720, "main.c"; 	key2_state=ON_STATE;        
	MOVIA	0x01
	BANKSEL	_key2_state
	MOVAR	_key2_state
_02244_DS_:
	.line	722, "main.c"; 	key2_change_flag=1;
	MOVIA	0x01
	BANKSEL	_key2_change_flag
	MOVAR	_key2_change_flag
	.line	723, "main.c"; 	break;
	MGOTO	_02259_DS_
_02245_DS_:
	.line	725, "main.c"; 	key2_num=0; 
	BANKSEL	_key2_num
	CLRR	_key2_num
	.line	726, "main.c"; 	if((key3_state==KEY_IR1)||(key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02246_DS_
	MOVR	_key3_state,W
	XORIA	0x03
	BTRSC	STATUS,2
	MGOTO	_02246_DS_
	MOVR	_key3_state,W
	XORIA	0x04
	BTRSS	STATUS,2
	MGOTO	_02259_DS_
_02246_DS_:
	.line	728, "main.c"; 	key2_state=DOUBLE_STATE;
	MOVIA	0x02
	BANKSEL	_key2_state
	MOVAR	_key2_state
	.line	729, "main.c"; 	key2_change_flag=1;
	MOVIA	0x01
	BANKSEL	_key2_change_flag
	MOVAR	_key2_change_flag
	.line	731, "main.c"; 	break;	 
	MGOTO	_02259_DS_
_02250_DS_:
	.line	733, "main.c"; 	if(key2_long_flag==0)
	BANKSEL	_key2_long_flag
	MOVR	_key2_long_flag,W
	BTRSS	STATUS,2
	MGOTO	_02259_DS_
	.line	735, "main.c"; 	if(key2_state==ON_STATE)
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02252_DS_
	.line	737, "main.c"; 	key2_long_flag=1;									 
	MOVIA	0x01
	BANKSEL	_key2_long_flag
	MOVAR	_key2_long_flag
	MGOTO	_02259_DS_
_02252_DS_:
	.line	741, "main.c"; 	key2_state=LONG_STATE;          
	MOVIA	0x03
	BANKSEL	_key2_state
	MOVAR	_key2_state
	.line	742, "main.c"; 	key2_long_flag=1;	
	MOVIA	0x01
	BANKSEL	_key2_long_flag
	MOVAR	_key2_long_flag
	.line	743, "main.c"; 	key2_change_flag=1;
	BANKSEL	_key2_change_flag
	MOVAR	_key2_change_flag
	.line	746, "main.c"; 	break;	 
	MGOTO	_02259_DS_
_02256_DS_:
	.line	748, "main.c"; 	key2_num=0;
	BANKSEL	_key2_num
	CLRR	_key2_num
	.line	749, "main.c"; 	key2_state=LONG_REL_STATE;
	MOVIA	0x04
	BANKSEL	_key2_state
	MOVAR	_key2_state
	.line	750, "main.c"; 	key2_change_flag=1;
	MOVIA	0x01
	BANKSEL	_key2_change_flag
	MOVAR	_key2_change_flag
_02259_DS_:
	.line	755, "main.c"; 	}
	RETURN	
; exit point of _key2_function

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _key2_scan
;   _key3_scan
;   _key2_scan
;   _key3_scan
;; Starting pCode block
.segment "code"; module=main, function=_key_scan
	.debuginfo subprogram _key_scan
_key_scan:
; 2 exit points
	.line	646, "main.c"; 	key2_scan();  
	MCALL	_key2_scan
	.line	647, "main.c"; 	key3_scan(); 
	MCALL	_key3_scan
	.line	649, "main.c"; 	}
	RETURN	
; exit point of _key_scan

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
.segment "code"; module=main, function=_key3_scan
	.debuginfo subprogram _key3_scan
_key3_scan:
; 2 exit points
	.line	561, "main.c"; 	if(KEY_31==0)
	BTRSC	_PORTAbits,7
	MGOTO	_02142_DS_
	.line	563, "main.c"; 	key3_pos=KEY_31_Data;       
	MOVIA	0x02
	BANKSEL	_key3_pos
	MOVAR	_key3_pos
	MGOTO	_02143_DS_
_02142_DS_:
	.line	565, "main.c"; 	else if(KEY_32==0)
	BTRSC	_PORTAbits,4
	MGOTO	_02139_DS_
	.line	567, "main.c"; 	key3_pos=KEY_32_Data;        
	MOVIA	0x04
	BANKSEL	_key3_pos
	MOVAR	_key3_pos
	MGOTO	_02143_DS_
_02139_DS_:
	.line	569, "main.c"; 	else if(KEY_33==0)
	BTRSC	_PORTAbits,5
	MGOTO	_02136_DS_
	.line	571, "main.c"; 	key3_pos=KEY_33_Data;       
	MOVIA	0x08
	BANKSEL	_key3_pos
	MOVAR	_key3_pos
	MGOTO	_02143_DS_
_02136_DS_:
	.line	575, "main.c"; 	key3_pos=KEY_30_Data;
	MOVIA	0x01
	BANKSEL	_key3_pos
	MOVAR	_key3_pos
_02143_DS_:
	.line	578, "main.c"; 	if(key3_pos==key3_pre_pos)//相同位置则跳出
	BANKSEL	_key3_pre_pos
	MOVR	_key3_pre_pos,W
	BANKSEL	_key3_pos
	XORAR	_key3_pos,W
	BTRSS	STATUS,2
	MGOTO	_02145_DS_
	.line	580, "main.c"; 	key3_cnt=0;       
	BANKSEL	_key3_cnt
	CLRR	_key3_cnt
	.line	581, "main.c"; 	key3_lock_flag=0;
	BANKSEL	_key3_lock_flag
	CLRR	_key3_lock_flag
	MGOTO	_02146_DS_
_02145_DS_:
	.line	585, "main.c"; 	key3_lock_flag=1;
	MOVIA	0x01
	BANKSEL	_key3_lock_flag
	MOVAR	_key3_lock_flag
_02146_DS_:
	.line	588, "main.c"; 	if(key3_lock_flag==1)
	BANKSEL	_key3_lock_flag
	MOVR	_key3_lock_flag,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02169_DS_
	.line	590, "main.c"; 	key3_cnt++;
	BANKSEL	_key3_cnt
	INCR	_key3_cnt,F
;;unsigned compare: left < lit(0x3=3), size=1
	.line	591, "main.c"; 	if((key3_cnt>=KEY_STABLE_TIME)&&(key3_pos!=KEY_30_Data))
	MOVIA	0x03
	SUBAR	_key3_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02164_DS_
	BANKSEL	_key3_pos
	MOVR	_key3_pos,W
	XORIA	0x01
	BTRSC	STATUS,2
	MGOTO	_02164_DS_
	.line	593, "main.c"; 	key3_cnt=0;
	BANKSEL	_key3_cnt
	CLRR	_key3_cnt
	.line	594, "main.c"; 	key3_lock_flag=0; 
	BANKSEL	_key3_lock_flag
	CLRR	_key3_lock_flag
	.line	596, "main.c"; 	if(KEY_31==0)
	BTRSC	_PORTAbits,7
	MGOTO	_02153_DS_
	.line	598, "main.c"; 	key3_state=KEY_IR1;       
	MOVIA	0x02
	BANKSEL	_key3_state
	MOVAR	_key3_state
	MGOTO	_02154_DS_
_02153_DS_:
	.line	600, "main.c"; 	else if(KEY_32==0)
	BTRSC	_PORTAbits,4
	MGOTO	_02150_DS_
	.line	602, "main.c"; 	key3_state=KEY_LIGHT1_IR1;       
	MOVIA	0x03
	BANKSEL	_key3_state
	MOVAR	_key3_state
	MGOTO	_02154_DS_
_02150_DS_:
	.line	604, "main.c"; 	else if(KEY_33==0)
	BTRSC	_PORTAbits,5
	MGOTO	_02154_DS_
	.line	606, "main.c"; 	key3_state=KEY_LIGHT1;       
	MOVIA	0x04
	BANKSEL	_key3_state
	MOVAR	_key3_state
_02154_DS_:
	.line	613, "main.c"; 	key3_pre_pos=key3_pos;
	BANKSEL	_key3_pos
	MOVR	_key3_pos,W
	BANKSEL	_key3_pre_pos
	MOVAR	_key3_pre_pos
	.line	614, "main.c"; 	key3_change_flag=1;	
	MOVIA	0x01
	BANKSEL	_key3_change_flag
	MOVAR	_key3_change_flag
	.line	615, "main.c"; 	if((key2_state==DOUBLE_STATE)&&(key3_state!=KEY_OFF)) //change to on state when change k2
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02169_DS_
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x01
	BTRSC	STATUS,2
	MGOTO	_02169_DS_
	.line	617, "main.c"; 	key2_state=ON_STATE;
	MOVIA	0x01
	BANKSEL	_key2_state
	MOVAR	_key2_state
	.line	618, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	619, "main.c"; 	IR_flash_flag=0;							
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	MGOTO	_02169_DS_
;;unsigned compare: left < lit(0x32=50), size=1
_02164_DS_:
	.line	622, "main.c"; 	else if((key3_cnt>=KEY_OFF_STABLE_TIME)&&(key3_pos==KEY_30_Data))
	MOVIA	0x32
	BANKSEL	_key3_cnt
	SUBAR	_key3_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02169_DS_
	BANKSEL	_key3_pos
	MOVR	_key3_pos,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02169_DS_
	.line	624, "main.c"; 	key3_cnt=0;
	BANKSEL	_key3_cnt
	CLRR	_key3_cnt
	.line	625, "main.c"; 	key3_lock_flag=0;   		 
	BANKSEL	_key3_lock_flag
	CLRR	_key3_lock_flag
	.line	626, "main.c"; 	key3_state=KEY_OFF;
	MOVIA	0x01
	BANKSEL	_key3_state
	MOVAR	_key3_state
	.line	627, "main.c"; 	key3_pre_pos=key3_pos;
	BANKSEL	_key3_pos
	MOVR	_key3_pos,W
	BANKSEL	_key3_pre_pos
	MOVAR	_key3_pre_pos
	.line	628, "main.c"; 	key3_change_flag=1;
	MOVIA	0x01
	BANKSEL	_key3_change_flag
	MOVAR	_key3_change_flag
	.line	629, "main.c"; 	if(key2_state==DOUBLE_STATE) //change to on state when change k2
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02169_DS_
	.line	631, "main.c"; 	key2_state=ON_STATE;
	MOVIA	0x01
	MOVAR	_key2_state
	.line	632, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	633, "main.c"; 	IR_flash_flag=0;							
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
_02169_DS_:
	.line	637, "main.c"; 	}
	RETURN	
; exit point of _key3_scan

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;2 compiler assigned registers:
;   r0x1034
;   r0x1035
;; Starting pCode block
.segment "code"; module=main, function=_key2_scan
	.debuginfo subprogram _key2_scan
_key2_scan:
; 2 exit points
	.line	485, "main.c"; 	if(KEY_2==1)//按键2松开
	BANKSEL	r0x1034
	CLRR	r0x1034
	BTRSC	_PORTAbits,0
	INCR	r0x1034,F
	MOVR	r0x1034,W
;;1	MOVAR	r0x1035
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02128_DS_
	.line	487, "main.c"; 	key2_lock_flag=0;
	BANKSEL	_key2_lock_flag
	CLRR	_key2_lock_flag
	.line	488, "main.c"; 	key2_cnt=0; 
	BANKSEL	_key2_cnt
	CLRR	_key2_cnt
	.line	489, "main.c"; 	if(key2_short_flag)
	BANKSEL	_key2_short_flag
	MOVR	_key2_short_flag,W
	BTRSC	STATUS,2
	MGOTO	_02109_DS_
	.line	493, "main.c"; 	key2_cnt1++;
	BANKSEL	_key2_cnt1
	INCR	_key2_cnt1,F
;;unsigned compare: left < lit(0x32=50), size=1
	.line	494, "main.c"; 	if(key2_cnt1>=DOUBLE_KEY_TIME)
	MOVIA	0x32
	SUBAR	_key2_cnt1,W
	BTRSS	STATUS,0
	MGOTO	_02130_DS_
	.line	507, "main.c"; 	key2_cnt1=0;
	CLRR	_key2_cnt1
	.line	508, "main.c"; 	key2_presss_cnt=0;
	BANKSEL	_key2_presss_cnt
	CLRR	_key2_presss_cnt
	.line	509, "main.c"; 	key2_short_flag=0;
	BANKSEL	_key2_short_flag
	CLRR	_key2_short_flag
	MGOTO	_02130_DS_
_02109_DS_:
	.line	513, "main.c"; 	else if(key2_long_flag)
	BANKSEL	_key2_long_flag
	MOVR	_key2_long_flag,W
	BTRSC	STATUS,2
	MGOTO	_02130_DS_
	.line	515, "main.c"; 	key2_long_flag=0;
	CLRR	_key2_long_flag
	.line	516, "main.c"; 	key2_num=KEY_LONG_REL;
	MOVIA	0x04
	BANKSEL	_key2_num
	MOVAR	_key2_num
	MGOTO	_02130_DS_
_02128_DS_:
	.line	519, "main.c"; 	else if(key2_lock_flag==0)//按键按下
	BANKSEL	_key2_lock_flag
	MOVR	_key2_lock_flag,W
	BTRSS	STATUS,2
	MGOTO	_02125_DS_
	.line	521, "main.c"; 	key2_cnt++;
	BANKSEL	_key2_cnt
	INCR	_key2_cnt,F
;;unsigned compare: left < lit(0x3=3), size=1
	.line	522, "main.c"; 	if(key2_cnt>=KEY_STABLE_TIME)
	MOVIA	0x03
	SUBAR	_key2_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02130_DS_
	.line	524, "main.c"; 	key2_cnt=0;
	CLRR	_key2_cnt
	.line	525, "main.c"; 	key2_cnt1=0;
	BANKSEL	_key2_cnt1
	CLRR	_key2_cnt1
	.line	526, "main.c"; 	key2_lock_flag=1;
	MOVIA	0x01
	BANKSEL	_key2_lock_flag
	MOVAR	_key2_lock_flag
	.line	527, "main.c"; 	key2_short_flag=1;
	BANKSEL	_key2_short_flag
	MOVAR	_key2_short_flag
	.line	528, "main.c"; 	key2_long_flag=0;
	BANKSEL	_key2_long_flag
	CLRR	_key2_long_flag
	.line	530, "main.c"; 	key2_presss_cnt++;
	BANKSEL	_key2_presss_cnt
	INCR	_key2_presss_cnt,F
	.line	531, "main.c"; 	if(key2_presss_cnt==1)
	MOVR	_key2_presss_cnt,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02114_DS_
	.line	533, "main.c"; 	key2_num=KEY_SHORT; //单击
	MOVIA	0x01
	BANKSEL	_key2_num
	MOVAR	_key2_num
	.line	535, "main.c"; 	IR2_pre_state=IR2_state;
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	BANKSEL	_IR2_pre_state
	MOVAR	_IR2_pre_state
	.line	536, "main.c"; 	IR3_pre_state=IR3_state;
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BANKSEL	_IR3_pre_state
	MOVAR	_IR3_pre_state
	MGOTO	_02130_DS_
_02114_DS_:
	.line	538, "main.c"; 	else if(key2_presss_cnt==2)
	BANKSEL	_key2_presss_cnt
	MOVR	_key2_presss_cnt,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02130_DS_
	.line	540, "main.c"; 	key2_num=KEY_DOUBLE; //双击
	MOVIA	0x03
	BANKSEL	_key2_num
	MOVAR	_key2_num
	.line	541, "main.c"; 	key2_presss_cnt=0; 
	BANKSEL	_key2_presss_cnt
	CLRR	_key2_presss_cnt
	MGOTO	_02130_DS_
;;unsigned compare: left < lit(0x3C=60), size=1
_02125_DS_:
	.line	545, "main.c"; 	else if((key2_cnt<LONG_KEY_TIME)&&(key2_long_flag==0))
	MOVIA	0x3c
	BANKSEL	_key2_cnt
	SUBAR	_key2_cnt,W
	BTRSC	STATUS,0
	MGOTO	_02121_DS_
	BANKSEL	_key2_long_flag
	MOVR	_key2_long_flag,W
	BTRSS	STATUS,2
	MGOTO	_02121_DS_
	.line	547, "main.c"; 	key2_cnt++;  
	BANKSEL	_key2_cnt
	INCR	_key2_cnt,F
	MGOTO	_02130_DS_
_02121_DS_:
	.line	549, "main.c"; 	else if(key2_long_flag==0)
	BANKSEL	_key2_long_flag
	MOVR	_key2_long_flag,W
	BTRSS	STATUS,2
	MGOTO	_02130_DS_
	.line	551, "main.c"; 	key2_num=KEY_LONG;//长按
	MOVIA	0x02
	BANKSEL	_key2_num
	MOVAR	_key2_num
	.line	552, "main.c"; 	key2_cnt=0;
	BANKSEL	_key2_cnt
	CLRR	_key2_cnt
	.line	553, "main.c"; 	key2_cnt1=0;
	BANKSEL	_key2_cnt1
	CLRR	_key2_cnt1
	.line	554, "main.c"; 	key2_lock_flag=1;
	MOVIA	0x01
	BANKSEL	_key2_lock_flag
	MOVAR	_key2_lock_flag
	.line	555, "main.c"; 	key2_short_flag=0;		  
	BANKSEL	_key2_short_flag
	CLRR	_key2_short_flag
	.line	556, "main.c"; 	key2_presss_cnt=0;	
	BANKSEL	_key2_presss_cnt
	CLRR	_key2_presss_cnt
_02130_DS_:
	.line	558, "main.c"; 	}
	RETURN	
; exit point of _key2_scan

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _wakeup_init
;   _wakeup_init
;; Starting pCode block
.segment "code"; module=main, function=_init_parameter
	.debuginfo subprogram _init_parameter
_init_parameter:
; 2 exit points
	.line	413, "main.c"; 	wakeup_init();
	MCALL	_wakeup_init
	.line	414, "main.c"; 	slee_time=ENTER_SLEEP_TIME;
	MOVIA	0x03
	BANKSEL	_slee_time
	MOVAR	_slee_time
	.line	415, "main.c"; 	}
	RETURN	
; exit point of _init_parameter

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
.segment "code"; module=main, function=_wakeup_init
	.debuginfo subprogram _wakeup_init
_wakeup_init:
; 2 exit points
	.line	370, "main.c"; 	time_cnt=0;
	BANKSEL	_time_cnt
	CLRR	_time_cnt
	.line	371, "main.c"; 	enter_sleep_flag=0;
	BANKSEL	_enter_sleep_flag
	CLRR	_enter_sleep_flag
	.line	372, "main.c"; 	time_cnt2=0;
	BANKSEL	_time_cnt2
	CLRR	_time_cnt2
	.line	377, "main.c"; 	LVD_dect_flag=0;
	BANKSEL	_LVD_dect_flag
	CLRR	_LVD_dect_flag
	.line	378, "main.c"; 	led_cnt=0;
	BANKSEL	_led_cnt
	CLRR	_led_cnt
	.line	379, "main.c"; 	led_cnt2=0;
	BANKSEL	_led_cnt2
	CLRR	_led_cnt2
	.line	380, "main.c"; 	key2_cnt=0;
	BANKSEL	_key2_cnt
	CLRR	_key2_cnt
	.line	381, "main.c"; 	key2_num=0;
	BANKSEL	_key2_num
	CLRR	_key2_num
	.line	382, "main.c"; 	key2_lock_flag=0;
	BANKSEL	_key2_lock_flag
	CLRR	_key2_lock_flag
	.line	383, "main.c"; 	key2_short_flag=0;
	BANKSEL	_key2_short_flag
	CLRR	_key2_short_flag
	.line	384, "main.c"; 	key2_long_flag=0;
	BANKSEL	_key2_long_flag
	CLRR	_key2_long_flag
	.line	385, "main.c"; 	key2_cnt1=0;
	BANKSEL	_key2_cnt1
	CLRR	_key2_cnt1
	.line	386, "main.c"; 	key2_presss_cnt=0;	
	BANKSEL	_key2_presss_cnt
	CLRR	_key2_presss_cnt
	.line	387, "main.c"; 	IR2_state=0;
	BANKSEL	_IR2_state
	CLRR	_IR2_state
	.line	389, "main.c"; 	IR3_state=0;
	BANKSEL	_IR3_state
	CLRR	_IR3_state
	.line	390, "main.c"; 	key3_cnt=0;
	BANKSEL	_key3_cnt
	CLRR	_key3_cnt
	.line	391, "main.c"; 	key3_num=0;
	BANKSEL	_key3_num
	CLRR	_key3_num
	.line	392, "main.c"; 	key3_lock_flag=0;
	BANKSEL	_key3_lock_flag
	CLRR	_key3_lock_flag
	.line	393, "main.c"; 	key3_short_flag=0;
	BANKSEL	_key3_short_flag
	CLRR	_key3_short_flag
	.line	394, "main.c"; 	key3_long_flag=0;
	BANKSEL	_key3_long_flag
	CLRR	_key3_long_flag
	.line	395, "main.c"; 	key3_cnt1=0;
	BANKSEL	_key3_cnt1
	CLRR	_key3_cnt1
	.line	396, "main.c"; 	key3_presss_cnt=0;
	BANKSEL	_key3_presss_cnt
	CLRR	_key3_presss_cnt
	.line	397, "main.c"; 	LVD_read_flag=0;
	BANKSEL	_LVD_read_flag
	CLRR	_LVD_read_flag
	.line	398, "main.c"; 	key3_state=1;
	MOVIA	0x01
	BANKSEL	_key3_state
	MOVAR	_key3_state
	.line	399, "main.c"; 	key3_pos=0;		
	BANKSEL	_key3_pos
	CLRR	_key3_pos
	.line	400, "main.c"; 	key3_pre_pos=0;	
	BANKSEL	_key3_pre_pos
	CLRR	_key3_pre_pos
	.line	401, "main.c"; 	key3_change_flag=0;	
	BANKSEL	_key3_change_flag
	CLRR	_key3_change_flag
	.line	402, "main.c"; 	key2_state=0;
	BANKSEL	_key2_state
	CLRR	_key2_state
	.line	403, "main.c"; 	key2_change_flag=0;
	BANKSEL	_key2_change_flag
	CLRR	_key2_change_flag
	.line	404, "main.c"; 	IR_flash_flag=0;
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	.line	405, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	406, "main.c"; 	IR2_pre_state=IR2_state;
	BANKSEL	_IR2_pre_state
	CLRR	_IR2_pre_state
	.line	407, "main.c"; 	IR3_pre_state=IR3_state;
	BANKSEL	_IR3_pre_state
	CLRR	_IR3_pre_state
	.line	408, "main.c"; 	LVD_27_flag=0;
	BANKSEL	_LVD_27_flag
	CLRR	_LVD_27_flag
	.line	409, "main.c"; 	read_adc_flag=0;	
	BANKSEL	_read_adc_flag
	CLRR	_read_adc_flag
	.line	410, "main.c"; 	}
	RETURN	
; exit point of _wakeup_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;5 compiler assigned registers:
;   r0x102A
;   STK00
;   r0x102B
;   r0x102C
;   r0x102D
;; Starting pCode block
.segment "code"; module=main, function=_delay_ms
	.debuginfo subprogram _delay_ms
;local variable name mapping:
	.debuginfo complex-type (local-sym "_i" 2 "main.c" 194 (basetype 2 signed) split "r0x102C" "r0x102D")
_delay_ms:
; 2 exit points
	.line	192, "main.c"; 	void delay_ms(int count)//1ms
	BANKSEL	r0x102A
	MOVAR	r0x102A
	MOVR	STK00,W
	BANKSEL	r0x102B
	MOVAR	r0x102B
;;swapping arguments (AOP_TYPEs 1/2)
;;signed compare: left >= lit(0x1=1), size=2, mask=ffff
_02031_DS_:
	.line	195, "main.c"; 	for(;count>0;count--)
	BANKSEL	r0x102A
	MOVR	r0x102A,W
	ADDIA	0x80
	ADDIA	0x80
	BTRSS	STATUS,2
	MGOTO	_02053_DS_
	MOVIA	0x01
	BANKSEL	r0x102B
	SUBAR	r0x102B,W
_02053_DS_:
	BTRSS	STATUS,0
	MGOTO	_02033_DS_
	.line	197, "main.c"; 	for(i=0;i<100;i++);
	MOVIA	0x64
	BANKSEL	r0x102C
	MOVAR	r0x102C
	BANKSEL	r0x102D
	CLRR	r0x102D
_02029_DS_:
	MOVIA	0xff
	BANKSEL	r0x102C
	ADDAR	r0x102C,F
	MOVIA	0xff
	BANKSEL	r0x102D
	ADCAR	r0x102D,F
	MOVR	r0x102D,W
	BANKSEL	r0x102C
	IORAR	r0x102C,W
	BTRSS	STATUS,2
	MGOTO	_02029_DS_
	.line	195, "main.c"; 	for(;count>0;count--)
	MOVIA	0xff
	BANKSEL	r0x102B
	ADDAR	r0x102B,F
	MOVIA	0xff
	BANKSEL	r0x102A
	ADCAR	r0x102A,F
	MGOTO	_02031_DS_
_02033_DS_:
	.line	199, "main.c"; 	}
	RETURN	
; exit point of _delay_ms

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;3 compiler assigned registers:
;   r0x1036
;   STK00
;   r0x1037
;; Starting pCode block
.segment "code"; module=main, function=_delay_us
	.debuginfo subprogram _delay_us
_delay_us:
; 2 exit points
	.line	187, "main.c"; 	void delay_us(int count)//1=40us
	BANKSEL	r0x1036
	MOVAR	r0x1036
	MOVR	STK00,W
	BANKSEL	r0x1037
	MOVAR	r0x1037
;;swapping arguments (AOP_TYPEs 1/2)
;;signed compare: left >= lit(0x1=1), size=2, mask=ffff
_02007_DS_:
	.line	189, "main.c"; 	for(;count>0;count--);
	BANKSEL	r0x1036
	MOVR	r0x1036,W
	ADDIA	0x80
	ADDIA	0x80
	BTRSS	STATUS,2
	MGOTO	_02020_DS_
	MOVIA	0x01
	BANKSEL	r0x1037
	SUBAR	r0x1037,W
_02020_DS_:
	BTRSS	STATUS,0
	MGOTO	_02009_DS_
	MOVIA	0xff
	BANKSEL	r0x1037
	ADDAR	r0x1037,F
	MOVIA	0xff
	BANKSEL	r0x1036
	ADCAR	r0x1036,F
	MGOTO	_02007_DS_
_02009_DS_:
	.line	190, "main.c"; 	}
	RETURN	
; exit point of _delay_us


;	code size estimation:
;	 1090+  305 =  1395 instructions ( 3400 byte)

	end
