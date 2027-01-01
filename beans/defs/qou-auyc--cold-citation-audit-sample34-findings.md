---
# qou-auyc
$schema: bean/1.0.0
title: "Cold citation-support audit Sample 34 ([3903:4023]) findings: 119/120 supported; missing folio/references/enciso2017.json + duplicate garoufalidis2013/garoufalidis-kashaev2017"
status: todo
type: bug
priority: normal
created_at: 2026-12-30T19:39:00Z
updated_at: 2026-12-30T23:27:30Z
parent: qou-tcvs
blocking:
  - qou-au9r
---

## Summary

Cold primary-source round-trip citation audit **Sample 34 (`[3903:4023]` of `4,709` live external `\cite` occurrences on `origin/main @ 8dcaf0ce2213`, SHA-256 slice `d21813c675527b3d .. d892920eb90c60e4`, continuing seamlessly after Wave-25 anchor `[3902] = d214d098de8c3f2d`; Sample 35 continues at `[4023:4143]`)**:

- **Slice composition:** `120` occurrences (`115` QOU across `folio/meqou-*/`, `5` Speculations across `folio/speculative-open-problems/`, `100` unique bibliography keys).
- **Support verdict:** **`119 / 120` (`99.17%`) sampled occurrences resolved and supported** against held `library/` primary sources (`garoufalidis2004` `library/characteristic/` §2.2; `garoufalidis-kashaev2017` & `garoufalidis2013` `library/arxiv-1304.2705v1/` §1.3, §2.1 & Cor. 1.7; `morita2012` `library/arxiv-1203.3404v1/` eq. (4) p. 3 & Thms. pp. 4, 6; `etingof-nikshych-ostrik2002` `library/arxiv-math-0203060v11/` §2.4; `garoufalidis-le-2005` `library/0309214v3/` Thm. 1; `woronowicz1987-twisted-su2` `library/woronowicz1987-twisted-su2/` Table 6 p. 149; `ariki-terasoma-yamada1993` `library/arxiv-hep-th-9310078v1/` §1; `blitvic2012-clt` `library/arxiv-1205.4003v1/` Thm. 2 eqs. (10)–(12)) and publisher records (`johnstone2002` Thm. C2.2.3 Comparison Lemma; `kangleeleeoh2002` §4 Prop. 4.3; `weibel1994` Thms. 5.4.1 & 5.5.1).

## Defect 1 — Missing `folio/references/enciso2017.json` (`[3909]`)

- **Site:** `[3909]` (`sha16 = d25b69fbf3d6fc97`), `folio/meqou-geometry-and-mass/fluid-dynamics/helicity-physical.md:1` (`occ = 2`, `\cite{enciso2017}`), plus companion occurrence at `folio/meqou-geometry-and-mass/fluid-dynamics/vortex-reconnection.md:1`.
- **Finding:** `folio/references/enciso2017.json` does **not** exist in the repository and `enciso2017` is absent from `ORDER` in `folio/schema/references.ts`.
- **Verified primary source to wire:** Alberto Enciso, Renato Lucà, and Daniel Peralta-Salas (2017), *"Vortex reconnection in the three dimensional Navier–Stokes equations"*, *Advances in Mathematics* **309**, 452–486 (2017), Crossref-verified `DOI: 10.1016/j.aim.2017.01.025` (`arXiv:1504.07564`), which proves smooth Navier–Stokes vortex-line reconnection of any knot or link type for $\nu > 0$ (matching the mathematical claim in `helicity-physical.md:1` and `vortex-reconnection.md:1`).

## Hygiene Note 2 — Duplicate Bibliography Keys for Garoufalidis & Kashaev (`arXiv:1304.2705`)

- `[3956]` cites `\cite[§2.1]{garoufalidis-kashaev2017}` / `\cite[Cor.~1.7]{garoufalidis-kashaev2017}` while `[3992]` cites `\cite[§1.3]{garoufalidis2013}`; both `folio/references/garoufalidis2013.json` and `folio/references/garoufalidis-kashaev2017.json` refer to the same paper (Stavros Garoufalidis and Rinat Kashaev, *"From state integrals to $q$-series"*, *Mathematical Research Letters* **24**(3), 781–801, 2017; `arXiv:1304.2705v1`, held at `library/arxiv-1304.2705v1/`).

## Disjoint CSL-JSON Cleanups Shipped

