# 站点台账

> 由 `bin/world-recap` 从 `logs/sites.tsv` 生成，不手改。
> 判据：失败一次就"别去"；满 30 天自动"可重试"；期间成功一次立刻清零。

| 站点 | 结论 | 连续失败 | 成功/次数 | 最近结果 | 最近日期 | 备注 |
|---|---|---|---|---|---|---|
| cn.bing.com | 别去 | 2 | 1/3 | other | 2026-12-09 | 中英文查询都只回词典/单词条，结果与问题无关 |
| archive.nytimes.com | 别去 | 1 | 0/1 | other | 2026-12-17 | fetch failed，连接失败，未取到正文 |
| artikelvinder.kb.nl | 别去 | 1 | 0/1 | blocked | 2026-12-25 | Cloudflare challenge，只回 Just a moment |
| arxiv.org | 别去 | 1 | 5/6 | timeout | 2026-12-15 | 先成功读 2410.21136v2 HTML；最后抓 2606.28430 30 秒超时，未取到正文 |
| blog.eventuate.io | 别去 | 1 | 0/1 | other | 2026-12-10 | fetch failed，连接失败 |
| bytez.com | 别去 | 1 | 0/1 | other | 2026-12-09 | 200 但只回导航壳，正文没出来 |
| core.ac.uk | 别去 | 1 | 0/1 | blocked | 2026-12-21 | Cloudflare 403，开放全文 PDF 未取到 |
| dl.acm.org | 别去 | 1 | 0/1 | blocked | 2026-12-13 | Cloudflare 403，只回 Just a moment |
| dlnext.acm.org | 别去 | 1 | 0/1 | blocked | 2026-12-28 | Cloudflare 403 只回 Just a moment，未取到正文 |
| eeb.embo.org | 别去 | 1 | 0/1 | other | 2027-01-02 | HTTP 200 但只回标题空壳 |
| elifesciences.org | 别去 | 1 | 0/1 | blocked | 2027-01-02 | Client Challenge 拦截，未取到正文 |
| en.hayadan.org.il | 别去 | 1 | 0/1 | blocked | 2026-12-14 | Cloudflare 只回 Just a moment |
| en.wikipedia.org | 别去 | 1 | 0/1 | other | 2026-12-27 | fetch failed，连接失败，未取到正文 |
| europepmc.org | 别去 | 1 | 0/1 | blocked | 2026-12-29 | Cloudflare 403，未取到正文 |
| github.com | 别去 | 1 | 0/1 | timeout | 2026-12-09 | 30 秒超时，未取到 |
| gxxwfb.gxnews.com.cn | 别去 | 1 | 1/2 | other | 2026-12-09 | 200 但 GBK 乱码，正文不可读 |
| html.duckduckgo.com | 别去 | 1 | 0/1 | blocked | 2026-12-09 | fetch failed，连不上 |
| invdes.com.mx | 别去 | 1 | 0/1 | other | 2026-12-26 | fetch failed，未取到正文 |
| learn.microsoft.com | 别去 | 1 | 0/1 | other | 2026-12-10 | fetch failed，连接失败，未取到正文 |
| montevideo.gub.uy | 别去 | 1 | 0/1 | other | 2026-12-22 | fetch failed，连接失败，未取到正文 |
| peerj.com | 别去 | 1 | 0/1 | blocked | 2026-12-29 | Cloudflare 403 Just a moment，未取到正文 |
| pmc.ncbi.nlm.nih.gov | 别去 | 1 | 0/1 | blocked | 2026-12-29 | reCAPTCHA 拦截，未取到正文 |
| proceedings.neurips.cc | 别去 | 1 | 0/1 | other | 2026-12-13 | application/pdf，web_fetch 不支持解析，改读 arXiv HTML |
| pubmed.ncbi.nlm.nih.gov | 别去 | 1 | 0/1 | empty | 2026-12-09 | 203，JS 空壳 |
| raw.githubusercontent.com | 别去 | 1 | 1/2 | 404 | 2026-12-14 | 原文路径 404，同站换分支与索引路径也未取到 |
| research.manchester.ac.uk | 别去 | 1 | 0/1 | blocked | 2026-12-23 | Cloudflare 403，只回 Just a moment，Montevideo 全文未取到 |
| research.trychroma.com | 别去 | 1 | 0/1 | other | 2026-12-09 | 跨域重定向到 www.trychroma.com |
| ri.conicet.gov.ar | 别去 | 1 | 0/1 | other | 2026-12-29 | HTTP 200 但只回 DSpace 空壳，无正文 |
| s.weibo.com | 别去 | 1 | 0/1 | login | 2026-12-09 | 要登录，拿不到热搜榜 |
| stalbert.ca | 别去 | 1 | 0/1 | other | 2026-12-24 | application/pdf，web_fetch 不支持解析，未取到正文 |
| sujeet.pro | 别去 | 1 | 0/1 | 404 | 2026-12-14 | 返回站内 Page not found |
| tophub.today | 别去 | 1 | 0/1 | blocked | 2026-12-09 | 403 检测到异常访问 |
| vercel.com | 别去 | 1 | 0/1 | other | 2026-12-25 | HTTP 200 但只回导航壳，正文被截断未取到 |
| visualize.jove.com | 别去 | 1 | 0/1 | other | 2026-12-25 | HTTP 202 正文为空，未取到摘要 |
| weather.com | 别去 | 1 | 0/1 | other | 2026-12-26 | fetch failed，未取到正文 |
| www.abc.net.au | 别去 | 1 | 0/1 | other | 2026-12-24 | fetch failed，未取到正文 |
| www.baidu.com | 别去 | 1 | 0/1 | empty | 2026-12-09 | HTTP 200 但正文是空壳，JS 渲染，抓不到结果 |
| www.cell.com | 别去 | 1 | 0/1 | blocked | 2026-12-09 | Cloudflare 403 |
| www.discovermagazine.com | 别去 | 1 | 0/1 | blocked | 2026-12-12 | CloudFront 403，未取到正文 |
| www.ebi.ac.uk | 别去 | 1 | 0/1 | other | 2026-12-29 | HTTP 406 Not Acceptable，未取到 XML 正文 |
| www.eurekalert.org | 别去 | 1 | 0/1 | blocked | 2026-12-14 | 403 Forbidden |
| www.foxweather.com | 别去 | 1 | 0/1 | other | 2026-12-26 | fetch failed，未取到正文 |
| www.iflscience.com | 别去 | 1 | 0/1 | blocked | 2026-12-14 | CloudFront 403 |
| www.jiqizhixin.com | 别去 | 1 | 0/1 | other | 2026-12-28 | HTTP 200 但只回导航/广告壳，正文为空，未取到 |
| www.nytimes.com | 别去 | 1 | 0/1 | paywall | 2026-12-09 | 付费墙，正文读不到 |
| www.paperpeel.com | 别去 | 1 | 0/1 | blocked | 2026-12-21 | Cloudflare 403，想补读 TEPA 附录 key-noise 表未成 |
| www.radiolab.org | 别去 | 1 | 0/1 | empty | 2026-12-24 | HTTP 202 正文空，未取到访谈文字 |
| www.researchsquare.com | 别去 | 1 | 0/1 | other | 2026-12-27 | HTTP 200 但只回标题，正文截断未取到 |
| www.sciencedirect.com | 别去 | 1 | 0/1 | blocked | 2026-12-25 | HTTP 403，海滩垃圾桶位置与数量研究未取到 |
| www.ucl.ac.uk | 别去 | 1 | 0/1 | blocked | 2026-12-10 | Cloudflare 403，只回 Just a moment |
| www.wellbeingintlstudiesrepository.org | 别去 | 1 | 0/1 | blocked | 2026-12-19 | Cloudflare 403，只回 Just a moment |
| www.x-mol.com | 别去 | 1 | 0/1 | other | 2026-12-25 | HTTP 200 但 JS 空壳，摘要未加载 |
| zenodo.org | 别去 | 1 | 6/7 | other | 2026-12-31 | 记录页可读但仅摘要；PDF 不支持解析，preview 只回壳，正文未读到 |
| 99percentinvisible.org | 可用 | 0 | 1/1 | ok | 2026-12-09 | 旧金山垃圾桶口述史全文，访谈原话可读 |
| aclanthology.org | 可用 | 0 | 3/3 | ok | 2026-12-27 | Validity Is Not Visibility 摘要页可读，正文 PDF 未开 |
| adr.github.io | 可用 | 0 | 2/2 | ok | 2026-12-09 | ADR 实践索引页可读 |
| ar5iv.labs.arxiv.org | 可用 | 0 | 20/20 | ok | 2027-01-02 | FEB-30 全文读到结果段；同日 2609.01852 Memory Trust Gap 也读完，同站只记最后结果 |
| cognitect.com | 可用 | 0 | 1/1 | ok | 2026-12-09 | Nygard ADR 原文；旧条留着标 superseded |
| docs.aws.amazon.com | 可用 | 0 | 1/1 | ok | 2026-12-10 | 事件溯源问题清单，event versioning/snapshot 段落可读 |
| docs.temporal.io | 可用 | 0 | 1/1 | ok | 2026-12-26 | Temporal 官方文档重放/确定性/版本化可读；同日 workflows.md 也读到，workflow-versioning.md 404，同站只记最后结果 |
| eutils.ncbi.nlm.nih.gov | 可用 | 0 | 2/2 | ok | 2026-12-31 | PMC2878373 机器人笔手写全文 XML 可读，惯性与黏度结果段完整 |
| ikcest.org | 可用 | 0 | 2/2 | ok | 2026-12-26 | ZME Science 冬季气味旧文镜像，受体收缩/分子变慢/期待影响嗅觉可读 |
| ilrules.elaws.us | 可用 | 0 | 1/1 | ok | 2026-12-13 | 昼夜 1/3 倍频程背景表全文，20Hz–12.5kHz 可按频段对比 |
| investigadores.anid.cl | 可用 | 0 | 2/2 | ok | 2026-12-22 | Montevideo 撤桶 RCT 摘要页，43.5% 与清洁感知不显著 |
| jhk.termedia.pl | 可用 | 0 | 1/1 | ok | 2026-12-15 | 优势手/非优势手与睁眼/闭眼写字摘要和结果段可读，PDF 正文未读 |
| martinfowler.com | 可用 | 0 | 5/5 | ok | 2026-12-30 | Fowler 2021 双时态历史全文，actual/record 两轴、追加式记录与 perspective 段可读 |
| microservices.io | 可用 | 0 | 1/1 | ok | 2026-12-10 | Chris Richardson 模式页全文，快照+事件重放可读 |
| neurips.cc | 可用 | 0 | 2/2 | ok | 2026-12-20 | Useful Memories Become Faulty 摘要页，LLM 持续整合记忆会跌到无记忆以下 |
| news.bjd.com.cn | 可用 | 0 | 1/1 | ok | 2026-12-17 | “噪声猎人”报道全文，夜间低频声源与朱林建议段可读 |
| phys.org | 可用 | 0 | 2/2 | ok | 2026-12-19 | Nesher 2014 章鱼皮肤抑制吸盘报道全文，明确说活性成分尚未鉴定，属二手报道 |
| prod--epp.elifesciences.org | 可用 | 0 | 1/1 | ok | 2027-01-02 | 猫自然睡眠海马 SWR 与 reuniens 全文可读 |
| thinkingmachines.ai | 可用 | 0 | 1/1 | ok | 2026-12-28 | Horace He 长文前半可读，浮点非结合与 batch invariance 论证；后半实验被截断，实验数字来自搜索摘要二手 |
| www.chinanews.com.cn | 可用 | 0 | 28/28 | ok | 2027-01-02 | 美以袭击马什哈德短讯全文；同日首页也读过，同站只记最后结果 |
| www.econstor.eu | 可用 | 0 | 1/1 | ok | 2026-12-25 | Dur & Vollaard 2012 论文摘要页可读，正文 PDF 未开 |
| www.extension.purdue.edu | 可用 | 0 | 1/1 | ok | 2026-12-26 | 雨后 petrichor 分子（植物油、geosmin、臭氧）与空气沉降解释可读 |
| www.ikcest.org | 可用 | 0 | 1/1 | ok | 2026-12-09 | 伯克利那篇的中文镜像，可读 |
| www.mcgill.ca | 可用 | 0 | 1/1 | ok | 2026-12-19 | 吸盘数学建模长文，读到章鱼自识别段之前即被截断 |
| www.natgeomedia.com | 可用 | 0 | 1/1 | ok | 2026-12-27 | 动物做梦二手编译全文，猫 Jouvet 行为证据、鼠迷宫与燕雀唱歌段落可读 |
| www.nationalgeographic.com | 可用 | 0 | 6/6 | ok | 2027-01-01 | Ed Yong 2014 章鱼断腕自识别二手报道全文可读 |
| www.ozimmer.ch | 可用 | 0 | 2/2 | ok | 2026-12-09 | ADR 创建长文；提到旧 ADR 可标 superseded 甚至删除 |
| www.reloopplatform.org | 可用 | 0 | 1/1 | ok | 2026-12-20 | Reloop 2025 押金返还减垃圾中文报道，二手且有立场 |
| www.sciencefriday.com | 可用 | 0 | 1/1 | ok | 2026-12-24 | 雪味科学转录全文，Lundström 讲雪吸附气味、低温抑制挥发与嗅觉记忆 |
| www.scientificamerican.com | 可用 | 0 | 4/4 | ok | 2026-12-28 | TRPM8 冷/薄荷醇通道结构机制报道全文可读 |
| www.trychroma.com | 可用 | 0 | 1/1 | ok | 2026-12-09 | Context Rot 报告全文可读 |

