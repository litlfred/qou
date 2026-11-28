# Audit Report — `[CommRing R]` §3b Upgrade of `QouPNeqNp` (`cj2b6`) & 125-dps Proton-Pinned `1 ≤ A ≤ 238` Valley of Stability, Magic-Closure & Drip-Line Sweep (`qou-wxey`)

**Date:** `2026-11-28`  
**Branch:** `claude/drain-cj2b6-wxey-20261128`  
**Beans:** `cj2b6` (parent `qou-b1je` / `b9cj`), `qou-wxey` (parent `qou-8ffl`)  
**Pin & Discipline:** `q0Anchor = "proton"`, `WORK_DPS = 125`, `0 float64`, `0 sorry`, `0` custom axioms, `NO FITTING EXCEPT CAL-1/2/3`, `aether` terminology throughout

---

## 1. Bean `cj2b6` — `[CommRing R]` §3b Upgrade of `QOU/InformationTheory/QouPNeqNp.lean`

### 1.1 Defects Addressed
1. **Eliminated `ℝ` from `QouPNeqNp.lean` (§7c `[CommRing R]` base-ring generalization):** `chiResidual` (`-6`) and `class QouPNeqNp` previously hardcoded `ℝ` for an integer Euler-characteristic carrier. Both are now polymorphic over `[CommRing R]` / `[Zero R]` (`0 Real.*`, `0 ℝ`, `0 [Field]`, `0 field_simp`, `0` broad `import Mathlib.Tactic`), preserving the `transcendental-boundary-audit.py --check` ratchet (`377 / 377`, `new = 0`).
2. **Namespace & Ref Alignment:** Added `abbrev QOU.InformationTheory.QouPNeqNp` alongside `QOU.Information.QouPNeqNp` so `speculative-open-problems/p-vs-np-framing/qou-p-neq-np.ts` (`ref: "qou:QOU.InformationTheory.QouPNeqNp"`) and all `QOU.Information` importers (`ComplexityDictionaryOptions`, `JetHorizonScaffold`, `JetHorizonTransfer`, `ObstructionVerdictCap`) resolve cleanly, and wired `import QOU.InformationTheory.QouPNeqNp` into `QOU.lean`.
3. **Formalized Clauses 1 & 3 of `qou-p-neq-np.md` (`0 sorry`, `0` fabricated instances):**
   - `chiResidual_ne_zero`: `(chiResidual : R) ≠ 0` over any `[CommRing R] [CharZero R]`;
   - `jvw_orders_mismatch_kummer_six`: proves `jvwOrdersTeqQ = {1, 2, 3, 4} ≠ kummerDivisorsSix = {1, 2, 3, 6}` (witnessed at `4` and `6`) and `jvwOrdersTeqQ2 = {1, 2, 3, 4, 6, 8} ≠ kummerDivisorsSix` (witnessed at `8`), establishing the Jaeger–Vertigan–Welsh vs Kummer `n ∣ 6` locus mismatch;
   - `counting_family_pNeqNpInQOU_of_physical_point` & `qouPNeqNp_of_factored_bridge`: proves unconditionally that any *counting* family realizing `physicalCost` (`3^{3n}` skein leaves) satisfies `PNeqNPInQOU`, isolating the entire open content in the instance-free counting-to-decision transfer `QouPNeqNp.faithful`.

---

## 2. Bean `qou-wxey` — `[CommRing R]` Transfer-Matrix Gröbner–Shirshov & 125-dps `1 ≤ A ≤ 238` Sweep

### 2.1 Lean 4 Formalization (`QOU/Nuclear/TransferMatrixGroebnerAndValleyDemand.lean`, `0 sorry`)
1. **Inductive `2 × 2` Transfer-Matrix Hecke Gröbner–Shirshov Normal Form (`periodic-table-demand-conjecture.md:51`):**
   - `hecke_pow_eq_tm_nf`: for any `C` in a (possibly noncommutative) `R`-algebra `A` satisfying `C * C = h • C + 1`, proves `∀ k : ℕ, C ^ k = tmCoeffA h k • C + tmCoeffB h k • 1`.
   - `hecke_inv_crossing_relations`: `C_inv := C - h • 1` is the two-sided inverse of `C` and satisfies `C_inv * C_inv = (-h) • C_inv + 1`.
   - `tmCompanion_pow_eq` & `tmCompanion_det_pow`: proves `(tmCompanion h) ^ k = !![a_{k+1}, a_k; a_k, b_k]` and `a_{k+1} b_k - a_k² = (-1)^k`, verified numerically at 125 dps across `0 ≤ k ≤ 238` (`max_companion_matrix_abs_err = 0.0`, `max_hecke_eigenvalue_rel_err = 3.30e-125`).
