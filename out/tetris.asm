;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.6.0 #16555 (MINGW64)
;--------------------------------------------------------
	.module tetris
	
	.optsdcc -mz80 sdcccall(1)
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _PSG_SetVolume
	.globl _PSG_SetTone
	.globl _PSG_SetRegister
	.globl _Math_GetRandom8
	.globl _Print_SetColor
	.globl _Print_DrawInt
	.globl _Print_DrawText
	.globl _Print_SetBitmapFont
	.globl _VDP_CommandSetupR36
	.globl _VDP_SetPaletteEntry
	.globl _VDP_RegWriteBakMask
	.globl _VDP_RegWrite
	.globl _VDP_SetMode
	.globl _VDP_ClearVRAM
	.globl _Keyboard_Read
	.globl _Joystick_Read
	.globl _g_SLTSL
	.globl _g_GRPACY
	.globl _g_GRPACX
	.globl _g_LOGOPR
	.globl _g_CMASK
	.globl _g_CLOC
	.globl _g_FNKSTR
	.globl _g_GETPNT
	.globl _g_PUTPNT
	.globl _g_ATRBYT
	.globl _g_BDRCLR
	.globl _g_BAKCLR
	.globl _g_FORCLR
	.globl _g_CSRX
	.globl _g_CSRY
	.globl _g_CLIKSW
	.globl _g_MLTPAT
	.globl _g_MLTATR
	.globl _g_MLTCGP
	.globl _g_MLTCOL
	.globl _g_MLTNAM
	.globl _g_GRPPAT
	.globl _g_GRPATR
	.globl _g_GRPCGP
	.globl _g_GRPCOL
	.globl _g_GRPNAM
	.globl _g_T32PAT
	.globl _g_T32ATR
	.globl _g_T32CGP
	.globl _g_T32COL
	.globl _g_T32NAM
	.globl _g_TXTPAT
	.globl _g_TXTATR
	.globl _g_TXTCGP
	.globl _g_TXTCOL
	.globl _g_TXTNAM
	.globl _g_CLMLST
	.globl _g_CRTCNT
	.globl _g_LINLEN
	.globl _g_LINL32
	.globl _g_LINL40
	.globl _g_Font_Carwar
	.globl _g_BDOS
	.globl _g_MASTER
	.globl _g_RAMAD3
	.globl _g_RAMAD2
	.globl _g_RAMAD1
	.globl _g_RAMAD0
	.globl _g_BREAKV
	.globl _g_DISKVE
	.globl _g_KANJTABLE
	.globl _g_STRSRC
	.globl _g_SUBRID
	.globl _g_CHAR_16
	.globl _g_MSXMID
	.globl _g_MSXVER
	.globl _g_ROMVersion
	.globl _g_BASRVN
	.globl _g_VDP_DW
	.globl _g_VDP_DR
	.globl _g_CGTABL
	.globl _g_SVFFFD
	.globl _g_RG27SAV
	.globl _g_RG26SAV
	.globl _g_RG25SAV
	.globl _g_SVFFF8
	.globl _g_MINROM
	.globl _g_RG23SAV
	.globl _g_RG22SAV
	.globl _g_RG21SAV
	.globl _g_RG20SAV
	.globl _g_RG19SAV
	.globl _g_RG18SAV
	.globl _g_RG17SAV
	.globl _g_RG16SAV
	.globl _g_RG15SAV
	.globl _g_RG14SAV
	.globl _g_RG13SAV
	.globl _g_RG12SAV
	.globl _g_RG11SAV
	.globl _g_RG10SAV
	.globl _g_RG09SAV
	.globl _g_RG08SAV
	.globl _g_PROCNM
	.globl _g_SLTWRK
	.globl _g_SLTATR
	.globl _g_SLTTBL
	.globl _g_EXPTBL
	.globl _g_MNROM
	.globl _g_DRWANG
	.globl _g_DRWSCL
	.globl _g_DRWFLG
	.globl _g_GYPOS
	.globl _g_GXPOS
	.globl _g_BRDATR
	.globl _g_CASPRV
	.globl _g_OLDSCR
	.globl _g_SCRMOD
	.globl _g_FLBMEM
	.globl _g_KANAMD
	.globl _g_KANAST
	.globl _g_CAPST
	.globl _g_CSTYLE
	.globl _g_CSRSW
	.globl _g_INSFLG
	.globl _g_ESCCNT
	.globl _g_GRPHED
	.globl _g_WINWID
	.globl _g_LOWLIM
	.globl _g_INTCNT
	.globl _g_INTVAL
	.globl _g_JIFFY
	.globl _g_PADX
	.globl _g_PADY
	.globl _g_INTFLG
	.globl _g_RTYCNT
	.globl _g_TRPTBL
	.globl _g_HIMEM
	.globl _g_BOTTOM
	.globl _g_PATWRK
	.globl _g_LINWRK
	.globl _g_KEYBUF
	.globl _g_NEWKEY
	.globl _g_OLDKEY
	.globl _g_CLIKFL
	.globl _g_ONGSBF
	.globl _g_FNKFLG
	.globl _g_FNKSWI
	.globl _g_CODSAV
	.globl _g_FSTPOS
	.globl _g_LINTTB
	.globl _g_BASROM
	.globl _g_ENSTOP
	.globl _g_VCBC
	.globl _g_VCBB
	.globl _g_VCBA
	.globl _g_PLYCNT
	.globl _g_MUSICF
	.globl _g_QUEUEN
	.globl _g_MCLPTR
	.globl _g_MCLLEN
	.globl _g_SAVVOL
	.globl _g_VOICEN
	.globl _g_SAVSP
	.globl _g_PRSCNT
	.globl _g_LSTMOD
	.globl _g_LSTCOM
	.globl _g_COMMSK
	.globl _g_ESTBLS
	.globl _g_FLAGS
	.globl _g_ERRORS
	.globl _g_DATCNT
	.globl _g_DEVNUM
	.globl _g_OLDINT
	.globl _g_OLDSTT
	.globl _g_MEXBIh
	.globl _g_RSIQLN
	.globl _g_RSFCB
	.globl _g_TOCNT
	.globl _g_RSTMP
	.globl _g_YSAVE
	.globl _g_XSAVE
	.globl _g_NORUSE
	.globl _g_MODE
	.globl _g_ROMA
	.globl _g_CHRCNT
	.globl _g_EXBRSA
	.globl _g_AVCSAV
	.globl _g_ACPAGE
	.globl _g_DPPAGE
	.globl _g_RS2IQ
	.globl _g_VOICCQ
	.globl _g_VOICBQ
	.globl _g_VOICAQ
	.globl _g_QUEBAK
	.globl _g_QUETAB
	.globl _g_ASPCT2
	.globl _g_ASPCT1
	.globl _g_HEADER
	.globl _g_HIGH
	.globl _g_LOW
	.globl _g_CS240
	.globl _g_CS120
	.globl _g_REPCNT
	.globl _g_SCNCNT
	.globl _g_FRCNEW
	.globl _g_QUEUES
	.globl _g_MINUPD
	.globl _g_MAXUPD
	.globl _g_TRGFLG
	.globl _g_STATFL
	.globl _g_RG7SAV
	.globl _g_RG6SAV
	.globl _g_RG5SAV
	.globl _g_RG4SAV
	.globl _g_RG3SAV
	.globl _g_RG2SAV
	.globl _g_RG1SAV
	.globl _g_RG0SAV
	.globl _g_CNSDFG
	.globl _g_USRTAB
	.globl _g_CLPRIM
	.globl _g_WRPRIM
	.globl _g_RDPRIM
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
_g_PSG_RegPort	=	0x00a0
_g_PSG_DataPort	=	0x00a1
_g_PSG_StatPort	=	0x00a2
_g_PSG_Ext_RegPort	=	0x0010
_g_PSG_Ext_DataPort	=	0x0011
_g_PSG_Ext_StatPort	=	0x0012
_g_Printer_ControlPort	=	0x0090
_g_Printer_DataPort	=	0x0091
_g_MSXMusic_IndexPort	=	0x007c
_g_MSXMusic_DataPort	=	0x007d
_g_VDP_DataPort	=	0x0098
_g_VDP_RegPort	=	0x0099
_g_VDP_AddrPort	=	0x0099
_g_VDP_StatPort	=	0x0099
_g_VDP_PalPort	=	0x009a
_g_VDP_IRegPort	=	0x009b
_g_PortPrimarySlot	=	0x00a8
_g_PortReadKeyboard	=	0x00a9
_g_PortAccessKeyboard	=	0x00aa
_g_PortControl	=	0x00ab
_g_RTC_AddrPort	=	0x00b4
_g_RTC_DataPort	=	0x00b5
_g_MSXAudio_IndexPort	=	0x00c0
_g_MSXAudio_DataPort	=	0x00c1
_g_MSXAudio_IndexPort2	=	0x00c2
_g_MSXAudio_DataPort2	=	0x00c3
_g_Kanji_Level1LowPort	=	0x00d8
_g_Kanji_Level1HighPort	=	0x00d9
_g_Kanji_Level2LowPort	=	0x00da
_g_Kanji_Level2HighPort	=	0x00db
_g_TimerLowPort	=	0x00e6
_g_TimerHighPort	=	0x00e7
_g_PortWaveGame	=	0x0092
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_g_LINL40	=	0xf3ae
_g_LINL32	=	0xf3af
_g_LINLEN	=	0xf3b0
_g_CRTCNT	=	0xf3b1
_g_CLMLST	=	0xf3b2
_g_TXTNAM	=	0xf3b3
_g_TXTCOL	=	0xf3b5
_g_TXTCGP	=	0xf3b7
_g_TXTATR	=	0xf3b9
_g_TXTPAT	=	0xf3bb
_g_T32NAM	=	0xf3bd
_g_T32COL	=	0xf3bf
_g_T32CGP	=	0xf3c1
_g_T32ATR	=	0xf3c3
_g_T32PAT	=	0xf3c5
_g_GRPNAM	=	0xf3c7
_g_GRPCOL	=	0xf3c9
_g_GRPCGP	=	0xf3cb
_g_GRPATR	=	0xf3cd
_g_GRPPAT	=	0xf3cf
_g_MLTNAM	=	0xf3d1
_g_MLTCOL	=	0xf3d3
_g_MLTCGP	=	0xf3d5
_g_MLTATR	=	0xf3d7
_g_MLTPAT	=	0xf3d9
_g_CLIKSW	=	0xf3db
_g_CSRY	=	0xf3dc
_g_CSRX	=	0xf3dd
_g_FORCLR	=	0xf3e9
_g_BAKCLR	=	0xf3ea
_g_BDRCLR	=	0xf3eb
_g_ATRBYT	=	0xf3f2
_g_PUTPNT	=	0xf3f8
_g_GETPNT	=	0xf3fa
_g_FNKSTR	=	0xf87f
_g_CLOC	=	0xf92a
_g_CMASK	=	0xf92c
_g_LOGOPR	=	0xfb02
_g_GRPACX	=	0xfcb7
_g_GRPACY	=	0xfcb9
_g_SLTSL	=	0xffff
_g_Field:
	.ds 200
_g_State:
	.ds 1
_g_Kind:
	.ds 1
_g_Next:
	.ds 1
_g_Rot:
	.ds 1
_g_Last:
	.ds 1
_g_Level:
	.ds 1
_g_StartLevel:
	.ds 1
_g_Period:
	.ds 1
_g_Fall:
	.ds 1
_g_Das:
	.ds 1
_g_DasDelay:
	.ds 1
_g_DasRate:
	.ds 1
_g_Song:
	.ds 1
_g_Hz50:
	.ds 1
_g_Paused:
	.ds 1
_g_WaveHold:
	.ds 1
_g_ClearN:
	.ds 1
_g_ClearT:
	.ds 1
_g_ClearY:
	.ds 4
_g_SfxT:
	.ds 1
_g_Tick:
	.ds 1
_g_PX:
	.ds 1
_g_PY:
	.ds 1
_g_Lines:
	.ds 2
_g_Stat:
	.ds 14
_g_Score:
	.ds 4
_g_Hi:
	.ds 4
_g_HoldLeft:
	.ds 1
_g_HoldRight:
	.ds 1
_g_HoldDown:
	.ds 1
_g_EdgeLeft:
	.ds 1
_g_EdgeRight:
	.ds 1
_g_EdgeDown:
	.ds 1
_g_EdgeRot:
	.ds 1
_g_EdgeRotL:
	.ds 1
_g_EdgeSpace:
	.ds 1
_g_EdgeJoy:
	.ds 1
_g_EdgeF1:
	.ds 1
_g_EdgeEsc:
	.ds 1
_g_EdgeM:
	.ds 1
_g_EdgeRet:
	.ds 1
_g_Edge1:
	.ds 1
_g_Edge2:
	.ds 1
_g_Edge3:
	.ds 1
_Input_Read_pLeft_10000_1106:
	.ds 1
_Input_Read_pRight_10000_1106:
	.ds 1
_Input_Read_pDown_10000_1106:
	.ds 1
_Input_Read_pUp_10000_1106:
	.ds 1
_Input_Read_pJoy_10000_1106:
	.ds 1
_Input_Read_pJoy2_10000_1106:
	.ds 1
_Input_Read_pGraph_10000_1106:
	.ds 1
_Input_Read_pSpace_10000_1106:
	.ds 1
_Input_Read_pF1_10000_1106:
	.ds 1
_Input_Read_pEsc_10000_1106:
	.ds 1
_Input_Read_pM_10000_1106:
	.ds 1
_Input_Read_pRet_10000_1106:
	.ds 1
_Input_Read_p1_10000_1106:
	.ds 1
_Input_Read_p2_10000_1106:
	.ds 1
_Input_Read_p3_10000_1106:
	.ds 1
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
_g_SongName:
	.ds 6
;--------------------------------------------------------
; absolute ram data
;--------------------------------------------------------
	.area _DABS (ABS)
	.area _DABS (ABS)
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area _HOME
	.area _GSINIT
	.area _GSFINAL
	.area _GSINIT
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
;./tetris.c:133: static void Fill(u16 x, u16 y, u16 w, u16 h, u8 col)
;	---------------------------------
; Function Fill
; ---------------------------------
_Fill:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
;./tetris.c:135: VDP_CommandHMMV(x, y, w, h, COLOR_MERGE2(col));
	ld	a, 8 (ix)
	and	a, #0x0f
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	ld	c, a
	ld	a, 8 (ix)
	and	a, #0x0f
	or	a, c
	ld	-1 (ix), a
	ld	c, 4 (ix)
	ld	b, 5 (ix)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:167: g_VDP_Command.DX = dx; 
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:168: g_VDP_Command.DY = dy; 
	ld	((_g_VDP_Command + 6)), de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:169: g_VDP_Command.NX = nx; 
	ld	((_g_VDP_Command + 8)), bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:170: g_VDP_Command.NY = ny; 
	ld	hl, #(_g_VDP_Command + 10)
	ld	a, 6 (ix)
	ld	(hl), a
	inc	hl
	ld	a, 7 (ix)
	ld	(hl), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:171: g_VDP_Command.CLR = col; 
	inc	hl
	ld	a, -1 (ix)
	ld	(hl), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:172: g_VDP_Command.ARG = arg; 
	ld	hl, #_g_VDP_Command + 13
	ld	(hl), #0x00
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:173: g_VDP_Command.CMD = VDP_CMD_HMMV;
	ld	hl, #_g_VDP_Command + 14
	ld	(hl), #0xc0
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:174: VDP_CommandSetupR36();
	call	_VDP_CommandSetupR36
;./tetris.c:135: VDP_CommandHMMV(x, y, w, h, COLOR_MERGE2(col));
;./tetris.c:136: }
	inc	sp
	pop	ix
	pop	hl
	pop	af
	pop	af
	inc	sp
	jp	(hl)
