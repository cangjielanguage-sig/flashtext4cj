package flashtext4cj.test

import flashtext4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

@Test
public class FuzzTest {
    @TestCase
    public func testFuzzyMatching() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false);
        keywordProcessor.addKeyword("apple", "APPLE");
        keywordProcessor.addKeyword("banana", "BANANA");
        keywordProcessor.addKeyword("orange", "ORANGE");
        keywordProcessor.addKeyword("grape", "FRUIT");
        @Expect(keywordProcessor.extractKeywords("I like apples and bananas.", maxCost: 1, spanInfo: true),
             "[(APPLE),7,12][(BANANA),18,24]")
        let result = keywordProcessor.replaceKeywords("I like applo and bannana.", maxCost: 1);
        @Expect(result, "I like APPLE and BANANA.")
    }

    @TestCase
    public func testNoFuzzyMatching() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false);
        keywordProcessor.addKeyword("apple");
        keywordProcessor.addKeyword("banana");
        @Expect(keywordProcessor.extractKeywords("I like pineapple.", maxCost: 1, spanInfo: true),
             "No keywords found")
    }

    @TestCase
    public func testFuzzyMatchWithBigMaxCost() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("apple")
        keywordProcessor.addKeyword("banana")
        keywordProcessor.addKeyword("orange")
        @Expect(keywordProcessor.extractKeywords("I like aple and bnnana.", maxCost:100, spanInfo: true),
            "[(apple),0,0][(banana),0,0][(orange),0,0][(apple),2,5][(banana),2,5][(orange),2,5][(apple),7,10][(banana),7,10][(orange),7,10][(apple),12,14][(banana),12,14][(orange),12,14][(apple),16,21][(banana),16,21][(orange),16,21][(apple),16,22][(banana),16,22][(orange),16,22]")
    }

    @TestCase
    public func testFuzzyMatchingFindkeyword() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("banana")
        @Expect(keywordProcessor.findKeywords("I like to eat bananas.", spanInfo: true, maxCost: 1),
            "[banana,14,20]")
    }
}
