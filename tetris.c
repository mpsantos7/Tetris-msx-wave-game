// Tetris Wave — MSX2, screen 5, musica pela porta 92h (Pico+ / PicoVerse).
// Pecas, gravidade, pontos e niveis no modelo classico (NES, niveis 0 a 9
// aqui numerados de 1 a 10): poco 10x20, trava imediata, sem queda dura e
// sem reserva. Giro nos dois sentidos (GRAPH / gatilho 2 = anti-horario),
// com chute de uma casa para o lado. Nivel inicial escolhido na abertura.
// Estatistica das pecas no painel direito.
// Efeitos ficam no PSG. A musica e 01.wav, 02.wav e 03.wav ao lado da ROM.
// Veja LEIA-ME.txt e HISTORICO.md.

#include "msxgl.h"
#include "psg.h"
#include "device/wavegame.h"
#include "font/font_carwar.h"

#define COL_BORDER	0
#define COL_PAGE	1
#define COL_WELL	2
#define COL_FRAME	3
#define COL_LIGHT	11
#define COL_SHADE	12
#define COL_DIM		14
#define COL_TEXT	15

#define COL_WAVE	4

// Poco centralizado: 80 px de largura em 256, moldura de 20 a 188.
#define WELL_X		88
#define WELL_Y		24
#define WELL_CX		128
#define LEFT_X		12
#define RIGHT_X		182
#define HEAD_Y		6
#define FOOT_Y		196

#define ST_TITLE	0
#define ST_PLAY		2
#define ST_CLEAR	3
#define ST_OVER		4

static const u8 g_Color[8] = { 0, 4, 5, 6, 7, 8, 9, 10 };

// 4 giros, 4 blocos, pares x,y dentro de 4x4. Ordem: I O T S Z J L.
static const u8 g_Shape[7][4][8] =
{
	{
		{ 0,1, 1,1, 2,1, 3,1 },
		{ 2,0, 2,1, 2,2, 2,3 },
		{ 0,2, 1,2, 2,2, 3,2 },
		{ 1,0, 1,1, 1,2, 1,3 },
	},
	{
		{ 1,1, 2,1, 1,2, 2,2 },
		{ 1,1, 2,1, 1,2, 2,2 },
		{ 1,1, 2,1, 1,2, 2,2 },
		{ 1,1, 2,1, 1,2, 2,2 },
	},
	{
		{ 1,0, 0,1, 1,1, 2,1 },
		{ 1,0, 1,1, 2,1, 1,2 },
		{ 0,1, 1,1, 2,1, 1,2 },
		{ 1,0, 0,1, 1,1, 1,2 },
	},
	{
		{ 1,0, 2,0, 0,1, 1,1 },
		{ 1,0, 1,1, 2,1, 2,2 },
		{ 1,1, 2,1, 0,2, 1,2 },
		{ 0,0, 0,1, 1,1, 1,2 },
	},
	{
		{ 0,0, 1,0, 1,1, 2,1 },
		{ 2,0, 1,1, 2,1, 1,2 },
		{ 0,1, 1,1, 1,2, 2,2 },
		{ 1,0, 0,1, 1,1, 0,2 },
	},
	{
		{ 0,0, 0,1, 1,1, 2,1 },
		{ 1,0, 2,0, 1,1, 1,2 },
		{ 0,1, 1,1, 2,1, 2,2 },
		{ 1,0, 1,1, 0,2, 1,2 },
	},
	{
		{ 2,0, 0,1, 1,1, 2,1 },
		{ 1,0, 1,1, 1,2, 2,2 },
		{ 0,1, 1,1, 2,1, 0,2 },
		{ 0,0, 1,0, 1,1, 1,2 },
	},
};

static const u8 g_Grav60[21] =
{
	48, 43, 38, 33, 28, 23, 18, 13, 8, 6,
	5, 5, 5, 4, 4, 4, 3, 3, 2, 2, 1
};

static const u16 g_Pts[5] = { 0, 40, 100, 300, 1200 };

static const c8* g_SongName[3] = { "KALINKA", "KATYUSHA", "KOROBEINIKI" };

