#!/bin/bash
output_string=""
newline_char=$'\n'
while read file_line
do
    if [ "${file_line//PermitRootLogin/abc}" != "$file_line" ]; then
        output_string="$(printf '%s%s\n' "$output_string" "PermitRootLogin no")$newline_char"
    elif [ "${#file_line}" -eq 0 ]; then
        output_string="$output_string$newline_char"
    else
        output_string="$(printf '%s%s\n' "$output_string" "$file_line")$newline_char"
    fi
done < "/etc/ssh/sshd_config"
echo "$output_string"
cp "/etc/ssh/sshd_config" "sshd"/
rm "/etc/ssh/sshd_config"
echo "$output_string" | tee "/etc/ssh/sshd_config"