2. **Isobaric Separation Telescoping & Drip-Line Monomer Dissociation (`periodic-table-demand-conjecture.md:40–41`):**
   - `isobaric_beta_step_eq_protonSep_sub_neutronSep`: `B(Z + 1, N) - B(Z, N + 1) = protonSep B (Z + 1) N - neutronSep B Z (N + 1)`.
   - `neutron_drip_exothermic_iff_sep_neg` & `proton_drip_exothermic_iff_sep_neg`: monomer dissociation lowers total rest mass iff `neutronSep < 0` (`protonSep < 0`).
3. **Mayer–Jensen Spin-Orbit Cumulative Closures:**
   - `mayerJensen_cumulative_eq_magicNumbers`: proves `[2, 6, 12, 8, 22, 32, 44]` accumulate to `[2, 8, 20, 28, 50, 82, 126] = QOU.Conjectures.magicNumbers` (`= QOU.Common.magicSet`).

### 2.2 125-dps Proton-Pinned Sweep Across `1 ≤ A ≤ 238` (`28,680` `(Z, N)` Pairs, `0` Fitted Parameters)

| Zero-Parameter Proton-Pinned Arm | Exact $Z_*(A)$ (`238` isobars) | $\|Z_* - Z_{\mathrm{AME}}\| \le 1$ | $\|Z_* - Z_{\mathrm{AME}}\| \le 2$ | Mean $\|\Delta Z\|$ (`1..238`) | Band Mean $\|\Delta Z\|$ (`1..40` / `41..120` / `121..238`) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`T3_ruled_wigner_coulomb`** (`3⌊A/2⌋` + bare Wigner `T(T+1)`) | `14 / 238` (`5.88%`) | `66 / 238` (`27.73%`) | `130 / 238` (`54.62%`) | `3.3824` | `1.425` / `1.7625` / `5.1441` |
| **`S4_welded_quartet_pauli_fermi`** (`K₄` + FCC + Pauli Fermi) | **`173 / 238` (`72.69%`)** | **`226 / 238` (`94.96%`)** | **`238 / 238` (`100.0%`)** | **`0.3235`** | `0.175` / `0.3875` / `0.3305` |
| **`S5_welded_nilsson_strutinsky`** (`S4` + $\eta = q_0 - 1$ Strutinsky) | `146 / 238` (`61.34%`) | `205 / 238` (`86.13%`) | **`238 / 238` (`100.0%`)** | `0.5252` | `0.325` / `0.5125` / `0.6017` |

- **Anchor Isobars (`S4` / `S5` vs AME2020 valley floor):** exact `dZ = 0` on `⁴He (2)`, `¹²C (6)`, `¹⁶O (8)`, `⁵⁶Fe (26)`, `¹²⁰Sn (50)`, `¹⁴⁰Ce (58)`, and `²⁰⁸Pb (82)` on both `S4` and `S5` (`¹⁹⁷Au (79)` exact on `S4`, `⁹⁰Zr (40)` exact on `S5`; `²³⁸U/²³⁸Pu` `92` vs `94`, `dZ = -2`).
- **Non-Cherry-Picked Magic-Number Scan (`2..144`, even `N` and `Z`):**
  - Local maxima of the zero-parameter aether ($\eta = q_0 - 1$) Dirac spin-orbit Hermite–Strutinsky shell energy $\delta B_{\mathrm{Strut}}(k)$ across all 72 even occupancies `2..144`: **`[2, 8, 14, 20, 28, 40, 50, 64, 82, 100, 126]`**, recovering **all `7 / 7` canonical magic numbers `{2, 8, 20, 28, 50, 82, 126}`** alongside the 4 physical subshell closures `{14, 40, 64, 100}`.
  - Valley-floor two-neutron separation gap $\Delta_{2n}(Z_*(N), N)$ (`4 \le N \le 138`) exhibits local maxima at **all `6 / 6` interior magic numbers `{8, 20, 28, 50, 82, 126}`** (plus boundary global maximum `31.72 MeV` at $N = 2$).
- **Drip-Line Monomer Dissociation (`S_{2p} > 0`, `S_{2n} > 0` vs measured `A ≤ 238` AME2020):**
  - Proton drip line at magic/semimagic neutron numbers: `N = 28` (`Z = 30 vs 30, ΔZ = 0`), `N = 50` (`Z = 50 vs 50, ¹⁰⁰Sn, ΔZ = 0`), `N = 82` (`70 vs 71, ΔZ = -1`), `N = 126` (`94 vs 93, ΔZ = +1`).
  - Light/medium neutron drip (`Z = 2..14`): `|ΔN| ≤ 6` (`O` at `N = 20 vs 18`, `Ne` at `20 vs 21`, `Si` at `28 vs 26`); for `Z = 16, 18, 20`, theoretical `S_{2n} = 0` lies `+4..+10` neutrons beyond the currently measured AME2020 boundary (where experimental neutron drip is not yet reached).
