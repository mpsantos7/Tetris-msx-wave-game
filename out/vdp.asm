;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.6.0 #16555 (MINGW64)
;--------------------------------------------------------
	.module vdp
	
	.optsdcc -mz80 sdcccall(1)
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _g_VDPInitilized
	.globl _g_ScreenPatternHigh
	.globl _g_ScreenColorHigh
	.globl _g_ScreenLayoutHigh
	.globl _g_ScreenPatternLow
	.globl _g_ScreenColorLow
	.globl _g_ScreenLayoutLow
	.globl _g_VDP_Command
	.globl _g_VDP_Data
	.globl _g_VDP_REGSAV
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
	.globl _VDP_SetModeFlag
	.globl _VDP_ClearVRAM
	.globl _VDP_SetModeGraphic4
	.globl _VDP_ReadStatus
	.globl _VDP_SetAdjustOffset
	.globl _VDP_SetPalette
	.globl _VDP_SetPaletteEntry
	.globl _VDP_WriteVRAM_128K
	.globl _VDP_FillVRAM_128K
	.globl _VDP_ReadVRAM_128K
	.globl _VDP_Poke_128K
	.globl _VDP_Peek_128K
	.globl _VDP_CommandWait
	.globl _VDP_CommandSetupR32
	.globl _VDP_CommandSetupR36
	.globl _VDP_CommandWriteLoop
	.globl _VDP_Initialize
	.globl _VDP_SetMode
	.globl _VDP_GetVersion
	.globl _VDP_RegWrite
	.globl _VDP_RegWriteBak
	.globl _VDP_RegWriteBakMask
	.globl _VDP_ReadDefaultStatus
	.globl _VDP_SetPage
	.globl _VDP_SetLayoutTable
	.globl _VDP_SetColorTable
	.globl _VDP_SetPatternTable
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
_g_VDP_REGSAV::
	.ds 28
_g_VDP_Data::
	.ds 2
_g_VDP_Command::
	.ds 15
_g_ScreenLayoutLow::
	.ds 2
_g_ScreenColorLow::
	.ds 2
_g_ScreenPatternLow::
	.ds 2
_g_ScreenLayoutHigh::
	.ds 1
_g_ScreenColorHigh::
	.ds 1
