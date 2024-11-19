package flashtext4cj

import std.collection.*
import std.core.*

public class KeywordProcessor {
    private var nonWordBoundaries: ArrayList<String> = ArrayList<String>(
        [" ", "\n", "\t", "\r", "\f", "\v", ",", ".", ";", ":", "!", "?", "(", ")", "[", "]", "{", "}", "<", ">", "'",
        "\"", "#", "$", "%", "&", "*", "+", "-", "/", "\\", "^", "|", "~", "`", "=", "@", "_"]);
    private var keywordTrieDict: Trie = Trie()
    private var caseSensitive: Bool = false

    public init() {}

    public init(caseSensitive!: Bool) {
        this.caseSensitive = caseSensitive
    }

    public func setNonWordBoundaries(nonWordBoundaries: ArrayList<String>) {
        this.nonWordBoundaries = nonWordBoundaries
    }

    public func addNonWordBoundary(nonWordBoundary: String) {
        this.nonWordBoundaries.append(nonWordBoundary)
    }

    public func addKeyword(keyword: String) {
        var temp = keyword
        if (!caseSensitive) {
            temp = temp.toAsciiLower()
        }
        keywordTrieDict.insert(temp, temp)
    }

    public func addKeyword(keyword: String, cleanword: String) {
        var temp = keyword
        if (!caseSensitive) {
            temp = temp.toAsciiLower()
        }
        keywordTrieDict.insert(temp, cleanword)
    }

    public func addKeyword(keyword: String, cleanwords: ArrayList<String>) {
        var temp = keyword
        if (!caseSensitive) {
            temp = temp.toAsciiLower()
        }
        keywordTrieDict.insert(temp, cleanwords)
    }

    public func addKeywordsFromDict(keywordDict: HashMap<String, String>) {
        for ((key, value) in keywordDict) {
            keywordTrieDict.insert(key, value)
        }
    }

    public func addKeywordsFromDict(keywordDict: HashMap<String, ArrayList<String>>) {
        for ((key, value) in keywordDict) {
            keywordTrieDict.insert(key, value)
        }
    }

    public func addKeyword(keywordList: ArrayList<String>) {
        for (keyword in keywordList) {
            keywordTrieDict.insert(keyword, keyword)
        }
    }

    public func removeKeyword(keyword: String) {
        var temp = keyword
        if (!caseSensitive) {
            temp = temp.toAsciiLower()
        }
        keywordTrieDict.remove(temp)
    }

    public func removeKeyword(keywordList: ArrayList<String>) {
        for (keyword in keywordList) {
            keywordTrieDict.remove(keyword)
        }
    }

    public func removeAllKeywords() {
        keywordTrieDict = Trie()
    }

    public func contain(keyword: String): Bool {
        var temp = keyword
        if (!caseSensitive) {
            temp = temp.toAsciiLower()
        }
        return keywordTrieDict.contain(temp)
    }

    public func getCleanword(keyword: String): ArrayList<String> {
        var temp = keyword
        if (!caseSensitive) {
            temp = temp.toAsciiLower()
        }
        return keywordTrieDict.getcleanword(temp)
    }

    public func length(): Int64 {
        return keywordTrieDict.length()
    }

    public func getAllKeywords(): ArrayList<String> {
        return keywordTrieDict.collectWords(keywordTrieDict.root);
    }

    public func getCleanwords(keyword: String): ArrayList<String> {
        return keywordTrieDict.getcleanword(keyword)
    }

    public func getKeywordsDetails(): HashMap<String, ArrayList<String>> {
        let result: HashMap<String, ArrayList<String>> = HashMap<String, ArrayList<String>>();
        let keywords = keywordTrieDict.collectWords(keywordTrieDict.root)
        for (keyword in keywords) {
            result.put(keyword, keywordTrieDict.getcleanword(keyword))
        }
        return result;
    }