_g_RDPRIM	=	0xf380
_g_WRPRIM	=	0xf385
_g_CLPRIM	=	0xf38c
_g_USRTAB	=	0xf39a
_g_CNSDFG	=	0xf3de
_g_RG0SAV	=	0xf3df
_g_RG1SAV	=	0xf3e0
_g_RG2SAV	=	0xf3e1
_g_RG3SAV	=	0xf3e2
_g_RG4SAV	=	0xf3e3
_g_RG5SAV	=	0xf3e4
_g_RG6SAV	=	0xf3e5
_g_RG7SAV	=	0xf3e6
_g_STATFL	=	0xf3e7
_g_TRGFLG	=	0xf3e8
_g_MAXUPD	=	0xf3ec
_g_MINUPD	=	0xf3ef
_g_QUEUES	=	0xf3f3
_g_FRCNEW	=	0xf3f5
_g_SCNCNT	=	0xf3f6
_g_REPCNT	=	0xf3f7
_g_CS120	=	0xf3fc
_g_CS240	=	0xf401
_g_LOW	=	0xf406
_g_HIGH	=	0xf408
_g_HEADER	=	0xf40a
_g_ASPCT1	=	0xf40b
_g_ASPCT2	=	0xf40d
_g_QUETAB	=	0xf959
_g_QUEBAK	=	0xf971
_g_VOICAQ	=	0xf975
_g_VOICBQ	=	0xf9f5
_g_VOICCQ	=	0xfa75
_g_RS2IQ	=	0xfaf5
_g_DPPAGE	=	0xfaf5
_g_ACPAGE	=	0xfaf6
_g_AVCSAV	=	0xfaf7
_g_EXBRSA	=	0xfaf8
_g_CHRCNT	=	0xfaf9
_g_ROMA	=	0xfafa
_g_MODE	=	0xfafc
_g_NORUSE	=	0xfafd
_g_XSAVE	=	0xfafe
_g_YSAVE	=	0xfb00
_g_RSTMP	=	0xfb03
_g_TOCNT	=	0xfb03
_g_RSFCB	=	0xfb04
_g_RSIQLN	=	0xfb06
_g_MEXBIh	=	0xfb07
_g_OLDSTT	=	0xfb0c
_g_OLDINT	=	0xfb0c
_g_DEVNUM	=	0xfb16
_g_DATCNT	=	0xfb17
_g_ERRORS	=	0xfb1a
_g_FLAGS	=	0xfb1b
_g_ESTBLS	=	0xfb1c
_g_COMMSK	=	0xfb1d
_g_LSTCOM	=	0xfb1e
_g_LSTMOD	=	0xfb1f
_g_PRSCNT	=	0xfb35
_g_SAVSP	=	0xfb36
_g_VOICEN	=	0xfb38
_g_SAVVOL	=	0xfb39
_g_MCLLEN	=	0xfb3b
_g_MCLPTR	=	0xfb3c
_g_QUEUEN	=	0xfb3e
_g_MUSICF	=	0xfb3f
_g_PLYCNT	=	0xfb40
_g_VCBA	=	0xfb41
_g_VCBB	=	0xfb66
_g_VCBC	=	0xfb8b
_g_ENSTOP	=	0xfbb0
_g_BASROM	=	0xfbb1
_g_LINTTB	=	0xfbb2
_g_FSTPOS	=	0xfbca
_g_CODSAV	=	0xfbcc
_g_FNKSWI	=	0xfbcd
_g_FNKFLG	=	0xfbce
_g_ONGSBF	=	0xfbd8
_g_CLIKFL	=	0xfbd9
_g_OLDKEY	=	0xfbda
_g_NEWKEY	=	0xfbe5
_g_KEYBUF	=	0xfbf0
_g_LINWRK	=	0xfc18
_g_PATWRK	=	0xfc40
_g_BOTTOM	=	0xfc48
_g_HIMEM	=	0xfc4a
_g_TRPTBL	=	0xfc4c
_g_RTYCNT	=	0xfc9a
_g_INTFLG	=	0xfc9b
_g_PADY	=	0xfc9c
_g_PADX	=	0xfc9d
_g_JIFFY	=	0xfc9e
_g_INTVAL	=	0xfca0
_g_INTCNT	=	0xfca2
_g_LOWLIM	=	0xfca4
_g_WINWID	=	0xfca5
_g_GRPHED	=	0xfca6
_g_ESCCNT	=	0xfca7
_g_INSFLG	=	0xfca8
_g_CSRSW	=	0xfca9
_g_CSTYLE	=	0xfcaa
_g_CAPST	=	0xfcab
_g_KANAST	=	0xfcac
_g_KANAMD	=	0xfcad
_g_FLBMEM	=	0xfcae
_g_SCRMOD	=	0xfcaf
_g_OLDSCR	=	0xfcb0
_g_CASPRV	=	0xfcb1
_g_BRDATR	=	0xfcb2
_g_GXPOS	=	0xfcb3
_g_GYPOS	=	0xfcb5
_g_DRWFLG	=	0xfcbb
_g_DRWSCL	=	0xfcbc
_g_DRWANG	=	0xfcbd
_g_MNROM	=	0xfcc1
_g_EXPTBL	=	0xfcc1
_g_SLTTBL	=	0xfcc5
_g_SLTATR	=	0xfcc9
_g_SLTWRK	=	0xfd09
_g_PROCNM	=	0xfd89
_g_RG08SAV	=	0xffe7
_g_RG09SAV	=	0xffe8
_g_RG10SAV	=	0xffe9
_g_RG11SAV	=	0xffea
_g_RG12SAV	=	0xffeb
_g_RG13SAV	=	0xffec
_g_RG14SAV	=	0xffed
_g_RG15SAV	=	0xffee
_g_RG16SAV	=	0xffef
_g_RG17SAV	=	0xfff0
_g_RG18SAV	=	0xfff1
_g_RG19SAV	=	0xfff2
_g_RG20SAV	=	0xfff3
_g_RG21SAV	=	0xfff4
_g_RG22SAV	=	0xfff5
_g_RG23SAV	=	0xfff6
_g_MINROM	=	0xfff7
_g_SVFFF8	=	0xfff8
_g_RG25SAV	=	0xfffa
_g_RG26SAV	=	0xfffb
_g_RG27SAV	=	0xfffc
_g_SVFFFD	=	0xfffd
_g_CGTABL	=	0x0004
_g_VDP_DR	=	0x0006
_g_VDP_DW	=	0x0007
_g_BASRVN	=	0x002b
_g_ROMVersion	=	0x002b
_g_MSXVER	=	0x002d
_g_MSXMID	=	0x002e
_g_CHAR_16	=	0x0034
_g_SUBRID	=	0x0000
_g_STRSRC	=	0x0002
_g_KANJTABLE	=	0xf30f
_g_DISKVE	=	0xf323
_g_BREAKV	=	0xf325
_g_RAMAD0	=	0xf341
_g_RAMAD1	=	0xf342
_g_RAMAD2	=	0xf343
_g_RAMAD3	=	0xf344
_g_MASTER	=	0xf348
_g_BDOS	=	0xf37d
_g_Font_Carwar:
	.db #0x88	; 136
	.db #0x88	; 136
	.db #0x20	; 32
	.db #0x5f	; 95
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x78	; 120	'x'
	.db #0x78	; 120	'x'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x6c	; 108	'l'
	.db #0x6c	; 108	'l'
	.db #0x6c	; 108	'l'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x6c	; 108	'l'
	.db #0x6c	; 108	'l'
	.db #0xfe	; 254
	.db #0x6c	; 108	'l'
	.db #0xfe	; 254
	.db #0x6c	; 108	'l'
	.db #0x6c	; 108	'l'
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x7c	; 124
	.db #0xe0	; 224
	.db #0x78	; 120	'x'
	.db #0x0c	; 12
	.db #0xf8	; 248
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0xc3	; 195
	.db #0xc6	; 198
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x66	; 102	'f'
	.db #0xc6	; 198
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x6c	; 108	'l'
	.db #0x38	; 56	'8'
	.db #0x76	; 118	'v'
	.db #0xdc	; 220
	.db #0xcc	; 204
	.db #0x76	; 118	'v'
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x60	; 96
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x66	; 102	'f'
	.db #0x3c	; 60
	.db #0xff	; 255
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x70	; 112	'p'
	.db #0x70	; 112	'p'
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0xce	; 206
	.db #0xce	; 206
	.db #0xce	; 206
	.db #0xce	; 206
	.db #0xce	; 206
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0x0e	; 14
	.db #0x0e	; 14
	.db #0x7c	; 124
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xfe	; 254
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x8e	; 142
	.db #0x0e	; 14
	.db #0x3c	; 60
	.db #0x8e	; 142
	.db #0x8e	; 142
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x5c	; 92
	.db #0xdc	; 220
	.db #0xdc	; 220
	.db #0xdc	; 220
	.db #0xfe	; 254
	.db #0x1c	; 28
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xfc	; 252
	.db #0x0e	; 14
	.db #0x0e	; 14
	.db #0xfc	; 252
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xfc	; 252
	.db #0xce	; 206
	.db #0xce	; 206
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0x8e	; 142
	.db #0x1c	; 28
	.db #0x1c	; 28
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x7c	; 124
	.db #0xce	; 206
	.db #0xce	; 206
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x7e	; 126
	.db #0x0e	; 14
	.db #0x0e	; 14
	.db #0xfc	; 252
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0x18	; 24
	.db #0x30	; 48	'0'
	.db #0x60	; 96
	.db #0xc0	; 192
	.db #0x60	; 96
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x0c	; 12
	.db #0x06	; 6
	.db #0x03	; 3
	.db #0x06	; 6
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x66	; 102	'f'
	.db #0x0c	; 12
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0x7e	; 126
	.db #0xe7	; 231
	.db #0xdb	; 219
	.db #0xdb	; 219
	.db #0xe7	; 231
	.db #0x7e	; 126
	.db #0x3c	; 60
	.db #0x7c	; 124
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xfe	; 254
	.db #0xfe	; 254
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xfc	; 252
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xfc	; 252
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0x7e	; 126
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xfc	; 252
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xfc	; 252
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xfe	; 254
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xfc	; 252
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0xe2	; 226
	.db #0xe0	; 224
	.db #0xee	; 238
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xfe	; 254
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0xb8	; 184
	.db #0x70	; 112	'p'
	.db #0x00	; 0
	.db #0xe6	; 230
	.db #0xec	; 236
	.db #0xfc	; 252
	.db #0xf8	; 248
	.db #0xec	; 236
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xfe	; 254
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xda	; 218
	.db #0xda	; 218
	.db #0xda	; 218
	.db #0xda	; 218
	.db #0xda	; 218
	.db #0xda	; 218
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xfc	; 252
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xee	; 238
	.db #0xee	; 238
	.db #0x7a	; 122	'z'
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xfc	; 252
	.db #0xec	; 236
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0xe6	; 230
	.db #0xe0	; 224
	.db #0x7c	; 124
	.db #0x06	; 6
	.db #0xc6	; 198
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x64	; 100	'd'
	.db #0x38	; 56	'8'
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0xda	; 218
	.db #0xda	; 218
	.db #0xda	; 218
	.db #0xda	; 218
	.db #0xda	; 218
	.db #0xda	; 218
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0xc6	; 198
	.db #0xee	; 238
	.db #0x7c	; 124
	.db #0x38	; 56	'8'
	.db #0x7c	; 124
	.db #0xee	; 238
	.db #0xc6	; 198
	.db #0x00	; 0
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0xe6	; 230
	.db #0x7c	; 124
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0xfe	; 254
	.db #0x0e	; 14
	.db #0x1c	; 28
	.db #0x38	; 56	'8'
	.db #0x70	; 112	'p'
	.db #0xe0	; 224
	.db #0xfe	; 254
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x78	; 120	'x'
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x78	; 120	'x'
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0x60	; 96
	.db #0x30	; 48	'0'
	.db #0x18	; 24
	.db #0x0c	; 12
	.db #0x06	; 6
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x78	; 120	'x'
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x78	; 120	'x'
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x3c	; 60
	.db #0x66	; 102	'f'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7e	; 126
	.db #0x7e	; 126
	.db #0x00	; 0
_g_Color:
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x05	; 5
	.db #0x06	; 6
	.db #0x07	; 7
	.db #0x08	; 8
	.db #0x09	; 9
	.db #0x0a	; 10
_g_Shape:
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x03	; 3
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x03	; 3
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x02	; 2
_g_Grav60:
	.db #0x30	; 48	'0'
	.db #0x2b	; 43
	.db #0x26	; 38
	.db #0x21	; 33
	.db #0x1c	; 28
	.db #0x17	; 23
	.db #0x12	; 18
	.db #0x0d	; 13
	.db #0x08	; 8
	.db #0x06	; 6
	.db #0x05	; 5
	.db #0x05	; 5
	.db #0x05	; 5
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x01	; 1
_g_Pts:
	.dw #0x0000
	.dw #0x0028
	.dw #0x0064
	.dw #0x012c
	.dw #0x04b0
;./tetris.c:138: static void TextBg(u16 x, u8 y, const c8* s, u8 fg, u8 bg)
;	---------------------------------
; Function TextBg
; ---------------------------------
_TextBg:
	push	ix
	ld	ix,	#0
	add	ix, sp
;./tetris.c:140: Print_SetColor(fg, bg);
	push	hl
	ld	l, 8 (ix)
	ld	a, 7 (ix)
	call	_Print_SetColor
	pop	hl
;./tetris.c:141: Print_SetPosition(x, y);
	ld	c, 4 (ix)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:268: PRINT_DATA.CursorX = x;
	ld	((_g_PrintData + 5)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:269: PRINT_DATA.CursorY = y;
	ld	hl, #(_g_PrintData + 7)
	ld	(hl), c
;./tetris.c:142: Print_DrawText(s);
	ld	l, 5 (ix)
	ld	h, 6 (ix)
	call	_Print_DrawText
;./tetris.c:143: }
	pop	ix
	pop	hl
	pop	af
	pop	af
	inc	sp
	jp	(hl)
;./tetris.c:145: static void Text(u16 x, u8 y, const c8* s, u8 fg)
;	---------------------------------
; Function Text
; ---------------------------------
_Text:
;./tetris.c:147: TextBg(x, y, s, fg, COL_PAGE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	iy, #6
	add	iy, sp
	ld	a, 0 (iy)
	push	af
	inc	sp
	ld	e, -2 (iy)
	ld	d, -1 (iy)
	dec	iy
	dec	iy
	push	de
	ld	a, -1 (iy)
	push	af
	inc	sp
	call	_TextBg
;./tetris.c:148: }
	pop	hl
	pop	af
	pop	af
	jp	(hl)
;./tetris.c:150: static u8 Len(const c8* s)
;	---------------------------------
; Function Len
; ---------------------------------
_Len:
	ex	de, hl
;./tetris.c:154: while (s[n])
	ld	c, #0x00
00101$:
	ld	l, c
	ld	h, #0x00
	add	hl, de
	ld	a, (hl)
	or	a, a
	jr	z, 00103$
;./tetris.c:155: n++;
	inc	c
	jp	00101$
00103$:
;./tetris.c:156: return n;
	ld	a, c
;./tetris.c:157: }
	ret
;./tetris.c:160: static void TextC(u8 cx, u8 y, const c8* s, u8 fg, u8 bg)
;	---------------------------------
; Function TextC
; ---------------------------------
_TextC:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	b, l
;./tetris.c:162: TextBg((u16)(cx - Len(s) * 4), y, s, fg, bg);
	ld	l, a
	ld	h, #0x00
	push	hl
	push	bc
	ld	l, 4 (ix)
	ld	h, 5 (ix)
	call	_Len
	pop	bc
	pop	hl
	ld	e, a
	ld	d, #0x00
	ex	de, hl
	add	hl, hl
	add	hl, hl
	ex	de, hl
	cp	a, a
	sbc	hl, de
	ld	d, 7 (ix)
	ld	e, 6 (ix)
	push	de
	ld	e, 4 (ix)
	ld	d, 5 (ix)
	push	de
	push	bc
	inc	sp
	call	_TextBg
;./tetris.c:163: }
	pop	ix
	pop	hl
	pop	af
	pop	af
	jp	(hl)
;./tetris.c:165: static void Num(u16 x, u8 y, u32 v, u8 cols)
;	---------------------------------
; Function Num
; ---------------------------------
_Num:
	push	ix
	ld	ix,	#0
	add	ix, sp
;./tetris.c:167: Fill(x, y, (u16)cols * 8, 8, COL_PAGE);
	ld	e, 9 (ix)
	ld	d, #0x00
	ex	de, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ex	de, hl
	ld	c, 4 (ix)
	xor	a, a
	push	hl
	ld	b, #0x01
	push	bc
	inc	sp
	ld	iy, #0x0008
	push	iy
	push	de
	ld	e, c
	ld	d, a
	call	_Fill
;./tetris.c:168: Print_SetColor(COL_TEXT, COL_PAGE);
	ld	l, #0x01
	ld	a, #0x0f
	call	_Print_SetColor
	pop	hl
;./tetris.c:169: Print_SetPosition(x, y);
	ld	c, 4 (ix)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:268: PRINT_DATA.CursorX = x;
	ld	((_g_PrintData + 5)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:269: PRINT_DATA.CursorY = y;
	ld	hl, #(_g_PrintData + 7)
	ld	(hl), c
;./tetris.c:170: Print_DrawInt((i32)v);
	ld	e, 5 (ix)
	ld	d, 6 (ix)
	ld	l, 7 (ix)
	ld	h, 8 (ix)
	call	_Print_DrawInt
;./tetris.c:171: }
	pop	ix
	pop	hl
	pop	af
	pop	af
	pop	af
	jp	(hl)
;./tetris.c:173: static void BrickPx(u16 x, u16 y, u8 id)
;	---------------------------------
; Function BrickPx
; ---------------------------------
_BrickPx:
	push	ix
	ld	ix,	#0
	add	ix, sp
;./tetris.c:175: Fill(x, y, 8, 8, COL_SHADE);
	push	hl
	push	de
	ld	a, #0x0c
	push	af
	inc	sp
	ld	bc, #0x0008
	push	bc
	push	bc
	call	_Fill
	pop	de
	pop	hl
;./tetris.c:176: Fill(x, y, 6, 6, g_Color[id]);
	ld	a, 4 (ix)
	add	a, #<(_g_Color)
	ld	c, a
	ld	a, #0x00
	adc	a, #>(_g_Color)
	ld	b, a
	ld	a, (bc)
	push	hl
	push	de
	push	af
	inc	sp
	ld	bc, #0x0006
	push	bc
	push	bc
	call	_Fill
	pop	de
	pop	hl
