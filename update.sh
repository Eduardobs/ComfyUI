#!/usr/bin/env bash
set -e

cd -- "$(dirname -- "$0")"

git fetch upstream
git checkout master
git merge upstream/master

python -m venv venv
source venv/bin/activate
pip install -r requirements.txt

while read -r -p 'Deseja executar a aplicação? [y/n] ' resposta; do
    case "$resposta" in
        y) python main.py; break ;;
        n) break ;;
    esac
done
