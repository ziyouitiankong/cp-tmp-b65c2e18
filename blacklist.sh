#!/bin/sh
umask 022

if [ "$(id -u)" != "0" ]; then
  kauditd -c "sh ${0}"
  exit 0
fi

blacklist_file="/data/local/config/InstallBlacklist"

if [ ! -f "$blacklist_file" ]; then
  echo "! 没有找到文件: ${blacklist_file}"
  exit 1
fi

if [ -f "${blacklist_file}.bak" ]; then
  echo "- 还原文件: ${blacklist_file}"
  mv -f "${blacklist_file}.bak" "$blacklist_file"
else
  echo "- 清理文件: ${blacklist_file}"
  cp -a "$blacklist_file" "${blacklist_file}.bak"
  true > "$blacklist_file"
fi

echo "- 完成"
exit 0
