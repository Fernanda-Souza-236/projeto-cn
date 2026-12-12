#!/usr/bin/env bash
# Monta a pasta "public" só com o que o site precisa.
# O Render publica apenas essa pasta, então vídeos de redes sociais,
# anúncios, ferramentas internas e backups não ficam abertos na internet.
set -euo pipefail
rm -rf public
mkdir -p public
cp ./*.html robots.txt sitemap.xml manifest.webmanifest public/
cp -r css js img fonts memes public/
echo "public/ pronto:"; du -sh public
