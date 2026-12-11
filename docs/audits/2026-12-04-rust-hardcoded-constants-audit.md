# Rust crates: hard-coded physical and numerical constants (audit, 2026-12-04)

Requested by the owner on the rendered page `qou_gg_eval::scalars::AME2020_B_2H_MEV`:
*"is that really the precision? seems low? is rust library pulling from KG loaded
AME/CODATA? check all constants are not hard coded in rust"*, and the follow-up that the
`CODATA_2022_MP_OVER_ME` doc comment names `qou_substrate/data/allascii.txt` without a link.

This document records findings only. No Rust value is changed here (math repo: value
changes wait for the owner).

## 1. The deuteron binding energy, against the primary sources

| source | value | uncertainty | how obtained |
|---|---|---|---|
| CODATA 2022, Mohr et al., arXiv:2409.03787 §II.B | `E_B(d) = 2224.566 40 keV` | `0.000 38 keV` (rel. 1.7e-7) | fetched 2026-12-04, verbatim sentence: *"We find E_B(d)=2224.566 40(38) keV"* (from the Kessler et al. 1999 γ-ray measurement) |
| CODATA 2022 masses, `m_p + m_n − m_d` | `2.224 566 37 MeV` | `≈ 0.000 000 81 MeV` (quadrature) | NIST `allascii.txt`, fetched 2026-12-04; byte-for-byte equal to the repo copy for the eight rows checked |
| AME2020 `mass_1.mas20`, B/A × 2 | `2224.5662 keV` | `0.0004 keV` | repo copy `library/mass_1.mas20.txt` (B/A = 1112.2831(2) keV) |
| AME2020 mass-excess route `Δ(¹H)+Δ(n)−Δ(²H)` | `2224.566 229 keV` | `≈ 0.000 44 keV` | same file; `qou-mass/.../ame-2020-binding-energies.witness.json` already carries `2.224566229` |
| **Rust** `qou_gg_eval::scalars::AME2020_B_2H_MEV` | **`2.224566`** | none recorded | literal |

So the Rust literal is **truncated** by three digits (0.23 eV dropped against a 0.4 eV
uncertainty), and it carries no uncertainty, no edition field and no link. The four sources
above agree with each other to within their uncertainties (CODATA γ-ray vs AME: 0.17 eV).

**Not verified online:** the IAEA AMDC copy of `mass_1.mas20.txt` could not be fetched from
this container (the AMDC host is refused by the egress proxy and by the fetch tool). The repo
copy's header names Huang et al., Chinese Physics C 45, 030002 (2021), dated 3 Mar 2021;
`sha256 e8599c6d7f724fac91934e59f1b9de8fb8f63e820f4b39456b790665ed2a3307`. The AME rows above
are from that copy only. The CODATA rows were checked against NIST live.

The other three AME literals in the same file:

| constant | Rust literal | AME2020 (mass-excess route) | status |
|---|---|---|---|
| `AME2020_B_3H_MEV` | `8.481796` | `8.481 796 284` | truncated (0.28 eV, unc. ≈ 0.9 eV) |
| `AME2020_B_3HE_MEV` | `7.718041` | `7.718 041 308` | truncated (0.31 eV, unc. ≈ 0.4 eV) |
| `AME2020_B_4HE_MEV` | **`28.295673`** | **`28.295 662 378`** | **wrong by 10.6 eV (≈ 12× its uncertainty); no source found for this digit string.** `qou-values` carries the correct `28.2956624`, so two crates in one workspace disagree |

`AME2020_B_4HE_MEV` feeds five comparison cells in `qou-gg-eval/src/light_nuclei_t3.rs`
(lines 410, 445, 460, 481, 497). It is a comparison boundary only, so no derivation is
affected, but every printed ⁴He error percentage is off by about 3.7e-5 %.

## 2. Does the Rust read the KG-loaded AME / CODATA?

**No.** Measured:

- No crate has a `build.rs` that reads data; the four `build.rs` files (`hecke-engine`,
  `-jvm`, `-c`, `-node`) are binding build scripts.
- No `include_str!` / `include_bytes!` of `allascii.txt`, `mass_1.mas20.txt`,
  `qou-mass/.../data/ame2020.json` or any `folio/references/*.json`; the only
  `include_str!` calls are JSON schemas.
