#!/bin/bash
# Search for password entries
grep -rl "password =" "$1" 2>/dev/null
