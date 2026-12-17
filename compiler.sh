#! /bin/bash

# Support des accents:
if [ "$1" == --man ]
then
	help2man -N -L C.UTF-8 -n "Editeur de texte TUI avec coloration syntaxique" --help-option=-h -i man.txt -o coloration.1 ./coloration
	exit
elif [ "$1" == --sans-accents ]
then
	sed -i 's|#include "accents.h"|//#include "accents.h"|g' coloration.h
elif [ "$1" == --avec-accents ]
then
	sed -i 's|//#include "accents.h"|#include "accents.h"|g' coloration.h
elif [ -n "$1" ]
then
	echo -e "Cette option n'est pas supportée.\n"
	echo "Les options supportées sont:"
	echo -e "--man\t\tConstruit la page de manuel du programme (nécessite help2man)"
	echo -e "--sans-accents\tCompile le programme sans le support avancé des accents"
	echo -e "--avec-accents\tCompile le programme en rétablissant ce support\n"
	echo -e "Si vous utilisez une des 2 dernières options, elle reste en vigueur"
	echo -e "  jusqu'à ce qu'elle soit annulée par l'option contraire."
	echo -e "Le support avancé des accents est activé par défaut.\n"
	exit
fi

# Compilation:
gcc coloration.c -o coloration -Wall -Wextra -lncursesw -ggdb -fsanitize=address
# -Wall et -Wextra = activent des warnings supplémentaires de gcc
# -lncursesw = link ncurses wide_characters (ncurses avec accents)
# -ggdb = dgb debugging symbols
# -fsanitize=address = débogueur de memory leaks et de Segmentation Faults

# Exécuter comme suit:
# ./coloration fichier.txt
