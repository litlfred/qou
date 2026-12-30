---
# qou-aubc
$schema: bean/1.0.0
title: 'Citation round-trip Sample 11 ([1140:1260]): direct water L_vap CODATA misattribution [1242], TFSD Schwinger omission [1183], and 5 CSL-JSON cleanups (#21730)'
status: in-progress
type: bug
priority: normal
tags:
    - citations
    - stabilization
created_at: 2026-12-30T11:54:00Z
updated_at: 2026-12-30T23:27:30Z
parent: qou-tcvs
blocking:
    - qou-au9r
---

## Summary (`qou-au9r` Cold Round-Trip Sample 11 `[1140:1260]` on `origin/main @ 1416b836a58`)

- **Slice:** Occurrences `[1140:1260]` (`120` occurrences: `QOU = 111`, `Speculations = 9`, `105` distinct keys; deterministic SHA-256 continuity `[1139] = 3e87262b708312a2`, `[1140] = 3e8ccb43b22c554d` .. `[1259] = 4477248b41f0e17f`).
- **Verdict:** **`118 / 120` (`98.3%`) supported** (including direct primary-source verification in `/Users/litlfred/space_cats/qou/library/` on `neumann-reid` Thm. 2.4 `[1147]`, `masbaum2003` §5 `[1153]`, `zagier-dilogarithm` §1 `[1154]`, `bujack2022` Table 1 & Eq. (18) `[1179]`, `solleveld2022` Thm. 1(d) p. 3 `[1191]`, `baez-schreiber2007` §4 `[1209]`, `dimofte-garoufalidis-2013` Rem. 1.10 & §5.1 `[1220]`, `habiro2000` §3 p. 37 & Prop. 7.1 p. 41 `[1241]`, and `hodgson2012` §1 pp. 1–2 & Thm. 8.5 p. 22 `[1258]`) and **`2 / 120` (`1.7%`) in-slice citation defects (`1` `misattributed` dataset + `1` `narrow`) + `5` `folio/references/*.json` metadata cleanups**.

## 1. `[1242]` `codata2022` (`folio/meqou-foundations/introduction/accuracy-dashboard.md:32` & `scripts/generate-accuracy-scorecard.py` — Direct In-Slice Hit of `qou-au8c` Item 3, `misattributed` dataset)

- **Text (`accuracy-dashboard.md:32`, occ `#20`):**
  `| Water vaporization enthalpy, polar-covalent \mathrm{O\text{-}H} (\mathrm{kJ/mol}) | 40.10 | 40.66 \cite{codata2022} | -1.36% (27.7\sigma) | ... |`
- **Defect:** CODATA 2022 (*Rev. Mod. Phys.* **97**, `025002`, 2025, held in `library/revmodphys97025002pdf/`) tabulates fundamental physical constants and **does not contain** water's molar enthalpy of vaporization at the normal boiling point ($\Delta_{\mathrm{vap}} H_{\mathrm{m}}(\mathrm{H_2O}, 373.15\;\mathrm{K}) = 40.657 \approx 40.66\;\mathrm{kJ/mol}$). That benchmark comes from IAPWS-95 (W. Wagner and A. Pruß, *J. Phys. Chem. Ref. Data* **31**(2), 387–535, 2002, DOI `10.1063/1.1461829`) / NIST Chemistry WebBook / CRC Handbook, emitted by `scripts/generate-accuracy-scorecard.py` (previously spotted in the context window of `[791]` in `qou-au8c`, and now hit directly in-slice at `[1242]`).

## 2. `[1183]` `scott1952` in `\cite{thomas1927-tf,scott1952}` (`folio/meqou-standard-model/sm-forces-and-charges/coupled-qou-beyond-sm-predictive-system.md:18` — `narrow / omitted-Dirac-Schwinger-cite`)

- **Text:** *"For the cleared Thomas--Fermi--Scott--Dirac--Schwinger functional \cite{thomas1927-tf,scott1952} $F(r) = E_h(2 c_{\mathrm{num}} r^7 - c_{\mathrm{den}} r^6 + 2 c_{\mathrm{ds}} r^5)$..."*
- **Defect:** Explicitly names the *"Thomas--Fermi--Scott--Dirac--Schwinger functional"* and includes the $+2 c_{\mathrm{ds}} r^5$ Dirac–Schwinger exchange/quantum-gradient term while citing only `\cite{thomas1927-tf,scott1952}`, omitting `schwinger1981` (already cited on the exact same functional in the companion block `coupled-qou-beyond-sm-predictive-system-comparison.md:7`, `\cite{thomas1927-tf, scott1952, schwinger1981}`) and Dirac (1930).

## 3. `folio/references/*.json` Metadata Cleanups Surfaced in `[1140:1260]` (Packaged in Ready PR `#21730`)