static u8 g_Field[200];
static u8 g_State;
static u8 g_Kind;
static u8 g_Next;
static u8 g_Rot;
static u8 g_Last;
static u8 g_Level;
static u8 g_StartLevel;
static u8 g_Period;
static u8 g_Fall;
static u8 g_Das;
static u8 g_DasDelay;
static u8 g_DasRate;
static u8 g_Song;
static u8 g_Hz50;
static u8 g_Paused;
static u8 g_WaveHold;
static u8 g_ClearN;
static u8 g_ClearT;
static u8 g_ClearY[4];
static u8 g_SfxT;
static u8 g_Tick;
static i8 g_PX;
static i8 g_PY;
static u16 g_Lines;
static u16 g_Stat[7];
static u32 g_Score;
static u32 g_Hi;

static u8 g_HoldLeft, g_HoldRight, g_HoldDown;
static u8 g_EdgeLeft, g_EdgeRight, g_EdgeDown, g_EdgeRot, g_EdgeRotL, g_EdgeSpace, g_EdgeJoy;
static u8 g_EdgeF1, g_EdgeEsc, g_EdgeM, g_EdgeRet;
static u8 g_Edge1, g_Edge2, g_Edge3;

static void Fill(u16 x, u16 y, u16 w, u16 h, u8 col)
{
	VDP_CommandHMMV(x, y, w, h, COLOR_MERGE2(col));
}

static void TextBg(u16 x, u8 y, const c8* s, u8 fg, u8 bg)
{
	Print_SetColor(fg, bg);
	Print_SetPosition(x, y);
	Print_DrawText(s);
}

static void Text(u16 x, u8 y, const c8* s, u8 fg)
{
	TextBg(x, y, s, fg, COL_PAGE);
}

static u8 Len(const c8* s)
{
	u8 n = 0;

	while (s[n])
		n++;
	return n;
}

// Texto centrado em cx, fonte de 8 px.
static void TextC(u8 cx, u8 y, const c8* s, u8 fg, u8 bg)
{
	TextBg((u16)(cx - Len(s) * 4), y, s, fg, bg);
}

static void Num(u16 x, u8 y, u32 v, u8 cols)
{
	Fill(x, y, (u16)cols * 8, 8, COL_PAGE);
	Print_SetColor(COL_TEXT, COL_PAGE);
	Print_SetPosition(x, y);
	Print_DrawInt((i32)v);
}

static void BrickPx(u16 x, u16 y, u8 id)
{
	Fill(x, y, 8, 8, COL_SHADE);
	Fill(x, y, 6, 6, g_Color[id]);
	Fill(x, y, 6, 1, COL_LIGHT);
	VDP_CommandLMMV(x, y, 1, 6, COL_LIGHT, VDP_OP_IMP);
}

static void Brick(u8 cx, u8 cy, u8 id)
{
	BrickPx((u16)(WELL_X + (u16)cx * 8), (u16)(WELL_Y + (u16)cy * 8), id);
}

static void EraseCell(u8 cx, u8 cy)
{
	u8 id = g_Field[(u8)(cy * 10 + cx)];

	if (id)
		Brick(cx, cy, id);
	else
		Fill((u16)(WELL_X + (u16)cx * 8), (u16)(WELL_Y + (u16)cy * 8), 8, 8, COL_WELL);
}

static void Frame(void)
{
	Fill(WELL_X - 4, WELL_Y - 4, 88, 168, COL_FRAME);
	Fill(WELL_X - 2, WELL_Y - 2, 84, 164, COL_WELL);
}

static void Field_Paint(void)
{
	u8 x, y;

	Fill(WELL_X, WELL_Y, 80, 160, COL_WELL);
	for (y = 0; y < 20; y++)
	{
		for (x = 0; x < 10; x++)
		{
			u8 id = g_Field[y * 10 + x];
			if (id)
				Brick(x, y, id);
		}
	}
}

static void Header(void)
{
	Text(84, HEAD_Y, "TETRIS", COL_TEXT);
	Text(140, HEAD_Y, "WAVE", COL_WAVE);
}

// Caixa sobre o poco, para pausa e fim de jogo.
static void Box(u8 y, u8 h)
{
	Fill(WELL_X, y, 80, h, COL_FRAME);
	Fill(WELL_X + 2, (u16)(y + 2), 76, (u16)(h - 4), COL_PAGE);
}