- `qou-values` reads `computations/*.witness.json` at runtime, but only for
  witnessed-value comparisons and tests, never for CODATA/AME inputs.

How the corpus loads the data today (the "KG side"):

| dataset | file | loader |
|---|---|---|
| CODATA 2022 | `tools/qou-substrate/python/qou_substrate/data/allascii.txt` | `qou_substrate/codata.py` parses it; `constants.py` serves values (never transcribed) |
| AME2020 | `library/mass_1.mas20.txt` | `computations/vendor_ame2020.py` → `qou-mass/src/qou_mass/data/ame2020.json` (3558 entries) |
| bibliography | `folio/references/codata2022.json`, `ame2020.json`, `ame2020tables.json`, `pdg2024.json` | `folio/schema/references.ts` |

PDG 2024 values (pion, kaon, W/Z/H, τ, τ_n) have **no data file** in the repo; every
consumer transcribes them.

## 3. All hard-coded constants in the Rust crates

Scan: decimal literals with ≥ 3 fractional digits (string or float), excluding comments,
asserts and tolerances, over `crates/**` and `tools/hecke-engine-r`. 242 hits; the physical
and pinning constants are below. Pure-math references (e.g. `Vol(4₁) = 2.02988…` used as a
test reference against an in-crate computation) are listed as *derived*.

Status column: **E** empirical (allowed only at the comparison boundary), **C** calibration
input (CAL-1/2/3 only), **D** derived value frozen as a literal, **T** test/approximate value,
**R** retired.

### 3a. Empirical / calibration values

| constant | crate / file:line | literal | KG source | matches source? | status |
|---|---|---|---|---|---|
| `CODATA_2022_MP_OVER_ME` | qou-gg-eval/src/scalars.rs:22 | `1836.152673426` | allascii | yes, full precision; no σ | C (CAL-2 proxy) |
| `CODATA_2022_ME_MEV` | qou-gg-eval/src/scalars.rs:25 | `0.51099895069` | allascii | yes; no σ | C (CAL-1) |
| `AME2020_B_{2H,3H,3HE}_MEV` | qou-gg-eval/src/scalars.rs:28-30 | see §1 | mass_1.mas20 | truncated | E |
| `AME2020_B_4HE_MEV` | qou-gg-eval/src/scalars.rs:31 | `28.295673` | mass_1.mas20 | **wrong** | E |
| `codata_pdg::*` (31 consts) | qou-values/src/solvers.rs:58-128 | value + σ pairs | allascii / none (PDG) | CODATA ones match; σ present; edition only in names | C (m_e, m_p/m_e, m_π) and E (rest) |
| `B_HE4_AME20_MEV` | qou-values/src/solvers.rs:126 | `28.2956624` ± `0.0000008` | mass_1.mas20 | yes | E |
| `M_E_MEV`, `MASS_RATIO_MU_E` | hecke-engine/src/bin/v14_irrep.rs:25-26, v15_molecular.rs:22-23, v19_nuclear_mass.rs:13-14, v16/v17/v18 | `0.51099895000`, `206.7682830` | allascii | **CODATA 2018**, not 2022 | C / E, stale edition |
| `M_P_MEV`, `M_N_MEV` | hecke-engine/src/bin/v19_nuclear_mass.rs:15-16 | `938.27208816`, `939.56542052` | allascii | **CODATA 2018** | E, stale |
| `m_e_mev` | hecke-engine/src/main.rs:570, 765 | `0.510999` | allascii | truncated to 6 digits; used as κ_q input | C, truncated |
| `kappa_q` factor | hecke-engine/src/main.rs:498 | `0.510999 / 3.0` | allascii | truncated | C, truncated |
| `q_neutron_mev` | hecke-engine/src/main.rs:766; bin/h9_beta.rs:381 | `0.78233341` labelled "CODATA 2022" | allascii (derived m_n−m_p−m_e) | **2018 value**; 2022 gives `0.78233355931` | E, mislabelled |
| `b_deuterium_exp` | hecke-engine/src/main.rs:733 | `2.22457` | AME / CODATA | 6 digits | E, truncated |
| `b_ame_mev` | hecke-engine/src/bin/joint_tower_sdp.rs:166, 206, 215, 258, 276, 310 | `0.51099895`, `8.4818`, `7.7180`, `28.2957` | AME | rounded to 4-5 digits; line 166 puts the **electron mass** in a field named `b_ame_mev` | E |