    public func findKeywords(src: String, spanInfo!: Bool, maxCost!: Int64): String {
        var temp = src
        if (!caseSensitive) {
            temp = temp.toAsciiLower()
        }
        let input = temp.toRuneArray()
        let keywordsFound: ArrayList<String> = ArrayList<String>()
        let spans: ArrayList<(Int64, Int64)> = ArrayList<(Int64, Int64)>()
        var word = ""
        var start = -1
        var i = 0
        let srcLen = input.size

        while (i < srcLen) {
            let ch = input[i]
            if (nonWordBoundaries.contains(ch.toString())) {
                if (word.size > 0) {
                    if (keywordTrieDict.contain(word)) {
                        keywordsFound.append(word)
                        spans.append((start, i - 1))
                    } else {
                        let fuzzyResults = fuzzySearch(word, maxCost);
                        for ((fuzzyKeyword, fuzzyCleanWords) in fuzzyResults) {
                            if (!keywordsFound.contains(fuzzyKeyword)) {
                                keywordsFound.append(fuzzyKeyword)
                                spans.append((start, i - 1))
                            }
                        }
                    }
                    word = ""
                }
                i += 1
                continue
            }
            if (word.isEmpty()) {
                start = i
            }
            word += ch.toString()
            i += 1
        }

        if (word.size > 0 && keywordTrieDict.contain(word) && !keywordsFound.contains(word)) {
            keywordsFound.append(word)
            spans.append((start, srcLen - 1))
        }
        if (keywordsFound.size == 0) {
            return "No keywords found"
        }

        var builder: StringBuilder = StringBuilder()
        for (index in 0..keywordsFound.size) {
            let keyword = keywordsFound[index]
            let span = spans[index]
            builder.append("[")
            builder.append(keyword)
            if (spanInfo) {
                builder.append(",")
                builder.append(span[0].toString())
                builder.append(",")
                builder.append(span[1].toString())
            }
            builder.append("]")
        }
        return builder.toString()
    }

    public func extractKeywords(src: String, spanInfo!: Bool, maxCost!: Int64): String {
        var temp = src
        if (!caseSensitive) {
            temp = temp.toAsciiLower()
        }
        let input = temp.toRuneArray()
        let keywordsFound: ArrayList<String> = ArrayList<String>()
        let spans: ArrayList<(Int64, Int64)> = ArrayList<(Int64, Int64)>()
        let clean_words: ArrayList<ArrayList<String>> = ArrayList<ArrayList<String>>()
        var word = ""
        var start = -1
        var i = 0
        let srcLen = input.size

        while (i < srcLen) {
            let ch = input[i]
            if (nonWordBoundaries.contains(ch.toString())) {
                if (word.size > 0) {
                    if (keywordTrieDict.contain(word)) {
                        keywordsFound.append(word)
                        spans.append((start, i - 1))
                        let cleanWordList = keywordTrieDict.getcleanword(word)
                        clean_words.append(cleanWordList)
                    } else {
                        var fuzzyResults = fuzzySearch(word, maxCost);
                        for ((fuzzyKeyword, fuzzyCleanWords) in fuzzyResults) {
                            keywordsFound.append(fuzzyKeyword)
                            spans.append((start, i - 1))
                            clean_words.append(fuzzyCleanWords)
                        }
                    }
                    word = ""
                }
                i += 1
                continue
            }
            if (word.isEmpty()) {
                start = i
            }
            word += ch.toString()
            i += 1
        }

        if (keywordTrieDict.contain(word)) {
            keywordsFound.append(word)
            spans.append((start, srcLen - 1))
            let cleanWordList = keywordTrieDict.getcleanword(word)
            clean_words.append(cleanWordList)
        } else {
            let fuzzyResults = fuzzySearch(word, maxCost)
            for ((fuzzyKeyword, fuzzyCleanWords) in fuzzyResults) {
                keywordsFound.append(fuzzyKeyword)
                spans.append((start, srcLen - 1))
                clean_words.append(fuzzyCleanWords)
            }
        }

        if (keywordsFound.size == 0) {
            return "No keywords found"
        }
        
        var builder: StringBuilder = StringBuilder()
        for (index in 0..keywordsFound.size) {
            let cleanWordList = clean_words[index]
            let span = spans[index]

            builder.append("[")
            for (clean_word in cleanWordList) {
                builder.append("(")
                builder.append(clean_word)
                builder.append(")")
                if (i < cleanWordList.size - 1) {
                    builder.append(", ")
                }
            }
            if (spanInfo) {
                builder.append(",")
                builder.append(span[0].toString())
                builder.append(",")
                builder.append(span[1].toString())
            }
            builder.append("]")
        }
        return builder.toString()
    }