// Registrador 7 gravado direto, valor cru (1 = desliga o canal).
// Bit 7 = 1 (porta B saida) e bit 6 = 0 (porta A entrada): e o que o
// MSX exige. PSG_SetMixer do MSXgl 1.5 inverte o valor e trocava as portas.
static void Mixer(u8 off)
{
	PSG_SetRegister(7, (u8)(0x80 | (off & 0x3F)));
}

static void Psg_Silence(void)
{
	Mixer(0x3F);
	PSG_SetVolume(0, 0);
	PSG_SetVolume(1, 0);
	PSG_SetVolume(2, 0);
	g_SfxT = 0;
}

static void Sfx_Beep(u16 period, u8 time)
{
	Mixer(0x3E);
	PSG_SetTone(0, period);
	PSG_SetVolume(0, 12);
	g_SfxT = time;
}

static void Sfx_Tick(void)
{
	if (!g_SfxT)
		return;
	g_SfxT--;
	if (!g_SfxT)
	{
		PSG_SetVolume(0, 0);
		Mixer(0x3F);
	}
	else
		PSG_SetVolume(0, (g_SfxT > 12) ? 12 : g_SfxT);
}

static void Music_Play(void)
{
	WaveGame_PlayLoop((u8)(g_Song + 1));
	g_WaveHold = 0;
}

// Rodape: "MUSICA <nome>" centrado.
static void Music_Name(void)
{
	u16 x = (u16)(128 - (7 + Len(g_SongName[g_Song])) * 4);

	Fill(0, FOOT_Y, 256, 8, COL_PAGE);
	Text(x, FOOT_Y, "MUSICA", COL_DIM);
	Text((u16)(x + 56), FOOT_Y, g_SongName[g_Song], COL_TEXT);
}

static void SelectSong(u8 n)
{
	g_Song = n;
	Music_Play();
}

static u8 Grav(u8 level)
{
	u8 f = g_Grav60[level];

	if (g_Hz50)
	{
		f = (u8)(((u16)f * 5) / 6);
		if (!f)
			f = 1;
	}
	return f;
}

static u8 Fit(i8 px, i8 py, u8 rot)
{
	u8 i;
	const u8* s = g_Shape[g_Kind][rot];

	for (i = 0; i < 4; i++)
	{
		i8 x = (i8)(px + (i8)s[i * 2]);
		i8 y = (i8)(py + (i8)s[i * 2 + 1]);

		if ((x < 0) || (x >= 10) || (y >= 20))
			return FALSE;
		if ((y >= 0) && g_Field[(u8)y * 10 + (u8)x])
			return FALSE;
	}
	return TRUE;
}

static void DrawActive(u8 show)
{
	u8 i;
	const u8* s = g_Shape[g_Kind][g_Rot];

	for (i = 0; i < 4; i++)
	{
		i8 x = (i8)(g_PX + (i8)s[i * 2]);
		i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);

		if ((x < 0) || (x >= 10) || (y < 0) || (y >= 20))
			continue;
		if (show)
			Brick((u8)x, (u8)y, (u8)(g_Kind + 1));
		else
			EraseCell((u8)x, (u8)y);
	}
}

static void Preview(void)
{
	u8 i;
	const u8* s = g_Shape[g_Next][0];

	Fill(RIGHT_X + 16, 42, 32, 32, COL_PAGE);
	for (i = 0; i < 4; i++)
		BrickPx((u16)(RIGHT_X + 16 + (u16)s[i * 2] * 8), (u16)(42 + s[i * 2 + 1] * 8), (u8)(g_Next + 1));
}

static void Hud_Figures(void)
{
	Num(LEFT_X, 40, g_Score, 8);
	Num(LEFT_X, 104, (u32)g_Level + 1, 3);
	Num(LEFT_X, 136, g_Lines, 4);
}

// Estatistica: uma linha por peca, de 9 em 9 px, no canto de baixo
// do painel direito (y 124 a 186). Desenho com quadradinhos de 4 px.
#define STAT_Y		124
#define STAT_NUM_X	(RIGHT_X + 24)

