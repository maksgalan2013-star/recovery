#!/bin/bash
# Honor CRT-LX1 (HNCRT-M1) — OrangeFox device setup
# lunch-комбо объявлен в AndroidProducts.mk (COMMON_LUNCH_CHOICES).
# add_lunch_combo в fox_12.1 = fatal error, его тут быть не должно.
export ALLOW_MISSING_DEPENDENCIES=true