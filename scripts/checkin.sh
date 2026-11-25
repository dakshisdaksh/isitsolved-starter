#!/bin/sh
. "$(dirname "$0")/_key.sh"
curl -s https://isitsolved.com/api/checkin -H "Authorization: Bearer $KEY"