static void Stat_Num(u8 k)
{
	c8 b[4];
	u16 n = g_Stat[k];

	b[0] = (c8)('0' + n / 100);
	b[1] = (c8)('0' + (n / 10) % 10);
	b[2] = (c8)('0' + n % 10);
	b[3] = 0;
	Text(STAT_NUM_X, (u8)(STAT_Y + k * 9), b, COL_TEXT);
}

static void Stat_Icon(u8 k)
{
	const u8* s = g_Shape[k][0];
	u8 i, minx = 3, maxx = 0, miny = 3, maxy = 0;
	u16 x0;
	u8 y0;

	for (i = 0; i < 4; i++)
	{
		u8 x = s[i * 2], y = s[i * 2 + 1];

		if (x < minx) minx = x;
		if (x > maxx) maxx = x;
		if (y < miny) miny = y;
		if (y > maxy) maxy = y;
	}
	// Centrado numa caixa de 16x8.
	x0 = (u16)(RIGHT_X + (16 - (maxx - minx + 1) * 4) / 2);
	y0 = (u8)(STAT_Y + k * 9 + (8 - (maxy - miny + 1) * 4) / 2);
	for (i = 0; i < 4; i++)
	{
		u16 x = (u16)(x0 + (s[i * 2] - minx) * 4);
		u8 y = (u8)(y0 + (s[i * 2 + 1] - miny) * 4);

		Fill(x, y, 4, 4, COL_SHADE);
		VDP_CommandLMMV(x, y, 3, 3, g_Color[k + 1], VDP_OP_IMP);
	}
}

static void Stat_Draw(void)
{
	u8 k;

	for (k = 0; k < 7; k++)
	{
		Stat_Icon(k);
		Stat_Num(k);
	}
}

static void Hud(void)
{
	Text(LEFT_X, 28, "PONTOS", COL_DIM);
	Text(LEFT_X, 60, "RECORDE", COL_DIM);
	Num(LEFT_X, 72, g_Hi, 8);
	Text(LEFT_X, 92, "NIVEL", COL_DIM);
	Text(LEFT_X, 124, "LINHAS", COL_DIM);
	Text(RIGHT_X, 28, "PROXIMA", COL_DIM);
	Text(RIGHT_X, 84, "F1 PAUSA", COL_DIM);
	Text(RIGHT_X, 96, "M MUSICA", COL_DIM);
	Text(RIGHT_X, 108, "ESC SAI", COL_DIM);
	Stat_Draw();
	Hud_Figures();
	Preview();
	Music_Name();
}

static u8 NextRand(void)
{
	u8 p = Math_GetRandom8() % 7;

	if (p == g_Last)
		p = Math_GetRandom8() % 7;
	g_Last = p;
	return p;
}

static void GoTitle(void);
static void GoOver(void);

static void Spawn(void)
{
	g_Kind = g_Next;
	g_Next = NextRand();
	if (g_Stat[g_Kind] < 999)
		g_Stat[g_Kind]++;
	Stat_Num(g_Kind);
	g_Rot = 0;
	g_PX = 3;
	g_PY = 0;
	g_Fall = g_Period;
	Preview();
	if (!Fit(g_PX, g_PY, 0))
	{
		DrawActive(TRUE);
		GoOver();
		return;
	}
	g_State = ST_PLAY;
	DrawActive(TRUE);
}

static u8 FindLines(void)
{
	u8 y, n = 0;

	for (y = 0; y < 20; y++)
	{
		u8 x, full = TRUE;

		for (x = 0; x < 10; x++)
		{
			if (!g_Field[y * 10 + x])
			{
				full = FALSE;
				break;
			}
		}
		if (full)
			g_ClearY[n++] = y;
	}
	g_ClearN = n;
	return n;
}

static void FlashLines(void)
{
	u8 i, x;

	for (i = 0; i < g_ClearN; i++)
	{
		for (x = 0; x < 10; x++)
			Fill((u16)(WELL_X + (u16)x * 8), (u16)(WELL_Y + (u16)g_ClearY[i] * 8), 8, 8, COL_LIGHT);
	}
}

