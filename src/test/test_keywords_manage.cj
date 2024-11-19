package flashtext4cj.test

import flashtext4cj.*
import std.unittest.*
import std.unittest.testmacro.*
import std.collection.*

@Test
public class KeywordManageTest {
    @TestCase
    public func testAddKeyword() {
        var keywordProcessor = KeywordProcessor();
        keywordProcessor.addKeyword("java");
        @Expect(keywordProcessor.length(), 1)
        @Expect(keywordProcessor.getAllKeywords().contains("java"), true)
    }


    @TestCase
    public func testAddMultipleKeywords() {
        var keywordProcessor = KeywordProcessor();
        var keywords: ArrayList<String> = ArrayList<String>();
        keywords.append("swift");
        keywords.append("kotlin");
        keywordProcessor.addKeyword(keywords);
        @Expect(keywordProcessor.length(), 2)
        @Expect(keywordProcessor.getAllKeywords().contains("swift"), true)
        @Expect(keywordProcessor.getAllKeywords().contains("kotlin"), true)
    }

    @TestCase
    public func testRemoveKeyword() {
        var keywordProcessor = KeywordProcessor();
        keywordProcessor.addKeyword("ruby");
        @Expect(keywordProcessor.length(), 1)
        keywordProcessor.removeKeyword("ruby");
        @Expect(keywordProcessor.length(), 0)
    }

    @TestCase
    public func testRemoveMultipleKeywords() {
        var keywordProcessor = KeywordProcessor();
        keywordProcessor.addKeyword("javascript");
        keywordProcessor.addKeyword("typescript");
        @Expect(keywordProcessor.length(), 2)
        var keywordsToRemove: ArrayList<String> = ArrayList<String>();
        keywordsToRemove.append("javascript");
        keywordsToRemove.append("typescript");
        keywordProcessor.removeKeyword(keywordsToRemove);
        @Expect(keywordProcessor.length(), 0)
    }

    @TestCase
    public func testGetAllKeywords() {
        var keywordProcessor = KeywordProcessor();
        keywordProcessor.addKeyword("html");
        keywordProcessor.addKeyword("css");
        var allKeywords = keywordProcessor.getAllKeywords();
        @Expect(allKeywords.size, 2)
        @Expect(allKeywords.contains("html"), true)
        @Expect(allKeywords.contains("css"), true)
    }

    @TestCase
    public func testGetCleanwords() {
        var keywordProcessor = KeywordProcessor();
        keywordProcessor.addKeyword("sql", "Structured Query Language");
        @Expect(keywordProcessor.getCleanwords("sql").contains("Structured Query Language"), true)
    }

    @TestCase
    public func testRemoveAllKeywords() {
        var keywordProcessor = KeywordProcessor();
        keywordProcessor.addKeyword("php");
        @Expect(keywordProcessor.length(), 1)
        keywordProcessor.removeAllKeywords();
        @Expect(keywordProcessor.length(), 0)
    }

    @TestCase
    public func testAddNonWordBoundaryWithMultiple() {
        var keywordProcessor = KeywordProcessor(caseSensitive :true);
        keywordProcessor.addNonWordBoundary("a");
        keywordProcessor.addKeyword("pple");
        @Expect(keywordProcessor.extractKeywords("I have an apple, a banana, and an avocado.", spanInfo: true, maxCost: 0),
             "[(pple),11,14]")
    }

}
