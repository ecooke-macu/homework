#!/usr/bin/bash 
#fixed sheabang 
set -euo pipefail

#script description:
#this script generates 10random bytes
#encodes them in base64
#counts the number of bytes in both the original and encoded data 
#outputs the combined bytes count 

bytes=$(openssl rand 10)
bytes_base64=$(base64 <<<"$bytes")
bytes_count=$(wc -c <<<"$bytes")
bytes_base64_count=$(wc -c <<<"$bytes_base64")
combined_count=$((bytes_count + bytes_base64_count)) 

echo "Combined count: $combined_count" #deleted special character
echo "Bytes count: $bytes_count" 
echo "Bytes base64: $bytes_base64" #fixed variable name
ehho "Bytes base64 count: $bytes_base64_count" #fixed echo typo
