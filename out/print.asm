;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.6.0 #16555 (MINGW64)
;--------------------------------------------------------
	.module print
	
	.optsdcc -mz80 sdcccall(1)
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _Print_InitColorBuffer
	.globl _Print_MergeColor
	.globl _VDP_CommandWriteLoop
	.globl _VDP_CommandSetupR36
	.globl _VDP_CommandWait
	.globl _g_PrintData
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
	.globl _g_HexChar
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
	.globl _Print_Initialize
	.globl _Print_SetMode
	.globl _Print_SetFont
	.globl _Print_SetColor
	.globl _Print_SetBitmapFont
	.globl _DrawChar_4B
	.globl _DrawChar_Trans
	.globl _Print_Clear
	.globl _Print_Backspace
	.globl _Print_DrawChar
	.globl _Print_DrawCharX
	.globl _Print_DrawText
	.globl _Print_DrawBin8
	.globl _Print_DrawHex8
	.globl _Print_DrawHex16
	.globl _Print_DrawHex32
	.globl _Print_DrawInt
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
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
_g_PrintData::
	.ds 39
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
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
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:129: u8 Print_MergeColor(u8 color)
;	---------------------------------
; Function Print_MergeColor
; ---------------------------------
_Print_MergeColor::
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:483: inline u8 VDP_GetMode() { return g_VDP_Data.Mode; }
	ld	a, (#_g_VDP_Data + 0)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:131: switch (VDP_GetMode())
	cp	a, #0x06
	jr	nz, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:134: case VDP_MODE_GRAPHIC4: return (color & 0x0F) << 4 | (color & 0x0F);
	ld	a, c
	and	a, #0x0f
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	ld	b, a
	ld	a, c
	and	a, #0x0f
	or	a, b
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:145: }
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:146: return color;
	ld	a, c
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:147: }
	ret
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
_g_HexChar:
	.db #0x30	; 48	'0'
	.db #0x31	; 49	'1'
	.db #0x32	; 50	'2'
	.db #0x33	; 51	'3'
	.db #0x34	; 52	'4'
	.db #0x35	; 53	'5'
	.db #0x36	; 54	'6'
	.db #0x37	; 55	'7'
	.db #0x38	; 56	'8'
	.db #0x39	; 57	'9'
	.db #0x41	; 65	'A'
	.db #0x42	; 66	'B'
	.db #0x43	; 67	'C'
	.db #0x44	; 68	'D'
	.db #0x45	; 69	'E'
	.db #0x46	; 70	'F'
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:158: bool Print_Initialize()
;	---------------------------------
; Function Print_Initialize
; ---------------------------------
_Print_Initialize::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:160: Print_SetColor(0xF, 0x0);
	ld	l, #0x00
	ld	a, #0x0f
	call	_Print_SetColor
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:268: PRINT_DATA.CursorX = x;
	ld	hl, #0x0000
	ld	((_g_PrintData + 5)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:269: PRINT_DATA.CursorY = y;
	ld	hl, #_g_PrintData + 7
	ld	(hl), #0x00
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:483: inline u8 VDP_GetMode() { return g_VDP_Data.Mode; }
	ld	a, (#_g_VDP_Data + 0)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:169: switch (VDP_GetMode()) // Screen mode specific initialization
	cp	a, #0x06
	jr	nz, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:303: inline void Print_SetTabSize(u8 size) { PRINT_DATA.TabSize = size; }
	ld	hl, #_g_PrintData + 4
	ld	(hl), #0x18
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:213: PRINT_DATA.ScreenWidth = 256;
	ld	hl, #0x0100
	ld	((_g_PrintData + 16)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:214: break;
	jp	00103$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:236: default:
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:238: return FALSE;
	xor	a, a
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:239: }
00103$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:243: return TRUE;
	ld	a, #0x01
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:244: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:248: void Print_SetMode(u8 mode)
;	---------------------------------
; Function Print_SetMode
; ---------------------------------
_Print_SetMode::
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:250: PRINT_DATA.SourceMode = mode;
	ld	hl, #_g_PrintData + 15
	rrd
	ld	a, c
	rld
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:252: switch (PRINT_DATA.SourceMode)
	ld	a, (hl)
	and	a, #0x0f
	jr	z, 00101$
	cp	a, #0x01
	jr	z, 00105$
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:255: case PRINT_MODE_BITMAP:
00101$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:483: inline u8 VDP_GetMode() { return g_VDP_Data.Mode; }
	ld	a, (#_g_VDP_Data + 0)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:257: switch (VDP_GetMode()) // Screen mode specific initialization
	cp	a, #0x06
	jr	z, 00103$
	cp	a, #0x08
	ret	nz
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:266: case VDP_MODE_GRAPHIC6:
00103$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:267: PRINT_DATA.DrawChar = DrawChar_4B;
	ld	hl, #_DrawChar_4B
	ld	((_g_PrintData + 13)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:276: break;
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:279: case PRINT_MODE_BITMAP_TRANS:
00105$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:281: PRINT_DATA.DrawChar = DrawChar_Trans;
	ld	hl, #_DrawChar_Trans
	ld	((_g_PrintData + 13)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:322: };
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:323: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:328: void Print_SetFont(const u8* font)
;	---------------------------------
; Function Print_SetFont
; ---------------------------------
_Print_SetFont::
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	push	af
	ex	de, hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:330: if (font == NULL) // Use Bios font (if any)
	ld	a, d
	or	a, e
	jr	nz, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:331: Print_SetFontEx(8, 8, 6, 8, 1, 255, (const u8*)g_CGTABL + 8);
	ld	bc, (_g_CGTABL)
	ld	hl, #0x0008
	add	hl, bc
	ex	de, hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:242: PRINT_DATA.PatternX     = patternX;
	ld	hl, #_g_PrintData
	ld	(hl), #0x08
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:243: PRINT_DATA.PatternY     = patternY;
	ld	bc, #_g_PrintData + 1
	ld	a, #0x08
	ld	(bc), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:244: PRINT_DATA.UnitX        = sizeX;
	ld	hl, #_g_PrintData + 2
	ld	(hl), #0x06
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:245: PRINT_DATA.UnitY        = sizeY;
	ld	hl, #_g_PrintData + 3
	ld	(hl), #0x08
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:246: PRINT_DATA.CharFirst    = firstChr;
	ld	hl, #_g_PrintData + 10
	ld	(hl), #0x01
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:247: PRINT_DATA.CharLast     = lastChr;
	ld	hl, #_g_PrintData + 11
	ld	(hl), #0xff
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:248: PRINT_DATA.CharCount    = lastChr - firstChr + 1;
	ld	hl, #_g_PrintData + 12
	ld	(hl), #0xff
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:249: PRINT_DATA.FontPatterns = patterns;
	ld	((_g_PrintData + 18)), de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:250: PRINT_DATA.FontAddr     = PRINT_DATA.FontPatterns - (firstChr * PRINT_DATA.PatternY); // pre-compute address of the virtual index 0 character (used to quick drawing in PutChar_GX functions)
	ld	a, (bc)
	ld	c, a
	ld	a, e
	sub	a, c
	ld	l, a
	ld	a, d
	sbc	a, #0x00
	ld	h, a
	ld	((_g_PrintData + 20)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:331: Print_SetFontEx(8, 8, 6, 8, 1, 255, (const u8*)g_CGTABL + 8);
	jp	00106$
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:333: Print_SetFontEx(font[0] >> 4, font[0] & 0x0F, font[1] >> 4, font[1] & 0x0F, font[2], font[3], font+4);
	ld	hl, #0x0004
	add	hl, de
	ld	c, l
	ld	b, h
	ld	l, e
	ld	h, d
	inc	hl
	inc	hl
	inc	hl
	ld	a, (hl)
	ld	-4 (ix), a
	ld	l, e
	ld	h, d
	inc	hl
	inc	hl
	ld	a, (hl)
	ld	-3 (ix), a
	ld	l, e
	ld	h, d
	inc	hl
	ld	l, (hl)
	ld	a, l
	and	a, #0x0f
	ld	-2 (ix), a
	ld	a, l
	rlca
	rlca
	rlca
	rlca
	and	a, #0x0f
	ld	-1 (ix), a
	ld	a, (de)
	push	af
	and	a, #0x0f
	ld	e, a
	pop	af
	rlca
	rlca
	rlca
	rlca
	and	a, #0x0f
	ld	d, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:242: PRINT_DATA.PatternX     = patternX;
	ld	hl, #_g_PrintData
	ld	(hl), d
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:243: PRINT_DATA.PatternY     = patternY;
	ld	hl, #_g_PrintData + 1
	ld	(hl), e
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:244: PRINT_DATA.UnitX        = sizeX;
	ld	de, #_g_PrintData + 2
	ld	a, -1 (ix)
	ld	(de), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:245: PRINT_DATA.UnitY        = sizeY;
	ld	de, #_g_PrintData + 3
	ld	a, -2 (ix)
	ld	(de), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:246: PRINT_DATA.CharFirst    = firstChr;
	ld	de, #_g_PrintData + 10
	ld	a, -3 (ix)
	ld	(de), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:247: PRINT_DATA.CharLast     = lastChr;
	ld	de, #_g_PrintData + 11
	ld	a, -4 (ix)
	ld	(de), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:248: PRINT_DATA.CharCount    = lastChr - firstChr + 1;
	ld	de, #_g_PrintData + 12
	ld	a, -4 (ix)
	sub	a, -3 (ix)
	inc	a
	ld	(de), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:249: PRINT_DATA.FontPatterns = patterns;
	ld	((_g_PrintData + 18)), bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:250: PRINT_DATA.FontAddr     = PRINT_DATA.FontPatterns - (firstChr * PRINT_DATA.PatternY); // pre-compute address of the virtual index 0 character (used to quick drawing in PutChar_GX functions)
	ld	e, (hl)
	push	bc
	ld	h, -3 (ix)
	ld	l, #0x00
	ld	d, l
	ld	b, #0x08
00116$:
	add	hl, hl
	jr	nc, 00117$
	add	hl, de
00117$:
	djnz	00116$
	pop	bc
	ld	a, c
	sub	a, l
	ld	l, a
	ld	a, b
	sbc	a, h
	ld	h, a
	ld	((_g_PrintData + 20)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:333: Print_SetFontEx(font[0] >> 4, font[0] & 0x0F, font[1] >> 4, font[1] & 0x0F, font[2], font[3], font+4);
00106$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:334: }
	ld	sp, ix
	pop	ix
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:339: void Print_InitColorBuffer(u8 t, u8 b)
;	---------------------------------
; Function Print_InitColorBuffer
; ---------------------------------
_Print_InitColorBuffer::
	ld	c, a
	ld	b, l
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:483: inline u8 VDP_GetMode() { return g_VDP_Data.Mode; }
	ld	a, (#_g_VDP_Data + 0)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:342: switch (VDP_GetMode())
	cp	a, #0x06
	ret	nz
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:351: PRINT_DATA.Buffer[0] = (b << 4) | b;	// [ 0, 0 ]
	ld	a, b
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	ld	e, a
	or	a, b
	ld	hl, #(_g_PrintData + 22)
	ld	(hl), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:352: PRINT_DATA.Buffer[1] = (b << 4) | t;	// [ 0, 1 ]
	inc	hl
	ld	a, e
	or	a, c
	ld	(hl), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:353: PRINT_DATA.Buffer[2] = (t << 4) | b;	// [ 1, 0 ]
	inc	hl
	ld	a, c
	add	a, a
	add	a, a
	add	a, a
	add	a, a
	ld	e, a
	or	a, b
	ld	(hl), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:354: PRINT_DATA.Buffer[3] = (t << 4) | t;	// [ 1, 1 ]
	inc	hl
	ld	a, e
	or	a, c
	ld	(hl), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:389: }	
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:390: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:397: void Print_SetColor(u8 text, u8 bg)
;	---------------------------------
; Function Print_SetColor
; ---------------------------------
_Print_SetColor::
	ld	c, a
	ld	e, l
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:483: inline u8 VDP_GetMode() { return g_VDP_Data.Mode; }
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:499: return mode >= VDP_MODE_GRAPHIC4;
	ld	a, (#_g_VDP_Data+0)
	sub	a, #0x06
	ld	a, #0x00
	rla
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:399: if (VDP_IsBitmapMode(VDP_GetMode())) // Bitmap mode
	xor	a,#0x01
	ret	z
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:407: PRINT_DATA.TextColor = t;
	ld	hl, #(_g_PrintData + 8)
	ld	(hl), c
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:419: PRINT_DATA.BGColor = b;
	inc	hl
	ld	(hl), e
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:421: Print_InitColorBuffer(t, b);
	ld	l, e
	ld	a, c
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:465: }
	jp	_Print_InitColorBuffer
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:579: void Print_SetBitmapFont(const u8* font)
;	---------------------------------
; Function Print_SetBitmapFont
; ---------------------------------
_Print_SetBitmapFont::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:581: Print_SetFont(font);
	call	_Print_SetFont
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:582: Print_SetMode(PRINT_MODE_BITMAP);
	xor	a, a
	call	_Print_SetMode
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:583: Print_Initialize();
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:584: }
	jp	_Print_Initialize
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:619: void DrawChar_4B(u8 chr)
;	---------------------------------
; Function DrawChar_4B
; ---------------------------------
_DrawChar_4B::
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	ld	e, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:621: const u8* patterns = PRINT_DATA.FontAddr + chr * PRINT_H(PRINT_DATA.PatternY); // Get character patterns' base address
	ld	bc, (#_g_PrintData + 20)
	ld	d, #0x00
	ex	de, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ex	de, hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:625: u8* l = (u8*)g_HeapStartAddress;
	ld	bc, (_g_HeapStartAddress)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:626: for (u8 j = 0; j < PRINT_H(PRINT_DATA.PatternY); ++j) // Unpack each 6/8-bits line to buffer and send it to VRAM
	ld	-1 (ix), #0x00
00105$:
	ld	a, -1 (ix)
	sub	a, #0x08
	jr	nc, 00101$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:631: u8 f = patterns[j];
	ld	l, -1 (ix)
	ld	h, #0x00
	add	hl, de
	ld	a, (hl)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:632: *l++ = PRINT_DATA.Buffer[f >> 6];
	ld	-2 (ix), a
	rlca
	rlca
	and	a, #0x03
	add	a, #<((_g_PrintData + 22))
	ld	l, a
	ld	a, #0x00
	adc	a, #>((_g_PrintData + 22))
	ld	h, a
	ld	a, (hl)
	ld	(bc), a
	inc	bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:633: *l++ = PRINT_DATA.Buffer[(f >> 4) & 0x03];
	ld	a, -2 (ix)
	rlca
	rlca
	rlca
	rlca
	and	a, #0x3
	add	a, #<((_g_PrintData + 22))
	ld	l, a
	ld	a, #0x00
	adc	a, #>((_g_PrintData + 22))
	ld	h, a
	ld	a, (hl)
	ld	(bc), a
	inc	bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:634: *l++ = PRINT_DATA.Buffer[(f >> 2) & 0x03];
	ld	a, -2 (ix)
	rrca
	rrca
	and	a, #0x3
	add	a, #<((_g_PrintData + 22))
	ld	l, a
	ld	a, #0x00
	adc	a, #>((_g_PrintData + 22))
	ld	h, a
	ld	a, (hl)
	ld	(bc), a
	inc	bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:636: *l++ = PRINT_DATA.Buffer[f & 0x03];
	ld	a, -2 (ix)
	and	a, #0x03
	add	a, #<((_g_PrintData + 22))
	ld	l, a
	ld	a, #0x00
	adc	a, #>((_g_PrintData + 22))
	ld	h, a
	ld	a, (hl)
	ld	(bc), a
	inc	bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:626: for (u8 j = 0; j < PRINT_H(PRINT_DATA.PatternY); ++j) // Unpack each 6/8-bits line to buffer and send it to VRAM
	inc	-1 (ix)
	jp	00105$
00101$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:639: VDP_CommandHMMC((u8*)g_HeapStartAddress, PRINT_DATA.CursorX, PRINT_DATA.CursorY, DATA_LEN, PRINT_H(PRINT_DATA.PatternY));
	ld	hl, #_g_PrintData + 7
	ld	c, (hl)
	ld	b, #0x00
	ld	hl, (#_g_PrintData + 5)
	ld	de, (_g_HeapStartAddress)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:23: g_VDP_Command.DX = dx;
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:24: g_VDP_Command.DY = dy;
	ld	((_g_VDP_Command + 6)), bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:25: g_VDP_Command.NX = nx;
	ld	hl, #0x0008
	ld	((_g_VDP_Command + 8)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:26: g_VDP_Command.NY = ny;
	ld	((_g_VDP_Command + 10)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:27: g_VDP_Command.CLR = *addr;
	ld	a, (de)
	ld	(#(_g_VDP_Command + 12)), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:28: g_VDP_Command.ARG = arg; 
	ld	hl, #_g_VDP_Command + 13
	ld	(hl), #0x00
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:29: g_VDP_Command.CMD = VDP_CMD_HMMC;
	ld	hl, #_g_VDP_Command + 14
	ld	(hl), #0xf0
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:30: VDP_CommandSetupR36();
	push	de
	call	_VDP_CommandSetupR36
	pop	de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:31: VDP_CommandWriteLoop(addr);
	ex	de, hl
	call	_VDP_CommandWriteLoop
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:639: VDP_CommandHMMC((u8*)g_HeapStartAddress, PRINT_DATA.CursorX, PRINT_DATA.CursorY, DATA_LEN, PRINT_H(PRINT_DATA.PatternY));
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:640: }
	ld	sp, ix
	pop	ix
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:671: void DrawChar_Trans(u8 chr)
;	---------------------------------
; Function DrawChar_Trans
; ---------------------------------
_DrawChar_Trans::
	push	ix
	ld	ix,	#0
	add	ix, sp
	push	af
	ld	e, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:673: const u8* patterns = PRINT_DATA.FontAddr + chr * PRINT_H(PRINT_DATA.PatternY); // Get character patterns' base address
	ld	bc, (#_g_PrintData + 20)
	ld	d, #0x00
	ex	de, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ex	(sp), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:732: g_VDP_Command.DY = PRINT_DATA.CursorY;
	ld	hl, #_g_PrintData + 7
	ld	l, (hl)
	ld	h, #0x00
	ld	((_g_VDP_Command + 6)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:733: g_VDP_Command.ARG = 0;
	ld	hl, #_g_VDP_Command + 13
	ld	(hl), #0x00
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:734: g_VDP_Command.CMD = VDP_CMD_PSET + 0;
	ld	hl, #_g_VDP_Command + 14
	ld	(hl), #0x50
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:736: g_VDP_Command.CLR = PRINT_DATA.TextColor;
	ld	a, (#_g_PrintData + 8)
	ld	(#(_g_VDP_Command + 12)), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:738: for (u8 j = 0; j < PRINT_H(PRINT_DATA.PatternY); ++j)
	ld	c, #0x00
00119$:
	ld	a, c
	sub	a, #0x08
	jp	nc, 00121$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:743: g_VDP_Command.DX = PRINT_DATA.CursorX;
	ld	hl, (#_g_PrintData + 5)
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:745: u8 f = patterns[j];
	pop	hl
	push	hl
	ld	b, #0x00
	add	hl, bc
	ld	b, (hl)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:746: if (f & BIT_7) VDP_CommandSetupR36(); g_VDP_Command.DX++;
	bit	7, b
	jr	z, 00102$
	push	bc
	call	_VDP_CommandSetupR36
	pop	bc
00102$:
	ld	hl, (#(_g_VDP_Command + 4) + 0)
	inc	hl
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:747: if (f & BIT_6) VDP_CommandSetupR36(); g_VDP_Command.DX++;
	bit	6, b
	jr	z, 00104$
	push	bc
	call	_VDP_CommandSetupR36
	pop	bc
00104$:
	ld	hl, (#(_g_VDP_Command + 4) + 0)
	inc	hl
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:748: if (f & BIT_5) VDP_CommandSetupR36(); g_VDP_Command.DX++;
	bit	5, b
	jr	z, 00106$
	push	bc
	call	_VDP_CommandSetupR36
	pop	bc
00106$:
	ld	hl, (#(_g_VDP_Command + 4) + 0)
	inc	hl
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:749: if (f & BIT_4) VDP_CommandSetupR36(); g_VDP_Command.DX++;
	bit	4, b
	jr	z, 00108$
	push	bc
	call	_VDP_CommandSetupR36
	pop	bc
00108$:
	ld	hl, (#(_g_VDP_Command + 4) + 0)
	inc	hl
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:750: if (f & BIT_3) VDP_CommandSetupR36(); g_VDP_Command.DX++;
	bit	3, b
	jr	z, 00110$
	push	bc
	call	_VDP_CommandSetupR36
	pop	bc
00110$:
	ld	hl, (#(_g_VDP_Command + 4) + 0)
	inc	hl
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:751: if (f & BIT_2) VDP_CommandSetupR36(); g_VDP_Command.DX++;
	bit	2, b
	jr	z, 00112$
	push	bc
	call	_VDP_CommandSetupR36
	pop	bc
00112$:
	ld	hl, (#(_g_VDP_Command + 4) + 0)
	inc	hl
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:752: if (f & BIT_1) VDP_CommandSetupR36(); g_VDP_Command.DX++;
	bit	1, b
	jr	z, 00114$
	push	bc
	call	_VDP_CommandSetupR36
	pop	bc
00114$:
	ld	hl, (#(_g_VDP_Command + 4) + 0)
	inc	hl
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:753: if (f & BIT_0) VDP_CommandSetupR36();
	bit	0, b
	jr	z, 00116$
	push	bc
	call	_VDP_CommandSetupR36
	pop	bc
00116$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:754: g_VDP_Command.DY++;
	ld	hl, (#(_g_VDP_Command + 6) + 0)
	inc	hl
	ld	((_g_VDP_Command + 6)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:738: for (u8 j = 0; j < PRINT_H(PRINT_DATA.PatternY); ++j)
	inc	c
	jp	00119$
00121$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:756: }
	ld	sp, ix
	pop	ix
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1096: void Print_Clear()
;	---------------------------------
; Function Print_Clear
; ---------------------------------
_Print_Clear::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:483: inline u8 VDP_GetMode() { return g_VDP_Data.Mode; }
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:499: return mode >= VDP_MODE_GRAPHIC4;
	ld	a, (#_g_VDP_Data+0)
	sub	a, #0x06
	ld	a, #0x00
	rla
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1098: if (VDP_IsBitmapMode(VDP_GetMode())) // Bitmap mode
	xor	a,#0x01
	ret	z
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1101: u8 color = Print_MergeColor(PRINT_DATA.BGColor);
	ld	a, (#_g_PrintData + 9)
	call	_Print_MergeColor
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1102: VDP_CommandHMMV(0, 0, PRINT_DATA.ScreenWidth, 212, color); // @todo Check the 192/212 lines parameter
	ld	de, (#_g_PrintData + 16)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:167: g_VDP_Command.DX = dx; 
	ld	hl, #0x0000
	ld	((_g_VDP_Command + 4)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:168: g_VDP_Command.DY = dy; 
	ld	((_g_VDP_Command + 6)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:169: g_VDP_Command.NX = nx; 
	ld	((_g_VDP_Command + 8)), de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:170: g_VDP_Command.NY = ny; 
	ld	l, #0xd4
	ld	((_g_VDP_Command + 10)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:171: g_VDP_Command.CLR = col; 
	ld	hl, #(_g_VDP_Command + 12)
	ld	(hl), c
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:172: g_VDP_Command.ARG = arg; 
	ld	hl, #_g_VDP_Command + 13
	ld	(hl), #0x00
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:173: g_VDP_Command.CMD = VDP_CMD_HMMV;
	ld	hl, #_g_VDP_Command + 14
	ld	(hl), #0xc0
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:174: VDP_CommandSetupR36();
	call	_VDP_CommandSetupR36
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1103: VDP_CommandWait();
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1112: }
	jp	_VDP_CommandWait
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1117: void Print_Backspace(u8 num)
;	---------------------------------
; Function Print_Backspace
; ---------------------------------
_Print_Backspace::
	push	ix
	ld	ix,	#0
	add	ix, sp
	dec	sp
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:483: inline u8 VDP_GetMode() { return g_VDP_Data.Mode; }
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp.h:499: return mode >= VDP_MODE_GRAPHIC4;
	ld	a, (#_g_VDP_Data+0)
	sub	a, #0x06
	ld	a, #0x00
	rla
	xor	a, #0x01
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1120: if (VDP_IsBitmapMode(VDP_GetMode())) // Bitmap mode
	ld	e, a
	or	a, a
	jr	z, 00110$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1123: u16 x = PRINT_W(PRINT_DATA.UnitX) * num;
	ld	l, c
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ex	de, hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1124: if (x >  PRINT_DATA.CursorX)
	ld	hl, (#(_g_PrintData + 5) + 0)
	ld	a, l
	sub	a, e
	ld	a, h
	sbc	a, d
	jr	nc, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1125: x = 0;
	ld	de, #0x0000
	jp	00103$
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1127: x = PRINT_DATA.CursorX - x;
	cp	a, a
	sbc	hl, de
	ex	de, hl
00103$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1129: u8 color = Print_MergeColor(PRINT_DATA.BGColor);
	ld	a, (#_g_PrintData + 9)
	push	de
	call	_Print_MergeColor
	ld	-1 (ix), a
	pop	de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1130: VDP_CommandHMMV(x, PRINT_DATA.CursorY, x - PRINT_DATA.CursorX, PRINT_H(PRINT_DATA.UnitY), color); // @todo Check the 192/212 lines parameter
	ld	hl, (#(_g_PrintData + 5) + 0)
	ld	a, e
	sub	a, l
	ld	c, a
	ld	a, d
	sbc	a, h
	ld	b, a
	ld	hl, #_g_PrintData + 7
	ld	l, (hl)
	ld	h, #0x00
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:167: g_VDP_Command.DX = dx; 
	ld	((_g_VDP_Command + 4)), de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:168: g_VDP_Command.DY = dy; 
	ld	((_g_VDP_Command + 6)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:169: g_VDP_Command.NX = nx; 
	ld	((_g_VDP_Command + 8)), bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:170: g_VDP_Command.NY = ny; 
	ld	hl, #0x0008
	ld	((_g_VDP_Command + 10)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:171: g_VDP_Command.CLR = col; 
	ld	hl, #(_g_VDP_Command + 12)
	ld	a, -1 (ix)
	ld	(hl), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:172: g_VDP_Command.ARG = arg; 
	ld	hl, #_g_VDP_Command + 13
	ld	(hl), #0x00
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:173: g_VDP_Command.CMD = VDP_CMD_HMMV;
	ld	hl, #_g_VDP_Command + 14
	ld	(hl), #0xc0
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/vdp_inl.h:174: VDP_CommandSetupR36();
	push	de
	call	_VDP_CommandSetupR36
	pop	de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1131: PRINT_DATA.CursorX = x;
	ld	((_g_PrintData + 5)), de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1132: VDP_CommandWait();	
	call	_VDP_CommandWait
00110$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1143: }
	inc	sp
	pop	ix
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1148: void Print_DrawChar(u8 chr)
;	---------------------------------
; Function Print_DrawChar
; ---------------------------------
_Print_DrawChar::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1157: PRINT_DATA.DrawChar(chr);
	ld	hl, (#_g_PrintData + 13)
	call	___sdcc_call_hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1160: PRINT_DATA.CursorX += PRINT_W(PRINT_DATA.UnitX);
	ld	hl, (#(_g_PrintData + 5) + 0)
	ld	bc, #0x0008
	add	hl, bc
	ld	((_g_PrintData + 5)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1161: }
	ret
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1167: void Print_DrawCharX(c8 chr, u8 num)
;	---------------------------------
; Function Print_DrawCharX
; ---------------------------------
_Print_DrawCharX::
	ld	c, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1169: for (u8 i = 0; i < num; ++i)
	ld	b, #0x00
00103$:
	ld	a, b
	sub	a, l
	ret	nc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1170: Print_DrawChar(chr);
	push	hl
	push	bc
	ld	a, c
	call	_Print_DrawChar
	pop	bc
	pop	hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1169: for (u8 i = 0; i < num; ++i)
	inc	b
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1171: }
	jp	00103$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1176: void Print_DrawText(const c8* str)
;	---------------------------------
; Function Print_DrawText
; ---------------------------------
_Print_DrawText::
	ex	de, hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1178: while (*str != 0)
00107$:
	ld	a, (de)
	or	a, a
	ret	z
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1180: if (*str == '\t')
	cp	a, #0x09
	jr	nz, 00105$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:492: PRINT_DATA.CursorX += PRINT_W(PRINT_DATA.UnitX) + PRINT_DATA.TabSize - 1;
	ld	bc, (#(_g_PrintData + 5) + 0)
	ld	a, (#(_g_PrintData + 4) + 0)
	ld	h, #0x00
	add	a, #0x07
	ld	l, a
	jr	nc, 00149$
	inc	h
00149$:
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	((_g_PrintData + 5)), bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:493: PRINT_DATA.CursorX &= ~(PRINT_DATA.TabSize - 1);
	ld	hl, #(_g_PrintData + 4)
	ld	l, (hl)
	ld	h, #0x00
	dec	hl
	ld	a, l
	cpl
	ld	l, a
	ld	a, h
	cpl
	ld	h, a
	ld	a, c
	and	a, l
	ld	l, a
	ld	a, b
	and	a, h
	ld	h, a
	ld	((_g_PrintData + 5)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1181: Print_Tab();
	jp	00106$
00105$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1182: else if (*str == '\n')
	cp	a, #0x0a
	jr	nz, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:500: PRINT_DATA.CursorX = 0;
	ld	hl, #0x0000
	ld	((_g_PrintData + 5)), hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.h:501: PRINT_DATA.CursorY += PRINT_H(PRINT_DATA.UnitY);
	ld	hl, #_g_PrintData + 7
	ld	a, (hl)
	add	a, #0x08
	ld	(hl), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1183: Print_Return();
	jp	00106$
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1189: Print_DrawChar(*str);
	push	de
	call	_Print_DrawChar
	pop	de
00106$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1190: str++;
	inc	de
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1192: }
	jp	00107$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1197: void Print_DrawBin8(u8 value)
;	---------------------------------
; Function Print_DrawBin8
; ---------------------------------
_Print_DrawBin8::
	ld	e, a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1199: u8 flag = (u8)(1 << 7);
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1200: for (u8 i = 0; i < 8; ++i)
	ld	bc, #0x80
00103$:
	ld	a, b
	sub	a, #0x08
	ret	nc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1202: Print_DrawChar((value & flag) ? '1' : '0');
	ld	a, e
	and	a, c
	ld	a, #0x31
	jr	nz, 00108$
	ld	a, #0x30
00108$:
	push	bc
	push	de
	call	_Print_DrawChar
	pop	de
	pop	bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1203: flag >>= 1;
	srl	c
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1200: for (u8 i = 0; i < 8; ++i)
	inc	b
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1208: }
	jp	00103$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1213: void Print_DrawHex8(u8 value)
;	---------------------------------
; Function Print_DrawHex8
; ---------------------------------
_Print_DrawHex8::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1215: Print_DrawChar(g_HexChar[(value >> 4) & 0x000F]);
	ld	c, a
	rlca
	rlca
	rlca
	rlca
	and	a, #0xf
	ld	l, a
	ld	h, #0x00
	ld	de, #_g_HexChar
	add	hl, de
	ld	a, (hl)
	push	bc
	call	_Print_DrawChar
	pop	bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1216: Print_DrawChar(g_HexChar[value & 0x000F]);
	ld	a, c
	and	a, #0x0f
	ld	l, a
	ld	h, #0x00
	ld	de, #_g_HexChar
	add	hl, de
	ld	a, (hl)
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1220: }
	jp	_Print_DrawChar
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1225: void Print_DrawHex16(u16 value)
;	---------------------------------
; Function Print_DrawHex16
; ---------------------------------
_Print_DrawHex16::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1227: Print_DrawHex8(value >> 8);
	ld	a, h
	push	hl
	call	_Print_DrawHex8
	pop	hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1228: Print_DrawHex8((u8)value);
	ld	a, l
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1229: }
	jp	_Print_DrawHex8
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1235: void Print_DrawHex32(u32 value)
;	---------------------------------
; Function Print_DrawHex32
; ---------------------------------
_Print_DrawHex32::
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1237: Print_DrawHex16(value >> 16);
	push	hl
	push	de
	call	_Print_DrawHex16
	pop	de
	pop	bc
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1238: Print_DrawHex16((u16)value);
	ex	de, hl
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1239: }
	jp	_Print_DrawHex16
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1246: void Print_DrawInt(i32 value)
;	---------------------------------
; Function Print_DrawInt
; ---------------------------------
_Print_DrawInt::
	push	ix
	ld	ix,	#0
	add	ix, sp
	ld	iy, #-12
	add	iy, sp
	ld	sp, iy
	ld	-4 (ix), e
	ld	-3 (ix), d
	ld	-2 (ix), l
	ld	-1 (ix), h
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1253: if (value < 0)
	bit	7, -1 (ix)
	jr	z, 00102$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1255: Print_DrawChar('-');
	ld	a, #0x2d
	call	_Print_DrawChar
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1256: value = -value;
	xor	a, a
	sub	a, -4 (ix)
	ld	-4 (ix), a
	ld	a, #0x00
	sbc	a, -3 (ix)
	ld	-3 (ix), a
	ld	a, #0x00
	sbc	a, -2 (ix)
	ld	-2 (ix), a
	sbc	a, a
	sub	a, -1 (ix)
	ld	-1 (ix), a
00102$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1260: c8* ptr = str;
	ld	hl, #0
	add	hl, sp
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1261: *ptr = 0;
	ld	(hl), #0x00
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1262: while (value >= 10)
00103$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1264: *++ptr = '0' + (value % 10);
	inc	hl
	ld	c, l
	ld	b, h
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1262: while (value >= 10)
	ld	a, -4 (ix)
	sub	a, #0x0a
	ld	a, -3 (ix)
	sbc	a, #0x00
	ld	a, -2 (ix)
	sbc	a, #0x00
	ld	a, -1 (ix)
	rla
	ccf
	rra
	sbc	a, #0x80
	jr	c, 00105$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1264: *++ptr = '0' + (value % 10);
	push	bc
	push	bc
	ld	de, #0x0000
	push	de
	ld	e, #0x0a
	push	de
	ld	e, -4 (ix)
	ld	d, -3 (ix)
	ld	l, -2 (ix)
	ld	h, -1 (ix)
	call	__modslong
	pop	af
	ex	(sp),hl
	pop	iy
	pop	bc
	pop	hl
	ld	a, e
	add	a, #0x30
	ld	(bc), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1265: value /= 10;
	push	hl
	ld	de, #0x0000
	push	de
	ld	e, #0x0a
	push	de
	ld	e, -4 (ix)
	ld	d, -3 (ix)
	ld	l, -2 (ix)
	ld	h, -1 (ix)
	call	__divslong
	pop	af
	pop	af
	ld	-4 (ix), e
	ld	-3 (ix), d
	ld	-2 (ix), l
	ld	-1 (ix), h
	pop	hl
	jp	00103$
00105$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1267: *++ptr = '0' + value;
	ld	a, -4 (ix)
	add	a, #0x30
	ld	(bc), a
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1268: while (*ptr != 0)
00106$:
	ld	a, (bc)
	or	a, a
	jr	z, 00109$
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1269: Print_DrawChar(*ptr--);	
	dec	bc
	push	bc
	call	_Print_DrawChar
	pop	bc
	jp	00106$
00109$:
;E:\Users\marce\Desktop\MSXgl-1.5.0\engine/src/print.c:1270: }
	ld	sp, ix
	pop	ix
	ret
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)
