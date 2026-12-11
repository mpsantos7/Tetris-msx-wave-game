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
	.globl _PSG_SetMixer
	.globl _PSG_SetTone
	.globl _PSG_GetRegister
	.globl _PSG_Initialize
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
	.globl _BIOS_Exit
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
	.globl _g_Font_MGL_Sample6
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
_io_PPI_Slot	=	0x00a8
_io_PPI_KBRead	=	0x00a9
_io_PPI_KBAccess	=	0x00aa
_io_PPI_Control	=	0x00ab
_io_VDP_Data	=	0x0098
_io_VDP_Reg	=	0x0099
_io_VDP_Addr	=	0x0099
_io_VDP_Stat	=	0x0099
_io_VDP_Pal	=	0x009a
_io_VDP_IReg	=	0x009b
_io_PSG_Reg	=	0x00a0
_io_PSG_Data	=	0x00a1
_io_PSG_Stat	=	0x00a2
_io_PSG_Ext_Reg	=	0x0010
_io_PSG_Ext_Data	=	0x0011
_io_PSG_Ext_Stat	=	0x0012
_io_Printer_Control	=	0x0090
_io_Printer_Data	=	0x0091
_io_RTC_Reg	=	0x00b4
_io_RTC_Data	=	0x00b5
_io_Timer_Low	=	0x00e6
_io_Timer_High	=	0x00e7
_io_WaveGame	=	0x0092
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
_g_MixHi:
	.ds 1
_g_PX:
	.ds 1
_g_PY:
	.ds 1
_g_Lines:
	.ds 2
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
_g_EdgeStop:
	.ds 1
_g_Edge1:
	.ds 1
_g_Edge2:
	.ds 1
_g_Edge3:
	.ds 1
_Input_Read_pLeft_10000_1079:
	.ds 1
_Input_Read_pRight_10000_1079:
	.ds 1
_Input_Read_pDown_10000_1079:
	.ds 1
_Input_Read_pUp_10000_1079:
	.ds 1
_Input_Read_pJoy_10000_1079:
	.ds 1
_Input_Read_pSpace_10000_1079:
	.ds 1
_Input_Read_pF1_10000_1079:
	.ds 1
_Input_Read_pEsc_10000_1079:
	.ds 1
_Input_Read_pM_10000_1079:
	.ds 1
_Input_Read_pRet_10000_1079:
	.ds 1
_Input_Read_pStop_10000_1079:
	.ds 1
_Input_Read_p1_10000_1079:
	.ds 1
_Input_Read_p2_10000_1079:
	.ds 1
_Input_Read_p3_10000_1079:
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:122: static void Fill(u16 x, u16 y, u16 w, u16 h, u8 col)
;	---------------------------------
; Function Fill
; ---------------------------------
_Fill:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:124: VDP_CommandHMMV(x, y, w, h, COLOR_MERGE2(col));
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
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:167: g_VDP_Command.DX = dx; 
	ld	((_g_VDP_Command + 4)), hl
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:168: g_VDP_Command.DY = dy; 
	ld	((_g_VDP_Command + 6)), de
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:169: g_VDP_Command.NX = nx; 
	ld	((_g_VDP_Command + 8)), bc
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:170: g_VDP_Command.NY = ny; 
	ld	hl, #(_g_VDP_Command + 10)
	ld	a, 6 (ix)
	ld	(hl), a
	inc	hl
	ld	a, 7 (ix)
	ld	(hl), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:171: g_VDP_Command.CLR = col; 
	inc	hl
	ld	a, -1 (ix)
	ld	(hl), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:172: g_VDP_Command.ARG = arg; 
	ld	hl, #_g_VDP_Command + 13
	ld	(hl), #0x00
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:173: g_VDP_Command.CMD = VDP_CMD_HMMV;
	ld	hl, #_g_VDP_Command + 14
	ld	(hl), #0xc0
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:174: VDP_CommandSetupR36();
	call	_VDP_CommandSetupR36
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:124: VDP_CommandHMMV(x, y, w, h, COLOR_MERGE2(col));
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:125: }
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
_g_Font_MGL_Sample6:
	.db #0x88	; 136
	.db #0x68	; 104	'h'
	.db #0x00	; 0
	.db #0xbf	; 191
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xc8	; 200
	.db #0xc8	; 200
	.db #0xc0	; 192
	.db #0x80	; 128
	.db #0x94	; 148
	.db #0x94	; 148
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x70	; 112	'p'
	.db #0x60	; 96
	.db #0x60	; 96
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0xf0	; 240
	.db #0x30	; 48	'0'
	.db #0x20	; 32
	.db #0x64	; 100	'd'
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0xc8	; 200
	.db #0x88	; 136
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x88	; 136
	.db #0xc8	; 200
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x88	; 136
	.db #0xa8	; 168
	.db #0x6c	; 108	'l'
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0xc0	; 192
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x48	; 72	'H'
	.db #0x48	; 72	'H'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x48	; 72	'H'
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0x48	; 72	'H'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x78	; 120	'x'
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x78	; 120	'x'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0x84	; 132
	.db #0xfc	; 252
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0x84	; 132
	.db #0xb4	; 180
	.db #0xb4	; 180
	.db #0x84	; 132
	.db #0xfc	; 252
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x84	; 132
	.db #0xb4	; 180
	.db #0xa4	; 164
	.db #0xb4	; 180
	.db #0x84	; 132
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x44	; 68	'D'
	.db #0xd4	; 212
	.db #0xd4	; 212
	.db #0xd4	; 212
	.db #0x44	; 68	'D'
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0xd4	; 212
	.db #0xc8	; 200
	.db #0xd4	; 212
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x42	; 66	'B'
	.db #0x24	; 36
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x24	; 36
	.db #0x42	; 66	'B'
	.db #0x81	; 129
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0xf0	; 240
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x3f	; 63
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0xff	; 255
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x1f	; 31
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xf0	; 240
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x1f	; 31
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xaa	; 170
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x20	; 32
	.db #0x10	; 16
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x24	; 36
	.db #0x24	; 36
	.db #0x48	; 72	'H'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x28	; 40
	.db #0x7c	; 124
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x7c	; 124
	.db #0x28	; 40
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x38	; 56	'8'
	.db #0x50	; 80	'P'
	.db #0x38	; 56	'8'
	.db #0x14	; 20
	.db #0x54	; 84	'T'
	.db #0x38	; 56	'8'
	.db #0x10	; 16
	.db #0x64	; 100	'd'
	.db #0x68	; 104	'h'
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x2c	; 44
	.db #0x4c	; 76	'L'
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x48	; 72	'H'
	.db #0x48	; 72	'H'
	.db #0x30	; 48	'0'
	.db #0x54	; 84	'T'
	.db #0x48	; 72	'H'
	.db #0x34	; 52	'4'
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x28	; 40
	.db #0x10	; 16
	.db #0x28	; 40
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x7c	; 124
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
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
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x4c	; 76	'L'
	.db #0x54	; 84	'T'
	.db #0x64	; 100	'd'
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x30	; 48	'0'
	.db #0x50	; 80	'P'
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x04	; 4
	.db #0x18	; 24
	.db #0x20	; 32
	.db #0x40	; 64
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x04	; 4
	.db #0x18	; 24
	.db #0x04	; 4
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x48	; 72	'H'
	.db #0x7c	; 124
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x40	; 64
	.db #0x78	; 120	'x'
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x40	; 64
	.db #0x78	; 120	'x'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x3c	; 60
	.db #0x04	; 4
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x10	; 16
	.db #0x08	; 8
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x10	; 16
	.db #0x08	; 8
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x04	; 4
	.db #0x34	; 52	'4'
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x7c	; 124
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x78	; 120	'x'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x70	; 112	'p'
	.db #0x48	; 72	'H'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x48	; 72	'H'
	.db #0x70	; 112	'p'
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x70	; 112	'p'
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x70	; 112	'p'
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x4c	; 76	'L'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x7c	; 124
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x48	; 72	'H'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x48	; 72	'H'
	.db #0x50	; 80	'P'
	.db #0x60	; 96
	.db #0x50	; 80	'P'
	.db #0x48	; 72	'H'
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x6c	; 108	'l'
	.db #0x54	; 84	'T'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x64	; 100	'd'
	.db #0x64	; 100	'd'
	.db #0x54	; 84	'T'
	.db #0x4c	; 76	'L'
	.db #0x4c	; 76	'L'
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x78	; 120	'x'
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x54	; 84	'T'
	.db #0x48	; 72	'H'
	.db #0x34	; 52	'4'
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x78	; 120	'x'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x40	; 64
	.db #0x38	; 56	'8'
	.db #0x04	; 4
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x28	; 40
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x28	; 40
	.db #0x10	; 16
	.db #0x28	; 40
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x28	; 40
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x04	; 4
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x40	; 64
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x10	; 16
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x28	; 40
	.db #0x44	; 68	'D'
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
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x04	; 4
	.db #0x3c	; 60
	.db #0x44	; 68	'D'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x78	; 120	'x'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x40	; 64
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x3c	; 60
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x7c	; 124
	.db #0x40	; 64
	.db #0x3c	; 60
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x24	; 36
	.db #0x20	; 32
	.db #0x70	; 112	'p'
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x3c	; 60
	.db #0x04	; 4
	.db #0x78	; 120	'x'
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x78	; 120	'x'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x08	; 8
	.db #0x48	; 72	'H'
	.db #0x30	; 48	'0'
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x24	; 36
	.db #0x28	; 40
	.db #0x30	; 48	'0'
	.db #0x28	; 40
	.db #0x24	; 36
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x68	; 104	'h'
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x54	; 84	'T'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x58	; 88	'X'
	.db #0x64	; 100	'd'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x38	; 56	'8'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x38	; 56	'8'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x78	; 120	'x'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x78	; 120	'x'
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x3c	; 60
	.db #0x04	; 4
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x58	; 88	'X'
	.db #0x64	; 100	'd'
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3c	; 60
	.db #0x40	; 64
	.db #0x38	; 56	'8'
	.db #0x04	; 4
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x78	; 120	'x'
	.db #0x20	; 32
	.db #0x20	; 32
	.db #0x24	; 36
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x4c	; 76	'L'
	.db #0x34	; 52	'4'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x28	; 40
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x54	; 84	'T'
	.db #0x28	; 40
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x28	; 40
	.db #0x10	; 16
	.db #0x28	; 40
	.db #0x44	; 68	'D'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x44	; 68	'D'
	.db #0x3c	; 60
	.db #0x04	; 4
	.db #0x78	; 120	'x'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x18	; 24
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x08	; 8
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x14	; 20
	.db #0x28	; 40
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x42	; 66	'B'
	.db #0x24	; 36
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x24	; 36
	.db #0x42	; 66	'B'
	.db #0x81	; 129
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x30	; 48	'0'
	.db #0x38	; 56	'8'
	.db #0x30	; 48	'0'
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x18	; 24
	.db #0x38	; 56	'8'
	.db #0x18	; 24
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x38	; 56	'8'
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x38	; 56	'8'
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x24	; 36
	.db #0x64	; 100	'd'
	.db #0xfc	; 252
	.db #0x60	; 96
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x24	; 36
	.db #0x64	; 100	'd'
	.db #0xfc	; 252
	.db #0x64	; 100	'd'
	.db #0x24	; 36
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x38	; 56	'8'
	.db #0x7c	; 124
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x7c	; 124
	.db #0x10	; 16
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x10	; 16
	.db #0x7c	; 124
	.db #0x10	; 16
	.db #0x10	; 16
	.db #0x7c	; 124
	.db #0x38	; 56	'8'
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x78	; 120	'x'
	.db #0xfc	; 252
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0x30	; 48	'0'
	.db #0xfc	; 252
	.db #0x78	; 120	'x'
	.db #0x30	; 48	'0'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x18	; 24
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x18	; 24
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0x60	; 96
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x60	; 96
	.db #0x20	; 32
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x42	; 66	'B'
	.db #0x24	; 36
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x24	; 36
	.db #0x42	; 66	'B'
	.db #0x81	; 129
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x28	; 40
	.db #0x6c	; 108	'l'
	.db #0x6c	; 108	'l'
	.db #0x28	; 40
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0x38	; 56	'8'
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x38	; 56	'8'
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x81	; 129
	.db #0x42	; 66	'B'
	.db #0x24	; 36
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x24	; 36
	.db #0x42	; 66	'B'
	.db #0x81	; 129
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0xef	; 239
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0xef	; 239
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0xe8	; 232
	.db #0x08	; 8
	.db #0xe8	; 232
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x50	; 80	'P'
	.db #0x50	; 80	'P'
	.db #0x5f	; 95
	.db #0x40	; 64
	.db #0x5f	; 95
	.db #0x50	; 80	'P'
	.db #0x50	; 80	'P'
	.db #0x50	; 80	'P'
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0xef	; 239
	.db #0x00	; 0
	.db #0xef	; 239
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x3f	; 63
	.db #0x20	; 32
	.db #0x2f	; 47
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xf8	; 248
	.db #0x08	; 8
	.db #0xe8	; 232
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0x2f	; 47
	.db #0x20	; 32
	.db #0x3f	; 63
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x28	; 40
	.db #0x28	; 40
	.db #0xe8	; 232
	.db #0x08	; 8
	.db #0xf8	; 248
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x22	; 34
	.db #0x88	; 136
	.db #0x22	; 34
	.db #0x88	; 136
	.db #0x22	; 34
	.db #0x88	; 136
	.db #0x22	; 34
	.db #0x88	; 136
	.db #0xaa	; 170
	.db #0x55	; 85	'U'
	.db #0xaa	; 170
	.db #0x55	; 85	'U'
	.db #0xaa	; 170
	.db #0x55	; 85	'U'
	.db #0xaa	; 170
	.db #0x55	; 85	'U'
	.db #0xee	; 238
	.db #0xbb	; 187
	.db #0xee	; 238
	.db #0xbb	; 187
	.db #0xee	; 238
	.db #0xbb	; 187
	.db #0xee	; 238
	.db #0xbb	; 187
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x00	; 0
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x7c	; 124
	.db #0x81	; 129
	.db #0x42	; 66	'B'
	.db #0x24	; 36
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x24	; 36
	.db #0x42	; 66	'B'
	.db #0x81	; 129
	.db #0x81	; 129
	.db #0x42	; 66	'B'
	.db #0x24	; 36
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x24	; 36
	.db #0x42	; 66	'B'
	.db #0x81	; 129
	.db #0x04	; 4
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x14	; 20
	.db #0x24	; 36
	.db #0x24	; 36
	.db #0x44	; 68	'D'
	.db #0x87	; 135
	.db #0x87	; 135
	.db #0x44	; 68	'D'
	.db #0x24	; 36
	.db #0x24	; 36
	.db #0x14	; 20
	.db #0x0c	; 12
	.db #0x0c	; 12
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xff	; 255
	.db #0xff	; 255
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x80	; 128
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x70	; 112	'p'
	.db #0xd8	; 216
	.db #0x88	; 136
	.db #0xd8	; 216
	.db #0x50	; 80	'P'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x70	; 112	'p'
	.db #0xd8	; 216
	.db #0x88	; 136
	.db #0x98	; 152
	.db #0x70	; 112	'p'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x70	; 112	'p'
	.db #0xd8	; 216
	.db #0x08	; 8
	.db #0xd8	; 216
	.db #0x70	; 112	'p'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x70	; 112	'p'
	.db #0x98	; 152
	.db #0x88	; 136
	.db #0xd8	; 216
	.db #0x70	; 112	'p'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x50	; 80	'P'
	.db #0xd8	; 216
	.db #0x88	; 136
	.db #0xd8	; 216
	.db #0x70	; 112	'p'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x70	; 112	'p'
	.db #0xc8	; 200
	.db #0x88	; 136
	.db #0xd8	; 216
	.db #0x70	; 112	'p'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x70	; 112	'p'
	.db #0xd8	; 216
	.db #0x80	; 128
	.db #0xd8	; 216
	.db #0x70	; 112	'p'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x70	; 112	'p'
	.db #0xd8	; 216
	.db #0x88	; 136
	.db #0xc8	; 200
	.db #0x70	; 112	'p'
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xd8	; 216
	.db #0xd8	; 216
	.db #0xd8	; 216
	.db #0xd8	; 216
	.db #0xd8	; 216
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xf8	; 248
	.db #0xf8	; 248
	.db #0xf8	; 248
	.db #0xf8	; 248
	.db #0xf8	; 248
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x88	; 136
	.db #0xc8	; 200
	.db #0xe8	; 232
	.db #0xc8	; 200
	.db #0x88	; 136
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x88	; 136
	.db #0x98	; 152
	.db #0xb8	; 184
	.db #0x98	; 152
	.db #0x88	; 136
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x90	; 144
	.db #0xd8	; 216
	.db #0xfc	; 252
	.db #0xd8	; 216
	.db #0x90	; 144
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x24	; 36
	.db #0x6c	; 108	'l'
	.db #0xfc	; 252
	.db #0x6c	; 108	'l'
	.db #0x24	; 36
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x7c	; 124
	.db #0x88	; 136
	.db #0x00	; 0
	.db #0x44	; 68	'D'
	.db #0xf8	; 248
	.db #0x40	; 64
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x4c	; 76	'L'
	.db #0xa0	; 160
	.db #0x20	; 32
	.db #0x28	; 40
	.db #0x9c	; 156
	.db #0x08	; 8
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:127: static void Text(u16 x, u8 y, const c8* s, u8 fg)
;	---------------------------------
; Function Text
; ---------------------------------
_Text:
	push	ix
	ld	ix,	#0
	add	ix, sp
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:129: Print_SetColor(fg, COL_PAGE);
	push	hl
	ld	l, #0x01
	ld	a, 7 (ix)
	call	_Print_SetColor
	pop	hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:130: Print_SetPosition(x, y);
	ld	c, 4 (ix)
