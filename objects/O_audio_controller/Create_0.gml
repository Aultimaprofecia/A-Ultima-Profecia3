// =====================================
// CONTROLADOR DE AUDIO
// =====================================

persistent = true;

// Grupo musical atual
audio_grupo = "";

// Instancia da musica atual
audio_instancia = -1;

// Ultima musica tocada
audio_ultima = -1;

// Lista de musicas
audio_lista = [];
// CONTROLE DA PERSEGUIÇÃO
guardas_perseguindo = 0;
som_perseguicao = -1;

// =====================================
// CONFIGURAÇÕES DE AUDIO
// =====================================

// Valores padrão: 100%
global.volume_musica = 1;
global.volume_efeitos = 1;
global.volume_ambiente = 1;

// Carregar configurações salvas
if (file_exists("config_audio.ini"))
{
    ini_open("config_audio.ini");

    global.volume_musica = ini_read_real("Audio", "Musica", 1);
    global.volume_efeitos = ini_read_real("Audio", "Efeitos", 1);
    global.volume_ambiente = ini_read_real("Audio", "Ambiente", 1);

    ini_close();
}
