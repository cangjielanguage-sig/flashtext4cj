<div align="center">
<h1>FlashText4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.1.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.56.4-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-100.0%25-brightgreen" style="display: inline-block;" />
<!-- <img alt="" src="https://img.shields.io/badge/state-孵化/毕业-brightgreen" style="display: inline-block;" /> -->
<!-- <img alt="" src="https://img.shields.io/badge/domain-HOS/Cloud-brightgreen" style="display: inline-block;" /> --> -->
</p>

## <img alt="" src="doc/readme_image/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 1 介绍



### 1.1项目特性

- 相比正则表达式提供快速关键词查询方案
- 本项目用于提取和替换文本中的关键词，参考[flashtext](https://github.com/vi3k6i5/flashtext)

<!-- ### 项目计划

2024.10.20创建
2024.11.1基本完成 -->

## <img alt="" src="doc/readme_image/readme-icon-framework.png" style="display: inline-block;" width=3%/> 2 项目架构

keyword_process.cj封装主要功能，trie_node.cj提供数据结构接口支持

### 2.1 源码目录

```shell
.
├── README.md             #整体介绍
├── doc                   #文档目录，包括API接口文档      #设计文档
│   └── feature_api.md    #接口文档
├── src                   #源码目录
│   └── keyword_processor.cj  
│   └── trie_node.cj     #描述关键代码文件的功能
└── test                  #测试代码目录
```

### 2.2 接口说明

主要类和函数接口说明，详见 [API](./doc/feature_api.md)


## <img alt="" src="doc/readme_image/readme-icon-compile.png" style="display: inline-block;" width=3%/> 3 使用说明
### 3.1 编译构建


```shell
cjpm build
```

### 3.2 主要功能示例

-----
**注意**关键词中不能包含边界字符
<br/>
#### 3.2.1 提取关键词
```cangjie
        var keywordProcessor = keywordProcessor(caseSensitive :true); 
        keywordProcessor.addKeyword("cangjie", "programming_language");
        keywordProcessor.addKeyword("is", "to_be");
        keywordProcessor.addKeyword("programming", "coding");
        var result = keywordProcessor.extractKeywords("cangjie is a programming language",spanInfo: true,maxCost : 0)
        // result: [(programming_language),0,3][(to_be),5,6][(coding),10,20]
```

#### 3.2.2 替换关键词
```cangjie
        var keywordProcessor = keywordProcessor(caseSensitive :true);
        keywordProcessor.addKeyword("cangjie", "CJ");
        keywordProcessor.addKeyword("programming", "programming_language");
        var result = keywordProcessor.replace_keywords("cangjie is a Programming Language",maxCost : 0)
        // result: "CJ is a Programming Language"
```

#### 3.2.3 是否区分大小写
```cangjie
        var keywordProcessor = keywordProcessor(caseSensitive :false);
        keywordProcessor.addKeyword("Cangjie");
        var result = keywordProcessor.extractKeywords("cangjie is a programming language", spanInfo: false,maxCost : 0)
        // result: "[(cangjie)]"
```

#### 3.2.4 提取关键词的范围
```cangjie
        var keywordProcessor = keywordProcessor(caseSensitive :false);
        keywordProcessor.addKeyword("cangjie", "programming_language");
        keywordProcessor.addKeyword("orange", "fruit");
        keywordProcessor.addKeyword("banana", "banana_fruit");
        keywordProcessor.addKeyword("apple", "fruit");
        keywordProcessor.addKeyword("is", "to_be");
        keywordProcessor.addKeyword("programming", "coding");
        var result_false = keywordProcessor.extractKeywords("Cangjie is a programming language",spanInfo: false,maxCost : 0)
        // result_false: [(programming_language)][(to_be)][(coding)]
        var result_true = keywordProcessor.extractKeywords("cangjie is a programming language",spanInfo: true,maxCost : 0)
        // result_true: [(programming_language),0,3][(to_be),5,6][(coding),10,20]
```

#### 3.2.5 关键词额外信息显示(即展示所有的拓展词)
```cangjie
        var keywordProcessor = keywordProcessor(caseSensitive :true);
        var keyword_list: ArrayList<String> = ArrayList<String>();
        keyword_list.append("fruit01");
        keyword_list.append("fruit02");
        keywordProcessor.addKeyword("banana", "banana_fruit");
        keywordProcessor.addKeyword("banana", "yellow_fruit");
        keywordProcessor.addKeyword("apple", keyword_list);
        keywordProcessor.addKeyword("is", "to_be");
        var result = keywordProcessor.extractKeywords("apple is the best fruit.",spanInfo: true,maxCost : 0)
        // result = [(fruit01)(fruit02),0,4][(to_be),6,7]
```


#### 3.2.6 删除关键词、查询关键词数目
```cangjie
        var keywordProcessor = keywordProcessor();
        keywordProcessor.addKeyword("ruby");
        var before = keywordProcessor.length()
        keywordProcessor.remove_keyword("ruby");
        var after = keywordProcessor.length()
        // before: 1
        // after: 0
```

- 由于目前仓颉库的建设仍不是非常完善，空白字符手动添加为(空白字符可以手动添加和修改以便于分割关键词)：
```python
 [" ", "\n", "\t", "\r", "\f", "\v", ",", ".", ";", ":", "!", "?", "(", ")", "[", "]", "{", "}", "<", ">", "'",
        "\"", "#", "$", "%", "&", "*", "+", "-", "/", "\\", "^", "|", "~", "`", "=", "@", "_"]
```

- 未来计划添加
```shell
`\\w` `[A-Za-z0-9_]`
```
#### 3.2.7 添加分割字符
```cangjie
        var keywordProcessor = keywordProcessor(caseSensitive :true);
        keywordProcessor.add_non_word_boundary("a");
        keywordProcessor.addKeyword("pple");
        var result = keywordProcessor.extractKeywords("I have an apple, a banana, and an avocado.", spanInfo: true, maxCost: 0)
        // result: [(pple),11,14]
```



## <img alt="" src="doc/readme_image/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 4 参与贡献

本项目基于 MIT License，欢迎给我们提交PR，欢迎参与任何形式的贡献。欢迎给我们提交PR、Issue以及其他任何形式的贡献
<br/>
本项目committer[@FuranClay](https://gitcode.com/FuranClay)

**注：以下内容源自原仓库作者[flashtext](https://github.com/vi3k6i5/flashtext)**
## Why not Regex?

It's a custom algorithm based on [Aho-Corasick algorithm](https://en.wikipedia.org/wiki/Aho%E2%80%93Corasick_algorithm) and [Trie Dictionary](https://en.wikipedia.org/wiki/Trie).

![Benchmark](https://github.com/vi3k6i5/flashtext/raw/master/benchmark.png)

*Link: [Benchmark Tweet](https://twitter.com/RadimRehurek/status/904989624589803520)*

Time taken by FlashText to find terms in comparison to Regex.

![Find Time Comparison](https://thepracticaldev.s3.amazonaws.com/i/xruf50n6z1r37ti8rd89.png)

Time taken by FlashText to replace terms in comparison to Regex.

![Replace Time Comparison](https://thepracticaldev.s3.amazonaws.com/i/k44ghwp8o712dm58debj.png)

Link to code for benchmarking the [Find Feature](https://gist.github.com/vi3k6i5/604eefd92866d081cfa19f862224e4a0) and [Replace Feature](https://gist.github.com/vi3k6i5/dc3335ee46ab9f650b19885e8ade6c7a).

The idea for this library came from the following [StackOverflow question](https://stackoverflow.com/questions/44178449/regex-replace-is-taking-time-for-millions-of-documents-how-to-make-it-faster).

## Citation

The original paper published on [FlashText algorithm](https://arxiv.org/abs/1711.00046).

```text
@ARTICLE{2017arXiv171100046S,
   author = {{Singh}, V.},
    title = "{Replace or Retrieve Keywords In Documents at Scale}",
  journal = {ArXiv e-prints},
archivePrefix = "arXiv",
   eprint = {1711.00046},
 primaryClass = "cs.DS",
 keywords = {Computer Science - Data Structures and Algorithms},
     year = 2017,
    month = oct,
   adsurl = {http://adsabs.harvard.edu/abs/2017arXiv171100046S},
  adsnote = {Provided by the SAO/NASA Astrophysics Data System}
}
```