#!/bin/bash
# Honor CRT-LX1 (HNCRT-M1) — OrangeFox device setup

# Lunch-комбо объявлен в AndroidProducts.mk (COMMON_LUNCH_CHOICES).
# Эта строка — страховка для старых харнесов OrangeFox:
if [ "$(type -t add_lunch_combo)" = "function" ]; then
    add_lunch_combo omni_HNCRT-M1-eng
fi

# Recovery-only дерево: не падать на отсутствующих vendor-блобах
export ALLOW_MISSING_DEPENDENCIES=true