_g_ScreenPatternHigh::
	.ds 1
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
_g_VDPInitilized::
	.ds 1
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
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:166: void VDP_SetModeFlag(u8 flag)
;	---------------------------------
; Function VDP_SetModeFlag
; ---------------------------------
_VDP_SetModeFlag::
	ld	e, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:169: u8 reg1 = g_VDP_REGSAV[1];
	ld	a, (#_g_VDP_REGSAV + 1)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:170: reg1 &= 0b11100111;
	and	a, #0xe7
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:171: if (flag & 0b00001)
	bit	0, e
	jr	z, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:172: reg1 |= 0b00010000;
	set	4, a
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:173: if (flag & 0b00010)
	bit	1, e
	jr	z, 00104$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:174: reg1 |= 0b00001000;
	set	3, a
00104$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:175: VDP_RegWriteBak(1, reg1);
	ld	l, a
	ld	a, #0x01
	call	_VDP_RegWriteBak
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:178: u8 reg0 = g_VDP_REGSAV[0];
	ld	a, (#_g_VDP_REGSAV + 0)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:179: reg0 &= 0b11110001;
	and	a, #0xf1
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:180: flag >>= 1;
	ld	a, e
	srl	a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:181: flag &= 0b00001110;
	and	a, #0x0e
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:182: reg0 |= flag;
	or	a, c
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:183: VDP_RegWriteBak(0, reg0);
	ld	l, a
	xor	a, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:184: }
	jp	_VDP_RegWriteBak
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
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:252: void VDP_ClearVRAM()
;	---------------------------------
; Function VDP_ClearVRAM
; ---------------------------------
_VDP_ClearVRAM::
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:258: loopx (8)
	ld	bc, #0x0000
	ld	h, b
	ld	l, c
	ld	-1 (ix), #0x00
00103$:
	ld	a, -1 (ix)
	sub	a, #0x08
	jr	nc, 00105$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:260: VDP_FillVRAM(0x00, addr & 0xFFFF, addr >> 16, 0x4000); // Clear VRAM by 16 KB step
	ld	a, l
	ld	e, c
	ld	d, b
	push	hl
	push	bc
	ld	hl, #0x4000
	push	hl
	push	af
	inc	sp
	xor	a, a
	call	_VDP_FillVRAM_128K
	pop	bc
	pop	hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:261: addr += 0x4000;
	ld	a, b
	add	a, #0x40
	ld	b, a
	jr	nc, 00124$
	inc	hl
00124$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:258: loopx (8)
	inc	-1 (ix)
	jp	00103$
00105$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:264: }
	inc	sp
	pop	ix
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:809: void VDP_SetModeGraphic4()
;	---------------------------------
; Function VDP_SetModeGraphic4
; ---------------------------------
_VDP_SetModeGraphic4::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:811: VDP_SetModeFlag(VDP_G4_MODE);
	ld	a, #0x0c
	call	_VDP_SetModeFlag
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:812: VDP_SetLayoutTable(VDP_G4_ADDR_NT);
	ld	de, #0x0000
	ld	h, d
	ld	l, e
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:817: }
	jp	_VDP_SetLayoutTable
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:873: u8 VDP_ReadStatus(u8 stat) __NAKED __PRESERVES(b, c, d, e, h, iyl, iyh)
;	---------------------------------
; Function VDP_ReadStatus
; ---------------------------------
_VDP_ReadStatus::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:901: __endasm;
	di
	out (0x99), a
	ld a, #(0x80 | 15)
	out (0x99), a
	in a, (0x99)
	ld l, a
	xor a
	out (0x99), a
	ld a, #(0x80 | 15)
	ei
	out (0x99),a
	ld a, l
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:902: }
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:906: void VDP_SetAdjustOffset(u8 offset)
;	---------------------------------
; Function VDP_SetAdjustOffset
; ---------------------------------
_VDP_SetAdjustOffset::
	ld	l, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:909: VDP_CommandWait(); // @todo Check if it's really needed. Cf. https://www.msx.org/wiki/VDP_Display_Registers#Control_Register_18
	call	_VDP_CommandWait
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:911: VDP_RegWrite(18, offset);
	ld	a, #0x12
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:912: }
	jp	_VDP_RegWrite
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:918: void VDP_SetPalette(const u8* pal) __FASTCALL __PRESERVES(d, e, iyl, iyh)
;	---------------------------------
; Function VDP_SetPalette
; ---------------------------------
_VDP_SetPalette::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:942: __endasm;
	xor a
	di
	out (0x99), a
	ld a, #(0x80 | 16)
	ei
	out (0x99), a
	ld c, #0x9A
	ld b, #32
	otir
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:943: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:969: void VDP_SetPaletteEntry(u8 index, u16 color)
;	---------------------------------
; Function VDP_SetPaletteEntry
; ---------------------------------
_VDP_SetPaletteEntry::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:983: __endasm;
	di
	out (_g_VDP_RegPort), a
	ld a, #(0x80 | 16)
	out (_g_VDP_RegPort), a
	ld a, e
	out (_g_VDP_PalPort), a
	ld a, d
	ei
	out (_g_VDP_PalPort), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:984: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1002: void VDP_WriteVRAM_128K(const u8* src, u16 destLow, u8 destHigh, u16 count)
;	---------------------------------
; Function VDP_WriteVRAM_128K
; ---------------------------------
_VDP_WriteVRAM_128K::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1054: __endasm;
	ld iy, #2
	add iy, sp
	ld a, 0(iy)
	add a, a
	add a, a
	ld c, a
	ld a, d
	rlca
	rlca
	and a, #0x03
	add a, c
	di
	out (0x99), a
	ld a, #(0x80 | 14)
	out (0x99), a
	ld a, e
	out (0x99), a
	ld a, d
	and a, #0x3F
	or a, #0x40
	ei
	out (0x99), a
	ld c, #0x98
	ld a, 1(iy)
	and a
	jp z, wrt_loop_init
	ld b, a
	otir