;./tetris.c:177: Fill(x, y, 6, 1, COL_LIGHT);
	push	hl
	push	de
	ld	a, #0x0b
	push	af
	inc	sp
	ld	bc, #0x0001
	push	bc
	ld	bc, #0x0006
	push	bc
	call	_Fill
	pop	de
	pop	hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:298: g_VDP_Command.DX = dx; 
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:299: g_VDP_Command.DY = dy; 
	ld	((_g_VDP_Command + 6)), de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:300: g_VDP_Command.NX = nx; 
	ld	hl, #0x0001
	ld	((_g_VDP_Command + 8)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:301: g_VDP_Command.NY = ny; 
	ld	l, #0x06
	ld	((_g_VDP_Command + 10)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:302: g_VDP_Command.CLR = col; 
	ld	hl, #_g_VDP_Command + 12
	ld	(hl), #0x0b
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:303: g_VDP_Command.ARG = arg; 
	ld	hl, #_g_VDP_Command + 13
	ld	(hl), #0x00
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:304: g_VDP_Command.CMD = VDP_CMD_LMMV + op;
	ld	hl, #_g_VDP_Command + 14
	ld	(hl), #0x80
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:305: VDP_CommandSetupR36();
	call	_VDP_CommandSetupR36
;./tetris.c:178: VDP_CommandLMMV(x, y, 1, 6, COL_LIGHT, VDP_OP_IMP);
;./tetris.c:179: }
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;./tetris.c:181: static void Brick(u8 cx, u8 cy, u8 id)
;	---------------------------------
; Function Brick
; ---------------------------------
_Brick:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	c, a
;./tetris.c:183: BrickPx((u16)(WELL_X + (u16)cx * 8), (u16)(WELL_Y + (u16)cy * 8), id);
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #0x0018
	add	hl, de
	ex	de, hl
	ld	l, c
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	bc, #0x0058
	add	hl, bc
	ld	a, 4 (ix)
	push	af
	inc	sp
	call	_BrickPx
;./tetris.c:184: }
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;./tetris.c:186: static void EraseCell(u8 cx, u8 cy)
;	---------------------------------
; Function EraseCell
; ---------------------------------
_EraseCell:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	iy, #-8
	add	iy, sp
	ld	sp, iy
	ld	-1 (ix), a
	ld	-2 (ix), l
;./tetris.c:188: u8 id = g_Field[(u8)(cy * 10 + cx)];
	ld	bc, #_g_Field+0
	ld	a, -2 (ix)
	ld	e, a
	add	a, a
	add	a, a
	add	a, e
	add	a, a
	ld	e, -1 (ix)
	add	a, e
	ld	l, a
	ld	h, #0x00
	add	hl, bc
	ld	a, (hl)
	ld	-4 (ix), a
	ld	-3 (ix), a
;./tetris.c:190: if (id)
	ld	a, -4 (ix)
	or	a, a
	jr	z, 00102$
;./tetris.c:191: Brick(cx, cy, id);
	ld	a, -3 (ix)
	push	af
	inc	sp
	ld	l, -2 (ix)
	ld	a, -1 (ix)
	call	_Brick
	jp	00104$
00102$:
;./tetris.c:193: Fill((u16)(WELL_X + (u16)cx * 8), (u16)(WELL_Y + (u16)cy * 8), 8, 8, COL_WELL);
	ld	a, -2 (ix)
	ld	-4 (ix), a
	ld	-3 (ix), #0x00
	ld	a, -4 (ix)
	ld	-6 (ix), a
	ld	-5 (ix), #0x00
	ld	b, #0x03
00114$:
	sla	-6 (ix)
	rl	-5 (ix)
	djnz	00114$
	ld	de, #0x0018
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	add	hl, de
	ld	-4 (ix), l
	ld	-3 (ix), h
	ld	a, -4 (ix)
	ld	-6 (ix), a
	ld	a, -3 (ix)
	ld	-5 (ix), a
	ld	a, -1 (ix)
	ld	-4 (ix), a
	ld	-3 (ix), #0x00
	ld	a, -4 (ix)
	ld	-8 (ix), a
	ld	-7 (ix), #0x00
	ld	b, #0x03
00115$:
	sla	-8 (ix)
	rl	-7 (ix)
	djnz	00115$
	ld	de, #0x0058
	pop	hl
	push	hl
	add	hl, de
	ld	-4 (ix), l
	ld	-3 (ix), h
	ld	a, #0x02
	push	af
	inc	sp
	ld	hl, #0x0008
	push	hl
	push	hl
	ld	e, -6 (ix)
	ld	d, -5 (ix)
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	call	_Fill
00104$:
;./tetris.c:194: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:196: static void Frame(void)
;	---------------------------------
; Function Frame
; ---------------------------------
_Frame:
;./tetris.c:198: Fill(WELL_X - 4, WELL_Y - 4, 88, 168, COL_FRAME);
	ld	a, #0x03
	push	af
	inc	sp
	ld	hl, #0x00a8
	push	hl
	ld	l, #0x58
	push	hl
	ld	de, #0x0014
	ld	l, #0x54
	call	_Fill
;./tetris.c:199: Fill(WELL_X - 2, WELL_Y - 2, 84, 164, COL_WELL);
	ld	a, #0x02
	push	af
	inc	sp
	ld	hl, #0x00a4
	push	hl
	ld	l, #0x54
	push	hl
	ld	de, #0x0016
	ld	l, #0x56
	call	_Fill
;./tetris.c:200: }
	ret
;./tetris.c:202: static void Field_Paint(void)
;	---------------------------------
; Function Field_Paint
; ---------------------------------
_Field_Paint:
;./tetris.c:206: Fill(WELL_X, WELL_Y, 80, 160, COL_WELL);
	ld	a, #0x02
	push	af
	inc	sp
	ld	hl, #0x00a0
	push	hl
	ld	l, #0x50
	push	hl
	ld	de, #0x0018
	ld	l, #0x58
	call	_Fill
;./tetris.c:207: for (y = 0; y < 20; y++)
	ld	c, #0x00
;./tetris.c:209: for (x = 0; x < 10; x++)
00116$:
	ld	b, #0x00
00105$:
;./tetris.c:211: u8 id = g_Field[y * 10 + x];
	ld	a, c
	ld	e, a
	add	a, a
	add	a, a
	add	a, e
	add	a, a
	ld	e, b
	add	a, e
	add	a, #<(_g_Field)
	ld	l, a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	h, a
	ld	a, (hl)
	ld	d, a
;./tetris.c:212: if (id)
	or	a, a
	jr	z, 00106$
;./tetris.c:213: Brick(x, y, id);
	push	bc
	push	de
	inc	sp
	ld	l, c
	ld	a, b
	call	_Brick
	pop	bc
00106$:
;./tetris.c:209: for (x = 0; x < 10; x++)
	inc	b
	ld	a, b
	sub	a, #0x0a
	jr	c, 00105$
;./tetris.c:207: for (y = 0; y < 20; y++)
	inc	c
	ld	a, c
	sub	a, #0x14
	jr	c, 00116$
;./tetris.c:216: }
	ret
;./tetris.c:218: static void Header(void)
;	---------------------------------
; Function Header
; ---------------------------------
_Header:
;./tetris.c:220: Text(84, HEAD_Y, "TETRIS", COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_0
	push	hl
	ld	a, #0x06
	push	af
	inc	sp
	ld	hl, #0x0054
	call	_Text
;./tetris.c:221: Text(140, HEAD_Y, "WAVE", COL_WAVE);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #___str_1
	push	hl
	ld	a, #0x06
	push	af
	inc	sp
	ld	hl, #0x008c
	call	_Text
;./tetris.c:222: }
	ret
___str_0:
	.ascii "TETRIS"
	.db 0x00
___str_1:
	.ascii "WAVE"
	.db 0x00
;./tetris.c:225: static void Box(u8 y, u8 h)
;	---------------------------------
; Function Box
; ---------------------------------
_Box:
	ld	h, a
;./tetris.c:227: Fill(WELL_X, y, 80, h, COL_FRAME);
	ld	c, l
	ld	b, #0x00
	ld	e, h
	ld	d, #0x00
	push	hl
	ld	a, #0x03
	push	af
	inc	sp
	push	bc
	ld	bc, #0x0050
	push	bc
	ld	hl, #0x0058
	call	_Fill
	pop	hl
;./tetris.c:228: Fill(WELL_X + 2, (u16)(y + 2), 76, (u16)(h - 4), COL_PAGE);
	ld	c, l
	ld	b, #0x00
	ld	a, c
	add	a, #0xfc
	ld	c, a
	ld	a, b
	adc	a, #0xff
	ld	b, a
	ld	e, h
	ld	d, #0x00
	inc	de
	inc	de
	ld	a, #0x01
	push	af
	inc	sp
	push	bc
	ld	hl, #0x004c
	push	hl
	ld	l, #0x5a
	call	_Fill
;./tetris.c:229: }
	ret
;./tetris.c:234: static void Mixer(u8 off)
;	---------------------------------
; Function Mixer
; ---------------------------------
_Mixer:
;./tetris.c:236: PSG_SetRegister(7, (u8)(0x80 | (off & 0x3F)));
	and	a, #0x3f
	or	a, #0x80
	ld	l, a
	ld	a, #0x07
;./tetris.c:237: }
	jp	_PSG_SetRegister
;./tetris.c:239: static void Psg_Silence(void)
;	---------------------------------
; Function Psg_Silence
; ---------------------------------
_Psg_Silence:
;./tetris.c:241: Mixer(0x3F);
	ld	a, #0x3f
	call	_Mixer
;./tetris.c:242: PSG_SetVolume(0, 0);
	xor	a, a
	ld	l, a
	call	_PSG_SetVolume
;./tetris.c:243: PSG_SetVolume(1, 0);
	ld	l, #0x00
	ld	a, #0x01
	call	_PSG_SetVolume
;./tetris.c:244: PSG_SetVolume(2, 0);
	ld	l, #0x00
	ld	a, #0x02
	call	_PSG_SetVolume
;./tetris.c:245: g_SfxT = 0;
	xor	a, a
	ld	(#_g_SfxT), a
;./tetris.c:246: }
	ret
;./tetris.c:248: static void Sfx_Beep(u16 period, u8 time)
;	---------------------------------
; Function Sfx_Beep
; ---------------------------------
_Sfx_Beep:
;./tetris.c:250: Mixer(0x3E);
	push	hl
	ld	a, #0x3e
	call	_Mixer
	pop	de
;./tetris.c:251: PSG_SetTone(0, period);
	xor	a, a
	call	_PSG_SetTone
;./tetris.c:252: PSG_SetVolume(0, 12);
	ld	l, #0x0c
	xor	a, a
	call	_PSG_SetVolume
;./tetris.c:253: g_SfxT = time;
	ld	iy, #2
	add	iy, sp
	ld	a, 0 (iy)
	ld	(#_g_SfxT), a
;./tetris.c:254: }
	pop	hl
	inc	sp
	jp	(hl)
;./tetris.c:256: static void Sfx_Tick(void)
;	---------------------------------
; Function Sfx_Tick
; ---------------------------------
_Sfx_Tick:
;./tetris.c:258: if (!g_SfxT)
	ld	a, (_g_SfxT+0)
	or	a, a
;./tetris.c:259: return;
	ret	z
;./tetris.c:260: g_SfxT--;
	ld	hl, #_g_SfxT
	dec	(hl)
;./tetris.c:261: if (!g_SfxT)
	ld	a, (_g_SfxT+0)
;./tetris.c:263: PSG_SetVolume(0, 0);
	or	a,a
	jr	nz, 00104$
	ld	l, a
	call	_PSG_SetVolume
;./tetris.c:264: Mixer(0x3F);
	ld	a, #0x3f
	jp	_Mixer
00104$:
;./tetris.c:267: PSG_SetVolume(0, (g_SfxT > 12) ? 12 : g_SfxT);
	ld	a, #0x0c
	ld	hl, #_g_SfxT
	sub	a, (hl)
	jr	nc, 00108$
	ld	l, #0x0c
	jp	00109$
00108$:
	ld	a, (_g_SfxT)
	ld	l, a
00109$:
	xor	a, a
;./tetris.c:268: }
	jp	_PSG_SetVolume
;./tetris.c:270: static void Music_Play(void)
;	---------------------------------
; Function Music_Play
; ---------------------------------
_Music_Play:
;./tetris.c:272: WaveGame_PlayLoop((u8)(g_Song + 1));
	ld	a, (_g_Song)
	inc	a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:84: inline void WaveGame_PlayLoop(u8 song) { g_PortWaveGame = WAVEGAME_CMD_PLAY_LOOP | (song & 0b00111111); }
	and	a, #0x3f
	or	a, #0x80
	out	(_g_PortWaveGame), a
;./tetris.c:273: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
;./tetris.c:274: }
	ret
;./tetris.c:277: static void Music_Name(void)
;	---------------------------------
; Function Music_Name
; ---------------------------------
_Music_Name:
;./tetris.c:279: u16 x = (u16)(128 - (7 + Len(g_SongName[g_Song])) * 4);
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	add	hl, hl
	ld	de, #_g_SongName
	add	hl, de
	ld	a, (hl)
	inc	hl
	ld	h, (hl)
	ld	l, a
	call	_Len
	ld	c, a
	ld	b, #0x00
	ld	hl, #0x0007
	add	hl, bc
	add	hl, hl
	add	hl, hl
	ld	a, #0x80
	sub	a, l
	ld	e, a
	sbc	a, a
	sub	a, h
	ld	d, a
;./tetris.c:281: Fill(0, FOOT_Y, 256, 8, COL_PAGE);
	push	de
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0008
	push	hl
	ld	hl, #0x0100
	push	hl
	ld	de, #0x00c4
	ld	h, l
	call	_Fill
	pop	de
;./tetris.c:282: Text(x, FOOT_Y, "MUSICA", COL_DIM);
	push	de
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_2
	push	hl
	ld	a, #0xc4
	push	af
	inc	sp
	ex	de, hl
	call	_Text
	pop	de
;./tetris.c:283: Text((u16)(x + 56), FOOT_Y, g_SongName[g_Song], COL_TEXT);
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	add	hl, hl
	ld	bc, #_g_SongName
	add	hl, bc
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	ld	hl, #0x0038
	add	hl, de
	ld	a, #0x0f
	push	af
	inc	sp
	push	bc
	ld	a, #0xc4
	push	af
	inc	sp
	call	_Text
;./tetris.c:284: }
	ret
___str_2:
	.ascii "MUSICA"
	.db 0x00
;./tetris.c:286: static void SelectSong(u8 n)
;	---------------------------------
; Function SelectSong
; ---------------------------------
_SelectSong:
	ld	(#_g_Song), a
;./tetris.c:289: Music_Play();
;./tetris.c:290: }
	jp	_Music_Play
;./tetris.c:292: static u8 Grav(u8 level)
;	---------------------------------
; Function Grav
; ---------------------------------
_Grav:
	ld	c, a
;./tetris.c:294: u8 f = g_Grav60[level];
	ld	hl, #_g_Grav60
	ld	b, #0x00
	add	hl, bc
	ld	e, (hl)
;./tetris.c:296: if (g_Hz50)
	ld	a, (_g_Hz50+0)
	or	a, a
	jr	z, 00104$
;./tetris.c:298: f = (u8)(((u16)f * 5) / 6);
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, hl
	add	hl, de
	ld	de, #0x0006
	call	__divuint
;./tetris.c:299: if (!f)
	ld	a, e
	or	a, a
	jr	nz, 00104$
;./tetris.c:300: f = 1;
	ld	e, #0x01
00104$:
;./tetris.c:302: return f;
	ld	a, e
;./tetris.c:303: }
	ret
;./tetris.c:305: static u8 Fit(i8 px, i8 py, u8 rot)
;	---------------------------------
; Function Fit
; ---------------------------------
_Fit:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	ld	-1 (ix), a
	ld	-2 (ix), l
;./tetris.c:308: const u8* s = g_Shape[g_Kind][rot];
	ld	bc, #_g_Shape+0
	ld	a, (_g_Kind)
	ld	l, a
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ld	a, 4 (ix)
	add	a, a
	add	a, a
	add	a, a
	ld	e, a
	ld	d, #0x00
	add	hl, de
	ex	de, hl
;./tetris.c:310: for (i = 0; i < 4; i++)
	ld	c, #0x00
00109$:
;./tetris.c:312: i8 x = (i8)(px + (i8)s[i * 2]);
	ld	l, c
	ld	h, #0x00
	add	hl, hl
	push	hl
	pop	iy
	add	iy, de
	ld	a, (iy)
	add	a, -1 (ix)
;./tetris.c:313: i8 y = (i8)(py + (i8)s[i * 2 + 1]);
	inc	hl
	ld	b, a
	add	hl, de
	ld	a, (hl)
	add	a, -2 (ix)
	ld	l, a
;./tetris.c:315: if ((x < 0) || (x >= 10) || (y >= 20))
	bit	7, b
	jr	nz, 00101$
	ld	a, b
	xor	a, #0x80
	sub	a, #0x8a
	jr	nc, 00101$
	ld	a, l
	xor	a, #0x80
	sub	a, #0x94
	jr	c, 00102$
00101$:
;./tetris.c:316: return FALSE;
	xor	a, a
	jp	00111$
00102$:
;./tetris.c:317: if ((y >= 0) && g_Field[(u8)y * 10 + (u8)x])
	bit	7, l
	jr	nz, 00110$
	push	de
	ld	a, l
	ld	e, a
	add	a, a
	add	a, a
	add	a, e
	add	a, a
	pop	de
	add	a, b
	add	a, #<(_g_Field)
	ld	l, a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	h, a
	ld	a, (hl)
	or	a, a
	jr	z, 00110$
;./tetris.c:318: return FALSE;
	xor	a, a
	jp	00111$
00110$:
;./tetris.c:310: for (i = 0; i < 4; i++)
	inc	c
	ld	a, c
	sub	a, #0x04
	jr	c, 00109$
;./tetris.c:320: return TRUE;
	ld	a, #0x01
00111$:
;./tetris.c:321: }
	ld	sp, ix
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;./tetris.c:323: static void DrawActive(u8 show)
;	---------------------------------
; Function DrawActive
; ---------------------------------
_DrawActive:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	dec	sp
	ld	-2 (ix), a
;./tetris.c:326: const u8* s = g_Shape[g_Kind][g_Rot];
	ld	bc, #_g_Shape+0
	ld	a, (_g_Kind)
	ld	l, a
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ld	a, (_g_Rot+0)
	add	a, a
	add	a, a
	add	a, a
	ld	e, a
	ld	d, #0x00
	add	hl, de
	ex	de, hl
