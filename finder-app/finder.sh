#!/bin/sh

# 1. 檢查參數是否足夠
if [ $# -lt 2 ]; then
    echo "錯誤：請提供完整參數！"
    echo "用法：$0 <目錄路徑> <搜尋字串>"
    exit 1
fi

FILESDIR=$1
SEARCHSTR=$2

# 2. 檢查路徑是否存在，且必須是一個「目錄」
if [ ! -d "$FILESDIR" ]; then
    echo "錯誤：$FILESDIR 不是一個有效的目錄！"
    exit 1
fi

# 3. 計算檔案總數
# find 找出所有檔案，wc -l 計算行數（也就是個數）
X=$(find "$FILESDIR" -type f | wc -l)

# 4. 計算匹配的總行數
# grep -r 遞迴搜尋字串，wc -l 計算總共幾行
Y=$(grep -r "$SEARCHSTR" "$FILESDIR" | wc -l)

# 5. 依照規範的格式印出結果
echo "The number of files are $X and the number of matching lines are $Y"

exit 0
