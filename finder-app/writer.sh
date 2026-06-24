#!/bin/sh

if [ $# -lt 2 ]; then
    echo "錯誤：請提供完整參數！"
    echo "用法：$0 <檔案路徑> <寫入字串>"
    exit 1
fi

WRITEFILE=$1
WRITESTR=$2
DIRPATH=$(dirname "$WRITEFILE")

mkdir -p "$DIRPATH"
echo "$WRITESTR" > "$WRITEFILE"

if [ $? -ne 0 ]; then
    echo "錯誤：無法建立或寫入檔案 $WRITEFILE"
    exit 1
fi

exit 0
