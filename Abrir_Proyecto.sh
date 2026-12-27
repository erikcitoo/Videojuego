#!/usr/bin/env sh
printf '%s\n' 'Este acceso del piloto se ha retirado. Abre Fallera Studio Oficial.' \
  'Para editar, usa Inicio. Para publicar, usa Mis cambios.' \
  'Puedes consultar AYUDA.html en la carpeta del juego.'
if [ -t 0 ]; then
  printf '%s' 'Pulsa Intro para cerrar.'
  read -r respuesta || :
fi
exit 0