### 3b. The substrate pin `q₀` (derived, not empirical)

`q₀` is derived from CAL-1/2 by solving the proton identity; it must never be an input
literal. Found as literals:

| literal | sites | what it is |
|---|---|---|
| `1.1099785827513808` (f64) and the 50-digit `…8075916690956107688798744991218736` | gram.rs:108, 1285; provenance.rs:74; color_weight.rs:451; matrix_m_mpfr.rs:403; gap1b_hoefsmit_mpfr.rs:3293; seminormal_path_sum_mpfr.rs:616; bin/tower_trace.rs:51, two_row_tower_trace.rs:75, v9.rs:688, clarabel_certify.rs:154 | proton pin, **D** frozen; qou-gg-eval and qou-values solve it in-process instead |
| `1.10997859555418057…` | provenance.rs:77; laurent_poly_q.rs:420; laurent_rational_q.rs:621; tr_m_atomic_mpfr.rs:410; precision_scalar.rs:122-141; rational_round.rs:184; bin/gp_cross_validate.rs:254 | **muon pin at CODATA 2018** (B in AGENTS.md's three-values table), **R** |
| `1.1099785955733347` | provenance.rs:214 | retired self-certified muon pin, **R** |
| `1.10997859303152` | bin/tl_cable_qstar.rs:31 | decay-sector `q*`, conditional on (H1), **D** |
| `1.1097`, `1.10998` | ~40 test and bin sites (sdp_*, seminormal*, wedderburn_psd, wasm/jvm tests, archive/v2-v7, joint_tower_sdp default arg) | **T**; `1.1097` is 251 ppm from the proton pin. `joint_tower_sdp`'s CLI **default** is `1.1097`, which is an input, not a test |

### 3c. Pure-math constants (derived; fine as test references)

`VOL_FIGURE_EIGHT = 2.029883212819307` (f64) in bin/v14-v19: a frozen **D** value at f64;
`qou-gg-eval` computes it from Bernoulli numbers instead. `qou-gg-eval/src/scalars.rs:302`
uses the 50-digit value only as a test reference against that computation, which is the
right pattern.

### 3d. Rulings vs fits

No `a = 2`, `k = −3` or `c = 12` literal was found as a named constant in the Rust tree by this
scan; the integer `−12` in the proton identity (`2·Vol/ħ_q²·F_Bor − 12`, scalars.rs:5) is the
`6·m_e` electron-count term of the canonical formula, a structural integer, not a fit.
(Integers were out of scope of the decimal scan; a follow-up should list integer constants by
name.)

## 4. What PR #11248 implements

The first design (kept in §4b below) proposed reading `allascii.txt` directly. On the
owner's instruction ("the data is in the KG, load from there", "no float64", "allow
switching data sets like 2022 vs 2018") the implementation goes through the KG instead.

| Step | File | What it does |
|---|---|---|
| KG entries | [`library/codata-2018`](../../library/codata-2018/), [`library/codata-2022`](../../library/codata-2022/), [`library/ame-2020`](../../library/ame-2020/) | Reference-dataset entries (`values.json` keyed by slug, exact digit strings, licence, JSON-LD). CODATA from the SciPy-shipped NIST tables (the 2022 one byte-identical to the qou-private entry); AME2020 parsed from [`library/mass_1.mas20.txt`](../../library/mass_1.mas20.txt), with B = Z·Δ(¹H) + N·Δ(n) − Δ computed exactly. Prose reads them as `{{ qou.library.<entry>.<slug>.value }}`. Written by [`scripts/ingest-reference-datasets.py`](../../scripts/ingest-reference-datasets.py) (`--check` for staleness). |
| Generator | [`scripts/gen-qou-constants.py`](../../scripts/gen-qou-constants.py) | Reads those `values.json` and writes `crates/qou-constants/src/generated.rs`: every row as a static table sorted by slug, plus named constants with linked docs and `data-ref:` / `cite:` tags. `--check` fails on a stale file. |
| Crate | [`crates/qou-constants`](../../crates/qou-constants/) | No dependencies, no floats. `CodataValue { value, sigma, unit, edition, role }`, `Role::{Calibration, ComparisonOnly}`, `codata_lookup(edition, slug)`, `ame2020_lookup(slug)`, `ame2020_by_zn(z, n)`. `qou_constants::codata` is CODATA 2022; feature `codata-2018` switches it. |
| Wiring | `qou-gg-eval/src/scalars.rs`, `qou-values/src/solvers.rs` | The CODATA and AME literals there now read the crate. PDG values stay literals: there is no PDG dataset in the KG yet. |
| Value fixes | `hecke-engine` bins and `main.rs` | The wrong ⁴He, the CODATA-2018 values labelled 2022, and the 6-digit `m_e` / `Q_β` / B(²H) literals corrected in place, each with a `(was …)` comment. |
| QA check | [`scripts/rust-constant-provenance-check.py`](../../scripts/rust-constant-provenance-check.py) | Warn-only (`--strict` to fail). Flags a literal that equals, truncates or rounds a CODATA (either edition) or AME value, a typed `q₀`, and a doc comment naming a data file without a link. Each message names the file, line, the dataset row and slug, and the call to use instead. |

**Remaining check findings after this PR (45):** 26 measured literals and 19 `q₀` literals,
almost all in the `hecke-engine` f64 bins (`v14`–`v19`, `h9_beta`, `main.rs`) and one in
`qou-gg-eval/src/scalars.rs:183`. Those bins compute in f64, so moving them onto exact
strings is a separate change. Follow-ups: migrate the f64 bins; replace the typed `q₀`
with the solver; ingest PDG 2024 as a KG dataset; fold the check into
`scripts/precision-gates.sh`.

## 4a. Follow-up, 2026-12-05: the backlog drained

Run `python3 scripts/rust-constant-provenance-check.py` to re-measure. Before: 45 findings
(26 measured literals, 19 q0 literals). After: 7, all q0 literals.

- **The check is a gate.** `scripts/precision-gates.sh` runs it as a blocking ratchet
  (`--baseline`). The baseline is `scripts/rust-constant-provenance-baseline.json`, keyed
  by (file, kind, literal). It only shrinks: 39 keys, then 27, now 6.
- **q0 is solved, not typed.** New module `qou_constants::q0` (feature `mpfr`):
  - the proton pin, solved from the default-edition `m_p/m_e`;
  - the muon pin, in closed form from `m_mu/m_e`.
  At CODATA 2022 the proton pin is byte-identical to the 50-digit literal the bins carried,
  so moving those bins onto the solver changes no number.
  `gp_cross_validate`'s 51-digit CODATA-2018 muon literal had its last digit wrong:
  - it read …995870;
  - the true value is …9958686…, so the 51-digit rounding is …995869.
  The f64 labels `gram::Q_0` and `provenance::Q0_*` are now pinned to the solver by tests.
- **The f64 bins read the KG.** `hecke_engine::kg` parses the KG decimal strings exactly
  (`BigRational`) and rounds to `f64` once. Moved onto it:
  - `v14`–`v19`;
  - the `hecke` main;
  - the reference fields of `joint_tower_sdp`.
- **v19's mass table was wrong.** The 52 "observed" nuclear masses in `hecke-mass`
  (`v19_nuclear_mass.rs`) were typed by hand, several marked "approximate". Against
  `A·u + Δ − Z·m_e` from `library/ame-2020`:
  - the median error was 76 ppm;
  - ⁹²Zr was off by 2.2 %, and ⁸⁰Se and ⁷⁹Br by 1.2 %.
  The table is now computed from the KG. No witness, content block or doc consumes this
  bin's output, so nothing downstream moves.
- **PDG 2024 is a KG dataset.** `library/pdg-2024`: 936 summary-table masses, widths and
  lifetimes, written by `scripts/ingest-reference-datasets.py`.
  - Source: the PDG's own `pdg.sqlite` from the PyPI package `pdg==0.1.4` (sha256 pinned).
    `pdg.lbl.gov` is refused by this session's network policy, and `obtainedFrom` says so.
  - Licence: CC BY 4.0, as stated in the file's `pdginfo` table.
  - Values come from the published display string (`80.3692 +- 0.0133`), never from the
    database's REAL column, which for the W mass holds `80.377`.
  - Of the 936 rows, 708 are measured values, 19 approximate (`~1430`), 134 ranges and
    74 limits. One (a complex T-matrix pole) is kept as printed and marked `unparsed`.
  - `qou_constants::pdg2024` names ten of them. `m_pi+-` carries `Role::Calibration` as the
    CAL-3 proxy. `qou-values` now reads all its PDG values from there.
- **Two "PDG-2024" values in `qou-values` were not PDG 2024.**
  - `m_Z` read `91.1876 ± 0.0021` GeV, the PDG 2022 value. PDG 2024 gives `91.1880 ± 0.0020`.
  - `σ(m_K±)` read `0.013` MeV. PDG 2024 gives `0.015` (scale factor 2.8).
  Both now come from the KG, so the `qou-values` m_Z and m_K± comparison rows move.
  `91.1876` is still typed into 27 Python files under `computations/`, 5 of them witnesses,
  plus a preregistration. Those are not changed here.
- **Left for the owner.** Six bins default to `q0 = 1.1097`, 251 ppm off the proton pin:
  - `joint_tower_sdp` (twice: the default, and prose in its deprecation note);
  - `r5_5_diagnose_h5`, `r5_5_minimal_h5`, `r5_5_scale_test`, `r5_6_smoke`.
  Changing that default moves their outputs, so it is not done here.

## 4b. Original proposal (superseded by §4)


1. **One generated module, `crates/qou-constants`**, written by a generator from the data the
   corpus already holds: `allascii.txt` (CODATA 2022), `library/mass_1.mas20.txt` (AME2020),
   and a new `library/pdg2024/` data file for the PDG values (none exists today). Each constant
   is a struct, not a bare string:

   ```rust
   /// Deuteron binding energy, AME2020 (mass-excess route).
   /// data-ref: ame2020:Z=1,N=1
   /// cite: ame2020
   pub const AME2020_B_2H: Measured = Measured {
       value: "2.224566229", sigma: "0.00000044", unit: "MeV",
       dataset: "AME2020", edition: "2021-03-03", row: "Z=1 N=1",
       role: Role::ComparisonOnly,
   };
   ```

   `role` is `Calibration` only for CAL-1/2/3 (`m_e`, `m_p/m_e`, `m_π±`), `ComparisonOnly`
   for everything else, and the type system can refuse a `ComparisonOnly` value as an input
   to a derivation function. Derived values (`q₀`, `Vol(4₁)`) are not in this module; they
   are computed, as `qou-gg-eval` already does.
2. **Doc links:** use the one source-reference tag family the API-schema thread is extending
   from `scripts/lean-ref-check.py` (`lean-ref:`, `block-ref:`, `cite:`, `term:`, `req:`), plus
   one tag proposed here for data rows, `data-ref: <dataset>:<row key>` (e.g.
   `data-ref: codata2022:proton-electron mass ratio`). The same check resolves the tag
   against the data file and the site builder turns it into a link to the row and the
   bibliography entry. No second syntax.
3. **QA check** (`scripts/rust-constant-provenance-check.py`, warn-only to start, like the
   precision hook): flag any decimal literal in `crates/**` (outside `#[cfg(test)]` and
   `archive/`) that matches a CODATA/AME/PDG value or the `q₀` prefix `1.1099…`/`1.1097`,
   and any doc comment naming a data path without a link. Each message is actionable, e.g.
   `crates/qou-gg-eval/src/scalars.rs:31 AME2020_B_4HE_MEV = "28.295673": does not match
   AME2020 (28.295662378 ± 0.00000089 MeV, library/mass_1.mas20.txt row Z=2 N=2). Import
   qou_constants::AME2020_B_4HE instead.`
4. **Migration order:** fix the wrong ⁴He value and the 2018-labelled-2022 values first
   (precision increases, corpus-derived: exempt under the ask-owner rule), then move
   `qou-gg-eval` and `qou-values` onto the module, then the `hecke-engine` bins. The retired
   muon pins go to fsh-guts, not deletion.
