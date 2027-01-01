---
# qou-aurc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 27 ([3060:3180]) findings: 120/120 sampled occurrences supported; minor externalized locator at mirror-3d-3d-correspondence.md:61"
status: todo
type: bug
priority: low
created_at: 2026-12-30T18:32:00Z
updated_at: 2026-12-30T18:32:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 27 (`[3060:3180]` of `4,706` external `\cite` occurrences, SHA-256 slice `a53844aaf2a33be0 .. ac543930b128d800` on `origin/main @ 4b4031c3ccf7`, continuing seamlessly from `[3059] = a530fbb93207eac7`; Sample 28 continues after `[3179] = ac543930b128d800`)**:

- **Slice composition:** `120` occurrences (`113` QOU across `folio/meqou-*/`, `7` Speculations across `folio/speculative-open-problems/`, `97` unique bibliography keys).
- **Support verdict:** **`120 / 120` (`100.00%`) sampled occurrences clean / supported** against held `library/` primary sources (`yekutieli2008` §§2, 5; `zagier-dilogarithm` §1; `garoufalidis-zagier2023` `library/arxiv-2304.09377v2/` §§1, 2.3, 4; `gavrilik2001` §5; `dubois2007` §3.3; `bridgeland2016` §3.2; `crew2023` Thm. 1.2; `sniady2006asymptotics` Prop. 3.4; `arxiv-1803.04009v2` §§2.3, 4.1; `codata2022` `library/revmodphys97025002pdf/`; `pdg2024`) and publisher records (`antusch-drees-kersten-lindner-ratz2001` below eq. (21); `milnor-stasheff1974` Cor. 11.12; `klute2020-mit-8701` Chs. 4 & 6).
- **Disjoint CSL-JSON metadata enrichments:** Shipped in Ready PR **[`#21895`](https://github.com/litlfred/qou/pull/21895)** (`Closes #21894`, `4bb79d15106e2defbc33433c693ee56fa5ff0ac3`, 24 disjoint `folio/references/*.json` records).

## Optional LaTeX Locator Formatting Hygiene (Requires Content Card Before Editing `folio/**/*.md`)

1. **`[3172]` (`abeb45c009fb9978` / `[3172]` slice entry) — `folio/speculative-open-problems/q-geometric-langlands/mirror-3d-3d-correspondence.md:61` (`\cite{arxiv-1803.04009v2} (§2.3, §4.1)`):**
   - Both `§2.3` and `§4.1` of Gang–Yonekura (2018, `arXiv:1803.04009v2`) substantively support the claim, but the section locator `(§2.3, §4.1)` is written in running parentheses outside `\cite{...}` rather than as optional citation brackets `\cite[§2.3, §4.1]{arxiv-1803.04009v2}`.

## Done When
- [ ] Optional LaTeX locator bracket polish `\cite[§2.3, §4.1]{arxiv-1803.04009v2}` applied at `mirror-3d-3d-correspondence.md:61` during next speculative-open-problems prose pass.

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
