#!/bin/bash

# 3. 无重复字符的最长子串
# 中等
# 相关标签
# premium lock icon
# 相关企业
# 提示
# 给定一个字符串 s ，请你找出其中不含有重复字符的 最长 子串 的长度。

# 示例 1:

# 输入: s = "abcabcbb"
# 输出: 3 
# 解释: 因为无重复字符的最长子串是 "abc"，所以其长度为 3。
# 示例 2:

# 输入: s = "bbbbb"
# 输出: 1
# 解释: 因为无重复字符的最长子串是 "b"，所以其长度为 1。
# 示例 3:

# 输入: s = "pwwkew"
# 输出: 3
# 解释: 因为无重复字符的最长子串是 "wke"，所以其长度为 3。
#      请注意，你的答案必须是 子串 的长度，"pwke" 是一个子序列，不是子串。
 

# 提示：

# 0 <= s.length <= 5 * 104
# s 由英文字母、数字、符号和空格组成

longest_substring_without_repeating_character() {
    local str=$1
    local length=${#str}
    declare -A sub_str_map

    local left=0
    local max_length=0
    local current_length=0
    local longest_substring=""

    echo "=== Start processing string: '$str' ==="
    for ((right=0; right<length; right++)); do
        local char=${str:right:1}

        # 调试输出
        echo "Before while: left=$left, right=$right, char=$char, sub_str_map=${sub_str_map[*]}"

        while [[ -n ${sub_str_map[$char]} && ${sub_str_map[$char]} -ge $left ]]; do
            ((left++))
            echo "  [Inside while] left incremented to $left because '${char}' was seen at index ${sub_str_map[$char]}"
        done

        sub_str_map[$char]=$right
        current_length=$((right-left+1))

        echo "After update: left=$left, right=$right, char=$char, current_length=$current_length, max_length=$max_length, sub_str_map=${sub_str_map[*]}"

        if [[ $current_length -gt $max_length ]]; then
            max_length=$current_length
            longest_substring=${str:left:current_length}
            echo "  [Update] New max_length=$max_length, longest_substring='$longest_substring'"
        fi
    done

    echo "Result: input='$str', longest substring length=$max_length, substring='$longest_substring'"
    echo "====================================="
}

# 测试
longest_substring_without_repeating_character "abcabcbb"
longest_substring_without_repeating_character "bbbbb"
longest_substring_without_repeating_character "pwwkew"

