
#!/data/data/com.termux/files/usr/bin/bash

set -e

echo "================================"
echo " BEDROCKPY TERMUX KURULUM"
echo "================================"

pkg update -y
pkg upgrade -y

pkg install python git nano -y

python -m pip install --upgrade pip
python -m pip install bedrockpy

cat > main.py <<'PY'
import asyncio
import threading
from bedrock.server import Server

app = Server()

bagli = False
main_loop = None

def help_menu():
    print("""
================================
       BEDROCKPY HELP
================================

help    : Yardım menüsü
bilgi   : Sunucu bilgileri
durum   : Bağlantı durumu
cikis   : Programdan çıkış

Minecraft:
Oyunda /connect localhost:6464
komutunu kullanarak bağlanabilirsin.

================================
""")

def terminal():
    global main_loop

    while True:
        try:
            komut = input("Bedrock > ").strip().lower()

            if komut == "help":
                help_menu()

            elif komut == "bilgi":
                print("BedrockPy sunucusu")
                print("Port: 6464")
                print("Adres: 0.0.0.0")

            elif komut == "durum":
                print("Bağlantı:", "Bağlı" if bagli else "Bağlı değil")

            elif komut in ("cikis", "exit"):
                print("Program kapatılıyor...")
                break

            elif komut == "":
                continue

            else:
                print("Bilinmeyen komut. help yaz.")

        except (KeyboardInterrupt, EOFError):
            break

@app.server_event
async def ready(ctx):
    print(f"Sunucu hazır: {ctx.host}:{ctx.port}")
    help_menu()

@app.server_event
async def connect(ctx):
    global bagli
    bagli = True
    print("İstemci bağlandı.")

@app.server_event
async def disconnect(ctx):
    global bagli
    bagli = False
    print("İstemci bağlantısı kesildi.")

if __name__ == "__main__":
    threading.Thread(
        target=terminal,
        daemon=True
    ).start()

    try:
        app.start("0.0.0.0", 6464)
    except KeyboardInterrupt:
        print("Sunucu kapatılıyor.")
PY

echo ""
echo "================================"
echo " KURULUM TAMAMLANDI"
echo "================================"
echo "Başlatmak için:"
echo "python main.py"
