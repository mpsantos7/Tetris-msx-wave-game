// Tetris Wave — ROM plana de 32 KB. Pico+ / PicoVerse: PLA-32.
// Se o link estourar, trocar para ROM_ASCII16 (tag ASC-16).

ProjName = "tetris";
ProjModules = [ "tetris" ];
LibModules = [ "system", "bios", "vdp", "print", "input", "memory", "psg", "math" ];

Machine = "2";
Target = "ROM_32K";
CheckVersion = true;
AppSignature = false;
Verbose = true;
CompileSkipOld = true;
DoRun = false;
