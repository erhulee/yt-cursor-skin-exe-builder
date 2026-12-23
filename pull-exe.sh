#!/usr/bin/env bash
# 从 GitHub Actions 的 exe-build 分支取回已签名的 exe、根证书与签名校验报告。
# 走 SSH git clone，不消耗 GitHub API 配额。
# 用法：./pull-exe.sh
set -euo pipefail
REPO="${GITHUB_REPO:-git@github.com:erhulee/yt-cursor-skin-exe-builder.git}"
BRANCH="${EXE_BRANCH:-exe-build}"
ROOT="$(cd "$(dirname "$0")" && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git clone -q --depth 1 -b "$BRANCH" "$REPO" "$TMP/repo"
mkdir -p "$ROOT/exe"
cp -f "$TMP/repo"/* "$ROOT/exe/"
ls -lh "$ROOT/exe"
