package flashtext4cj.test

import flashtext4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

@Test
public class TrieTest {
    @TestCase
    public func testTrieInsert() {
        var trie = Trie();
        trie.insert("apple", "fruit");
        @Expect(trie.contain("apple"), true)
    }

    @TestCase
    public func testTrieInsertmore() {
        var trie = Trie();
        trie.insert("banana", "fruit");
        trie.insert("orange", "fruit");
        @Expect(trie.contain("banana"), true)
        @Expect(trie.contain("orange"), true)
    }

    @TestCase
    public func testTrieCollect() {
        var words: ArrayList<String> = ArrayList<String>();
        var result: ArrayList<String> = ArrayList<String>();
        result.append("banana");
        result.append("orange");
        result.append("apple");
        var trie = Trie();
        trie.insert("banana", "fruit");
        trie.insert("orange", "fruit");
        trie.insert("apple", "fruit");
        words = trie.collectWords(trie.root)
        @Expect(words,result)
    }

    @TestCase
    public func testInsertCleanword() {
        var trie = Trie();
        trie.insert("apple", "fruit");
        var result: ArrayList<String> = ArrayList<String>();
        result.append("fruit");
        @Expect(trie.contain("apple"), true)
        @Expect(trie.getcleanword("apple"), result)
    }

    @TestCase
    public func testRemove() {
        var trie = Trie();
        var words: ArrayList<String> = ArrayList<String>();
        var result: ArrayList<String> = ArrayList<String>();
        trie.insert("banana", "fruit");
        trie.insert("orange", "fruit");
        trie.insert("apple", "fruit");
        trie.remove("apple");
        @Expect(trie.contain("apple"), false)
        @Expect(trie.contain("banana"), true)
        @Expect(trie.contain("orange"), true)
        @Expect(trie.length(), 2)
        words = trie.collectWords(trie.root)
        result.append("banana");
        result.append("orange");
        @Expect(words,result)
    }
}
