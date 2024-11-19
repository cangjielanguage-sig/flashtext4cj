package flashtext4cj.test

import flashtext4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

@Test
public class SpanInfoTest {
    @TestCase
    public func testSpanInfo() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false);
        keywordProcessor.addKeyword("java", "programming_language");
        keywordProcessor.addKeyword("orange", "fruit");
        keywordProcessor.addKeyword("banana", "banana_fruit");
        keywordProcessor.addKeyword("apple", "fruit");
        keywordProcessor.addKeyword("is", "to_be");
        keywordProcessor.addKeyword("programming", "coding");
        @Expect(keywordProcessor.extractKeywords("Java is a programming language",spanInfo: false,maxCost : 0),
                 "[(programming_language)][(to_be)][(coding)]")
    }
}
