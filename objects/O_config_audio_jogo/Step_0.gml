if (menu_audio_aberto && arrastando != "")
{
    var mx = device_mouse_x_to_gui(0);
    var cx = display_get_gui_width() / 2;
    var x1 = cx - 150;

    var valor = clamp((mx - x1) / 300, 0, 1);

    if (arrastando == "musica")
        global.volume_musica = valor;

    else if (arrastando == "efeitos")
        global.volume_efeitos = valor;

    else if (arrastando == "ambiente")
        global.volume_ambiente = valor;

    // SALVAR CONFIGURACOES
    ini_open("config_audio.ini");

    ini_write_real("Audio", "Musica", global.volume_musica);
    ini_write_real("Audio", "Efeitos", global.volume_efeitos);
    ini_write_real("Audio", "Ambiente", global.volume_ambiente);

    ini_close();
}