wrt_loop_init:
	ld a, 2(iy)
wrt_loop_start:
	and a
	jp z, wrt_loop_end
	ld b, #0
	otir
	dec a
	jp wrt_loop_start
wrt_loop_end:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1055: }
	pop	hl
	pop	af
	inc	sp
	jp	(hl)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1065: void VDP_FillVRAM_128K(u8 value, u16 destLow, u8 destHigh, u16 count)
;	---------------------------------
; Function VDP_FillVRAM_128K
; ---------------------------------
_VDP_FillVRAM_128K::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1113: __endasm;
	ld b, a
	ld iy, #2
	add iy, sp
	ld a, 0(iy)
	add a, a
	add a, a
	ld c, a
	ld a, d
	rlca
	rlca
	and a, #0x03
	add a, c
	di
	out (0x99), a
	ld a, #(0x80 | 14)
	out (0x99), a
	ld a, e
	out (0x99), a
	ld a, d
	and a, #0x3F
	or a, #0x40
	ei
	out (0x99), a
	ld e, 1(iy)
	ld d, 2(iy)
	ld a, b
	ld b, e
	dec de
	inc d
fll_loop_start:
	out (0x98), a
	djnz fll_loop_start
	dec d
	jp nz, fll_loop_start
fll_loop_end:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1114: }
	pop	hl
	pop	af
	inc	sp
	jp	(hl)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1122: void VDP_ReadVRAM_128K(u16 srcLow, u8 srcHigh, u8* dest, u16 count)
;	---------------------------------
; Function VDP_ReadVRAM_128K
; ---------------------------------
_VDP_ReadVRAM_128K::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1175: __endasm;
	ld iy, #2
	add iy, sp
	ld a, 0(iy)
	add a, a
	add a, a
	ld c, a
	ld a, h
	rlca
	rlca
	and a, #0x03
	add a, c
	di
	out (0x99), a
	ld a, #(0x80 | 14)
	out (0x99), a
	ld a, l
	out (0x99), a
	ld a, h
	and a, #0x3F
	ei
	out (0x99), a
	ld l, 1(iy)
	ld h, 2(iy)
	ld c, #0x98
	ld a, 3(iy)
	and a
	jp z, rd_loop_init
	ld b, a
	inir
rd_loop_init:
	ld a, 4(iy)
rd_loop_start:
	and a
	jp z, rd_loop_end
	ld b, #0
	inir
	dec a
	jp rd_loop_start
rd_loop_end:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1176: }
	pop	hl
	pop	af
	pop	af
	inc	sp
	jp	(hl)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1185: void VDP_Poke_128K(u8 val, u16 destLow, u8 destHigh)
;	---------------------------------
; Function VDP_Poke_128K
; ---------------------------------
_VDP_Poke_128K::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1227: __endasm;
	ld b, a
	ld iy, #2
	add iy, sp
	ld a, 0(iy)
	add a, a
	add a, a
	ld c, a
	ld a, d
	rlca
	rlca
	and a, #0x03
	add a, c
	di
	out (0x99), a
	ld a, #(0x80 | 14)
	out (0x99), a
	ld a, e
	out (0x99), a
	ld a, d
	and a, #0x3F
	or a, #0x40
	out (0x99), a
	ld a, b
	ei
	out (0x98), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1228: }
	pop	hl
	inc	sp
	jp	(hl)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1239: u8 VDP_Peek_128K(u16 srcLow, u8 srcHigh) __NAKED
