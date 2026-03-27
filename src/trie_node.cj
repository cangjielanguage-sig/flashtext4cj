package flashtext4cj

import std.collection.*

public class TrieNode {
    public let children: HashMap<Rune, TrieNode> = HashMap<Rune, TrieNode>();
    public let cleanWord: ArrayList<String> = ArrayList<String>();
    public var wordTillNow: String = ""
    public var isEndOfWord: Bool = false;
}

public class Trie {
    public let root: TrieNode
    private var len: Int64

    public init() {
        root = TrieNode()
        len = 0
    }

    public func insert(word: String, cleanword: String): Bool {
        var node = root
        for (ch in word.toRuneArray()) {
            if (!node.children.contains(ch)) {
                node.children.add(ch, TrieNode())
            }
            node = node.children[ch]
        }
        len++
        node.isEndOfWord = true
        node.cleanWord.add(cleanword)
        return true
    }

    public func insert(word: String, cleanwords: ArrayList<String>): Bool {
        var node = root
        for (ch in word.toRuneArray()) {
            if (!node.children.contains(ch)) {
                node.children.add(ch, TrieNode())
            }
            node = node.children[ch]
        }
        len++;
        node.isEndOfWord = true
        for (w in cleanwords) {
            node.cleanWord.add(w)
        }
        return true
    }

    public func contain(word: String): Bool {
        var node = root;
        for (ch in word.toRuneArray()) {
            if (!node.children.contains(ch)) {
                return false
            }
            node = node.children[ch]
        }
        return node.isEndOfWord
    }

    public func collectWords(node: TrieNode): ArrayList<String> {
        let words: ArrayList<String> = ArrayList<String>();
        return collect(node, words)
    }

    private func collect(node: TrieNode, words: ArrayList<String>): ArrayList<String> {
        var result: ArrayList<String> = words
        for ((key, value) in node.children) {
            var builder = StringBuilder(node.wordTillNow)
            builder.append(key.toString())
            value.wordTillNow = builder.toString()
            node.children.add(key, value)
            if (value.isEndOfWord) {
                words.add(value.wordTillNow)
            }
            result = collect(value, result)
        }
        return result
    }

    public func getcleanword(word: String): ArrayList<String> {
        var node = root;
        for (ch in word.toRuneArray()) {
            if (!node.children.contains(ch)) {
                return ArrayList<String>()
            }
            node = node.children[ch]
        }
        return node.cleanWord
    }

    public func remove(word: String): Bool {
        if (!contain(word)) {
            return false
        }
        var node = root;
        for (ch in word.toRuneArray()) {
            var child = node.children[ch]
            if (child.children.size == 1) {
                node.children.remove(ch)
                len--
                return true
            }
            node = child
        }
        node.isEndOfWord = false
        len--
        return true
    }

    public func length(): Int64 {
        return len
    }
}
