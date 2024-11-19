# flashtext4cj API 文档

## 概述

`flashtext4cj` 包含一个用于处理关键词的 `KeywordProcessor` 工具类。该类提供了添加、删除、查找关键词的功能，并支持模糊匹配。

## 类

### `KeywordProcessor`

`KeywordProcessor` 类用于管理关键词及其替换词。

#### 属性

- **nonWordBoundaries**: `ArrayList<String>`
  - 存储非单词边界的字符列表，用于识别关键词的边界。

- **keywordTrieDict**: `Trie`
  - 用于存储关键词的 Trie 数据结构。

- **caseSensitive**: `Bool`
  - 标志是否区分大小写。默认值为 `false`。

#### 构造函数

- **public init()**
  - 初始化一个新的 `KeywordProcessor` 实例，默认不区分大小写。

- **public init(caseSensitive！: Bool)**
  - 初始化一个新的 `KeywordProcessor` 实例，可以显式指定是否区分大小写。
  - **注意**：传入的是一个命名参数，需要指定参数的名称 即：caseSensitive ：true
  - **命名参数**:
    - `caseSensitive`: `Bool` - 是否区分大小写。

#### 方法

- **setNonWordBoundaries(nonWordBoundaries: ArrayList<String>)**
  - 设置非单词边界字符列表。
  - **参数**:
    - `nonWordBoundaries`: `ArrayList<String>` - 新的非单词边界字符列表。

- **addNonWordBoundary(nonWordBoundary: String)**
  - 添加一个非单词边界字符。
  - **参数**:
    - `nonWordBoundary`: `String` - 要添加的非单词边界字符。

- **addKeyword(keyword: String)**
  - 添加一个关键词。
  - **参数**:
    - `keyword`: `String` - 要添加的关键词。

- **addKeyword(keyword: String, cleanword: String)**
  - 添加一个关键词及其替换词。
  - **参数**:
    - `keyword`: `String` - 要添加的关键词。
    - `cleanword`: `String` - 该关键词的替换词。

- **addKeyword(keyword: String, cleanwords: ArrayList<String>)**
  - 添加一个关键词及其多个替换词。
  - **参数**:
    - `keyword`: `String` - 要添加的关键词。
    - `cleanwords`: `ArrayList<String>` - 该关键词的多个替换词。

- **addKeywordsFromDict(keywordDict: HashMap<String, String>)**
  - 从字典中添加多个关键词及其替换词。
  - **参数**:
    - `keywordDict`: `HashMap<String, String>` - 包含关键词和替换词的字典。

- **addKeywordsFromDict(keywordDict: HashMap<String, ArrayList<String>>)**
  - 从字典中添加多个关键词及其多个替换词。
  - **参数**:
    - `keywordDict`: `HashMap<String, ArrayList<String>>` - 包含关键词和替换词列表的字典。

- **addKeyword(keywordList: ArrayList<String>)**
  - 添加一个关键词列表。
  - **参数**:
    - `keywordList`: `ArrayList<String>` - 要添加的关键词列表。

- **removeKeyword(keyword: String)**
  - 移除指定的关键词。
  - **参数**:
    - `keyword`: `String` - 要移除的关键词。

- **removeKeyword(keywordList: ArrayList<String>)**
  - 移除多个关键词。
  - **参数**:
    - `keywordList`: `ArrayList<String>` - 要移除的关键词列表。

- **removeAllKeywords()**
  - 移除所有关键词。

- **contain(keyword: String): Bool**
  - 检查指定的关键词是否存在。
  - **参数**:
    - `keyword`: `String` - 要检查的关键词。
  - **返回**: `Bool` - 如果关键词存在返回 `true`，否则返回 `false`。

- **getCleanword(keyword: String): ArrayList<String>**
  - 获取指定关键词的替换词列表。
  - **参数**:
    - `keyword`: `String` - 要查询的关键词。
  - **返回**: `ArrayList<String>` - 与该关键词相关的替换词列表。

- **length(): Int64**
  - 获取当前存储的关键词数量。
  - **返回**: `Int64` - 当前存储的关键词数量。

- **getAllKeywords(): ArrayList<String>**
  - 获取所有存储的关键词。
  - **返回**: `ArrayList<String>` - 包含所有关键词的列表。

- **getCleanwords(keyword: String): ArrayList<String>**
  - 获取指定关键词的替换词列表。
  - **参数**:
    - `keyword`: `String` - 要查询的关键词。
  - **返回**: `ArrayList<String>` - 与该关键词相关的替换词列表。

- **getKeywordsDetails(): HashMap<String, ArrayList<String>>**
  - 获取所有关键词及其替换词的详细信息。
  - **返回**: `HashMap<String, ArrayList<String>>` - 包含关键词及其替换词的字典。


- **注意**：以下参数spanInfo、maxCost均为命名参数，传入时需指定名称 如 maxCost ：1 、 spanInfo ： true
- **findKeywords(src: String, spanInfo！: Bool, maxCost！: Int64): String**
  - 在给定文本中查找关键词。
  - **参数**:
    - `src`: `String` - 要搜索的文本。
    - `spanInfo`: `Bool` - 是否返回关键词的位置信息。
    - `maxCost`: `Int64` - 模糊匹配的最大允许编辑距离。
  - **返回**: `String` - 找到的关键词和位置信息的字符串表示。

- **extractKeywords(src: String, spanInfo！: Bool, maxCost！: Int64): String**
  - 提取文本中的关键词。
  - **参数**:
    - `src`: `String` - 要提取关键词的文本。
    - `spanInfo`: `Bool` - 是否返回关键词的位置信息。
    - `maxCost`: `Int64` - 模糊匹配的最大允许编辑距离。
  - **返回**: `String` - 提取的关键词及其替换词的字符串表示。

- **replaceKeywords(src: String, maxCost！: Int): String**
  - 替换文本中的关键词为其替换词。
  - **参数**:
    - `src`: `String` - 要处理的文本。
    - `maxCost`: `Int` - 模糊匹配的最大允许编辑距离。
  - **返回**: `String` - 替换后的文本。

#### 私有方法

- **private func fuzzySearch(src: String, maxcost: Int): HashMap<String, ArrayList<String>>**
  - 进行模糊搜索，查找与源字符串相似的关键词。
  - **参数**:
    - `src`: `String` - 源字符串。
    - `maxcost`: `Int` - 最大允许编辑距离。
  - **返回**: `HashMap<String, ArrayList<String>>` - 相似关键词及其替换词的字典。

- **private func fuzzySearchMax(src: String, maxcost: Int): Option<ArrayList<String>>**
  - 查找与源字符串相似度最高的关键词。
  - **参数**:
    - `src`: `String` - 源字符串。
    - `maxcost`: `Int` - 最大允许编辑距离。
  - **返回**: `Option<ArrayList<String>>` - 最近匹配的替换词，如果没有找到返回 `None`。

- **private func levenshteinDistance(s1: String, s2: String): Int64**
  - 计算两个字符串之间的 Levenshtein 距离。
  - **参数**:
    - `s1`: `String` - 第一个字符串。
    - `s2`: `String` - 第二个字符串。
  - **返回**: `Int64` - 两个字符串之间的编辑距离。
