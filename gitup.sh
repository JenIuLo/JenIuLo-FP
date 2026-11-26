#!/usr/bin/env bash

# 取得腳本所在的絕對路徑並切換過去 (對應 %~dp0)
MYPATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo "$MYPATH"
cd "$MYPATH" || exit 1

# 定義 ANSI 顏色代碼 (對應 !ESC![101;93m 與 !ESC![92m)
RED_BG_YELLOW='\033[101;93m'
GREEN='\033[92m'
NC='\033[0m' # 重置顏色

echo -e "${RED_BG_YELLOW}===== 1/3 與遠端同步===== 開始 ${NC}"
git pull
echo -e "${GREEN}===== 1/3 與遠端同步===== 結束${NC}"
echo ""

echo -e "${RED_BG_YELLOW}===== 2/3 變更記錄===== 開始${NC}"
git add --all

# 若需要手動輸入訊息，可取消下面這行的註解 (對應 set /p)
# read -p "請輸入相關訊息: " mes

# 若 mes 為空值，預設為 "update"
if [ -z "$mes" ]; then
    mes="update"
fi

echo "$mes"
git commit -m "$mes"
echo -e "${GREEN}===== 2/3 變更記錄===== 結束${NC}"
echo ""

echo -e "${RED_BG_YELLOW}===== 3/3 上傳更新 ===== 開始${NC}"
git push
echo -e "${GREEN}===== 3/3 上傳更新 ===== 結束${NC}"

# sleep 10
# exit 0