package flashtext4cj.test

import flashtext4cj.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class CaseSensitivityTest {
    @TestCase
    public func testCaseInsensitive() {
        var keywordProcessor = KeywordProcessor(caseSensitive :false);
        keywordProcessor.addKeyword("Java");
        @Expect(keywordProcessor.extractKeywords("java is a programming language", spanInfo: false,maxCost : 0),
             "[(java)]")
    }
}

