#!/bin/bash

# Рекурсивний підрахунок файлів за розширенням

if [ "$#" -ne 2 ]; then
    echo "Використання: $0 <директорія> <розширення>"
    echo "Приклад: $0 /etc conf"
    exit 1
fi

TARGET_DIR="$1"
EXTENSION="${2#.}"

if [ ! -d "$TARGET_DIR" ]; then
    echo "Помилка: директорія не існує"
    exit 1
fi

file_count=0
total_size=0

while IFS= read -r size; do
    file_count=$((file_count + 1))
    total_size=$((total_size + size))
done < <(find "$TARGET_DIR" -type f -name "*.$EXTENSION" -printf '%s\n' 2>/dev/null)

size_mb=$(awk "BEGIN {printf \"%.2f\", $total_size / 1048576}")

echo "=================================="
echo "       СТАТИСТИКА ФАЙЛІВ"
echo "=================================="
echo "Директорія: $TARGET_DIR"
echo "Розширення: .$EXTENSION"
echo "Кількість файлів: $file_count"
echo "Загальний розмір: $total_size байт"
echo "Загальний розмір: $size_mb МБ"
echo "=================================="

exit 0