;	---------------------------------
; Function VDP_Peek_128K
; ---------------------------------
_VDP_Peek_128K::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1284: __endasm;
	pop iy
	dec sp
	pop de
	ld a, d
	add a, a
	add a, a
	ld c, a
	ld a, h
	rlca
	rlca
	and a, #0x03
	add a, c
	di
	out (0x99), a
	ld a, #(0x80 | 14)
	out (0x99), a
	ld a, l
	out (0x99), a
	ld a, h
	and a, #0x3F
	out (0x99), a
	ei
	in a, (0x98)
	jp (iy)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1285: }
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1303: void VDP_CommandWait() __PRESERVES(b, c, d, e, h, l, iyl, iyh)
;	---------------------------------
; Function VDP_CommandWait
; ---------------------------------
_VDP_CommandWait::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1334: __endasm;
wait_vdp_ready:
	ld a, #2
	di
	out (0x99), a
	ld a, #(0x80 | 15)
	out (0x99), a
	in a, (0x99)
	rra
	ld a, #0
	out (0x99), a
	ld a, #(0x80 | 15)
	ei
	out (0x99), a
	jp c, wait_vdp_ready
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1335: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1339: void VDP_CommandSetupR32()
;	---------------------------------
; Function VDP_CommandSetupR32
; ---------------------------------
_VDP_CommandSetupR32::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1341: VDP_CommandWait();
	call	_VDP_CommandWait
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1342: ASM_REG_WRITE_INC(g_VDP_Command, 32, 15);
	ld a, #(32) 
	di 
	out (0x99), a 
	ld a, #((0x80 | 17)) 
	ei 
	out (0x99), a 
	ld hl, #(_g_VDP_Command) 
	ld c, #(0x9B) 
	di 
	.rept 15 -1 
	outi 
	.endm 
	ei 
	outi ; 'ei' included 
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1343: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1347: void VDP_CommandSetupR36()
;	---------------------------------
; Function VDP_CommandSetupR36
; ---------------------------------
_VDP_CommandSetupR36::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1349: VDP_CommandWait();
	call	_VDP_CommandWait
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1350: ASM_REG_WRITE_INC(g_VDP_Command + 4, 36, 11);
	ld a, #(36) 
	di 
	out (0x99), a 
	ld a, #((0x80 | 17)) 
	ei 
	out (0x99), a 
	ld hl, #(_g_VDP_Command + 4) 
	ld c, #(0x9B) 
	di 
	.rept 11 -1 
	outi 
	.endm 
	ei 
	outi ; 'ei' included 
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1351: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1357: void VDP_CommandWriteLoop(const u8* addr) __FASTCALL __PRESERVES(d, e, iyl, iyh)
;	---------------------------------
; Function VDP_CommandWriteLoop
; ---------------------------------
_VDP_CommandWriteLoop::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1395: __endasm;
	ld a, #(0x80 | 44)
	di
	out (0x99), a
	ld a, #(0x80 | 17)
	out (0x99), a
	ld a, #2
	out (0x99), a
	ld a, #(0x80 | 15)
	out (0x99), a
	inc hl
	ld c, #0x9B
write_loop:
	in a, (0x99)
	rra
	jp nc, write_finished
	outi
	jp write_loop
write_finished:
	xor a
	out (0x99), a
	ld a, #(0x80 | 15)
	ei
	out (0x99), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1396: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1455: void VDP_Initialize()
;	---------------------------------
; Function VDP_Initialize
; ---------------------------------
_VDP_Initialize::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1463: __endasm;
	ld hl, #0xF3DF
	ld de, #_g_VDP_REGSAV+0
	ld bc, #8
	ldir
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1472: __endasm;
	ld hl, #0xFFE7
	ld de, #_g_VDP_REGSAV+8
	ld bc, #16
	ldir
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1486: g_VDPInitilized = TRUE;
	ld	hl, #_g_VDPInitilized
	ld	(hl), #0x01
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1488: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1496: void VDP_SetMode(const u8 mode)
;	---------------------------------
; Function VDP_SetMode
; ---------------------------------
_VDP_SetMode::
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1499: if (!g_VDPInitilized)
	ld	a, (_g_VDPInitilized+0)
	or	a, a
	jr	nz, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1500: VDP_Initialize();
	push	bc
	call	_VDP_Initialize
	pop	bc
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1507: g_VDP_Data.Mode = mode;
	ld	hl, #_g_VDP_Data
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1508: switch (mode)
	ld	a,c
	ld	(hl),a
	sub	a, #0x06
	jr	z, 00104$
	ld	a, c
	sub	a, #0x0a
	jr	nz, 00121$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1568: case VDP_MODE_SCREEN9_40: // @todo Further setting needed?
