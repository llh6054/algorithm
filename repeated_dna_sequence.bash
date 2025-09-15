#! /bin/bash

# Problem: Given a DNA sequence, find all the repeated DNA sequences of length 10.

# Input: A string of DNA sequence.
# Output: A list of repeated DNA sequences of length 10.

# Example:
# Input: "ATCGATCGATCGATCG"
# Output: ["ATCGATCGAT", "CGATCGATCG"]      

repeated_dna_sequence() {
    local dna_sequence=$1
    local length=${#dna_sequence}
    declare -A dna_map
    for ((i=0; i<=length-10; i++)); do
        local dna=${dna_sequence:i:10}
        ((dna_map[$dna]++))
    done
    for dna in "${!dna_map[@]}"; do
        if ((dna_map[$dna] > 1)); then
            echo $dna
        fi
    done
}

# Test
repeated_dna_sequence "ATCGATCGATCGATCG"
