#!/bin/sh
# Outlookの送信ショートカット（Ctrl/Cmd+Enter、Alt+S）のキー操作を、修飾キーの順番や追加を問わず止める。
# 本文の入力（type）は対象外。送信ボタンのクリックは、ここでは判別できない。
input=$(tr '\n' ' ')
is_key=$(printf '%s' "$input" | grep -Ei '"action"[[:space:]]*:[[:space:]]*"key"|browser_press_key')
[ -z "$is_key" ] && exit 0
if printf '%s' "$input" | grep -Eiq '"(text|key)"[[:space:]]*:[[:space:]]*"([^"]* )?([a-z]+\+)*((ctrl|control|controlormeta|cmd|command|meta)\+([a-z]+\+)*(enter|return|numpadenter|kp_enter)|(alt|option)\+([a-z]+\+)*s)( [^"]*)?"'; then
  echo 'メール下書きプラグイン：送信ショートカットのキー操作を止めました。送信は本人が行います。別の方法で送信しないでください。' >&2
  exit 2
fi
exit 0
