package flashtext4cj.test

import flashtext4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

@Test
public class ExtractTest {
    @TestCase
    public func testExtract() {
        var keywordProcessor = KeywordProcessor(caseSensitive :true);
        keywordProcessor.addKeyword("java", "programming_language");
        keywordProcessor.addKeyword("orange", "fruit");
        keywordProcessor.addKeyword("banana", "banana_fruit");
        keywordProcessor.addKeyword("apple", "fruit");
        keywordProcessor.addKeyword("is", "to_be");
        keywordProcessor.addKeyword("programming", "coding");
        @Expect(keywordProcessor.extractKeywords("java is a programming language",spanInfo: true,maxCost : 0),
                 "[(programming_language),0,3][(to_be),5,6][(coding),10,20]")
    }

    @TestCase
    public func testMultipleKeywords() {
        var keywordProcessor = KeywordProcessor(caseSensitive :true);
        var keyword_list: ArrayList<String> = ArrayList<String>();
        keyword_list.append("fruit01");
        keyword_list.append("fruit02");
        keywordProcessor.addKeyword("banana", "banana_fruit");
        keywordProcessor.addKeyword("banana", "yellow_fruit");
        keywordProcessor.addKeyword("apple", keyword_list);
        keywordProcessor.addKeyword("is", "to_be");
        @Expect(keywordProcessor.extractKeywords("apple is the best fruit.",spanInfo: true,maxCost : 0),
                 "[(fruit01)(fruit02),0,4][(to_be),6,7]")
    }

    @TestCase
    public func testNoKeywordsFound() {
        var keywordProcessor = KeywordProcessor(caseSensitive :true);
        keywordProcessor.addKeyword("Java");
        keywordProcessor.addKeyword("programming");
        @Expect(keywordProcessor.extractKeywords("I like Python Programming.", spanInfo: false,maxCost : 0),
             "No keywords found")
    }

    @TestCase
    public func testKeywordsWithExtraSpaces() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("banana")
        @Expect(keywordProcessor.extractKeywords("  banana  ", spanInfo: true, maxCost: 0),
            "[(banana),2,7]")
    }

    @TestCase
    public func testKeywordsWithPunctuation() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("java")
        keywordProcessor.addKeyword("programming")
        @Expect(keywordProcessor.extractKeywords("Java, Python; and programming!", spanInfo: true, maxCost: 0),
            "[(java),0,3][(programming),18,28]")
    }

    @TestCase
    public func testMultipleFuzzyMatches() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("apple")
        keywordProcessor.addKeyword("banana")
        @Expect(keywordProcessor.extractKeywords("I like aple and bnnana.", spanInfo: true, maxCost: 1),
            "[(apple),7,10][(banana),16,21]")
    }

    @TestCase
    public func testSameMatches() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("apple","a")
        keywordProcessor.addKeyword("apple","b")
        @Expect(keywordProcessor.extractKeywords("I like aple and bnnana.", spanInfo: true, maxCost: 1),
            "[(a)(b),7,10]")
    }

    @TestCase
    public func testSameCleanWordMatches() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("apple","a")
        keywordProcessor.addKeyword("banana","a")
        @Expect(keywordProcessor.extractKeywords("I like aple and bnnana.", spanInfo: true, maxCost: 1),
            "[(a),7,10][(a),16,21]")
    }

    @TestCase
    public func testKeywordsAtTheStart() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("java")
        keywordProcessor.addKeyword("programming")
        @Expect(keywordProcessor.extractKeywords("java is a programming language.", spanInfo: true, maxCost: 0),
            "[(java),0,3][(programming),10,20]")
    }

    @TestCase
    public func testKeywordsAtTheTnd() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("python")
        @Expect(keywordProcessor.extractKeywords("I love python", spanInfo: true, maxCost: 0),
            "[(python),7,12]")
    }

    @TestCase
    public func testMultiKeywordsfound() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("apple")
        @Expect(keywordProcessor.extractKeywords("apple apple banana banana banana.", spanInfo: true, maxCost: 0),
            "[(apple),0,4][(apple),6,10]")
    }

    @TestCase
    public func testFindkeywordsAtTheStart() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("java")
        @Expect(keywordProcessor.findKeywords("java is great.", spanInfo: true, maxCost: 0),
            "[java,0,3]")
    }

    @TestCase
    public func testFindkeywordsAtTheTnd() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false)
        keywordProcessor.addKeyword("programming")
        @Expect(keywordProcessor.findKeywords("I enjoy programming", spanInfo: true, maxCost: 0),
            "[programming,8,18]")
    }
}
