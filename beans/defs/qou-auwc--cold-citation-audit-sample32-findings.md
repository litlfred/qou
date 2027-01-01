---
# qou-auwc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 32 ([3663:3783]) findings: retired muon-pin q_0 calibration source row in w-boson-mass-discrepancy-table1-data.md:3"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T19:19:00Z
updated_at: 2026-12-30T19:19:00Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 32 (`[3663:3783]` of `4,709` live external `\cite` occurrences on `origin/main @ 82a059491c57`, SHA-256 slice `c5c6c848215b8370 .. cc52f79e4d69bcd2`, continuing seamlessly right after Wave-24 continuity anchor `[3662] = c5b4855337197e50`)**:

- **Slice composition:** `120` occurrences (`111` QOU across `folio/meqou-*/`, `9` Speculations across `folio/speculative-open-problems/`, `108` unique bibliography keys).
- **Support verdict:** **`119 / 120` (`99.17%`) supported** against held `library/` primary sources (`baseilhac2026` `library/arxiv-2604.16077v1/` §1.1 Thm. 1.1 & App. A; `cook2021` `library/210811825v1/` Abstract & Chs. 3–4 Bolza $\lambda_2$ multiplicity 4, $\lambda_1$ multiplicity 3 conditional, Klein quartic genus 3; `vanderput2006` `library/arxiv-math-0612592v1/` Thm. 3.4; `faddeev-kashaev-volkov2000` `library/arxiv-hep-th-0006156v1/` §6.2 eq. (21); `morita2011` `library/arxiv-1105.1998v3/` Thm. 1 eq. (4) p. 3; `hain1997-malcev` `library/arxiv-alg-geom-9512001v2/`; `kalfagianni-tran2015` `library/arxiv-1501.01574v3/`; `dolega-sniady2018` `library/arxiv-1704.02352v2/` §§1.4–1.7; `yekutieli2015-twisted-dq` `library/arxiv-0905.0488v5/` Thm. 0.10.1; `meissner2004` `library/arxiv-gr-qc-0407052v1/`; `braden-disney-hogg-2022` `library/s40879-023-00706-0/` 120 tritangent planes & 60 Weierstrass points; `takata2004` `library/arxiv-math-0401068v1/` Thm. 2.2 & §4; `hakimoglu-brown2025` `library/arxiv-2506.10206v2/` §1.1 Landen's identity; `riera-rodriguez-1992` `library/pjm-v154-n1-p09-s/`) and publisher records (`grothendieck1967-ega4-4` §17; `humphreys1990` §2.8); **`1` unflagged retired muon-pin calibration row defect** documented below.
- **Disjoint CSL-JSON metadata enrichments:** Shipped in Ready PR **[`#21948`](https://github.com/litlfred/qou/pull/21948)** (`Closes #21947`, `abb455438c713935cbdb0d98046b2ff4e16467a1`, 32 disjoint `folio/references/*.json` records).

## Retired Calibration-Prose Defect (1 — Requires Content Card Before Editing `folio/**/*.md`)

1. **`[3702]` (`c83fd30be57b21e5`) — `folio/meqou-empirics/observations/w-boson-mass-discrepancy-table1-data.md:3` (`occ_idx=1`, `\cite{codata2022}`):**
   - **Table row:** `| $q_0$ | $1.10998$ | CODATA \cite{codata2022} $m_\mu/m_e$ |`
   - **Defect:** Attributes the active deformation parameter $q_0$ in Table 1 of `w-boson-mass-discrepancy.md` to the retired/on-hold muon-ratio pin (`CODATA \cite{codata2022} $m_\mu/m_e$`) with no legacy disclaimer, contradicting the active proton-pin calibration discipline (`epistemic-status-of-calibrations.md:18-39`, where $q_0$ is anchored solely on `CODATA \cite{codata2022} $m_p/m_e$` and the ideal-layer $m_\mu/m_e$ pin is on hold; contrast `[3687]` `knot-periodic-table.md:115`, which explicitly labels legacy muon-pinned rows). Note that at five decimal places both $q_0^{(p)} \approx 1.10997858$ and $q_0^{(\mu)} \approx 1.10997860$ round to `1.10998`, so only the Source column text (`$m_\mu/m_e$` $\to$ `$m_p/m_e$`) is stale.
   - **Required fix:** Update `CODATA \cite{codata2022} $m_\mu/m_e$` to `CODATA \cite{codata2022} $m_p/m_e$` at `w-boson-mass-discrepancy-table1-data.md:3`.

## Minor Library Hygiene Note

- **Unpopulated `library/` metadata stub (`[3720]`, `folio/references/aharonov2003.json`):** `library/arxiv-quant-ph-0301040v1` carries `candidates.json`/`referenced.json` without ingested `sections/*.md` full text on public `origin/main`.

## Done When
- [ ] `w-boson-mass-discrepancy-table1-data.md:3` updated from `CODATA \cite{codata2022} $m_\mu/m_e$` to `CODATA \cite{codata2022} $m_p/m_e$`.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).
