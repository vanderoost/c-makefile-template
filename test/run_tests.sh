#!/usr/bin/env bash

print_red() { printf "\033[31m%b\033[0m" "$1"; }
print_grn() { printf "\033[32m%b\033[0m" "$1"; }

for test in "$@"
do
  printf "%-20s " $(basename "$test")

  if output=$("$test" 2>&1)
  then
    print_grn "-> ok\n"
  else
    print_red "-> fail\n"
    printf "\n%b\n\n" "$output"
    exit 1
  fi
done

print_grn "\nall tests pass\n"
