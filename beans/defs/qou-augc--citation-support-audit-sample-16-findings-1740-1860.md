---
# qou-augc
$schema: bean/1.0.0
title: "Citation-support audit Sample 16 ([1740:1860]) findings: 120/120 supported, unpopulated public library pointers, and raw arXiv reference keys"
status: todo
type: task
priority: normal
created_at: 2026-12-30T13:30:00Z
updated_at: 2026-12-30T13:30:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Context

Cold round-trip primary-source audit of `qou-au9r` **Sample 16 (`[1740:1860]`)** across `folio/meqou-*/` and `folio/speculative-open-problems/` in the canonical deterministic SHA-256 order (`4,706` external `\cite` occurrences total on `origin/main @ bbc514eb858c`; verified continuity `[1739] = 5ea35968cce35dbf`, `[1740] = 5ebbcfd86237e199` .. `[1859] = 6532d8b78f3c1206`, `QOU = 112`, `Spec = 8`, `unique_keys = 100`).

**Verdict:** **`120 / 120` sampled occurrences (`100.0%`) substantively supported** against held `library/` primary sources and publisher records (including direct primary-source verification of `arxiv-2302.08363v2` §4 figure-eight Andersen–Kashaev state integral & $M_{1,2}$ common convergence radius $1$ `[1759]`; `witten2011` `library/arxiv-1001.2933v4/` §5.3 amphichiral $4_1$ `[1771]`; `lovejoy-osburn` `library/cjdoubletwistfinal/` eq. (1.4) mirror colored Jones `[1791]`; `garoufalidis-gu-marino2023peacock` `library/arxiv-2012.00062v3/` Thm. 9 & eq. (53) Wronskian $\det W_m(q) = 2$ and $E_1(q)$ `[1823]`; `arxiv-hep-th-0306165v1` §§3.1, 5.2 eq. (5.12), 5.3 `[1824]`; `martelli2016` `library/arxiv-1610.02592v3/` §13.1 Thm. 13.1.3 & Cor. 13.1.4 pp. 413–418 Lobachevsky volume $\mathrm{Vol}(\Delta) = \Lambda(\alpha)+\Lambda(\beta)+\Lambda(\gamma)$ and regular ideal tetrahedron maximum `[1830]`; `zhao2008-mpl-roots-of-unity` `library/arxiv-0810.1064v1/` §1 & Prop. 1 pp. 1–2 Deligne–Goncharov bound $D(w,N)$ and $d(3,4) \le 9$ vs $8$ octahedral relation `[1839]`; and `mellor-melvin2003` `library/0110001v3/` Theorem p. 561 & Cochran p. 562 `[1846]`).

Disjoint CSL-JSON metadata defects discovered across Samples 16 & 17 (`21` files, including Sample-16 hits `anderson-brownawell-papanikolas2004.json`, `banica1998-quantum-subfactors.json`, `bocklandt-schedler-wemyss2010.json`, `dorfler-bullo2013.json`, `enriquez2006.json`, `hartshorne-1977.json`, `kashaev1996-heisenberg-double.json`, `lang1978-distributions.json`, `mellor-melvin2003.json`, `murakami2004.json`, `nilsson1955.json`, `ohtsuki2017-seven-crossings.json`, `papanikolas2008.json`, `serre1977.json`, `singh1985.json`, and `waldschmidt2006-periods.json`) were fixed immediately in Ready Non-Math PR **`#21773`** (`Closes #21772`, `a02c0b226eef20b1d55f1831d82531f276452982`).

## Companion Hygiene & Library-Pointer Notes

1. **Unpopulated Public `library/` Pointers Surfaced in Sample 16 (`[1857]` `kashaev1996-heisenberg-double.json` and `[1858]` `wenzl1988.json`):**
   - `folio/references/kashaev1996-heisenberg-double.json` (`"dir": "library/arxiv-q-alg-9503005v1"`, PDF held in `litlfred/qou-private` per `qou-ou7a`) and `folio/references/wenzl1988.json` (`"dir": "library/wenzl1988"`) declare `"library"` directories absent from the public `library/` tree (companion to `qou-aufc` Item 2). Preserved byte-for-byte untouched in CSL-only PR `#21773`; reconcile with the `library/` referenced-source manifest sweep.
2. **Raw arXiv ID Bibliography Keys Used in Prose (`[1759]` `arxiv-2302.08363v2` and `[1824]` `arxiv-hep-th-0306165v1`):**
   - Both entries are substantively supported and carry full published journal metadata (*Adv. Theor. Math. Phys.* and *Commun. Math. Phys.* **259** (2005), 377–410); normalize raw arXiv key names (`marino-miravitllas-reis2025`, `gukov2005`) once `folio/schema/references.ts` unlocks from active sibling PRs.
3. **Adjacent Context-Window Companion (`[1833]` `folio/meqou-empirics/observations/lipkin-nogami-shared-core-qbeta-qalpha-comparison.md:5`):**
   - While `[1833]` samples `\cite{nilsson1955,strutinsky1967}` (supported), the adjacent sentence on line 5 is the same `TFSD` `\cite{thomas1927-tf}` companion already tracked in `qou-auec` Item 4 and `qou-au9c` Item 2.

## Done when

- [ ] Public `library/` directory pointers on `kashaev1996-heisenberg-double.json` and `wenzl1988.json` are reconciled with the referenced-source manifest.
- [ ] Raw arXiv bibliography keys `arxiv-2302.08363v2` and `arxiv-hep-th-0306165v1` are evaluated in the post-unlock `references.ts` key-normalization pass.
