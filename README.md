# Optimization and operations research: flagship journals in numbers

**Live site:** https://chhsieh0225.github.io/optimization-venue-stats/

An interactive explorer of topics, institutions, countries, authors and papers in nine optimization and
operations-research journals, 2015–2026. Interface in 繁體中文 and English.

Author: Chung-Han Hsieh (National Tsing Hua University). Sister site for control theory:
https://chhsieh0225.github.io/control-venue-stats/

> **Unofficial.** This site is not affiliated with INFORMS, SIAM, Springer, Elsevier or the journals. Rankings
> reflect paper counts in the source data, not research quality. Author and institution matching has errors;
> please report any you find through GitHub issues.

## What is covered

| Layer | Journal | Volumes | Papers | On by default |
|---|---|---|---|---|
| MP | Mathematical Programming (Series A and B) | 149–220 | 1,477 | yes |
| SIOPT | SIAM Journal on Optimization | 25–36 | 1,377 | yes |
| MOR | Mathematics of Operations Research | 40–51 | 1,029 | yes |
| JOTA | Journal of Optimization Theory and Applications | 164–211 | 2,562 | no |
| OR | Operations Research | 63–74 | 1,536 | yes |
| MS | Management Science | 61–72 | 4,174 | yes |
| IJOC | INFORMS Journal on Computing | 27–38 | 952 | yes |
| EJOR | European Journal of Operational Research | 240–335 | 7,612 | no |
| ORL | Operations Research Letters | 43–69 | 1,472 | yes |
| | **Total** | | **22,191** | |

30,721 authors after merging split identities. Layers are counted separately and can be switched on together
or one at a time; the seven default layers hold 12,017 papers.

## Data source

All bibliographic data come from [OpenAlex](https://openalex.org) (CC0), retrieved through its public API on
17 December 2026 (UTC). No data from publisher platforms are used or redistributed.

## Method in brief

- **Year.** The volume year, the year a paper is cited with, not the first-online year. Papers in these journals
  are usually online one to two years before they are assigned to a volume. Papers online but not yet in a
  volume are left out (MP 139, MOR 115, OR 57, MS 289, IJOC 103, EJOR 34), so counts for the latest one or two
  years run low. Some papers that went online in 2024 or earlier have no volume number in OpenAlex (MS 90,
  OR 44, MOR 29, IJOC 60); they are counted under their online year, which can be a year earlier.
- **Not counted as papers.** Author-less contents pages, errata, editorials, prefaces, book reviews, comments on
  other papers and replies, and IJOC's 385 "Code and Data Repository" companion records.
- **Counting.** Full counting by default: a paper adds 1 to each author, institution and country on it.
  Fractional counts (1/n per author, split again over an author's institutions) are shown alongside.
- **Institution roll-up.** Following OpenAlex/ROR lineage, a sub-unit's papers also count toward parent research
  organisations, agencies and companies, and toward a single closest academic parent.
- **Author identity.** Based on OpenAlex author IDs. Same-name IDs that share a coauthor or an institution are
  merged, which rejoined 462 authors who had been split across IDs.
- **SIOPT affiliations.** About half of SIOPT author slots before 2023 have no affiliation in the source. For
  those slots only, the site fills in the institution the same author lists on their nearest other paper within
  two years, which filled 811 of 1,226. Tested on slots whose affiliation is known, the rule produces a value
  for 70% and agrees with the real one in 91% of those.
- **Topics and keywords** are assigned by OpenAlex from titles and abstracts, not chosen by authors.

The "Data & methods" tab of the site has the full description.

## Known limitations

- **MS and EJOR are broader than optimization.** MS covers finance, economics, marketing and other management
  fields, and EJOR is several times the size of any other layer. With these on, they drive the rankings.
- **The nine journals are not one community.** By OpenAlex author ID, only about a tenth of MS authors and of
  EJOR authors also publish in MP, SIOPT, MOR or OR; among those four the share is four to five tenths, and for
  IJOC and ORL about three tenths.
- **No coverage cross-check.** Paper counts were not compared with Crossref or the publishers' tables of contents.
- **OpenAlex mixes another journal named "Management Science" into the MS source** (219 records without an MS
  DOI); these are excluded by DOI.
- Some authors remain split across IDs or wrongly merged, and a few records attach a coauthor's affiliation to
  the wrong author.

## Repository layout

| Path | Contents |
|---|---|
| `docs/` | the site (static files, no build step) |
| `docs/data/` | the processed dataset the site loads (`tables.json`, `papers.json`) |
| `scripts/` | fetch and build scripts; `run_pipeline.sh` runs them in order |

GitHub Pages serves the `gh-pages` branch, which is a copy of `docs/`. After changing `docs/`, republish with:

```bash
git subtree push --prefix docs origin gh-pages
```

## Rebuilding the data

Python 3.9+ with the standard library only.

```bash
scripts/run_pipeline.sh            # fetches into ./data, builds, writes docs/data/
python3 scripts/check_reference.py data/out/all.json 2015 2026 0,1,2,4,5,7,8   # independent recount to compare with the page
```

## Licences

- Code (`scripts/`, `docs/index.html`): MIT, see `LICENSE`.
- Data files in `docs/data/`: derived from OpenAlex and released under CC0, see `LICENSE-DATA.md`.

## How to cite

If you use numbers, rankings or charts from this site, please cite the site and give the data retrieval date
shown on its "Data & methods" tab, since the numbers change with every rebuild:

> C.-H. Hsieh, "Optimization and operations research: flagship journals in numbers," 2026.
> https://chhsieh0225.github.io/optimization-venue-stats/

The bibliographic data come from OpenAlex; please cite it as well: Priem, J., Piwowar, H., & Orr, R. (2022).
*OpenAlex: A fully-open index of scholarly works, authors, venues, institutions, and concepts.* arXiv:2205.01833.

## Acknowledgment

The data pipeline and the web page were written with Claude (Anthropic, Claude Fable 5.2) under the author's
direction. The author is responsible for the content and for any errors.

## 中文說明

這個網站統計九本最佳化與作業研究期刊（MP、SIOPT、MOR、JOTA、OR、MS、IJOC、EJOR、ORL）2015–2026 年的論文，提供主題、
機構、國家、作者與論文的排名和逐年趨勢，共 22,191 篇。九個資料層分開計數，可在頁首單獨或合併開啟，JOTA 與 EJOR
預設關閉。

- 資料全部來自 OpenAlex（CC0），沒有使用或轉載出版社平台的資料。
- 這是非官方網站，與 INFORMS、SIAM、Springer、Elsevier 及各期刊無關。排名只反映論文數量，不代表研究品質。
- 年份是卷期年份；已上線但尚未編入卷期的論文不計，所以最近一兩年的篇數偏低。
- 計數方式、機構歸併、作者辨識與各項限制，見網站的「資料與方法」分頁。
- 使用本站的數字或圖表時，請引用本站（格式見上方 How to cite）並註明資料擷取日，同時引用 OpenAlex。
- 致謝：資料處理程式與網頁由作者指示 Claude（Anthropic，Claude Fable 5.2）撰寫，內容與錯誤由作者負責。
