// Copyright 2026 Custom 48-Key Compact STM32 Keyboard
// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once

#include_next <mcuconf.h>

// Crystal-less STM32F072CBT6: keep HSE disabled (PF1 is COL0!) and explicitly enable HSI48 for USB-FS
#undef STM32_HSE_ENABLED
#define STM32_HSE_ENABLED FALSE

#undef STM32_HSI48_ENABLED
#define STM32_HSI48_ENABLED TRUE

#undef STM32_USBSW
#define STM32_USBSW STM32_USBSW_HSI48
