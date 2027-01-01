---
# qou-m8gh
$schema: bean/1.0.0
title: 'Lean -- Ref: keys with no bibliography entry (454 keys, check-citation-keys.py)'
status: in-progress
type: task
priority: normal
created_at: 2026-12-27T17:52:04Z
updated_at: 2027-01-01T22:04:38Z
parent: qou-1qhv
---

check-citation-keys.py on origin/main bc5eac3444 (2026-12-27) reports 454 distinct lean-ref keys over 1423 sites that resolve to no folio/references entry; md and ts paths are clean. Most are in the Nuclear/ and StandardModel/ bridge modules, and most sites already carry author, journal, volume and page beside the key. Register entries a batch at a time, each verified against a publisher or index page.


## 2026-12-27 batch 1: PR https://github.com/litlfred/qou/pull/20913 (head beed3a756c)

Registered yukawa1935, wigner1934, ward1950, weinberg1979, weinberg-treiman1959, whitney1937 and witten1982, each checked on a publisher or index page (each entry's note says which); 454 -> 447 keys. ward1950's DOI follows the APS scheme and was not resolved separately. arXiv abs pages are reachable from these sessions; doi.org, crossref, openalex, inspirehep (curl) and the APS abstract pages are not. Scilit and Numdam via WebFetch worked. Left open: the other 447 keys.

## 2026-12-27T18:20Z — range claim, thread "Drain stability epic, fourth sibling"

Claimed: keys t through z (41 keys after batch 1's seven), working from the end of the alphabet. The exposition thread works from the start. Batches go on PR #20804's branch (claude/project-thread-ydiqqf), about ten keys per push, each entry verified on a publisher or index page and noted in the entry.

## 2026-12-27T18:55Z — batch t-z/1 on PR #20804 (ef8cf07d7c)

Registered zimanyi-moszkowski1990, ziegler1990, zhukov1993, zagier2007, youngblood2004, youngblood1999, yoshimoto2021, yoshida1985, yako2005, yagi2013. Sources: Scilit, RePEc, EuDML, arXiv API (export.arxiv.org works from curl and gives journal_ref + DOI fast), publisher PDFs in repositories. 31 keys left in t-z.

## 2026-12-27T19:10Z — batch t-z/2 on PR #20804 (159fe43f26)

16 new entries and 3 Lean keys retargeted to existing entries (wang2021-ame2020 -> ame2020tables, turaevviro1992 -> turaev-viro1992, thurston1979 -> thurston1978). Left in t-z: vanisacker1992 (Phys. Rev. C 45 R13; title not yet verified), villars1947, wall1948, walsh1975, waterhouse1979, wesszumino1990/1991 (two keys, one work?), wigner1957, wilf-zeilberger-1992, theberge-thomas1983, thomas-theberge-miller1981, tilley2002.

## 2026-12-27 batch 3 (thread "Drain stability epic, fourth sibling", PR #20804 @ b5961b491f)
Added wilf-zeilberger-1992, theberge-thomas1983, thomas-theberge-miller1981, tilley2002, walsh1975, wall1948, waterhouse1979, vanisacker1992. wesszumino1990/1991 retargeted to the existing wess-zumino1991 (comment-only). Dangling 425 -> 415.
t-z range is done except: 7 keys registered by PR #20913 (ward1950, weinberg-treiman1959, weinberg1979, whitney1937, wigner1934, witten1982, yukawa1935); villars1947 (Lean cites Helv. Phys. Acta 20 (1947) 476; only Phys. Rev. 72 (1947) 256, DOI 10.1103/PhysRev.72.256.2, was verified, so it is a different paper; not registered); wigner1957 (Welch Foundation proceedings 1957; source page on netlib, unreachable here). Range claim released for those two.

## 2026-12-27T18:32Z — range claim extended, thread "Drain stability epic, fourth sibling"
Claimed: keys s back through p (71 dangling keys at origin/main 18:30Z), working backwards toward the exposition thread. Same PR #20804, same verification rule.

## 2026-12-27 batch 4 (PR #20804 @ fca84fb8f3)
9 new s-entries (symanzik1983, sylvester1852, swan1971, super-kamiokande2020, sugahara-toki1994, stone2014, stephens-simon1972, snyder-tingley2009, seiberg-witten1994) and 7 retargets to existing entries (pasquier-saleur1990, pimsner-popa-1986, ram1991, ram1997, reshetikhin1991 x2, rolfsen). Dangling 415 -> 399. Skipped so far: sumino2009 (PLB 671 paper not found), sobiczewski-litvinov2014 (the PRC 89 024311 title not verified; their PRC 90 017302 is a different paper).

## 2026-12-27 batch 5 (PR #20804 @ 1199e45a9b)
9 new (prex2-2021, reinhard2022, riley2019, riley2021, roca-maza2013, shlomo1978, schwinger1951, savran2013, sanchez2006); rocamaza2013 PRC 88 site -> roca-maza2013. Dangling 399 -> 390. Not yet found: schwinger1980 (PRA 22 1827), scheerbaum1976, rocamaza2013 PRC 87 034301 site, riley2021-nicer (cites two papers).

## 2026-12-27 batch 6 (PR #20804 @ 05dd335e93)
riisager1992, raman2001, pritychenko2016, ritt1922, ruelle1976, riley1975. Dangling 390 -> 384. Not found yet: riska1989 (INSPIRE not reachable), rayleigh1879 (only the 1878 Proc. LMS jets paper surfaced), sagawa2007, seifert1950.

## 2026-12-27 batch 7 (PR #20804 @ 5536ca17cf)
silverman1986, silverman1994, silverman2009, springer2009, polishchuk-positselski2005. Dangling 384 -> 379.

## 2026-12-27 batch 8 (PR #20804 @ 21e3dcf139)
rouquier2008, raynaud1970, rothe2012, ring-schuck1980, peskin-schroeder1995, serre-tate1968. Dangling 379 -> 373.

## 2026-12-27 batch 9 (thread fourth sibling, PR #20804, 25a8813fb6)
Added steinitz1910, sikivie1980, schaffner1994, rsz2013, ram2003 (volume left out: Lean says 260, arXiv says 230), stanford1999, serre1980, sga7-ix. Dangling 373 -> 365.
Still unverified in s-p: sumino2009, sobiczewski-litvinov2014, schwinger1980, scheerbaum1976, riska1989, rayleigh1879, sagawa2007, seifert1950, sachs1947, suzuki1990, schutzenberger1953, riley2021-nicer, the rocamaza2013 PRC 87 site.

## 2026-12-27 batch 10 and range p-s closed (thread fourth sibling, PR #20804, eb76caeb49)
Added rufa1990, ring2001, riera-rodriguez1992. Dangling 365 -> 362.
p-s range done as far as reachable pages allow. 19 left that could not be verified: polyak1997, rayleigh1879, reyes-carocca-2022 (which paper is unclear), riley2021-nicer, ring1996, riska1989, rocamaza2013 (PRC 87 site), sachs1947, sagawa2007, sakharov1966, scheerbaum1976, schubert1949, schutzenberger1953, schwinger1980, seifert1950, sobiczewski-litvinov2014, stallings1978, sumino2009, suzuki1990.
CLAIM: this thread now takes keys o back through m (7 o, 14 n, 32 m dangling at eb76caeb49). Exposition thread is still in b.

## 2026-12-27 batches 11-14, range o-m (thread fourth sibling, PR #20804, head b8ede1b0d7)
Added 32 entries and 5 comment-only retargets in o, n and m. Dangling 362 -> 329.
Not verified, left dangling: nakazawa2015, nielsen1981, noble1980, ma-et-al2024, magnus1935 (search found Math. Ann. 109 (1934), not J. Reine 173), maskit1971, mayer1940, melnikov2000, meyerhoff1986, milne2017, milnor1994, misra-miwa1990, montvay-munster1994, morpurgo1989, moshinsky-szczepaniak1989, mottelson-valatin1960, mumford1983, myers1977.
Needs the author: morton1988 (Lean DOI S0305004100064057 vs Scilit DOI S0305004100063982 for Math. Proc. 99 (1986) 107); mohapatra-senjanovic1975 (one key, two papers: PRL 34 962 and PRD 12 1502).
Next: l back through k unless the exposition thread has reached them.

## 2026-12-27 19:07Z claim
CLAIM: this thread (fourth sibling) takes keys l back through h.

## 2026-12-27 batch 15 (fourth sibling)
da3be41aa1: 6 l entries + 4 retargets (lampylyavskyy2015, lusztig1993introduction, lep_sld2006, lattimer1991-durca). Dangling 329 -> 319.

## 2026-12-27 batch 16 (fourth sibling)
12 l entries. Dangling 319 -> 307. l still open: lakshmibai-raghavan, lewittes-1963, lifshitz1946, lipkin1978, lima2006, loiudice1978, lowdin1950, leclerc-thibon1996 (arXiv only, no journal ref), livingston-moore-knotinfo.

## 2026-12-27 batch 17 (fourth sibling)
c04eb5bdd7: 13 i-k entries + 7 retargets. Dangling 307 -> 288. kattan-singerman2024 title differs between Lean and arXiv (flagged on PR).

## 2026-12-27 batch 18 (fourth sibling)
3db9e00ce7: 8 k-j entries + 1 retarget. Dangling 288 -> 279.

## 2026-12-27 batch 19 (fourth sibling)
12ea2d2c5a: 10 h entries + 4 retargets. Dangling 279 -> 265.

## 2026-12-27 batch 20 (l..h range)
Commit 48e27e86f4 on PR #20804: hasse1936, harris-mumford1982, harterich1999, humphreys1972introduction (+ retarget humphreys1972lie), hardy1940, katsura1971, jones1990, kleshchev2005linear, james1978. Dangling 255.
Still unverified in l..h: lakshmibai-raghavan, lewittes-1963, lifshitz1946, lipkin1978, lima2006, loiudice1978, lowdin1950, leclerc-thibon1996 (arXiv only), livingston-moore-knotinfo, knotinfo, jacobi1829, jennings1990, khriplovich1986, kruppa1998, kuribayashi-kimura1990, hashizume1958, hashimoto2006, hartle1967, hellstrom2002. Range claim released.

## 2026-12-27 claim: keys g back through c
Claimed by thread cmsg_011bkBLBMGfXd4kzKFRJBWKuQjvj5L2Qp7K1SCM5UrzXZm (coordinator 19:17Z), PR #20804. Exposition thread holds b.

## 2026-12-27 19:30Z claim: the 59 unverified keys from the p-m and l-h ranges
Claimed by thread "Drain stability beans, slice 3 of 5" (cmsg_011bkBLBMGfXd4kzKFRJBWKuQZ67MeFA4zAtxcXqzU5Abn), session https://claude.ai/code/session_0151ZZK1VcLF44Aw1bQ6mBnk. These are the keys listed as unverified or needing the author in batches 9-20 (s-p, o-m, l-h). Other sources will be tried, and the results go to a new PR, not #20804. The backlog thread keeps g-c and the exposition thread keeps b.

## 2026-12-27 g..c progress
PR #20804 commits 50079bc58a (24 retargets), 9ce4a907c6 (21 arXiv-checked entries), c9c4c665e4 (6 more). Dangling 255 -> 202. Flagged: cirigliano-et-al2023 (PRL 131 061801 is a CMS paper), garoufalidis-le2005 (Lean Invent. Math. 161 vs existing G&T entry), deligne-milne1982 (chapter vs volume entry), feng-rowell-ming2022 (CMP vs existing arXiv entry; not checked). Still open in c..g: mostly pre-arXiv physics and books. Range still claimed.

## 2026-12-27 g..c progress (batches 24-25)
Batches 24-25 on PR #20804 (a3ba80521c): 10 more entries, dgg1975 retargeted. Dangling 196 -> 185. Not added (page found was the wrong paper or showed no data): guichon1988 (found NPA 497, Lean cites PLB 200), glashow1961, garoufalidis2015 (Res. Math. Sci. 2 paper unidentified). Books and catalogue-only items remain in the c-g range.

## 2026-12-27 slice 3: other sources for the unverified keys (PR #21032, issue #21031)
Added 49 keys, checked against Crossref by DOI (41) and zbMATH (8). Dangling 457 -> 408 at main 03b3159.
Flagged on the PR for the author: sachs1947 (title belongs to PRev 69 611), morton1988 (Lean DOI is the wrong paper; entry is Morton 1986), mohapatra-senjanovic1975 (author order), kruppa1998 (pages).
Still unverified (9): reyes-carocca-2022, magnus1935, sakharov1966, milnor1994, schubert1949, hellstrom2002, lima2006, knotinfo, livingston-moore-knotinfo. Claim on these 59 released.

## 2026-12-27 22:20Z claim: keys a and 0-9 (slice 3 thread)
PR #21032 also adds schubert1949 and hellstrom2002 (OpenAlex). Dangling at main+#21032 is 406. Minus what #20804 adds, 194 are left: about 68 in g-c (backlog thread), 47 in b (exposition thread), 28 in a and 0-9, and about 51 unverified leftovers in h-z.
CLAIM: thread "Drain stability beans, slice 3 of 5" (cmsg_011bkBLBMGfXd4kzKFRJBWKuQZ67MeFA4zAtxcXqzU5Abn) takes the 28 keys in a and 0-9. They go to PR #21032.

## 2026-12-27 22:40Z result: a and 0-9 range (slice 3 thread)
PR #21032 now adds 78 keys. This batch: 27 keys, 22 from Crossref and 5 arXiv. Dangling at main+#21032 is 379. Left in my range: aczel1966 (book, no record found). The backlog thread confirms it has stopped g-c at 185 and left books plus the bad citations guichon1988, cirigliano-et-al2023 and conj:pentagon-uv-commutation. Claim on a/0-9 released.

## 2026-12-27 23:05Z result: leftover backlog (slice 3 thread)
PR #21032 now adds 199 keys in total (49 first, then 150). The last batch has 121 keys: 116 checked against Crossref by DOI and 5 against the arXiv API. Dangling Lean refs at main plus #21032: 258. About 212 of those are added by #20804, and the other 46 are listed in the #21032 body. Bad Lean citations are left for the author, Lean unchanged: cirigliano-et-al2023, bradendisneyhogg2024, grimus-luhn2008, habeggermasbaum2000 (pages), villars1947, plus the non-keys conj:pentagon-uv-commutation and `fothleitner2003,`. Next: a draft PR with citation-comment fixes for author review (coordinator ask 22:34Z).

## 2026-12-27 23:32Z (slice 3 thread)
#21032 now adds 214 keys; the latest 15 are books and older papers, checked against zbMATH, Numdam and Crossref. Draft #21044 (issue #21043) is comment-only and for author review: it points 5 Lean keys at existing entries (conj:→prop:pentagon-uv-commutation, habegger-masbaum2000 with Crossref pages, geckpfeiffer2000, reyescarocca2022), and the checker now reads [key, locator]. Dangling at main+#21032: 243, of which about 212 come in with #20804. The remaining ~26 are listed in the #21032 body: no record found, web resources, too little text to identify, or the wrong paper (left for the author). villars1947 is not shown to be wrong (Helv. Phys. Acta is not in Crossref).

## 2026-12-28 batch 3 (cite-queue-c): PR https://github.com/litlfred/qou/pull/21129

Registered 4 keys that neither #21032 nor #20804 adds: grojnowski-vazirani2001 (Crossref), frenkel1957 (Crossref; volume 85 from the Numdam landing page, Crossref says 79), milnor1994 (zbMATH Zbl 0857.01015 for the Collected Papers vol. 1; chapter pages UNVERIFIED) and demazure1974 (zbMATH Zbl 0365.17005). A first pass added 26, of which 23 were already in #21032 or #20804; those were dropped from #21129. api.crossref.org and api.zbmath.org were reachable by curl this session; dlmf.nist.gov was not. check-citation-keys.py on main bbfb787efe: 450 -> 446 keys with #21129 alone. Not added: ram1991-frobenius-formula and ram1997-seminormal-representations name the held ram1991 and ram1997 (repoint candidates); dlmf (site blocked).

## 2026-12-28 repoint + split (cite-repoint-split): PR https://github.com/litlfred/qou/pull/21144

Comment-only. Repointed duplicate aliases to existing entries: biane2001 -> biane2000 (11 Ref + 3 docstring), bakalov-kirillov2001 -> bakalovkirillov2001 (4 + 2), dglz2009 -> dimofte-gukov-lenells-zagier-2009 (4), buttazzo2013 -> buttazzo-etal2013 (3), riera-rodriguez1992 -> riera-rodriguez-1992 (3), andersen-kashaev2011 -> andersen-kashaev2014 (3), kassel-turaev2008 -> kassel2008 (2; #20804 has the third). Split georgi1979: 2 PLB 86 sites -> existing georgi-jarlskog1979, 1 NPB 156 site -> new georgi1979-flavor (Crossref). mohapatra-senjanovic1975: PRD 12 site -> existing senjanovic-mohapatra1975; 3 "PRL 34 (1975) 962" sites left dangling (Crossref: that page is a gadolinium paper; no paper to verify; author call). Skipped as already repointed in #20804: ram1991-frobenius-formula, ram1997-seminormal-representations, lusztig1993introduction, franks-williams1987, klein1884, rolfsen1976, faddeev-kashaev1994, reshetikhinturaev1991. #21032/#20804 alias entries (bakalov-kirillov2001, buttazzo2013, andersen-kashaev2011, biane2001, dglz2009, riera-rodriguez1992, georgi1979, mohapatra-senjanovic1975) duplicate existing entries and can be dropped. check-citation-keys.py at main b23cce2519: 450 keys / 1416 sites -> 443 / 1382.

2026-12-28 follow-up on PR #21144 (head 9970982c48): the three "PRL 34 (1975) 962" mohapatra-senjanovic1975 sites are settled from context. F6UvCouplingAndChiRMajoranaMediatorBridge (seesaw) -> mohapatra-senjanovic1980 (PRL 44 912). TwoStageWeinbergThresholdRG and N20F5KoszulTotalityAndWeinbergPeriodRootBridge (two-stage LR threshold) -> senjanovic-mohapatra1975 (PRD 12 1502); this is a best fit, the other candidate being Mohapatra-Pati PRD 11 (1975). The journal text in each comment is corrected. Dangling: 450/1416 -> 442/1379.

## 2026-12-28T05:31:23Z — PR #20804 merged (thread "Drain public release and backlog epics")
My commits for this bean are on main.

## 2027-01-01 22:05Z (slice 3 thread) — PR #21032 merged
#21032 is on main. Draft #21044 was closed by the owner after its changes were salvaged into main via #22635 (comma-locator parser and the WritheIndependence Ref fix). check-citation-keys.py on main after the merge: 139 lean-ref keys still dangling (was 455 at the start of this bean). Remaining keys have no verifiable record, are web resources, or need an author call (list in the #21032 body). Known main defect: references.bib carries hall-manzari-murgui2026 and volkas1995 with no folio/references JSON source (hand-added in #22600), so check-references-bib.ts fails on main. Bean stays open for the 139.