;./tetris.c:328: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00111$:
;./tetris.c:330: i8 x = (i8)(g_PX + (i8)s[i * 2]);
	ld	c, -1 (ix)
	ld	b, #0x00
	sla	c
	rl	b
	ld	l, e
	ld	h, d
	add	hl, bc
	ld	a, (hl)
	ld	hl, #_g_PX
	add	a, (hl)
	ld	-3 (ix), a
;./tetris.c:331: i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);
	inc	bc
	ld	h, b
	ld	l, c
	add	hl, de
	ld	a, (hl)
	ld	hl, #_g_PY
	add	a, (hl)
	ld	l, a
;./tetris.c:333: if ((x < 0) || (x >= 10) || (y < 0) || (y >= 20))
	bit	7, -3 (ix)
	jr	nz, 00109$
	ld	a, -3 (ix)
	xor	a, #0x80
	sub	a, #0x8a
	jr	nc, 00109$
	bit	7, l
	jr	nz, 00109$
	ld	a, l
	xor	a, #0x80
	sub	a, #0x94
	jr	nc, 00109$
;./tetris.c:336: Brick((u8)x, (u8)y, (u8)(g_Kind + 1));
	ld	c, -3 (ix)
;./tetris.c:335: if (show)
	ld	a, -2 (ix)
	or	a, a
	jr	z, 00107$
;./tetris.c:336: Brick((u8)x, (u8)y, (u8)(g_Kind + 1));
	ld	a, (_g_Kind+0)
	inc	a
	push	de
	push	af
	inc	sp
	ld	a, c
	call	_Brick
	pop	de
	jp	00109$
00107$:
;./tetris.c:338: EraseCell((u8)x, (u8)y);
	push	de
	ld	a, c
	call	_EraseCell
	pop	de
00109$:
;./tetris.c:328: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	c, 00111$
;./tetris.c:340: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:342: static void Preview(void)
;	---------------------------------
; Function Preview
; ---------------------------------
_Preview:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
;./tetris.c:345: const u8* s = g_Shape[g_Next][0];
	ld	bc, #_g_Shape+0
	ld	a, (_g_Next)
	ld	h, #0x00
	ld	l, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
;./tetris.c:347: Fill(RIGHT_X + 16, 42, 32, 32, COL_PAGE);
	push	hl
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0020
	push	hl
	push	hl
	ld	de, #0x002a
	ld	l, #0xc6
	call	_Fill
	pop	bc
;./tetris.c:348: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00102$:
;./tetris.c:349: BrickPx((u16)(RIGHT_X + 16 + (u16)s[i * 2] * 8), (u16)(42 + s[i * 2 + 1] * 8), (u8)(g_Next + 1));
	ld	a, (_g_Next)
	inc	a
	ld	e, a
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, hl
	push	hl
	pop	iy
	inc	iy
	add	iy, bc
	ld	a, (iy)
	ld	d, #0x00
	add	a, a
	rl	d
	add	a, a
	rl	d
	add	a, a
	rl	d
	ld	iy, #0x002a
	push	bc
	ld	c, a
	ld	b, d
	add	iy, bc
	pop	bc
	add	hl, bc
	ld	l, (hl)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #0xc6
	ld	l, a
	jr	nc, 00116$
	inc	h
00116$:
	push	bc
	ld	a, e
	push	af
	inc	sp
	push	iy
	pop	de
	call	_BrickPx
	pop	bc
;./tetris.c:348: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	c, 00102$
;./tetris.c:350: }
	inc	sp
	pop	ix
	ret
;./tetris.c:352: static void Hud_Figures(void)
;	---------------------------------
; Function Hud_Figures
; ---------------------------------
_Hud_Figures:
;./tetris.c:354: Num(LEFT_X, 40, g_Score, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Score + 2)
	push	hl
	ld	hl, (_g_Score)
	push	hl
	ld	a, #0x28
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Num
;./tetris.c:355: Num(LEFT_X, 104, (u32)g_Level + 1, 3);
	ld	a, (_g_Level)
	ld	c, a
	ld	b, #0x00
	ld	de, #0x0000
	inc	c
	jr	nz, 00103$
	inc	b
00103$:
	ld	a, #0x03
	push	af
	inc	sp
	push	de
	push	bc
	ld	a, #0x68
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Num
;./tetris.c:356: Num(LEFT_X, 136, g_Lines, 4);
	ld	hl, (_g_Lines)
	ld	bc, #0x0000
	ld	a, #0x04
	push	af
	inc	sp
	push	bc
	push	hl
	ld	a, #0x88
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Num
;./tetris.c:357: }
	ret
;./tetris.c:364: static void Stat_Num(u8 k)
;	---------------------------------
; Function Stat_Num
; ---------------------------------
_Stat_Num:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-5
	add	hl, sp
	ld	sp, hl
	ld	-1 (ix), a
;./tetris.c:367: u16 n = g_Stat[k];
	ld	bc, #_g_Stat+0
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, hl
	add	hl, bc
	ld	a, (hl)
	inc	hl
	ld	h, (hl)
	ld	l, a
;./tetris.c:369: b[0] = (c8)('0' + n / 100);
	push	hl
	ld	de, #0x0064
	call	__divuint
	pop	hl
	ld	a, e
	add	a, #0x30
	ld	-5 (ix), a
;./tetris.c:370: b[1] = (c8)('0' + (n / 10) % 10);
	push	hl
	ld	de, #0x000a
	call	__divuint
	ld	c, e
	ld	b, d
	ld	de, #0x000a
	ld	l, c
	ld	h, b
	call	__moduint
	pop	hl
	ld	a, e
	add	a, #0x30
	ld	-4 (ix), a
;./tetris.c:371: b[2] = (c8)('0' + n % 10);
	ld	de, #0x000a
	call	__moduint
	ld	a, e
	add	a, #0x30
	ld	-3 (ix), a
;./tetris.c:372: b[3] = 0;
	ld	-2 (ix), #0x00
;./tetris.c:373: Text(STAT_NUM_X, (u8)(STAT_Y + k * 9), b, COL_TEXT);
	ld	a, -1 (ix)
	ld	c, a
	add	a, a
	add	a, a
	add	a, a
	add	a, c
	add	a, #0x7c
	ld	h, #0x0f
	push	hl
	inc	sp
	ld	hl, #1
	add	hl, sp
	push	hl
	push	af
	inc	sp
	ld	hl, #0x00ce
	call	_Text
;./tetris.c:374: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:376: static void Stat_Icon(u8 k)
;	---------------------------------
; Function Stat_Icon
; ---------------------------------
_Stat_Icon:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-9
	add	hl, sp
	ld	sp, hl
	ld	c, a
;./tetris.c:378: const u8* s = g_Shape[k][0];
	ld	de, #_g_Shape+0
	ld	l, c
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, de
	ex	(sp), hl
;./tetris.c:379: u8 i, minx = 3, maxx = 0, miny = 3, maxy = 0;
	ld	e, #0x03
	ld	-4 (ix), #0x00
	ld	-7 (ix), #0x03
	ld	-1 (ix), #0x00
;./tetris.c:383: for (i = 0; i < 4; i++)
	ld	-2 (ix), #0x00
00113$:
;./tetris.c:385: u8 x = s[i * 2], y = s[i * 2 + 1];
	ld	l, -2 (ix)
	ld	h, #0x00
	add	hl, hl
	ld	b, l
	ld	d, h
	ld	a, -9 (ix)
	add	a, b
	ld	l, a
	ld	a, -8 (ix)
	adc	a, d
	ld	h, a
	ld	a, (hl)
	ld	-3 (ix), a
	ld	l, b
	ld	h, d
	inc	hl
	ld	a, l
	add	a, -9 (ix)
	ld	l, a
	ld	a, h
	adc	a, -8 (ix)
	ld	h, a
	ld	b, (hl)
;./tetris.c:387: if (x < minx) minx = x;
	ld	a, -3 (ix)
	sub	a, e
	jr	nc, 00102$
	ld	e, -3 (ix)
00102$:
;./tetris.c:388: if (x > maxx) maxx = x;
	ld	a, -4 (ix)
	sub	a, -3 (ix)
	jr	nc, 00104$
	ld	a, -3 (ix)
	ld	-4 (ix), a
00104$:
;./tetris.c:389: if (y < miny) miny = y;
	ld	a, b
	sub	a, -7 (ix)
	jr	nc, 00106$
	ld	-7 (ix), b
00106$:
;./tetris.c:390: if (y > maxy) maxy = y;
	ld	a, -1 (ix)
	sub	a, b
	jr	nc, 00114$
	ld	-1 (ix), b
00114$:
;./tetris.c:383: for (i = 0; i < 4; i++)
	inc	-2 (ix)
	ld	a, -2 (ix)
	sub	a, #0x04
	jr	c, 00113$
;./tetris.c:393: x0 = (u16)(RIGHT_X + (16 - (maxx - minx + 1) * 4) / 2);
	ld	a, -4 (ix)
	ld	-6 (ix), e
	ld	-5 (ix), #0x00
	sub	a, -6 (ix)
	ld	l, a
	sbc	a, a
	ld	h, a
	inc	hl
	add	hl, hl
	add	hl, hl
	ld	a, #0x10
	sub	a, l
	ld	l, a
	sbc	a, a
	sub	a, h
	ld	h, a
	ld	e, l
	ld	d, h
	bit	7, h
	jr	z, 00119$
	ex	de, hl
	inc	de
00119$:
	sra	d
	rr	e
	ld	hl, #0x00b6
	add	hl, de
	ld	-4 (ix), l
	ld	-3 (ix), h
;./tetris.c:394: y0 = (u8)(STAT_Y + k * 9 + (8 - (maxy - miny + 1) * 4) / 2);
	ld	a, c
	ld	e, a
	add	a, a
	add	a, a
	add	a, a
	add	a, e
	add	a, #0x7c
	ld	b, a
	ld	l, -1 (ix)
	ld	h, #0x00
	ld	e, -7 (ix)
	ld	d, #0x00
	cp	a, a
	sbc	hl, de
	inc	hl
	add	hl, hl
	add	hl, hl
	ld	a, #0x08
	sub	a, l
	ld	l, a
	sbc	a, a
	sub	a, h
	ld	h, a
	ld	e, l
	ld	d, h
	bit	7, h
	jr	z, 00120$
	ex	de, hl
	inc	de
00120$:
	ld	a, e
	sra	d
	rr	a
	add	a, b
	ld	-2 (ix), a
;./tetris.c:395: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00115$:
;./tetris.c:397: u16 x = (u16)(x0 + (s[i * 2] - minx) * 4);
	ld	e, -1 (ix)
	ld	d, #0x00
	ex	de, hl
	add	hl, hl
	ex	de, hl
	pop	hl
	push	hl
	add	hl, de
	ld	a, (hl)
	sub	a, -6 (ix)
	ld	l, a
	sbc	a, a
	ld	h, a
	add	hl, hl
	add	hl, hl
	ld	a, -4 (ix)
	ld	b, -3 (ix)
	add	a, l
	ld	l, a
	ld	a, b
	adc	a, h
	ld	h, a
;./tetris.c:398: u8 y = (u8)(y0 + (s[i * 2 + 1] - miny) * 4);
	inc	de
	ld	a, -9 (ix)
	add	a, e
	ld	e, a
	ld	a, -8 (ix)
	adc	a, d
	ld	d, a
	ld	a, (de)
	sub	a, -7 (ix)
	add	a, a
	add	a, a
	ld	b, -2 (ix)
	add	a, b
;./tetris.c:400: Fill(x, y, 4, 4, COL_SHADE);
	ld	e, a
	ld	d, #0x00
	push	hl
	push	bc
	push	de
	ld	a, #0x0c
	push	af
	inc	sp
	ld	bc, #0x0004
	push	bc
	push	bc
	call	_Fill
	pop	de
	pop	bc
	pop	hl