- Ready PR **[`#21973`](https://github.com/litlfred/qou/pull/21973)** (`Closes #21958`, `0c38f80b6457a83963467f3182fdd0325b92baa7`, 32 strictly disjoint `folio/references/*.json` records across Samples 34 & 35).

## Done When

- [ ] `folio/references/enciso2017.json` added and registered in `folio/schema/references.ts` `ORDER` (together with the 3 companion missing fluid-dynamics keys documented in `qou-auzc`).
- [ ] Optional bibliography deduplication of `garoufalidis2013` into `garoufalidis-kashaev2017` evaluated during post-audit cleanup.


## Wave-28 Measurement Correction & Resolution in Ready PR `#22027` (`8fb258cc2c829e33bcab57703a0c183c5539f655`)

- **Correction of earlier Wave-26 claim (`AGENTS.md` Trigger 1):** In Wave 26 (`qou-auyc`, `qou-auzc`, and the Wave-26 progress line of `qou-au9r`), we asserted that `enciso2017`, `constantin1993`, `beiraodaveiga2002`, and `ebin-marsden1970` (`9` prose `\cite` sites across the corpus) were missing from the bibliography because `folio/references/<key>.json` did not exist on disk. Running `assemble(ORDER)` in `folio/schema/references.ts:276-278` during Wave 28 proved that all `4` entries were **already defined inline as `ref({...})` objects inside `folio/schema/references.ts`** (`lines 876–910` and `1642–1674`), so `referenceMap` and `scripts/check-citation-keys.py` already resolved all `9` prose `\cite` sites (`0` broken citations, and all primary claims are supported!). The real defect was an architectural `qou-l7pj` violation: those `4` entries were the *only* static `ref({...})` objects left inline in `folio/schema/references.ts` (`folio/schema/references.ts:53-58` requires `leitner2026` to be the sole code-computed `ref({...})` and every static entry to live in `folio/references/<id>.json`), making them invisible to `folio/references/*.json` directory scanners (`qou.json` `references` graph typology and `scripts/lib/references_dir.py`).
- **Contamination check:** Checked all beans, PR bodies, audit docs, and content blocks; the `"missing bibliography"` wording appeared **only** in `qou-auyc`, `qou-auzc`, and the Wave-26/27 progress lines of `qou-au9r` (`0` merged PRs, `0` content blocks, `0` `docs/audits/*.md`).
- **Resolution:** Ready PR **`#22027`** (`Closes #22013`, `8fb258cc2c829e33bcab57703a0c183c5539f655`) extracts all `4` inline `ref({...})` entries in `folio/schema/references.ts` to standalone `folio/references/{enciso2017,ebin-marsden1970,constantin1993,beiraodaveiga2002}.json` files (adding Crossref DOI `10.57262/die/1356060864` to `beiraodaveiga2002` and publishers across all 4) while keeping `ORDER` unchanged in place.

## Wave-30 Batch-2 Remediation (`2026-12-30`)
- Disjoint mechanical/factual citation, duplicate-bibliography, theorem-hypothesis, calibration-prose, and locator-bracket fixes queued in Ready PR [`litlfred/qou#22060`](https://github.com/litlfred/qou/pull/22060) (`Closes #22045`, `a3502cf37e3b800a8d6238b09b37a9fe31406fdc`, `9/9 merge-guard PASS`, `6/6 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

### Wave 31 Remediation Update (2026-12-30T23:27Z — S2)
- Opened Ready PR **[`#22093`](https://github.com/litlfred/qou/pull/22093)** (`Closes #22079`, `claude/fix-cold-audit-citations-oa-and-attested-2026-12-30` @ `fe4cfe7690099e71682a1087a57139dad926f4b3`, `merge-guard: 9/9 PASS`, `4/4 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`, `0` open-PR overlap):
  - **`qou-au2d`:** Regenerated `authors-note-open-access.md` and `closed-access-reference-index.md` (`1,484` non-OA / `1,874` cited; `audit-open-access-bibliography.py --check` exits `0`) and repaired the post-`#21664` `#meqou-annexes:app:closed-access-index` cross-paper anchor in `scripts/audit-open-access-bibliography.py:1193`.
  - **`qou-aubc` Item 2:** Added `schwinger1981` alongside `thomas1927-tf` and `scott1952` on `coupled-qou-beyond-sm-predictive-system.{md,ts,jsonld}` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au2c` Item 5:** Moved `\cite{mayer1949,haxel-jensen-suess1949}` directly onto `[2, 8, 20, 28, 50, 82, 126]` in `huygens-q-geodesic-caustic-and-belt-folding.md` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au7c` Item 3 / `qou-auyc`:** Replaced `garoufalidis2013` with `garoufalidis-kashaev2017` in `fivetwo-stokes-connection.{md,ts,jsonld}` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au7c` Item 2:** Clarified single-tetrahedron $\Phi_b$ simple-pole residues vs two-tetrahedron $4_1$ double-pole residues under `\cite[§1.3, §2.1]{garoufalidis-kashaev2017}` in `state-integral-residue-holomorphic-blocks.md` + cold `proof-narrative-lean-equiv` re-attestation.
  - **Deferred due to active open-PR overlap:** `accuracy-dashboard.md` template citation placement (`scripts/generate-accuracy-scorecard.py` / `ACCURACY.md` touched by open PRs `#21758` and `#21406`).
