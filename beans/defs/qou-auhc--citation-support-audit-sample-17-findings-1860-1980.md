---
# qou-auhc
$schema: bean/1.0.0
title: "Citation-support audit Sample 17 ([1860:1980]) findings: intro-named-choices.md:163 Artin-Schelter regularity n >= 3 overstatement on zhang1998"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T13:30:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg2
blocking:
  - qou-au9r
---

## Context

Cold round-trip primary-source audit of `qou-au9r` **Sample 17 (`[1860:1980]`)** across `folio/meqou-*/` and `folio/speculative-open-problems/` in the canonical deterministic SHA-256 order (`4,706` external `\cite` occurrences total on `origin/main @ bbc514eb858c`; `[1860] = 6538a64f97ff697e` .. `[1979] = 6c9d949efb9e2033`, `QOU = 113`, `Spec = 7`, `unique_keys = 108`).

**Verdict:** **`119 / 120` sampled occurrences (`99.17%`) substantively supported** against held `library/` primary sources and publisher records (including direct primary-source verification of `feray-meliot2012` `library/arxiv-1001.2180v2/` §1.2 Thms. 1 & 2 pp. 2–4 LLN $\lambda_i/n \to (1-q)q^{i-1}$ and Gaussian variance $(1-q)q^{i-1}-(1-q)^2q^{2(i-1)}$ `[1883]`; `neumann-cspaper` `library/cspaper/` Thm. 1 `[1892]`; `yang2017` `library/arxiv-1704.01735v4/` §1 p. 7 Coble $W(E_8)/\{\pm 1\}$ action on the 120 tritangent planes of Bring's curve `[1908]`; `evans-berger1992` `library/1992evansberger/` eqs. (21)–(22) p. 6 & pp. 6–7 `[1912]`; `arxiv-2302.08363v2` §2 eq. (2.5) `[1929]`; `murakami-h2010` `library/arxiv-1002.0126v1/` §3.2 Ekholm `[1930]`; `todorov2018` `library/arxiv-1806.09450v1/` §4 eq. (4.4) `[1940]`; `garoufalidis-yoon-2024` `library/arxiv-2411.03801v2/` Thm. 1.1 `[1942]`; `mathas1999` `library/hecke-alg/` Lemmas 3.12–3.13 Garnir relations `[1948]`; and `arxiv-1301.4504v4` §3.4 exponential decoding complexity `[1951]`).

Disjoint CSL-JSON metadata defects discovered across Samples 16 & 17 (`21` files, including Sample-17 hits `andersen1992.json`, `arxiv-1301.4504v4.json` -> *JHEP* **2013**(6) 085, `arxiv-1910.09966v1.json` -> *Symmetry* **11**(10) (2019) 1298, `kyed2008.json` -> *Münster J. Math.* **1** (2008) 143–179, and `murakami-h2010.json` -> *Contemp. Math.* **541** (2011) 1–40) were fixed immediately in Ready Non-Math PR **`#21773`** (`Closes #21772`, `a02c0b226eef20b1d55f1831d82531f276452982`).

## Findings

1. **`narrow` Overstatement on `\cite{zhang1998}` at `[1931]` (`folio/meqou-foundations/introduction/intro-named-choices.md:163`, companion to `qou-au2c` Item 1 and `qou-au6c` Item 3):**
   - **Current prose (`intro-named-choices.md:163`):**
     > *"The quadratic algebras $k\langle x_1, \dots, x_n\rangle/(\sum E_{ij} x_i x_j)$ with $E$ invertible are the **Artin–Schelter regular algebras** of global dimension two, Noetherian exactly when $n = 2$ \cite{zhang1998}"*
   - **Defect:** By Artin and Schelter's definition (*Adv. Math.* **66** (1987), 171–216), Artin–Schelter regular (AS-regular) algebras require **polynomial growth** ($\mathrm{GKdim} < \infty$) in addition to finite global dimension and the Gorenstein condition; in global dimension $2$, every AS-regular algebra has $n = 2$ generators and is Noetherian. For $n \ge 3$, $k\langle x_1, \dots, x_n\rangle/(\sum E_{ij} x_i x_j)$ has exponential growth ($\mathrm{GKdim} = \infty$) and is **Zhang's non-Noetherian (non-Artin–Schelter) regular algebra of global dimension $2$** (J. J. Zhang, *"Non-Noetherian regular rings of dimension 2"*, *Proc. Amer. Math. Soc.* **126**(6) (1998), 1645–1653). Calling the $n \ge 3$ family "Artin–Schelter regular algebras" misstates the definition of AS-regularity (note `folio/references/zhang1998.json`'s `note` was already corrected in PR `#21711`).
   - **Fix:** Reword `folio/meqou-foundations/introduction/intro-named-choices.md:163` to: *"are global-dimension-two Gorenstein quadratic regular algebras \cite{zhang1998}, having polynomial growth (hence Artin–Schelter regular and Noetherian) if and only if $n = 2$"*.

2. **Secondary Bibliography Hygiene Notes (`penrose2010.json` and Raw arXiv Keys):**
   - `[1970]` `folio/references/penrose2010.json` currently sets `"URL": "https://en.wikipedia.org/wiki/Cycles_of_Time"` (already touched by open PR `#21711`, so skipped in Batch 5 `#21773` to maintain strict 0-file overlap; replace Wikipedia URL with publisher/ISBN record if still present after `#21711` lands).
   - `[1951]` `arxiv-1301.4504v4` (`harlow-hayden2013`) and `[1956]` `arxiv-1910.09966v1` (`asselmeyer-maluga2019`): published journal metadata added in `#21773`; evaluate key normalization once `folio/schema/references.ts` unlocks.

## Done when

- [ ] `folio/meqou-foundations/introduction/intro-named-choices.md:163` restricts the label *"Artin–Schelter regular"* to the $n = 2$ polynomial-growth case and describes general $n \ge 2$ as global-dimension-two Gorenstein quadratic regular algebras per Zhang (1998).
- [ ] `folio/references/penrose2010.json` no longer points `"URL"` at Wikipedia once `#21711` merges.