All 5 disjoint CSL-JSON cleanups surfaced in Sample 11 (plus `borsanyi-et-al-2015.json` `[1145]` and `codata2022.json` `[1172, 1221, 1228, 1242, 1244]` shared with Sample 10) are packaged and verified (`9/9 PASS` on `merge-guard.ts`) in Ready PR **[`#21730`](https://github.com/litlfred/qou/pull/21730)** (`Closes #21729`, `claude/bibliography-csl-hygiene-batch2-2026-12-30` @ `b219828f7c4741d4baa469f82642607de61838e7`):
1. `hodgson2012.json` (`[1258]`): supplied missing `issued: 2012` matching the held `arXiv:1203.6551v1` preprint pagination (`\S 1, pp. 1--2`; `Thm 8.5, p. 22`) and recorded the 2013 AMS publication (*Contemp. Math.* **597**, pp. 295–320, DOI `10.1090/conm/597/11767`) in `note`.
2. `arxiv-1302.0342v1.json` (`[1212]`): upgraded to `article-journal` with APS publication metadata (*Phys. Rev. Lett.* **111**(15), 2013, `150404`, DOI `10.1103/PhysRevLett.111.150404`).
3. `billey-konvalinka-swanson2020.json` (`[1232]`): supplied `volume: "371"`, `page: "107252"`, and `DOI: "10.1016/j.aim.2020.107252"` (*Adv. Math.*).
4. `kamlandzen2024.json` (`[1189]`): supplied `issue: "26"`, `DOI: "10.1103/jkf6-48j8"`, and `URL: "https://arxiv.org/abs/2406.11438"`.
5. `kantorovich1939.json` (`[1184]`): separated `original-date: 1939` (Leningrad State University Russian monograph) from `issued: 1960` (*Management Science* **6**(4), 366–422 translation).

## Done when
- Ready PR `#21730` merges (closing the 5 CSL-JSON metadata items);
- `scripts/generate-accuracy-scorecard.py` and regenerated `accuracy-dashboard.md:32` cite IAPWS-95 (`wagner-pruss2002`) rather than `codata2022` for water's $40.66\;\mathrm{kJ/mol}$ enthalpy of vaporization (tracked with `qou-au8c` Item 3);
- `coupled-qou-beyond-sm-predictive-system.md:18` includes `schwinger1981` (and/or Dirac 1930) alongside `thomas1927-tf,scott1952`.

## Wave-29 Batch-1 Remediation (`2026-12-30`)
- Mechanical/primary-source citation, author-name, edition-locator, un-keyed inline citation, and calibration-label fixes queued in Ready PR [`litlfred/qou#22037`](https://github.com/litlfred/qou/pull/22037) (`Closes #22034`, `5458136bacc6f856c2d52dfd08c78fb42a1b8cde`, `9/9 merge-guard PASS`, `5/5 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`).

### Wave 31 Remediation Update (2026-12-30T23:27Z — S2)
- Opened Ready PR **[`#22093`](https://github.com/litlfred/qou/pull/22093)** (`Closes #22079`, `claude/fix-cold-audit-citations-oa-and-attested-2026-12-30` @ `fe4cfe7690099e71682a1087a57139dad926f4b3`, `merge-guard: 9/9 PASS`, `4/4 paper-preflight: pass`, `16/16 strangler-ratchet-diff: clean`, `0` open-PR overlap):
  - **`qou-au2d`:** Regenerated `authors-note-open-access.md` and `closed-access-reference-index.md` (`1,484` non-OA / `1,874` cited; `audit-open-access-bibliography.py --check` exits `0`) and repaired the post-`#21664` `#meqou-annexes:app:closed-access-index` cross-paper anchor in `scripts/audit-open-access-bibliography.py:1193`.
  - **`qou-aubc` Item 2:** Added `schwinger1981` alongside `thomas1927-tf` and `scott1952` on `coupled-qou-beyond-sm-predictive-system.{md,ts,jsonld}` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au2c` Item 5:** Moved `\cite{mayer1949,haxel-jensen-suess1949}` directly onto `[2, 8, 20, 28, 50, 82, 126]` in `huygens-q-geodesic-caustic-and-belt-folding.md` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au7c` Item 3 / `qou-auyc`:** Replaced `garoufalidis2013` with `garoufalidis-kashaev2017` in `fivetwo-stokes-connection.{md,ts,jsonld}` + cold `proof-narrative-lean-equiv` re-attestation.
  - **`qou-au7c` Item 2:** Clarified single-tetrahedron $\Phi_b$ simple-pole residues vs two-tetrahedron $4_1$ double-pole residues under `\cite[§1.3, §2.1]{garoufalidis-kashaev2017}` in `state-integral-residue-holomorphic-blocks.md` + cold `proof-narrative-lean-equiv` re-attestation.
  - **Deferred due to active open-PR overlap:** `accuracy-dashboard.md` template citation placement (`scripts/generate-accuracy-scorecard.py` / `ACCURACY.md` touched by open PRs `#21758` and `#21406`).