    public func replaceKeywords(src: String, maxCost!: Int): String {
        let input = src.toRuneArray()
        let result = StringBuilder()
        var word = ""
        var i = 0
        var node = keywordTrieDict.root
        
        while (i < input.size) {
            let ch = input[i]
            if (nonWordBoundaries.contains(ch.toString())) {
                if (word.size > 0) {
                    var searchWord: String
                    if (caseSensitive) {
                        searchWord = word
                    } else {
                        searchWord = word.toAsciiLower()
                    }
                    if (keywordTrieDict.contain(searchWord)) {
                        let cleanWord = keywordTrieDict.getcleanword(searchWord)
                        result.append(cleanWord[0])
                    } else {
                        let closeMatche = fuzzySearchMax(word, maxCost)
                        if (closeMatche.isSome()) {
                            let cleanWords = closeMatche.getOrThrow()
                            result.append(cleanWords[0])
                        } else {
                            result.append(word)
                        }
                    }
                    word = ""
                }
                result.append(ch.toString())
                i += 1
                continue
            }
            word += ch.toString()
            if (node.children.contains(ch)) {
                node = node.children.get(ch).getOrThrow()
            } else {
                node = keywordTrieDict.root
            }

            i += 1
        }

        if (word.size > 0) {
            let searchWord: String
            if (caseSensitive) {
                searchWord = word
            } else {
                searchWord = word.toAsciiLower()
            }
            if (keywordTrieDict.contain(searchWord)) {
                let cleanWord = keywordTrieDict.getcleanword(searchWord)
                result.append(cleanWord[0])
            } else {
                let closeMatches = fuzzySearch(word, maxCost)
                if (!closeMatches.isEmpty()) {
                    for ((matched, cleanWords) in closeMatches) {
                        result.append(cleanWords[0])
                    }
                } else {
                    result.append(word)
                }
            }
        }
        return result.toString()
    }

    private func fuzzySearch(src: String, maxcost: Int): HashMap<String, ArrayList<String>> {
        var results: HashMap<String, ArrayList<String>> = HashMap<String, ArrayList<String>>()
        let keywords = getAllKeywords()
        for (k in keywords) {
            let distance = levenshteinDistance(src, k)
            if (distance <= maxcost) {
                let cleanWords = getCleanwords(k)
                results.put(k, cleanWords)
            }
        }
        return results
    }

    private func fuzzySearchMax(src: String, maxcost: Int): Option<ArrayList<String>> {
        var closestMatch: String = ""
        var closestCleanWords: ArrayList<String> = ArrayList<String>()
        var minimumDistance: Int = Int.Max
        let keywords = getAllKeywords()
        for (k in keywords) {
            let distance = levenshteinDistance(src, k)
            if (distance <= maxcost) {
                if (distance < minimumDistance) {
                    minimumDistance = distance
                    closestMatch = k
                    closestCleanWords = getCleanwords(k)
                } else if (distance == minimumDistance && closestMatch == "") {
                    closestMatch = k
                    closestCleanWords = getCleanwords(k)
                }
            }
        }
        if (closestMatch != "") {
            return Some(closestCleanWords)
        } else {
            return None
        }
    }

    private func levenshteinDistance(s1: String, s2: String): Int64 {
        let len1 = s1.size
        let len2 = s2.size
        if (s1 == s2) {
            return 0
        }
        if (s1.isEmpty()) {
            return len2
        }
        if (s2.isEmpty()) {
            return len1
        }
        let first = s1.toRuneArray()
        let second = s2.toRuneArray()
        let matrix = Array(len1 + 1, {_ => Array(len2 + 1, repeat: 0)})
        for (i in 0..=len1) {
            matrix[i][0] = i
        }
        for (j in 0..=len2) {
            matrix[0][j] = j
        }
        for (i in 1..=len1) {
            for (j in 1..=len2) {
                if (first[i - 1] == second[j - 1]) {
                    matrix[i][j] = matrix[i - 1][j - 1]
                } else {
                    let ins = matrix[i][j - 1] + 1
                    let del = matrix[i - 1][j] + 1
                    let sub = matrix[i - 1][j - 1] + 1
                    matrix[i][j] = min(min(ins, del), sub)
                }
            }
        }
        return matrix[len1][len2]
    }
}
