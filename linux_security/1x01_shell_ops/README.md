# 0. The Global Redirector

## Description

This script redirects both standard output (stdout) and standard error (stderr) to a file.

## Usage

```bash
./0-logging.sh execution.log

# 1. No Temp Files

## Description

This script compares the current order of usernames in a file against their sorted order using process substitution.

## Usage

```bash
./1-compare.sh /etc/passwd

## 2. The Mass Processor

### Description
This task uses `find` and `xargs` to rename all `.log` files in a directory by adding the `.old` extension.

### Script
`2-mass_rename.sh`

### Steps
1. Used `find` to locate all `.log` files in the target directory.
2. Used `-print0` and `xargs -0` to safely handle filenames.
3. Used `mv` to rename each file by adding `.old`.
4. Tested the script on `/var/log/app` using `lab-run`.

### Flag
`503e1020b5ffdbf3854170fedf122147`