00104$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1569: VDP_SetModeGraphic4();
	push	bc
	call	_VDP_SetModeGraphic4
	pop	bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:710: inline void VDP_EnableDisplay(bool enable) { VDP_RegWriteBakMask(1, (u8)~R01_BL, enable ? R01_BL : 0); }
00121$:
	push	bc
	ld	a, #0x40
	push	af
	inc	sp
	ld	l, #0xbf
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:717: inline void VDP_EnableVBlank(bool enable) { VDP_RegWriteBakMask(1, (u8)~R01_IE0, enable ? R01_IE0 : 0); }
	ld	a, #0x20
	push	af
	inc	sp
	ld	l, #0xdf
	ld	a, #0x01
	call	_VDP_RegWriteBakMask
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:750: inline void VDP_EnableSprite(u8 enable) { VDP_RegWriteBakMask(8, (u8)~R08_SPD, !enable ? R08_SPD : 0); }
	ld	a, #0x02
	push	af
	inc	sp
	ld	l, #0xfd
	ld	a, #0x08
	call	_VDP_RegWriteBakMask
	pop	bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:499: return mode >= VDP_MODE_GRAPHIC4;
	ld	a, c
	sub	a, #0x06
	ld	a, #0x00
	rla
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1635: if (VDP_IsBitmapMode(mode)) // Activate 212 lines for bitmap mode
	xor	a,#0x01
	jr	z, 00107$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:839: inline void VDP_SetLineCount(u8 lines) { VDP_RegWriteBakMask(9, (u8)~R09_LN, lines); }
	ld	a, #0x80
	push	af
	inc	sp
	ld	l, #0x7f
	ld	a, #0x09
	call	_VDP_RegWriteBakMask
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1636: VDP_SetLineCount(VDP_LINE_212);
	jp	00126$
00107$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:839: inline void VDP_SetLineCount(u8 lines) { VDP_RegWriteBakMask(9, (u8)~R09_LN, lines); }
	xor	a, a
	push	af
	inc	sp
	ld	l, #0x7f
	ld	a, #0x09
	call	_VDP_RegWriteBakMask
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:854: inline void VDP_SetInterlace(bool enable) { VDP_RegWriteBakMask(9, (u8)~R09_IL, enable ? R09_IL : 0); }
00126$:
	xor	a, a
	push	af
	inc	sp
	ld	l, #0xf7
	ld	a, #0x09
	call	_VDP_RegWriteBakMask
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:846: inline void VDP_SetPageAlternance(bool enable) { VDP_RegWriteBakMask(9, (u8)~R09_EO, enable ? R09_EO : 0); }
	xor	a, a
	push	af
	inc	sp
	ld	l, #0xfb
	ld	a, #0x09
	call	_VDP_RegWriteBakMask
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1640: VDP_SetPageAlternance(FALSE);
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1643: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1649: u8 VDP_GetVersion() __NAKED
;	---------------------------------
; Function VDP_GetVersion
; ---------------------------------
_VDP_GetVersion::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1718: __endasm;
VDP_GetVersionAsm:
	call VDP_IsTMS9918A
	ret z
	ld a, #1
	di
	out (0x99), a
	ld a, #(0x80 | 15)
	out (0x99), a
	in a, (0x99)
	and #0b00111110
	rrca
	ex af, af'					; '
	xor a
	out (0x99), a
	ld a, #(0x80 | 15)
	ei
	out (0x99), a
	ex af, af'					; '
	ret nz
	inc a
	ret
VDP_IsTMS9918A:
	xor a
	di
	out (0x99), a
	ld a, #(0x80 | 15)
	out (0x99), a
	in a, (0x99)
