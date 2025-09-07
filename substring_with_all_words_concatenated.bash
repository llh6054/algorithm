#!/bin/bash

# 30. 串联所有单词的子串

# 给定一个字符串 s 和一个字符串数组 words。 words 中所有字符串 长度相同。

#  s 中的 串联子串 是指一个包含  words 中所有字符串以任意顺序排列连接起来的子串。

# 例如，如果 words = ["ab","cd","ef"]， 那么 "abcdef"， "abefcd"，"cdabef"， "cdefab"，"efabcd"， 和 "efcdab" 都是串联子串。 "acdbef" 不是串联子串，因为他不是任何 words 排列的连接。
# 返回所有串联子串在 s 中的开始索引。你可以以 任意顺序 返回答案。

 

# 示例 1：

# 输入：s = "barfoothefoobarman", words = ["foo","bar"]
# 输出：[0,9]
# 解释：因为 words.length == 2 同时 words[i].length == 3，连接的子字符串的长度必须为 6。
# 子串 "barfoo" 开始位置是 0。它是 words 中以 ["bar","foo"] 顺序排列的连接。
# 子串 "foobar" 开始位置是 9。它是 words 中以 ["foo","bar"] 顺序排列的连接。
# 输出顺序无关紧要。返回 [9,0] 也是可以的。
# 示例 2：

# 输入：s = "wordgoodgoodgoodbestword", words = ["word","good","best","word"]
# 输出：[]
# 解释：因为 words.length == 4 并且 words[i].length == 4，所以串联子串的长度必须为 16。
# s 中没有子串长度为 16 并且等于 words 的任何顺序排列的连接。
# 所以我们返回一个空数组。
# 示例 3：

# 输入：s = "barfoofoobarthefoobarman", words = ["bar","foo","the"]
# 输出：[6,9,12]
# 解释：因为 words.length == 3 并且 words[i].length == 3，所以串联子串的长度必须为 9。
# 子串 "foobarthe" 开始位置是 6。它是 words 中以 ["foo","bar","the"] 顺序排列的连接。
# 子串 "barthefoo" 开始位置是 9。它是 words 中以 ["bar","the","foo"] 顺序排列的连接。
# 子串 "thefoobar" 开始位置是 12。它是 words 中以 ["the","foo","bar"] 顺序排列的连接。
 

# 提示：

# 1 <= s.length <= 104
# 1 <= words.length <= 5000
# 1 <= words[i].length <= 30
# words[i] 和 s 由小写英文字母组成


#!/bin/bash

#!/bin/bash

#!/bin/bash

#!/bin/bash

substring_with_all_words_concatenated() {
    local str="$1"
    shift
    local -a words=("$@")

    local str_length=${#str}
    local words_length=${#words[@]}
    local word_length=${#words[0]}
    local words_total_length=$((words_length * word_length))

    local -a result_indices=()

    # 统计 words 中每个单词出现次数
    declare -A word_count
    for w in "${words[@]}"; do
        ((word_count[$w]++))
    done

    # 遍历所有可能的起点
    for ((i=0; i<=str_length - words_total_length; i++)); do
        declare -A seen
        local matched=1

        for ((j=0; j<words_total_length; j+=word_length)); do
            local tmp=${str:i+j:word_length}
            # 判断 tmp 是否在 words 中
            if ! [[ -v word_count[$tmp] ]]; then
                matched=0
                break
            fi
            ((seen[$tmp]++))
            if (( seen[$tmp] > word_count[$tmp] )); then
                matched=0
                break
            fi
        done

        (( matched == 1 )) && result_indices+=($i)
    done

    echo "${result_indices[@]}"
}

# 测试
str="barfoothefoobarman"
words=("foo" "bar")
substring_with_all_words_concatenated "$str" "${words[@]}"
# ✅ 输出: 0 9





