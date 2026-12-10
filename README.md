# InfiniteTalk no Colab

![Prévia do avatar falante gerado com InfiniteTalk](resultado/preview.gif)

[Vídeo com áudio (MP4)](resultado/infinitetalk_resultado.mp4) · [Folha de quadros (JPG)](resultado/quadros.jpg)

O InfiniteTalk gera um avatar falante a partir de um vídeo de referência e de um áudio novo. Ele refaz a boca e também pode mudar os movimentos da cabeça e do corpo para acompanhar a fala. Neste teste de 10/12/2026, Gilson Bezerra usou o próprio rosto e a própria voz.

## Tempo e custo do teste

Ambiente usado: Google Colab Pro com GPU L4 (22,5 GB de VRAM) e RAM alta (53 GB).

| Etapa ou medida | Resultado |
| --- | --- |
| Instalação das bibliotecas | Cerca de 1 minuto |
| Download dos pesos | Poucos minutos |
| Disco usado no total | Cerca de 44 GB |
| Geração | Cerca de 1 hora, com 8 passos em cada um dos 2 blocos |
| Durante a geração | Cerca de 11,8 GB de VRAM e GPU em 100% |
| Consumo no Colab | Cerca de 2,73 unidades de computação por hora |
| Teste completo | Cerca de 3 unidades de computação |

A entrada tinha 5 segundos. O MP4 final tem 448×832, 25 fps e 124 quadros (4,96 s). O consumo acima vale para a sessão medida. Consulte a taxa que o Colab mostrar na sua conta.

## Como repetir

1. Separe um vídeo de uma pessoa e o áudio novo. Para um primeiro teste, use um trecho curto, de cerca de 5 segundos, com seu próprio rosto e voz ou com autorização da pessoa.
2. Em um terminal com Bash, FFmpeg e FFprobe, rode o comando abaixo. Ele cria `ref.mp4` e `voz.wav` na pasta atual. O vídeo será vertical, com 480×854 e 25 fps. O áudio será WAV mono de 16 kHz. Você também pode preparar os arquivos por conta própria e usar esses mesmos nomes.

   ```bash
   bash preparar_entrada.sh "meu-video.mov" "minha-fala.m4a"
   ```

3. Abra o [Google Colab](https://colab.research.google.com/). Em **Arquivo → Fazer upload do notebook**, abra o arquivo [infinitetalk_colab.ipynb](infinitetalk_colab.ipynb).
4. Em **Ambiente de execução → Alterar tipo de ambiente de execução**, escolha uma GPU L4 e RAM alta, se estiverem disponíveis na sua conta. Reserve espaço livre acima dos 44 GB observados no teste.
5. Rode as células em ordem. A primeira instala o ambiente isolado e a segunda baixa os pesos. Na terceira, selecione `ref.mp4` e `voz.wav` juntos. Se quiser mudar a descrição da cena, edite a variável `prompt` nessa célula antes de executá-la. O [PROMPTS.md](PROMPTS.md) traz o texto e os parâmetros do teste.
6. Rode a célula de geração e espere a criação de `/content/resultado.mp4`. Rode a última célula para baixar o arquivo, ou baixe pelo painel **Arquivos** do Colab. Salve o MP4 antes de encerrar a sessão.

## O que deu errado

| Problema | Conserto incluído no notebook |
| --- | --- |
| O Colab define `UV_SYSTEM_PYTHON`. O `uv` instalava as bibliotecas no Python 3.13 do sistema. | Removemos a variável com `unset UV_SYSTEM_PYTHON`, criamos o ambiente com `uv venv --clear` em Python 3.10 e apontamos `UV_PYTHON` para o interpretador desse ambiente. |
| O `optimum-quanto` tentou compilar o Marlin e falhou com `Ninja is required to load C++ extensions`. | Um `sed` troca o retorno de `MarlinF8QBytesTensor` por `pass` em `optimum-quanto==0.2.6`. Assim, a função segue para o retorno genérico. |
| A compilação do `flash-attn` podia atrasar a instalação. | A célula de upload aplica um patch para usar `scaled_dot_product_attention` do próprio PyTorch. |

No teste original, a célula de geração avisou `exit status 126` na etapa final, depois de salvar o vídeo. O MP4 saiu completo. Nesta versão, a geração roda diretamente e termina com uma checagem do arquivo pelo FFprobe.

## Comparação e limites

- O MuseTalk foi testado no mesmo dia. A boca ficou borrada e o resultado foi descartado.
- Na opinião do autor, o HeyGen ficou melhor e foi mais rápido. O InfiniteTalk tem código e pesos abertos e roda na sua própria conta do Colab.
- A opção `--num_persistent_param_in_dit 0` economiza VRAM e foi a principal causa da lentidão. Esperamos que uma A100, sem essa opção, reduza bastante o tempo. Essa configuração não foi testada.
- O teste cobriu um trecho curto e uma pessoa. A duração, a resolução, o tempo e o consumo registrados descrevem esse clipe. A versão pública usa o fluxo do teste original com upload manual e ainda não foi rodada de ponta a ponta no Colab.

## Créditos e licenças

- Teste, vídeo, voz e adaptação para Colab por Gilson Bezerra.
- InfiniteTalk, da MeiGen-AI. Código e pesos sob Apache-2.0. [Código oficial](https://github.com/MeiGen-AI/InfiniteTalk) · [Pesos no Hugging Face](https://huggingface.co/MeiGen-AI/InfiniteTalk)
- Wan2.1-I2V-14B-480P, da Wan-AI, sob Apache-2.0. [Modelo no Hugging Face](https://huggingface.co/Wan-AI/Wan2.1-I2V-14B-480P)
- Chinese Wav2Vec2 Base, da TencentGameMate, sob MIT. [Modelo no Hugging Face](https://huggingface.co/TencentGameMate/chinese-wav2vec2-base) · [Revisão com o arquivo Safetensors](https://huggingface.co/TencentGameMate/chinese-wav2vec2-base/tree/refs%2Fpr%2F1)
- Qwen3-TTS, da equipe Qwen, usado localmente para criar a voz de entrada. O modelo Base é Apache-2.0. [Código oficial](https://github.com/QwenLM/Qwen3-TTS) · [Modelo no Hugging Face](https://huggingface.co/Qwen/Qwen3-TTS-12Hz-0.6B-Base)

A licença [MIT](LICENSE) se aplica apenas ao código original deste repositório. O rosto e a voz de Gilson Bezerra no resultado não são licenciados. O MP4, o GIF e os quadros são apresentados para demonstração.
