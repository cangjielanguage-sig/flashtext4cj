package flashtext4cj.test

import flashtext4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

@Test
public class ReplaceTest {
    @TestCase
    public func testReplace() {
        var keywordProcessor = KeywordProcessor(caseSensitive :true);
        keywordProcessor.addKeyword("java", "JavaProgramming");
        keywordProcessor.addKeyword("orange", "orange_fruit");
        keywordProcessor.addKeyword("banana", "banana_fruit");
        keywordProcessor.addKeyword("apple", "apple_fruit");
        keywordProcessor.addKeyword("is", "is");
        keywordProcessor.addKeyword("programming", "programming_language");

        @Expect(keywordProcessor.replaceKeywords("java is a Programming Language",maxCost : 0), "JavaProgramming is a Programming Language")
    }
    @TestCase
    public func testNoKeywordsCannotReplace() {
        var keywordProcessor = KeywordProcessor(caseSensitive :true);
        keywordProcessor.addKeyword("java");
        keywordProcessor.addKeyword("programming");
        @Expect(keywordProcessor.replaceKeywords("I like Python Programming.",maxCost : 0),
             "I like Python Programming.") 
    }
}