;C:\Users\mpsantos\Desktop\msxgl\engine/src/print.h:301: PRINT_DATA.CursorX = x;
	ld	((_g_PrintData + 5)), hl
;C:\Users\mpsantos\Desktop\msxgl\engine/src/print.h:302: PRINT_DATA.CursorY = y;
	ld	hl, #(_g_PrintData + 7)
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:131: Print_DrawText(s);
	ld	l, 5 (ix)
	ld	h, 6 (ix)
	call	_Print_DrawText
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:132: }
	pop	ix
	pop	hl
	pop	af
	pop	af
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:134: static void Num(u16 x, u8 y, u32 v, u8 cols)
;	---------------------------------
; Function Num
; ---------------------------------
_Num:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	c, l
	ld	b, h
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:136: Fill(x, y, (u16)cols * 6, 8, COL_PAGE);
	ld	e, 9 (ix)
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, de
	add	hl, hl
	ld	e, 4 (ix)
	ld	d, #0x00
	push	bc
	ld	a, #0x01
	push	af
	inc	sp
	ld	iy, #0x0008
	push	iy
	push	hl
	ld	l, c
	ld	h, b
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:137: Print_SetColor(COL_TEXT, COL_PAGE);
	ld	l, #0x01
	ld	a, #0x0f
	call	_Print_SetColor
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:138: Print_SetPosition(x, y);
	ld	e, 4 (ix)
;C:\Users\mpsantos\Desktop\msxgl\engine/src/print.h:301: PRINT_DATA.CursorX = x;
	ld	((_g_PrintData + 5)), bc
;C:\Users\mpsantos\Desktop\msxgl\engine/src/print.h:302: PRINT_DATA.CursorY = y;
	ld	hl, #(_g_PrintData + 7)
	ld	(hl), e
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:139: Print_DrawInt((i32)v);
	ld	e, 5 (ix)
	ld	d, 6 (ix)
	ld	l, 7 (ix)
	ld	h, 8 (ix)
	call	_Print_DrawInt
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:140: }
	pop	ix
	pop	hl
	pop	af
	pop	af
	pop	af
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:142: static void BrickPx(u16 x, u16 y, u8 id)
;	---------------------------------
; Function BrickPx
; ---------------------------------
_BrickPx:
	push	ix
	ld	ix,	#0
	add	ix, sp
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:144: Fill(x, y, 8, 8, COL_SHADE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:145: Fill(x, y, 6, 6, g_Color[id]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:146: Fill(x, y, 6, 1, COL_LIGHT);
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
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:298: g_VDP_Command.DX = dx; 
	ld	((_g_VDP_Command + 4)), hl
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:299: g_VDP_Command.DY = dy; 
	ld	((_g_VDP_Command + 6)), de
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:300: g_VDP_Command.NX = nx; 
	ld	hl, #0x0001
	ld	((_g_VDP_Command + 8)), hl
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:301: g_VDP_Command.NY = ny; 
	ld	l, #0x06
	ld	((_g_VDP_Command + 10)), hl
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:302: g_VDP_Command.CLR = col; 
	ld	hl, #_g_VDP_Command + 12
	ld	(hl), #0x0b
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:303: g_VDP_Command.ARG = arg; 
	ld	hl, #_g_VDP_Command + 13
	ld	(hl), #0x00
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:304: g_VDP_Command.CMD = VDP_CMD_LMMV + op;
	ld	hl, #_g_VDP_Command + 14
	ld	(hl), #0x80
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp_inl.h:305: VDP_CommandSetupR36();
	call	_VDP_CommandSetupR36
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:147: VDP_CommandLMMV(x, y, 1, 6, COL_LIGHT, VDP_OP_IMP);
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:148: }
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:150: static void Brick(u8 cx, u8 cy, u8 id)
;	---------------------------------
; Function Brick
; ---------------------------------
_Brick:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:152: BrickPx((u16)(WELL_X + (u16)cx * 8), (u16)(WELL_Y + (u16)cy * 8), id);
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #0x0010
	add	hl, de
	ex	de, hl
	ld	l, c
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	bc, #0x0010
	add	hl, bc
	ld	a, 4 (ix)
	push	af
	inc	sp
	call	_BrickPx
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:153: }
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:155: static void EraseCell(u8 cx, u8 cy)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:157: u8 id = g_Field[(u8)(cy * 10 + cx)];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:159: if (id)
	ld	a, -4 (ix)
	or	a, a
	jr	z, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:160: Brick(cx, cy, id);
	ld	a, -3 (ix)
	push	af
	inc	sp
	ld	l, -2 (ix)
	ld	a, -1 (ix)
	call	_Brick
	jp	00104$
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:162: Fill((u16)(WELL_X + (u16)cx * 8), (u16)(WELL_Y + (u16)cy * 8), 8, 8, COL_WELL);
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
	ld	de, #0x0010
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
	ld	de, #0x0010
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:163: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:165: static void Frame(void)
;	---------------------------------
; Function Frame
; ---------------------------------
_Frame:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:167: Fill(WELL_X - 4, WELL_Y - 4, 88, 168, COL_FRAME);
	ld	a, #0x03
	push	af
	inc	sp
	ld	hl, #0x00a8
	push	hl
	ld	l, #0x58
	push	hl
	ld	de, #0x000c
	ld	l, #0x0c
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:168: Fill(WELL_X - 2, WELL_Y - 2, 84, 164, COL_WELL);
	ld	a, #0x02
	push	af
	inc	sp
	ld	hl, #0x00a4
	push	hl
	ld	l, #0x54
	push	hl
	ld	de, #0x000e
	ld	l, #0x0e
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:169: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:171: static void Field_Paint(void)
;	---------------------------------
; Function Field_Paint
; ---------------------------------
_Field_Paint:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:175: Fill(WELL_X, WELL_Y, 80, 160, COL_WELL);
	ld	a, #0x02
	push	af
	inc	sp
	ld	hl, #0x00a0
	push	hl
	ld	l, #0x50
	push	hl
	ld	de, #0x0010
	ld	l, #0x10
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:176: for (y = 0; y < 20; y++)
	ld	c, #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:178: for (x = 0; x < 10; x++)
