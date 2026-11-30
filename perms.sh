#!/usr/bin/env bash
set -euo pipefail

LAB="${1:-}"
OWNER="${SUDO_USER:-$USER}"

if [[ -z "$LAB" ]]; then
  echo "Использование: $0 <mpls|srv6|имя_лабы> [путь_к_configs]"
  exit 1
fi

# Ищем configs внутри папки лабы (например ./srv6/configs), а если её нет — в ./configs
if [[ -n "${2:-}" ]]; then
  TARGET_DIR="$2"
elif [[ -d "./${LAB}/configs" ]]; then
  TARGET_DIR="./${LAB}/configs"
else
  TARGET_DIR="./configs"
fi

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Каталог не найден: $TARGET_DIR"
  exit 1
fi

sudo chown -R "${OWNER}:${OWNER}" "$TARGET_DIR"
find "$TARGET_DIR" -type d -exec chmod 755 {} +
find "$TARGET_DIR" -type f -exec chmod 644 {} +

echo "Права обновлены для '$LAB' ($TARGET_DIR) -> владелец $OWNER"
