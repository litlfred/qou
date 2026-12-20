# Audit: the genus bound under a crossing change in the spectral-filter remark

Bean: `qou-kz9i` (parent `qou-uisz`). Date: 2026-12-20. Owner card 2026-12-20 chose option A
("Replace with the true statement"); the fix is in the same PR, and the old wording is in
fsh-guts at `retired-wording/brings-surface/`.

## 1. The claim

`folio/quantum-observable-universe/brings-surface/embeddability-closure-spectral-filter.md`,
lines 5–8 (label `rem:embeddability-closure-spectral-filter`):

> *Skein crossing change $\sigma$* alters the Seifert genus by at most $\pm 1$:
> $|g(L_+) - g(L_-)| \leq 1, \qquad g(L_0) \leq \max\{g(L_+), g(L_-)\}.$

Line 10 builds on it: "While a crossing change might produce a knot of genus $5$, …"
(from a genus-4 generator, by the bound).

**Verdict: the first inequality is false. The second one is true** and follows from
Scharlemann–Thompson. Line 10's "genus 5" reading is wrong too, because one crossing
change from the unknot (genus 0) already reaches genus 5.

## 2. Literature

- **Scharlemann–Thompson, "Link genus and the Conway moves", Comment. Math. Helv. 64
  (1989) 527–535** (doi:10.1007/BF02564693). It is stated with χ, the maximal Euler
  characteristic of a Seifert surface, so with the Seifert genus. It is not about the
  4-genus or any other genus. For a skein triple $(L_+, L_-, L_0)$ exactly one of these
  holds: $\chi(L_+) = \chi(L_-) \le \chi(L_0) - 1$; $\chi(L_+) = \chi(L_0) - 1 \le
  \chi(L_-)$; $\chi(L_-) = \chi(L_0) - 1 \le \chi(L_+)$. The statement is as cited in
  arXiv:2208.10728, Thm 6.1 (https://arxiv.org/pdf/2208.10728). The original's full text
  was not reachable from this session (EuDML/GDZ and Springer show only metadata).
  - *What it gives.* Write $\chi = 2 - 2g - \mu$. Take a self-crossing of a knot, so
    $L_0$ has 2 components. Then $g(L_0) \le \max\{g(L_\pm)\} - 1$. Take a crossing
    between two components, so $L_0$ has $\mu - 1$ components. Then $g(L_0) \le
    \max\{g(L_\pm)\}$. Either way the block's **second** inequality holds.
  - *What it does not give.* It puts **no** bound on $|g(L_+) - g(L_-)|$. In the second
    and third cases the larger of $\chi(L_\pm)$ is bounded only below. So the genus of
    $L_+$ and of $L_-$ can differ by any amount the examples allow.
- Corpus (`scripts/library-question-scan.py "genus crossing change skein Conway move"`):
  no ingested source states the bound. Neither Scharlemann–Thompson nor Gabai's
  foliation papers are in `library/`. That is a literature gap worth an ingestion bean.
- Folklore check: genus is not "Lipschitz" under crossing changes. The **4-genus**
  changes by at most 1 under a crossing change. This bound is probably what was
  conflated with the Seifert genus.

## 3. KnotInfo check

Source: the KnotInfo database, https://knotinfo.math.indiana.edu/. The host is blocked
by this session's proxy. The same data was read from the official PyPI package
`database_knotinfo` 2026.12.16 (`knotinfo_data_complete.csv`, columns `three_genus` and
`unknotting_number`). 6₂ was also checked against the Knot Atlas
(https://katlas.org/wiki/6_2): 3-genus 2, unknotting number 1.

| Knot | Seifert genus | Unknotting number | Crossing change to the unknot: \|Δg\| |
|---|---|---|---|
| 6₂ | 2 | 1 | 2 |
| 7₆ | 2 | 1 | 2 |
| 8₁₄ | 2 | 1 | 2 |
| 8₂₀ | 2 | 1 | 2 |
| 13n_3878 (also 13n_4459, 13n_4748, 13n_4917, 13n_4961) | 5 | 1 | 5 |

KnotInfo lists 1516 knots with unknotting number 1, and 1505 of them have genus ≥ 2.
Each one is one crossing change from the unknot, a pair $(L_+, L_-)$ with
$|g(L_+) - g(L_-)| = g(K) \ge 2$. The smallest is 6₂. The 13-crossing examples give
$|\Delta g| = 5$. One crossing change therefore takes the generator $T_{1,0}$ past the
genus-4 filter directly.

## 4. Downstream uses

- `thm:embeddability-closure` (`embeddability-closure.md`, `-proof.md`) **does not
  depend** on the bound. Since 2026-12-11 it excludes arbitrary crossing changes ("crossing
  changes alone reach every knot type, of unbounded genus"). Its proof uses only that the
  linking moves keep components fixed, Seifert's torus-knot genus formula, and genus 1
  for 4₁ and 5₂. Its `uses[]` lists the remark only for the localisation discussion.
- `thm:generation-completeness` (`generation-completeness-proof.md:3`) says explicitly
  that it uses no genus bound. It is consistent with the bound being false.
- `prop:torus-embeddable-complete` uses the genus formula and the criterion g ≤ 4 only.
  It never mentions crossing changes, so it does not depend on the bound.
- `predicted-spectra/knot-formula-table.md:51` cites only the embeddability closure. No
  dependence.
- `appendix-knot-periodic-table/knot-periodic-table.md:41` cites the remark for the
  spectral-filter **hypothesis**, not for the bound. No dependence.
- `climax-volume-mass/t211-ideal-annihilation.md:106–110` filters $L_0$ intermediates of
  genus > 4. It is consistent with the true inequality $g(L_0) \le \max g(L_\pm)$ and does
  not use the false one.

So nothing downstream depends on $|g(L_+) - g(L_-)| \le 1$. The error is local to the
remark, at lines 5–10.

## 5. Recommended correction (options for the owner)

- **A (recommended).** Replace lines 5–8 with the Scharlemann–Thompson trichotomy, cited
  as `scharlemann1989` (a new bib entry). Keep the true corollary
  $g(L_0) \le \max\{g(L_+), g(L_-)\}$. Add a sentence saying that a crossing change
  can change the Seifert genus by more than 1 (6₂, and genus 5 at 13 crossings). Rewrite
  line 10 to say that a crossing change can leave the genus-≤4 range from any generator.
  This is the reason the theorem already excludes arbitrary crossing changes.
- **B.** Delete the crossing-change paragraph (lines 5–8) and the "genus 5" clause of
  line 10. Move them to fsh-guts with `scripts/retire-to-fsh-guts.sh` and keep only the
  pointer to the theorem's exclusion. This is shortest, but it loses the true $L_0$ bound
  that t211 uses implicitly.
- **C.** Restate the bound for the **4-genus**, which does change by at most 1 under a
  crossing change. This needs a citation and a check that the spectral filter is meant
  for the 4-genus. It is not: the filter and the theorem are about the Seifert genus, so
  C is not advised.

Any option is a math change. Under `ask-owner-before-changing` it waited for an owner card;
the owner chose A on 2026-12-20.
