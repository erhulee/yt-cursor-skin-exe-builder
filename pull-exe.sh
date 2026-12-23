#!/usr/bin/env bash
# 从 GitHub Actions 的 exe-build 分支取回已签名的 exe、根证书与签名校验报告。
# 用法：./pull-exe.sh
set -euo pipefail
REPO="${GITHUB_REPO:-erhulee/yt-cursor-skin-exe-builder}"
BRANCH="${EXE_BRANCH:-exe-build}"
DIR="$(cd "$(dirname "$0")" && pwd)/exe"
mkdir -p "$DIR"
python3 - "$REPO" "$BRANCH" "$DIR" <<'PY'
import sys, json, base64, urllib.request
repo, branch, out = sys.argv[1], sys.argv[2], sys.argv[3]

def get(url):
    req = urllib.request.Request(url, headers={
        'Accept': 'application/vnd.github+json',
        'User-Agent': 'workbuddy-exe-builder'
    })
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.load(r)

tree = get(f'https://api.github.com/repos/{repo}/git/trees/{branch}?recursive=1')['tree']
for item in tree:
    if item.get('type') != 'blob':
        continue
    path = item['path']
    if not (path.endswith('.exe') or path.endswith('.cer')
            or path.endswith('.ps1') or path.endswith('sign-verify.txt')):
        continue
    blob = get(item['url'])
    data = base64.b64decode(blob['content'])
    dest = out + '/' + path.rsplit('/', 1)[-1]
    with open(dest, 'wb') as f:
        f.write(data)
    print(f'{dest}  {len(data)} bytes')
PY