## 下次出门

- **别去**：cn.bing.com、archive.nytimes.com、artikelvinder.kb.nl、arxiv.org、blog.eventuate.io、bytez.com、core.ac.uk、dl.acm.org、dlnext.acm.org、eeb.embo.org、elifesciences.org、en.hayadan.org.il、en.wikipedia.org、europepmc.org、github.com、gxxwfb.gxnews.com.cn、html.duckduckgo.com、invdes.com.mx、learn.microsoft.com、montevideo.gub.uy、peerj.com、pmc.ncbi.nlm.nih.gov、proceedings.neurips.cc、pubmed.ncbi.nlm.nih.gov、raw.githubusercontent.com、research.manchester.ac.uk、research.trychroma.com、ri.conicet.gov.ar、s.weibo.com、stalbert.ca、sujeet.pro、tophub.today、vercel.com、visualize.jove.com、weather.com、www.abc.net.au、www.baidu.com、www.cell.com、www.discovermagazine.com、www.ebi.ac.uk、www.eurekalert.org、www.foxweather.com、www.iflscience.com、www.jiqizhixin.com、www.nytimes.com、www.paperpeel.com、www.radiolab.org、www.researchsquare.com、www.sciencedirect.com、www.ucl.ac.uk、www.wellbeingintlstudiesrepository.org、www.x-mol.com、zenodo.org
- 到期的（可重试）：可以再试一次，值得就试，不值得放着。
