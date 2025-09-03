#include <stdint.h>

// --- Game Variables ---
game_values g_values;

struct game_values {
    int32_t health = 100;
    int32_t coins = 1000;
    double speed = 1.0;
    int32_t energy = 100;
    int32_t xp = 0;
    int32_t unlocked_levels = 1;
    int32_t skill_cooldown = 10; // seconds
    int32_t diamonds = 50;
};

extern "C" __attribute__((visibility("default"))) __attribute__((used))
const char* hello_world() {
    return "Hello from C++";
}

extern "C" __attribute__((visibility("default"))) __attribute__((used))
void set_god_mode(bool enabled) {
    g_values.health = enabled ? 999999 : 100;
}

extern "C" __attribute__((visibility("default"))) __attribute__((used))
void set_infinite_coins(bool enabled) {
    g_values.coins = enabled ? 999999 : 1000;
}

extern "C" __attribute__((visibility("default"))) __attribute__((used))
void set_max_speed(bool enabled) {
    g_values.speed = enabled ? 5.0 : 1.0;
}

extern "C" __attribute__((visibility("default"))) __attribute__((used))
void set_unlimited_energy(bool enabled) {
    g_values.energy = enabled ? 100 : 50;
}

extern "C" __attribute__((visibility("default"))) __attribute__((used))
void set_instant_xp(bool enabled) {
    if (enabled) {
        g_values.xp += 10000;
    }
}

extern "C" __attribute__((visibility("default"))) __attribute__((used))
void unlock_all_levels(bool enabled) {
    g_values.unlocked_levels = enabled ? 99 : 1;
}

extern "C" __attribute__((visibility("default"))) __attribute__((used))
void set_no_cooldown(bool enabled) {
    g_values.skill_cooldown = enabled ? 0 : 10;
}

extern "C" __attribute__((visibility("default"))) __attribute__((used))
void set_infinite_diamonds(bool enabled) {
    g_values.diamonds = enabled ? 99999 : 50;
}

extern "C" __attribute__((visibility("default"))) __attribute__((used))
game_values get_game_values() {
    return g_values;
}
