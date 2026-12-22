# Evidence for routing

Checked 2026-12-22. Artificial Analysis (AA) Intelligence Index and weighted
USD per task describe an API benchmark. Subscription usage and performance
on a specific project task depend on the workload and client. Taste and
alignment are tentative personal ratings on a 0–10 scale. Alignment measures
fidelity to the intended outcome and existing decisions. A dash indicates
unverified benchmark evidence or an unrated model and effort.

## Intelligence Index v5.1

AA replaced CritPt v2 Hard Subset with FrontierPhysics in v5.1 and updated
AutomationBench-AA and GDP.pdf. Both physics scores appear where verified.
Compare Index scores and task costs within the same Index version. Claude
Sonnet, Opus and Fable use AA's Default Fallback variants.
[AA v5.1 methodology](https://artificialanalysis.ai/articles/artificial-analysis-intelligence-index-v5-1)

| Model             | Effort     | AA Index v5.1 | FrontierPhysics | CritPt v2 hard | $/task | Taste | Alignment |
| ----------------- | ---------- | ------------: | --------------: | -------------: | -----: | ----: | --------: |
| GPT-6 Luna        | low        |             9 |            0.0% |              — | 0.0048 |     — |         — |
| GPT-6 Luna        | medium     |            16 |            1.9% |              — | 0.0524 |     — |         — |
| GPT-6 Luna        | high       |            19 |            2.7% |            31% |   0.11 |     — |         — |
| GPT-6 Luna        | xhigh      |            21 |            3.0% |            36% |   0.16 |     — |         — |
| GPT-6 Luna        | max        |            24 |            3.1% |            42% |   0.27 |     — |         — |
| GPT-6.1 Terra     | low        |            25 |            2.5% |              — | 0.0783 |     — |         — |
| GPT-6.1 Terra     | medium     |            34 |            6.1% |          56.5% |   0.20 |     — |         — |
| GPT-6.1 Terra     | high       |            38 |            7.6% |          61.5% |   0.31 |     — |         — |
| GPT-6.1 Terra     | xhigh      |            41 |           10.2% |          60.5% |   0.46 |     — |         — |
| GPT-6.1 Terra     | max        |            47 |           15.1% |          68.0% |   1.08 |     — |         — |
| GPT-6.2 Sol       | low        |            36 |           11.1% |          58.0% |   0.22 |     — |         — |
| GPT-6.2 Sol       | medium     |            48 |           15.5% |          64.0% |   0.47 |     — |         — |
| GPT-6.2 Sol       | high       |            51 |           17.9% |          61.5% |   0.65 |     — |         — |
| GPT-6.2 Sol       | xhigh      |            52 |           16.7% |          62.5% |   0.73 |     5 |         5 |
| GPT-6.2 Sol       | max        |            54 |           21.8% |          62.5% |   1.14 |     — |         — |
| GPT-6.3 Astra     | low        |            39 |            9.3% |          58.0% |   0.41 |     — |         — |
| GPT-6.3 Astra     | medium     |            54 |           25.0% |          66.5% |   1.20 |     — |         — |
| GPT-6.3 Astra     | high       |            58 |           27.7% |          70.5% |   2.39 |     — |         — |
| GPT-6.3 Astra     | xhigh      |            59 |           29.1% |          71.0% |   3.37 |     — |         — |
| GPT-6.3 Astra     | max        |            61 |           35.2% |          72.0% |   8.06 |     — |         — |
| GPT-6.3 Astra     | persistent |             — |               — |          71.5% |      — |     — |         — |
| Claude Haiku 5.5  | low        |            17 |            2.1% |              — |   0.18 |     — |         — |
| Claude Haiku 5.5  | medium     |            22 |            1.9% |            30% |   0.46 |     — |         — |
| Claude Haiku 5.5  | high       |            26 |            1.7% |            43% |   0.84 |     — |         — |
| Claude Haiku 5.5  | xhigh      |            31 |            2.9% |            45% |   1.33 |     — |         — |
| Claude Haiku 5.5  | max        |            34 |            5.9% |          43.5% |   2.28 |     — |         — |
| Claude Sonnet 5.6 | low        |            46 |               — |              — |      — |     — |         — |
| Claude Sonnet 5.6 | medium     |            49 |               — |              — |      — |     — |         — |
| Claude Sonnet 5.6 | high       |            54 |               — |              — |   1.40 |     — |         — |
| Claude Sonnet 5.6 | xhigh      |            57 |               — |              — |   2.80 |     — |         — |
| Claude Sonnet 5.6 | max        |            59 |           26.0% |          66.0% |   7.89 |     — |         — |
| Claude Opus 5.5   | low        |            32 |            5.6% |          36.0% |   1.16 |     — |         — |
| Claude Opus 5.5   | medium     |            45 |           15.5% |            53% |   2.91 |     — |         — |
| Claude Opus 5.5   | high       |            48 |           17.7% |          59.5% |   4.17 |     9 |         8 |
| Claude Opus 5.5   | xhigh      |            54 |           22.7% |            63% |   7.40 |     — |         — |
| Claude Opus 5.5   | max        |            55 |           23.9% |          68.0% |  12.22 |     — |         — |
| Claude Opus 5.6   | low        |            59 |           23.3% |              — |   1.44 |     — |         — |
| Claude Opus 5.6   | medium     |            59 |           25.0% |              — |   1.62 |     — |         — |
| Claude Opus 5.6   | high       |            61 |           24.4% |              — |   2.20 |     — |         — |
| Claude Opus 5.6   | xhigh      |            62 |           25.3% |              — |   3.48 |     — |         — |
| Claude Opus 5.6   | max        |            65 |           34.4% |          70.5% |  11.56 |     — |         — |
| Claude Fable 5.2  | low        |            51 |           22.8% |          60.0% |   3.74 |     — |         — |
| Claude Fable 5.2  | medium     |            54 |           28.1% |          61.5% |   4.61 |     — |         — |
| Claude Fable 5.2  | high       |            58 |           26.3% |          73.0% |  11.00 |     — |         — |
| Claude Fable 5.2  | xhigh      |            59 |           32.0% |          73.5% |  18.26 |     — |         — |
| Claude Fable 5.2  | max        |            62 |           32.9% |          76.5% |  32.63 |     — |         — |

GPT-6.3 Astra persistent mode is deadline-based. AA reports its CritPt result
and leaves its v5.1 Index score and task cost blank.
[OpenAI release notes](https://openai.com/index/introducing-gpt-6-3-astra/),
[AA Astra comparison](https://artificialanalysis.ai/models/comparisons/gpt-6-3-astra-vs-nova-2-0-lite).

### Sources

- GPT-6 Luna, GPT-6.1 Terra and Haiku 5.5.
  [Luna comparison](https://artificialanalysis.ai/models/comparisons/claude-opus-5-5-vs-gpt-6-luna),
  [Terra and Haiku comparison](https://artificialanalysis.ai/models/comparisons/gpt-6-1-terra-vs-claude-haiku-5-5),
  [Terra CritPt high](https://artificialanalysis.ai/de/models/comparisons/claude-fable-5-2-xhigh-vs-gpt-6-1-terra-high),
  [Terra CritPt medium and max](https://artificialanalysis.ai/de/models/comparisons/claude-fable-5-2-vs-gpt-6-1-terra-medium),
  [Terra CritPt xhigh](https://artificialanalysis.ai/de/models/comparisons/claude-fable-5-2-vs-gpt-6-1-terra-xhigh),
  [Haiku CritPt max](https://artificialanalysis.ai/models/comparisons/claude-haiku-5-5-vs-claude-opus-5-5-low).
- GPT-6.2 Sol and Opus 5.5.
  [AA release comparison](https://artificialanalysis.ai/models/comparisons/gpt-6-2-sol-vs-claude-opus-5-5),
  [Opus 5.5 CritPt high](https://artificialanalysis.ai/zh/models/comparisons/claude-fable-5-2-high-vs-claude-opus-5-5-high),
  [Opus 5.5 CritPt max](https://artificialanalysis.ai/models/claude-opus-5-5).
- GPT-6.3 Astra and Claude Fable 5.2.
  [AA release comparison](https://artificialanalysis.ai/models/comparisons/gpt-6-3-astra-vs-claude-fable-5-2),
  [Fable CritPt low](https://artificialanalysis.ai/de/models/comparisons/claude-fable-5-2-low-vs-gpt-6-1-sol-high),
  [Fable CritPt medium](https://artificialanalysis.ai/de/models/comparisons/claude-fable-5-2-medium-vs-gpt-6-1-terra),
  [Fable CritPt max](https://artificialanalysis.ai/models/claude-fable-5-2),
  [Fable CritPt high](https://artificialanalysis.ai/models/comparisons/claude-fable-5-2-high-vs-claude-sonnet-5-5-xhigh),
  [Fable CritPt xhigh](https://artificialanalysis.ai/de/models/comparisons/claude-fable-5-2-xhigh-vs-gpt-6-1-terra-high).
- Claude Sonnet 5.6 and Opus 5.6.
  [Sonnet model results](https://artificialanalysis.ai/models/claude-sonnet-5-6),
  [Opus model results](https://artificialanalysis.ai/models/claude-opus-5-6),
  [Opus release comparison](https://artificialanalysis.ai/models/comparisons/claude-opus-5-6-vs-gpt-6-3-astra),
  [Sonnet high and xhigh cost](https://artificialanalysis.ai/articles/claude-opus-5-6-and-sonnet-5-6).
- Model IDs and released API availability.
  [OpenAI catalog](https://developers.openai.com/api/docs/models),
  [Anthropic Opus and Sonnet release](https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6),
  [Anthropic Fable release](https://www.anthropic.com/claude/fable).
- Some CritPt values for existing models use the October and November
  readings. Their sources remain in
  [the previous revision](https://github.com/jtavizon98/config_files/blob/6dd3d691abafd1740f63c5fc9517bdd9f1f73492/opencode/.config/opencode/model-routing-evidence.md).

## Earlier Index versions

GPT-6.1 Sol and Claude Sonnet 5.5 use the v5.0 reading from 2026-10-30.
GPT-6.2 Astra uses the v5.0.1 reading from 2026-11-19.

| Model             | Effort | AA Index | CritPt v2 hard | $/task | Taste | Alignment |
| ----------------- | ------ | -------: | -------------: | -----: | ----: | --------: |
| GPT-6.1 Sol       | low    |       35 |            60% |   0.16 |     — |         — |
| GPT-6.1 Sol       | medium |       46 |            65% |   0.36 |     — |         — |
| GPT-6.1 Sol       | high   |       50 |            68% |   0.59 |     — |         — |
| GPT-6.1 Sol       | xhigh  |       52 |            68% |   0.76 |     5 |         5 |
| GPT-6.2 Astra     | low    |       46 |          61.0% |   0.66 |     — |         — |
| GPT-6.2 Astra     | medium |       57 |          67.5% |   1.62 |     7 |       7.5 |
| GPT-6.2 Astra     | high   |       60 |          71.5% |   2.07 |     — |         — |
| GPT-6.2 Astra     | xhigh  |       62 |          70.5% |   2.52 |     — |         — |
| GPT-6.2 Astra     | max    |       62 |          71.5% |   4.00 |     — |         — |
| Claude Sonnet 5.5 | medium |       30 |            28% |   0.78 |     — |         — |
| Claude Sonnet 5.5 | high   |       41 |            48% |   1.64 |     — |         — |
| Claude Sonnet 5.5 | xhigh  |       50 |            54% |   4.09 |     — |         — |

The GPT-6.2 Sol xhigh and GPT-6.2 Astra medium personal ratings were
carried over from their predecessors in the November snapshot and await
re-rating.