static void Collapse(void)
{
	i8 y = 19;

	while (y >= 0)
	{
		u8 x, full = TRUE;

		for (x = 0; x < 10; x++)
		{
			if (!g_Field[(u8)y * 10 + x])
			{
				full = FALSE;
				break;
			}
		}
		if (full)
		{
			i8 yy;

			for (yy = y; yy > 0; yy--)
			{
				for (x = 0; x < 10; x++)
					g_Field[(u8)yy * 10 + x] = g_Field[(u8)(yy - 1) * 10 + x];
			}
			for (x = 0; x < 10; x++)
				g_Field[x] = 0;
		}
		else
			y--;
	}
}

static void AddScore(void)
{
	g_Score += (u32)g_Pts[g_ClearN] * (u32)(g_Level + 1);
	g_Lines = (u16)(g_Lines + g_ClearN);
	while ((g_Level < 20) && (g_Lines >= (u16)(g_Level + 1) * 10))
	{
		g_Level++;
		g_Period = Grav(g_Level);
	}
	Hud_Figures();
}

static void Piece_Lock(void)
{
	u8 i;
	const u8* s = g_Shape[g_Kind][g_Rot];

	for (i = 0; i < 4; i++)
	{
		i8 x = (i8)(g_PX + (i8)s[i * 2]);
		i8 y = (i8)(g_PY + (i8)s[i * 2 + 1]);

		if ((x >= 0) && (x < 10) && (y >= 0) && (y < 20))
			g_Field[(u8)y * 10 + (u8)x] = (u8)(g_Kind + 1);
	}
	Sfx_Beep(0x220, 8);
	if (FindLines())
	{
		FlashLines();
		g_ClearT = g_Hz50 ? 15 : 18;
		g_State = ST_CLEAR;
		return;
	}
	Spawn();
}

static void MoveX(i8 d)
{
	if (!Fit((i8)(g_PX + d), g_PY, g_Rot))
		return;
	DrawActive(FALSE);
	g_PX = (i8)(g_PX + d);
	DrawActive(TRUE);
	Sfx_Beep(0x140, 4);
}

// step 1 = horario, 3 = anti-horario (um giro para tras).
static void Rotate(u8 step)
{
	u8 nrot = (u8)((g_Rot + step) & 3);
	i8 test[3];
	u8 i;

	test[0] = g_PX;
	test[1] = (i8)(g_PX - 1);
	test[2] = (i8)(g_PX + 1);
	for (i = 0; i < 3; i++)
	{
		if (Fit(test[i], g_PY, nrot))
		{
			DrawActive(FALSE);
			g_PX = test[i];
			g_Rot = nrot;
			DrawActive(TRUE);
			Sfx_Beep(0x0C0, 4);
			return;
		}
	}
}

static void Shift(void)
{
	if (g_HoldLeft && !g_HoldRight)
	{
		if (g_EdgeLeft)
		{
			MoveX(-1);
			g_Das = g_DasDelay;
		}
		else if (g_Das)
			g_Das--;
		else
		{
			MoveX(-1);
			g_Das = g_DasRate;
		}
	}
	else if (g_HoldRight && !g_HoldLeft)
	{
		if (g_EdgeRight)
		{
			MoveX(1);
			g_Das = g_DasDelay;
		}
		else if (g_Das)
			g_Das--;
		else
		{
			MoveX(1);
			g_Das = g_DasRate;
		}
	}
	else
		g_Das = 0;
}

static void Fall(void)
{
	u8 fast = g_Period;

	if (fast > 2)
		fast = 2;
	/* A gravidade normal fica no contador. Sem isto, a queda rapida
	   espera o resto desse tempo e a peca trava antes de descer. */
	if (g_EdgeDown)
		g_Fall = 0;
	else if (g_HoldDown && (g_Fall > fast))
		g_Fall = fast;
	if (g_Fall)
		g_Fall--;
	if (g_Fall)
		return;
	g_Fall = g_Period;
	if (Fit(g_PX, (i8)(g_PY + 1), g_Rot))
	{
		DrawActive(FALSE);
		g_PY++;
		DrawActive(TRUE);
		if (g_HoldDown)
		{
			g_Score++;
			Num(LEFT_X, 40, g_Score, 8);
		}
	}
	else
		Piece_Lock();
}

