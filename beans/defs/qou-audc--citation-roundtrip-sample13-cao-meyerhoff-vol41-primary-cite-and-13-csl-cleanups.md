---
# qou-audc
$schema: bean/1.0.0
title: 'Citation round-trip Sample 13 ([1380:1500]): missing primary Cao-Meyerhoff (2001) citation on Vol(4_1) minimum volume [1400] and 13 CSL-JSON cleanups (#21736)'
status: in-progress
type: bug
priority: normal
tags:
    - citations
    - stabilization
created_at: 2026-12-30T12:13:00Z
updated_at: 2026-12-30T12:13:00Z
parent: qou-tcvs
blocking:
    - qou-au9r
---

## Summary (`qou-au9r` Cold Round-Trip Sample 13 `[1380:1500]` on `origin/main @ 1416b836a58`)

- **Slice:** Occurrences `[1380:1500]` (`120` occurrences: `QOU = 110`, `Speculations = 10`, `108` distinct keys; deterministic SHA-256 continuity `[1379] = 4b2035ab15f1d15b`, `[1380] = 4b218cbb993a7196` .. `[1499] = 521725f1bba3a19f`; cumulative **`1,500 / 4,706` = `31.9%`**).
- **Verdict:** **`119 / 120` (`99.2%`) supported** (including direct primary-source verification in `/Users/litlfred/space_cats/qou/library/` on `broda2002` `§2.1.3` & `§2.3.1` `[1387]`, `hammer2007fourbody` `§I, p. 3` `[1389]`, `furey2016` raising ladder `[1393]`, `garoufalidis-zagier-2024` `[1394]`, `bergman1978` `[1396, 1484]`, `ramis-sauloy-zhang2013` `§3.3` `[1439]`, `birkhoff1913` `\S 18, eq. (54), p. 559` `[1442]`, `dupuis-girelli2013` `\S V, pp. 20--24` & `p. 24` `[1454]`, `klein-fewbody` `\S 2.3, pp. 19--20` `[1460]`, `yekutieli2015-twisted-dq` `Thm. 7.2, Cor. 7.5` `[1470, 1498]`, and `fantini-wheeler2024` `[1496]`) and **`1 / 120` (`0.8%`) primary-vs-secondary attribution defect (`narrow`) + `13` disjoint `folio/references/*.json` cleanups (`#21736`)**.

## 1. `[1400]` `kegel2024` (`folio/meqou-standard-model/mass-theory/three-calibration-inputs-proof.md:27` — `narrow / omitted-primary-Cao-Meyerhoff-cite`)

- **Text (`three-calibration-inputs-proof.md:27`, occ `#3`):**
  *"the relation between $m_{\mathfrak{p}}/m_e$ and $q_0$ has $\mathrm{Vol}(4_1)$, the smallest volume of a hyperbolic link complement in $S^3$ \cite{kegel2024}, as its volume"*
- **Primary-source verification (`library/arxiv-2402.04839v2/sections/sec-002-definition-of-topological-volume-and-its-spectru.md:30-32`):** Kegel, Ray, Spreer, Thompson, and Tillmann (*Expositiones Mathematicae* **44**(4), `125782`, 2026) define the topological volume $\mathrm{vol}_t(M)$ of a closed 3-manifold and in Example 2.1 (`\label{ex:volume-S3}`) write:
  *"As our first example, we observe that $\mathrm{vol}_t(S^3) = 2 v_0 \approx 2.02988$ ... To see this, recall that \cite{cao-meyerhoff} showed that the complement of the figure eight knot ... is a cusped hyperbolic 3-manifold of minimum volume. Indeed, the cusped hyperbolic 3-manifolds of minimum volume are the once-punctured torus bundles $m003$ and $m004$ ... However, $m003$ admits no filling to $S^3$ and thus does not represent a knot complement in $S^3$."*