VDP_IsTMS9918A_Wait:
	in a,(0x99)
	and a
	jp p, VDP_IsTMS9918A_Wait
	ld a, #2
	out (0x99), a
	ld a, #(0x80 | 15)
	out (0x99), a
	in a, (0x99)
	ex af, af'					; '
	xor a
	out (0x99), a
	ld a, #(0x80 | 15)
	out (0x99), a
	ld a, (0xF3E6)
	out (0x99), a
	ld a, #(0x80 | 7)
	ei
	out (0x99), a
	ex af, af'					; '
	and #0b01000000
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1719: }
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1727: void VDP_RegWrite(u8 reg, u8 value) __PRESERVES(b, c, d, e, iyl, iyh)
;	---------------------------------
; Function VDP_RegWrite
; ---------------------------------
_VDP_RegWrite::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1741: __endasm;
	ld h, a
	ld a, l
	di
	out (0x99), a
	ld a, h
	add #0x80
	ei
	out (0x99), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1742: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1750: void VDP_RegWriteBak(u8 reg, u8 value) __PRESERVES(d, e, iyl, iyh)
;	---------------------------------
; Function VDP_RegWriteBak
; ---------------------------------
_VDP_RegWriteBak::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1770: __endasm;
	ld c, a
	ld a, l
	ld b, #0
	ld hl, #_g_VDP_REGSAV
	add hl, bc
	ld (hl), a
	di
	out (0x99), a
	ld a, c
	add #0x80
	ei
	out (0x99), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1771: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1780: void VDP_RegWriteBakMask(u8 reg, u8 mask, u8 flag)
;	---------------------------------
; Function VDP_RegWriteBakMask
; ---------------------------------
_VDP_RegWriteBakMask::
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	c, a
	ld	e, l
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1782: u8 value = g_VDP_REGSAV[reg];
	ld	hl, #_g_VDP_REGSAV+0
	ld	a, c
	add	a, l
	ld	l, a
	ld	a, #0x00
	adc	a, h
	ld	h, a
	ld	a, (hl)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1783: value &= mask;
	and	a, e
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1784: value |= flag;
	or	a, 4 (ix)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1785: VDP_RegWriteBak(reg, value);
	ld	l, a
	ld	a, c
	call	_VDP_RegWriteBak
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1786: }
	pop	ix
	pop	hl
	inc	sp
	jp	(hl)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1790: u8 VDP_ReadDefaultStatus() __NAKED __PRESERVES(b, c, d, e, h, l, iyl, iyh)
;	---------------------------------
; Function VDP_ReadDefaultStatus
; ---------------------------------
_VDP_ReadDefaultStatus::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1795: __endasm;
	in a, (0x99)
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1796: }
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1802: void VDP_SetPage(u8 page)
;	---------------------------------
; Function VDP_SetPage
; ---------------------------------
_VDP_SetPage::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1804: u8 reg = page << 5;
	rrca
	rrca
	rrca
	and	a, #0xe0
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1805: reg |= 0b11111;
	or	a, #0x1f
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1806: VDP_RegWriteBak(2, reg);
	ld	l, a
	ld	a, #0x02
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1807: }
	jp	_VDP_RegWriteBak
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1813: void VDP_SetLayoutTable(VADDR addr)
;	---------------------------------
; Function VDP_SetLayoutTable
; ---------------------------------
_VDP_SetLayoutTable::
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	de
	ld	-2 (ix), l
	ld	-1 (ix), h
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1815: g_ScreenLayoutLow = (u16)addr;
	pop	hl
	push	hl
	ld	(_g_ScreenLayoutLow), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1818: reg = (u8)(addr >> 10);
	ld	e, -3 (ix)
	ld	d, -2 (ix)
	ld	c, -1 (ix)
	ld	b, #0x02
00149$:
	srl	c
	rr	d
	rr	e
	djnz	00149$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1820: switch (g_VDP_Data.Mode)
	ld	a, (#_g_VDP_Data + 0)
	cp	a, #0x04
	jr	z, 00101$
	cp	a, #0x06
	jr	z, 00105$
	cp	a, #0x07
	jr	z, 00105$
	cp	a, #0x08
	jr	z, 00103$
	cp	a, #0x09
	jr	z, 00103$
	jp	00106$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1822: case VDP_MODE_TEXT2:
00101$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1823: reg |= 0b11;
	ld	a, e
	or	a, #0x03
	ld	e, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1824: break;
	jp	00106$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1826: case VDP_MODE_GRAPHIC7:
00103$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1832: reg >>= 1;
	srl	e
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1834: case VDP_MODE_GRAPHIC5:
00105$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1835: reg |= 0b11111;
	ld	a, e
	or	a, #0x1f
	ld	e, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1837: };	
