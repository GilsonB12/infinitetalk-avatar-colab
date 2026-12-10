# Prompt e entradas do teste

## Prompt do InfiniteTalk

```text
A man sitting in a chair in a dark studio is talking to the camera, natural facial expression, subtle head and hand movements.
```

O prompt descreve um homem sentado em uma cadeira, falando para a câmera em um estúdio escuro, com expressão natural e movimentos sutis da cabeça e das mãos. A fala vem do áudio enviado na célula de upload.

## Parâmetros de geração

| Opção | Valor no teste |
| --- | --- |
| `--size` | `infinitetalk-480` |
| `--quant` | `int8` |
| `--quant_dir` | `weights/InfiniteTalk/quant_models/infinitetalk_single_int8_lora.safetensors` |
| `--sample_steps` | `8` |
| `--sample_text_guide_scale` | `1.0` |
| `--sample_audio_guide_scale` | `2.0` |
| `--sample_shift` | `2` |
| `--num_persistent_param_in_dit` | `0` |
| `--mode` | `streaming` |
| `--motion_frame` | `9` |

O T5 foi baixado em FP8. Seus pesos e seu mapa foram copiados com os nomes `t5_int8.safetensors` e `t5_map_int8.json`, que o carregador espera no modo INT8. O conteúdo continua em FP8.

## Texto falado

> Esse aqui não sou eu, é um clone meu, feito com fotos e vídeos que eu mesmo gravei.

Transcrição automática do MP4 final feita com Whisper.

## Como as entradas foram feitas

1. **Vídeo.** O ponto de partida foi um vídeo real do autor. Ele passou pelo Gemini Omni, no modo **Edit Video**, para colocar a cena em um fundo de estúdio. A cor foi ajustada depois no FFmpeg. Para repetir com seu material, use o [script de preparação](preparar_entrada.sh) para criar `ref.mp4` em 480×854, a 25 fps.
2. **Voz.** A locução foi gerada localmente com Qwen3-TTS, usando uma gravação da voz do próprio autor como referência. Para rodar o notebook, você pode gravar sua fala ou fornecer outra locução autorizada. O script prepara `voz.wav` em 16 kHz mono e ajusta a duração da referência à do áudio, com a precisão de um quadro.