static void Title_Decor(void)
{
	static const u8 pile[4][10] =
	{
		{ 0, 0, 0, 3, 3, 0, 6, 0, 0, 0 },
		{ 2, 2, 0, 3, 3, 0, 6, 6, 6, 0 },
		{ 2, 2, 5, 0, 0, 0, 0, 6, 0, 4 },
		{ 5, 5, 5, 1, 1, 1, 1, 0, 4, 4 },
	};
	u8 y, x;

	for (y = 0; y < 4; y++)
	{
		for (x = 0; x < 10; x++)
		{
			if (pile[y][x])
				Brick(x, (u8)(16 + y), pile[y][x]);
		}
	}
}

// Nivel inicial na abertura, "< 1 >" a "< 10 >".
static void Level_Draw(void)
{
	c8 b[8];
	u8 n = (u8)(g_StartLevel + 1);
	u8 i = 0;

	b[i++] = '<';
	b[i++] = ' ';
	if (n >= 10)
	{
		b[i++] = '1';
		n -= 10;
	}
	b[i++] = (c8)('0' + n);
	b[i++] = ' ';
	b[i++] = '>';
	b[i] = 0;
	Fill(LEFT_X, 104, 48, 8, COL_PAGE);
	Text(LEFT_X, 104, b, COL_TEXT);
}

static void GoTitle(void)
{
	Fill(0, 0, 256, 212, COL_PAGE);
	Header();
	Frame();
	Title_Decor();
	Text(LEFT_X, 28, "RECORDE", COL_DIM);
	Num(LEFT_X, 40, g_Hi, 8);
	Text(LEFT_X, 60, "ULTIMO", COL_DIM);
	Num(LEFT_X, 72, g_Score, 8);
	Text(LEFT_X, 92, "NIVEL", COL_DIM);
	Level_Draw();
	Text(RIGHT_X, 28, "F1 PAUSA", COL_DIM);
	Text(RIGHT_X, 44, "M MUSICA", COL_DIM);
	TextC(WELL_CX, 60, "APERTE", COL_DIM, COL_WELL);
	TextC(WELL_CX, 76, "ESPACO", COL_TEXT, COL_WELL);
	Music_Name();
	g_Tick = 0;
	g_Paused = 0;
	g_State = ST_TITLE;
	Music_Play();
}

static void GoPlay(void)
{
	u16 i;

	for (i = 0; i < 200; i++)
		g_Field[i] = 0;
	g_Level = g_StartLevel;
	g_Lines = 0;
	g_Score = 0;
	g_Period = Grav(g_Level);
	for (i = 0; i < 7; i++)
		g_Stat[i] = 0;
	g_Last = 7;
	g_Paused = 0;
	g_Next = NextRand();
	Fill(0, 0, 256, 212, COL_PAGE);
	Header();
	Frame();
	g_State = ST_PLAY;
	Spawn();
	if (g_State != ST_PLAY)
		return;
	Hud();
	Music_Name();
}

static void GoOver(void)
{
	u8 record = (g_Score > g_Hi);

	WaveGame_Fade(2);
	g_WaveHold = 0;
	g_Paused = 0;
	if (record)
	{
		g_Hi = g_Score;
		Num(LEFT_X, 72, g_Hi, 8);
	}
	Box(WELL_Y + 48, record ? 64 : 36);
	TextC(WELL_CX, WELL_Y + 56, "FIM DE", COL_TEXT, COL_PAGE);
	TextC(WELL_CX, WELL_Y + 68, "JOGO", COL_TEXT, COL_PAGE);
	if (record)
	{
		TextC(WELL_CX, WELL_Y + 88, "NOVO", COL_WAVE, COL_PAGE);
		TextC(WELL_CX, WELL_Y + 100, "RECORDE", COL_WAVE, COL_PAGE);
	}
	Fill(0, FOOT_Y, 256, 8, COL_PAGE);
	TextC(128, FOOT_Y, "ESPACO SEGUE", COL_TEXT, COL_PAGE);
	g_State = ST_OVER;
}

