#!/bin/bash
number=$((RANDOM % 100 + 1))
attempts=0
while ((attempts < 5)); do
    read -r -p "Вгадайте число від 1 до 100: " guess || exit 1
    if [[ ! $guess =~ ^[0-9]{1,3}$ ]]; then
        echo "Введіть число."
        continue
    fi
    guess=$((10#$guess))
    ((attempts++))
    if ((guess == number)); then
        echo "Вітаємо! Ви вгадали правильне число."
        exit 0
    elif ((guess > number)); then
        echo "Занадто високо"
    else
        echo "Занадто низько"
    fi
done
echo "Вибачте, у вас закінчилися спроби. Правильним числом було $number"
