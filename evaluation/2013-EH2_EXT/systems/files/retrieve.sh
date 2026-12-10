#!/bin/bash

# Download the archive
wget  -O 2013-EH2-EXT.tar https://data.cstr.ed.ac.uk/blizzard/wavs_and_scores/2013-EH2-EXT.tar.gz

# Untar it (yes the extension is wrong, it's my fault)
tar -xvf 2013-EH2-EXT.tar

# Now copy wav files
SYSTEMS=("C" "fastpitch_wg" "fastpitch_wn" "K" "N" "tacotron_wg" "tacotron_wn")
for system in ${SYSTEMS[@]}; do
    mkdir $system
    cp -v 2013-EH2-EXT/$system/submission_directory/2013/EH2-EXT/audiobook_sentences/*.wav $system
    cp -v 2013-EH2-EXT/$system/submission_directory/2013/EH2-EXT/sus/*.wav $system
    cp -v 2013-EH2-EXT/$system/submission_directory/2013/EH2-EXT/news/*.wav $system
done

# CTRL files are not in a submission_directory
mkdir CTRL
cp -v 2013-EH2-EXT/CTRL/*.wav CTRL

# natural16 only has audiobook sentences
mkdir natural16
cp -v 2013-EH2-EXT/natural16/submission_directory/2013/EH2-EXT/audiobook_sentences/*.wav natural16

# Clean unnecessary part
rm -rfv 2013-EH2-EXT*
