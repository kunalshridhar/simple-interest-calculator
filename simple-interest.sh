#!/bin/bash

set -e

echo "Simple Interest Calculator"

read -r -p "Enter principal amount: " principal
read -r -p "Enter annual rate of interest (%): " rate
read -r -p "Enter time period (years): " time

if ! command -v bc >/dev/null 2>&1; then
  echo "Error: 'bc' is required. Install it and try again."
  exit 1
fi

interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)
printf "Simple Interest: %s\n" "$interest"
