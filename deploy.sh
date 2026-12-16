#!/usr/bin/env bash
# Deploys index.html to Firebase Hosting (project deekshith-kandagadla).
# Run from Google Cloud Shell: curl -sL <raw url of this file> | bash
P=deekshith-kandagadla
mkdir -p ~/dk/public && cd ~/dk || exit 1
curl -sL https://raw.githubusercontent.com/deekshithkandagadla/deekshith-portfolio/main/index.html -o public/index.html
printf '{"hosting":{"public":"public","cleanUrls":true}}\n' > firebase.json
echo "index.html bytes: $(wc -c < public/index.html)"
if ! firebase deploy --only hosting --project "$P" --non-interactive; then
  echo "== first deploy failed; creating default hosting site and retrying =="
  firebase hosting:sites:create "$P" --project "$P" --non-interactive
  firebase deploy --only hosting --project "$P" --non-interactive
fi
echo "== done =="
