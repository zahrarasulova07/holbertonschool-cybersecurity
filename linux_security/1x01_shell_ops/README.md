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

## 3. The Anonymizer

### Description
This task uses sed and regular expressions to replace valid IPv4 addresses with [REDACTED_IP].

### Script
`3-anonymize.sh`

### Steps
1. Used sed with extended regular expressions.
2. Matched valid IPv4 addresses.
3. Replaced each matched IP with [REDACTED_IP].
4. Printed the result to stdout without modifying the original file.
5. Tested the script on /etc/app.conf using lab-run.

### Flag
`3f5c4a6f471f624d856932e94fa1f3ab`

## 4. The Advanced Filter

### Description
This task uses ls -l and awk to list filenames of files larger than 1024 bytes.

### Script
`4-heavy_files.sh`

### Steps
1. Used `ls -l` to list directory contents.
2. Used `awk` to check file sizes greater than 1024 bytes.
3. Printed only the filenames of matching files.
4. Tested the script on `/srv/data`.

### Flag
`bb664cf8e9d11de6dd43cb6d9e7e4ae2`