00116$:
	ld	b, #0x00
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:180: u8 id = g_Field[y * 10 + x];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:181: if (id)
	or	a, a
	jr	z, 00106$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:182: Brick(x, y, id);
	push	bc
	push	de
	inc	sp
	ld	l, c
	ld	a, b
	call	_Brick
	pop	bc
00106$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:178: for (x = 0; x < 10; x++)
	inc	b
	ld	a, b
	sub	a, #0x0a
	jr	c, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:176: for (y = 0; y < 20; y++)
	inc	c
	ld	a, c
	sub	a, #0x14
	jr	c, 00116$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:185: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:187: static void Help_Play(void)
;	---------------------------------
; Function Help_Play
; ---------------------------------
_Help_Play:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:189: Fill(0, 188, 256, 24, COL_PAGE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0018
	push	hl
	ld	hl, #0x0100
	push	hl
	ld	de, #0x00bc
	ld	h, l
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:190: Text(8, 188, "SETAS MOVE   CIMA GIRA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_0
	push	hl
	ld	a, #0xbc
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:191: Text(8, 200, "F1 PAUSA  M MUSICA  ESC SAI", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_1
	push	hl
	ld	a, #0xc8
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:192: }
	ret
___str_0:
	.ascii "SETAS MOVE   CIMA GIRA"
	.db 0x00
___str_1:
	.ascii "F1 PAUSA  M MUSICA  ESC SAI"
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:194: static void Psg_Silence(void)
;	---------------------------------
; Function Psg_Silence
; ---------------------------------
_Psg_Silence:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:196: g_MixHi = PSG_GetRegister(7) & 0xC0;
	ld	a, #0x07
	call	_PSG_GetRegister
	and	a, #0xc0
	ld	(#_g_MixHi), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:197: PSG_SetMixer(g_MixHi | 0x3F);
	ld	a, (_g_MixHi)
	or	a, #0x3f
	call	_PSG_SetMixer
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:198: PSG_SetVolume(0, 0);
	xor	a, a
	ld	l, a
	call	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:199: PSG_SetVolume(1, 0);
	ld	l, #0x00
	ld	a, #0x01
	call	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:200: PSG_SetVolume(2, 0);
	ld	l, #0x00
	ld	a, #0x02
	call	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:201: g_SfxT = 0;
	xor	a, a
	ld	(#_g_SfxT), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:202: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:204: static void Sfx_Beep(u16 period, u8 time)
;	---------------------------------
; Function Sfx_Beep
; ---------------------------------
_Sfx_Beep:
	ex	de, hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:206: PSG_SetMixer(g_MixHi | 0x3E);
	ld	a, (_g_MixHi)
	or	a, #0x3e
	push	de
	call	_PSG_SetMixer
	pop	de
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:207: PSG_SetTone(0, period);
	xor	a, a
	call	_PSG_SetTone
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:208: PSG_SetVolume(0, 12);
	ld	l, #0x0c
	xor	a, a
	call	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:209: g_SfxT = time;
	ld	iy, #2
	add	iy, sp
	ld	a, 0 (iy)
	ld	(#_g_SfxT), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:210: }
	pop	hl
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:212: static void Sfx_Tick(void)
;	---------------------------------
; Function Sfx_Tick
; ---------------------------------
_Sfx_Tick:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:214: if (!g_SfxT)
	ld	a, (_g_SfxT+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:215: return;
	ret	z
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:216: g_SfxT--;
	ld	hl, #_g_SfxT
	dec	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:217: if (!g_SfxT)
	ld	a, (_g_SfxT+0)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:219: PSG_SetVolume(0, 0);
	or	a,a
	jr	nz, 00104$
	ld	l, a
	call	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:220: PSG_SetMixer(g_MixHi | 0x3F);
	ld	a, (_g_MixHi)
	or	a, #0x3f
	jp	_PSG_SetMixer
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:223: PSG_SetVolume(0, (g_SfxT > 12) ? 12 : g_SfxT);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:224: }
	jp	_PSG_SetVolume
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:226: static void Music_Play(void)
;	---------------------------------
; Function Music_Play
; ---------------------------------
_Music_Play:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:228: WaveGame_PlayLoop((u8)(g_Song + 1));
	ld	a, (_g_Song)
	inc	a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/device/wavegame.h:84: inline void WaveGame_PlayLoop(u8 song) { io_WaveGame = WAVEGAME_CMD_PLAY_LOOP | (song & 0b00111111); }
	and	a, #0x3f
	or	a, #0x80
	out	(_io_WaveGame), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:229: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:230: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:232: static void Music_Name(void)
;	---------------------------------
; Function Music_Name
; ---------------------------------
_Music_Name:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:234: Fill(PANEL_X, 170, 120, 8, COL_PAGE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0008
	push	hl
	ld	l, #0x78
	push	hl
	ld	de, #0x00aa
	ld	l, #0x70
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:235: Text(PANEL_X, 170, g_SongName[g_Song], COL_TEXT);
	ld	bc, #_g_SongName+0
	ld	a, (_g_Song)
	ld	l, a
	ld	h, #0x00
	add	hl, hl
	add	hl, bc
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	ld	a, #0x0f
	push	af
	inc	sp
	push	bc
	ld	a, #0xaa
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:236: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:238: static void Songs_Draw(u16 x, u8 y)
;	---------------------------------
; Function Songs_Draw
; ---------------------------------
_Songs_Draw:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
	ld	-3 (ix), l
	ld	-2 (ix), h
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:242: for (i = 0; i < 3; i++)
	ld	-1 (ix), #0x00
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:244: Fill(x, (u8)(y + i * 12), 132, 8, COL_PAGE);
	ld	a, -1 (ix)
	ld	c, a
	add	a, a
	add	a, c
	add	a, a
	add	a, a
	ld	c, 4 (ix)
	add	a, c
	ld	-4 (ix), a
	ld	e, a
	ld	d, #0x00
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0008
	push	hl
	ld	l, #0x84
	push	hl
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:245: Text(x, (u8)(y + i * 12), (i == g_Song) ? ">" : " ", COL_TEXT);
	ld	a, -1 (ix)
	ld	hl, #_g_Song
	sub	a, (hl)
	jr	nz, 00106$
	ld	bc, #___str_2
	jp	00107$
00106$:
	ld	bc, #___str_3
00107$:
	ld	a, #0x0f
	push	af
	inc	sp
	push	bc
	ld	a, -4 (ix)
	push	af
	inc	sp
	ld	l, -3 (ix)
	ld	h, -2 (ix)
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:246: Text((u16)(x + 12), (u8)(y + i * 12), g_SongName[i], (i == g_Song) ? COL_TEXT : COL_DIM);
	ld	a, -1 (ix)
	ld	hl, #_g_Song
	sub	a, (hl)
	jr	nz, 00108$
	ld	b, #0x0f
	jp	00109$
00108$:
	ld	b, #0x0e
00109$:
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, hl
	ld	de, #_g_SongName
	add	hl, de
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	a, -3 (ix)
	ld	h, -2 (ix)
	add	a, #0x0c
	ld	l, a
	jr	nc, 00139$
	inc	h
00139$:
	push	bc
	inc	sp
	push	de
	ld	a, -4 (ix)
	push	af
	inc	sp
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:242: for (i = 0; i < 3; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x03
	jp	c, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:248: }
	ld	sp, ix
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
___str_2:
	.ascii ">"
	.db 0x00
___str_3:
	.ascii " "
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:250: static void SelectSong(u8 n)
;	---------------------------------
; Function SelectSong
; ---------------------------------
_SelectSong:
	ld	(#_g_Song), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:253: Music_Play();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:254: }
	jp	_Music_Play
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:256: static u8 Grav(u8 level)
;	---------------------------------
; Function Grav
; ---------------------------------
_Grav:
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:258: u8 f = g_Grav60[level];
	ld	hl, #_g_Grav60
	ld	b, #0x00
	add	hl, bc
	ld	e, (hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:260: if (g_Hz50)
	ld	a, (_g_Hz50+0)
	or	a, a
	jr	z, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:262: f = (u8)(((u16)f * 5) / 6);
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, hl
	add	hl, de
	ld	de, #0x0006
	call	__divuint
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:263: if (!f)
	ld	a, e
	or	a, a
	jr	nz, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:264: f = 1;
	ld	e, #0x01
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:266: return f;
	ld	a, e
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:267: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:269: static u8 Fit(i8 px, i8 py, u8 rot)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:272: const u8* s = g_Shape[g_Kind][rot];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:274: for (i = 0; i < 4; i++)
	ld	c, #0x00
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:276: i8 x = (i8)(px + (i8)s[i * 2]);
	ld	l, c
	ld	h, #0x00
	add	hl, hl
	push	hl
	pop	iy
	add	iy, de
	ld	a, (iy)
	add	a, -1 (ix)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:277: i8 y = (i8)(py + (i8)s[i * 2 + 1]);
	inc	hl
	ld	b, a
	add	hl, de
	ld	a, (hl)
	add	a, -2 (ix)
	ld	l, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:279: if ((x < 0) || (x >= 10) || (y >= 20))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:280: return FALSE;
	xor	a, a
	jp	00111$
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:281: if ((y >= 0) && g_Field[(u8)y * 10 + (u8)x])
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:282: return FALSE;
	xor	a, a
	jp	00111$
00110$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:274: for (i = 0; i < 4; i++)
	inc	c
	ld	a, c
	sub	a, #0x04
	jr	c, 00109$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:284: return TRUE;
	ld	a, #0x01
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:285: }
	ld	sp, ix
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:287: static void DrawActive(u8 show)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:290: const u8* s = g_Shape[g_Kind][g_Rot];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:292: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:294: i8 x = (i8)(g_PX + (i8)s[i * 2]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:295: i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);
	inc	bc
	ld	h, b
	ld	l, c
	add	hl, de
	ld	a, (hl)
	ld	hl, #_g_PY
	add	a, (hl)
	ld	l, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:297: if ((x < 0) || (x >= 10) || (y < 0) || (y >= 20))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:300: Brick((u8)x, (u8)y, (u8)(g_Kind + 1));
	ld	c, -3 (ix)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:299: if (show)
	ld	a, -2 (ix)
	or	a, a
	jr	z, 00107$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:300: Brick((u8)x, (u8)y, (u8)(g_Kind + 1));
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:302: EraseCell((u8)x, (u8)y);
	push	de
	ld	a, c
	call	_EraseCell
	pop	de
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:292: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	c, 00111$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:304: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:306: static void Preview(void)
;	---------------------------------
; Function Preview
; ---------------------------------
_Preview:
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:309: const u8* s = g_Shape[g_Next][0];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:311: Fill(PANEL_X, 122, 32, 32, COL_PAGE);
	push	hl
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0020
	push	hl
	push	hl
	ld	de, #0x007a
	ld	l, #0x70
	call	_Fill
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:312: for (i = 0; i < 4; i++)
	ld	-1 (ix), #0x00
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:313: BrickPx((u16)(PANEL_X + (u16)s[i * 2] * 8), (u16)(122 + s[i * 2 + 1] * 8), (u8)(g_Next + 1));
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
	ld	iy, #0x007a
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
	add	a, #0x70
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:312: for (i = 0; i < 4; i++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x04
	jr	c, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:314: }
	inc	sp
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:316: static void Hud_Figures(void)
;	---------------------------------
; Function Hud_Figures
; ---------------------------------
_Hud_Figures:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:318: Num(PANEL_X, 42, g_Score, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Score + 2)
	push	hl
	ld	hl, (_g_Score)
	push	hl
	ld	a, #0x2a
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Num
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:319: Num(PANEL_X, 66, (u32)g_Level + 1, 3);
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
	ld	a, #0x42
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Num
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:320: Num(PANEL_X, 90, g_Lines, 4);
	ld	hl, (_g_Lines)
	ld	bc, #0x0000
	ld	a, #0x04
	push	af
	inc	sp
	push	bc
	push	hl
	ld	a, #0x5a
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Num
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:321: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:323: static void Hud(void)
;	---------------------------------
; Function Hud
; ---------------------------------
_Hud:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:325: Text(PANEL_X, 4, "TETRIS", COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_4
	push	hl
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:326: Text(PANEL_X, 14, "WAVE", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_5
	push	hl
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:327: Text(PANEL_X, 32, "PONTOS", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_6
	push	hl
	ld	a, #0x20
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:328: Text(PANEL_X, 56, "NIVEL", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_7
	push	hl
	ld	a, #0x38
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:329: Text(PANEL_X, 80, "LINHAS", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_8
	push	hl
	ld	a, #0x50
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:330: Text(PANEL_X, 110, "PROXIMA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_9
	push	hl
	ld	a, #0x6e
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:331: Text(PANEL_X, 158, "MUSICA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_10
	push	hl
	ld	a, #0x9e
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:332: Hud_Figures();
	call	_Hud_Figures
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:333: Preview();
	call	_Preview
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:334: Music_Name();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:335: }
	jp	_Music_Name
___str_4:
	.ascii "TETRIS"
	.db 0x00
___str_5:
	.ascii "WAVE"
	.db 0x00
___str_6:
	.ascii "PONTOS"
	.db 0x00
___str_7:
	.ascii "NIVEL"
	.db 0x00
___str_8:
	.ascii "LINHAS"
	.db 0x00
___str_9:
	.ascii "PROXIMA"
	.db 0x00
___str_10:
	.ascii "MUSICA"
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:337: static u8 NextRand(void)
;	---------------------------------
; Function NextRand
; ---------------------------------
_NextRand:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:339: u8 p = Math_GetRandom8() % 7;
	call	_Math_GetRandom8
	ld	l, #0x07
	call	__moduchar
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:341: if (p == g_Last)
	ld	a, (_g_Last)
	sub	a, e
	jr	nz, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:342: p = Math_GetRandom8() % 7;
	call	_Math_GetRandom8
	ld	l, #0x07
	call	__moduchar
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:343: g_Last = p;
	ld	hl, #_g_Last
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:344: return p;
	ld	a,e
	ld	(hl),a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:345: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:350: static void Spawn(void)
;	---------------------------------
; Function Spawn
; ---------------------------------
_Spawn:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:352: g_Kind = g_Next;
	ld	a, (_g_Next+0)
	ld	(#_g_Kind), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:353: g_Next = NextRand();
	call	_NextRand
	ld	(#_g_Next), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:354: g_Rot = 0;
	xor	a, a
	ld	(#_g_Rot), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:355: g_PX = 3;
	ld	hl, #_g_PX
	ld	(hl), #0x03
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:356: g_PY = 0;
	xor	a, a
	ld	(#_g_PY), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:357: g_Fall = g_Period;
	ld	a, (_g_Period+0)
	ld	(#_g_Fall), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:358: Preview();
	call	_Preview
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:359: if (!Fit(g_PX, g_PY, 0))
	xor	a, a
	push	af
	inc	sp
	ld	a, (_g_PY)
	ld	l, a
	ld	a, (_g_PX)
	call	_Fit
	or	a, a
	jr	nz, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:361: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:362: GoOver();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:363: return;
	jp	_GoOver
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:365: g_State = ST_PLAY;
	ld	hl, #_g_State
	ld	(hl), #0x02
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:366: DrawActive(TRUE);
	ld	a, #0x01
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:367: }
	jp	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:369: static u8 FindLines(void)
;	---------------------------------
; Function FindLines
; ---------------------------------
_FindLines:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:373: for (y = 0; y < 20; y++)
	ld	-3 (ix), #0x00
	ld	-2 (ix), #0x00
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:375: u8 x, full = TRUE;
	ld	-4 (ix), #0x01
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:377: for (x = 0; x < 10; x++)
	ld	-1 (ix), #0x00
00107$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:379: if (!g_Field[y * 10 + x])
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:381: full = FALSE;
	ld	-4 (ix), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:382: break;
	jp	00103$
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:377: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00107$
00103$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:385: if (full)
	ld	a, -4 (ix)
	or	a, a
	jr	z, 00110$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:386: g_ClearY[n++] = y;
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:373: for (y = 0; y < 20; y++)
	inc	-2 (ix)
	ld	a, -2 (ix)
	sub	a, #0x14
	jr	c, 00109$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:388: g_ClearN = n;
	ld	a, -3 (ix)
	ld	(#_g_ClearN), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:389: return n;
	ld	a, -3 (ix)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:390: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:392: static void FlashLines(void)
;	---------------------------------
; Function FlashLines
; ---------------------------------
_FlashLines:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:396: for (i = 0; i < g_ClearN; i++)
	ld	c, #0x00
00106$:
	ld	a, c
	ld	hl, #_g_ClearN
	sub	a, (hl)
	jr	nc, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:398: for (x = 0; x < 10; x++)
	ld	a, #<(_g_ClearY)
	add	a, c
	ld	-2 (ix), a
	ld	a, #>(_g_ClearY)
	adc	a, #0x00
	ld	-1 (ix), a
	ld	b, #0x00
00103$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:399: Fill((u16)(WELL_X + (u16)x * 8), (u16)(WELL_Y + (u16)g_ClearY[i] * 8), 8, 8, COL_LIGHT);
	pop	hl
	push	hl
	ld	l, (hl)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #0x0010
	add	hl, de
	ex	de, hl
	ld	l, b
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #0x10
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:398: for (x = 0; x < 10; x++)
	inc	b
	ld	a, b
	sub	a, #0x0a
	jr	c, 00103$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:396: for (i = 0; i < g_ClearN; i++)
	inc	c
	jp	00106$
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:401: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:403: static void Collapse(void)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:407: while (y >= 0)
	ld	-2 (ix), #0x13
00110$:
	bit	7, -2 (ix)
	jp	nz, 00122$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:409: u8 x, full = TRUE;
	ld	-4 (ix), #0x01
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:411: for (x = 0; x < 10; x++)
	ld	-1 (ix), #0x00
00113$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:413: if (!g_Field[(u8)y * 10 + x])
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:415: full = FALSE;
	ld	-4 (ix), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:416: break;
	jp	00103$
00114$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:411: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00113$
00103$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:419: if (full)
	ld	a, -4 (ix)
	or	a, a
	jp	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:423: for (yy = y; yy > 0; yy--)
	ld	a, -2 (ix)
	ld	-8 (ix), a
00118$:
	xor	a, a
	sub	a, -8 (ix)
	jr	nc, 00143$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:425: for (x = 0; x < 10; x++)
	ld	a, -8 (ix)
	dec	a
	ld	-7 (ix), a
	ld	-1 (ix), #0x00
00115$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:426: g_Field[(u8)yy * 10 + x] = g_Field[(u8)(yy - 1) * 10 + x];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:425: for (x = 0; x < 10; x++)
	inc	-1 (ix)
	ld	a, -1 (ix)
	sub	a, #0x0a
	jr	c, 00115$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:423: for (yy = y; yy > 0; yy--)
	ld	a, -7 (ix)
	ld	-8 (ix), a
	jp	00118$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:428: for (x = 0; x < 10; x++)
00143$:
	ld	c, #0x00
00120$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:429: g_Field[x] = 0;
	ld	l, c
	ld	h, #0x00
	ld	de, #_g_Field
	add	hl, de
	ld	(hl), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:428: for (x = 0; x < 10; x++)
	inc	c
	ld	a, c
	sub	a, #0x0a
	jr	c, 00120$
	jp	00110$
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:432: y--;
	dec	-2 (ix)
	jp	00110$
00122$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:434: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:436: static void AddScore(void)
;	---------------------------------
; Function AddScore
; ---------------------------------
_AddScore:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:438: g_Score += (u32)g_Pts[g_ClearN] * (u32)(g_Level + 1);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:439: g_Lines = (u16)(g_Lines + g_ClearN);
	ld	hl, (_g_Lines)
	pop	bc
	push	bc
	add	hl, bc
	ld	(_g_Lines), hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:440: while ((g_Level < 20) && (g_Lines >= (u16)(g_Level + 1) * 10))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:442: g_Level++;
	ld	hl, #_g_Level
	inc	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:443: g_Period = Grav(g_Level);
	ld	a, (_g_Level)
	call	_Grav
	ld	(#_g_Period), a
	jp	00102$
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:445: Hud_Figures();
	call	_Hud_Figures
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:446: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:448: static void Piece_Lock(void)
;	---------------------------------
; Function Piece_Lock
; ---------------------------------
_Piece_Lock:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	dec	sp
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:451: const u8* s = g_Shape[g_Kind][g_Rot];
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:453: for (i = 0; i < 4; i++)
	ld	e, #0x00
00109$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:455: i8 x = (i8)(g_PX + (i8)s[i * 2]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:456: i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);
	pop	hl
	push	hl
	inc	hl
	add	hl, bc
	ld	a, (hl)
	ld	hl, #_g_PY
	add	a, (hl)
	ld	d, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:458: if ((x >= 0) && (x < 10) && (y >= 0) && (y < 20))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:459: g_Field[(u8)y * 10 + (u8)x] = (u8)(g_Kind + 1);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:453: for (i = 0; i < 4; i++)
	inc	e
	ld	a, e
	sub	a, #0x04
	jr	c, 00109$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:461: Sfx_Beep(0x220, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, #0x0220
	call	_Sfx_Beep
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:462: if (FindLines())
	call	_FindLines
	or	a, a
	jr	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:464: FlashLines();
	call	_FlashLines
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:465: g_ClearT = g_Hz50 ? 15 : 18;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x0f
	jr	nz, 00114$
	ld	a, #0x12
00114$:
	ld	(#_g_ClearT), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:466: g_State = ST_CLEAR;
	ld	hl, #_g_State
	ld	(hl), #0x03
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:467: return;
	jp	00111$
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:469: Spawn();
	call	_Spawn
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:470: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:472: static void MoveX(i8 d)
;	---------------------------------
; Function MoveX
; ---------------------------------
_MoveX:
	ld	c, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:474: if (!Fit((i8)(g_PX + d), g_PY, g_Rot))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:475: return;
	ret	z
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:476: DrawActive(FALSE);
	push	bc
	xor	a, a
	call	_DrawActive
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:477: g_PX = (i8)(g_PX + d);
	ld	hl, #_g_PX
	ld	a, c
	add	a, (hl)
	ld	(hl), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:478: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:479: Sfx_Beep(0x140, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0140
	call	_Sfx_Beep
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:480: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:482: static void Rotate(void)
;	---------------------------------
; Function Rotate
; ---------------------------------
_Rotate:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:484: u8 nrot = (u8)((g_Rot + 1) & 3);
	ld	a, (_g_Rot)
	inc	a
	and	a, #0x03
	ld	-1 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:488: test[0] = g_PX;
	ld	a, (_g_PX+0)
	ld	-4 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:489: test[1] = (i8)(g_PX - 1);
	ld	a, (_g_PX+0)
	dec	a
	ld	-3 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:490: test[2] = (i8)(g_PX + 1);
	ld	a, (_g_PX+0)
	inc	a
	ld	-2 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:491: for (i = 0; i < 3; i++)
	ld	e, #0x00
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:493: if (Fit(test[i], g_PY, nrot))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:495: DrawActive(FALSE);
	push	bc
	xor	a, a
	call	_DrawActive
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:496: g_PX = test[i];
	ld	a, (bc)
	ld	(#_g_PX), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:497: g_Rot = nrot;
	ld	a, -1 (ix)
	ld	(#_g_Rot), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:498: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:499: Sfx_Beep(0x0C0, 4);
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x00c0
	call	_Sfx_Beep
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:500: return;
	jp	00106$
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:491: for (i = 0; i < 3; i++)
	inc	e
	ld	a, e
	sub	a, #0x03
	jr	c, 00104$
00106$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:503: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:505: static void Shift(void)
;	---------------------------------
; Function Shift
; ---------------------------------
_Shift:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:507: if (g_HoldLeft && !g_HoldRight)
	ld	a, (_g_HoldLeft+0)
	or	a, a
	jr	z, 00118$
	ld	a, (_g_HoldRight+0)
	or	a, a
	jr	nz, 00118$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:509: if (g_EdgeLeft)
	ld	a, (_g_EdgeLeft+0)
	or	a, a
	jr	z, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:511: MoveX(-1);
	ld	a, #0xff
	call	_MoveX
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:512: g_Das = g_DasDelay;
	ld	a, (_g_DasDelay+0)
	ld	(#_g_Das), a
	ret
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:514: else if (g_Das)
	ld	a, (_g_Das+0)
	or	a, a
	jr	z, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:515: g_Das--;
	ld	hl, #_g_Das
	dec	(hl)
	ret
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:518: MoveX(-1);
	ld	a, #0xff
	call	_MoveX
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:519: g_Das = g_DasRate;
	ld	a, (_g_DasRate+0)
	ld	(#_g_Das), a
	ret
00118$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:522: else if (g_HoldRight && !g_HoldLeft)
	ld	a, (_g_HoldRight+0)
	or	a, a
	jr	z, 00114$
	ld	a, (_g_HoldLeft+0)
	or	a, a
	jr	nz, 00114$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:524: if (g_EdgeRight)
	ld	a, (_g_EdgeRight+0)
	or	a, a
	jr	z, 00111$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:526: MoveX(1);
	ld	a, #0x01
	call	_MoveX
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:527: g_Das = g_DasDelay;
	ld	a, (_g_DasDelay+0)
	ld	(#_g_Das), a
	ret
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:529: else if (g_Das)
	ld	a, (_g_Das+0)
	or	a, a
	jr	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:530: g_Das--;
	ld	hl, #_g_Das
	dec	(hl)
	ret
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:533: MoveX(1);
	ld	a, #0x01
	call	_MoveX
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:534: g_Das = g_DasRate;
	ld	a, (_g_DasRate+0)
	ld	(#_g_Das), a
	ret
00114$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:538: g_Das = 0;
	xor	a, a
	ld	(#_g_Das), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:539: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:541: static void Fall(void)
;	---------------------------------
; Function Fall
; ---------------------------------
_Fall:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:543: u8 fast = g_Period;
	ld	a, (_g_Period)
	ld	c, a
	ld	b, c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:545: if (fast > 2)
	ld	a, #0x02
	sub	a, c
	jr	nc, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:546: fast = 2;
	ld	b, #0x02
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:549: if (g_EdgeDown)
	ld	a, (_g_EdgeDown+0)
	or	a, a
	jr	z, 00107$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:550: g_Fall = 0;
	xor	a, a
	ld	(#_g_Fall), a
	jp	00108$
00107$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:551: else if (g_HoldDown && (g_Fall > fast))
	ld	a, (_g_HoldDown+0)
	or	a, a
	jr	z, 00108$
	ld	a, b
	ld	hl, #_g_Fall
	sub	a, (hl)
	jr	nc, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:552: g_Fall = fast;
	ld	hl, #_g_Fall
	ld	(hl), b
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:553: if (g_Fall)
	ld	a, (_g_Fall+0)
	or	a, a
	jr	z, 00110$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:554: g_Fall--;
	ld	hl, #_g_Fall
	dec	(hl)
00110$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:555: if (g_Fall)
	ld	a, (_g_Fall+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:556: return;
	ret	nz
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:557: g_Fall = g_Period;
	ld	hl, #_g_Fall
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:558: if (Fit(g_PX, (i8)(g_PY + 1), g_Rot))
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:560: DrawActive(FALSE);
	xor	a, a
	call	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:561: g_PY++;
	ld	hl, #_g_PY
	inc	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:562: DrawActive(TRUE);
	ld	a, #0x01
	call	_DrawActive
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:563: if (g_HoldDown)
	ld	a, (_g_HoldDown+0)
	or	a, a
	ret	z
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:565: g_Score++;
	ld	iy, #_g_Score
	inc	0 (iy)
	jr	nz, 00184$
	inc	1 (iy)
	jr	nz, 00184$
	inc	2 (iy)
	jr	nz, 00184$
	inc	3 (iy)
00184$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:566: Num(PANEL_X, 42, g_Score, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Score + 2)
	push	hl
	ld	hl, (_g_Score)
	push	hl
	ld	a, #0x2a
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Num
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:570: Piece_Lock();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:571: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:573: static void Title_Decor(void)
;	---------------------------------
; Function Title_Decor
; ---------------------------------
_Title_Decor:
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:584: for (y = 0; y < 4; y++)
	ld	c, #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:586: for (x = 0; x < 10; x++)
00116$:
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, bc
	add	hl, hl
	ld	a, l
	add	a, #<(_Title_Decor_pile_10000_1057)
	ld	-2 (ix), a
	ld	a, h
	adc	a, #>(_Title_Decor_pile_10000_1057)
	ld	-1 (ix), a
	ld	b, #0x00
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:588: if (pile[y][x])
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:589: Brick(x, (u8)(16 + y), pile[y][x]);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:586: for (x = 0; x < 10; x++)
	inc	b
	ld	a, b
	sub	a, #0x0a
	jr	c, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:584: for (y = 0; y < 4; y++)
	inc	c
	ld	a, c
	sub	a, #0x04
	jr	c, 00116$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:592: }
	ld	sp, ix
	pop	ix
	ret
_Title_Decor_pile_10000_1057:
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:594: static void GoTest(void)
;	---------------------------------
; Function GoTest
; ---------------------------------
_GoTest:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:596: Fill(0, 0, 256, 212, COL_PAGE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:597: Text(8, 8, "TESTE DE SOM", COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_11
	push	hl
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:598: Text(8, 24, "1 2 3 OU M TROCA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_12
	push	hl
	ld	a, #0x18
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:599: Songs_Draw(8, 44);
	ld	a, #0x2c
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Songs_Draw
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:600: Text(8, 92, "ARQUIVOS AO LADO DA ROM", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_13
	push	hl
	ld	a, #0x5c
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:601: Text(8, 104, "01 KALINKA   02 KATYUSHA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_14
	push	hl
	ld	a, #0x68
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:602: Text(8, 116, "03 KOROBEINIKI", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_15
	push	hl
	ld	a, #0x74
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:603: Text(8, 136, "WAV 48 KHZ  MONO  16 BIT", COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_16
	push	hl
	ld	a, #0x88
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:604: Text(8, 156, "O OPENMSX NAO TOCA O WAV", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_17
	push	hl
	ld	a, #0x9c
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:605: Text(8, 168, "PICO+ OU PICOVERSE 2350", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_18
	push	hl
	ld	a, #0xa8
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:606: Text(8, 192, "ESC VOLTA", COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_19
	push	hl
	ld	a, #0xc0
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:607: g_Paused = 0;
	xor	a, a
	ld	(#_g_Paused), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:608: g_State = ST_TEST;
	ld	hl, #_g_State
	ld	(hl), #0x01
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:609: }
	ret
___str_11:
	.ascii "TESTE DE SOM"
	.db 0x00
___str_12:
	.ascii "1 2 3 OU M TROCA"
	.db 0x00
___str_13:
	.ascii "ARQUIVOS AO LADO DA ROM"
	.db 0x00
___str_14:
	.ascii "01 KALINKA   02 KATYUSHA"
	.db 0x00
___str_15:
	.ascii "03 KOROBEINIKI"
	.db 0x00
___str_16:
	.ascii "WAV 48 KHZ  MONO  16 BIT"
	.db 0x00
___str_17:
	.ascii "O OPENMSX NAO TOCA O WAV"
	.db 0x00
___str_18:
	.ascii "PICO+ OU PICOVERSE 2350"
	.db 0x00
___str_19:
	.ascii "ESC VOLTA"
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:611: static void GoTitle(void)
;	---------------------------------
; Function GoTitle
; ---------------------------------
_GoTitle:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:613: Fill(0, 0, 256, 212, COL_PAGE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:614: Frame();
	call	_Frame
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:615: Title_Decor();
	call	_Title_Decor
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:616: Text(PANEL_X, 4, "TETRIS", COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_20
	push	hl
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:617: Text(PANEL_X, 14, "WAVE", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_21
	push	hl
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:618: Text(PANEL_X, 28, "MUSICA", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_22
	push	hl
	ld	a, #0x1c
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:619: Songs_Draw(PANEL_X, 42);
	ld	a, #0x2a
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Songs_Draw
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:620: Text(PANEL_X, 86, "RECORDE", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_23
	push	hl
	ld	a, #0x56
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:621: Num(PANEL_X, 96, g_Hi, 8);
	ld	a, #0x08
	push	af
	inc	sp
	ld	hl, (_g_Hi + 2)
	push	hl
	ld	hl, (_g_Hi)
	push	hl
	ld	a, #0x60
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Num
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:622: Text(PANEL_X, 120, "ESPACO JOGA", COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_24
	push	hl
	ld	a, #0x78
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:623: Text(PANEL_X, 134, "ESC OUVIR", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_25
	push	hl
	ld	a, #0x86
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:624: Text(PANEL_X, 148, "JOYSTICK OK", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_26
	push	hl
	ld	a, #0x94
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:625: Text(8, 188, "STOP SAI PARA O BASIC", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_27
	push	hl
	ld	a, #0xbc
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:626: g_Paused = 0;
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:627: g_State = ST_TITLE;
	xor	a, a
	ld	(#_g_Paused), a
	ld	(#_g_State), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:628: Music_Play();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:629: }
	jp	_Music_Play
___str_20:
	.ascii "TETRIS"
	.db 0x00
___str_21:
	.ascii "WAVE"
	.db 0x00
___str_22:
	.ascii "MUSICA"
	.db 0x00
___str_23:
	.ascii "RECORDE"
	.db 0x00
___str_24:
	.ascii "ESPACO JOGA"
	.db 0x00
___str_25:
	.ascii "ESC OUVIR"
	.db 0x00
___str_26:
	.ascii "JOYSTICK OK"
	.db 0x00
___str_27:
	.ascii "STOP SAI PARA O BASIC"
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:631: static void GoPlay(void)
;	---------------------------------
; Function GoPlay
; ---------------------------------
_GoPlay:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:635: for (i = 0; i < 200; i++)
	ld	bc, #0x0000
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:636: g_Field[i] = 0;
	ld	hl, #_g_Field
	add	hl, bc
	ld	(hl), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:635: for (i = 0; i < 200; i++)
	inc	bc
	ld	e, c
	ld	d, b
	ld	a, e
	sub	a, #0xc8
	ld	a, d
	sbc	a, #0x00
	jr	c, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:637: g_Level = 0;
	xor	a, a
	ld	(#_g_Level), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:638: g_Lines = 0;
	ld	hl, #0x0000
	ld	(_g_Lines), hl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:639: g_Score = 0;
	xor	a, a
	ld	(_g_Score+0), a
	ld	(_g_Score+1), a
	ld	(_g_Score+2), a
	ld	(_g_Score+3), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:640: g_Period = Grav(0);
	xor	a, a
	call	_Grav
	ld	(#_g_Period), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:641: g_Last = 7;
	ld	hl, #_g_Last
	ld	(hl), #0x07
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:642: g_Paused = 0;
	xor	a, a
	ld	(#_g_Paused), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:643: g_Next = NextRand();
	call	_NextRand
	ld	(#_g_Next), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:644: Fill(0, 0, 256, 212, COL_PAGE);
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:645: Frame();
	call	_Frame
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:646: g_State = ST_PLAY;
	ld	hl, #_g_State
	ld	(hl), #0x02
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:647: Spawn();
	call	_Spawn
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:648: if (g_State != ST_PLAY)
	ld	a, (_g_State)
	sub	a, #0x02
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:649: return;
	ret	nz
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:650: Hud();
	call	_Hud
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:651: Help_Play();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:652: }
	jp	_Help_Play
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:654: static void GoOver(void)
;	---------------------------------
; Function GoOver
; ---------------------------------
_GoOver:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:656: u8 record = (g_Score > g_Hi);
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
;C:\Users\mpsantos\Desktop\msxgl\engine/src/device/wavegame.h:70: inline void WaveGame_Fade(u8 sec) { io_WaveGame = WAVEGAME_CMD_FADE | (sec & 0b00001111); }
	ld	a, #0x02
	out	(_io_WaveGame), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:659: g_WaveHold = 0;
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:660: g_Paused = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
	ld	(#_g_Paused), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:661: if (record)
	ld	a, c
	or	a, a
	jr	z, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:662: g_Hi = g_Score;
	push	bc
	ld	de, #_g_Hi
	ld	hl, #_g_Score
	ld	bc, #4
	ldir
	pop	bc
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:663: Text(PANEL_X, 4, "FIM", COL_TEXT);
	push	bc
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_28
	push	hl
	ld	a, #0x04
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:664: Fill(PANEL_X, 148, 132, 32, COL_PAGE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0020
	push	hl
	ld	l, #0x84
	push	hl
	ld	de, #0x0094
	ld	l, #0x70
	call	_Fill
	pop	bc
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:665: if (record)
	ld	a, c
	or	a, a
	jr	z, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:666: Text(PANEL_X, 148, "NOVO RECORDE", COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_29
	push	hl
	ld	a, #0x94
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:667: Text(PANEL_X, 164, "ESPACO SEGUE", COL_DIM);
	ld	a, #0x0e
	push	af
	inc	sp
	ld	hl, #___str_30
	push	hl
	ld	a, #0xa4
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:668: Fill(0, 188, 256, 24, COL_PAGE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0018
	push	hl
	ld	hl, #0x0100
	push	hl
	ld	de, #0x00bc
	ld	h, l
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:669: Text(8, 196, "ESPACO OU GATILHO", COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_31
	push	hl
	ld	a, #0xc4
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Text
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:670: g_State = ST_OVER;
	ld	hl, #_g_State
	ld	(hl), #0x04
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:671: }
	ret
___str_28:
	.ascii "FIM"
	.db 0x00
___str_29:
	.ascii "NOVO RECORDE"
	.db 0x00
___str_30:
	.ascii "ESPACO SEGUE"
	.db 0x00
___str_31:
	.ascii "ESPACO OU GATILHO"
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:673: static void Input_Read(void)
;	---------------------------------
; Function Input_Read
; ---------------------------------
_Input_Read:
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	hl, #-10
	add	hl, sp
	ld	sp, hl
;C:\Users\mpsantos\Desktop\msxgl\engine/src/joystick.h:157: u8 in = ~Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
	cpl
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:676: u8 dir = Joystick_GetDirection(JOY_PORT_1);
	and	a, #0x0f
	ld	c, a
	ld	b, c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:677: u8 left = Keyboard_IsKeyPressed(KEY_LEFT) || (dir & JOY_INPUT_DIR_LEFT);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x10
	jr	z, 00119$
	ld	a, c
	rrca
	rrca
	and	a,#0x01
	jr	z, 00120$
00119$:
	ld	a, #0x01
00120$:
	ld	-10 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:678: u8 right = Keyboard_IsKeyPressed(KEY_RIGHT) || (dir & JOY_INPUT_DIR_RIGHT);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x80
	jr	z, 00122$
	ld	a, b
	rrca
	rrca
	rrca
	and	a, #0x01
	jr	nz, 00122$
	ld	e, a
	jp	00123$
00122$:
	ld	e, #0x01
00123$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:679: u8 down = Keyboard_IsKeyPressed(KEY_DOWN) || (dir & JOY_INPUT_DIR_DOWN);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x40
	jr	z, 00125$
	ld	a, b
	rrca
	and	a, #0x01
	jr	nz, 00125$
	ld	c, a
	jp	00126$
00125$:
	ld	c, #0x01
00126$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:680: u8 up = Keyboard_IsKeyPressed(KEY_UP) || (dir & JOY_INPUT_DIR_UP);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x20
	jr	z, 00128$
	ld	a, b
	and	a,#0x01
	jr	z, 00129$
00128$:
	ld	a, #0x01
00129$:
	ld	-9 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\engine/src/joystick.h:164: u8 in = Joystick_Read(port);
	ld	l, #0x0f
	call	_Joystick_Read
	ld	a, l
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:681: u8 joy = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_A);
	and	a, #0x10
	ld	a, #0x01
	jr	z, 00381$
	xor	a, a
00381$:
	ld	-8 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:682: u8 space = Keyboard_IsKeyPressed(KEY_SPACE);
	ld	l, #0x08
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x01
	ld	a, #0x01
	jr	z, 00383$
	xor	a, a
00383$:
	ld	-7 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:683: u8 f1 = Keyboard_IsKeyPressed(KEY_F1);
	ld	l, #0x06
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x20
	ld	a, #0x01
	jr	z, 00385$
	xor	a, a
00385$:
	ld	-6 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:684: u8 esc = Keyboard_IsKeyPressed(KEY_ESC);
	ld	l, #0x07
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00387$
	xor	a, a
00387$:
	ld	-5 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:685: u8 m = Keyboard_IsKeyPressed(KEY_M);
	ld	l, #0x04
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00389$
	xor	a, a
00389$:
	ld	-4 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:686: u8 ret = Keyboard_IsKeyPressed(KEY_RETURN);
	ld	l, #0x07
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x80
	ld	a, #0x01
	jr	z, 00391$
	xor	a, a
00391$:
	ld	-3 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:687: u8 stop = Keyboard_IsKeyPressed(KEY_STOP);
	ld	l, #0x07
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x10
	ld	a, #0x01
	jr	z, 00393$
	xor	a, a
00393$:
	ld	-2 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:688: u8 k1 = Keyboard_IsKeyPressed(KEY_1);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x02
	ld	a, #0x01
	jr	z, 00395$
	xor	a, a
00395$:
	ld	-1 (ix), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:689: u8 k2 = Keyboard_IsKeyPressed(KEY_2);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x04
	ld	a, #0x01
	jr	z, 00397$
	xor	a, a
00397$:
	ld	d, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:690: u8 k3 = Keyboard_IsKeyPressed(KEY_3);
	ld	l, #0x00
	call	_Keyboard_Read
	ld	a, l
	and	a, #0x08
	ld	a, #0x01
	jr	z, 00399$
	xor	a, a
00399$:
	ld	b, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:692: g_HoldLeft = left;
	ld	a, -10 (ix)
	ld	(#_g_HoldLeft), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:693: g_HoldRight = right;
	ld	hl, #_g_HoldRight
	ld	(hl), e
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:694: g_HoldDown = down;
	ld	hl, #_g_HoldDown
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:695: g_EdgeLeft = left && !pLeft;
	ld	a, -10 (ix)
	or	a, a
	jr	z, 00130$
	ld	a, (_Input_Read_pLeft_10000_1079+0)
	or	a, a
	jr	z, 00131$
00130$:
	xor	a, a
	jp	00132$
00131$:
	ld	a, #0x01
00132$:
	ld	(#_g_EdgeLeft), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:696: g_EdgeRight = right && !pRight;
	ld	a, e
	or	a, a
	jr	z, 00133$
	ld	a, (_Input_Read_pRight_10000_1079+0)
	or	a, a
	jr	z, 00134$
00133$:
	xor	a, a
	jp	00135$
00134$:
	ld	a, #0x01
00135$:
	ld	(#_g_EdgeRight), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:697: g_EdgeDown = down && !pDown;
	ld	a, c
	or	a, a
	jr	z, 00136$
	ld	a, (_Input_Read_pDown_10000_1079+0)
	or	a, a
	jr	z, 00137$
00136$:
	xor	a, a
	jp	00138$
00137$:
	ld	a, #0x01
00138$:
	ld	(#_g_EdgeDown), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:698: g_EdgeRot = (up && !pUp) || (space && !pSpace) || (joy && !pJoy);
	ld	a, -9 (ix)
	or	a, a
	jr	z, 00147$
	ld	a, (_Input_Read_pUp_10000_1079+0)
	or	a, a
	jr	z, 00140$
00147$:
	ld	a, -7 (ix)
	or	a, a
	jr	z, 00144$
	ld	a, (_Input_Read_pSpace_10000_1079+0)
	or	a, a
	jr	z, 00140$
00144$:
	ld	a, -8 (ix)
	or	a, a
	jr	z, 00139$
	ld	a, (_Input_Read_pJoy_10000_1079+0)
	or	a, a
	jr	z, 00140$
00139$:
	xor	a, a
	jp	00141$
00140$:
	ld	a, #0x01
00141$:
	ld	(#_g_EdgeRot), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:699: g_EdgeSpace = space && !pSpace;
	ld	a, -7 (ix)
	or	a, a
	jr	z, 00154$
	ld	a, (_Input_Read_pSpace_10000_1079+0)
	or	a, a
	jr	z, 00155$
00154$:
	xor	a, a
	jp	00156$
00155$:
	ld	a, #0x01
00156$:
	ld	(#_g_EdgeSpace), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:700: g_EdgeJoy = joy && !pJoy;
	ld	a, -8 (ix)
	or	a, a
	jr	z, 00157$
	ld	a, (_Input_Read_pJoy_10000_1079+0)
	or	a, a
	jr	z, 00158$
00157$:
	xor	a, a
	jp	00159$
00158$:
	ld	a, #0x01
00159$:
	ld	(#_g_EdgeJoy), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:701: g_EdgeF1 = f1 && !pF1;
	ld	a, -6 (ix)
	or	a, a
	jr	z, 00160$
	ld	a, (_Input_Read_pF1_10000_1079+0)
	or	a, a
	jr	z, 00161$
00160$:
	xor	a, a
	jp	00162$
00161$:
	ld	a, #0x01
00162$:
	ld	(#_g_EdgeF1), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:702: g_EdgeEsc = esc && !pEsc;
	ld	a, -5 (ix)
	or	a, a
	jr	z, 00163$
	ld	a, (_Input_Read_pEsc_10000_1079+0)
	or	a, a
	jr	z, 00164$
00163$:
	xor	a, a
	jp	00165$
00164$:
	ld	a, #0x01
00165$:
	ld	(#_g_EdgeEsc), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:703: g_EdgeM = m && !pM;
	ld	a, -4 (ix)
	or	a, a
	jr	z, 00166$
	ld	a, (_Input_Read_pM_10000_1079+0)
	or	a, a
	jr	z, 00167$
00166$:
	xor	a, a
	jp	00168$
00167$:
	ld	a, #0x01
00168$:
	ld	(#_g_EdgeM), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:704: g_EdgeRet = ret && !pRet;
	ld	a, -3 (ix)
	or	a, a
	jr	z, 00169$
	ld	a, (_Input_Read_pRet_10000_1079+0)
	or	a, a
	jr	z, 00170$
00169$:
	xor	a, a
	jp	00171$
00170$:
	ld	a, #0x01
00171$:
	ld	(#_g_EdgeRet), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:705: g_EdgeStop = stop && !pStop;
	ld	a, -2 (ix)
	or	a, a
	jr	z, 00172$
	ld	a, (_Input_Read_pStop_10000_1079+0)
	or	a, a
	jr	z, 00173$
00172$:
	xor	a, a
	jp	00174$
00173$:
	ld	a, #0x01
00174$:
	ld	(#_g_EdgeStop), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:706: g_Edge1 = k1 && !p1;
	ld	a, -1 (ix)
	or	a, a
	jr	z, 00175$
	ld	a, (_Input_Read_p1_10000_1079+0)
	or	a, a
	jr	z, 00176$
00175$:
	xor	a, a
	jp	00177$
00176$:
	ld	a, #0x01
00177$:
	ld	(#_g_Edge1), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:707: g_Edge2 = k2 && !p2;
	ld	a, d
	or	a, a
	jr	z, 00178$
	ld	a, (_Input_Read_p2_10000_1079+0)
	or	a, a
	jr	z, 00179$
00178$:
	xor	a, a
	jp	00180$
00179$:
	ld	a, #0x01
00180$:
	ld	(#_g_Edge2), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:708: g_Edge3 = k3 && !p3;
	ld	a, b
	or	a, a
	jr	z, 00181$
	ld	a, (_Input_Read_p3_10000_1079+0)
	or	a, a
	jr	z, 00182$
00181$:
	xor	a, a
	jp	00183$
00182$:
	ld	a, #0x01
00183$:
	ld	(#_g_Edge3), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:709: pLeft = left;
	ld	a, -10 (ix)
	ld	(#_Input_Read_pLeft_10000_1079), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:710: pRight = right;
	ld	hl, #_Input_Read_pRight_10000_1079
	ld	(hl), e
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:711: pDown = down;
	ld	hl, #_Input_Read_pDown_10000_1079
	ld	(hl), c
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:712: pUp = up;
	ld	a, -9 (ix)
	ld	(#_Input_Read_pUp_10000_1079), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:713: pJoy = joy;
	ld	a, -8 (ix)
	ld	(#_Input_Read_pJoy_10000_1079), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:714: pSpace = space;
	ld	a, -7 (ix)
	ld	(#_Input_Read_pSpace_10000_1079), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:715: pF1 = f1;
	ld	a, -6 (ix)
	ld	(#_Input_Read_pF1_10000_1079), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:716: pEsc = esc;
	ld	a, -5 (ix)
	ld	(#_Input_Read_pEsc_10000_1079), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:717: pM = m;
	ld	a, -4 (ix)
	ld	(#_Input_Read_pM_10000_1079), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:718: pRet = ret;
	ld	a, -3 (ix)
	ld	(#_Input_Read_pRet_10000_1079), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:719: pStop = stop;
	ld	a, -2 (ix)
	ld	(#_Input_Read_pStop_10000_1079), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:720: p1 = k1;
	ld	a, -1 (ix)
	ld	(#_Input_Read_p1_10000_1079), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:721: p2 = k2;
	ld	hl, #_Input_Read_p2_10000_1079
	ld	(hl), d
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:722: p3 = k3;
	ld	hl, #_Input_Read_p3_10000_1079
	ld	(hl), b
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:723: }
	ld	sp, ix
	pop	ix
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:725: static void Play_Keys(void)
;	---------------------------------
; Function Play_Keys
; ---------------------------------
_Play_Keys:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:727: if (g_EdgeEsc)
	ld	a, (_g_EdgeEsc+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:729: GoTitle();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:730: return;
	jp	nz, _GoTitle
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:732: if (g_EdgeF1)
	ld	a, (_g_EdgeF1+0)
	or	a, a
	jr	z, 00111$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:734: g_Paused = !g_Paused;
	ld	a, (_g_Paused+0)
	sub	a, #0x01
	ld	a, #0x00
	rla
	ld	(#_g_Paused), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:735: if (g_Paused)
	ld	a, (_g_Paused+0)
	or	a, a
	jr	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:737: if (!g_WaveHold)
	ld	a, (_g_WaveHold+0)
	or	a, a
	jr	nz, 00104$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/device/wavegame.h:96: inline void WaveGame_Pause() { io_WaveGame = WAVEGAME_CMD_TOGGLE_PAUSE; }
	ld	a, #0xc0
	out	(_io_WaveGame), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:740: g_WaveHold = 1;
	ld	hl, #_g_WaveHold
	ld	(hl), #0x01
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:742: Fill(0, 188, 256, 24, COL_PAGE);
	ld	a, #0x01
	push	af
	inc	sp
	ld	hl, #0x0018
	push	hl
	ld	hl, #0x0100
	push	hl
	ld	de, #0x00bc
	ld	h, l
	call	_Fill
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:743: Text(108, 196, "PAUSA", COL_TEXT);
	ld	a, #0x0f
	push	af
	inc	sp
	ld	hl, #___str_32
	push	hl
	ld	a, #0xc4
	push	af
	inc	sp
	ld	hl, #0x006c
	call	_Text
	jp	00111$
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:747: if (g_WaveHold)
	ld	a, (_g_WaveHold+0)
	or	a, a
	jr	z, 00106$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/device/wavegame.h:96: inline void WaveGame_Pause() { io_WaveGame = WAVEGAME_CMD_TOGGLE_PAUSE; }
	ld	a, #0xc0
	out	(_io_WaveGame), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:750: g_WaveHold = 0;
	xor	a, a
	ld	(#_g_WaveHold), a
00106$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:752: Help_Play();
	call	_Help_Play
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:755: if (g_Edge1)
	ld	a, (_g_Edge1+0)
	or	a, a
	jr	z, 00121$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:756: SelectSong(0);
	xor	a, a
	call	_SelectSong
	jp	00122$
00121$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:757: else if (g_Edge2)
	ld	a, (_g_Edge2+0)
	or	a, a
	jr	z, 00118$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:758: SelectSong(1);
	ld	a, #0x01
	call	_SelectSong
	jp	00122$
00118$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:759: else if (g_Edge3)
	ld	a, (_g_Edge3+0)
	or	a, a
	jr	z, 00115$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:760: SelectSong(2);
	ld	a, #0x02
	call	_SelectSong
	jp	00122$
00115$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:761: else if (g_EdgeM)
	ld	a, (_g_EdgeM+0)
	or	a, a
	jr	z, 00122$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:762: SelectSong((u8)((g_Song + 1) % 3));
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	inc	hl
	ld	de, #0x0003
	call	__modsint
	ld	a, e
	call	_SelectSong
00122$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:763: if (g_Edge1 || g_Edge2 || g_Edge3 || g_EdgeM)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:764: Music_Name();
	jp	nz, _Music_Name
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:765: }
	ret
___str_32:
	.ascii "PAUSA"
	.db 0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:767: static void Title_Frame(void)
;	---------------------------------
; Function Title_Frame
; ---------------------------------
_Title_Frame:
	dec	sp
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:769: u8 redraw = FALSE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:771: if (g_Edge1)
	ld	a, (_g_Edge1+0)
	or	a, a
	jr	z, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:773: SelectSong(0);
	xor	a, a
	call	_SelectSong
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:774: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:776: if (g_Edge2)
	ld	a, (_g_Edge2+0)
	or	a, a
	jr	z, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:778: SelectSong(1);
	ld	a, #0x01
	call	_SelectSong
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:779: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:781: if (g_Edge3)
	ld	a, (_g_Edge3+0)
	or	a, a
	jr	z, 00106$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:783: SelectSong(2);
	ld	a, #0x02
	call	_SelectSong
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:784: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00106$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:786: if (g_EdgeM)
	ld	a, (_g_EdgeM+0)
	or	a, a
	jr	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:788: SelectSong((u8)((g_Song + 1) % 3));
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	inc	hl
	ld	de, #0x0003
	call	__modsint
	ld	a, e
	call	_SelectSong
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:789: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:791: if (redraw)
	ld	hl, #0
	add	hl, sp
	ld	a, (hl)
	or	a, a
	jr	z, 00110$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:792: Songs_Draw(PANEL_X, 42);
	ld	a, #0x2a
	push	af
	inc	sp
	ld	hl, #0x0070
	call	_Songs_Draw
00110$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:793: if (g_EdgeEsc)
	ld	a, (_g_EdgeEsc+0)
	or	a, a
	jr	z, 00119$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:794: GoTest();
	inc	sp
	jp	_GoTest
	jp	00122$
00119$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:795: else if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet)
	ld	a, (_g_EdgeSpace+0)
	or	a, a
	jr	nz, 00113$
	ld	a, (_g_EdgeJoy+0)
	or	a, a
	jr	nz, 00113$
	ld	a, (_g_EdgeRet+0)
	or	a, a
	jr	z, 00114$
00113$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:796: GoPlay();
	inc	sp
	jp	_GoPlay
	jp	00122$
00114$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:797: else if (g_EdgeStop)
	ld	a, (_g_EdgeStop+0)
	or	a, a
	jr	z, 00122$
;C:\Users\mpsantos\Desktop\msxgl\engine/src/device/wavegame.h:70: inline void WaveGame_Fade(u8 sec) { io_WaveGame = WAVEGAME_CMD_FADE | (sec & 0b00001111); }
	ld	a, #0x01
	out	(_io_WaveGame), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:800: Psg_Silence();
	call	_Psg_Silence
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:801: BIOS_Exit(0);
	xor	a, a
	inc	sp
	jp	_BIOS_Exit
00122$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:803: }
	inc	sp
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:805: static void Test_Frame(void)
;	---------------------------------
; Function Test_Frame
; ---------------------------------
_Test_Frame:
	dec	sp
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:807: u8 redraw = FALSE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x00
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:809: if (g_Edge1)
	ld	a, (_g_Edge1+0)
	or	a, a
	jr	z, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:811: SelectSong(0);
	xor	a, a
	call	_SelectSong
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:812: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:814: if (g_Edge2)
	ld	a, (_g_Edge2+0)
	or	a, a
	jr	z, 00104$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:816: SelectSong(1);
	ld	a, #0x01
	call	_SelectSong
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:817: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00104$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:819: if (g_Edge3)
	ld	a, (_g_Edge3+0)
	or	a, a
	jr	z, 00106$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:821: SelectSong(2);
	ld	a, #0x02
	call	_SelectSong
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:822: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00106$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:824: if (g_EdgeM)
	ld	a, (_g_EdgeM+0)
	or	a, a
	jr	z, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:826: SelectSong((u8)((g_Song + 1) % 3));
	ld	a, (_g_Song)
	ld	h, #0x00
	ld	l, a
	inc	hl
	ld	de, #0x0003
	call	__modsint
	ld	a, e
	call	_SelectSong
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:827: redraw = TRUE;
	ld	iy, #0
	add	iy, sp
	ld	0 (iy), #0x01
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:829: if (redraw)
	ld	hl, #0
	add	hl, sp
	ld	a, (hl)
	or	a, a
	jr	z, 00110$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:830: Songs_Draw(8, 44);
	ld	a, #0x2c
	push	af
	inc	sp
	ld	hl, #0x0008
	call	_Songs_Draw
00110$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:831: if (g_EdgeEsc)
	ld	a, (_g_EdgeEsc+0)
	or	a, a
	jr	z, 00113$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:832: GoTitle();
	inc	sp
	jp	_GoTitle
00113$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:833: }
	inc	sp
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:835: static void Play_Frame(void)
;	---------------------------------
; Function Play_Frame
; ---------------------------------
_Play_Frame:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:837: Play_Keys();
	call	_Play_Keys
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:838: if ((g_State != ST_PLAY) || g_Paused)
	ld	a, (_g_State)
	sub	a, #0x02
	ret	nz
	ld	a, (_g_Paused+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:839: return;
	ret	nz
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:840: if (g_EdgeRot)
	ld	a, (_g_EdgeRot+0)
	or	a, a
	jr	z, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:841: Rotate();
	call	_Rotate
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:842: Shift();
	call	_Shift
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:843: Fall();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:844: }
	jp	_Fall
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:846: static void Clear_Frame(void)
;	---------------------------------
; Function Clear_Frame
; ---------------------------------
_Clear_Frame:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:848: Play_Keys();
	call	_Play_Keys
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:849: if ((g_State != ST_CLEAR) || g_Paused)
	ld	a, (_g_State)
	sub	a, #0x03
	ret	nz
	ld	a, (_g_Paused+0)
	or	a, a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:850: return;
	ret	nz
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:851: if (g_ClearT)
	ld	a, (_g_ClearT+0)
	or	a, a
	jr	z, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:853: g_ClearT--;
	ld	hl, #_g_ClearT
	dec	(hl)
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:854: return;
	ret
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:856: Collapse();
	call	_Collapse
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:857: AddScore();
	call	_AddScore
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:858: Field_Paint();
	call	_Field_Paint
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:859: Spawn();
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:860: }
	jp	_Spawn
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:862: static void Over_Frame(void)
;	---------------------------------
; Function Over_Frame
; ---------------------------------
_Over_Frame:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:864: if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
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
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:865: GoTitle();
	jp	nz, _GoTitle
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:866: }
	ret
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:868: static void Palette(void)
;	---------------------------------
; Function Palette
; ---------------------------------
_Palette:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:870: VDP_SetPaletteEntry(0, RGB16(0, 0, 0));
	ld	de, #0x0000
	xor	a, a
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:871: VDP_SetPaletteEntry(1, RGB16(0, 0, 2));
	ld	de, #0x0002
	ld	a, #0x01
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:872: VDP_SetPaletteEntry(2, RGB16(0, 0, 1));
	ld	de, #0x0001
	ld	a, #0x02
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:873: VDP_SetPaletteEntry(3, RGB16(5, 5, 6));
	ld	de, #0x0556
	ld	a, #0x03
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:874: VDP_SetPaletteEntry(4, RGB16(1, 6, 7));
	ld	de, #0x0617
	ld	a, #0x04
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:875: VDP_SetPaletteEntry(5, RGB16(7, 7, 0));
	ld	de, #0x0770
	ld	a, #0x05
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:876: VDP_SetPaletteEntry(6, RGB16(5, 0, 6));
	ld	de, #0x0056
	ld	a, #0x06
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:877: VDP_SetPaletteEntry(7, RGB16(0, 6, 1));
	ld	de, #0x0601
	ld	a, #0x07
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:878: VDP_SetPaletteEntry(8, RGB16(7, 0, 0));
	ld	de, #0x0070
	ld	a, #0x08
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:879: VDP_SetPaletteEntry(9, RGB16(1, 2, 7));
	ld	de, #0x0217
	ld	a, #0x09
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:880: VDP_SetPaletteEntry(10, RGB16(7, 3, 0));
	ld	de, #0x0370
	ld	a, #0x0a
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:881: VDP_SetPaletteEntry(11, RGB16(7, 7, 7));
	ld	de, #0x0777
	ld	a, #0x0b
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:882: VDP_SetPaletteEntry(12, RGB16(1, 1, 3));
	ld	de, #0x0113
	ld	a, #0x0c
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:883: VDP_SetPaletteEntry(13, RGB16(6, 6, 2));
	ld	de, #0x0662
	ld	a, #0x0d
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:884: VDP_SetPaletteEntry(14, RGB16(3, 3, 5));
	ld	de, #0x0335
	ld	a, #0x0e
	call	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:885: VDP_SetPaletteEntry(15, RGB16(7, 7, 7));
	ld	de, #0x0777
	ld	a, #0x0f
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:886: }
	jp	_VDP_SetPaletteEntry
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:888: void main(void)
;	---------------------------------
; Function main
; ---------------------------------
_main::
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:890: VDP_SetMode(VDP_MODE_SCREEN5);
	ld	a, #0x06
	call	_VDP_SetMode
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp.h:750: inline void VDP_EnableSprite(u8 enable) { VDP_RegWriteBakMask(8, (u8)~R08_SPD, !enable ? R08_SPD : 0); }
	ld	a, #0x02
	push	af
	inc	sp
	ld	l, #0xfd
	ld	a, #0x08
	call	_VDP_RegWriteBakMask
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp.h:724: inline void VDP_SetColor(u8 color) { VDP_RegWrite(7, color); }
	ld	l, #0x00
	ld	a, #0x07
	call	_VDP_RegWrite
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:893: VDP_ClearVRAM();
	call	_VDP_ClearVRAM
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:894: Palette();
	call	_Palette
;C:\Users\mpsantos\Desktop\msxgl\engine/src/vdp.h:710: inline void VDP_EnableDisplay(bool enable) { VDP_RegWriteBakMask(1, (u8)~R01_BL, enable ? R01_BL : 0); }
	ld	a, #0x40
	push	af
	inc	sp
	ld	l, #0xbf
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:896: Print_SetBitmapFont(g_Font_MGL_Sample6);
	ld	hl, #_g_Font_MGL_Sample6
	call	_Print_SetBitmapFont
;C:\Users\mpsantos\Desktop\msxgl\engine/src/bios.h:69: inline void BIOS_SetKeyClick(bool enable) { g_CLIKSW = enable; }
	xor	a, a
	ld	(#_g_CLIKSW), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:898: PSG_Initialize();
	call	_PSG_Initialize
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:899: Psg_Silence();
	call	_Psg_Silence
;C:\Users\mpsantos\Desktop\msxgl\engine/src/system.h:190: inline u8 Sys_GetBIOSInfo() { return g_BASRVN[0]; }
	ld	a, (#_g_BASRVN + 0)
;C:\Users\mpsantos\Desktop\msxgl\engine/src/system.h:205: inline u8 Sys_GetFrequency() { return Sys_GetBIOSInfo() & 0x80; }
	and	a, #0x80
;C:\Users\mpsantos\Desktop\msxgl\engine/src/system.h:219: inline bool Sys_Is50Hz() { return Sys_GetFrequency() == SYS_FREQ_50HZ; }
	cp	a, #0x80
	ld	a, #0x01
	jr	z, 00193$
	xor	a, a
00193$:
	ld	(#_g_Hz50), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:901: g_DasDelay = g_Hz50 ? 10 : 12;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x0a
	jr	nz, 00131$
	ld	a, #0x0c
00131$:
	ld	(#_g_DasDelay), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:902: g_DasRate = g_Hz50 ? 2 : 3;
	ld	a, (_g_Hz50+0)
	or	a, a
	ld	a, #0x02
	jr	nz, 00133$
	ld	a, #0x03
00133$:
	ld	(#_g_DasRate), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:903: g_Song = 0;
	xor	a, a
	ld	(#_g_Song), a
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:904: GoTitle();
	call	_GoTitle
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:906: while (1)
00114$:
;C:\Users\mpsantos\Desktop\msxgl\engine/src/system.h:145: inline void Halt() { __asm__("halt"); }
	halt
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:909: Input_Read();
	call	_Input_Read
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:910: Sfx_Tick();
	call	_Sfx_Tick
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:911: if (g_State == ST_TITLE)
	ld	a, (_g_State+0)
	or	a, a
	jr	nz, 00111$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:912: Title_Frame();
	call	_Title_Frame
	jp	00114$
00111$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:913: else if (g_State == ST_TEST)
	ld	a, (_g_State)
	dec	a
	jr	nz, 00108$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:914: Test_Frame();
	call	_Test_Frame
	jp	00114$
00108$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:915: else if (g_State == ST_PLAY)
	ld	a, (_g_State)
	sub	a, #0x02
	jr	nz, 00105$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:916: Play_Frame();
	call	_Play_Frame
	jp	00114$
00105$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:917: else if (g_State == ST_CLEAR)
	ld	a, (_g_State)
	sub	a, #0x03
	jr	nz, 00102$
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:918: Clear_Frame();
	call	_Clear_Frame
	jp	00114$
00102$:
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:920: Over_Frame();
	call	_Over_Frame
;C:\Users\mpsantos\Desktop\msxgl\projects\Tetris/tetris.c:922: }
	jp	00114$
	.area _CODE
___str_33:
	.ascii "KALINKA"
	.db 0x00
___str_34:
	.ascii "KATYUSHA"
	.db 0x00
___str_35:
	.ascii "KOROBEINIKI"
	.db 0x00
	.area _INITIALIZER
__xinit__g_SongName:
	.dw ___str_33
	.dw ___str_34
	.dw ___str_35
	.area _CABS (ABS)
