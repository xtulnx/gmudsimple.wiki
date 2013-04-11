#!/bin/sh



gawk '{print $0 "---"; system(" [ -e \"" $1 "\" -a ! -e \"thumb_" $1 "\" ] && ./convert_thumb.sh \""$1"\" \""$2"\"");}' thumb_list.txt
