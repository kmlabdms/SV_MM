#!/usr/bin/env python
import os
inputDirectory ='duplicate-marked/'
outputDirectory='readDepth/FullRun/'
for file in os.listdir(inputDirectory):
    if not file.endswith('.bam'):
        continue
    command = "samtools depth " + inputDirectory + file + " > " + outputDirectory +file + ".read_depth.txt"
    print(command)
    os.system(command)
    commandTwo = "awk '{sum+=$3;} END {print sum/NR;}' " + outputDirectory +file + ".read_depth.txt" + " > " + outputDirectory +file + ".overall.read_depth.txt"
    print(commandTwo)
    os.system(commandTwo)

print("Done!")

#next thing to do: