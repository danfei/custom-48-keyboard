// Copyright 2026 Custom 48-Key Compact STM32 Keyboard
// SPDX-License-Identifier: GPL-2.0-or-later

#include "quantum.h"
#include "hal.h"

void keyboard_pre_init_kb(void) {
    // Enable STM32F072 Clock Recovery System (CRS) to auto-trim HSI48 to USB SOF (±0.14% crystal-less accuracy)
    RCC->APB1ENR |= RCC_APB1ENR_CRSEN;
    CRS->CR |= CRS_CR_AUTOTRIMEN | CRS_CR_CEN;

    keyboard_pre_init_user();
}