00106$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1839: VDP_RegWrite(2, reg);
	ld	l, e
	ld	a, #0x02
	call	_VDP_RegWrite
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1842: g_ScreenLayoutHigh = addr >> 16;
	ld	a, -2 (ix)
	ld	(#_g_ScreenLayoutHigh), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1844: }
	ld	sp, ix
	pop	ix
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1848: void VDP_SetColorTable(VADDR addr)
;	---------------------------------
; Function VDP_SetColorTable
; ---------------------------------
_VDP_SetColorTable::
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
	ld	c, l
	ld	b, h
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1850: g_ScreenColorLow = (u16)addr;
	ld	(_g_ScreenColorLow), de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1853: reg = (u8)(addr >> 6);
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, hl
	ld	-1 (ix), h
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1854: switch (g_VDP_Data.Mode)
	ld	a, (#_g_VDP_Data + 0)
	cp	a, #0x03
	jr	z, 00103$
	cp	a, #0x04
	jr	z, 00101$
	cp	a, #0x05
	jr	z, 00103$
	jp	00104$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1857: case VDP_MODE_TEXT2:
00101$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1858: reg |= 0b111;
	ld	a, -1 (ix)
	or	a, #0x07
	ld	-1 (ix), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1859: break;
	jp	00104$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1873: case VDP_MODE_GRAPHIC2:
00103$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1874: reg |= 0b1111111;
	ld	a, -1 (ix)
	or	a, #0x7f
	ld	-1 (ix), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1876: };	
00104$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1877: VDP_RegWrite(3, reg);
	ld	l, -1 (ix)
	ld	a, #0x03
	call	_VDP_RegWrite
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1880: reg = (u8)(addr >> 14);
	ld	-4 (ix), d
	ld	-3 (ix), c
	ld	-2 (ix), b
	ld	-1 (ix), #0x00
	ld	a, #0x06
00134$:
	srl	-2 (ix)
	rr	-3 (ix)
	rr	-4 (ix)
	dec	a
	jr	nz, 00134$
	ld	l, -4 (ix)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1881: VDP_RegWrite(10, reg);
	ld	a, #0x0a
	call	_VDP_RegWrite
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1883: g_ScreenColorHigh = addr >> 16;
	ld	hl, #_g_ScreenColorHigh
	ld	(hl), c
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1885: }
	ld	sp, ix
	pop	ix
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1889: void VDP_SetPatternTable(VADDR addr)
;	---------------------------------
; Function VDP_SetPatternTable
; ---------------------------------
_VDP_SetPatternTable::
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	de
	ld	-2 (ix), l
	ld	-1 (ix), h
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1891: g_ScreenPatternLow = (u16)addr;
	pop	hl
	push	hl
	ld	(_g_ScreenPatternLow), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1894: reg = (u8)(addr >> 11);
	ld	e, -3 (ix)
	ld	d, -2 (ix)
	ld	c, -1 (ix)
	ld	b, #0x03
00114$:
	srl	c
	rr	d
	rr	e
	djnz	00114$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1895: switch (g_VDP_Data.Mode)
	ld	a, (#_g_VDP_Data + 0)
	cp	a, #0x03
	jr	z, 00102$
	cp	a, #0x05
	jr	nz, 00103$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1908: case VDP_MODE_GRAPHIC2:
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1909: reg |= 0b11;
	ld	a, e
	or	a, #0x03
	ld	e, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1910: };
00103$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1911: VDP_RegWrite(4, reg);
	ld	l, e
	ld	a, #0x04
	call	_VDP_RegWrite
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1914: g_ScreenPatternHigh = addr >> 16;
	ld	a, -2 (ix)
	ld	(#_g_ScreenPatternHigh), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.c:1916: }
	ld	sp, ix
	pop	ix
	ret
	.area _CODE
	.area _INITIALIZER
__xinit__g_VDPInitilized:
	.db #0x00	; 0
	.area _CABS (ABS)
