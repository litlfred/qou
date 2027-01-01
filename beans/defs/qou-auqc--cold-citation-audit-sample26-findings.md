---
# qou-auqc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 26 ([2940:3060]) findings: Zagier (2010) 7-cumulant published extent vs 8th cumulant Garoufalidis (2018)"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T18:32:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-tcg3
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 26 (`[2940:3060]` of `4,706` external `\cite` occurrences, SHA-256 slice `9e929f83dc3b6c62 .. a530fbb93207eac7` on `origin/main @ 4b4031c3ccf7`, continuing seamlessly from `[2939] = 9e4dd8de5ccadf43`)**:

- **Slice composition:** `120` occurrences (`114` QOU across `folio/meqou-*/`, `6` Speculations across `folio/speculative-open-problems/`, `107` unique bibliography keys).
- **Support verdict:** **`119 / 120` (`99.17%`) supported** against held `library/` primary sources (`zagier-dilogarithm`, `garoufalidis-zagier2023` `library/arxiv-2304.09377v2/`, `dimofte-garoufalidis-2013` `library/arxiv-1202.6268v2/`, `habiro2008` `library/arxiv-math-0605314v1/`, `baseilhac-benedetti2007` `library/arxiv-math-0502018v2/`, `murakami-murakami2001` `library/arxiv-math-9905075v2/`, `codata2022` `library/revmodphys97025002pdf/`, `ame2020-ii` `library/wang-2021-chinese-phys-c-45-030003/`, `ohtsuki2016` `library/104171-qt-83/`) and publisher records; **`1` published-extent overclaim / missing companion citation** documented below.
- **Disjoint CSL-JSON metadata enrichments (including wrong-paper DOI repair on `brown-zhang-2008.json` surfaced at `[2984]`):** Shipped in Ready PR **[`#21895`](https://github.com/litlfred/qou/pull/21895)** (`Closes #21894`, `4bb79d15106e2defbc33433c693ee56fa5ff0ac3`, 24 disjoint `folio/references/*.json` records; repaired `brown-zhang-2008.json` DOI from L. M. Shneerson's unrelated *J. Algebra* **320**(6) semigroup paper `10.1016/j.jalgebra.2008.03.028` to K. A. Brown and J. J. Zhang's true *J. Algebra* **320**(5) pp. 1814–1850 paper `10.1016/j.jalgebra.2007.03.050`).

## Primary-Source Published-Extent Defect (1 — Requires Content Card Before Editing `folio/**/*.md` / `.ts`)

1. **`[3023]` (`a2d538304401ea81`) — `folio/meqou-annexes/appendix-surreals/all-orders-saddle-and-knot-cut-separation-proof.md:9` (`occ_idx=1`, `\cite{zagier2010}`):**
   - **Prose claim:** *"The eight values themselves [$\widehat{\omega}_1, \dots, \widehat{\omega}_8$] come from the all-orders saddle expansion of $J_N(4_1)$ `\cite{zagier2010}` ... they are pinned to the published coefficients of that expansion by the exponential--cumulant bridge on the $24^k$-rescaled sequence."*
   - **Primary-source check (`library/arxiv-2304.09377v2/sections/sec-002-21-the-quantum-modularity-conjecture.md:89-111` quoting Zagier 2010 §2 Example 4):** Zagier (2010) (*Quantum Modular Forms*, *Quanta of Maths*, Clay Math. Proc. **11**, §2 Example 4; reproduced verbatim through $j = 7$ in Garoufalidis & Zagier 2023 eq. `(2.3)`) publishes the asymptotic series $\Phi^{(4_1)}(h)$ only through $h^7$ ($a_0 = 1$ through $a_7 = 212114205337147471/5$), which pins only the first **seven** loop cumulants $\widehat{\omega}_1, \dots, \widehat{\omega}_7$. The eighth loop cumulant $\widehat{\omega}_8 = 139418294/18600435$ requires $a_8 = 367362844229968131557/35$, published in Garoufalidis (2018) (*Quantum knot invariants*, *Res. Math. Sci.* **5**:11, `arXiv:1201.3314`, OEIS A301732/A301733 — already registered in `folio/references/garoufalidis2018.json` and already cited for $a_8$ in companion block `garoufalidis-zagier-torsion-denominators.md:70`).
   - **Required fix:** Cite `\cite{zagier2010,garoufalidis2018}` at `folio/meqou-annexes/appendix-surreals/all-orders-saddle-and-knot-cut-separation-proof.md:9` (noting Zagier 2010 through $k = 7$ and Garoufalidis 2018 through $k = 8$) and add `"garoufalidis2018"` to `cites` in `folio/meqou-annexes/appendix-surreals/all-orders-saddle-and-knot-cut-separation.ts`.

## Done When
- [ ] `all-orders-saddle-and-knot-cut-separation-proof.md:9` and `all-orders-saddle-and-knot-cut-separation.ts` cite `zagier2010` + `garoufalidis2018` for the eight loop cumulants $\widehat{\omega}_1, \dots, \widehat{\omega}_8$.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