;./tetris.c:401: VDP_CommandLMMV(x, y, 3, 3, g_Color[k + 1], VDP_OP_IMP);
	ld	a, c
	inc	a
	push	af
	rlca
	sbc	a, a
	ld	b, a
	pop	af
	ld	iy, #_g_Color
	push	bc
	ld	c, a
	add	iy, bc
	pop	bc
	ld	b, (iy)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:298: g_VDP_Command.DX = dx; 
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:299: g_VDP_Command.DY = dy; 
	ld	((_g_VDP_Command + 6)), de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:300: g_VDP_Command.NX = nx; 
	ld	hl, #0x0003
	ld	((_g_VDP_Command + 8)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:301: g_VDP_Command.NY = ny; 
	ld	((_g_VDP_Command + 10)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:302: g_VDP_Command.CLR = col; 
	ld	hl, #(_g_VDP_Command + 12)
	ld	(hl), b
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:303: g_VDP_Command.ARG = arg; 
	ld	hl, #_g_VDP_Command + 13
	ld	(hl), #0x00
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:304: g_VDP_Command.CMD = VDP_CMD_LMMV + op;
	ld	hl, #_g_VDP_Command + 14
	ld	(hl), #0x80
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:305: VDP_CommandSetupR36();
	push	bc
	call	_VDP_CommandSetupR36
	pop	bc
;./tetris.c:395: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jp	c, 00115$
;./tetris.c:403: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:405: static void Stat_Draw(void)
;	---------------------------------
; Function Stat_Draw
; ---------------------------------
_Stat_Draw:
;./tetris.c:409: for (k = 0; k < 7; k++)
	ld	c, #0x00
00102$:
;./tetris.c:411: Stat_Icon(k);
	push	bc
	ld	a, c
	call	_Stat_Icon
	pop	bc
;./tetris.c:412: Stat_Num(k);
	push	bc
	ld	a, c
	call	_Stat_Num
	pop	bc
;./tetris.c:409: for (k = 0; k < 7; k++)
	inc	c
	ld	a, c
	sub	a, #0x07
	jr	c, 00102$
;./tetris.c:414: }
	ret
;./tetris.c:416: static void Hud(void)
;	---------------------------------
; Function Hud
; ---------------------------------
_Hud:
;./tetris.c:418: Text(LEFT_X, 28, "PONTOS", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_3
	push	hl
	ld	a, #0x1c
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Text
;./tetris.c:419: Text(LEFT_X, 60, "RECORDE", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_4
	push	hl
	ld	a, #0x3c
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Text
;./tetris.c:420: Num(LEFT_X, 72, g_Hi, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Hi + 2)
	push	hl
	ld	hl, (_g_Hi)
	push	hl
	ld	a, #0x48
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Num
;./tetris.c:421: Text(LEFT_X, 92, "NIVEL", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_5
	push	hl
	ld	a, #0x5c
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Text
;./tetris.c:422: Text(LEFT_X, 124, "LINHAS", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_6
	push	hl
	ld	a, #0x7c
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Text
;./tetris.c:423: Text(RIGHT_X, 28, "PROXIMA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_7
	push	hl
	ld	a, #0x1c
	push	af
	inc	sp
	ld	hl, #0x00b6
	call	_Text
;./tetris.c:424: Text(RIGHT_X, 84, "F1 PAUSA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_8
	push	hl
	ld	a, #0x54
	push	af
	inc	sp
	ld	hl, #0x00b6
	call	_Text
;./tetris.c:425: Text(RIGHT_X, 96, "M MUSICA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_9
	push	hl
	ld	a, #0x60
	push	af
	inc	sp
	ld	hl, #0x00b6
	call	_Text
;./tetris.c:426: Text(RIGHT_X, 108, "ESC SAI", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_10
	push	hl
	ld	a, #0x6c
	push	af
	inc	sp
	ld	hl, #0x00b6
	call	_Text
;./tetris.c:427: Stat_Draw();
	call	_Stat_Draw
;./tetris.c:428: Hud_Figures();
	call	_Hud_Figures
;./tetris.c:429: Preview();
	call	_Preview
;./tetris.c:430: Music_Name();
;./tetris.c:431: }
	jp	_Music_Name
___str_3:
	.ascii "PONTOS"
	.db 0x00
___str_4:
	.ascii "RECORDE"
	.db 0x00
___str_5:
	.ascii "NIVEL"
	.db 0x00
___str_6:
	.ascii "LINHAS"
	.db 0x00
___str_7:
	.ascii "PROXIMA"
	.db 0x00
___str_8:
	.ascii "F1 PAUSA"
	.db 0x00
___str_9:
	.ascii "M MUSICA"
	.db 0x00
___str_10:
	.ascii "ESC SAI"
	.db 0x00
;./tetris.c:433: static u8 NextRand(void)
;	---------------------------------
; Function NextRand
; ---------------------------------
_NextRand:
;./tetris.c:435: u8 p = Math_GetRandom8() % 7;
	call	_Math_GetRandom8
	ld	l, #0x07
	call	__moduchar
;./tetris.c:437: if (p == g_Last)
	ld	a, (_g_Last)
	sub	a, e
	jr	nz, 00102$
;./tetris.c:438: p = Math_GetRandom8() % 7;
	call	_Math_GetRandom8
	ld	l, #0x07
	call	__moduchar
00102$:
;./tetris.c:439: g_Last = p;
	ld	hl, #_g_Last
;./tetris.c:440: return p;
	ld	a,e
	ld	(hl),a
;./tetris.c:441: }
	ret
;./tetris.c:446: static void Spawn(void)
;	---------------------------------
; Function Spawn
; ---------------------------------
_Spawn:
;./tetris.c:448: g_Kind = g_Next;
	ld	a, (_g_Next+0)
	ld	(#_g_Kind), a
;./tetris.c:449: g_Next = NextRand();
	call	_NextRand
	ld	(#_g_Next), a
;./tetris.c:450: if (g_Stat[g_Kind] < 999)
	ld	bc, #_g_Stat+0
	ld	a, (_g_Kind)
	ld	l, a
	ld	h, #0x00
	add	hl, hl
	add	hl, bc
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	dec	hl
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0xe7
	ld	a, d
	sbc	a, #0x03
	jr	nc, 00102$
;./tetris.c:451: g_Stat[g_Kind]++;
	inc	bc
	ld	(hl), c
	inc	hl
	ld	(hl), b
00102$:
;./tetris.c:452: Stat_Num(g_Kind);
	ld	a, (_g_Kind)
	call	_Stat_Num
;./tetris.c:453: g_Rot = 0;
	xor	a, a
	ld	(#_g_Rot), a
;./tetris.c:454: g_PX = 3;
	ld	hl, #_g_PX
	ld	(hl), #0x03
;./tetris.c:455: g_PY = 0;
	xor	a, a
	ld	(#_g_PY), a
;./tetris.c:456: g_Fall = g_Period;
	ld	a, (_g_Period+0)
	ld	(#_g_Fall), a
;./tetris.c:457: Preview();
	call	_Preview
;./tetris.c:458: if (!Fit(g_PX, g_PY, 0))
	xor	a, a
	push	af
	inc	sp
	ld	a, (_g_PY)
	ld	l, a
	ld	a, (_g_PX)
	call	_Fit
	or	a, a
	jr	nz, 00104$
;./tetris.c:460: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;./tetris.c:461: GoOver();
;./tetris.c:462: return;
	jp	_GoOver
00104$:
;./tetris.c:464: g_State = ST_PLAY;
	ld	hl, #_g_State
	ld	(hl), #0x02
;./tetris.c:465: DrawActive(TRUE);
	ld	a, #0x01
;./tetris.c:466: }
	jp	_DrawActive
;./tetris.c:468: static u8 FindLines(void)
;	---------------------------------
; Function FindLines
; ---------------------------------
_FindLines:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
;./tetris.c:472: for (y = 0; y < 20; y++)
	ld	-3 (ix), #0x00
	ld	-2 (ix), #0x00
00109$:
;./tetris.c:474: u8 x, full = TRUE;
	ld	-4 (ix), #0x01
;./tetris.c:476: for (x = 0; x < 10; x++)
	ld	-1 (ix), #0x00
00107$:
;./tetris.c:478: if (!g_Field[y * 10 + x])
	ld	a, -2 (ix)
	ld	c, a
	add	a, a
	add	a, a
	add	a, c
	add	a, a
	ld	c, -1 (ix)
	add	a, c
	add	a, #<(_g_Field)
	ld	l, a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	h, a
	ld	a, (hl)
	or	a, a
	jr	nz, 00108$
;./tetris.c:480: full = FALSE;
	ld	-4 (ix), #0x00
;./tetris.c:481: break;
	jp	00103$
00108$:
;./tetris.c:476: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00107$
00103$:
;./tetris.c:484: if (full)
	ld	a, -4 (ix)
	or	a, a
	jr	z, 00110$
;./tetris.c:485: g_ClearY[n++] = y;
	ld	a, #<(_g_ClearY)
	add	a, -3 (ix)
	ld	l, a
	ld	a, #>(_g_ClearY)
	adc	a, #0x00
	ld	h, a
	inc	-3 (ix)
	ld	a, -2 (ix)
	ld	(hl), a
00110$:
;./tetris.c:472: for (y = 0; y < 20; y++)
	inc	-2 (ix)
	ld	a, -2 (ix)
	sub	a, #0x14
	jr	c, 00109$
;./tetris.c:487: g_ClearN = n;
	ld	a, -3 (ix)
	ld	(#_g_ClearN), a
;./tetris.c:488: return n;
	ld	a, -3 (ix)
;./tetris.c:489: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:491: static void FlashLines(void)
;	---------------------------------
; Function FlashLines
; ---------------------------------
_FlashLines:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
;./tetris.c:495: for (i = 0; i < g_ClearN; i++)
	ld	c, #0x00
00106$:
	ld	a, c
	ld	hl, #_g_ClearN
	sub	a, (hl)
	jr	nc, 00108$
;./tetris.c:497: for (x = 0; x < 10; x++)
	ld	a, #<(_g_ClearY)
	add	a, c
	ld	-2 (ix), a
	ld	a, #>(_g_ClearY)
	adc	a, #0x00
	ld	-1 (ix), a
	ld	b, #0x00
00103$:
;./tetris.c:498: Fill((u16)(WELL_X + (u16)x * 8), (u16)(WELL_Y + (u16)g_ClearY[i] * 8), 8, 8, COL_LIGHT);
	pop	hl
	push	hl
	ld	l, (hl)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #0x0018
	add	hl, de
	ex	de, hl
	ld	l, b
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #0x58
	ld	l, a
	jr	nc, 00144$
	inc	h
00144$:
	push	bc
	ld	a, #0x0b
	push	af
	inc	sp
	ld	bc, #0x0008
	push	bc
	push	bc
	call	_Fill
	pop	bc
;./tetris.c:497: for (x = 0; x < 10; x++)
	inc	b
	ld	a, b
	sub	a, #0x0a
	jr	c, 00103$
;./tetris.c:495: for (i = 0; i < g_ClearN; i++)
	inc	c
	jp	00106$
00108$:
;./tetris.c:500: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:502: static void Collapse(void)
;	---------------------------------
; Function Collapse
; ---------------------------------
_Collapse:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-8
	add	hl, sp
	ld	sp, hl
;./tetris.c:506: while (y >= 0)
	ld	-2 (ix), #0x13
00110$:
	bit	7, -2 (ix)
	jp	nz, 00122$
;./tetris.c:508: u8 x, full = TRUE;
	ld	-4 (ix), #0x01
;./tetris.c:510: for (x = 0; x < 10; x++)
	ld	-1 (ix), #0x00
00113$:
;./tetris.c:512: if (!g_Field[(u8)y * 10 + x])
	ld	a, -2 (ix)
	ld	-3 (ix), a
	ld	c, a
	add	a, a
	add	a, a
	add	a, c
	add	a, a
	ld	-3 (ix), a
	ld	-5 (ix), a
	ld	a, -1 (ix)
	ld	-3 (ix), a
	add	a, -5 (ix)
	ld	-3 (ix), a
	ld	a, #<(_g_Field)
	add	a, -3 (ix)
	ld	-6 (ix), a
	ld	a, #>(_g_Field)
	adc	a, #0x00
	ld	-5 (ix), a
	pop	bc
	pop	hl
	push	hl
	push	bc
	ld	a, (hl)
	or	a, a
	jr	nz, 00114$
;./tetris.c:514: full = FALSE;
	ld	-4 (ix), #0x00
;./tetris.c:515: break;
	jp	00103$
00114$:
;./tetris.c:510: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00113$
00103$:
;./tetris.c:518: if (full)
	ld	a, -4 (ix)
	or	a, a
	jp	z, 00108$
;./tetris.c:522: for (yy = y; yy > 0; yy--)
	ld	a, -2 (ix)
	ld	-8 (ix), a
00118$:
	xor	a, a
	sub	a, -8 (ix)
	jr	nc, 00143$
;./tetris.c:524: for (x = 0; x < 10; x++)
	ld	a, -8 (ix)
	dec	a
	ld	-7 (ix), a
	ld	-1 (ix), #0x00
00115$:
;./tetris.c:525: g_Field[(u8)yy * 10 + x] = g_Field[(u8)(yy - 1) * 10 + x];
	ld	a, -8 (ix)
	ld	c, a
	add	a, a
	add	a, a
	add	a, c
	add	a, a
	ld	c, -1 (ix)
	add	a, c
	add	a, #<(_g_Field)
	ld	-6 (ix), a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	-5 (ix), a
	ld	a, -7 (ix)
	ld	e, a
	add	a, a
	add	a, a
	add	a, e
	add	a, a
	add	a, c
	add	a, #<(_g_Field)
	ld	-4 (ix), a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	-3 (ix), a
	ld	l, -4 (ix)
	ld	h, -3 (ix)
	ld	a, (hl)
	ld	-3 (ix), a
	ld	l, -6 (ix)
	ld	h, -5 (ix)
	ld	a, -3 (ix)
	ld	(hl), a
;./tetris.c:524: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00115$
;./tetris.c:522: for (yy = y; yy > 0; yy--)
	ld	a, -7 (ix)
	ld	-8 (ix), a
	jp	00118$
;./tetris.c:527: for (x = 0; x < 10; x++)
00143$:
	ld	c, #0x00
00120$:
;./tetris.c:528: g_Field[x] = 0;
	ld	l, c
	ld	h, #0x00
	ld	de, #_g_Field
	add	hl, de
	ld	(hl), #0x00
;./tetris.c:527: for (x = 0; x < 10; x++)
	inc	c
	ld	a, c
	sub	a, #0x0a
	jr	c, 00120$
	jp	00110$
00108$:
;./tetris.c:531: y--;
	dec	-2 (ix)
	jp	00110$
00122$:
;./tetris.c:533: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:535: static void AddScore(void)
;	---------------------------------
; Function AddScore
; ---------------------------------
_AddScore:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
;./tetris.c:537: g_Score += (u32)g_Pts[g_ClearN] * (u32)(g_Level + 1);
	ld	bc, #_g_Pts+0
	ld	a, (_g_ClearN+0)
	ld	-2 (ix), a
	ld	-1 (ix), #0x00
	pop	hl
	push	hl
	add	hl, hl
	add	hl, bc
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	hl, #0x0000
	ld	a, (_g_Level+0)
	ld	c, a
	ld	b, #0x00
	inc	bc
	ld	a, b
	rlca
	sbc	a, a
	push	iy
	ld	-4 (ix), a
	ld	-3 (ix), a
	push	bc
	call	__mullong
	pop	af
	pop	af
	ld	c, l
	ld	b, h
	ld	a, e
	ld	hl, #_g_Score
	add	a, (hl)
	ld	(hl), a
	inc	hl
	ld	a, d
	adc	a, (hl)
	ld	(hl), a
	inc	hl
	ld	a, c
	adc	a, (hl)
	ld	(hl), a
	inc	hl
	ld	a, b
	adc	a, (hl)
	ld	(hl), a
;./tetris.c:538: g_Lines = (u16)(g_Lines + g_ClearN);
	ld	hl, (_g_Lines)
	pop	bc
	push	bc
	add	hl, bc
	ld	(_g_Lines), hl
;./tetris.c:539: while ((g_Level < 20) && (g_Lines >= (u16)(g_Level + 1) * 10))
00102$:
	ld	a, (_g_Level+0)
	sub	a, #0x14
	jr	nc, 00104$
	ld	a, (_g_Level)
	ld	b, #0x00
	ld	c, a
	inc	bc
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, bc
	add	hl, hl
	ex	de, hl
	ld	hl, (_g_Lines)
	xor	a, a
	sbc	hl, de
	jr	c, 00104$
;./tetris.c:541: g_Level++;
	ld	hl, #_g_Level
	inc	(hl)
;./tetris.c:542: g_Period = Grav(g_Level);
	ld	a, (_g_Level)
	call	_Grav
	ld	(#_g_Period), a
	jp	00102$
00104$:
;./tetris.c:544: Hud_Figures();
	call	_Hud_Figures
;./tetris.c:545: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:547: static void Piece_Lock(void)
;	---------------------------------
; Function Piece_Lock
; ---------------------------------
_Piece_Lock:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	dec	sp
;./tetris.c:550: const u8* s = g_Shape[g_Kind][g_Rot];
	ld	bc, #_g_Shape+0
	ld	a, (_g_Kind)
	ld	h, #0x00
	ld	l, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ld	a, (_g_Rot+0)
	add	a, a
	add	a, a
	add	a, a
	add	a, l
	ld	c, a
	ld	a, #0x00
	adc	a, h
	ld	b, a
;./tetris.c:552: for (i = 0; i < 4; i++)
	ld	e, #0x00
00109$:
;./tetris.c:554: i8 x = (i8)(g_PX + (i8)s[i * 2]);
	ld	l, e
	ld	h, #0x00
	add	hl, hl
	ex	(sp), hl
	pop	hl
	push	hl
	add	hl, bc
	ld	a, (hl)
	ld	hl, #_g_PX
	add	a, (hl)
	ld	-1 (ix), a
;./tetris.c:555: i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);
	pop	hl
	push	hl
	inc	hl
	add	hl, bc
	ld	a, (hl)
	ld	hl, #_g_PY
	add	a, (hl)
	ld	d, a
;./tetris.c:557: if ((x >= 0) && (x < 10) && (y >= 0) && (y < 20))
	bit	7, -1 (ix)
	jr	nz, 00110$
	ld	a, -1 (ix)
	xor	a, #0x80
	sub	a, #0x8a
	jr	nc, 00110$
	bit	7, d
	jr	nz, 00110$
	ld	a, d
	xor	a, #0x80
	sub	a, #0x94
	jr	nc, 00110$
;./tetris.c:558: g_Field[(u8)y * 10 + (u8)x] = (u8)(g_Kind + 1);
	ld	a, d
	push	de
	ld	e, a
	add	a, a
	add	a, a
	add	a, e
	add	a, a
	pop	de
	ld	d, -1 (ix)
	add	a, d
	add	a, #<(_g_Field)
	ld	l, a
	ld	a, #0x00
	adc	a, #>(_g_Field)
	ld	h, a
	ld	a, (_g_Kind+0)
	inc	a
	ld	(hl), a
00110$:
;./tetris.c:552: for (i = 0; i < 4; i++)
	inc	e
	ld	a, e
	sub	a, #0x04
	jr	c, 00109$
;./tetris.c:560: Sfx_Beep(0x220, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, #0x0220
	call	_Sfx_Beep
;./tetris.c:561: if (FindLines())
	call	_FindLines
	or	a, a
	jr	z, 00108$
;./tetris.c:563: FlashLines();
	call	_FlashLines
;./tetris.c:564: g_ClearT = g_Hz50 ? 15 : 18;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x0f
	jr	nz, 00114$
	ld	a, #0x12
00114$:
	ld	(#_g_ClearT), a
;./tetris.c:565: g_State = ST_CLEAR;
	ld	hl, #_g_State
	ld	(hl), #0x03
;./tetris.c:566: return;
	jp	00111$
00108$:
;./tetris.c:568: Spawn();
	call	_Spawn
00111$:
;./tetris.c:569: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:571: static void MoveX(i8 d)
;	---------------------------------
; Function MoveX
; ---------------------------------
_MoveX:
	ld	c, a
;./tetris.c:573: if (!Fit((i8)(g_PX + d), g_PY, g_Rot))
	ld	a, (_g_PX+0)
	add	a, c
	ld	b, a
	push	bc
	ld	a, (_g_Rot)
	push	af
	inc	sp
	ld	a, (_g_PY)
	ld	l, a
	ld	a, b
	call	_Fit
	pop	bc
	or	a, a
;./tetris.c:574: return;
	ret	z
;./tetris.c:575: DrawActive(FALSE);
	push	bc
	xor	a, a
	call	_DrawActive
	pop	bc
;./tetris.c:576: g_PX = (i8)(g_PX + d);
	ld	hl, #_g_PX
	ld	a, c
	add	a, (hl)
	ld	(hl), a
;./tetris.c:577: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;./tetris.c:578: Sfx_Beep(0x140, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0140
	call	_Sfx_Beep
;./tetris.c:579: }
	ret
;./tetris.c:582: static void Rotate(u8 step)
;	---------------------------------
; Function Rotate
; ---------------------------------
_Rotate:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
;./tetris.c:584: u8 nrot = (u8)((g_Rot + step) & 3);
	ld	hl, #_g_Rot
	add	a, (hl)
	and	a, #0x03
	ld	-1 (ix), a
;./tetris.c:588: test[0] = g_PX;
	ld	a, (_g_PX+0)
	ld	-4 (ix), a
;./tetris.c:589: test[1] = (i8)(g_PX - 1);
	ld	a, (_g_PX+0)
	dec	a
	ld	-3 (ix), a
;./tetris.c:590: test[2] = (i8)(g_PX + 1);
	ld	a, (_g_PX+0)
	inc	a
	ld	-2 (ix), a
;./tetris.c:591: for (i = 0; i < 3; i++)
	ld	e, #0x00
00104$:
;./tetris.c:593: if (Fit(test[i], g_PY, nrot))
	push	de
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	pop	de
	ld	c, l
	ld	b, h
	ld	a, (bc)
	ld	d, a
	push	bc
	push	de
	ld	a, -1 (ix)
	push	af
	inc	sp
	ld	a, (_g_PY)
	ld	l, a
	ld	a, d
	call	_Fit
	pop	de
	pop	bc
	or	a, a
	jr	z, 00105$
;./tetris.c:595: DrawActive(FALSE);
	push	bc
	xor	a, a
	call	_DrawActive
	pop	bc
;./tetris.c:596: g_PX = test[i];
	ld	a, (bc)
	ld	(#_g_PX), a
;./tetris.c:597: g_Rot = nrot;
	ld	a, -1 (ix)
	ld	(#_g_Rot), a
;./tetris.c:598: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;./tetris.c:599: Sfx_Beep(0x0C0, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x00c0
	call	_Sfx_Beep
;./tetris.c:600: return;
	jp	00106$
00105$:
;./tetris.c:591: for (i = 0; i < 3; i++)
	inc	e
	ld	a, e
	sub	a, #0x03
	jr	c, 00104$
00106$:
;./tetris.c:603: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:605: static void Shift(void)
;	---------------------------------
; Function Shift
; ---------------------------------
_Shift:
;./tetris.c:607: if (g_HoldLeft && !g_HoldRight)
	ld	a, (_g_HoldLeft+0)
	or	a, a
	jr	z, 00118$
	ld	a, (_g_HoldRight+0)
	or	a, a
	jr	nz, 00118$
;./tetris.c:609: if (g_EdgeLeft)
	ld	a, (_g_EdgeLeft+0)
	or	a, a
	jr	z, 00105$
;./tetris.c:611: MoveX(-1);
	ld	a, #0xff
	call	_MoveX
;./tetris.c:612: g_Das = g_DasDelay;
	ld	a, (_g_DasDelay+0)
	ld	(#_g_Das), a
	ret
00105$:
;./tetris.c:614: else if (g_Das)
	ld	a, (_g_Das+0)
	or	a, a
	jr	z, 00102$
;./tetris.c:615: g_Das--;
	ld	hl, #_g_Das
	dec	(hl)
	ret
00102$:
;./tetris.c:618: MoveX(-1);
	ld	a, #0xff
	call	_MoveX
;./tetris.c:619: g_Das = g_DasRate;
	ld	a, (_g_DasRate+0)
	ld	(#_g_Das), a
	ret
00118$:
;./tetris.c:622: else if (g_HoldRight && !g_HoldLeft)
	ld	a, (_g_HoldRight+0)
	or	a, a
	jr	z, 00114$
	ld	a, (_g_HoldLeft+0)
	or	a, a
	jr	nz, 00114$
;./tetris.c:624: if (g_EdgeRight)
	ld	a, (_g_EdgeRight+0)
	or	a, a
	jr	z, 00111$
;./tetris.c:626: MoveX(1);
	ld	a, #0x01
	call	_MoveX
;./tetris.c:627: g_Das = g_DasDelay;
	ld	a, (_g_DasDelay+0)
	ld	(#_g_Das), a
	ret
00111$:
;./tetris.c:629: else if (g_Das)
	ld	a, (_g_Das+0)
	or	a, a
	jr	z, 00108$
;./tetris.c:630: g_Das--;
	ld	hl, #_g_Das
	dec	(hl)
	ret
00108$:
;./tetris.c:633: MoveX(1);
	ld	a, #0x01
	call	_MoveX
;./tetris.c:634: g_Das = g_DasRate;
	ld	a, (_g_DasRate+0)
	ld	(#_g_Das), a
	ret
00114$:
;./tetris.c:638: g_Das = 0;
	xor	a, a
	ld	(#_g_Das), a
;./tetris.c:639: }
	ret
;./tetris.c:641: static void Fall(void)
;	---------------------------------
; Function Fall
; ---------------------------------
_Fall:
;./tetris.c:643: u8 fast = g_Period;
	ld	a, (_g_Period)
	ld	c, a
	ld	b, c
;./tetris.c:645: if (fast > 2)
	ld	a, #0x02
	sub	a, c
	jr	nc, 00102$
;./tetris.c:646: fast = 2;
	ld	b, #0x02
00102$:
;./tetris.c:649: if (g_EdgeDown)
	ld	a, (_g_EdgeDown+0)
	or	a, a
	jr	z, 00107$
;./tetris.c:650: g_Fall = 0;
	xor	a, a
	ld	(#_g_Fall), a
	jp	00108$
00107$:
;./tetris.c:651: else if (g_HoldDown && (g_Fall > fast))
	ld	a, (_g_HoldDown+0)
	or	a, a
	jr	z, 00108$
	ld	a, b
	ld	hl, #_g_Fall
	sub	a, (hl)
	jr	nc, 00108$
;./tetris.c:652: g_Fall = fast;
	ld	hl, #_g_Fall
	ld	(hl), b
00108$:
;./tetris.c:653: if (g_Fall)
	ld	a, (_g_Fall+0)
	or	a, a
	jr	z, 00110$
;./tetris.c:654: g_Fall--;
	ld	hl, #_g_Fall
	dec	(hl)
00110$:
;./tetris.c:655: if (g_Fall)
	ld	a, (_g_Fall+0)
	or	a, a
;./tetris.c:656: return;
	ret	nz
;./tetris.c:657: g_Fall = g_Period;
	ld	hl, #_g_Fall
	ld	(hl), c
;./tetris.c:658: if (Fit(g_PX, (i8)(g_PY + 1), g_Rot))
	ld	a, (_g_PY+0)
	inc	a
	ld	iy, #_g_Rot
	ld	h, 0 (iy)
	push	hl
	inc	sp
	ld	l, a
	ld	a, (_g_PX)
	call	_Fit
	or	a, a
	jp	z, _Piece_Lock
;./tetris.c:660: DrawActive(FALSE);
	xor	a, a
	call	_DrawActive
;./tetris.c:661: g_PY++;
	ld	hl, #_g_PY
	inc	(hl)
;./tetris.c:662: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;./tetris.c:663: if (g_HoldDown)
	ld	a, (_g_HoldDown+0)
	or	a, a
	ret	z
;./tetris.c:665: g_Score++;
	ld	iy, #_g_Score
	inc	0 (iy)
	jr	nz, 00184$
	inc	1 (iy)
	jr	nz, 00184$
	inc	2 (iy)
	jr	nz, 00184$
	inc	3 (iy)
00184$:
;./tetris.c:666: Num(LEFT_X, 40, g_Score, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Score + 2)
	push	hl
	ld	hl, (_g_Score)
	push	hl
	ld	a, #0x28
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Num
;./tetris.c:670: Piece_Lock();
;./tetris.c:671: }
	ret
;./tetris.c:673: static void Title_Decor(void)
;	---------------------------------
; Function Title_Decor
; ---------------------------------
_Title_Decor:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
;./tetris.c:684: for (y = 0; y < 4; y++)
	ld	c, #0x00
;./tetris.c:686: for (x = 0; x < 10; x++)
00116$:
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, bc
	add	hl, hl
	ld	a, l
	add	a, #<(_Title_Decor_pile_10000_1079)
	ld	-2 (ix), a
	ld	a, h
	adc	a, #>(_Title_Decor_pile_10000_1079)
	ld	-1 (ix), a
	ld	b, #0x00
00105$:
;./tetris.c:688: if (pile[y][x])
	ld	a, b
	add	a, -2 (ix)
	ld	l, a
	ld	a, #0x00
	adc	a, -1 (ix)
	ld	h, a
	ld	d, (hl)
	ld	a, d
	or	a, a
	jr	z, 00106$
;./tetris.c:689: Brick(x, (u8)(16 + y), pile[y][x]);
	ld	a, c
	add	a, #0x10
	push	bc
	push	de
	inc	sp
	ld	l, a
	ld	a, b
	call	_Brick
	pop	bc
00106$:
;./tetris.c:686: for (x = 0; x < 10; x++)
	inc	b
	ld	a, b
	sub	a, #0x0a
	jr	c, 00105$
;./tetris.c:684: for (y = 0; y < 4; y++)
	inc	c
	ld	a, c
	sub	a, #0x04
	jr	c, 00116$
;./tetris.c:692: }
	ld	sp, ix
	pop	ix
	ret
_Title_Decor_pile_10000_1079:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x02	; 2
	.db #0x02	; 2
	.db #0x05	; 5
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x05	; 5
	.db #0x05	; 5
	.db #0x05	; 5
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x01	; 1
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x04	; 4
;./tetris.c:695: static void Level_Draw(void)
;	---------------------------------
; Function Level_Draw
; ---------------------------------
_Level_Draw:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-8
	add	hl, sp
	ld	sp, hl
;./tetris.c:698: u8 n = (u8)(g_StartLevel + 1);
	ld	a, (_g_StartLevel)
	inc	a
	ld	d, a
;./tetris.c:701: b[i++] = '<';
	ld	-8 (ix), #0x3c
;./tetris.c:702: b[i++] = ' ';
	ld	c, #0x02
	ld	-7 (ix), #0x20
;./tetris.c:703: if (n >= 10)
	ld	a, d
	sub	a, #0x0a
	jr	c, 00102$
;./tetris.c:705: b[i++] = '1';
	ld	c, #0x03
	ld	-6 (ix), #0x31
;./tetris.c:706: n -= 10;
	ld	a, d
	add	a, #0xf6
	ld	d, a
00102$:
;./tetris.c:708: b[i++] = (c8)('0' + n);
	ld	e, c
	inc	c
	push	de
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	pop	de
	ld	a, d
	add	a, #0x30
	ld	(hl), a
;./tetris.c:709: b[i++] = ' ';
	ld	e, c
	inc	c
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	(hl), #0x20
;./tetris.c:710: b[i++] = '>';
	ld	e, c
	inc	c
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	(hl), #0x3e
;./tetris.c:711: b[i] = 0;
	ld	e, c
	ld	d, #0x00
	ld	hl, #0
	add	hl, sp
	add	hl, de
	ld	(hl), #0x00
;./tetris.c:712: Fill(LEFT_X, 104, 48, 8, COL_PAGE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0008
	push	hl
	ld	l, #0x30
	push	hl
	ld	de, #0x0068
	ld	l, #0x0c
	call	_Fill
;./tetris.c:713: Text(LEFT_X, 104, b, COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #1
	add	hl, sp
	push	hl
	ld	a, #0x68
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Text
;./tetris.c:714: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:716: static void GoTitle(void)
;	---------------------------------
; Function GoTitle
; ---------------------------------
_GoTitle:
;./tetris.c:718: Fill(0, 0, 256, 212, COL_PAGE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x00d4
	push	hl
	ld	hl, #0x0100
	push	hl
	ld	de, #0x0000
	ld	h, l
	call	_Fill
;./tetris.c:719: Header();
	call	_Header
;./tetris.c:720: Frame();
	call	_Frame
;./tetris.c:721: Title_Decor();
	call	_Title_Decor
;./tetris.c:722: Text(LEFT_X, 28, "RECORDE", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_11
	push	hl
	ld	a, #0x1c
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Text
;./tetris.c:723: Num(LEFT_X, 40, g_Hi, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Hi + 2)
	push	hl
	ld	hl, (_g_Hi)
	push	hl
	ld	a, #0x28
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Num
;./tetris.c:724: Text(LEFT_X, 60, "ULTIMO", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_12
	push	hl
	ld	a, #0x3c
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Text
;./tetris.c:725: Num(LEFT_X, 72, g_Score, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Score + 2)
	push	hl
	ld	hl, (_g_Score)
	push	hl
	ld	a, #0x48
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Num
;./tetris.c:726: Text(LEFT_X, 92, "NIVEL", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_13
	push	hl
	ld	a, #0x5c
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Text
;./tetris.c:727: Level_Draw();
	call	_Level_Draw
;./tetris.c:728: Text(RIGHT_X, 28, "F1 PAUSA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_14
	push	hl
	ld	a, #0x1c
	push	af
	inc	sp
	ld	hl, #0x00b6
	call	_Text
;./tetris.c:729: Text(RIGHT_X, 44, "M MUSICA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_15
	push	hl
	ld	a, #0x2c
	push	af
	inc	sp
	ld	hl, #0x00b6
	call	_Text
;./tetris.c:730: TextC(WELL_CX, 60, "APERTE", COL_DIM, COL_WELL);
	ld	hl, #0x20e
	push	hl
	ld	hl, #___str_16
	push	hl
	ld	l, #0x3c
	ld	a, #0x80
	call	_TextC
;./tetris.c:731: TextC(WELL_CX, 76, "ESPACO", COL_TEXT, COL_WELL);
	ld	hl, #0x20f
	push	hl
	ld	hl, #___str_17
	push	hl
	ld	l, #0x4c
	ld	a, #0x80
	call	_TextC
;./tetris.c:732: Music_Name();
	call	_Music_Name
;./tetris.c:733: g_Tick = 0;
;./tetris.c:734: g_Paused = 0;
	xor	a, a
	ld	(#_g_Tick), a
	ld	(#_g_Paused), a
;./tetris.c:735: g_State = ST_TITLE;
	xor	a, a
	ld	(#_g_State), a
;./tetris.c:736: Music_Play();
;./tetris.c:737: }
	jp	_Music_Play
___str_11:
	.ascii "RECORDE"
	.db 0x00
___str_12:
	.ascii "ULTIMO"
	.db 0x00
___str_13:
	.ascii "NIVEL"
	.db 0x00
___str_14:
	.ascii "F1 PAUSA"
	.db 0x00
___str_15:
	.ascii "M MUSICA"
	.db 0x00
___str_16:
	.ascii "APERTE"
	.db 0x00
___str_17:
	.ascii "ESPACO"
	.db 0x00
;./tetris.c:739: static void GoPlay(void)
;	---------------------------------
; Function GoPlay
; ---------------------------------
_GoPlay:
;./tetris.c:743: for (i = 0; i < 200; i++)
	ld	bc, #0x0000
00105$:
;./tetris.c:744: g_Field[i] = 0;
	ld	hl, #_g_Field
	add	hl, bc
	ld	(hl), #0x00
;./tetris.c:743: for (i = 0; i < 200; i++)
	inc	bc
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0xc8
	ld	a, d
	sbc	a, #0x00
	jr	c, 00105$
;./tetris.c:745: g_Level = g_StartLevel;
	ld	a, (_g_StartLevel+0)
	ld	(#_g_Level), a
;./tetris.c:746: g_Lines = 0;
	ld	hl, #0x0000
	ld	(_g_Lines), hl
;./tetris.c:747: g_Score = 0;
	xor	a, a
	ld	(_g_Score+0), a
	ld	(_g_Score+1), a
	ld	(_g_Score+2), a
	ld	(_g_Score+3), a
;./tetris.c:748: g_Period = Grav(g_Level);
	ld	a, (_g_Level)
	call	_Grav
	ld	(#_g_Period), a
;./tetris.c:749: for (i = 0; i < 7; i++)
	ld	bc, #_g_Stat+0
	ld	de, #0x0000
00107$:
;./tetris.c:750: g_Stat[i] = 0;
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, bc
	xor	a, a
	ld	(hl), a
	inc	hl
	ld	(hl), a
;./tetris.c:749: for (i = 0; i < 7; i++)
	inc	de
	ld	l, e
	ld	h, d
	ld	a, l
	sub	a, #0x07
	ld	a, h
	sbc	a, #0x00
	jr	c, 00107$
;./tetris.c:751: g_Last = 7;
	ld	hl, #_g_Last
	ld	(hl), #0x07
;./tetris.c:752: g_Paused = 0;
	xor	a, a
	ld	(#_g_Paused), a
;./tetris.c:753: g_Next = NextRand();
	call	_NextRand
	ld	(#_g_Next), a
;./tetris.c:754: Fill(0, 0, 256, 212, COL_PAGE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x00d4
	push	hl
	ld	hl, #0x0100
	push	hl
	ld	de, #0x0000
	ld	h, l
	call	_Fill
;./tetris.c:755: Header();
	call	_Header
;./tetris.c:756: Frame();
	call	_Frame
;./tetris.c:757: g_State = ST_PLAY;
	ld	hl, #_g_State
	ld	(hl), #0x02
;./tetris.c:758: Spawn();
	call	_Spawn
;./tetris.c:759: if (g_State != ST_PLAY)
	ld	a, (_g_State)
	sub	a, #0x02
;./tetris.c:760: return;
	ret	nz
;./tetris.c:761: Hud();
	call	_Hud
;./tetris.c:762: Music_Name();
;./tetris.c:763: }
	jp	_Music_Name
;./tetris.c:765: static void GoOver(void)
;	---------------------------------
; Function GoOver
; ---------------------------------
_GoOver:
;./tetris.c:767: u8 record = (g_Score > g_Hi);
	ld	hl, #_g_Hi
	ld	a, (hl)
	ld	iy, #_g_Score
	sub	a, 0 (iy)
	inc	hl
	ld	a, (hl)
	sbc	a, 1 (iy)
	inc	hl
	ld	a, (hl)
	sbc	a, 2 (iy)
	inc	hl
	ld	a, (hl)
	sbc	a, 3 (iy)
	ld	a, #0x00
	rla
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:70: inline void WaveGame_Fade(u8 sec) { g_PortWaveGame = WAVEGAME_CMD_FADE | (sec & 0b00001111); }
	ld	a, #0x02
	out	(_g_PortWaveGame), a
;./tetris.c:770: g_WaveHold = 0;
;./tetris.c:771: g_Paused = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
	ld	(#_g_Paused), a
;./tetris.c:772: if (record)
	ld	a, c
	or	a, a
	jr	z, 00102$
;./tetris.c:774: g_Hi = g_Score;
	push	bc
	ld	de, #_g_Hi
	ld	hl, #_g_Score
	ld	bc, #4
	ldir
;./tetris.c:775: Num(LEFT_X, 72, g_Hi, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Hi + 2)
	push	hl
	ld	hl, (_g_Hi)
	push	hl
	ld	a, #0x48
	push	af
	inc	sp
	ld	hl, #0x000c
	call	_Num
	pop	bc
00102$:
;./tetris.c:777: Box(WELL_Y + 48, record ? 64 : 36);
	ld	a, c
	or	a, a
	ld	l, #0x40
	jr	nz, 00109$
	ld	l, #0x24
00109$:
	push	bc
	ld	a, #0x48
	call	_Box
;./tetris.c:778: TextC(WELL_CX, WELL_Y + 56, "FIM DE", COL_TEXT, COL_PAGE);
	ld	hl, #0x10f
	push	hl
	ld	hl, #___str_18
	push	hl
	ld	l, #0x50
	ld	a, #0x80
	call	_TextC
;./tetris.c:779: TextC(WELL_CX, WELL_Y + 68, "JOGO", COL_TEXT, COL_PAGE);
	ld	hl, #0x10f
	push	hl
	ld	hl, #___str_19
	push	hl
	ld	l, #0x5c
	ld	a, #0x80
	call	_TextC
	pop	bc
;./tetris.c:780: if (record)
	ld	a, c
	or	a, a
	jr	z, 00104$
;./tetris.c:782: TextC(WELL_CX, WELL_Y + 88, "NOVO", COL_WAVE, COL_PAGE);
	ld	hl, #0x104
	push	hl
	ld	hl, #___str_20
	push	hl
	ld	l, #0x70
	ld	a, #0x80
	call	_TextC
;./tetris.c:783: TextC(WELL_CX, WELL_Y + 100, "RECORDE", COL_WAVE, COL_PAGE);
	ld	hl, #0x104
	push	hl
	ld	hl, #___str_21
	push	hl
	ld	l, #0x7c
	ld	a, #0x80
	call	_TextC
00104$:
;./tetris.c:785: Fill(0, FOOT_Y, 256, 8, COL_PAGE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0008
	push	hl
	ld	hl, #0x0100
	push	hl
	ld	de, #0x00c4
	ld	h, l
	call	_Fill
;./tetris.c:786: TextC(128, FOOT_Y, "ESPACO SEGUE", COL_TEXT, COL_PAGE);
	ld	hl, #0x10f
	push	hl
	ld	hl, #___str_22
	push	hl
	ld	l, #0xc4
	ld	a, #0x80
	call	_TextC
;./tetris.c:787: g_State = ST_OVER;
	ld	hl, #_g_State
	ld	(hl), #0x04
;./tetris.c:788: }
	ret
___str_18:
	.ascii "FIM DE"
	.db 0x00
___str_19:
	.ascii "JOGO"
	.db 0x00
___str_20:
	.ascii "NOVO"
	.db 0x00
___str_21:
	.ascii "RECORDE"
	.db 0x00
___str_22:
	.ascii "ESPACO SEGUE"
	.db 0x00
;./tetris.c:790: static void Input_Read(void)
;	---------------------------------
; Function Input_Read
; ---------------------------------
_Input_Read:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-11
	add	hl, sp
	ld	sp, hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/joystick.h:157: u8 in = ~Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
	cpl
;./tetris.c:793: u8 dir = Joystick_GetDirection(JOY_PORT_1);
	and	a, #0x0f
	ld	c, a
	ld	b, c
;./tetris.c:794: u8 left = Keyboard_IsKeyPressed(KEY_LEFT) || (dir & JOY_INPUT_DIR_LEFT);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x10
	jr	z, 00120$
	ld	a, c
	rrca
	rrca
	and	a,#0x01
	jr	z, 00121$
00120$:
	ld	a, #0x01
00121$:
	ld	-11 (ix), a
;./tetris.c:795: u8 right = Keyboard_IsKeyPressed(KEY_RIGHT) || (dir & JOY_INPUT_DIR_RIGHT);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x80
	jr	z, 00123$
	ld	a, b
	rrca
	rrca
	rrca
	and	a, #0x01
	jr	nz, 00123$
	ld	e, a
	jp	00124$
00123$:
	ld	e, #0x01
00124$:
;./tetris.c:796: u8 down = Keyboard_IsKeyPressed(KEY_DOWN) || (dir & JOY_INPUT_DIR_DOWN);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x40
	jr	z, 00126$
	ld	a, b
	rrca
	and	a, #0x01
	jr	nz, 00126$
	ld	c, a
	jp	00127$
00126$:
	ld	c, #0x01
00127$:
;./tetris.c:797: u8 up = Keyboard_IsKeyPressed(KEY_UP) || (dir & JOY_INPUT_DIR_UP);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x20
	jr	z, 00129$
	ld	a, b
	and	a,#0x01
	jr	z, 00130$
00129$:
	ld	a, #0x01
00130$:
	ld	-10 (ix), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/joystick.h:164: u8 in = Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
;./tetris.c:798: u8 joy = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_A);
	and	a, #0x10
	ld	a, #0x01
	jr	z, 00396$
	xor	a, a
00396$:
	ld	-9 (ix), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/joystick.h:164: u8 in = Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
;./tetris.c:799: u8 joy2 = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_B);
	and	a, #0x20
	ld	a, #0x01
	jr	z, 00398$
	xor	a, a
00398$:
	ld	-8 (ix), a
;./tetris.c:800: u8 graph = Keyboard_IsKeyPressed(KEY_GRAPH);
	ld	l, #0x06
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00400$
	xor	a, a
00400$:
	ld	-7 (ix), a
;./tetris.c:801: u8 space = Keyboard_IsKeyPressed(KEY_SPACE);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x01
	ld	a, #0x01
	jr	z, 00402$
	xor	a, a
00402$:
	ld	-6 (ix), a
;./tetris.c:802: u8 f1 = Keyboard_IsKeyPressed(KEY_F1);
	ld	l, #0x06
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x20
	ld	a, #0x01
	jr	z, 00404$
	xor	a, a
00404$:
	ld	-5 (ix), a
;./tetris.c:803: u8 esc = Keyboard_IsKeyPressed(KEY_ESC);
	ld	l, #0x07
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00406$
	xor	a, a
00406$:
	ld	-4 (ix), a
;./tetris.c:804: u8 m = Keyboard_IsKeyPressed(KEY_M);
	ld	l, #0x04
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00408$
	xor	a, a
00408$:
	ld	-3 (ix), a
;./tetris.c:805: u8 ret = Keyboard_IsKeyPressed(KEY_RETURN);
	ld	l, #0x07
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x80
	ld	a, #0x01
	jr	z, 00410$
	xor	a, a
00410$:
	ld	-2 (ix), a
;./tetris.c:806: u8 k1 = Keyboard_IsKeyPressed(KEY_1);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x02
	ld	a, #0x01
	jr	z, 00412$
	xor	a, a
00412$:
	ld	-1 (ix), a
;./tetris.c:807: u8 k2 = Keyboard_IsKeyPressed(KEY_2);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00414$
	xor	a, a
00414$:
	ld	d, a
;./tetris.c:808: u8 k3 = Keyboard_IsKeyPressed(KEY_3);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x08
	ld	a, #0x01
	jr	z, 00416$
	xor	a, a
00416$:
	ld	b, a
;./tetris.c:810: g_HoldLeft = left;
	ld	a, -11 (ix)
	ld	(#_g_HoldLeft), a
;./tetris.c:811: g_HoldRight = right;
	ld	hl, #_g_HoldRight
	ld	(hl), e
;./tetris.c:812: g_HoldDown = down;
	ld	hl, #_g_HoldDown
	ld	(hl), c
;./tetris.c:813: g_EdgeLeft = left && !pLeft;
	ld	a, -11 (ix)
	or	a, a
	jr	z, 00131$
	ld	a, (_Input_Read_pLeft_10000_1106+0)
	or	a, a
	jr	z, 00132$
00131$:
	xor	a, a
	jp	00133$
00132$:
	ld	a, #0x01
00133$:
	ld	(#_g_EdgeLeft), a
;./tetris.c:814: g_EdgeRight = right && !pRight;
	ld	a, e
	or	a, a
	jr	z, 00134$
	ld	a, (_Input_Read_pRight_10000_1106+0)
	or	a, a
	jr	z, 00135$
00134$:
	xor	a, a
	jp	00136$
00135$:
	ld	a, #0x01
00136$:
	ld	(#_g_EdgeRight), a
;./tetris.c:815: g_EdgeDown = down && !pDown;
	ld	a, c
	or	a, a
	jr	z, 00137$
	ld	a, (_Input_Read_pDown_10000_1106+0)
	or	a, a
	jr	z, 00138$
00137$:
	xor	a, a
	jp	00139$
00138$:
	ld	a, #0x01
00139$:
	ld	(#_g_EdgeDown), a
;./tetris.c:816: g_EdgeRot = (up && !pUp) || (space && !pSpace) || (joy && !pJoy);
	ld	a, -10 (ix)
	or	a, a
	jr	z, 00148$
	ld	a, (_Input_Read_pUp_10000_1106+0)
	or	a, a
	jr	z, 00141$
00148$:
	ld	a, -6 (ix)
	or	a, a
	jr	z, 00145$
	ld	a, (_Input_Read_pSpace_10000_1106+0)
	or	a, a
	jr	z, 00141$
00145$:
	ld	a, -9 (ix)
	or	a, a
	jr	z, 00140$
	ld	a, (_Input_Read_pJoy_10000_1106+0)
	or	a, a
	jr	z, 00141$
00140$:
	xor	a, a
	jp	00142$
00141$:
	ld	a, #0x01
00142$:
	ld	(#_g_EdgeRot), a
;./tetris.c:817: g_EdgeRotL = (graph && !pGraph) || (joy2 && !pJoy2);
	ld	a, -7 (ix)
	or	a, a
	jr	z, 00160$
	ld	a, (_Input_Read_pGraph_10000_1106+0)
	or	a, a
	jr	z, 00156$
00160$:
	ld	a, -8 (ix)
	or	a, a
	jr	z, 00155$
	ld	a, (_Input_Read_pJoy2_10000_1106+0)
	or	a, a
	jr	z, 00156$
00155$:
	xor	a, a
	jp	00157$
00156$:
	ld	a, #0x01
00157$:
	ld	(#_g_EdgeRotL), a
;./tetris.c:818: g_EdgeSpace = space && !pSpace;
	ld	a, -6 (ix)
	or	a, a
	jr	z, 00164$
	ld	a, (_Input_Read_pSpace_10000_1106+0)
	or	a, a
	jr	z, 00165$
00164$:
	xor	a, a
	jp	00166$
00165$:
	ld	a, #0x01
00166$:
	ld	(#_g_EdgeSpace), a
;./tetris.c:819: g_EdgeJoy = joy && !pJoy;
	ld	a, -9 (ix)
	or	a, a
	jr	z, 00167$
	ld	a, (_Input_Read_pJoy_10000_1106+0)
	or	a, a
	jr	z, 00168$
00167$:
	xor	a, a
	jp	00169$
00168$:
	ld	a, #0x01
00169$:
	ld	(#_g_EdgeJoy), a
;./tetris.c:820: g_EdgeF1 = f1 && !pF1;
	ld	a, -5 (ix)
	or	a, a
	jr	z, 00170$
	ld	a, (_Input_Read_pF1_10000_1106+0)
	or	a, a
	jr	z, 00171$
00170$:
	xor	a, a
	jp	00172$
00171$:
	ld	a, #0x01
00172$:
	ld	(#_g_EdgeF1), a
;./tetris.c:821: g_EdgeEsc = esc && !pEsc;
	ld	a, -4 (ix)
	or	a, a
	jr	z, 00173$
	ld	a, (_Input_Read_pEsc_10000_1106+0)
	or	a, a
	jr	z, 00174$
00173$:
	xor	a, a
	jp	00175$
00174$:
	ld	a, #0x01
00175$:
	ld	(#_g_EdgeEsc), a
;./tetris.c:822: g_EdgeM = m && !pM;
	ld	a, -3 (ix)
	or	a, a
	jr	z, 00176$
	ld	a, (_Input_Read_pM_10000_1106+0)
	or	a, a
	jr	z, 00177$
00176$:
	xor	a, a
	jp	00178$
00177$:
	ld	a, #0x01
00178$:
	ld	(#_g_EdgeM), a
;./tetris.c:823: g_EdgeRet = ret && !pRet;
	ld	a, -2 (ix)
	or	a, a
	jr	z, 00179$
	ld	a, (_Input_Read_pRet_10000_1106+0)
	or	a, a
	jr	z, 00180$
00179$:
	xor	a, a
	jp	00181$
00180$:
	ld	a, #0x01
00181$:
	ld	(#_g_EdgeRet), a
;./tetris.c:824: g_Edge1 = k1 && !p1;
	ld	a, -1 (ix)
	or	a, a
	jr	z, 00182$
	ld	a, (_Input_Read_p1_10000_1106+0)
	or	a, a
	jr	z, 00183$
00182$:
	xor	a, a
	jp	00184$
00183$:
	ld	a, #0x01
00184$:
	ld	(#_g_Edge1), a
;./tetris.c:825: g_Edge2 = k2 && !p2;
	ld	a, d
	or	a, a
	jr	z, 00185$
	ld	a, (_Input_Read_p2_10000_1106+0)
	or	a, a
	jr	z, 00186$
00185$:
	xor	a, a
	jp	00187$
00186$:
	ld	a, #0x01
00187$:
	ld	(#_g_Edge2), a
;./tetris.c:826: g_Edge3 = k3 && !p3;
	ld	a, b
	or	a, a
	jr	z, 00188$
	ld	a, (_Input_Read_p3_10000_1106+0)
	or	a, a
	jr	z, 00189$
00188$:
	xor	a, a
	jp	00190$
00189$:
	ld	a, #0x01
00190$:
	ld	(#_g_Edge3), a
;./tetris.c:827: pLeft = left;
	ld	a, -11 (ix)
	ld	(#_Input_Read_pLeft_10000_1106), a
;./tetris.c:828: pRight = right;
	ld	hl, #_Input_Read_pRight_10000_1106
	ld	(hl), e
;./tetris.c:829: pDown = down;
	ld	hl, #_Input_Read_pDown_10000_1106
	ld	(hl), c
;./tetris.c:830: pUp = up;
	ld	a, -10 (ix)
	ld	(#_Input_Read_pUp_10000_1106), a
;./tetris.c:831: pJoy = joy;
	ld	a, -9 (ix)
	ld	(#_Input_Read_pJoy_10000_1106), a
;./tetris.c:832: pJoy2 = joy2;
	ld	a, -8 (ix)
	ld	(#_Input_Read_pJoy2_10000_1106), a
;./tetris.c:833: pGraph = graph;
	ld	a, -7 (ix)
	ld	(#_Input_Read_pGraph_10000_1106), a
;./tetris.c:834: pSpace = space;
	ld	a, -6 (ix)
	ld	(#_Input_Read_pSpace_10000_1106), a
;./tetris.c:835: pF1 = f1;
	ld	a, -5 (ix)
	ld	(#_Input_Read_pF1_10000_1106), a
;./tetris.c:836: pEsc = esc;
	ld	a, -4 (ix)
	ld	(#_Input_Read_pEsc_10000_1106), a
;./tetris.c:837: pM = m;
	ld	a, -3 (ix)
	ld	(#_Input_Read_pM_10000_1106), a
;./tetris.c:838: pRet = ret;
	ld	a, -2 (ix)
	ld	(#_Input_Read_pRet_10000_1106), a
;./tetris.c:839: p1 = k1;
	ld	a, -1 (ix)
	ld	(#_Input_Read_p1_10000_1106), a
;./tetris.c:840: p2 = k2;
	ld	hl, #_Input_Read_p2_10000_1106
	ld	(hl), d
;./tetris.c:841: p3 = k3;
	ld	hl, #_Input_Read_p3_10000_1106
	ld	(hl), b
;./tetris.c:842: }
	ld	sp, ix
	pop	ix
	ret
;./tetris.c:844: static void Play_Keys(void)
;	---------------------------------
; Function Play_Keys
; ---------------------------------
_Play_Keys:
;./tetris.c:846: if (g_EdgeEsc)
	ld	a, (_g_EdgeEsc+0)
	or	a, a
;./tetris.c:848: GoTitle();
;./tetris.c:849: return;
	jp	nz, _GoTitle
;./tetris.c:851: if (g_EdgeF1)
	ld	a, (_g_EdgeF1+0)
	or	a, a
	jr	z, 00114$
;./tetris.c:853: g_Paused = !g_Paused;
	ld	a, (_g_Paused+0)
	sub	a, #0x01
	ld	a, #0x00
	rla
	ld	(#_g_Paused), a
;./tetris.c:854: if (g_Paused)
	ld	a, (_g_Paused+0)
	or	a, a
	jr	z, 00111$
;./tetris.c:856: if (!g_WaveHold)
	ld	a, (_g_WaveHold+0)
	or	a, a
	jr	nz, 00104$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:96: inline void WaveGame_Pause() { g_PortWaveGame = WAVEGAME_CMD_TOGGLE_PAUSE; }
	ld	a, #0xc0
	out	(_g_PortWaveGame), a
;./tetris.c:859: g_WaveHold = 1;
	ld	hl, #_g_WaveHold
	ld	(hl), #0x01
00104$:
;./tetris.c:861: Box(WELL_Y + 64, 28);
	ld	l, #0x1c
	ld	a, #0x58
	call	_Box
;./tetris.c:862: TextC(WELL_CX, WELL_Y + 74, "PAUSA", COL_TEXT, COL_PAGE);
	ld	hl, #0x10f
	push	hl
	ld	hl, #___str_23
	push	hl
	ld	l, #0x62
	ld	a, #0x80
	call	_TextC
	jp	00114$
00111$:
;./tetris.c:866: if (g_WaveHold)
	ld	a, (_g_WaveHold+0)
	or	a, a
	jr	z, 00106$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/device/wavegame.h:96: inline void WaveGame_Pause() { g_PortWaveGame = WAVEGAME_CMD_TOGGLE_PAUSE; }
	ld	a, #0xc0
	out	(_g_PortWaveGame), a
;./tetris.c:869: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
00106$:
;./tetris.c:872: Field_Paint();
	call	_Field_Paint
;./tetris.c:873: if (g_State == ST_CLEAR)
	ld	a, (_g_State)
	sub	a, #0x03
	jr	nz, 00108$
;./tetris.c:874: FlashLines();
	call	_FlashLines
	jp	00114$
00108$:
;./tetris.c:876: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
00114$:
;./tetris.c:879: if (g_Edge1)
	ld	a, (_g_Edge1+0)
	or	a, a
	jr	z, 00124$
;./tetris.c:880: SelectSong(0);
	xor	a, a
	call	_SelectSong
	jp	00125$
00124$:
;./tetris.c:881: else if (g_Edge2)
	ld	a, (_g_Edge2+0)
	or	a, a
	jr	z, 00121$
;./tetris.c:882: SelectSong(1);
	ld	a, #0x01
	call	_SelectSong
	jp	00125$
00121$:
;./tetris.c:883: else if (g_Edge3)
	ld	a, (_g_Edge3+0)
	or	a, a
	jr	z, 00118$
;./tetris.c:884: SelectSong(2);
	ld	a, #0x02
	call	_SelectSong
	jp	00125$
00118$:
;./tetris.c:885: else if (g_EdgeM)
	ld	a, (_g_EdgeM+0)
	or	a, a
	jr	z, 00125$
;./tetris.c:886: SelectSong((u8)((g_Song + 1) % 3));
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	inc	hl
	ld	de, #0x0003
	call	__modsint
	ld	a, e
	call	_SelectSong
00125$:
;./tetris.c:887: if (g_Edge1 || g_Edge2 || g_Edge3 || g_EdgeM)
	ld	a, (_g_Edge1+0)
	or	a, a
	jp	nz, _Music_Name
	ld	a, (_g_Edge2+0)
	or	a, a
	jp	nz, _Music_Name
	ld	a, (_g_Edge3+0)
	or	a, a
	jp	nz, _Music_Name
	ld	a, (_g_EdgeM+0)
	or	a, a
;./tetris.c:888: Music_Name();
	jp	nz, _Music_Name
;./tetris.c:889: }
	ret
___str_23:
	.ascii "PAUSA"
	.db 0x00
;./tetris.c:891: static void Title_Frame(void)
;	---------------------------------
; Function Title_Frame
; ---------------------------------
_Title_Frame:
	dec	sp
;./tetris.c:893: u8 redraw = FALSE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x00
;./tetris.c:895: if (g_Edge1)
	ld	a, (_g_Edge1+0)
	or	a, a
	jr	z, 00102$
;./tetris.c:897: SelectSong(0);
	xor	a, a
	call	_SelectSong
;./tetris.c:898: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00102$:
;./tetris.c:900: if (g_Edge2)
	ld	a, (_g_Edge2+0)
	or	a, a
	jr	z, 00104$
;./tetris.c:902: SelectSong(1);
	ld	a, #0x01
	call	_SelectSong
;./tetris.c:903: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00104$:
;./tetris.c:905: if (g_Edge3)
	ld	a, (_g_Edge3+0)
	or	a, a
	jr	z, 00106$
;./tetris.c:907: SelectSong(2);
	ld	a, #0x02
	call	_SelectSong
;./tetris.c:908: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00106$:
;./tetris.c:910: if (g_EdgeM)
	ld	a, (_g_EdgeM+0)
	or	a, a
	jr	z, 00108$
;./tetris.c:912: SelectSong((u8)((g_Song + 1) % 3));
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	inc	hl
	ld	de, #0x0003
	call	__modsint
	ld	a, e
	call	_SelectSong
;./tetris.c:913: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00108$:
;./tetris.c:915: if (redraw)
	ld	hl, #0
	add	hl, sp
	ld	a, (hl)
	or	a, a
	jr	z, 00110$
;./tetris.c:916: Music_Name();
	call	_Music_Name
00110$:
;./tetris.c:917: if (g_EdgeLeft && g_StartLevel)
	ld	a, (_g_EdgeLeft+0)
	or	a, a
	jr	z, 00115$
	ld	a, (_g_StartLevel+0)
	or	a, a
	jr	z, 00115$
;./tetris.c:919: g_StartLevel--;
	ld	hl, #_g_StartLevel
	dec	(hl)
;./tetris.c:920: Level_Draw();
	call	_Level_Draw
;./tetris.c:921: Sfx_Beep(0x140, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0140
	call	_Sfx_Beep
	jp	00116$
00115$:
;./tetris.c:923: else if (g_EdgeRight && (g_StartLevel < 9))
	ld	a, (_g_EdgeRight+0)
	or	a, a
	jr	z, 00116$
	ld	a, (_g_StartLevel+0)
	sub	a, #0x09
	jr	nc, 00116$
;./tetris.c:925: g_StartLevel++;
	ld	hl, #_g_StartLevel
	inc	(hl)
;./tetris.c:926: Level_Draw();
	call	_Level_Draw
;./tetris.c:927: Sfx_Beep(0x140, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0140
	call	_Sfx_Beep
00116$:
;./tetris.c:930: g_Tick++;
	ld	hl, #_g_Tick
	inc	(hl)
;./tetris.c:931: if (!(g_Tick & 31))
	ld	a, (_g_Tick)
	ld	c, a
	and	a, #0x1f
	jr	nz, 00122$
;./tetris.c:933: if (g_Tick & 32)
	bit	5, c
	jr	z, 00119$
;./tetris.c:934: Fill(WELL_CX - 24, 76, 48, 8, COL_WELL);
	ld	a, #0x02
	push	af
	inc	sp
	ld	hl, #0x0008
	push	hl
	ld	l, #0x30
	push	hl
	ld	de, #0x004c
	ld	l, #0x68
	call	_Fill
	jp	00122$
00119$:
;./tetris.c:936: TextC(WELL_CX, 76, "ESPACO", COL_TEXT, COL_WELL);
	ld	hl, #0x20f
	push	hl
	ld	hl, #___str_24
	push	hl
	ld	l, #0x4c
	ld	a, #0x80
	call	_TextC
00122$:
;./tetris.c:938: if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet)
	ld	a, (_g_EdgeSpace+0)
	or	a, a
	jr	nz, 00123$
	ld	a, (_g_EdgeJoy+0)
	or	a, a
	jr	nz, 00123$
	ld	a, (_g_EdgeRet+0)
	or	a, a
	jr	z, 00127$
00123$:
;./tetris.c:939: GoPlay();
	inc	sp
	jp	_GoPlay
00127$:
;./tetris.c:940: }
	inc	sp
	ret
___str_24:
	.ascii "ESPACO"
	.db 0x00
;./tetris.c:942: static void Play_Frame(void)
;	---------------------------------
; Function Play_Frame
; ---------------------------------
_Play_Frame:
;./tetris.c:944: Play_Keys();
	call	_Play_Keys
;./tetris.c:945: if ((g_State != ST_PLAY) || g_Paused)
	ld	a, (_g_State)
	sub	a, #0x02
	ret	nz
	ld	a, (_g_Paused+0)
	or	a, a
;./tetris.c:946: return;
	ret	nz
;./tetris.c:947: if (g_EdgeRot)
	ld	a, (_g_EdgeRot+0)
	or	a, a
	jr	z, 00107$
;./tetris.c:948: Rotate(1);
	ld	a, #0x01
	call	_Rotate
	jp	00108$
00107$:
;./tetris.c:949: else if (g_EdgeRotL)
	ld	a, (_g_EdgeRotL+0)
	or	a, a
	jr	z, 00108$
;./tetris.c:950: Rotate(3);
	ld	a, #0x03
	call	_Rotate
00108$:
;./tetris.c:951: Shift();
	call	_Shift
;./tetris.c:952: Fall();
;./tetris.c:953: }
	jp	_Fall
;./tetris.c:955: static void Clear_Frame(void)
;	---------------------------------
; Function Clear_Frame
; ---------------------------------
_Clear_Frame:
;./tetris.c:957: Play_Keys();
	call	_Play_Keys
;./tetris.c:958: if ((g_State != ST_CLEAR) || g_Paused)
	ld	a, (_g_State)
	sub	a, #0x03
	ret	nz
	ld	a, (_g_Paused+0)
	or	a, a
;./tetris.c:959: return;
	ret	nz
;./tetris.c:960: if (g_ClearT)
	ld	a, (_g_ClearT+0)
	or	a, a
	jr	z, 00105$
;./tetris.c:962: g_ClearT--;
	ld	hl, #_g_ClearT
	dec	(hl)
;./tetris.c:963: return;
	ret
00105$:
;./tetris.c:965: Collapse();
	call	_Collapse
;./tetris.c:966: AddScore();
	call	_AddScore
;./tetris.c:967: Field_Paint();
	call	_Field_Paint
;./tetris.c:968: Spawn();
;./tetris.c:969: }
	jp	_Spawn
;./tetris.c:971: static void Over_Frame(void)
;	---------------------------------
; Function Over_Frame
; ---------------------------------
_Over_Frame:
;./tetris.c:973: if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
	ld	a, (_g_EdgeSpace+0)
	or	a, a
	jp	nz, _GoTitle
	ld	a, (_g_EdgeJoy+0)
	or	a, a
	jp	nz, _GoTitle
	ld	a, (_g_EdgeRet+0)
	or	a, a
	jp	nz, _GoTitle
	ld	a, (_g_EdgeEsc+0)
	or	a, a
;./tetris.c:974: GoTitle();
	jp	nz, _GoTitle
;./tetris.c:975: }
	ret
;./tetris.c:977: static void Palette(void)
;	---------------------------------
; Function Palette
; ---------------------------------
_Palette:
;./tetris.c:979: VDP_SetPaletteEntry(0, RGB16(0, 0, 0));
	ld	de, #0x0000
	xor	a, a
	call	_VDP_SetPaletteEntry
;./tetris.c:980: VDP_SetPaletteEntry(1, RGB16(0, 0, 2));
	ld	de, #0x0002
	ld	a, #0x01
	call	_VDP_SetPaletteEntry
;./tetris.c:981: VDP_SetPaletteEntry(2, RGB16(0, 0, 1));
	ld	de, #0x0001
	ld	a, #0x02
	call	_VDP_SetPaletteEntry
;./tetris.c:982: VDP_SetPaletteEntry(3, RGB16(5, 5, 6));
	ld	de, #0x0556
	ld	a, #0x03
	call	_VDP_SetPaletteEntry
;./tetris.c:983: VDP_SetPaletteEntry(4, RGB16(1, 6, 7));
	ld	de, #0x0617
	ld	a, #0x04
	call	_VDP_SetPaletteEntry
;./tetris.c:984: VDP_SetPaletteEntry(5, RGB16(7, 7, 0));
	ld	de, #0x0770
	ld	a, #0x05
	call	_VDP_SetPaletteEntry
;./tetris.c:985: VDP_SetPaletteEntry(6, RGB16(5, 0, 6));
	ld	de, #0x0056
	ld	a, #0x06
	call	_VDP_SetPaletteEntry
;./tetris.c:986: VDP_SetPaletteEntry(7, RGB16(0, 6, 1));
	ld	de, #0x0601
	ld	a, #0x07
	call	_VDP_SetPaletteEntry
;./tetris.c:987: VDP_SetPaletteEntry(8, RGB16(7, 0, 0));
	ld	de, #0x0070
	ld	a, #0x08
	call	_VDP_SetPaletteEntry
;./tetris.c:988: VDP_SetPaletteEntry(9, RGB16(1, 2, 7));
	ld	de, #0x0217
	ld	a, #0x09
	call	_VDP_SetPaletteEntry
;./tetris.c:989: VDP_SetPaletteEntry(10, RGB16(7, 3, 0));
	ld	de, #0x0370
	ld	a, #0x0a
	call	_VDP_SetPaletteEntry
;./tetris.c:990: VDP_SetPaletteEntry(11, RGB16(7, 7, 7));
	ld	de, #0x0777
	ld	a, #0x0b
	call	_VDP_SetPaletteEntry
;./tetris.c:991: VDP_SetPaletteEntry(12, RGB16(1, 1, 3));
	ld	de, #0x0113
	ld	a, #0x0c
	call	_VDP_SetPaletteEntry
;./tetris.c:992: VDP_SetPaletteEntry(13, RGB16(6, 6, 2));
	ld	de, #0x0662
	ld	a, #0x0d
	call	_VDP_SetPaletteEntry
;./tetris.c:993: VDP_SetPaletteEntry(14, RGB16(3, 3, 5));
	ld	de, #0x0335
	ld	a, #0x0e
	call	_VDP_SetPaletteEntry
;./tetris.c:994: VDP_SetPaletteEntry(15, RGB16(7, 7, 7));
	ld	de, #0x0777
	ld	a, #0x0f
;./tetris.c:995: }
	jp	_VDP_SetPaletteEntry
;./tetris.c:997: void main(void)
;	---------------------------------
; Function main
; ---------------------------------
_main::
;./tetris.c:999: VDP_SetMode(VDP_MODE_SCREEN5);
	ld	a, #0x06
	call	_VDP_SetMode
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:750: inline void VDP_EnableSprite(u8 enable) { VDP_RegWriteBakMask(8, (u8)~R08_SPD, !enable ? R08_SPD : 0); }
	ld	a, #0x02
	push	af
	inc	sp
	ld	l, #0xfd
	ld	a, #0x08
	call	_VDP_RegWriteBakMask
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:724: inline void VDP_SetColor(u8 color) { VDP_RegWrite(7, color); }
	ld	l, #0x00
	ld	a, #0x07
	call	_VDP_RegWrite
;./tetris.c:1002: VDP_ClearVRAM();
	call	_VDP_ClearVRAM
;./tetris.c:1003: Palette();
	call	_Palette
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:710: inline void VDP_EnableDisplay(bool enable) { VDP_RegWriteBakMask(1, (u8)~R01_BL, enable ? R01_BL : 0); }
	ld	a, #0x40
	push	af
	inc	sp
	ld	l, #0xbf
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
;./tetris.c:1005: Print_SetBitmapFont(g_Font_Carwar);
	ld	hl, #_g_Font_Carwar
	call	_Print_SetBitmapFont
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/bios.h:69: inline void BIOS_SetKeyClick(bool enable) { g_CLIKSW = enable; }
	xor	a, a
	ld	(#_g_CLIKSW), a
;./tetris.c:1007: Psg_Silence();
	call	_Psg_Silence
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/system.h:190: inline u8 Sys_GetBIOSInfo() { return g_BASRVN[0]; }
	ld	a, (#_g_BASRVN + 0)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/system.h:205: inline u8 Sys_GetFrequency() { return Sys_GetBIOSInfo() & 0x80; }
	and	a, #0x80
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/system.h:219: inline bool Sys_Is50Hz() { return Sys_GetFrequency() == SYS_FREQ_50HZ; }
	cp	a, #0x80
	ld	a, #0x01
	jr	z, 00182$
	xor	a, a
00182$:
	ld	(#_g_Hz50), a
;./tetris.c:1009: g_DasDelay = g_Hz50 ? 10 : 12;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x0a
	jr	nz, 00128$
	ld	a, #0x0c
00128$:
	ld	(#_g_DasDelay), a
;./tetris.c:1010: g_DasRate = g_Hz50 ? 2 : 3;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x02
	jr	nz, 00130$
	ld	a, #0x03
00130$:
	ld	(#_g_DasRate), a
;./tetris.c:1013: g_Hi = 0;
	xor	a, a
	ld	(_g_Hi+0), a
	ld	(_g_Hi+1), a
	ld	(_g_Hi+2), a
	ld	(_g_Hi+3), a
;./tetris.c:1014: g_Score = 0;
	xor	a, a
	ld	(_g_Score+0), a
	ld	(_g_Score+1), a
	ld	(_g_Score+2), a
	ld	(_g_Score+3), a
;./tetris.c:1015: g_Level = 0;
	xor	a, a
	ld	(#_g_Level), a
;./tetris.c:1016: g_Lines = 0;
	ld	hl, #0x0000
	ld	(_g_Lines), hl
;./tetris.c:1017: g_Paused = 0;
;./tetris.c:1018: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_Paused), a
	ld	(#_g_WaveHold), a
;./tetris.c:1019: g_Last = 7;
	ld	hl, #_g_Last
	ld	(hl), #0x07
;./tetris.c:1020: g_Song = 0;
;./tetris.c:1021: g_StartLevel = 0;
	xor	a, a
	ld	(#_g_Song), a
	ld	(#_g_StartLevel), a
;./tetris.c:1022: Input_Read();
	call	_Input_Read
;./tetris.c:1023: GoTitle();
	call	_GoTitle
;./tetris.c:1025: while (1)
00111$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/system.h:145: inline void Halt() { __asm__("halt"); }
	halt
;./tetris.c:1028: Input_Read();
	call	_Input_Read
;./tetris.c:1029: Sfx_Tick();
	call	_Sfx_Tick
;./tetris.c:1030: if (g_State == ST_TITLE)
	ld	a, (_g_State+0)
	or	a, a
	jr	nz, 00108$
;./tetris.c:1031: Title_Frame();
	call	_Title_Frame
	jp	00111$
00108$:
;./tetris.c:1032: else if (g_State == ST_PLAY)
	ld	a, (_g_State)
	sub	a, #0x02
	jr	nz, 00105$
;./tetris.c:1033: Play_Frame();
	call	_Play_Frame
	jp	00111$
00105$:
;./tetris.c:1034: else if (g_State == ST_CLEAR)
	ld	a, (_g_State)
	sub	a, #0x03
	jr	nz, 00102$
;./tetris.c:1035: Clear_Frame();
	call	_Clear_Frame
	jp	00111$
00102$:
;./tetris.c:1037: Over_Frame();
	call	_Over_Frame
;./tetris.c:1039: }
	jp	00111$
	.area _CODE
___str_25:
	.ascii "KALINKA"
	.db 0x00
___str_26:
	.ascii "KATYUSHA"
	.db 0x00
___str_27:
	.ascii "KOROBEINIKI"
	.db 0x00
	.area _INITIALIZER
__xinit__g_SongName:
	.dw ___str_25
	.dw ___str_26
	.dw ___str_27
	.area _CABS (ABS)