- **Defect:** The minimum-volume theorem itself is due to Chun Cao and G. Robert Meyerhoff (*Invent. Math.* **146**(3), 451–478, 2001), which is **already registered in the repository as `folio/references/cao-meyerhoff2001.json`**, while `kegel2024` Example 2.1 supplies the auxiliary remark that $m003$ has no filling to $S^3$. Citing `\cite{kegel2024}` alone attributes a 2001 theorem to a 2026 secondary source; line 27 should cite `\cite{cao-meyerhoff2001,kegel2024}`.

## 2. `folio/references/*.json` Metadata Cleanups Surfaced in `[1380:1500]` (Packaged in Ready PR `#21736`)

All 13 additional disjoint CSL-JSON metadata defects surfaced in Sample 13 (alongside `reshetikhin-turaev1990.json` `[1408]` shared with Sample 12, making 22 files total) are fixed and verified (`9/9 PASS` on `merge-guard.ts`) in Ready PR **[`#21736`](https://github.com/litlfred/qou/pull/21736)** (`Closes #21735`, `claude/bibliography-csl-hygiene-batch3-2026-12-30` @ `f379be603f6b8ebdea75f65edb7e3249d03c6b11`):
1. `klein-fewbody.json` (`[1460]`): supplied missing `issued: 2019` and `publisher: "Rheinische Friedrich-Wilhelms-Universität Bonn"` (`publisher-place: "Bonn"`), read directly from pages 1–2 of the held dissertation PDF (*Tag der Promotion: 11.01.2019, Erscheinungsjahr: 2019*).
2. `thakur1991.json` (`[1421]`): corrected `volume` from `"133"` to `"134"` and supplied `issue: "1"`, `page: "25-64"`, `DOI: "10.2307/2944332"` (*Ann. of Math. (2)* **134**(1), 25–64, 1991).
3. `cirigliano-et-al2022.json` (`[1422]`): expanded literal `"Cirigliano et al."` to all 5 structured authors (`Cirigliano, Vincenzo`; `de Vries, Jordy`; `Hayen, Leendert`; `Mereghetti, Emanuele`; `Walker-Loud, André`) and added `issue: "12"`.
4. `lanzagorta-ross1995.json` (`[1402]`): supplied `volume: "349"`, `issue: "3"`, `page: "319-328"` (*Phys. Lett. B*).
5. `yekutieli2015-twisted-dq.json` (`[1470, 1498]`): supplied `volume: "268"`, `page: "241-305"`, `DOI: "10.1016/j.aim.2014.09.003"` (*Adv. Math.*).
6. `wintner1935.json` (`[1467]`): supplied `issue: "3"`, `page: "534-538"` (*Amer. J. Math.* **57**(3)).
7. `cromwell1989.json` (`[1459]`): verified against LMS/Crossref record (`DOI: 10.1112/jlms/s2-39.3.535`).
8. `nath2006.json` (`[1415]`): upgraded to `article-journal` (*Physics Reports* **441**(5–6), 191–317, 2007, DOI `10.1016/j.physrep.2007.02.010`).
9. `savrasov1996.json` (`[1488]`): upgraded to `article-journal` (*Physical Review B* **54**(23), 16487–16501, 1996, DOI `10.1103/PhysRevB.54.16487`).
10. `heckenberger-kolb2003.json` (`[1447]`): upgraded to `article-journal` (*Journal of Algebra* **305**(2), 704–741, 2006, DOI `10.1016/j.jalgebra.2006.02.001`).
11. `artin-tate-vandenbergh1991.json` (`[1398, 1431]`): supplied `issue: "2"` and `DOI: "10.1007/BF01231456"` (*Invent. Math.* **106**(2)).
12. `enriquez2007-cyclotomic.json` (`[1428]`): supplied `DOI: "10.1007/s00029-007-0048-2"` (*Selecta Math. (N.S.)* **13**(3)).
13. `ingham1942.json` (`[1433]`): supplied `DOI: "10.2307/2371685"` (*Amer. J. Math.* **64**(1)).

## Done when
- Ready PR `#21736` merges (closing the 13 CSL-JSON metadata items);
- `folio/meqou-standard-model/mass-theory/three-calibration-inputs-proof.md:27` cites `\cite{cao-meyerhoff2001,kegel2024}` instead of `\cite{kegel2024}` alone.

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