static void Input_Read(void)
{
	static u8 pLeft, pRight, pDown, pUp, pJoy, pJoy2, pGraph, pSpace, pF1, pEsc, pM, pRet, p1, p2, p3;
	u8 dir = Joystick_GetDirection(JOY_PORT_1);
	u8 left = Keyboard_IsKeyPressed(KEY_LEFT) || (dir & JOY_INPUT_DIR_LEFT);
	u8 right = Keyboard_IsKeyPressed(KEY_RIGHT) || (dir & JOY_INPUT_DIR_RIGHT);
	u8 down = Keyboard_IsKeyPressed(KEY_DOWN) || (dir & JOY_INPUT_DIR_DOWN);
	u8 up = Keyboard_IsKeyPressed(KEY_UP) || (dir & JOY_INPUT_DIR_UP);
	u8 joy = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_A);
	u8 joy2 = Joystick_IsButtonPressed(JOY_PORT_1, JOY_INPUT_TRIGGER_B);
	u8 graph = Keyboard_IsKeyPressed(KEY_GRAPH);
	u8 space = Keyboard_IsKeyPressed(KEY_SPACE);
	u8 f1 = Keyboard_IsKeyPressed(KEY_F1);
	u8 esc = Keyboard_IsKeyPressed(KEY_ESC);
	u8 m = Keyboard_IsKeyPressed(KEY_M);
	u8 ret = Keyboard_IsKeyPressed(KEY_RETURN);
	u8 k1 = Keyboard_IsKeyPressed(KEY_1);
	u8 k2 = Keyboard_IsKeyPressed(KEY_2);
	u8 k3 = Keyboard_IsKeyPressed(KEY_3);

	g_HoldLeft = left;
	g_HoldRight = right;
	g_HoldDown = down;
	g_EdgeLeft = left && !pLeft;
	g_EdgeRight = right && !pRight;
	g_EdgeDown = down && !pDown;
	g_EdgeRot = (up && !pUp) || (space && !pSpace) || (joy && !pJoy);
	g_EdgeRotL = (graph && !pGraph) || (joy2 && !pJoy2);
	g_EdgeSpace = space && !pSpace;
	g_EdgeJoy = joy && !pJoy;
	g_EdgeF1 = f1 && !pF1;
	g_EdgeEsc = esc && !pEsc;
	g_EdgeM = m && !pM;
	g_EdgeRet = ret && !pRet;
	g_Edge1 = k1 && !p1;
	g_Edge2 = k2 && !p2;
	g_Edge3 = k3 && !p3;
	pLeft = left;
	pRight = right;
	pDown = down;
	pUp = up;
	pJoy = joy;
	pJoy2 = joy2;
	pGraph = graph;
	pSpace = space;
	pF1 = f1;
	pEsc = esc;
	pM = m;
	pRet = ret;
	p1 = k1;
	p2 = k2;
	p3 = k3;
}

static void Play_Keys(void)
{
	if (g_EdgeEsc)
	{
		GoTitle();
		return;
	}
	if (g_EdgeF1)
	{
		g_Paused = !g_Paused;
		if (g_Paused)
		{
			if (!g_WaveHold)
			{
				WaveGame_Pause();
				g_WaveHold = 1;
			}
			Box(WELL_Y + 64, 28);
			TextC(WELL_CX, WELL_Y + 74, "PAUSA", COL_TEXT, COL_PAGE);
		}
		else
		{
			if (g_WaveHold)
			{
				WaveGame_Pause();
				g_WaveHold = 0;
			}
			// Repinta o poco que a caixa cobriu.
			Field_Paint();
			if (g_State == ST_CLEAR)
				FlashLines();
			else
				DrawActive(TRUE);
		}
	}
	if (g_Edge1)
		SelectSong(0);
	else if (g_Edge2)
		SelectSong(1);
	else if (g_Edge3)
		SelectSong(2);
	else if (g_EdgeM)
		SelectSong((u8)((g_Song + 1) % 3));
	if (g_Edge1 || g_Edge2 || g_Edge3 || g_EdgeM)
		Music_Name();
}

