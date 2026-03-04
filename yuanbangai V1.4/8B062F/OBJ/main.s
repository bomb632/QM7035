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
	extern	_Turn_off_PWM1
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
	extern	_IR3_PWM_time
	extern	_IR3_PWM_duty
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
	extern	_lvd_flash_5s_flag
	extern	_lvd_flash_5s_cnt
	extern	_lvd_boot_lock_flag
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
r0x1039:
	.res	1
.segment "uninit"
r0x1038:
	.res	1
.segment "uninit"
r0x102D:
	.res	1
.segment "uninit"
r0x102C:
	.res	1
.segment "uninit"
r0x102E:
	.res	1
.segment "uninit"
r0x102F:
	.res	1
.segment "uninit"
r0x103A:
	.res	1
.segment "uninit"
r0x103B:
	.res	1
.segment "uninit"
r0x1036:
	.res	1
.segment "uninit"
r0x1032:
	.res	1
.segment "uninit"
r0x1031:
	.res	1
.segment "uninit"
r0x1033:
	.res	1
.segment "uninit"
r0x1030:
	.res	1
.segment "uninit"
r0x1035:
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
_lvd_boot_lock_flag:
	.debuginfo complex-type (symbol "_lvd_boot_lock_flag" 1 global "main.c" 58 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_lvd_flash_5s_cnt:
	.debuginfo complex-type (symbol "_lvd_flash_5s_cnt" 1 global "main.c" 59 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_lvd_flash_5s_flag:
	.debuginfo complex-type (symbol "_lvd_flash_5s_flag" 1 global "main.c" 60 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_time_cnt:
	.debuginfo complex-type (symbol "_time_cnt" 1 global "main.c" 67 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_time_cnt2:
	.debuginfo complex-type (symbol "_time_cnt2" 1 global "main.c" 68 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_slee_time:
	.debuginfo complex-type (symbol "_slee_time" 1 global "main.c" 69 (basetype 1 unsigned))

	dw	0x0a	; 10


.segment "idata"
_led_cnt:
	.debuginfo complex-type (symbol "_led_cnt" 1 global "main.c" 70 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_led_cnt2:
	.debuginfo complex-type (symbol "_led_cnt2" 1 global "main.c" 71 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_cnt:
	.debuginfo complex-type (symbol "_key2_cnt" 1 global "main.c" 74 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_num:
	.debuginfo complex-type (symbol "_key2_num" 1 global "main.c" 75 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_lock_flag:
	.debuginfo complex-type (symbol "_key2_lock_flag" 1 global "main.c" 76 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_short_flag:
	.debuginfo complex-type (symbol "_key2_short_flag" 1 global "main.c" 77 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_long_flag:
	.debuginfo complex-type (symbol "_key2_long_flag" 1 global "main.c" 78 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_cnt1:
	.debuginfo complex-type (symbol "_key2_cnt1" 1 global "main.c" 79 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_presss_cnt:
	.debuginfo complex-type (symbol "_key2_presss_cnt" 1 global "main.c" 80 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_cnt:
	.debuginfo complex-type (symbol "_key3_cnt" 1 global "main.c" 83 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_num:
	.debuginfo complex-type (symbol "_key3_num" 1 global "main.c" 84 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_lock_flag:
	.debuginfo complex-type (symbol "_key3_lock_flag" 1 global "main.c" 85 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_short_flag:
	.debuginfo complex-type (symbol "_key3_short_flag" 1 global "main.c" 86 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_long_flag:
	.debuginfo complex-type (symbol "_key3_long_flag" 1 global "main.c" 87 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_cnt1:
	.debuginfo complex-type (symbol "_key3_cnt1" 1 global "main.c" 88 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_presss_cnt:
	.debuginfo complex-type (symbol "_key3_presss_cnt" 1 global "main.c" 89 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR2_PWM_duty:
	.debuginfo complex-type (symbol "_IR2_PWM_duty" 2 global "main.c" 92 (basetype 2 unsigned))

	dw	0x00, 0x00	; 0


.segment "idata"
_IR2_PWM_time:
	.debuginfo complex-type (symbol "_IR2_PWM_time" 1 global "main.c" 93 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR2_state:
	.debuginfo complex-type (symbol "_IR2_state" 1 global "main.c" 94 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR3_state:
	.debuginfo complex-type (symbol "_IR3_state" 1 global "main.c" 97 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR3_PWM_duty:
	.debuginfo complex-type (symbol "_IR3_PWM_duty" 2 global "main.c" 98 (basetype 2 unsigned))

	dw	0x00, 0x00	; 0


.segment "idata"
_IR3_PWM_time:
	.debuginfo complex-type (symbol "_IR3_PWM_time" 1 global "main.c" 99 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_LVD_dect_flag:
	.debuginfo complex-type (symbol "_LVD_dect_flag" 1 global "main.c" 101 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_LVD_read_flag:
	.debuginfo complex-type (symbol "_LVD_read_flag" 1 global "main.c" 102 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_enter_sleep_flag:
	.debuginfo complex-type (symbol "_enter_sleep_flag" 1 global "main.c" 103 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_state:
	.debuginfo complex-type (symbol "_key3_state" 1 global "main.c" 106 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_pos:
	.debuginfo complex-type (symbol "_key3_pos" 1 global "main.c" 107 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_pre_pos:
	.debuginfo complex-type (symbol "_key3_pre_pos" 1 global "main.c" 108 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key3_change_flag:
	.debuginfo complex-type (symbol "_key3_change_flag" 1 global "main.c" 109 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_state:
	.debuginfo complex-type (symbol "_key2_state" 1 global "main.c" 112 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_key2_change_flag:
	.debuginfo complex-type (symbol "_key2_change_flag" 1 global "main.c" 113 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR_flash_flag:
	.debuginfo complex-type (symbol "_IR_flash_flag" 1 global "main.c" 116 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_light_flash_flag:
	.debuginfo complex-type (symbol "_light_flash_flag" 1 global "main.c" 117 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR2_pre_state:
	.debuginfo complex-type (symbol "_IR2_pre_state" 1 global "main.c" 118 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_IR3_pre_state:
	.debuginfo complex-type (symbol "_IR3_pre_state" 1 global "main.c" 119 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_LVD_27_flag:
	.debuginfo complex-type (symbol "_LVD_27_flag" 1 global "main.c" 120 (basetype 1 unsigned))

	dw	0x00	; 0


.segment "idata"
_read_adc_flag:
	.debuginfo complex-type (symbol "_read_adc_flag" 1 global "main.c" 121 (basetype 1 unsigned))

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
;   r0x103A
;   r0x103B
;; Starting pCode block
_isr:
; 0 exit points
	.line	210, "main.c"; 	void isr(void) __interrupt(0)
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
	.line	219, "main.c"; 	if(INTFbits.T0IF)
	BTRSS	_INTFbits,0
	MGOTO	_02089_DS_
	.line	221, "main.c"; 	TMR0 = SET_TIME0_VALUE;
	MOVIA	0x85
	MOVAR	_TMR0
	.line	224, "main.c"; 	time_cnt++;
	BANKSEL	_time_cnt
	INCR	_time_cnt,F
;;unsigned compare: left < lit(0x5=5), size=1
	.line	225, "main.c"; 	if(time_cnt>=5)  //5ms
	MOVIA	0x05
	SUBAR	_time_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02087_DS_
	.line	227, "main.c"; 	time_cnt=0;	
	CLRR	_time_cnt
	.line	229, "main.c"; 	key_scan();		  
	MCALL	_key_scan
	.line	231, "main.c"; 	if((LVD_dect_flag)&&((IR2_state!=IR3_OFF)||(IR3_state!=GIR_OFF))&&(!lvd_flash_5s_flag))
	BANKSEL	_LVD_dect_flag
	MOVR	_LVD_dect_flag,W
	BTRSC	STATUS,2
	MGOTO	_02061_DS_
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	BTRSS	STATUS,2
	MGOTO	_02064_DS_
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BTRSC	STATUS,2
	MGOTO	_02061_DS_
_02064_DS_:
	BANKSEL	_lvd_flash_5s_flag
	MOVR	_lvd_flash_5s_flag,W
	BTRSS	STATUS,2
	MGOTO	_02061_DS_
	.line	233, "main.c"; 	led_cnt++;	
	BANKSEL	_led_cnt
	INCR	_led_cnt,F
;;unsigned compare: left < lit(0x64=100), size=1
	.line	234, "main.c"; 	if(led_cnt>=100)
	MOVIA	0x64
	SUBAR	_led_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02061_DS_
	.line	236, "main.c"; 	led_cnt=0;
	CLRR	_led_cnt
	.line	238, "main.c"; 	LVD_LED_PIN=!LVD_LED_PIN;
	BANKSEL	r0x103A
	CLRR	r0x103A
	BTRSC	_PORTAbits,2
	INCR	r0x103A,F
	MOVR	r0x103A,W
	MOVIA	0x00
	BTRSC	STATUS,2
	MOVIA	0x01
	BANKSEL	r0x103B
	MOVAR	r0x103B
	BANKSEL	r0x103A
	CLRR	r0x103A
	BANKSEL	r0x103B
	BTRSS	r0x103B,0
	MGOTO	_00001_DS_
	BANKSEL	r0x103A
	INCR	r0x103A,F
_00001_DS_:
	BANKSEL	r0x103A
	RRR	r0x103A,W
	BTRSS	STATUS,0
	BCR	_PORTAbits,2
	BTRSC	STATUS,0
	BSR	_PORTAbits,2
_02061_DS_:
	.line	242, "main.c"; 	if(lvd_flash_5s_flag)
	BANKSEL	_lvd_flash_5s_flag
	MOVR	_lvd_flash_5s_flag,W
	BTRSC	STATUS,2
	MGOTO	_02068_DS_
	.line	244, "main.c"; 	led_cnt++;
	BANKSEL	_led_cnt
	INCR	_led_cnt,F
;;unsigned compare: left < lit(0x64=100), size=1
	.line	245, "main.c"; 	if(led_cnt>=100)  // 500ms翻转一次（1秒闪烁1次）
	MOVIA	0x64
	SUBAR	_led_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02068_DS_
	.line	247, "main.c"; 	led_cnt=0;
	CLRR	_led_cnt
	.line	248, "main.c"; 	LVD_LED_PIN=!LVD_LED_PIN;
	BANKSEL	r0x103A
	CLRR	r0x103A
	BTRSC	_PORTAbits,2
	INCR	r0x103A,F
	MOVR	r0x103A,W
	MOVIA	0x00
	BTRSC	STATUS,2
	MOVIA	0x01
	BANKSEL	r0x103B
	MOVAR	r0x103B
	BANKSEL	r0x103A
	CLRR	r0x103A
	BANKSEL	r0x103B
	BTRSS	r0x103B,0
	MGOTO	_00002_DS_
	BANKSEL	r0x103A
	INCR	r0x103A,F
_00002_DS_:
	BANKSEL	r0x103A
	RRR	r0x103A,W
	BTRSS	STATUS,0
	BCR	_PORTAbits,2
	BTRSC	STATUS,0
	BSR	_PORTAbits,2
_02068_DS_:
	.line	252, "main.c"; 	time_cnt2++;
	BANKSEL	_time_cnt2
	INCR	_time_cnt2,F
;;unsigned compare: left < lit(0xC8=200), size=1
	.line	253, "main.c"; 	if(time_cnt2>=200)//1s
	MOVIA	0xc8
	SUBAR	_time_cnt2,W
	BTRSS	STATUS,0
	MGOTO	_02087_DS_
	.line	255, "main.c"; 	time_cnt2=0;
	CLRR	_time_cnt2
	.line	256, "main.c"; 	IR2_Switch();		     
	MCALL	_IR2_Switch
	.line	257, "main.c"; 	if((IR2_state!=IR3_OFF)||(IR3_state!=GIR_OFF))
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	BTRSS	STATUS,2
	MGOTO	_02071_DS_
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BTRSC	STATUS,2
	MGOTO	_02072_DS_
_02071_DS_:
	.line	259, "main.c"; 	led_cnt2++;
	BANKSEL	_led_cnt2
	INCR	_led_cnt2,F
;;unsigned compare: left < lit(0x14=20), size=1
	.line	260, "main.c"; 	if(led_cnt2>=READ_LVD_TIME)
	MOVIA	0x14
	SUBAR	_led_cnt2,W
	BTRSS	STATUS,0
	MGOTO	_02072_DS_
	.line	262, "main.c"; 	led_cnt2=0;
	CLRR	_led_cnt2
	.line	264, "main.c"; 	read_adc_flag=1;
	MOVIA	0x01
	BANKSEL	_read_adc_flag
	MOVAR	_read_adc_flag
_02072_DS_:
	.line	268, "main.c"; 	if(lvd_flash_5s_flag)
	BANKSEL	_lvd_flash_5s_flag
	MOVR	_lvd_flash_5s_flag,W
	BTRSC	STATUS,2
	MGOTO	_02077_DS_
	.line	270, "main.c"; 	lvd_flash_5s_cnt--;
	BANKSEL	_lvd_flash_5s_cnt
	DECRSZ	_lvd_flash_5s_cnt,F
	.line	271, "main.c"; 	if(lvd_flash_5s_cnt == 0)
	MGOTO	_02077_DS_
	.line	273, "main.c"; 	lvd_flash_5s_flag = 0;  // 5秒结束，停止闪烁
	BANKSEL	_lvd_flash_5s_flag
	CLRR	_lvd_flash_5s_flag
	.line	274, "main.c"; 	LVD_LED_PIN = 1;        // 熄灭LVD灯
	BSR	_PORTAbits,2
_02077_DS_:
	.line	278, "main.c"; 	if(slee_time>0)
	BANKSEL	_slee_time
	MOVR	_slee_time,W
	BTRSC	STATUS,2
	MGOTO	_02087_DS_
	.line	280, "main.c"; 	slee_time--;
	DECRSZ	_slee_time,F
	.line	281, "main.c"; 	if(slee_time==0)
	MGOTO	_02087_DS_
	.line	283, "main.c"; 	if(key2_state==OFF_STATE)
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	BTRSS	STATUS,2
	MGOTO	_02087_DS_
	.line	285, "main.c"; 	enter_sleep_flag=1;
	MOVIA	0x01
	BANKSEL	_enter_sleep_flag
	MOVAR	_enter_sleep_flag
_02087_DS_:
	.line	293, "main.c"; 	INTF= (char)~(C_INT_TMR0);			// Clear T0IF flag bit		
	MOVIA	0xfe
	MOVAR	_INTF
_02089_DS_:
	.line	296, "main.c"; 	if(INTFbits.PABIF)
	BTRSS	_INTFbits,1
	MGOTO	_02092_DS_
	.line	298, "main.c"; 	INTFbits.PABIF = 0;					// Clear PABIF(PortB input change interrupt flag bit)
	MOVIA	0xfd
	MOVAR	(_INTFbits + 0)
	.line	299, "main.c"; 	key_scan();
	MCALL	_key_scan
_02092_DS_:
	.line	307, "main.c"; 	}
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
	.line	310, "main.c"; 	DISI();
	DISI
	.line	322, "main.c"; 	IOSTB = 0x00;   //set PB2 input,others output
	CLRA	
	IOST	_IOSTB
	.line	324, "main.c"; 	PORTB = 0x01;                           		// all low
	MOVIA	0x01
	MOVAR	_PORTB
	.line	329, "main.c"; 	PCON &=~(1<<4);   //PA5 Pull-High Resistor   
	BCR	_PCON,4
	.line	331, "main.c"; 	IOSTA = C_PA0_Input|C_PA4_Input|C_PA5_Input|C_PA7_Input;				// PA5 set input mode,others set to output mode
	MOVIA	0xb1
	IOST	_IOSTA
	.line	332, "main.c"; 	AWUCON =C_PA0_Wakeup;
	MOVIA	0x01
	MOVAR	_AWUCON
	.line	333, "main.c"; 	APHCON = (char)~( C_PA0_PHB|C_PA4_PHB|C_PA7_PHB); 		// Enable PA4 Pull-High Resistor,others disable	
	MOVIA	0x6e
	IOST	_APHCON
	.line	334, "main.c"; 	PORTA = 0x04;									// PA4 to high,others to low
	MOVIA	0x04
	MOVAR	_PORTA
	.line	337, "main.c"; 	PCON1 = C_TMR0_Dis;						// Disable Timer0
	CLRA	
	IOST	_PCON1
	.line	338, "main.c"; 	TMR0 = SET_TIME0_VALUE;								// Load 0x00 to TMR0 (Initial Timer0 register)
	MOVIA	0x85
	MOVAR	_TMR0
	.line	340, "main.c"; 	T0MD = C_PS0_TMR0 | C_PS0_Div8;		// Prescaler0 is assigned to Timer0, Prescaler0 dividing rate = 1:8,clock source is instruction clock
	MOVIA	0x02
	T0MD	
	.line	348, "main.c"; 	INTE =  C_INT_TMR0|C_INT_PABKey; 	// Enable Timer0、Timer1、WDT overflow interrupt	
	MOVIA	0x03
	MOVAR	_INTE
	.line	350, "main.c"; 	PCON1 = C_TMR0_En;	
	MOVIA	0x01
	IOST	_PCON1
	.line	351, "main.c"; 	INTF = 0;   // Clear all interrupt flags
	CLRR	_INTF
	.line	354, "main.c"; 	ENI();
	ENI
	.line	357, "main.c"; 	init_parameter();
	MCALL	_init_parameter
_02100_DS_:
	.line	365, "main.c"; 	CLRWDT();//上电执行CLRWDT指令将清除WDT、预分频器 0。并设置/ TO标志位为 1。
	clrwdt
	.line	368, "main.c"; 	LVD_handle();        
	MCALL	_LVD_handle
	.line	369, "main.c"; 	key_handle();
	MCALL	_key_handle
	.line	371, "main.c"; 	if(enter_sleep_flag==1)
	BANKSEL	_enter_sleep_flag
	MOVR	_enter_sleep_flag,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02100_DS_
	.line	374, "main.c"; 	PCONbits.WDTEN = 0;						// disable WDT         
	BCR	_PCONbits,7
	.line	375, "main.c"; 	UPDATE_REG(PORTA);					// Read PORTA Data buffer
	MOVR	_PORTA,F
	.line	377, "main.c"; 	enter_sleep_flag=0;
	BANKSEL	_enter_sleep_flag
	CLRR	_enter_sleep_flag
	.line	378, "main.c"; 	SLEEP();							// 1. Execute instruction to enters Halt mode (from Normal mode)
	sleep
	nop
	nop
	.line	381, "main.c"; 	delay_ms(1);
	MOVIA	0x01
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	382, "main.c"; 	init_parameter();
	MCALL	_init_parameter
	.line	385, "main.c"; 	PCONbits.WDTEN = 1;						// enable WDT          
	BSR	_PCONbits,7
	MGOTO	_02100_DS_
	.line	390, "main.c"; 	}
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
	.line	1316, "main.c"; 	if(read_adc_flag==1)
	BANKSEL	_read_adc_flag
	MOVR	_read_adc_flag,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02586_DS_
	.line	1318, "main.c"; 	read_adc_flag=0;
	CLRR	_read_adc_flag
	.line	1319, "main.c"; 	read_LVD();
	MCALL	_read_LVD
_02586_DS_:
	.line	1321, "main.c"; 	}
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
;   _SET_LIGHT_PWM
;   _delay_ms
;   _delay_ms
;   _SET_LIGHT_PWM
;   _SET_LIGHT_PWM
;   _delay_ms
;   _key_power_off
;   _key_power_off
;   _read_LVD
;   _SET_Green_IR_flash
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM
;   _delay_ms
;   _delay_ms
;   _SET_LIGHT_PWM
;   _SET_LIGHT_PWM
;   _delay_ms
;   _key_power_off
;3 compiler assigned registers:
;   r0x1035
;   STK01
;   STK00
;; Starting pCode block
.segment "code"; module=main, function=_ON_LONG_state_function
	.debuginfo subprogram _ON_LONG_state_function
;local variable name mapping:
	.debuginfo complex-type (local-sym "_state_flag" 1 "main.c" 1228 (basetype 1 unsigned) split "r0x1035")
_ON_LONG_state_function:
; 2 exit points
	.line	1228, "main.c"; 	void ON_LONG_state_function(unsigned char state_flag)
	BANKSEL	r0x1035
	MOVAR	r0x1035
	.line	1230, "main.c"; 	if((key3_state==KEY_IR1)||(key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02506_DS_
	MOVR	_key3_state,W
	XORIA	0x03
	BTRSC	STATUS,2
	MGOTO	_02506_DS_
	MOVR	_key3_state,W
	XORIA	0x04
	BTRSS	STATUS,2
	MGOTO	_02507_DS_
_02506_DS_:
	.line	1232, "main.c"; 	key_power_off();
	MCALL	_key_power_off
	.line	1233, "main.c"; 	if(LVD_read_flag==0)
	BANKSEL	_LVD_read_flag
	MOVR	_LVD_read_flag,W
	BTRSS	STATUS,2
	MGOTO	_02507_DS_
	.line	1235, "main.c"; 	LVD_read_flag=1;
	MOVIA	0x01
	MOVAR	_LVD_read_flag
	.line	1236, "main.c"; 	read_LVD();
	MCALL	_read_LVD
_02507_DS_:
	.line	1239, "main.c"; 	if(LVD_27_flag)
	BANKSEL	_LVD_27_flag
	MOVR	_LVD_27_flag,W
	BTRSS	STATUS,2
	.line	1241, "main.c"; 	return;
	MGOTO	_02533_DS_
	.line	1243, "main.c"; 	if(key3_state==KEY_IR1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02531_DS_
	.line	1245, "main.c"; 	IR_CTRL_PIN=0;
	BCR	_PORTBbits,0
	.line	1246, "main.c"; 	if((state_flag)||(IR2_pre_state!=GIR_FLASH_ON))
	BANKSEL	r0x1035
	MOVR	r0x1035,W
	BTRSS	STATUS,2
	MGOTO	_02512_DS_
	BANKSEL	_IR2_pre_state
	MOVR	_IR2_pre_state,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02513_DS_
_02512_DS_:
	.line	1248, "main.c"; 	IR2_state=GIR_100_ON;
	MOVIA	0x01
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	1250, "main.c"; 	IR_PWM_PIN=1; 	            	      
	BSR	_PORTBbits,2
	MGOTO	_02533_DS_
_02513_DS_:
	.line	1254, "main.c"; 	IR2_state=GIR_FLASH_ON;
	MOVIA	0x02
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	1255, "main.c"; 	SET_Green_IR_flash();
	MCALL	_SET_Green_IR_flash
	MGOTO	_02533_DS_
_02531_DS_:
	.line	1258, "main.c"; 	else if(key3_state==KEY_LIGHT1_IR1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x03
	BTRSS	STATUS,2
	MGOTO	_02528_DS_
	.line	1260, "main.c"; 	if((state_flag)||(IR2_pre_state!=GIR_FLASH_ON))
	BANKSEL	r0x1035
	MOVR	r0x1035,W
	BTRSS	STATUS,2
	MGOTO	_02516_DS_
	BANKSEL	_IR2_pre_state
	MOVR	_IR2_pre_state,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02517_DS_
_02516_DS_:
	.line	1262, "main.c"; 	IR3_state=IR3_100_ON; //light1           
	MOVIA	0x01
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	1263, "main.c"; 	IR2_PWM_duty=IR2_PWM_MIN;  
	MOVIA	0x2e
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x01
	MOVAR	(_IR2_PWM_duty + 1)
	.line	1265, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1);
	MOVAR	STK01
	MOVIA	0x2e
	MOVAR	STK00
	MOVIA	0x01
	MCALL	_SET_LIGHT_PWM
	.line	1266, "main.c"; 	delay_ms(4);
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	1267, "main.c"; 	IR2_state=GIR_100_ON;
	MOVIA	0x01
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	1268, "main.c"; 	IR_CTRL_PIN=0;//IR1				        
	BCR	_PORTBbits,0
	.line	1269, "main.c"; 	IR_PWM_PIN=1;												
	BSR	_PORTBbits,2
	MGOTO	_02533_DS_
_02517_DS_:
	.line	1273, "main.c"; 	IR3_state=IR3_FLASH_ON;
	MOVIA	0x04
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	1274, "main.c"; 	IR2_state=GIR_FLASH_ON;
	MOVIA	0x02
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	1275, "main.c"; 	IR2_PWM_duty=IR2_PWM_MID;
	MOVIA	0x5a
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x02
	MOVAR	(_IR2_PWM_duty + 1)
	.line	1276, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1);
	MOVIA	0x01
	MOVAR	STK01
	MOVIA	0x5a
	MOVAR	STK00
	MOVIA	0x02
	MCALL	_SET_LIGHT_PWM
	.line	1277, "main.c"; 	delay_ms(4);		               
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	1279, "main.c"; 	delay_ms(4);
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	1280, "main.c"; 	IR_CTRL_PIN=0;//IR1
	BCR	_PORTBbits,0
	.line	1281, "main.c"; 	IR_PWM_PIN=1;					   
	BSR	_PORTBbits,2
	MGOTO	_02533_DS_
_02528_DS_:
	.line	1285, "main.c"; 	else if(key3_state==KEY_LIGHT1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x04
	BTRSS	STATUS,2
	MGOTO	_02525_DS_
	.line	1287, "main.c"; 	if((state_flag)||(IR3_pre_state!=IR3_FLASH_ON))
	BANKSEL	r0x1035
	MOVR	r0x1035,W
	BTRSS	STATUS,2
	MGOTO	_02520_DS_
	BANKSEL	_IR3_pre_state
	MOVR	_IR3_pre_state,W
	XORIA	0x04
	BTRSC	STATUS,2
	MGOTO	_02521_DS_
_02520_DS_:
	.line	1289, "main.c"; 	IR3_state=IR3_100_ON; //light1           
	MOVIA	0x01
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	1290, "main.c"; 	IR2_PWM_duty=IR2_PWM_MIN;  
	MOVIA	0x2e
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x01
	MOVAR	(_IR2_PWM_duty + 1)
	.line	1292, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1);				  				  
	MOVAR	STK01
	MOVIA	0x2e
	MOVAR	STK00
	MOVIA	0x01
	MCALL	_SET_LIGHT_PWM
	MGOTO	_02533_DS_
_02521_DS_:
	.line	1296, "main.c"; 	IR3_state=IR3_FLASH_ON;
	MOVIA	0x04
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	1297, "main.c"; 	IR2_PWM_duty=IR2_PWM_MID;
	MOVIA	0x5a
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x02
	MOVAR	(_IR2_PWM_duty + 1)
	.line	1298, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1);
	MOVIA	0x01
	MOVAR	STK01
	MOVIA	0x5a
	MOVAR	STK00
	MOVIA	0x02
	MCALL	_SET_LIGHT_PWM
	.line	1299, "main.c"; 	delay_ms(4);
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	MGOTO	_02533_DS_
_02525_DS_:
	.line	1304, "main.c"; 	slee_time=ENTER_SLEEP_TIME;		          
	MOVIA	0x03
	BANKSEL	_slee_time
	MOVAR	_slee_time
	.line	1305, "main.c"; 	key2_state=OFF_STATE;
	BANKSEL	_key2_state
	CLRR	_key2_state
	.line	1306, "main.c"; 	key_power_off();
	MCALL	_key_power_off
	.line	1307, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	1308, "main.c"; 	IR_flash_flag=0;			
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	.line	1309, "main.c"; 	IR2_state=IR3_OFF;
	BANKSEL	_IR2_state
	CLRR	_IR2_state
	.line	1310, "main.c"; 	IR3_state=GIR_OFF;
	BANKSEL	_IR3_state
	CLRR	_IR3_state
	.line	1311, "main.c"; 	LVD_read_flag=0;                      
	BANKSEL	_LVD_read_flag
	CLRR	_LVD_read_flag
_02533_DS_:
	.line	1313, "main.c"; 	}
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
;   r0x1030
;   STK00
;; Starting pCode block
.segment "code"; module=main, function=_read_LVD
	.debuginfo subprogram _read_LVD
_read_LVD:
; 2 exit points
	.line	1151, "main.c"; 	PCONbits.LVDEN = 0;					// Enable LVD
	BCR	_PCONbits,5
	.line	1152, "main.c"; 	PCON1&=0xE3;
	IOSTR	_PCON1
	BANKSEL	r0x1030
	MOVAR	r0x1030
	MOVIA	0xe3
	ANDAR	r0x1030,F
	MOVR	r0x1030,W
	IOST	_PCON1
	.line	1153, "main.c"; 	PCON1 |= C_LVD_2P7V;					// Set LVDS[2:0]=100b(3.0V), Timer0 disable
	IOSTR	_PCON1
	MOVAR	r0x1030
	MOVIA	0x0c
	IORAR	r0x1030,F
	MOVR	r0x1030,W
	IOST	_PCON1
	.line	1154, "main.c"; 	PCONbits.LVDEN = 1;					// Enable LVD	 	 
	BSR	_PCONbits,5
	.line	1155, "main.c"; 	delay_ms(2);
	MOVIA	0x02
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	1156, "main.c"; 	temp=PCON1 & 0x40;
	IOSTR	_PCON1
	BANKSEL	r0x1030
	MOVAR	r0x1030
	BTRSS	r0x1030,6
	MGOTO	_02494_DS_
	.line	1159, "main.c"; 	LVD_27_flag=0; 
	BANKSEL	_LVD_27_flag
	CLRR	_LVD_27_flag
	MGOTO	_02495_DS_
_02494_DS_:
	.line	1163, "main.c"; 	LVD_27_flag=1;
	MOVIA	0x01
	BANKSEL	_LVD_27_flag
	MOVAR	_LVD_27_flag
	.line	1164, "main.c"; 	slee_time=ENTER_SLEEP_TIME;	
	MOVIA	0x03
	BANKSEL	_slee_time
	MOVAR	_slee_time
	.line	1165, "main.c"; 	if(key2_state!=OFF_STATE)
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	BTRSC	STATUS,2
	MGOTO	_02492_DS_
	.line	1167, "main.c"; 	key2_state=OFF_STATE;
	CLRR	_key2_state
	.line	1168, "main.c"; 	key3_state=KEY_OFF;
	MOVIA	0x01
	BANKSEL	_key3_state
	MOVAR	_key3_state
	.line	1169, "main.c"; 	Turn_off_light_PWM(); 
	MCALL	_Turn_off_light_PWM
	.line	1170, "main.c"; 	Turn_off_GIR_PWM();
	MCALL	_Turn_off_GIR_PWM
	.line	1171, "main.c"; 	LIGHT_PIN=0; 
	BCR	_PORTBbits,3
	.line	1172, "main.c"; 	IR_CTRL_PIN=1;
	BSR	_PORTBbits,0
	.line	1173, "main.c"; 	IR_PWM_PIN=0; 
	BCR	_PORTBbits,2
	.line	1174, "main.c"; 	LVD_LED_PIN=1;//led
	BSR	_PORTAbits,2
	.line	1175, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	1176, "main.c"; 	IR_flash_flag=0;			
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	.line	1177, "main.c"; 	IR2_state=IR3_OFF;
	BANKSEL	_IR2_state
	CLRR	_IR2_state
	.line	1178, "main.c"; 	IR3_state=GIR_OFF;
	BANKSEL	_IR3_state
	CLRR	_IR3_state
	.line	1179, "main.c"; 	LVD_read_flag=0; 
	BANKSEL	_LVD_read_flag
	CLRR	_LVD_read_flag
_02492_DS_:
	.line	1181, "main.c"; 	return;	     
	MGOTO	_02499_DS_
_02495_DS_:
	.line	1183, "main.c"; 	PCONbits.LVDEN = 0;					// Enable LVD
	BCR	_PCONbits,5
	.line	1184, "main.c"; 	PCON1&=0xE3;
	IOSTR	_PCON1
	BANKSEL	r0x1030
	MOVAR	r0x1030
	MOVIA	0xe3
	ANDAR	r0x1030,F
	MOVR	r0x1030,W
	IOST	_PCON1
	.line	1185, "main.c"; 	PCON1 |= C_LVD_3P0V;					// Set LVDS[2:0]=100b(3.0V), Timer0 disable
	IOSTR	_PCON1
	MOVAR	r0x1030
	BSR	r0x1030,4
	MOVR	r0x1030,W
	IOST	_PCON1
	.line	1186, "main.c"; 	PCONbits.LVDEN = 1;					// Enable LVD	
	BSR	_PCONbits,5
	.line	1187, "main.c"; 	delay_ms(2);		
	MOVIA	0x02
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	1189, "main.c"; 	temp=PCON1 & 0x40;
	IOSTR	_PCON1
	BANKSEL	r0x1030
	MOVAR	r0x1030
	BTRSS	r0x1030,6
	MGOTO	_02497_DS_
	.line	1193, "main.c"; 	LVD_dect_flag = 0;
	BANKSEL	_LVD_dect_flag
	CLRR	_LVD_dect_flag
	.line	1194, "main.c"; 	LVD_LED_PIN=1;
	BSR	_PORTAbits,2
	.line	1195, "main.c"; 	lvd_boot_lock_flag = 0;  // 电压≥3V，解除开机锁定
	BANKSEL	_lvd_boot_lock_flag
	CLRR	_lvd_boot_lock_flag
	.line	1196, "main.c"; 	lvd_flash_5s_flag = 0;   // 停止5秒闪烁
	BANKSEL	_lvd_flash_5s_flag
	CLRR	_lvd_flash_5s_flag
	.line	1197, "main.c"; 	lvd_flash_5s_cnt = 0;    // 重置闪烁计时
	BANKSEL	_lvd_flash_5s_cnt
	CLRR	_lvd_flash_5s_cnt
	MGOTO	_02498_DS_
_02497_DS_:
	.line	1201, "main.c"; 	led_cnt=0;     
	BANKSEL	_led_cnt
	CLRR	_led_cnt
	.line	1206, "main.c"; 	LVD_LED_PIN=0;           // 先点亮LED，后续进入闪烁逻辑
	BCR	_PORTAbits,2
	.line	1208, "main.c"; 	LVD_dect_flag = 0;
	BANKSEL	_LVD_dect_flag
	CLRR	_LVD_dect_flag
	.line	1209, "main.c"; 	LVD_LED_PIN=1;
	BSR	_PORTAbits,2
	.line	1210, "main.c"; 	lvd_boot_lock_flag = 0;  // 电压≥3V，解除开机锁定
	BANKSEL	_lvd_boot_lock_flag
	CLRR	_lvd_boot_lock_flag
	.line	1211, "main.c"; 	lvd_flash_5s_flag = 0;   // 停止5秒闪烁
	BANKSEL	_lvd_flash_5s_flag
	CLRR	_lvd_flash_5s_flag
	.line	1212, "main.c"; 	lvd_flash_5s_cnt = 0;    // 重置闪烁计时
	BANKSEL	_lvd_flash_5s_cnt
	CLRR	_lvd_flash_5s_cnt
_02498_DS_:
	.line	1214, "main.c"; 	led_cnt2=0;
	BANKSEL	_led_cnt2
	CLRR	_led_cnt2
_02499_DS_:
	.line	1215, "main.c"; 	}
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
	.line	1114, "main.c"; 	Turn_off_light_PWM(); 
	MCALL	_Turn_off_light_PWM
	.line	1115, "main.c"; 	Turn_off_GIR_PWM();
	MCALL	_Turn_off_GIR_PWM
	.line	1116, "main.c"; 	LIGHT_PIN=0; 
	BCR	_PORTBbits,3
	.line	1117, "main.c"; 	IR_CTRL_PIN=1;
	BSR	_PORTBbits,0
	.line	1118, "main.c"; 	IR_PWM_PIN=0; 
	BCR	_PORTBbits,2
	.line	1119, "main.c"; 	LVD_LED_PIN=1;//led
	BSR	_PORTAbits,2
	.line	1120, "main.c"; 	}
	RETURN	
; exit point of _key_power_off

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;1 compiler assigned register :
;   r0x102C
;; Starting pCode block
.segment "code"; module=main, function=_Turn_off_GIR_PWM
	.debuginfo subprogram _Turn_off_GIR_PWM
_Turn_off_GIR_PWM:
; 2 exit points
	.line	1099, "main.c"; 	T2CR1&=~(1<<7); //disable PWM5
	SFUNR	_T2CR1
	BANKSEL	r0x102C
	MOVAR	r0x102C
	BCR	r0x102C,7
	MOVR	r0x102C,W
	SFUN	_T2CR1
	.line	1100, "main.c"; 	T2CR1&=~(1<<0);  //disable TIMER5 
	SFUNR	_T2CR1
	MOVAR	r0x102C
	BCR	r0x102C,0
	MOVR	r0x102C,W
	SFUN	_T2CR1
	.line	1102, "main.c"; 	}
	RETURN	
; exit point of _Turn_off_GIR_PWM

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;1 compiler assigned register :
;   r0x102C
;; Starting pCode block
.segment "code"; module=main, function=_Turn_off_light_PWM
	.debuginfo subprogram _Turn_off_light_PWM
_Turn_off_light_PWM:
; 2 exit points
	.line	1092, "main.c"; 	T1CR1&=~(1<<7); //disable PWM1
	SFUNR	_T1CR1
	BANKSEL	r0x102C
	MOVAR	r0x102C
	BCR	r0x102C,7
	MOVR	r0x102C,W
	SFUN	_T1CR1
	.line	1093, "main.c"; 	T1CR1&=~(1<<0);  //disable TIMER1 
	SFUNR	_T1CR1
	MOVAR	r0x102C
	BCR	r0x102C,0
	MOVR	r0x102C,W
	SFUN	_T1CR1
	.line	1096, "main.c"; 	}
	RETURN	
; exit point of _Turn_off_light_PWM

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;6 compiler assigned registers:
;   r0x1031
;   STK00
;   r0x1032
;   STK01
;   r0x1033
;   r0x1034
;; Starting pCode block
.segment "code"; module=main, function=_SET_LIGHT_PWM
	.debuginfo subprogram _SET_LIGHT_PWM
;local variable name mapping:
	.debuginfo complex-type (local-sym "_on_flag" 1 "main.c" 1049 (basetype 1 unsigned) split "r0x1033")
_SET_LIGHT_PWM:
; 2 exit points
	.line	1049, "main.c"; 	void SET_LIGHT_PWM(unsigned short duty,unsigned char on_flag)
	BANKSEL	r0x1031
	MOVAR	r0x1031
	MOVR	STK00,W
	BANKSEL	r0x1032
	MOVAR	r0x1032
	MOVR	STK01,W
	BANKSEL	r0x1033
	MOVAR	r0x1033
;;swapping arguments (AOP_TYPEs 1/2)
;;unsigned compare: left >= lit(0x400=1024), size=2
	.line	1052, "main.c"; 	if(duty>1023)
	MOVIA	0x00
	BANKSEL	r0x1032
	SUBAR	r0x1032,W
	MOVIA	0x04
	BANKSEL	r0x1031
	SBCAR	r0x1031,W
	BTRSS	STATUS,0
	MGOTO	_02460_DS_
	.line	1054, "main.c"; 	duty=1023;
	MOVIA	0xff
	BANKSEL	r0x1032
	MOVAR	r0x1032
	MOVIA	0x03
	BANKSEL	r0x1031
	MOVAR	r0x1031
;;unsigned compare: left < lit(0x100=256), size=2
_02460_DS_:
	.line	1056, "main.c"; 	if(duty<256)
	MOVIA	0x00
	BANKSEL	r0x1032
	SUBAR	r0x1032,W
	MOVIA	0x01
	BANKSEL	r0x1031
	SBCAR	r0x1031,W
	BTRSC	STATUS,0
	MGOTO	_02470_DS_
	.line	1058, "main.c"; 	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8;
	MOVIA	0x30
	MOVAR	_TMRH
	.line	1059, "main.c"; 	TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xea
	SFUN	_TMR1
	.line	1060, "main.c"; 	PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
	BANKSEL	r0x1032
	MOVR	r0x1032,W
;;2	MOVAR	r0x1034
	SFUN	_PWM1DUTY
	MGOTO	_02471_DS_
;;unsigned compare: left < lit(0x100=256), size=2
_02470_DS_:
	.line	1062, "main.c"; 	else if((duty>=256)&&(duty<512))
	MOVIA	0x00
	BANKSEL	r0x1032
	SUBAR	r0x1032,W
	MOVIA	0x01
	BANKSEL	r0x1031
	SBCAR	r0x1031,W
	BTRSS	STATUS,0
	MGOTO	_02466_DS_
;;unsigned compare: left < lit(0x200=512), size=2
	MOVIA	0x00
	BANKSEL	r0x1032
	SUBAR	r0x1032,W
	MOVIA	0x02
	BANKSEL	r0x1031
	SBCAR	r0x1031,W
	BTRSC	STATUS,0
	MGOTO	_02466_DS_
	.line	1064, "main.c"; 	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8|C_PWM1_Duty_b8;
	MOVIA	0x31
	MOVAR	_TMRH
	.line	1065, "main.c"; 	TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xea
	SFUN	_TMR1
	.line	1066, "main.c"; 	duty-=256;
	BANKSEL	r0x1032
	MOVR	r0x1032,W
;;2	MOVAR	r0x1034
	.line	1067, "main.c"; 	PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
	SFUN	_PWM1DUTY
	MGOTO	_02471_DS_
;;unsigned compare: left < lit(0x200=512), size=2
_02466_DS_:
	.line	1069, "main.c"; 	else if((duty>=512)&&(duty<768))
	MOVIA	0x00
	BANKSEL	r0x1032
	SUBAR	r0x1032,W
	MOVIA	0x02
	BANKSEL	r0x1031
	SBCAR	r0x1031,W
	BTRSS	STATUS,0
	MGOTO	_02462_DS_
;;unsigned compare: left < lit(0x300=768), size=2
	MOVIA	0x00
	BANKSEL	r0x1032
	SUBAR	r0x1032,W
	MOVIA	0x03
	BANKSEL	r0x1031
	SBCAR	r0x1031,W
	BTRSC	STATUS,0
	MGOTO	_02462_DS_
	.line	1071, "main.c"; 	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8|C_PWM1_Duty_b9;
	MOVIA	0x32
	MOVAR	_TMRH
	.line	1072, "main.c"; 	TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xea
	SFUN	_TMR1
	.line	1073, "main.c"; 	duty-=512;
	BANKSEL	r0x1032
	MOVR	r0x1032,W
;;2	MOVAR	r0x1034
	.line	1074, "main.c"; 	PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
	SFUN	_PWM1DUTY
	MGOTO	_02471_DS_
_02462_DS_:
	.line	1078, "main.c"; 	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8|C_PWM1_Duty_b8|C_PWM1_Duty_b9;
	MOVIA	0x33
	MOVAR	_TMRH
	.line	1079, "main.c"; 	TMR1  = SET_TIME1_L_VALUE;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xea
	SFUN	_TMR1
	.line	1081, "main.c"; 	PWM1DUTY =(unsigned char)duty;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H )     
	BANKSEL	r0x1032
	MOVR	r0x1032,W
	SFUN	_PWM1DUTY
_02471_DS_:
	.line	1083, "main.c"; 	if(on_flag)
	BANKSEL	r0x1033
	MOVR	r0x1033,W
	BTRSC	STATUS,2
	MGOTO	_02474_DS_
	.line	1085, "main.c"; 	T1CR2 = C_PS1_Dis | C_TMR1_ClkSrc_Inst;	// Prescaler 1:1 , Timer1 clock source is instruction clock   
	MOVIA	0x08
	SFUN	_T1CR2
	.line	1087, "main.c"; 	T1CR1 = C_PWM1_En | C_PWM1_Active_Hi | C_TMR1_Reload | C_TMR1_En;	// Enable PWM1 , Active_High , Non-Stop mode ,reloaded from TMR1[9:0] , enable Timer1  
	MOVIA	0x83
	SFUN	_T1CR1
_02474_DS_:
	.line	1089, "main.c"; 	}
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
	.line	1043, "main.c"; 	TMRH  = C_TMR1_Data_b9 | C_TMR1_Data_b8 | C_PWM1_Duty_b8;
	MOVIA	0x31
	MOVAR	_TMRH
	.line	1044, "main.c"; 	TMR1  = 0xc7;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xc7
	SFUN	_TMR1
	.line	1045, "main.c"; 	PWM1DUTY =0xE3;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H ) 
	MOVIA	0xe3
	SFUN	_PWM1DUTY
	.line	1046, "main.c"; 	T1CR2	 = C_PS1_Div64 | C_TMR1_ClkSrc_Inst;	// Prescaler 1:1 , Timer1 clock source is instruction clock
	MOVIA	0x05
	SFUN	_T1CR2
	.line	1047, "main.c"; 	T1CR1	 = C_PWM1_En | C_PWM1_Active_Hi | C_TMR1_Reload | C_TMR1_En;	// Enable PWM1 , Active_High , Non-Stop mode ,reloaded from TMR1[9:0] , enable Timer1	    
	MOVIA	0x83
	SFUN	_T1CR1
	.line	1048, "main.c"; 	}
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
	.line	1034, "main.c"; 	TMRH  = C_TMR2_Data_b9 | C_TMR2_Data_b8 | C_PWM2_Duty_b8;
	MOVIA	0xc4
	MOVAR	_TMRH
	.line	1035, "main.c"; 	TMR2  = 0xc7;							// Move FFH to TMR1 LB register ( TMR1[9:0]=3FFH )
	MOVIA	0xc7
	SFUN	_TMR2
	.line	1036, "main.c"; 	PWM2DUTY =0xE3;			// Move 01H to PWM1DUTY LB register ( PWM1DUTY[9:0]=001H ) 
	MOVIA	0xe3
	SFUN	_PWM2DUTY
	.line	1037, "main.c"; 	T2CR2	 = C_PS2_Div128 | C_TMR2_ClkSrc_Inst;	// Prescaler 1:1 , Timer1 clock source is instruction clock
	MOVIA	0x06
	SFUN	_T2CR2
	.line	1038, "main.c"; 	T2CR1	 = C_PWM2_En | C_PWM2_Active_Hi | C_TMR2_Reload | C_TMR2_En;	// Enable PWM1 , Active_High , Non-Stop mode ,reloaded from TMR1[9:0] , enable Timer1    
	MOVIA	0x83
	SFUN	_T2CR1
	.line	1039, "main.c"; 	}
	RETURN	
; exit point of _SET_Green_IR_flash

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;; Starting pCode block
.segment "code"; module=main, function=_IR2_Switch
	.debuginfo subprogram _IR2_Switch
_IR2_Switch:
; 2 exit points
	.line	1030, "main.c"; 	void SET_Green_IR_flash(void)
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
	.line	978, "main.c"; 	key2_function();
	MCALL	_key2_function
	.line	979, "main.c"; 	key3_function();  
	MCALL	_key3_function
	.line	980, "main.c"; 	}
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
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM
;   _ON_LONG_state_function
;   _key_power_off
;   _read_LVD
;   _key_power_off
;   _ON_LONG_state_function
;   _key_power_off
;   _SET_Green_IR_flash
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM
;   _delay_ms
;   _SET_LIGHT_PWM
;   _ON_LONG_state_function
;   _key_power_off
;2 compiler assigned registers:
;   STK01
;   STK00
;; Starting pCode block
.segment "code"; module=main, function=_key3_function
	.debuginfo subprogram _key3_function
_key3_function:
; 2 exit points
	.line	795, "main.c"; 	if((key2_change_flag)||(key3_change_flag))
	BANKSEL	_key2_change_flag
	MOVR	_key2_change_flag,W
	BTRSS	STATUS,2
	MGOTO	_02355_DS_
	BANKSEL	_key3_change_flag
	MOVR	_key3_change_flag,W
	BTRSC	STATUS,2
	MGOTO	_02358_DS_
_02355_DS_:
	.line	797, "main.c"; 	key2_change_flag=0;
	BANKSEL	_key2_change_flag
	CLRR	_key2_change_flag
	.line	798, "main.c"; 	key3_change_flag=0;
	BANKSEL	_key3_change_flag
	CLRR	_key3_change_flag
	.line	800, "main.c"; 	if((key2_state!=OFF_STATE)&&(key2_state!=LONG_REL_STATE))
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	BTRSC	STATUS,2
	MGOTO	_02320_DS_
	MOVR	_key2_state,W
	XORIA	0x04
	BTRSC	STATUS,2
	MGOTO	_02320_DS_
	.line	802, "main.c"; 	read_LVD();
	MCALL	_read_LVD
	.line	803, "main.c"; 	if(LVD_27_flag || lvd_boot_lock_flag)
	BANKSEL	_LVD_27_flag
	MOVR	_LVD_27_flag,W
	BTRSS	STATUS,2
	MGOTO	_02316_DS_
	BANKSEL	_lvd_boot_lock_flag
	MOVR	_lvd_boot_lock_flag,W
	BTRSS	STATUS,2
_02316_DS_:
	.line	806, "main.c"; 	return;
	MGOTO	_02358_DS_
_02320_DS_:
	.line	810, "main.c"; 	switch(key2_state)
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	BTRSC	STATUS,2
	MGOTO	_02322_DS_
	MOVR	_key2_state,W
	XORIA	0x01
	BTRSC	STATUS,2
	MGOTO	_02329_DS_
	MOVR	_key2_state,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02330_DS_
	MOVR	_key2_state,W
	XORIA	0x03
	BTRSC	STATUS,2
	MGOTO	_02351_DS_
	MOVR	_key2_state,W
	XORIA	0x04
	BTRSC	STATUS,2
	MGOTO	_02352_DS_
	MGOTO	_02358_DS_
_02322_DS_:
	.line	813, "main.c"; 	key_power_off();
	MCALL	_key_power_off
	.line	814, "main.c"; 	if(IR3_state==IR3_FLASH_ON)
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	XORIA	0x04
	BTRSS	STATUS,2
	MGOTO	_02324_DS_
	.line	816, "main.c"; 	light_flash_flag=1;
	MOVIA	0x01
	BANKSEL	_light_flash_flag
	MOVAR	_light_flash_flag
	MGOTO	_02325_DS_
_02324_DS_:
	.line	820, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
_02325_DS_:
	.line	822, "main.c"; 	if(IR2_state==GIR_FLASH_ON)
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02327_DS_
	.line	824, "main.c"; 	IR_flash_flag=1;
	MOVIA	0x01
	BANKSEL	_IR_flash_flag
	MOVAR	_IR_flash_flag
	MGOTO	_02328_DS_
_02327_DS_:
	.line	828, "main.c"; 	IR_flash_flag=0;
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
_02328_DS_:
	.line	830, "main.c"; 	IR2_state=IR3_OFF;
	BANKSEL	_IR2_state
	CLRR	_IR2_state
	.line	831, "main.c"; 	IR3_state=GIR_OFF;	 
	BANKSEL	_IR3_state
	CLRR	_IR3_state
	.line	832, "main.c"; 	LVD_read_flag=0;							
	BANKSEL	_LVD_read_flag
	CLRR	_LVD_read_flag
	.line	833, "main.c"; 	slee_time=ENTER_SLEEP_TIME;
	MOVIA	0x03
	BANKSEL	_slee_time
	MOVAR	_slee_time
	.line	834, "main.c"; 	break;
	MGOTO	_02358_DS_
_02329_DS_:
	.line	837, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	838, "main.c"; 	IR_flash_flag=0;
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	.line	839, "main.c"; 	ON_LONG_state_function(1);
	MOVIA	0x01
	MCALL	_ON_LONG_state_function
	.line	840, "main.c"; 	break;	 
	MGOTO	_02358_DS_
_02330_DS_:
	.line	843, "main.c"; 	if((key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x03
	BTRSC	STATUS,2
	MGOTO	_02331_DS_
	MOVR	_key3_state,W
	XORIA	0x04
	BTRSC	STATUS,2
_02331_DS_:
	.line	845, "main.c"; 	key_power_off();
	MCALL	_key_power_off
	.line	852, "main.c"; 	if(key3_state==KEY_IR1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02349_DS_
	.line	854, "main.c"; 	IR_CTRL_PIN=0;//IR1	
	BCR	_PORTBbits,0
	.line	856, "main.c"; 	if(IR_flash_flag==0)
	BANKSEL	_IR_flash_flag
	MOVR	_IR_flash_flag,W
	BTRSS	STATUS,2
	MGOTO	_02335_DS_
	.line	858, "main.c"; 	SET_Green_IR_flash();
	MCALL	_SET_Green_IR_flash
	.line	859, "main.c"; 	IR2_state=GIR_FLASH_ON;
	MOVIA	0x02
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	MGOTO	_02336_DS_
_02335_DS_:
	.line	864, "main.c"; 	IR2_state=GIR_100_ON;
	MOVIA	0x01
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	867, "main.c"; 	IR_PWM_PIN=1;             
	BSR	_PORTBbits,2
_02336_DS_:
	.line	869, "main.c"; 	IR2_pre_state=IR2_state;
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	BANKSEL	_IR2_pre_state
	MOVAR	_IR2_pre_state
	MGOTO	_02358_DS_
_02349_DS_:
	.line	871, "main.c"; 	else if(key3_state==KEY_LIGHT1_IR1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x03
	BTRSS	STATUS,2
	MGOTO	_02346_DS_
	.line	873, "main.c"; 	if(light_flash_flag==0)
	BANKSEL	_light_flash_flag
	MOVR	_light_flash_flag,W
	BTRSS	STATUS,2
	MGOTO	_02338_DS_
	.line	875, "main.c"; 	IR3_state=IR3_FLASH_ON;
	MOVIA	0x04
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	876, "main.c"; 	IR2_state=GIR_FLASH_ON;
	MOVIA	0x02
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	877, "main.c"; 	IR2_PWM_duty=IR2_PWM_MID;
	MOVIA	0x5a
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x02
	MOVAR	(_IR2_PWM_duty + 1)
	.line	878, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1); 
	MOVIA	0x01
	MOVAR	STK01
	MOVIA	0x5a
	MOVAR	STK00
	MOVIA	0x02
	MCALL	_SET_LIGHT_PWM
	.line	879, "main.c"; 	delay_ms(4);
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	880, "main.c"; 	IR_CTRL_PIN=0;//IR1	               
	BCR	_PORTBbits,0
	.line	881, "main.c"; 	IR_PWM_PIN=1;	               
	BSR	_PORTBbits,2
	MGOTO	_02339_DS_
_02338_DS_:
	.line	890, "main.c"; 	IR3_state=IR3_100_ON; //light1           
	MOVIA	0x01
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	891, "main.c"; 	IR2_PWM_duty=IR2_PWM_MIN;  
	MOVIA	0x2e
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x01
	MOVAR	(_IR2_PWM_duty + 1)
	.line	893, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1); 
	MOVAR	STK01
	MOVIA	0x2e
	MOVAR	STK00
	MOVIA	0x01
	MCALL	_SET_LIGHT_PWM
	.line	894, "main.c"; 	delay_ms(4);					
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	.line	895, "main.c"; 	IR2_state=GIR_100_ON;
	MOVIA	0x01
	BANKSEL	_IR2_state
	MOVAR	_IR2_state
	.line	896, "main.c"; 	IR_CTRL_PIN=0;//IR1
	BCR	_PORTBbits,0
	.line	897, "main.c"; 	IR_PWM_PIN=1;					
	BSR	_PORTBbits,2
_02339_DS_:
	.line	899, "main.c"; 	IR2_pre_state=IR2_state;
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	BANKSEL	_IR2_pre_state
	MOVAR	_IR2_pre_state
	.line	900, "main.c"; 	IR3_pre_state=IR3_state;
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BANKSEL	_IR3_pre_state
	MOVAR	_IR3_pre_state
	MGOTO	_02358_DS_
_02346_DS_:
	.line	902, "main.c"; 	else if(key3_state==KEY_LIGHT1)
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x04
	BTRSS	STATUS,2
	MGOTO	_02358_DS_
	.line	904, "main.c"; 	if(light_flash_flag==0)
	BANKSEL	_light_flash_flag
	MOVR	_light_flash_flag,W
	BTRSS	STATUS,2
	MGOTO	_02341_DS_
	.line	906, "main.c"; 	IR3_state=IR3_FLASH_ON;								
	MOVIA	0x04
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	907, "main.c"; 	IR2_PWM_duty=IR2_PWM_MID;
	MOVIA	0x5a
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x02
	MOVAR	(_IR2_PWM_duty + 1)
	.line	908, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1); 
	MOVIA	0x01
	MOVAR	STK01
	MOVIA	0x5a
	MOVAR	STK00
	MOVIA	0x02
	MCALL	_SET_LIGHT_PWM
	.line	909, "main.c"; 	delay_ms(4);               
	MOVIA	0x04
	MOVAR	STK00
	MOVIA	0x00
	MCALL	_delay_ms
	MGOTO	_02342_DS_
_02341_DS_:
	.line	913, "main.c"; 	LIGHT_PIN=1;								
	BSR	_PORTBbits,3
	.line	914, "main.c"; 	IR3_state=IR3_100_ON; //light1           
	MOVIA	0x01
	BANKSEL	_IR3_state
	MOVAR	_IR3_state
	.line	915, "main.c"; 	IR2_PWM_duty=IR2_PWM_MIN;  
	MOVIA	0x2e
	BANKSEL	_IR2_PWM_duty
	MOVAR	_IR2_PWM_duty
	MOVIA	0x01
	MOVAR	(_IR2_PWM_duty + 1)
	.line	917, "main.c"; 	SET_LIGHT_PWM(IR2_PWM_duty,1); 					   
	MOVAR	STK01
	MOVIA	0x2e
	MOVAR	STK00
	MOVIA	0x01
	MCALL	_SET_LIGHT_PWM
_02342_DS_:
	.line	919, "main.c"; 	IR3_pre_state=IR3_state;
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BANKSEL	_IR3_pre_state
	MOVAR	_IR3_pre_state
	.line	921, "main.c"; 	break;	 
	MGOTO	_02358_DS_
_02351_DS_:
	.line	957, "main.c"; 	ON_LONG_state_function(0);
	MOVIA	0x00
	MCALL	_ON_LONG_state_function
	.line	958, "main.c"; 	break;		 
	MGOTO	_02358_DS_
_02352_DS_:
	.line	960, "main.c"; 	slee_time=ENTER_SLEEP_TIME;
	MOVIA	0x03
	BANKSEL	_slee_time
	MOVAR	_slee_time
	.line	961, "main.c"; 	key2_state=OFF_STATE;
	BANKSEL	_key2_state
	CLRR	_key2_state
	.line	962, "main.c"; 	key_power_off();
	MCALL	_key_power_off
	.line	963, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	964, "main.c"; 	IR_flash_flag=0;			
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	.line	965, "main.c"; 	IR2_state=IR3_OFF;
	BANKSEL	_IR2_state
	CLRR	_IR2_state
	.line	966, "main.c"; 	IR3_state=GIR_OFF;
	BANKSEL	_IR3_state
	CLRR	_IR3_state
	.line	967, "main.c"; 	LVD_read_flag=0;            
	BANKSEL	_LVD_read_flag
	CLRR	_LVD_read_flag
_02358_DS_:
	.line	973, "main.c"; 	}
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
	.line	742, "main.c"; 	switch(key2_num)
	BANKSEL	_key2_num
	MOVR	_key2_num,W
	XORIA	0x01
	BTRSC	STATUS,2
	MGOTO	_02250_DS_
	MOVR	_key2_num,W
	XORIA	0x02
	BTRSC	STATUS,2
	MGOTO	_02260_DS_
	MOVR	_key2_num,W
	XORIA	0x03
	BTRSC	STATUS,2
	MGOTO	_02256_DS_
	MOVR	_key2_num,W
	XORIA	0x04
	BTRSC	STATUS,2
	MGOTO	_02266_DS_
	MGOTO	_02269_DS_
_02250_DS_:
	.line	745, "main.c"; 	key2_num=0;
	BANKSEL	_key2_num
	CLRR	_key2_num
	.line	747, "main.c"; 	if(lvd_boot_lock_flag)
	BANKSEL	_lvd_boot_lock_flag
	MOVR	_lvd_boot_lock_flag,W
	BTRSS	STATUS,2
	.line	749, "main.c"; 	return; // 直接返回，不执行开机逻辑
	MGOTO	_02269_DS_
	.line	751, "main.c"; 	if(key2_state!=OFF_STATE)
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	BTRSC	STATUS,2
	MGOTO	_02254_DS_
	.line	753, "main.c"; 	key2_state=OFF_STATE;
	CLRR	_key2_state
	MGOTO	_02255_DS_
_02254_DS_:
	.line	757, "main.c"; 	key2_state=ON_STATE;
	MOVIA	0x01
	BANKSEL	_key2_state
	MOVAR	_key2_state
_02255_DS_:
	.line	759, "main.c"; 	key2_change_flag=1;
	MOVIA	0x01
	BANKSEL	_key2_change_flag
	MOVAR	_key2_change_flag
	.line	760, "main.c"; 	break;
	MGOTO	_02269_DS_
_02256_DS_:
	.line	762, "main.c"; 	key2_num=0; 
	BANKSEL	_key2_num
	CLRR	_key2_num
	.line	763, "main.c"; 	if((key3_state==KEY_LIGHT1_IR1)||(key3_state==KEY_LIGHT1))
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x03
	BTRSC	STATUS,2
	MGOTO	_02257_DS_
	MOVR	_key3_state,W
	XORIA	0x04
	BTRSS	STATUS,2
	MGOTO	_02269_DS_
_02257_DS_:
	.line	765, "main.c"; 	key2_state=DOUBLE_STATE;
	MOVIA	0x02
	BANKSEL	_key2_state
	MOVAR	_key2_state
	.line	766, "main.c"; 	key2_change_flag=1;
	MOVIA	0x01
	BANKSEL	_key2_change_flag
	MOVAR	_key2_change_flag
	.line	768, "main.c"; 	break;	 
	MGOTO	_02269_DS_
_02260_DS_:
	.line	770, "main.c"; 	if(key2_long_flag==0)
	BANKSEL	_key2_long_flag
	MOVR	_key2_long_flag,W
	BTRSS	STATUS,2
	MGOTO	_02269_DS_
	.line	772, "main.c"; 	if(key2_state==ON_STATE)
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02262_DS_
	.line	774, "main.c"; 	key2_long_flag=1;									 
	MOVIA	0x01
	BANKSEL	_key2_long_flag
	MOVAR	_key2_long_flag
	MGOTO	_02269_DS_
_02262_DS_:
	.line	778, "main.c"; 	key2_state=LONG_STATE;          
	MOVIA	0x03
	BANKSEL	_key2_state
	MOVAR	_key2_state
	.line	779, "main.c"; 	key2_long_flag=1;	
	MOVIA	0x01
	BANKSEL	_key2_long_flag
	MOVAR	_key2_long_flag
	.line	780, "main.c"; 	key2_change_flag=1;
	BANKSEL	_key2_change_flag
	MOVAR	_key2_change_flag
	.line	783, "main.c"; 	break;	 
	MGOTO	_02269_DS_
_02266_DS_:
	.line	785, "main.c"; 	key2_num=0;
	BANKSEL	_key2_num
	CLRR	_key2_num
	.line	786, "main.c"; 	key2_state=LONG_REL_STATE;
	MOVIA	0x04
	BANKSEL	_key2_state
	MOVAR	_key2_state
	.line	787, "main.c"; 	key2_change_flag=1;
	MOVIA	0x01
	BANKSEL	_key2_change_flag
	MOVAR	_key2_change_flag
_02269_DS_:
	.line	792, "main.c"; 	}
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
	.line	678, "main.c"; 	key2_scan();  
	MCALL	_key2_scan
	.line	679, "main.c"; 	key3_scan(); 
	MCALL	_key3_scan
	.line	681, "main.c"; 	}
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
	.line	593, "main.c"; 	if(KEY_31==0)
	BTRSC	_PORTAbits,7
	MGOTO	_02151_DS_
	.line	595, "main.c"; 	key3_pos=KEY_31_Data;       
	MOVIA	0x02
	BANKSEL	_key3_pos
	MOVAR	_key3_pos
	MGOTO	_02152_DS_
_02151_DS_:
	.line	597, "main.c"; 	else if(KEY_32==0)
	BTRSC	_PORTAbits,4
	MGOTO	_02148_DS_
	.line	599, "main.c"; 	key3_pos=KEY_32_Data;        
	MOVIA	0x04
	BANKSEL	_key3_pos
	MOVAR	_key3_pos
	MGOTO	_02152_DS_
_02148_DS_:
	.line	601, "main.c"; 	else if(KEY_33==0)
	BTRSC	_PORTAbits,5
	MGOTO	_02145_DS_
	.line	603, "main.c"; 	key3_pos=KEY_33_Data;       
	MOVIA	0x08
	BANKSEL	_key3_pos
	MOVAR	_key3_pos
	MGOTO	_02152_DS_
_02145_DS_:
	.line	607, "main.c"; 	key3_pos=KEY_30_Data;
	MOVIA	0x01
	BANKSEL	_key3_pos
	MOVAR	_key3_pos
_02152_DS_:
	.line	610, "main.c"; 	if(key3_pos==key3_pre_pos)//相同位置则跳出
	BANKSEL	_key3_pre_pos
	MOVR	_key3_pre_pos,W
	BANKSEL	_key3_pos
	XORAR	_key3_pos,W
	BTRSS	STATUS,2
	MGOTO	_02154_DS_
	.line	612, "main.c"; 	key3_cnt=0;       
	BANKSEL	_key3_cnt
	CLRR	_key3_cnt
	.line	613, "main.c"; 	key3_lock_flag=0;
	BANKSEL	_key3_lock_flag
	CLRR	_key3_lock_flag
	MGOTO	_02155_DS_
_02154_DS_:
	.line	617, "main.c"; 	key3_lock_flag=1;
	MOVIA	0x01
	BANKSEL	_key3_lock_flag
	MOVAR	_key3_lock_flag
_02155_DS_:
	.line	620, "main.c"; 	if(key3_lock_flag==1)
	BANKSEL	_key3_lock_flag
	MOVR	_key3_lock_flag,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02178_DS_
	.line	622, "main.c"; 	key3_cnt++;
	BANKSEL	_key3_cnt
	INCR	_key3_cnt,F
;;unsigned compare: left < lit(0x3=3), size=1
	.line	623, "main.c"; 	if((key3_cnt>=KEY_STABLE_TIME)&&(key3_pos!=KEY_30_Data))
	MOVIA	0x03
	SUBAR	_key3_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02173_DS_
	BANKSEL	_key3_pos
	MOVR	_key3_pos,W
	XORIA	0x01
	BTRSC	STATUS,2
	MGOTO	_02173_DS_
	.line	625, "main.c"; 	key3_cnt=0;
	BANKSEL	_key3_cnt
	CLRR	_key3_cnt
	.line	626, "main.c"; 	key3_lock_flag=0; 
	BANKSEL	_key3_lock_flag
	CLRR	_key3_lock_flag
	.line	628, "main.c"; 	if(KEY_31==0)
	BTRSC	_PORTAbits,7
	MGOTO	_02162_DS_
	.line	630, "main.c"; 	key3_state=KEY_IR1;       
	MOVIA	0x02
	BANKSEL	_key3_state
	MOVAR	_key3_state
	MGOTO	_02163_DS_
_02162_DS_:
	.line	632, "main.c"; 	else if(KEY_32==0)
	BTRSC	_PORTAbits,4
	MGOTO	_02159_DS_
	.line	634, "main.c"; 	key3_state=KEY_LIGHT1_IR1;       
	MOVIA	0x03
	BANKSEL	_key3_state
	MOVAR	_key3_state
	MGOTO	_02163_DS_
_02159_DS_:
	.line	636, "main.c"; 	else if(KEY_33==0)
	BTRSC	_PORTAbits,5
	MGOTO	_02163_DS_
	.line	638, "main.c"; 	key3_state=KEY_LIGHT1;       
	MOVIA	0x04
	BANKSEL	_key3_state
	MOVAR	_key3_state
_02163_DS_:
	.line	645, "main.c"; 	key3_pre_pos=key3_pos;
	BANKSEL	_key3_pos
	MOVR	_key3_pos,W
	BANKSEL	_key3_pre_pos
	MOVAR	_key3_pre_pos
	.line	646, "main.c"; 	key3_change_flag=1;	
	MOVIA	0x01
	BANKSEL	_key3_change_flag
	MOVAR	_key3_change_flag
	.line	647, "main.c"; 	if((key2_state==DOUBLE_STATE)&&(key3_state!=KEY_OFF)) //change to on state when change k2
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02178_DS_
	BANKSEL	_key3_state
	MOVR	_key3_state,W
	XORIA	0x01
	BTRSC	STATUS,2
	MGOTO	_02178_DS_
	.line	649, "main.c"; 	key2_state=ON_STATE;
	MOVIA	0x01
	BANKSEL	_key2_state
	MOVAR	_key2_state
	.line	650, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	651, "main.c"; 	IR_flash_flag=0;							
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	MGOTO	_02178_DS_
;;unsigned compare: left < lit(0x32=50), size=1
_02173_DS_:
	.line	654, "main.c"; 	else if((key3_cnt>=KEY_OFF_STABLE_TIME)&&(key3_pos==KEY_30_Data))
	MOVIA	0x32
	BANKSEL	_key3_cnt
	SUBAR	_key3_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02178_DS_
	BANKSEL	_key3_pos
	MOVR	_key3_pos,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02178_DS_
	.line	656, "main.c"; 	key3_cnt=0;
	BANKSEL	_key3_cnt
	CLRR	_key3_cnt
	.line	657, "main.c"; 	key3_lock_flag=0;   		 
	BANKSEL	_key3_lock_flag
	CLRR	_key3_lock_flag
	.line	658, "main.c"; 	key3_state=KEY_OFF;
	MOVIA	0x01
	BANKSEL	_key3_state
	MOVAR	_key3_state
	.line	659, "main.c"; 	key3_pre_pos=key3_pos;
	BANKSEL	_key3_pos
	MOVR	_key3_pos,W
	BANKSEL	_key3_pre_pos
	MOVAR	_key3_pre_pos
	.line	660, "main.c"; 	key3_change_flag=1;
	MOVIA	0x01
	BANKSEL	_key3_change_flag
	MOVAR	_key3_change_flag
	.line	661, "main.c"; 	if(key2_state==DOUBLE_STATE) //change to on state when change k2
	BANKSEL	_key2_state
	MOVR	_key2_state,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02178_DS_
	.line	663, "main.c"; 	key2_state=ON_STATE;
	MOVIA	0x01
	MOVAR	_key2_state
	.line	664, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	665, "main.c"; 	IR_flash_flag=0;							
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
_02178_DS_:
	.line	669, "main.c"; 	}
	RETURN	
; exit point of _key3_scan

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;2 compiler assigned registers:
;   r0x1036
;   r0x1037
;; Starting pCode block
.segment "code"; module=main, function=_key2_scan
	.debuginfo subprogram _key2_scan
_key2_scan:
; 2 exit points
	.line	517, "main.c"; 	if(KEY_2==1)//按键2松开
	BANKSEL	r0x1036
	CLRR	r0x1036
	BTRSC	_PORTAbits,0
	INCR	r0x1036,F
	MOVR	r0x1036,W
;;1	MOVAR	r0x1037
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02137_DS_
	.line	519, "main.c"; 	key2_lock_flag=0;
	BANKSEL	_key2_lock_flag
	CLRR	_key2_lock_flag
	.line	520, "main.c"; 	key2_cnt=0; 
	BANKSEL	_key2_cnt
	CLRR	_key2_cnt
	.line	521, "main.c"; 	if(key2_short_flag)
	BANKSEL	_key2_short_flag
	MOVR	_key2_short_flag,W
	BTRSC	STATUS,2
	MGOTO	_02118_DS_
	.line	525, "main.c"; 	key2_cnt1++;
	BANKSEL	_key2_cnt1
	INCR	_key2_cnt1,F
;;unsigned compare: left < lit(0x32=50), size=1
	.line	526, "main.c"; 	if(key2_cnt1>=DOUBLE_KEY_TIME)
	MOVIA	0x32
	SUBAR	_key2_cnt1,W
	BTRSS	STATUS,0
	MGOTO	_02139_DS_
	.line	539, "main.c"; 	key2_cnt1=0;
	CLRR	_key2_cnt1
	.line	541, "main.c"; 	key2_short_flag=0;
	BANKSEL	_key2_short_flag
	CLRR	_key2_short_flag
	MGOTO	_02139_DS_
_02118_DS_:
	.line	545, "main.c"; 	else if(key2_long_flag)
	BANKSEL	_key2_long_flag
	MOVR	_key2_long_flag,W
	BTRSC	STATUS,2
	MGOTO	_02139_DS_
	.line	547, "main.c"; 	key2_long_flag=0;
	CLRR	_key2_long_flag
	.line	548, "main.c"; 	key2_num=KEY_LONG_REL;
	MOVIA	0x04
	BANKSEL	_key2_num
	MOVAR	_key2_num
	MGOTO	_02139_DS_
_02137_DS_:
	.line	551, "main.c"; 	else if(key2_lock_flag==0)//按键按下
	BANKSEL	_key2_lock_flag
	MOVR	_key2_lock_flag,W
	BTRSS	STATUS,2
	MGOTO	_02134_DS_
	.line	553, "main.c"; 	key2_cnt++;
	BANKSEL	_key2_cnt
	INCR	_key2_cnt,F
;;unsigned compare: left < lit(0x3=3), size=1
	.line	554, "main.c"; 	if(key2_cnt>=KEY_STABLE_TIME)
	MOVIA	0x03
	SUBAR	_key2_cnt,W
	BTRSS	STATUS,0
	MGOTO	_02139_DS_
	.line	556, "main.c"; 	key2_cnt=0;
	CLRR	_key2_cnt
	.line	557, "main.c"; 	key2_cnt1=0;
	BANKSEL	_key2_cnt1
	CLRR	_key2_cnt1
	.line	558, "main.c"; 	key2_lock_flag=1;
	MOVIA	0x01
	BANKSEL	_key2_lock_flag
	MOVAR	_key2_lock_flag
	.line	559, "main.c"; 	key2_short_flag=1;
	BANKSEL	_key2_short_flag
	MOVAR	_key2_short_flag
	.line	560, "main.c"; 	key2_long_flag=0;
	BANKSEL	_key2_long_flag
	CLRR	_key2_long_flag
	.line	562, "main.c"; 	key2_presss_cnt++;
	BANKSEL	_key2_presss_cnt
	INCR	_key2_presss_cnt,F
	.line	563, "main.c"; 	if(key2_presss_cnt==1)
	MOVR	_key2_presss_cnt,W
	XORIA	0x01
	BTRSS	STATUS,2
	MGOTO	_02123_DS_
	.line	565, "main.c"; 	key2_num=KEY_SHORT; //单击
	MOVIA	0x01
	BANKSEL	_key2_num
	MOVAR	_key2_num
	.line	567, "main.c"; 	IR2_pre_state=IR2_state;
	BANKSEL	_IR2_state
	MOVR	_IR2_state,W
	BANKSEL	_IR2_pre_state
	MOVAR	_IR2_pre_state
	.line	568, "main.c"; 	IR3_pre_state=IR3_state;
	BANKSEL	_IR3_state
	MOVR	_IR3_state,W
	BANKSEL	_IR3_pre_state
	MOVAR	_IR3_pre_state
	MGOTO	_02139_DS_
_02123_DS_:
	.line	570, "main.c"; 	else if(key2_presss_cnt==2)
	BANKSEL	_key2_presss_cnt
	MOVR	_key2_presss_cnt,W
	XORIA	0x02
	BTRSS	STATUS,2
	MGOTO	_02139_DS_
	.line	572, "main.c"; 	key2_num=KEY_DOUBLE; //双击
	MOVIA	0x03
	BANKSEL	_key2_num
	MOVAR	_key2_num
	.line	573, "main.c"; 	key2_presss_cnt=0; 
	BANKSEL	_key2_presss_cnt
	CLRR	_key2_presss_cnt
	MGOTO	_02139_DS_
;;unsigned compare: left < lit(0x3C=60), size=1
_02134_DS_:
	.line	577, "main.c"; 	else if((key2_cnt<LONG_KEY_TIME)&&(key2_long_flag==0))
	MOVIA	0x3c
	BANKSEL	_key2_cnt
	SUBAR	_key2_cnt,W
	BTRSC	STATUS,0
	MGOTO	_02130_DS_
	BANKSEL	_key2_long_flag
	MOVR	_key2_long_flag,W
	BTRSS	STATUS,2
	MGOTO	_02130_DS_
	.line	579, "main.c"; 	key2_cnt++;  
	BANKSEL	_key2_cnt
	INCR	_key2_cnt,F
	MGOTO	_02139_DS_
_02130_DS_:
	.line	581, "main.c"; 	else if(key2_long_flag==0)
	BANKSEL	_key2_long_flag
	MOVR	_key2_long_flag,W
	BTRSS	STATUS,2
	MGOTO	_02139_DS_
	.line	583, "main.c"; 	key2_num=KEY_LONG;//长按
	MOVIA	0x02
	BANKSEL	_key2_num
	MOVAR	_key2_num
	.line	584, "main.c"; 	key2_cnt=0;
	BANKSEL	_key2_cnt
	CLRR	_key2_cnt
	.line	585, "main.c"; 	key2_cnt1=0;
	BANKSEL	_key2_cnt1
	CLRR	_key2_cnt1
	.line	586, "main.c"; 	key2_lock_flag=1;
	MOVIA	0x01
	BANKSEL	_key2_lock_flag
	MOVAR	_key2_lock_flag
	.line	587, "main.c"; 	key2_short_flag=0;		  
	BANKSEL	_key2_short_flag
	CLRR	_key2_short_flag
	.line	588, "main.c"; 	key2_presss_cnt=0;	
	BANKSEL	_key2_presss_cnt
	CLRR	_key2_presss_cnt
_02139_DS_:
	.line	590, "main.c"; 	}
	RETURN	
; exit point of _key2_scan

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;functions called:
;   _wakeup_init
;   _read_LVD
;   _wakeup_init
;   _read_LVD
;; Starting pCode block
.segment "code"; module=main, function=_init_parameter
	.debuginfo subprogram _init_parameter
_init_parameter:
; 2 exit points
	.line	443, "main.c"; 	wakeup_init();
	MCALL	_wakeup_init
	.line	444, "main.c"; 	slee_time=ENTER_SLEEP_TIME;
	MOVIA	0x03
	BANKSEL	_slee_time
	MOVAR	_slee_time
	.line	446, "main.c"; 	read_LVD();
	MCALL	_read_LVD
	.line	447, "main.c"; 	}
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
	.line	400, "main.c"; 	time_cnt=0;
	BANKSEL	_time_cnt
	CLRR	_time_cnt
	.line	401, "main.c"; 	enter_sleep_flag=0;
	BANKSEL	_enter_sleep_flag
	CLRR	_enter_sleep_flag
	.line	402, "main.c"; 	time_cnt2=0;
	BANKSEL	_time_cnt2
	CLRR	_time_cnt2
	.line	407, "main.c"; 	LVD_dect_flag=0;
	BANKSEL	_LVD_dect_flag
	CLRR	_LVD_dect_flag
	.line	408, "main.c"; 	led_cnt=0;
	BANKSEL	_led_cnt
	CLRR	_led_cnt
	.line	409, "main.c"; 	led_cnt2=0;
	BANKSEL	_led_cnt2
	CLRR	_led_cnt2
	.line	410, "main.c"; 	key2_cnt=0;
	BANKSEL	_key2_cnt
	CLRR	_key2_cnt
	.line	411, "main.c"; 	key2_num=0;
	BANKSEL	_key2_num
	CLRR	_key2_num
	.line	412, "main.c"; 	key2_lock_flag=0;
	BANKSEL	_key2_lock_flag
	CLRR	_key2_lock_flag
	.line	413, "main.c"; 	key2_short_flag=0;
	BANKSEL	_key2_short_flag
	CLRR	_key2_short_flag
	.line	414, "main.c"; 	key2_long_flag=0;
	BANKSEL	_key2_long_flag
	CLRR	_key2_long_flag
	.line	415, "main.c"; 	key2_cnt1=0;
	BANKSEL	_key2_cnt1
	CLRR	_key2_cnt1
	.line	416, "main.c"; 	key2_presss_cnt=0;	
	BANKSEL	_key2_presss_cnt
	CLRR	_key2_presss_cnt
	.line	417, "main.c"; 	IR2_state=0;
	BANKSEL	_IR2_state
	CLRR	_IR2_state
	.line	419, "main.c"; 	IR3_state=0;
	BANKSEL	_IR3_state
	CLRR	_IR3_state
	.line	420, "main.c"; 	key3_cnt=0;
	BANKSEL	_key3_cnt
	CLRR	_key3_cnt
	.line	421, "main.c"; 	key3_num=0;
	BANKSEL	_key3_num
	CLRR	_key3_num
	.line	422, "main.c"; 	key3_lock_flag=0;
	BANKSEL	_key3_lock_flag
	CLRR	_key3_lock_flag
	.line	423, "main.c"; 	key3_short_flag=0;
	BANKSEL	_key3_short_flag
	CLRR	_key3_short_flag
	.line	424, "main.c"; 	key3_long_flag=0;
	BANKSEL	_key3_long_flag
	CLRR	_key3_long_flag
	.line	425, "main.c"; 	key3_cnt1=0;
	BANKSEL	_key3_cnt1
	CLRR	_key3_cnt1
	.line	426, "main.c"; 	key3_presss_cnt=0;
	BANKSEL	_key3_presss_cnt
	CLRR	_key3_presss_cnt
	.line	427, "main.c"; 	LVD_read_flag=0;
	BANKSEL	_LVD_read_flag
	CLRR	_LVD_read_flag
	.line	428, "main.c"; 	key3_state=1;
	MOVIA	0x01
	BANKSEL	_key3_state
	MOVAR	_key3_state
	.line	429, "main.c"; 	key3_pos=0;		
	BANKSEL	_key3_pos
	CLRR	_key3_pos
	.line	430, "main.c"; 	key3_pre_pos=0;	
	BANKSEL	_key3_pre_pos
	CLRR	_key3_pre_pos
	.line	431, "main.c"; 	key3_change_flag=0;	
	BANKSEL	_key3_change_flag
	CLRR	_key3_change_flag
	.line	432, "main.c"; 	key2_state=0;
	BANKSEL	_key2_state
	CLRR	_key2_state
	.line	433, "main.c"; 	key2_change_flag=0;
	BANKSEL	_key2_change_flag
	CLRR	_key2_change_flag
	.line	434, "main.c"; 	IR_flash_flag=0;
	BANKSEL	_IR_flash_flag
	CLRR	_IR_flash_flag
	.line	435, "main.c"; 	light_flash_flag=0;
	BANKSEL	_light_flash_flag
	CLRR	_light_flash_flag
	.line	436, "main.c"; 	IR2_pre_state=IR2_state;//上一状态赋予
	BANKSEL	_IR2_pre_state
	CLRR	_IR2_pre_state
	.line	437, "main.c"; 	IR3_pre_state=IR3_state;//上一状态赋予
	BANKSEL	_IR3_pre_state
	CLRR	_IR3_pre_state
	.line	438, "main.c"; 	LVD_27_flag=0;
	BANKSEL	_LVD_27_flag
	CLRR	_LVD_27_flag
	.line	439, "main.c"; 	read_adc_flag=0;	
	BANKSEL	_read_adc_flag
	CLRR	_read_adc_flag
	.line	440, "main.c"; 	}
	RETURN	
; exit point of _wakeup_init

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;5 compiler assigned registers:
;   r0x102C
;   STK00
;   r0x102D
;   r0x102E
;   r0x102F
;; Starting pCode block
.segment "code"; module=main, function=_delay_ms
	.debuginfo subprogram _delay_ms
;local variable name mapping:
	.debuginfo complex-type (local-sym "_i" 2 "main.c" 203 (basetype 2 signed) split "r0x102E" "r0x102F")
_delay_ms:
; 2 exit points
	.line	201, "main.c"; 	void delay_ms(int count)//1ms
	BANKSEL	r0x102C
	MOVAR	r0x102C
	MOVR	STK00,W
	BANKSEL	r0x102D
	MOVAR	r0x102D
;;swapping arguments (AOP_TYPEs 1/2)
;;signed compare: left >= lit(0x1=1), size=2, mask=ffff
_02031_DS_:
	.line	204, "main.c"; 	for(;count>0;count--)
	BANKSEL	r0x102C
	MOVR	r0x102C,W
	ADDIA	0x80
	ADDIA	0x80
	BTRSS	STATUS,2
	MGOTO	_02053_DS_
	MOVIA	0x01
	BANKSEL	r0x102D
	SUBAR	r0x102D,W
_02053_DS_:
	BTRSS	STATUS,0
	MGOTO	_02033_DS_
	.line	206, "main.c"; 	for(i=0;i<100;i++);
	MOVIA	0x64
	BANKSEL	r0x102E
	MOVAR	r0x102E
	BANKSEL	r0x102F
	CLRR	r0x102F
_02029_DS_:
	MOVIA	0xff
	BANKSEL	r0x102E
	ADDAR	r0x102E,F
	MOVIA	0xff
	BANKSEL	r0x102F
	ADCAR	r0x102F,F
	MOVR	r0x102F,W
	BANKSEL	r0x102E
	IORAR	r0x102E,W
	BTRSS	STATUS,2
	MGOTO	_02029_DS_
	.line	204, "main.c"; 	for(;count>0;count--)
	MOVIA	0xff
	BANKSEL	r0x102D
	ADDAR	r0x102D,F
	MOVIA	0xff
	BANKSEL	r0x102C
	ADCAR	r0x102C,F
	MGOTO	_02031_DS_
_02033_DS_:
	.line	208, "main.c"; 	}
	RETURN	
; exit point of _delay_ms

;***
;  pBlock Stats: dbName = C
;***
;has an exit
;3 compiler assigned registers:
;   r0x1038
;   STK00
;   r0x1039
;; Starting pCode block
.segment "code"; module=main, function=_delay_us
	.debuginfo subprogram _delay_us
_delay_us:
; 2 exit points
	.line	196, "main.c"; 	void delay_us(int count)//1=40us
	BANKSEL	r0x1038
	MOVAR	r0x1038
	MOVR	STK00,W
	BANKSEL	r0x1039
	MOVAR	r0x1039
;;swapping arguments (AOP_TYPEs 1/2)
;;signed compare: left >= lit(0x1=1), size=2, mask=ffff
_02007_DS_:
	.line	198, "main.c"; 	for(;count>0;count--);
	BANKSEL	r0x1038
	MOVR	r0x1038,W
	ADDIA	0x80
	ADDIA	0x80
	BTRSS	STATUS,2
	MGOTO	_02020_DS_
	MOVIA	0x01
	BANKSEL	r0x1039
	SUBAR	r0x1039,W
_02020_DS_:
	BTRSS	STATUS,0
	MGOTO	_02009_DS_
	MOVIA	0xff
	BANKSEL	r0x1039
	ADDAR	r0x1039,F
	MOVIA	0xff
	BANKSEL	r0x1038
	ADCAR	r0x1038,F
	MGOTO	_02007_DS_
_02009_DS_:
	.line	199, "main.c"; 	}
	RETURN	
; exit point of _delay_us


;	code size estimation:
;	 1096+  315 =  1411 instructions ( 3452 byte)

	end
