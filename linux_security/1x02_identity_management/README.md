# 0. The Ghost User Hunter

## Description

This script audits the /etc/passwd file and identifies unauthorized accounts with UID 0.

## Implementation

1. Used awk to parse the passwd file.
2. Used colon (:) as the field separator.
3. Checked whether the UID equals 0.
4. Excluded the root account.
5. Printed only unauthorized usernames.

## Usage

./0-audit_uid.sh /etc/passwd
