# Disjoint F-Table Closure & Obstruction Audit (`F1`, `F2`, `F4`) — Higgs VEV Fixed-Point Cubic, `k = 14` Seesaw Bracketing, & Plancherel `72 = 8 [3]_1^2` Quartic

**Date:** 2026-12-30  
**Lean Verification File:** [F1F2F4FixedPointSeesawAndPlancherelClosureBridge.lean](file:///home/antigravity/worktrees/w10-ftable-f1-f2-f4/folio/quantum-observable-universe/lean/QOU/StandardModel/F1F2F4FixedPointSeesawAndPlancherelClosureBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)  
**Dual-Engine Witness Probe:** [f1_f2_f4_fixedpoint_seesaw_plancherel_probe.py](file:///home/antigravity/worktrees/w10-ftable-f1-f2-f4/computations/standard_model/f1_f2_f4_fixedpoint_seesaw_plancherel_probe.py)  
**Witness Artifact:** `computations/standard_model/f1-f2-f4-fixedpoint-seesaw-plancherel.witness.json`  
**Audit Posture:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`. Neither `ACCURACY.md` nor `folio/meqou-foundations/introduction/intro-named-choices.md` is modified.

---

## Executive Summary & Honest Closure Verdicts

This audit isolates the exact algebraic closures and irreducible continuum/chiral obstructions for the disjoint electroweak/seesaw F-table triple **`F1`**, **`F2`**, and **`F4`** in pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean `v4.35.0` (division-free, ring-only, zero global instances, `fake_retirements = 0`):

| F-Item | What Is Now Proved in Pure Stage-`T2` `[CommRing R]` Lean `v4.35.0` | Sharp Constructive Obstruction (Honest Verdict: `fake_retirements = 0`) |
| --- | --- | --- |
| **`F1`** | (a) Exact bar-even/bar-odd decomposition of `2 N_v^{tree}(q) = q [2]_q [4]_q [6]_q [8]_q` (`bar-even = [2]_q P_even`, `bar-odd = (q - q⁻¹) P_even > 0`), strict exponent ladder `N_v^{(-1)} < N_v^{(0)} < N_v^{(+1)} < N_v^{(+2)}`; (b) pure-ring derivation of the Higgs VEV fixed-point cubic `P_FP(α) = -(s c H) α^3 + (s H) α^2 + T α - 1 = 0`, strict monotonicity and **uniqueness** on `[0, 2/T]` whenever `12 c H + 4 H T < T^3`, and exact `s = -1` vs `s = +1` sign-shift dichotomy (`N_v^{(-)} < T < N_v^{(+)}`). | **Keep Open:** All integer powers `q^m P_even / 2` collapse identically to `192` at `q = 1`, and both loop signs `s = ±1` obey `s^2 = 1` and the strict contraction condition (`f1_loop_sign_obstruction_int_witness`); selecting `m = +1` and `s = -1` requires a chiral framing / custodial loop-orientation premise. |
| **`F2`** | (a) Sixfold structural census of `k = 14` (`2 · 7 = dim G_2 = 2(2g - 1) = C_4 = 12 + 2 = 16 - 2`); (b) for `w = q^2 - 1` with `0 < 4 w < 1`, exact `> 4×` per-rung amplification (`1/w ≈ 4.3094` at `q_0`), **uniqueness of the integer rung `k`** inside any atmospheric target corridor `[m_min, m_max]` with `m_max < 4 m_min`, and `> 16×` / `> 1024×` exclusion of rival structural integers `{9 (= Markov^2), 12 (= C_sub), 16 (= dim Cl(W_4))}` around `k = 14`. | **Keep Fit/Conditional:** Under Yukawa running rescaling `m_D ↦ ρ m_D` with `ρ^2 w^{Δk} = 1`, `(ρ m_D)^2 w^{k + Δk} = m_D^2 w^k` is algebraically invariant; locking `k = 14` requires fixing the dynamical RG Yukawa ratio `m_D(M_R) / m_t` or a first-principles derivation of `k = 14`. |
| **`F4`** | (a) Exact tree-level equivalence `6 m_H = [3]_q v ↔ 72 λ = [3]_q^2` over any ordered commutative ring (`0 < v, m_H`); (b) exact denominator factorization `72 = 2 · 6^2 = 8 [3]_1^2` and unique classical anchor `D = 72` at `8 λ_0 = 1`; (c) exact quantum lift `72 λ_Pl - 9 = h^2 (6 + h^2) > 0`, forcing `λ_Pl > 1/8` (`0.128669`) and `m_H / v > 1/2` (`0.507284`) strictly for all `q > 1`. | **Keep Open:** Replacing classical `72 = 8 [3]_1^2` by `q`-deformed `8 [3]_q^2` cancels `[3]_q^2` identically and freezes `8 λ = 1` (`2 m_H = v`), while any overall rescaling `72 λ_κ = κ [3]_q^2` preserves positivity — isolating the classical `λ_0 = 1/8` (`2 m_H(1) = v`) spectral normalization as an irreducible premise. |

---

## Literature

Prior local corpus index (`library/INDEX.md`) and primary references consulted before formalization:

1. **QOU Electroweak, Seesaw & Plancherel Companions:**
   - `F1F4RungTowerAndPlancherelUniquenessBridge.lean` — Bring genus-4 even-rung tower `(2, 4, 6, 8)`, `q`-Cassini rung dominance, and `d = 6` (`D = 72`) natural-number uniqueness on `1 < q ≤ 6/5`.
   - `F2LRRungUniquenessAndScaleIdBridge.lean` — Two-stage Left–Right `(1, 1, 1, 0)` unification rung discrimination (`k_R = 14`), Davidson–Ibarra floor, and `109 L_IR + 44 L_UV = 109 t_F` Diophantine obstruction.
   - `F4SpectralActionPlancherelQuartic.lean` — Chamseddine–Connes `a_4` `b / a^2 ∈ [1/4, 1/3]` sub-`1/8` no-go and Woronowicz pivotal-trace separation.
   - `ElectroweakVevFixedPointDecomposition.lean` — Prior ordered-ring/field decomposition of the Higgs VEV cubic fixed point (upgraded here to 100% pure `[CommRing R]`).
   - `docs/audits/2026-12-24-ntable-wave9-ftable-master-frontier.md` — 20-row F-table frontier inventory.
2. **Type-I Seesaw, Leptogenesis, & Higgs Quartic Stability:**
   - P. Minkowski, Phys. Lett. B 67 (1977) 421; T. Yanagida (1979); M. Gell-Mann, P. Ramond, R. Slansky (1979); R. N. Mohapatra & G. Senjanović, Phys. Rev. Lett. 44 (1980) 912 (Type-I seesaw `m_ν = m_D^2 / M_R`).
   - S. Davidson & A. Ibarra, Phys. Lett. B 535 (2002) 25–32 (`M_R` thermal leptogenesis lower bound).
   - D. Buttazzo et al., *Investigating the near-criticality of the Higgs boson*, JHEP 12 (2013) 089 (`λ(M_Z) ≈ 0.129` & UV stability scale `~10^{10.7} GeV`).
   - A. H. Chamseddine, A. Connes, M. Marcolli, Adv. Theor. Math. Phys. 11 (2007) 991–1089 (spectral-action Higgs quartic normalization).
   - V. F. R. Jones, Invent. Math. 72 (1983) 1–25; H. N. V. Temperley & E. H. Lieb, Proc. R. Soc. Lond. A 322 (1971) 251–280 (`dim TL_4 = C_4 = 14`).

---

## Dual-Engine `120 / 115 / 85`-dps Witness Summary (at Canonical Proton-Anchored `q_0`)

Verified simultaneously in `120`-dps `python-flint` (`arb`) and `115`-dps `mpmath` (`maxRelDiff = 1.16380593219e-114`, `maxFlintRelRad = 5.18778764331e-119`, `10/10` exact SymPy zero-defect identities, `0` numerical quadrature calls, `0` raw JSON floats):

- **`F1` (`N_v^{tree}` & Fixed Point):**
  - `N_v^{tree}(q_0) = q_0 ([2]_{q_0}/2)[4]_{q_0}[6]_{q_0}[8]_{q_0} = 262.1001638206...`
  - Bar-odd chirality gap `N_v(q_0) - N_v(q_0⁻¹) = 49.3655818357...`
  - Strict fixed-point sign dichotomy at benchmark loop `(H = q_0^2, c = q_0^{-2})`: `α(+1) < 1 / T < α(-1)` verified to `< 1.2 × 10^{-114}`.
- **`F2` (`k = 14` Seesaw Ladder):**
  - Step amplification `1 / w = (q_0^2 - 1)^{-1} = 4.3093704981... > 4`
  - `M_R^{(14)} / M_Z = 7.61717052528 × 10^8` (`M_R^{(14)} ≈ 6.946 × 10^{10} GeV`, cleanly straddling `M_R^{(1110)} ≈ Λ_inst ≈ 10^{10.67} GeV`)
  - Exact rival separation: `M_R(14) / M_R(12) = 18.5707 > 16`, `M_R(14) / M_R(9) = 1485.94 > 1024`, `M_R(16) / M_R(14) = 18.5707 > 16`.
- **`F4` (Plancherel Quartic `72 = 8 [3]_1^2`):**
  - `λ_Pl(q_0) = [3]_{q_0}^2 / 72 = 0.128668715053...` (`+0.003668715...` lift above `λ_0 = 1/8 = 0.125`)
  - `m_H / v = [3]_{q_0} / 6 = 0.507284368088...` (`(m_H/v)^2 = 2 λ_Pl` exact to `< 10^{-114}`).
