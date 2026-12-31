#!/bin/bash
set -e
curl -sL "https://github.com/actions/runner/releases/download/v2.339.1/actions-runner-linux-x64-2.339.1.tar.gz" -o /tmp/runner.tgz
mkdir -p /tmp/runner && tar xzf /tmp/runner.tgz -C /tmp/runner
cd /tmp/runner
./config.sh --url https://github.com/arturwyroslak/orecheck --token BWEZVXCGB7KOQUIG6MGJ5MLLGZ53RAVPNFXHG5DBNRWGC5DJN5XF62LEZYCNXX4PWFUW443UMFWGYYLUNFXW4X3UPFYGLN2JNZ2GKZ3SMF2GS33OJFXHG5DBNRWGC5DJN5XA --name cs-runner-SC1798729127 --labels orecheck-runner --unattended --ephemeral --disableupdate
timeout 300 ./run.sh || true