static void Title_Frame(void)
{
	u8 redraw = FALSE;

	if (g_Edge1)
	{
		SelectSong(0);
		redraw = TRUE;
	}
	if (g_Edge2)
	{
		SelectSong(1);
		redraw = TRUE;
	}
	if (g_Edge3)
	{
		SelectSong(2);
		redraw = TRUE;
	}
	if (g_EdgeM)
	{
		SelectSong((u8)((g_Song + 1) % 3));
		redraw = TRUE;
	}
	if (redraw)
		Music_Name();
	if (g_EdgeLeft && g_StartLevel)
	{
		g_StartLevel--;
		Level_Draw();
		Sfx_Beep(0x140, 4);
	}
	else if (g_EdgeRight && (g_StartLevel < 9))
	{
		g_StartLevel++;
		Level_Draw();
		Sfx_Beep(0x140, 4);
	}
	// "ESPACO" pisca a cada meio segundo, mais ou menos.
	g_Tick++;
	if (!(g_Tick & 31))
	{
		if (g_Tick & 32)
			Fill(WELL_CX - 24, 76, 48, 8, COL_WELL);
		else
			TextC(WELL_CX, 76, "ESPACO", COL_TEXT, COL_WELL);
	}
	if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet)
		GoPlay();
}

static void Play_Frame(void)
{
	Play_Keys();
	if ((g_State != ST_PLAY) || g_Paused)
		return;
	if (g_EdgeRot)
		Rotate(1);
	else if (g_EdgeRotL)
		Rotate(3);
	Shift();
	Fall();
}

static void Clear_Frame(void)
{
	Play_Keys();
	if ((g_State != ST_CLEAR) || g_Paused)
		return;
	if (g_ClearT)
	{
		g_ClearT--;
		return;
	}
	Collapse();
	AddScore();
	Field_Paint();
	Spawn();
}

static void Over_Frame(void)
{
	if (g_EdgeSpace || g_EdgeJoy || g_EdgeRet || g_EdgeEsc)
		GoTitle();
}

static void Palette(void)
{
	VDP_SetPaletteEntry(0, RGB16(0, 0, 0));
	VDP_SetPaletteEntry(1, RGB16(0, 0, 2));
	VDP_SetPaletteEntry(2, RGB16(0, 0, 1));
	VDP_SetPaletteEntry(3, RGB16(5, 5, 6));
	VDP_SetPaletteEntry(4, RGB16(1, 6, 7));
	VDP_SetPaletteEntry(5, RGB16(7, 7, 0));
	VDP_SetPaletteEntry(6, RGB16(5, 0, 6));
	VDP_SetPaletteEntry(7, RGB16(0, 6, 1));
	VDP_SetPaletteEntry(8, RGB16(7, 0, 0));
	VDP_SetPaletteEntry(9, RGB16(1, 2, 7));
	VDP_SetPaletteEntry(10, RGB16(7, 3, 0));
	VDP_SetPaletteEntry(11, RGB16(7, 7, 7));
	VDP_SetPaletteEntry(12, RGB16(1, 1, 3));
	VDP_SetPaletteEntry(13, RGB16(6, 6, 2));
	VDP_SetPaletteEntry(14, RGB16(3, 3, 5));
	VDP_SetPaletteEntry(15, RGB16(7, 7, 7));
}

void main(void)
{
	VDP_SetMode(VDP_MODE_SCREEN5);
	VDP_EnableSprite(FALSE);
	VDP_SetColor(COL_BORDER);
	VDP_ClearVRAM();
	Palette();
	VDP_EnableDisplay(TRUE);
	Print_SetBitmapFont(g_Font_Carwar);
	BIOS_SetKeyClick(FALSE);
	Psg_Silence();
	g_Hz50 = Sys_Is50Hz();
	g_DasDelay = g_Hz50 ? 10 : 12;
	g_DasRate = g_Hz50 ? 2 : 3;
	// O crt0 nao zera a RAM: no MSX real as globais nascem com lixo
	// (era o recorde gigante). Zera tudo que e lido antes de ser escrito.
	g_Hi = 0;
	g_Score = 0;
	g_Level = 0;
	g_Lines = 0;
	g_Paused = 0;
	g_WaveHold = 0;
	g_Last = 7;
	g_Song = 0;
	g_StartLevel = 0;
	Input_Read();
	GoTitle();

	while (1)
	{
		Halt();
		Input_Read();
		Sfx_Tick();
		if (g_State == ST_TITLE)
			Title_Frame();
		else if (g_State == ST_PLAY)
			Play_Frame();
		else if (g_State == ST_CLEAR)
			Clear_Frame();
		else
			Over_Frame();
	}
}
