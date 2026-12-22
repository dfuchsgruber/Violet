#include "types.h"
#include "pokemon/virtual.h"
#include "map/wild_pokemon.h"
#include "save.h"
#include "constants/wild_pokemon_densities.h"
#include "debug.h"

// TODO: final unown cave with n.a. letters L,O,R,S

static const wild_pokemon_unown_t wild_pokemon_unowns[] = {
	// Route 2
	{.bank = 11, .map_idx = 4, .letters = {
		UNOWN_LETTER('C'), UNOWN_LETTER('Y'), UNOWN_LETTER('H'), POKEMON_ICOGNITO_EXCLAMATION - POKEMON_EGG, 0xFF
	}},
	// Bruchfels
	{.bank = 6, .map_idx = 7, .letters = {
		UNOWN_LETTER('A'), UNOWN_LETTER('V'), UNOWN_LETTER('K'), POKEMON_ICOGNITO_QUESTION - POKEMON_EGG, 0xFF 
	}},
	// Kaskada
	{.bank = 8, .map_idx = 2, .letters = {
		UNOWN_LETTER('B'), UNOWN_LETTER('U'), UNOWN_LETTER('M'), UNOWN_LETTER('W'), 0xFF
	}},
	// Hochpolis City
	{.bank = 9, .map_idx = 4, .letters = {
		UNOWN_LETTER('E'), UNOWN_LETTER('P'), UNOWN_LETTER('Q'), UNOWN_LETTER('J'), 0xFF
	}},
	// Kaktuslabyrinth
	{.bank = 39, .map_idx = 1, .letters = {
		UNOWN_LETTER('D'), UNOWN_LETTER('G'), UNOWN_LETTER('I'), UNOWN_LETTER('X'), 0xFF
	}},
	// TODO: does not exist anymore, previously Haweiland
	{.bank = 27, .map_idx = 1, .letters = {
		UNOWN_LETTER('F'), UNOWN_LETTER('Z'), UNOWN_LETTER('N'), UNOWN_LETTER('T'), 0xFF
	}},
	// TODO: never was there to begin with
	{.bank = 34, .map_idx = 0, .letters = {
		UNOWN_LETTER('L'), UNOWN_LETTER('O'), UNOWN_LETTER('R'), UNOWN_LETTER('S'), 0xFF
	}},
	// Sentinel
	{.bank = 0xFF, .map_idx = 0xFF},
};

const u8 *wild_pokemon_get_unown_letters_of_header(u8 bank, u8 map_idx) {
    for (int i = 0; wild_pokemon_unowns[i].bank != 0xFF || wild_pokemon_unowns[i].map_idx != 0xFF; i++) {
        if (wild_pokemon_unowns[i].bank == bank && wild_pokemon_unowns[i].map_idx == map_idx) {
            return wild_pokemon_unowns[i].letters;
        }
    }
    return NULL;
}

const u8 *wild_pokemon_get_current_unown_letters() {
	return wild_pokemon_get_unown_letters_of_header(save1->bank, save1->map);
}