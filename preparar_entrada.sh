#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
    echo 'Uso: bash preparar_entrada.sh "vídeo de origem" "áudio de origem"' >&2
    exit 1
fi

if [[ -e ref.mp4 || -e voz.wav ]]; then
    echo 'Use uma pasta sem ref.mp4 nem voz.wav para gravar os arquivos.' >&2
    exit 1
fi

ffmpeg -nostdin -hide_banner -loglevel error -n -i "$2" \
    -map 0:a:0 -vn -ac 1 -ar 16000 -c:a pcm_s16le voz.wav

duracao=$(ffprobe -v error -show_entries format=duration \
    -of default=noprint_wrappers=1:nokey=1 voz.wav)

# Corta o vídeo pela duração do WAV. Se ele acabar cedo, segura o último quadro.
# A duração do vídeo segue a precisão de um quadro a 25 fps.
ffmpeg -nostdin -hide_banner -loglevel error -n -i "$1" \
    -map 0:v:0 -an \
    -vf "fps=25,scale=w='max(2,trunc(min(480,854*dar)/2)*2)':h='max(2,trunc(min(854,480/dar)/2)*2)',setsar=1,pad=480:854:(ow-iw)/2:(oh-ih)/2,tpad=stop_mode=clone:stop=-1" \
    -t "$duracao" -c:v libx264 -crf 18 -pix_fmt yuv420p -movflags +faststart ref.mp4

echo 'Arquivos criados: ref.mp4 e voz.wav'
