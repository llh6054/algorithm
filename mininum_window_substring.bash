#!/bin/bash

# 76. 最小覆盖子串
# 困难
# 给你一个字符串 s 、一个字符串 t 。返回 s 中涵盖 t 所有字符的最小子串。如果 s 中不存在涵盖 t 所有字符的子串，则返回空字符串 "" 。

 

# 注意：

# 对于 t 中重复字符，我们寻找的子字符串中该字符数量必须不少于 t 中该字符数量。
# 如果 s 中存在这样的子串，我们保证它是唯一的答案。
 

# 示例 1：

# 输入：s = "ADOBECODEBANC", t = "ABC"
# 输出："BANC"
# 解释：最小覆盖子串 "BANC" 包含来自字符串 t 的 'A'、'B' 和 'C'。
# 示例 2：

# 输入：s = "a", t = "a"
# 输出："a"
# 解释：整个字符串 s 是最小覆盖子串。
# 示例 3:

# 输入: s = "a", t = "aa"
# 输出: ""
# 解释: t 中两个字符 'a' 均应包含在 s 的子串中，
# 因此没有符合条件的子字符串，返回空字符串。
 

# 提示：

# m == s.length
# n == t.length
# 1 <= m, n <= 105
# s 和 t 由英文字母组成

mininum_window_substring() {
    local s="$1"
    local t="$2"
    
    if [[ -z "$s" || -z "$t" || ${#s} -lt ${#t} ]]; then
        echo ""
        return
    fi
    
    declare -A t_map    # 目标字符频率表
    declare -A window   # 窗口字符频率表
    
    local s_length=${#s}
    local t_length=${#t}
    
    # 初始化目标字符频率表
    for ((i=0; i<t_length; i++)); do
        local char="${t:i:1}"
        t_map["$char"]=$((t_map["$char"] + 1))
    done
    
    local left=0
    local right=0
    local required=${#t_map[@]}  # 需要满足的独特字符数量
    local formed=0               # 当前窗口中已满足的独特字符数量
    
    local min_length=$((s_length + 1))
    local min_start=0
    local min_end=0
    
    # 滑动窗口
    while (( right < s_length )); do
        local right_char="${s:right:1}"
        
        # 更新窗口频率表
        window["$right_char"]=$((window["$right_char"] + 1))
        
        # 检查当前字符是否满足目标要求
        if [[ -n "${t_map[$right_char]}" ]] && \
           [[ ${window[$right_char]} -eq ${t_map[$right_char]} ]]; then
            ((formed++))
        fi
        
        # 当窗口满足所有要求时，尝试收缩左边界
        while (( formed == required && left <= right )); do
            local current_length=$((right - left + 1))
            
            # 更新最小窗口
            if (( current_length < min_length )); then
                min_length=$current_length
                min_start=$left
                min_end=$right
            fi
            
            local left_char="${s:left:1}"
            
            # 收缩左边界
            window["$left_char"]=$((window["$left_char"] - 1))
            
            # 如果移除的字符是目标字符，检查是否仍然满足要求
            if [[ -n "${t_map[$left_char]}" ]] && \
               [[ ${window[$left_char]} -lt ${t_map[$left_char]} ]]; then
                ((formed--))
            fi
            
            ((left++))
        done
        
        ((right++))
    done
    
    # 返回结果
    if (( min_length > s_length )); then
        echo ""
    else
        echo "${s:min_start:min_length}"
    fi
}

# 测试函数
test_min_window() {
    echo "Testing mininum_window_substring:"
    echo "============================="
    
    local test_cases=(
        "ADOBECODEBANC ABC"
        "a aa"
        "a a"
        "abc ab"
        "abcdefghijk def"
        "bba ab"
    )
    
    for test_case in "${test_cases[@]}"; do
        local s=$(echo "$test_case" | cut -d' ' -f1)
        local t=$(echo "$test_case" | cut -d' ' -f2)
        
        local result=$(mininum_window_substring "$s" "$t")
        
        printf "s: %-15s t: %-5s -> result: '%s'\n" "$s" "$t" "$result"
    done
}

# 详细调试版本（带打印）
min_window_debug() {
    local s="$1"
    local t="$2"
    
    echo "Input: s='$s', t='$t'"
    
    if [[ -z "$s" || -z "$t" || ${#s} -lt ${#t} ]]; then
        echo "No solution: string too short or empty"
        echo ""
        return
    fi
    
    declare -A t_map
    declare -A window
    
    local s_length=${#s}
    local t_length=${#t}
    
    echo "Building frequency map for t:"
    for ((i=0; i<t_length; i++)); do
        local char="${t:i:1}"
        t_map["$char"]=$((t_map["$char"] + 1))
        echo "  $char: ${t_map[$char]}"
    done
    
    local left=0
    local right=0
    local required=${#t_map[@]}
    local formed=0
    
    local min_length=$((s_length + 1))
    local min_start=0
    
    echo "Required unique characters: $required"
    echo "Starting sliding window..."
    echo "=========================="
    
    while (( right < s_length )); do
        local right_char="${s:right:1}"
        window["$right_char"]=$((window["$right_char"] + 1))
        
        echo "Right: $right, char: '$right_char', window: ${window[$right_char]}"
        
        if [[ -n "${t_map[$right_char]}" ]] && \
           [[ ${window[$right_char]} -eq ${t_map[$right_char]} ]]; then
            ((formed++))
            echo "  Formed increased to: $formed"
        fi
        
        while (( formed == required && left <= right )); do
            local current_length=$((right - left + 1))
            
            if (( current_length < min_length )); then
                min_length=$current_length
                min_start=$left
                echo "  New min window: [$left, $right], length: $min_length"
            fi
            
            local left_char="${s:left:1}"
            window["$left_char"]=$((window["$left_char"] - 1))
            
            echo "  Left: $left, char: '$left_char', window: ${window[$left_char]}"
            
            if [[ -n "${t_map[$left_char]}" ]] && \
               [[ ${window[$left_char]} -lt ${t_map[$left_char]} ]]; then
                ((formed--))
                echo "  Formed decreased to: $formed"
            fi
            
            ((left++))
        done
        
        ((right++))
    done
    
    if (( min_length > s_length )); then
        echo "Result: No solution found"
        echo ""
    else
        local result="${s:min_start:min_length}"
        echo "Result: '$result' (positions $min_start to $((min_start + min_length - 1)))"
        echo ""
    fi
}

# 主程序
main() {
    echo "最小覆盖子串算法"
    echo "=================="
    
    # 简单测试
    test_min_window
    
    echo ""
    echo "详细调试示例:"
    echo "============="
    min_window_debug "ADOBECODEBANC" "ABC"
}

# 运行主程序
main

# 也可以直接使用：
# result=$(min_window_substring "ADOBECODEBANC" "ABC")
# echo "最小覆盖子串: $result"