/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Generic Gravity, Planck-Hierarchy, Cosmological-Constant & Dark-Energy Pullback

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`;
zero placeholders, zero custom axioms, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`,
zero `Classical`, zero global instances, zero measured numerical literals) Layer-1 pullback
of QOU's gravity, Planck-hierarchy (`F26`/`N28`), vacuum-energy (`N73` + `ker(ε₀)`), and
cosmology (`F27`, dark energy, relic radiation, sphaleron baryogenesis, and asymmetric dark
matter) algebra across arbitrary spacetime dimension `d`, fundamental-strand ranks
`(r_V, r_W)`, generation count `N_gen`, Higgs-multiplet count `n_H`, and deformation
parameter `q`.

## Architectural Summary

1. **Section 1 — Generic `d`-Dimensional Aether Planck Scaling, Einstein Trace-Reversal &
   the `d = 4` Double Dimensional Lock:**
   - Generalized `d`-dimensional cell entropy `S_{cell,d}(q) = (q - 1)^2 qi^(d - 1)` obeying
     `q^(d - 2) * S_{cell,d} = |Q|`, `S_{cell,d} = qi^(d - 3) * ℏ_q^2`, and strict monotone
     suppression `S_{cell,d+1} < S_{cell,d}` for every `1 < q` (`d ≥ 1`).
   - Exact `d`-dimensional Newton–Planck coupling identity `α_{G,d} * M_Pl^(d - 2) = m^(d - 2)`.
   - Exact `d`-dimensional Einstein trace identity `(d - 2) * R = 2 * d * Λ - 2 * κ * T` and
     full trace-reversed tensor identity `(d - 2) * R_μν = κ * ((d - 2) * T_μν - T * g_μν) + 2 * Λ * g_μν`,
     exposing the `d = 2` topological vacuum obstruction (`4 * Λ = 0`) and exact `d = 3, 4, 5`
     vacuum curvature ratios (`R = 6 Λ`, `R = 4 Λ`, `3 R = 10 Λ`).
   - **Double Dimensional Lock (`spacetime_dimension_four_double_lock`):** the intersection of
     non-relativistic dust gravitational deceleration (`d - 3 > 0`, i.e., `d ≥ 4`) and `A_d^*`
     Dirac-hopping convergence (`d + 1 ≤ 5`, i.e., `d ≤ 4`) uniquely locks `d = 4`, which
     simultaneously solves Fefferman's Route-1 conformal Yang–Mills weight condition `d - 4 = 0`.
2. **Section 2 — Generic `(r_V, r_W, N_gen)` Coupled-Strand Baryon-to-Planck Bridge &
   Dimensional-Transmutation RG Hierarchy Scaling:**
   - Exact cleared bridge linking the coupled `(V, W)` Koszul baryon mass law
     `(1 - p)^2 * (m_B + 2 d_cov r_V r_W m_e) = c_vol * N_tet * V_tet * F_Bor * m_e`
     directly to the `d`-dimensional Planck mass `M_{Pl,d}` and gravitational coupling `α_{G,d}`.
   - Exact log-free dimensional-transmutation hierarchy law across arbitrary asymptotically
     free QOU gauge theories sharing UV coupling `α_U`:
     `(22 r_{W,1} - 8 N_{gen,1} - n_{s,1}) * L_1 = (22 r_{W,2} - 8 N_{gen,2} - n_{s,2}) * L_2`,
     yielding exact SM-vs-BSM hierarchy-exponent ratios (`17 L_4gen = 21 L_SM`,
     `11 L_dark3 = 7 L_SM`, `32 L_PS = 21 L_SM`, `11 L_dark7 = 3 L_SM`).
3. **Section 3 — Generic Koszul Supertrace Vacuum Cancellation, `N73` Reeb-Shift EWSB
   Vacuum Energy, & `ker(ε₀)` Colorless-Higgs Obstruction:**
   - Proves for EVERY total strand rank `N = r_V + r_W`:
     `koszulSupertrace N m = 0` for ALL `m < N` (cancelling all polynomial UV zero-point
     moments below rank `N`), while `koszulSupertrace N N = (-1)^N * N!` (at SM `N = 5`:
     `m = 0, 1, 2, 3, 4` vanish identically and `m = 5` equals `-120`).
   - Generalizes `#21774`'s 5D uniform shift Laplacian to arbitrary `(d + 1)` dimensions and
     proves that `N73`'s Reeb-weight-1 tachyonic Higgs shift forces strictly negative EWSB
     vacuum energy `4 * lam * Δρ_EW = -|Q|^2 = -q^(2(d - 2)) * S_{cell,d}^2 < 0`.
   - Pulls back `#21791`'s split cusp-augmentation homomorphism `ε₀ : B_bulk →+ Z_0` to
     additive vacuum energy `ρ`: proves `Λ_phys = κ * (ρ b - ρ (σ (ε₀ b)))`, exact cancellation
     iff `ρ b = ρ (σ (ε₀ b))`, and the **Colorless-Higgs Obstruction**: on colorless sectors
     (`r_W = 0`, `ε₀ = 0`), color-cusp neutrality subtracts zero and CANNOT cancel `Δρ_EW < 0`.
4. **Section 4 — Generic `d`-Dimensional Friedmann Acceleration Threshold, de Sitter Horizon
   Entropy Lock, & Varying-`q(a)` Atomic-Clock No-Go:**
   - Exact `d`-dimensional Friedmann closure `2 * (1 + q_dec) = (d - 1) * Ω_m + d * Ω_r + 2 * Ω_k`,
     flat dust+`Λ` acceleration threshold `q_dec < 0 ↔ (d - 1) * Ω_m < 2`, and barotropic EOS
     threshold `(d - 1) * w < -(d - 3)` (recovering `d = 4` `3 Ω_m < 2`, `w < -1/3` and
     showing `d = 3` dust has zero deceleration).
   - Exact `d`-dimensional de Sitter curvature-horizon lock `2 * Λ_CC * R_dS^2 = (d - 1)(d - 2)`
     and `d = 4` Gibbons–Hawking entropy lock `S_dS * Λ_CC * ℓ_Pl^2 = 3 * π`.
   - Exact `d`-dimensional varying-`q(a)` DESI phantom turnaround (`w_eff = -1 ↔ u_a = 0`) and
     atomic-clock amplification `E_Λ * alpha_dot_over_H = (d - 1) * E_α * (1 + w_eff)`.
5. **Section 5 — Generic `(r_V, r_W, N_gen)` Relativistic Degrees of Freedom `g_*`, Reheating
   `T_ν / T_γ`, Harvey–Turner Sphaleron `B / (B - L)`, & Asymmetric Dark-Matter Relic Lock:**
   - Exact cleared `8 * g_*(r_V, r_W, n_H, N_gen, N_Weyl_gen)` (`854` for SM `106.75`, `896`
     with `ν_R` `112`, `1064` for 4th-gen `133`).
   - Generic `N_dirac`-species reheating `(4 + 7 * N_dirac) * T_nu^3 = 4 * T_gamma^3`
     (recovering `11 * T_nu^3 = 4 * T_gamma^3` at `N_dirac = 1`).
   - Generic Harvey–Turner sphaleron equilibrium `(22 N_gen + 13 n_H) * B = (8 N_gen + 4 n_H) * (B - L)`
     with universal strict bounds `1/4 < B/(B - L) < 4/11` and `B/(B - L) > 1/3 ↔ n_H < 2 N_gen`,
     coupled to the exact asymmetric dark-matter lock `Ω_DM * m_p * η_B = Ω_b * m_DM * η_DM`.
6. **Section 6 — Honest Tier-1 vs Tier-2 Boundary Certificate (`GenericGravityCosmoBoundaryPremise`,
   zero global instances) & Concrete `ℤ` Non-Vacuity Witnesses.**
-/

namespace QOU.Core.GenericGravityPlanckAndCosmologyPullback

/-! ## Section 1: Generic `d`-Dimensional Aether Planck Scaling, Einstein Trace-Reversal & `d = 4` Lock -/

section GenericDimensionGravityRing

variable {R : Type*} [CommRing R]

/-- Bulk quantum-pressure gap `|Q| = (q - 1)^2 * qi` (for `q * qi = 1`). -/
def bulkGapQ (q qi : R) : R := (q - 1) ^ 2 * qi

/-- Reduced aether Planck step `ℏ_q = (q - 1) * qi`. -/
def hbarQ (q qi : R) : R := (q - 1) * qi

/-- Generalized `d`-dimensional aether cell entropy `S_{cell,d}(q) = (q - 1)^2 * qi^(d - 1)`.
At `d = 4`, recovers QOU's `S_cell(q) = (q - 1)^2 * qi^3`. -/
def aetherCellEntropyD (q qi : R) (d : ℕ) : R := (q - 1) ^ 2 * qi ^ (d - 1)

/-- **Theorem 1.1 (Generic `d`-Dimensional Aether Cell-Entropy & Planck-Coupling Identities):**
Over any `[CommRing R]` with `q * qi = 1`:
1. For every `d ≥ 2`, `q^(d - 2) * S_{cell,d}(q) = |Q(q)|` (at `d = 4`: `q^2 * S_cell = |Q|`);
2. For every `d ≥ 3`, `S_{cell,d}(q) = qi^(d - 3) * ℏ_q^2` (at `d = 4`: `S_cell = qi * ℏ_q^2`);
3. For every `d ≥ 1`, `S_{cell,d+1}(q) = qi * S_{cell,d}(q)`;
4. For any `d : ℕ`, `G_d * M_Pl^(d - 2) = 1` and `α_G = G_d * m^(d - 2)` imply
   `α_G * M_Pl^(d - 2) = m^(d - 2)`. -/
theorem generic_d_aether_cell_entropy_and_planck_scaling
    (q qi G_d M_Pl m α_G : R) (d : ℕ)
    (hqi : q * qi = 1)
    (h_gm : G_d * M_Pl ^ (d - 2) = 1)
    (h_ag : α_G = G_d * m ^ (d - 2)) :
    (2 ≤ d → q ^ (d - 2) * aetherCellEntropyD q qi d = bulkGapQ q qi) ∧
    (3 ≤ d → aetherCellEntropyD q qi d = qi ^ (d - 3) * hbarQ q qi ^ 2) ∧
    (1 ≤ d → aetherCellEntropyD q qi (d + 1) = qi * aetherCellEntropyD q qi d) ∧
    α_G * M_Pl ^ (d - 2) = m ^ (d - 2) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hd
    unfold aetherCellEntropyD bulkGapQ
    have hexp : d - 1 = (d - 2) + 1 := by omega
    rw [hexp, pow_succ qi (d - 2)]
    have hpow : q ^ (d - 2) * qi ^ (d - 2) = 1 := by rw [← mul_pow, hqi, one_pow]
    calc
      q ^ (d - 2) * ((q - 1) ^ 2 * (qi ^ (d - 2) * qi))
          = (q ^ (d - 2) * qi ^ (d - 2)) * ((q - 1) ^ 2 * qi) := by ring
      _ = 1 * ((q - 1) ^ 2 * qi) := by rw [hpow]
      _ = (q - 1) ^ 2 * qi := by ring
  · intro hd
    unfold aetherCellEntropyD hbarQ
    have hexp : d - 1 = (d - 3) + 2 := by omega
    rw [hexp, pow_add]
    ring
  · intro hd
    unfold aetherCellEntropyD
    have hexp : d + 1 - 1 = (d - 1) + 1 := by omega
    rw [hexp, pow_succ]
    ring
  · calc
      α_G * M_Pl ^ (d - 2) = (G_d * m ^ (d - 2)) * M_Pl ^ (d - 2) := by rw [h_ag]
      _ = (G_d * M_Pl ^ (d - 2)) * m ^ (d - 2) := by ring
      _ = 1 * m ^ (d - 2) := by rw [h_gm]
      _ = m ^ (d - 2) := by ring

/-- **Theorem 1.2 (Generic `d`-Dimensional Einstein Trace-Reversal & Vacuum Curvature):**
Over any `[CommRing R]`, let `d` be the spacetime dimension, `trG`, `R_curv`, `T`, `Λ`, `κ`
be scalar trace quantities, and `G_uv`, `R_uv`, `g_uv`, `T_uv` be arbitrary tensor components
satisfying:
- `2 * trG = (2 - d) * R_curv` (trace of `G_{μν} = R_{μν} - (1/2) R g_{μν}` in `d` dimensions),
- `trG + d * Λ = κ * T` (trace of `G_{μν} + Λ g_{μν} = κ T_{μν}`),
- `2 * G_uv = 2 * R_uv - R_curv * g_uv`,
- `G_uv + Λ * g_uv = κ * T_uv`.

Then:
1. Exact scalar trace relation: `(d - 2) * R_curv = 2 * d * Λ - 2 * κ * T`;
2. Vacuum (`T = 0`): `(d - 2) * R_curv = 2 * d * Λ` (giving `2 * R_curv = 8 * Λ` at `d = 4`,
   `R_curv = 6 * Λ` at `d = 3`, `3 * R_curv = 10 * Λ` at `d = 5`, and `4 * Λ = 0` at `d = 2`);
3. Exact `d`-dimensional trace-reversed Einstein equation (cleared by `2`):
   `2 * ((d - 2) * R_uv) = 2 * (κ * ((d - 2) * T_uv - T * g_uv) + 2 * Λ * g_uv)`. -/
theorem generic_d_einstein_trace_reversal_and_vacuum_cc
    (d trG R_curv T Λ κ G_uv R_uv g_uv T_uv : R)
    (h_trG : 2 * trG = (2 - d) * R_curv)
    (h_trE : trG + d * Λ = κ * T)
    (h_Guv : 2 * G_uv = 2 * R_uv - R_curv * g_uv)
    (h_Euv : G_uv + Λ * g_uv = κ * T_uv) :
    (d - 2) * R_curv = 2 * d * Λ - 2 * κ * T ∧
    (T = 0 → (d - 2) * R_curv = 2 * d * Λ) ∧
    (d = 2 → T = 0 → 4 * Λ = 0) ∧
    2 * ((d - 2) * R_uv) = 2 * (κ * ((d - 2) * T_uv - T * g_uv) + 2 * Λ * g_uv) := by
  have h_sc : (d - 2) * R_curv = 2 * d * Λ - 2 * κ * T := by
    linear_combination h_trG - 2 * h_trE
  refine ⟨h_sc, ?_, ?_, ?_⟩
  · intro hT
    rw [hT] at h_sc
    linear_combination h_sc
  · intro hd hT
    rw [hd, hT] at h_sc
    linear_combination -h_sc
  · linear_combination -(d - 2) * h_Guv + 2 * (d - 2) * h_Euv + g_uv * h_sc

/-- **Theorem 1.3 (The `d = 4` Double Dimensional Lock):**
For any natural spacetime dimension `d : ℕ`:
1. Fefferman Route-1 horizontal Yang–Mills conformal weight exponent `(d : ℤ) - 4 = 0 ↔ d = 4`;
2. Non-trivial Einstein trace (`2 < d`), positive dust gravitational deceleration (`3 < d`),
   and `A_d^*` Clifford Dirac-hopping convergence (`d + 1 ≤ 5`, matching `δ_f(q_0) ≈ 5.165`)
   intersect uniquely at `d = 4`: `(3 < d ∧ d + 1 ≤ 5) ↔ d = 4`. -/
theorem spacetime_dimension_four_double_lock (d : ℕ) :
    (((d : ℤ) - 4 = 0) ↔ d = 4) ∧
    ((3 < d ∧ d + 1 ≤ 5) ↔ d = 4) ∧
    (d = 4 → 2 < d ∧ 3 < d ∧ d + 1 ≤ 5 ∧ (d : ℤ) - 4 = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · omega
  · omega
  · intro hd
    subst hd
    omega

end GenericDimensionGravityRing

section GenericDimensionGravityOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 1.4 (Strict Monotone Dimensional Suppression of Aether Cell Entropy):**
For every `1 < q` (`q * qi = 1`) and every `d ≥ 1`, adding a spacetime dimension strictly
suppresses per-cell jet-tower entropy by a factor of `qi < 1`:
`0 < S_{cell,d+1}(q) < S_{cell,d}(q)`. -/
theorem aether_cell_entropy_strict_decreasing_in_dim
    (q qi : R) (d : ℕ) (hq : 1 < q) (hqi : q * qi = 1) (hd : 1 ≤ d) :
    0 < aetherCellEntropyD q qi (d + 1) ∧
    aetherCellEntropyD q qi (d + 1) < aetherCellEntropyD q qi d := by
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    rcases lt_trichotomy qi 0 with hlt | heq | hgt
    · have : q * qi < 0 := mul_neg_of_pos_of_neg hq_pos hlt
      linarith
    · rw [heq, mul_zero] at hqi
      linarith
    · exact hgt
  have hqi_lt : qi < 1 := by
    have hmul : q * (1 - qi) = q - 1 := by linear_combination -hqi
    have hpos : 0 < q * (1 - qi) := by linarith
    rcases lt_trichotomy (1 - qi) 0 with hlt | heq | hgt
    · have : q * (1 - qi) < 0 := mul_neg_of_pos_of_neg hq_pos hlt
      linarith
    · rw [heq, mul_zero] at hpos
      linarith
    · linarith
  have hqm1_sq : 0 < (q - 1) ^ 2 := by
    have hqm1 : 0 < q - 1 := by linarith
    nlinarith
  have hpow_pos : 0 < qi ^ (d - 1) := pow_pos hqi_pos (d - 1)
  have hS_pos : 0 < aetherCellEntropyD q qi d := by
    unfold aetherCellEntropyD
    exact mul_pos hqm1_sq hpow_pos
  have hstep : aetherCellEntropyD q qi (d + 1) = qi * aetherCellEntropyD q qi d :=
    (generic_d_aether_cell_entropy_and_planck_scaling q qi 1 1 1 1 d hqi
      (by simp) (by simp)).2.2.1 hd
  refine ⟨?_, ?_⟩
  · rw [hstep]
    exact mul_pos hqi_pos hS_pos
  · rw [hstep]
    have hdiff : aetherCellEntropyD q qi d - qi * aetherCellEntropyD q qi d =
        (1 - qi) * aetherCellEntropyD q qi d := by ring
    have h1m : 0 < 1 - qi := by linarith
    have hpos : 0 < (1 - qi) * aetherCellEntropyD q qi d := mul_pos h1m hS_pos
    linarith

end GenericDimensionGravityOrder

/-! ## Section 2: Generic `(r_V, r_W, N_gen)` Coupled-Strand Baryon-to-Planck & RG Hierarchy -/

section GenericStrandHierarchy

variable {R : Type*} [CommRing R]

/-- Cleared one-loop Yang–Mills beta numerator `6 * b_0 = 22 * r_W - 8 * N_gen - n_s`
for an `SU(r_W)` color sector with `N_gen` full SM-like quark doublets (`4 * N_gen` Weyl
fundamentals per chirality, i.e., `2 * N_gen` Dirac fundamentals) and `n_s` complex
fundamental scalars. -/
def sixBetaZeroColor (r_W N_gen n_s : R) : R :=
  22 * r_W - 8 * N_gen - n_s

/-- **Theorem 2.1 (Generic Coupled-Strand Baryon-to-Planck Cleared Hierarchy Identity):**
Given:
- Coupled `(V, W)` Koszul baryon mass law
  `(1 - p)^2 * (m_B + (2 * d_cov * r_V * r_W) * m_e) = c_vol * (N_tet * V_tet) * F_Bor * m_e`,
- `d`-dimensional Newton–Planck coupling `α_G * M_Pl^(d - 2) = m_B^(d - 2)`,

then over ANY `[CommRing R]`, the `d`-dimensional Planck mass `M_Pl` obeys the exact
division-free identity:
`(1 - p)^(2 * (d - 2)) * α_G * M_Pl^(d - 2) = (c_vol * N_tet * V_tet * F_Bor * m_e - (1 - p)^2 * (2 * d_cov * r_V * r_W) * m_e)^(d - 2)`.
In particular, at `d = 4`:
`(1 - p)^4 * α_G * M_Pl^2 = (c_vol * N_tet * V_tet * F_Bor - (1 - p)^2 * (2 * d_cov * r_V * r_W))^2 * m_e^2`. -/
theorem generic_strand_baryon_to_planck_cleared_bridge
    (p m_B m_e d_cov r_V r_W c_vol N_tet V_tet F_Bor α_G M_Pl : R) (d : ℕ)
    (h_baryon : (1 - p) ^ 2 * (m_B + 2 * d_cov * r_V * r_W * m_e) =
      c_vol * (N_tet * V_tet) * F_Bor * m_e)
    (h_planck : α_G * M_Pl ^ (d - 2) = m_B ^ (d - 2)) :
    (1 - p) ^ (2 * (d - 2)) * α_G * M_Pl ^ (d - 2) =
      (c_vol * (N_tet * V_tet) * F_Bor * m_e -
        (1 - p) ^ 2 * (2 * d_cov * r_V * r_W) * m_e) ^ (d - 2) := by
  have hm : (1 - p) ^ 2 * m_B =
      c_vol * (N_tet * V_tet) * F_Bor * m_e -
        (1 - p) ^ 2 * (2 * d_cov * r_V * r_W) * m_e := by
    linear_combination h_baryon
  calc
    (1 - p) ^ (2 * (d - 2)) * α_G * M_Pl ^ (d - 2)
        = ((1 - p) ^ 2) ^ (d - 2) * (α_G * M_Pl ^ (d - 2)) := by rw [pow_mul]; ring
    _ = ((1 - p) ^ 2) ^ (d - 2) * m_B ^ (d - 2) := by rw [h_planck]
    _ = ((1 - p) ^ 2 * m_B) ^ (d - 2) := by rw [← mul_pow]
    _ = (c_vol * (N_tet * V_tet) * F_Bor * m_e -
          (1 - p) ^ 2 * (2 * d_cov * r_V * r_W) * m_e) ^ (d - 2) := by rw [hm]

/-- **Corollary 2.1a (`d = 4` Cleared Baryon-to-Planck Mass-Squared Bridge):** -/
theorem generic_strand_baryon_to_planck_dim4
    (p m_B m_e d_cov r_V r_W c_vol N_tet V_tet F_Bor α_G M_Pl : R)
    (h_baryon : (1 - p) ^ 2 * (m_B + 2 * d_cov * r_V * r_W * m_e) =
      c_vol * (N_tet * V_tet) * F_Bor * m_e)
    (h_planck : α_G * M_Pl ^ 2 = m_B ^ 2) :
    (1 - p) ^ 4 * α_G * M_Pl ^ 2 =
      (c_vol * (N_tet * V_tet) * F_Bor -
        (1 - p) ^ 2 * (2 * d_cov * r_V * r_W)) ^ 2 * m_e ^ 2 := by
  have h4 := generic_strand_baryon_to_planck_cleared_bridge
    p m_B m_e d_cov r_V r_W c_vol N_tet V_tet F_Bor α_G M_Pl 4 h_baryon h_planck
  have h4' : (1 - p) ^ 4 * α_G * M_Pl ^ 2 =
      (c_vol * (N_tet * V_tet) * F_Bor * m_e -
        (1 - p) ^ 2 * (2 * d_cov * r_V * r_W) * m_e) ^ 2 := by
    simpa using h4
  linear_combination h4'

/-- **Theorem 2.2 (Dimensional-Transmutation Planck-Hierarchy Ratio Across BSM Sectors):**
In any two asymptotically free QOU gauge sectors `(r_1, N_1, s_1)` and `(r_2, N_2, s_2)`
sharing the same UV unification coupling `C_UV = 12 π / α_U`, the logarithmic hierarchy
exponents `L_i = ln(M_Pl / Λ_{conf,i})` satisfy `sixBetaZeroColor r_i N_i s_i * L_i = C_UV`,
hence the exact cross-sector ratio `sixBetaZeroColor r_1 N_1 s_1 * L_1 = sixBetaZeroColor r_2 N_2 s_2 * L_2`.
Exact SM-vs-BSM evaluations:
- SM `(3, 3, 0)` vs 4th-gen `(3, 4, 0)`: `2 * (17 * L_4gen - 21 * L_SM) = 0`;
- SM `(3, 3, 0)` vs pure `SU(3)_dark` `(3, 0, 0)`: `6 * (11 * L_dark3 - 7 * L_SM) = 0`;
- SM `(3, 3, 0)` vs Pati–Salam `SU(4)` `(4, 3, 0)`: `2 * (32 * L_PS - 21 * L_SM) = 0`;
- SM `(3, 3, 0)` vs pure `SU(7)_dark` `(7, 0, 0)`: `14 * (11 * L_dark7 - 3 * L_SM) = 0`. -/
theorem generic_rg_hierarchy_exponent_ratios
    (r1 N1 s1 r2 N2 s2 L1 L2 C_UV : R)
    (h1 : sixBetaZeroColor r1 N1 s1 * L1 = C_UV)
    (h2 : sixBetaZeroColor r2 N2 s2 * L2 = C_UV) :
    sixBetaZeroColor r1 N1 s1 * L1 = sixBetaZeroColor r2 N2 s2 * L2 ∧
    (sixBetaZeroColor (3 : R) 3 0 = 42 ∧
     sixBetaZeroColor (3 : R) 4 0 = 34 ∧
     sixBetaZeroColor (3 : R) 0 0 = 66 ∧
     sixBetaZeroColor (4 : R) 3 0 = 64 ∧
     sixBetaZeroColor (7 : R) 0 0 = 154) := by
  refine ⟨by rw [h1, h2], ?_⟩
  unfold sixBetaZeroColor
  norm_num

end GenericStrandHierarchy

section GenericStrandHierarchyOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 2.3 (Monotonicity of Dimensional-Transmutation Hierarchy Exponent):**
For `0 < C_UV`, `0 < b_2 < b_1`, and `b_1 * L_1 = C_UV = b_2 * L_2`, strictly smaller beta
coefficient strictly stretches the Planck-to-confinement hierarchy exponent: `L_1 < L_2`.
Hence adding a 4th generation (`b_0: 7 → 17/3`) strictly stretches `ln(M_Pl / Λ_QCD)`, while
pure `W_dark` confinement (`b_0: 7 → 11` for `SU(3)_dark` or `77/3` for `SU(7)_dark`)
strictly compresses it (`Λ_dark > Λ_QCD`). -/
theorem rg_hierarchy_exponent_strict_antitone
    (b1 b2 L1 L2 C_UV : R)
    (hC : 0 < C_UV) (hb2 : 0 < b2) (hblt : b2 < b1)
    (h1 : b1 * L1 = C_UV) (h2 : b2 * L2 = C_UV) :
    0 < L1 ∧ L1 < L2 := by
  have hb1 : 0 < b1 := by linarith
  have hL1 : 0 < L1 := by
    rcases lt_trichotomy L1 0 with hlt | heq | hgt
    · have : b1 * L1 < 0 := mul_neg_of_pos_of_neg hb1 hlt
      linarith
    · rw [heq, mul_zero] at h1
      linarith
    · exact hgt
  have hdiff : b2 * (L2 - L1) = (b1 - b2) * L1 := by
    linear_combination h2 - h1
  have hpos : 0 < b2 * (L2 - L1) := by
    rw [hdiff]
    exact mul_pos (by linarith) hL1
  refine ⟨hL1, ?_⟩
  rcases lt_trichotomy (L2 - L1) 0 with hlt | heq | hgt
  · have : b2 * (L2 - L1) < 0 := mul_neg_of_pos_of_neg hb2 hlt
    linarith
  · rw [heq, mul_zero] at hpos
    linarith
  · linarith

end GenericStrandHierarchyOrder

/-! ## Section 3: Generic Koszul Supertrace Cancellation, `N73` EWSB Shift & `ker(ε₀)` Obstruction -/

section KoszulSupertraceAndN73

variable {R : Type*} [CommRing R]

/-- The `m`-th graded Koszul supertrace over the exterior algebra `Λ(W ⊕ V)` of total
fundamental-strand rank `N = r_V + r_W`:
`Str(N, m) = ∑_{k=0}^{N} (-1)^k C(N, k) k^m`. -/
def koszulSupertrace (N m : ℕ) : R :=
  ∑ k ∈ Finset.range (N + 1), (-1 : R) ^ k * (N.choose k : R) * (k : R) ^ m

/-- **Lemma 3.1 (Degree-0 Koszul Supertrace Vanishing):**
For every `N ≥ 1`, `Str(N, 0) = (1 - 1)^N = 0` (exact even–odd mode cancellation). -/
lemma koszul_supertrace_zero_of_pos (N : ℕ) (hN : 0 < N) :
    koszulSupertrace (R := R) N 0 = 0 := by
  unfold koszulSupertrace
  have hbin := add_pow (-1 : R) (1 : R) N
  have hzero : ((-1 : R) + 1) ^ N = 0 := by
    rw [neg_add_cancel]
    exact zero_pow (Nat.ne_of_gt hN)
  rw [hzero] at hbin
  have hsum :
      ∑ k ∈ Finset.range (N + 1), (-1 : R) ^ k * (N.choose k : R) * (k : R) ^ 0 =
        ∑ k ∈ Finset.range (N + 1), (-1 : R) ^ k * (1 : R) ^ (N - k) * (N.choose k : R) := by
    refine Finset.sum_congr rfl fun k _ => ?_
    simp
  rw [hsum, ← hbin]

private lemma succ_mul_choose_succ (N k : ℕ) :
    (k + 1) * (N + 1).choose (k + 1) = (N + 1) * N.choose k := by
  induction N generalizing k with
  | zero =>
      cases k with
      | zero => simp
      | succ k => simp [Nat.choose_eq_zero_of_lt]
  | succ N ih =>
      cases k with
      | zero => simp
      | succ k =>
          have h1 := ih (k + 1)
          have h2 := ih k
          have h3 : (N + 1).choose (k + 1) = N.choose k + N.choose (k + 1) :=
            Nat.choose_succ_succ N k
          rw [Nat.choose_succ_succ (N + 1) (k + 1)]
          calc
            (k + 1 + 1) * ((N + 1).choose (k + 1) + (N + 1).choose (k + 1 + 1))
                = (k + 1) * (N + 1).choose (k + 1) + (N + 1).choose (k + 1) +
                    (k + 1 + 1) * (N + 1).choose (k + 1 + 1) := by ring
            _ = (N + 1) * N.choose k + (N + 1).choose (k + 1) +
                    (N + 1) * N.choose (k + 1) := by rw [h2, h1]
            _ = (N + 1) * (N.choose k + N.choose (k + 1)) + (N + 1).choose (k + 1) := by ring
            _ = (N + 1) * (N + 1).choose (k + 1) + (N + 1).choose (k + 1) := by rw [← h3]
            _ = (N + 1 + 1) * (N + 1).choose (k + 1) := by ring

/-- **Lemma 3.2 (Exact Step Recurrence for Higher-Moment Koszul Supertraces):**
For all `N m : ℕ`:
`Str(N + 1, m + 1) = -(N + 1) * ∑_{r=0}^{m} C(m, r) * Str(N, r)`. -/
lemma koszul_supertrace_succ_succ (N m : ℕ) :
    koszulSupertrace (R := R) (N + 1) (m + 1) =
      -((N + 1 : R) * ∑ r ∈ Finset.range (m + 1), (m.choose r : R) * koszulSupertrace (R := R) N r) := by
  unfold koszulSupertrace
  rw [Finset.sum_range_succ']
  have h0 : (-1 : R) ^ 0 * ((N + 1).choose 0 : R) * ((0 : ℕ) : R) ^ (m + 1) = 0 := by simp
  rw [h0, add_zero]
  have hstep :
      ∑ k ∈ Finset.range (N + 1),
        (-1 : R) ^ (k + 1) * ((N + 1).choose (k + 1) : R) * ((k + 1 : ℕ) : R) ^ (m + 1) =
      -((N + 1 : R) * ∑ k ∈ Finset.range (N + 1),
        (-1 : R) ^ k * (N.choose k : R) * ((k : R) + 1) ^ m) := by
    rw [Finset.mul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    have hch : (k + 1) * (N + 1).choose (k + 1) = (N + 1) * N.choose k :=
      succ_mul_choose_succ N k
    have hchR : ((k + 1 : ℕ) : R) * ((N + 1).choose (k + 1) : R) =
        ((N + 1 : ℕ) : R) * (N.choose k : R) := by
      simpa [Nat.cast_mul] using congrArg (Nat.cast (R := R)) hch
    rw [pow_succ (-1 : R) k, pow_succ ((k + 1 : ℕ) : R) m]
    have hcast : ((k + 1 : ℕ) : R) = (k : R) + 1 := by push_cast; ring
    have hcastN : ((N + 1 : ℕ) : R) = (N : R) + 1 := by push_cast; ring
    calc
      (-1 : R) ^ k * -1 * ((N + 1).choose (k + 1) : R) *
          (((k + 1 : ℕ) : R) ^ m * ((k + 1 : ℕ) : R))
          = -((-1 : R) ^ k * (((k + 1 : ℕ) : R) * ((N + 1).choose (k + 1) : R)) *
              ((k + 1 : ℕ) : R) ^ m) := by ring
      _ = -((-1 : R) ^ k * (((N + 1 : ℕ) : R) * (N.choose k : R)) *
              ((k + 1 : ℕ) : R) ^ m) := by rw [hchR]
      _ = -(((N : R) + 1) * ((-1 : R) ^ k * (N.choose k : R) * ((k : R) + 1) ^ m)) := by
            rw [hcast, hcastN]; ring
  rw [hstep]
  congr 2
  have hexp :
      ∑ k ∈ Finset.range (N + 1), (-1 : R) ^ k * (N.choose k : R) * ((k : R) + 1) ^ m =
      ∑ k ∈ Finset.range (N + 1), ∑ r ∈ Finset.range (m + 1),
        (m.choose r : R) * ((-1 : R) ^ k * (N.choose k : R) * (k : R) ^ r) := by
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [add_pow (k : R) (1 : R) m, Finset.mul_sum]
    refine Finset.sum_congr rfl fun r _ => ?_
    simp [mul_comm, mul_left_comm, mul_assoc]
  rw [hexp, Finset.sum_comm]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [← Finset.mul_sum]

/-- **Theorem 3.1 (Universal Exterior-Algebra Koszul Supertrace Cancellation):**
Over ANY `[CommRing R]` and ANY total fundamental-strand rank `N = r_V + r_W`:
1. Every polynomial zero-point moment strictly below rank `N` vanishes identically:
   `m < N → koszulSupertrace N m = 0`;
2. The first non-vanishing supertrace occurs at `m = N` and equals `(-1)^N * N!`. -/
theorem koszul_supertrace_vanishes_below_rank_and_top_value :
    (∀ (N m : ℕ), m < N → koszulSupertrace (R := R) N m = 0) ∧
    (∀ (N : ℕ), koszulSupertrace (R := R) N N = (-1 : R) ^ N * (Nat.factorial N : R)) := by
  have hvan : ∀ (N m : ℕ), m < N → koszulSupertrace (R := R) N m = 0 := by
    intro N
    induction N with
    | zero =>
        intro m hm
        omega
    | succ N ih =>
        intro m hm
        cases m with
        | zero =>
            exact koszul_supertrace_zero_of_pos (N + 1) (Nat.succ_pos N)
        | succ m =>
            rw [koszul_supertrace_succ_succ]
            have hsum0 :
                ∑ r ∈ Finset.range (m + 1),
                  (m.choose r : R) * koszulSupertrace (R := R) N r = 0 := by
              refine Finset.sum_eq_zero fun r hr => ?_
              have hrm : r < N := by
                have := Finset.mem_range.mp hr
                omega
              rw [ih r hrm, mul_zero]
            rw [hsum0, mul_zero, neg_zero]
  have htop : ∀ (N : ℕ), koszulSupertrace (R := R) N N = (-1 : R) ^ N * (Nat.factorial N : R) := by
    intro N
    induction N with
    | zero =>
        unfold koszulSupertrace
        simp
    | succ N ih =>
        rw [koszul_supertrace_succ_succ, Finset.sum_range_succ]
        have hlower :
            ∑ r ∈ Finset.range N, (N.choose r : R) * koszulSupertrace (R := R) N r = 0 := by
          refine Finset.sum_eq_zero fun r hr => ?_
          rw [hvan N r (Finset.mem_range.mp hr), mul_zero]
        rw [hlower, zero_add, Nat.choose_self, Nat.cast_one, one_mul, ih]
        rw [pow_succ (-1 : R) N, Nat.factorial_succ]
        push_cast
        ring
  exact ⟨hvan, htop⟩

/-- **Corollary 3.1a (SM `N = r_V + r_W = 5` Koszul Supertrace Vanishing Table):**
On `Λ(W ⊕ V)` with `r_V = 2, r_W = 3` (`N = 5`), all five moments `m = 0, 1, 2, 3, 4` vanish
identically, and `m = 5` equals `-120`. -/
theorem sm_five_strand_koszul_supertraces :
    koszulSupertrace (R := R) 5 0 = 0 ∧
    koszulSupertrace (R := R) 5 1 = 0 ∧
    koszulSupertrace (R := R) 5 2 = 0 ∧
    koszulSupertrace (R := R) 5 3 = 0 ∧
    koszulSupertrace (R := R) 5 4 = 0 ∧
    koszulSupertrace (R := R) 5 5 = -120 := by
  have ⟨hvan, htop⟩ := koszul_supertrace_vanishes_below_rank_and_top_value (R := R)
  refine ⟨hvan 5 0 (by omega), hvan 5 1 (by omega), hvan 5 2 (by omega),
    hvan 5 3 (by omega), hvan 5 4 (by omega), ?_⟩
  rw [htop 5]
  norm_num [Nat.factorial]

/-- Universal symmetric discrete shift Laplacian `L(t, u) = 2 - (t + u)`. -/
def shiftLaplacian (t u : R) : R := 2 - (t + u)

/-- **Theorem 3.2 (Generic `(d + 1)`-Dimensional Uniform Shift Laplacian & `N73` EWSB Vacuum Shift):**
Pulls back `#21774`'s 5D uniform shift Laplacian to ANY spacetime dimension `d : ℕ`:
1. Combining `d` unitary spacetime shifts (`t_i + u_i = 2 c_i`, `c_i^2 + s_i^2 = 1`) with one
   hyperbolic Reeb shift `(q^n, qi^n)` (`q * qi = 1`) under ONE uniform operator yields
   `∑_{i=0}^{d-1} L(t_i, u_i) + L(q^n, qi^n) = ∑_{i=0}^{d-1} ((1 - c_i)^2 + s_i^2) - (q^n - 1)^2 * qi^n`;
2. At unit Reeb weight `n = 1` (`μ_H^2 = |Q|`) and Mexican-hat EWSB minimum `2 * lam * v_sq = |Q|`,
   the electroweak vacuum-energy shift `Δρ_EW = -|Q| * v_sq + lam * v_sq^2` obeys
   `4 * lam * Δρ_EW = -|Q|^2`, and for `d ≥ 2`:
   `4 * lam * Δρ_EW = -(q^(2 * (d - 2)) * S_{cell,d}(q)^2)`. -/
theorem generic_d_plus_1_shift_laplacian_and_n73_ewsb_vacuum_shift
    (d : ℕ) (t u c s : Fin d → R) (q qi lam v_sq Δρ_EW : R) (n : ℕ)
    (hsum : ∀ i, t i + u i = 2 * c i)
    (hcirc : ∀ i, c i ^ 2 + s i ^ 2 = 1)
    (hqi : q * qi = 1)
    (hvev : 2 * lam * v_sq = bulkGapQ q qi)
    (hpot : Δρ_EW = -bulkGapQ q qi * v_sq + lam * v_sq ^ 2) :
    (∑ i : Fin d, shiftLaplacian (t i) (u i)) + shiftLaplacian (q ^ n) (qi ^ n) =
      (∑ i : Fin d, ((1 - c i) ^ 2 + s i ^ 2)) - (q ^ n - 1) ^ 2 * qi ^ n ∧
    4 * lam * Δρ_EW = -(bulkGapQ q qi) ^ 2 ∧
    (2 ≤ d → 4 * lam * Δρ_EW = -(q ^ (2 * (d - 2)) * aetherCellEntropyD q qi d ^ 2)) := by
  have hspat :
      ∑ i : Fin d, shiftLaplacian (t i) (u i) = ∑ i : Fin d, ((1 - c i) ^ 2 + s i ^ 2) := by
    refine Finset.sum_congr rfl fun i _ => ?_
    unfold shiftLaplacian
    linear_combination -(hsum i) - (hcirc i)
  have hreeb : shiftLaplacian (q ^ n) (qi ^ n) = -((q ^ n - 1) ^ 2 * qi ^ n) := by
    unfold shiftLaplacian
    have hpow : q ^ n * qi ^ n = 1 := by rw [← mul_pow, hqi, one_pow]
    linear_combination (q ^ n - 2) * hpow
  have hewsb : 4 * lam * Δρ_EW = -(bulkGapQ q qi) ^ 2 := by
    linear_combination 4 * lam * hpot + (2 * lam * v_sq - bulkGapQ q qi) * hvev
  refine ⟨by rw [hspat, hreeb]; ring, hewsb, ?_⟩
  intro hd
  have hS := (generic_d_aether_cell_entropy_and_planck_scaling q qi 1 1 1 1 d hqi
    (by simp) (by simp)).1 hd
  rw [hewsb, ← hS, mul_pow, ← pow_mul]
  ring_nf

/-- **Theorem 3.3 (Cusp-Neutrality `ker(ε₀)` Vacuum-Energy Subtraction & Colorless-Higgs Obstruction):**
Pulls back `#21791`'s split cusp-augmentation homomorphism `ε₀ : B_bulk →+ Z_0` (`ε₀ ∘ σ = id`)
to an additive vacuum-energy functional `ρ : B_bulk →+ R` and gravitational coupling `κ : R`:
1. Every bulk vacuum state decomposes canonically as `b = p_phys + σ (ε₀ b)` with `p_phys ∈ ker(ε₀)`;
2. The cusp-neutral physical cosmological constant `Λ_phys = κ * ρ p_phys` obeys
   `Λ_phys = κ * (ρ b - ρ (σ (ε₀ b)))`;
3. **Colorless-Sector Obstruction (`r_W = 0`):** Whenever `ε₀ = 0` (colourless sectors such as
   the `N73` Higgs doublet `(0, 1)`), `σ (ε₀ b) = 0`, so `p_phys = b` and
   `Λ_phys = κ * ρ b` — color-cusp neutrality subtracts zero on the Higgs sector. -/
theorem cusp_neutrality_vacuum_energy_and_colorless_higgs_obstruction
    {B_bulk Z_0 : Type*} [AddCommGroup B_bulk] [AddCommGroup Z_0]
    (ε₀ : B_bulk →+ Z_0) (σ : Z_0 →+ B_bulk) (hsplit : ∀ z, ε₀ (σ z) = z)
    (ρ : B_bulk →+ R) (κ : R) (b : B_bulk) :
    let p_phys := b - σ (ε₀ b)
    ε₀ p_phys = 0 ∧
    b = p_phys + σ (ε₀ b) ∧
    κ * ρ p_phys = κ * (ρ b - ρ (σ (ε₀ b))) ∧
    (ε₀ b = 0 → p_phys = b ∧ κ * ρ p_phys = κ * ρ b) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [map_sub, hsplit, sub_self]
  · simp
  · rw [map_sub]
  · intro hz
    rw [hz, map_zero, sub_zero]
    exact ⟨rfl, rfl⟩

end KoszulSupertraceAndN73

section KoszulAndN73Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 3.4 (Strict Non-Cancellation of `N73` EWSB Vacuum Energy on Colorless Higgs Sector):**
For every `1 < q` (`q * qi = 1`), `0 < lam`, and `0 < κ`:
1. `Δρ_EW < 0` strictly (tachyonic EWSB shifts vacuum energy strictly downward);
2. On a colorless sector (`ε₀ b = 0`) with `ρ b = Δρ_EW`, the physical vacuum-energy
   contribution `Λ_phys = κ * ρ(b - σ(ε₀ b)) = κ * Δρ_EW` is strictly negative (`Λ_phys ≠ 0`). -/
theorem n73_ewsb_vacuum_energy_strict_neg_and_unsubtracted
    {B_bulk Z_0 : Type*} [AddCommGroup B_bulk] [AddCommGroup Z_0]
    (ε₀ : B_bulk →+ Z_0) (σ : Z_0 →+ B_bulk) (hsplit : ∀ z, ε₀ (σ z) = z)
    (ρ : B_bulk →+ R) (q qi lam v_sq Δρ_EW κ : R) (b : B_bulk)
    (hq : 1 < q) (hqi : q * qi = 1) (hlam : 0 < lam) (hκ : 0 < κ)
    (hvev : 2 * lam * v_sq = bulkGapQ q qi)
    (hpot : Δρ_EW = -bulkGapQ q qi * v_sq + lam * v_sq ^ 2)
    (hcolorless : ε₀ b = 0) (hrho : ρ b = Δρ_EW) :
    Δρ_EW < 0 ∧ κ * ρ (b - σ (ε₀ b)) < 0 := by
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    rcases lt_trichotomy qi 0 with hlt | heq | hgt
    · have : q * qi < 0 := mul_neg_of_pos_of_neg hq_pos hlt
      linarith
    · rw [heq, mul_zero] at hqi
      linarith
    · exact hgt
  have hQ_pos : 0 < bulkGapQ q qi := by
    unfold bulkGapQ
    have hqm1 : 0 < q - 1 := by linarith
    exact mul_pos (by nlinarith) hqi_pos
  have h4 : 4 * lam * Δρ_EW = -(bulkGapQ q qi) ^ 2 := by
    linear_combination 4 * lam * hpot + (2 * lam * v_sq - bulkGapQ q qi) * hvev
  have hneg : 4 * lam * Δρ_EW < 0 := by
    rw [h4]
    nlinarith
  have hΔ_neg : Δρ_EW < 0 := by
    have h4lam : 0 < 4 * lam := by linarith
    rcases lt_trichotomy Δρ_EW 0 with hlt | heq | hgt
    · exact hlt
    · rw [heq, mul_zero] at hneg
      linarith
    · have : 0 < 4 * lam * Δρ_EW := mul_pos h4lam hgt
      linarith
  have hobs := (cusp_neutrality_vacuum_energy_and_colorless_higgs_obstruction
    ε₀ σ hsplit ρ κ b).2.2.2 hcolorless
  refine ⟨hΔ_neg, ?_⟩
  rw [hobs.2, hrho]
  exact mul_neg_of_pos_of_neg hκ hΔ_neg

end KoszulAndN73Order

/-! ## Section 4: Generic `d`-Dimensional Friedmann Cosmology, de Sitter Lock & Varying-`q(a)` No-Go -/

section GenericDimensionCosmology

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4.1 (Generic `d`-Dimensional Friedmann Closure, Acceleration Threshold & EOS Lock):**
In arbitrary spacetime dimension `d` (`n = d - 1` spatial dimensions):
1. Closure `Ω_m + Ω_r + Ω_Λ + Ω_k = 1` and deceleration
   `2 * q_dec = (d - 3) * Ω_m + (d - 2) * Ω_r - 2 * Ω_Λ` imply
   `2 * (1 + q_dec) = (d - 1) * Ω_m + d * Ω_r + 2 * Ω_k`;
2. In flat dust + `Λ` (`Ω_r = Ω_k = 0`), `2 * q_dec = (d - 1) * Ω_m - 2`, so cosmic
   acceleration `q_dec < 0 ↔ (d - 1) * Ω_m < 2` (`d = 3 ↦ Ω_m < 1`, `d = 4 ↦ 3 Ω_m < 2`,
   `d = 5 ↦ 2 Ω_m < 1`);
3. For a single barotropic fluid `2 * q_bar = (d - 3) + (d - 1) * w`, acceleration
   `q_bar < 0 ↔ (d - 1) * w < -(d - 3)` (`d = 3 ↦ w < 0`, `d = 4 ↦ 3 w < -1`, `d = 5 ↦ 2 w < -1`);
4. In `d = 3` (2+1D gravity), dust (`w = 0`) has ZERO gravitational deceleration (`q_bar = 0`). -/
theorem generic_d_friedmann_deceleration_and_acceleration_threshold
    (d Ω_m Ω_r Ω_Λ Ω_k q_dec w q_bar : R)
    (h_close : Ω_m + Ω_r + Ω_Λ + Ω_k = 1)
    (h_qdec : 2 * q_dec = (d - 3) * Ω_m + (d - 2) * Ω_r - 2 * Ω_Λ)
    (h_bar : 2 * q_bar = (d - 3) + (d - 1) * w) :
    2 * (1 + q_dec) = (d - 1) * Ω_m + d * Ω_r + 2 * Ω_k ∧
    (Ω_r = 0 → Ω_k = 0 → (2 * q_dec = (d - 1) * Ω_m - 2 ∧ (q_dec < 0 ↔ (d - 1) * Ω_m < 2))) ∧
    (q_bar < 0 ↔ (d - 1) * w < -(d - 3)) ∧
    (d = 3 → w = 0 → q_bar = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination -2 * h_close + h_qdec
  · intro hr hk
    have hflat : 2 * q_dec = (d - 1) * Ω_m - 2 := by
      linear_combination -2 * h_close + h_qdec + d * hr + 2 * hk
    refine ⟨hflat, ?_⟩
    constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · intro hd hw
    rw [hd, hw] at h_bar
    linarith

/-- **Theorem 4.2 (Generic `d`-Dimensional de Sitter Horizon Lock & `d = 4` Gibbons–Hawking Entropy):**
1. From the `d`-dimensional de Sitter Friedmann relation `2 * Λ_CC = (d - 1) * (d - 2) * H_dS^2`
   and horizon radius `H_dS * R_dS = 1`, proves `2 * Λ_CC * R_dS^2 = (d - 1) * (d - 2)`;
2. At `d = 4`, `Λ_CC * R_dS^2 = 3`, and with Gibbons–Hawking entropy `S_dS * ℓ_Pl^2 = π_val * R_dS^2`,
   proves the dimensionless holographic lock `S_dS * Λ_CC * ℓ_Pl^2 = 3 * π_val`. -/
theorem generic_d_desitter_horizon_and_entropy_lock
    (d Λ_CC H_dS R_dS S_dS ℓ_Pl π_val : R)
    (h_dS : 2 * Λ_CC = (d - 1) * (d - 2) * H_dS ^ 2)
    (h_HR : H_dS * R_dS = 1)
    (h_GH : S_dS * ℓ_Pl ^ 2 = π_val * R_dS ^ 2) :
    2 * Λ_CC * R_dS ^ 2 = (d - 1) * (d - 2) ∧
    (d = 4 → Λ_CC * R_dS ^ 2 = 3 ∧ S_dS * Λ_CC * ℓ_Pl ^ 2 = 3 * π_val) := by
  have h1 : 2 * Λ_CC * R_dS ^ 2 = (d - 1) * (d - 2) := by
    calc
      2 * Λ_CC * R_dS ^ 2 = (d - 1) * (d - 2) * (H_dS * R_dS) ^ 2 := by
        linear_combination R_dS ^ 2 * h_dS
      _ = (d - 1) * (d - 2) * 1 ^ 2 := by rw [h_HR]
      _ = (d - 1) * (d - 2) := by ring
  refine ⟨h1, ?_⟩
  intro hd
  have h3 : Λ_CC * R_dS ^ 2 = 3 := by
    rw [hd] at h1
    linarith
  refine ⟨h3, ?_⟩
  calc
    S_dS * Λ_CC * ℓ_Pl ^ 2 = Λ_CC * (S_dS * ℓ_Pl ^ 2) := by ring
    _ = Λ_CC * (π_val * R_dS ^ 2) := by rw [h_GH]
    _ = π_val * (Λ_CC * R_dS ^ 2) := by ring
    _ = 3 * π_val := by rw [h3]; ring

/-- **Theorem 4.3 (Generic `d`-Dimensional Varying-`q(a)` Turnaround & Atomic-Clock No-Go):**
Pulls back `F27N28EpochFreeJwstDesiBbnBridge`'s `d = 4` varying-`q(a)` dark-energy theorem
to arbitrary spacetime dimension `d > 1`:
From `(d - 1) * (1 + w_eff) = -E_Λ * u_a` and `alpha_dot_over_H = -E_α * u_a`:
1. Exact DESI phantom-crossing turnaround (`E_Λ ≠ 0`, `1 < d`): `w_eff = -1 ↔ u_a = 0`;
2. Exact `d`-dimensional atomic-clock amplification:
   `E_Λ * alpha_dot_over_H = (d - 1) * E_α * (1 + w_eff)` (recovering `3 * E_α * (1 + w_eff)` at `d = 4`). -/
theorem generic_d_varying_q_turnaround_and_clock_nogo
    (d w_eff E_Λ E_α u_a alpha_dot_over_H : R)
    (hd : 1 < d) (hE : E_Λ ≠ 0)
    (h_eos : (d - 1) * (1 + w_eff) = -E_Λ * u_a)
    (h_clk : alpha_dot_over_H = -E_α * u_a) :
    (w_eff = -1 ↔ u_a = 0) ∧
    E_Λ * alpha_dot_over_H = (d - 1) * E_α * (1 + w_eff) := by
  refine ⟨?_, ?_⟩
  · constructor
    · intro hw
      rw [hw] at h_eos
      have h0 : E_Λ * u_a = 0 := by linarith
      exact (mul_eq_zero.mp h0).resolve_left hE
    · intro hu
      rw [hu, mul_zero] at h_eos
      have hd0 : d - 1 ≠ 0 := ne_of_gt (by linarith)
      have h1w : 1 + w_eff = 0 := (mul_eq_zero.mp h_eos).resolve_left hd0
      linarith
  · linear_combination E_Λ * h_clk - E_α * h_eos

end GenericDimensionCosmology

/-! ## Section 5: Generic `(r_V, r_W, N_gen)` Relativistic `g_*`, Reheating, Sphaleron & ADM Lock -/

section GenericRelicAndBaryogenesis

variable {R : Type*} [CommRing R]

/-- Cleared `8 * g_*` high-temperature relativistic degrees of freedom for an
`SU(r_W) × SU(r_V) × U(1)` QOU gauge theory with `n_H` complex `r_V`-plet Higgs scalars
and `N_gen` generations each containing `N_Weyl_gen` Weyl fermions:
- Bosons: `2 * ((r_W^2 - 1) + (r_V^2 - 1) + 1) + 2 * r_V * n_H = 2 * (r_W^2 + r_V^2 - 1 + r_V * n_H)`;
- Fermions (weighted by `7/8`): `2 * N_gen * N_Weyl_gen`. -/
def eightRelativisticGStar (r_V r_W n_H N_gen N_Weyl_gen : R) : R :=
  16 * (r_W ^ 2 + r_V ^ 2 - 1 + r_V * n_H) + 14 * N_gen * N_Weyl_gen

/-- **Theorem 5.1 (Generic `(r_V, r_W, N_gen)` Relativistic `g_*` Evaluations):**
Exact evaluations of `8 * g_*`:
- SM (`r_V = 2, r_W = 3, n_H = 1, N_gen = 3, N_Weyl_gen = 15`): `854` (`g_* = 106.75`);
- SM + right-handed neutrinos (`N_Weyl_gen = 16`): `896` (`g_* = 112`);
- 4th generation (`N_gen = 4, N_Weyl_gen = 15`): `1064` (`g_* = 133`);
- 2HDM (`n_H = 2`): `886` (`g_* = 110.75`);
- Pati–Salam-rank `SU(4) × SU(2) × U(1)` (`r_V = 2, r_W = 4, n_H = 1, N_gen = 3, N_Weyl_gen = 16`):
  `1008` (`g_* = 126`). -/
theorem generic_relativistic_gstar_specializations :
    eightRelativisticGStar (2 : R) 3 1 3 15 = 854 ∧
    eightRelativisticGStar (2 : R) 3 1 3 16 = 896 ∧
    eightRelativisticGStar (2 : R) 3 1 4 15 = 1064 ∧
    eightRelativisticGStar (2 : R) 3 2 3 15 = 886 ∧
    eightRelativisticGStar (2 : R) 4 1 3 16 = 1008 := by
  unfold eightRelativisticGStar
  norm_num

/-- **Theorem 5.2 (Generic Harvey–Turner Sphaleron Conversion & Asymmetric Dark-Matter Lock):**
1. From `(22 * N_gen + 13 * n_H) * B = (8 * N_gen + 4 * n_H) * BL`, exact specializations:
   - SM `(N_gen = 3, n_H = 1)`: `79 * B = 28 * BL`;
   - 2HDM `(N_gen = 3, n_H = 2)`: `4 * (23 * B - 8 * BL) = 0`;
   - 4th generation `(N_gen = 4, n_H = 1)`: `101 * B = 36 * BL`;
2. Coupled with the asymmetric dark-matter abundance relation
   `Ω_DM * m_p * η_B = Ω_b * m_DM * η_DM` and sphaleron lock
   `(22 * N_gen + 13 * n_H) * η_B = (8 * N_gen + 4 * n_H) * η_BL`, proves the exact
   cleared leptogenesis-to-ADM relation:
   `Ω_DM * m_p * (8 * N_gen + 4 * n_H) * η_BL = Ω_b * m_DM * (22 * N_gen + 13 * n_H) * η_DM`. -/
theorem generic_sphaleron_conversion_and_adm_lock
    (N_gen n_H B BL Ω_DM Ω_b m_p m_DM η_B η_BL η_DM : R)
    (h_sph : (22 * N_gen + 13 * n_H) * B = (8 * N_gen + 4 * n_H) * BL)
    (h_eta : (22 * N_gen + 13 * n_H) * η_B = (8 * N_gen + 4 * n_H) * η_BL)
    (h_adm : Ω_DM * m_p * η_B = Ω_b * m_DM * η_DM) :
    (N_gen = 3 → n_H = 1 → 79 * B = 28 * BL) ∧
    (N_gen = 3 → n_H = 2 → 92 * B = 32 * BL) ∧
    (N_gen = 4 → n_H = 1 → 101 * B = 36 * BL) ∧
    Ω_DM * m_p * (8 * N_gen + 4 * n_H) * η_BL =
      Ω_b * m_DM * (22 * N_gen + 13 * n_H) * η_DM := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hN hn; rw [hN, hn] at h_sph; linear_combination h_sph
  · intro hN hn; rw [hN, hn] at h_sph; linear_combination h_sph
  · intro hN hn; rw [hN, hn] at h_sph; linear_combination h_sph
  · linear_combination -(Ω_DM * m_p) * h_eta + (22 * N_gen + 13 * n_H) * h_adm

end GenericRelicAndBaryogenesis

section GenericRelicAndBaryogenesisOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 5.3 (Generic `N_dirac`-Species Reheating & Universal Sphaleron Window `1/4 < B/(B-L) < 4/11`):**
1. For any `N_dirac ≥ 1` annihilating Dirac fermion species below neutrino decoupling,
   `(4 + 7 * N_dirac) * T_nu^3 = 4 * T_gamma^3` with `0 < T_nu` and `0 < T_gamma` implies
   `T_nu < T_gamma` strictly (at `N_dirac = 1`: `11 * T_nu^3 = 4 * T_gamma^3`);
2. For any `1 ≤ N_gen`, `1 ≤ n_H`, and `0 < BL`, the Harvey–Turner sphaleron ratio
   `(22 * N_gen + 13 * n_H) * B = (8 * N_gen + 4 * n_H) * BL` is strictly locked inside
   `(1/4, 4/11)`: `BL < 4 * B` and `11 * B < 4 * BL`; moreover `BL < 3 * B ↔ n_H < 2 * N_gen`. -/
theorem generic_reheating_and_universal_sphaleron_window
    (N_dirac T_nu T_gamma N_gen n_H B BL : R)
    (hNd : 1 ≤ N_dirac) (hTnu : 0 < T_nu) (hTg : 0 < T_gamma)
    (h_reh : (4 + 7 * N_dirac) * T_nu ^ 3 = 4 * T_gamma ^ 3)
    (hNg : 1 ≤ N_gen) (hnH : 1 ≤ n_H) (hBL : 0 < BL)
    (h_sph : (22 * N_gen + 13 * n_H) * B = (8 * N_gen + 4 * n_H) * BL) :
    T_nu < T_gamma ∧
    BL < 4 * B ∧
    11 * B < 4 * BL ∧
    (BL < 3 * B ↔ n_H < 2 * N_gen) := by
  have hTlt : T_nu < T_gamma := by
    have hcube : T_nu ^ 3 < T_gamma ^ 3 := by
      have hpos : 0 < T_nu ^ 3 := pow_pos hTnu 3
      have hdiff : 4 * (T_gamma ^ 3 - T_nu ^ 3) = 7 * N_dirac * T_nu ^ 3 := by
        linear_combination -h_reh
      have h7 : 0 < 7 * N_dirac * T_nu ^ 3 := mul_pos (by linarith) hpos
      linarith
    rcases lt_trichotomy T_nu T_gamma with hlt | heq | hgt
    · exact hlt
    · rw [heq] at hcube
      exact absurd hcube (lt_irrefl _)
    · have hge : T_gamma ^ 3 < T_nu ^ 3 := by
        have hfac : T_nu ^ 3 - T_gamma ^ 3 =
            (T_nu - T_gamma) * (T_nu ^ 2 + T_nu * T_gamma + T_gamma ^ 2) := by ring
        have hq : 0 < T_nu ^ 2 + T_nu * T_gamma + T_gamma ^ 2 := by nlinarith
        have hpos : 0 < (T_nu - T_gamma) * (T_nu ^ 2 + T_nu * T_gamma + T_gamma ^ 2) :=
          mul_pos (by linarith) hq
        linarith
      linarith
  have hD : 0 < 22 * N_gen + 13 * n_H := by linarith
  have hlow : BL < 4 * B := by
    have hmul : (22 * N_gen + 13 * n_H) * (4 * B - BL) = (10 * N_gen + 3 * n_H) * BL := by
      linear_combination 4 * h_sph
    have hpos : 0 < (22 * N_gen + 13 * n_H) * (4 * B - BL) := by
      rw [hmul]
      exact mul_pos (by linarith) hBL
    rcases lt_trichotomy (4 * B - BL) 0 with hlt | heq | hgt
    · have : (22 * N_gen + 13 * n_H) * (4 * B - BL) < 0 := mul_neg_of_pos_of_neg hD hlt
      linarith
    · rw [heq, mul_zero] at hpos
      linarith
    · linarith
  have hhigh : 11 * B < 4 * BL := by
    have hmul : (22 * N_gen + 13 * n_H) * (4 * BL - 11 * B) = (8 * n_H) * BL := by
      linear_combination -11 * h_sph
    have hpos : 0 < (22 * N_gen + 13 * n_H) * (4 * BL - 11 * B) := by
      rw [hmul]
      exact mul_pos (by linarith) hBL
    rcases lt_trichotomy (4 * BL - 11 * B) 0 with hlt | heq | hgt
    · have : (22 * N_gen + 13 * n_H) * (4 * BL - 11 * B) < 0 := mul_neg_of_pos_of_neg hD hlt
      linarith
    · rw [heq, mul_zero] at hpos
      linarith
    · linarith
  have hthird : BL < 3 * B ↔ n_H < 2 * N_gen := by
    have hmul : (22 * N_gen + 13 * n_H) * (3 * B - BL) = (2 * N_gen - n_H) * BL := by
      linear_combination 3 * h_sph
    constructor
    · intro hlt
      have hpos : 0 < (2 * N_gen - n_H) * BL := by
        rw [← hmul]
        exact mul_pos hD (by linarith)
      rcases lt_trichotomy (2 * N_gen - n_H) 0 with hn | hz | hp
      · have : (2 * N_gen - n_H) * BL < 0 := mul_neg_of_neg_of_pos hn hBL
        linarith
      · rw [hz, zero_mul] at hpos
        linarith
      · linarith
    · intro hn
      have hpos : 0 < (22 * N_gen + 13 * n_H) * (3 * B - BL) := by
        rw [hmul]
        exact mul_pos (by linarith) hBL
      rcases lt_trichotomy (3 * B - BL) 0 with hlt | hz | hp
      · have : (22 * N_gen + 13 * n_H) * (3 * B - BL) < 0 := mul_neg_of_pos_of_neg hD hlt
        linarith
      · rw [hz, mul_zero] at hpos
        linarith
      · linarith
  exact ⟨hTlt, hlow, hhigh, hthird⟩

end GenericRelicAndBaryogenesisOrder

/-! ## Section 6: Honest Tier-1 vs Tier-2 Boundary Certificate & Concrete `ℤ` Witnesses -/

/-- **Honest `§3b-cond` Gravity & Cosmology Open-Frontier Boundary Certificate (zero global instances):**
Explicitly separates proved Layer-1 algebraic scaling laws from genuinely open physical inputs:
1. `F26` (`G_N` / `M_Pl` 38-decade hierarchy): `G_d * M_Pl^(d - 2) = 1` with `α_G` externally fixed;
2. `Λ_CC` / `ρ_Λ` (122-decade CC residual): physical cosmological constant after EWSB/QCD vacuum shifts;
3. `F27` cosmic-clock boundary `(T_CMB0, H_0, Ω_m, Ω_Λ)` at the observer's epoch `a(t_0) = 1`;
4. `η_B` / `η_DM` primordial asymmetry amplitudes feeding into the exact sphaleron & ADM locks. -/
structure GenericGravityCosmoBoundaryPremise (R : Type*) [CommRing R] where
  d_dim : ℕ
  G_d : R
  M_Pl : R
  Λ_CC : R
  T_CMB0 : R
  H_0 : R
  Ω_m : R
  Ω_Λ : R
  η_BL : R
  η_DM : R
  planck_norm : G_d * M_Pl ^ (d_dim - 2) = 1
  flat_closure : Ω_m + Ω_Λ = 1

/-- **Concrete `ℤ` Non-Vacuity Witness 1:** `GenericGravityCosmoBoundaryPremise ℤ` is inhabited
(confirming full consistency with zero hidden contradictions). -/
theorem generic_gravity_cosmo_boundary_nonvacuous_int :
    Nonempty (GenericGravityCosmoBoundaryPremise ℤ) :=
  ⟨{
    d_dim := 4
    G_d := 1
    M_Pl := 1
    Λ_CC := 0
    T_CMB0 := 1
    H_0 := 1
    Ω_m := 0
    Ω_Λ := 1
    η_BL := 79
    η_DM := 28
    planck_norm := by norm_num
    flat_closure := by norm_num
  }⟩

/-- **Concrete `ℤ` Non-Vacuity Witness 2:** Instantiates the `d = 4` double lock, SM `N = 5`
Koszul supertraces, SM `8 * g_* = 854`, and SM `79 * 28 = 28 * 79` sphaleron window over `ℤ`. -/
theorem generic_gravity_cosmo_sm_specialization_int :
    ((3 < (4 : ℕ) ∧ 4 + 1 ≤ 5) ∧ ((4 : ℤ) - 4 = 0)) ∧
    koszulSupertrace (R := ℤ) 5 0 = 0 ∧
    koszulSupertrace (R := ℤ) 5 4 = 0 ∧
    koszulSupertrace (R := ℤ) 5 5 = -120 ∧
    eightRelativisticGStar (2 : ℤ) 3 1 3 15 = 854 ∧
    ((79 : ℤ) < 4 * 28 ∧ 11 * (28 : ℤ) < 4 * 79 ∧ (79 : ℤ) < 3 * 28) := by
  have h5 := sm_five_strand_koszul_supertraces (R := ℤ)
  have hg := generic_relativistic_gstar_specializations (R := ℤ)
  refine ⟨by omega, h5.1, h5.2.2.2.2.1, h5.2.2.2.2.2, hg.1, by norm_num⟩

/-! ## Section 7: Unconditional Bundled Monograph Package (`thm:generic-gravity-planck-and-koszul-supertrace-pullback`) -/

/-- **Unconditional Bundled Stage-`T2` Package for `thm:generic-gravity-planck-and-koszul-supertrace-pullback`:**
Combines all six commutative-ring, additive-group, and strict-ordered-ring pillars:
1. `d`-dimensional aether cell-entropy identities, Newton-Planck scaling, Einstein trace-reversal,
   and the `d = 4` double dimensional lock;
2. Strict dimensional suppression of aether cell entropy (`0 < S_{cell,d+1} < S_{cell,d}`);
3. Coupled-strand baryon-to-Planck cleared hierarchy identity and dimensional-transmutation RG
   hierarchy ratios + strict antitone stretching;
4. Universal exterior-algebra Koszul supertrace vanishing below rank `N` (`Str(N, N) = (-1)^N N!`),
   `(d + 1)`-dimensional shift-Laplacian electroweak vacuum shift `4 * lam * Δρ_EW = -|Q|²`, and
   split cusp-neutrality colorless-Higgs non-cancellation;
5. `d`-dimensional Friedmann deceleration/acceleration threshold, de Sitter horizon lock, and
   varying-`q(a)` turnaround / atomic-clock amplification;
6. Universal `N_dirac`-species reheating inequality, Harvey-Turner sphaleron window `1/4 < B/(B-L) < 4/11`,
   and cleared leptogenesis-to-asymmetric-dark-matter lock. -/
theorem generic_gravity_planck_and_koszul_supertrace_package :
    (∀ {R : Type*} [CommRing R]
      (q qi G_d M_Pl m α_G d_R trG R_curv T Λ κ G_uv R_uv g_uv T_uv : R) (d : ℕ),
      q * qi = 1 →
      G_d * M_Pl ^ (d - 2) = 1 →
      α_G = G_d * m ^ (d - 2) →
      2 * trG = (2 - d_R) * R_curv →
      trG + d_R * Λ = κ * T →
      2 * G_uv = 2 * R_uv - R_curv * g_uv →
      G_uv + Λ * g_uv = κ * T_uv →
      ((2 ≤ d → q ^ (d - 2) * aetherCellEntropyD q qi d = bulkGapQ q qi) ∧
        (3 ≤ d → aetherCellEntropyD q qi d = qi ^ (d - 3) * hbarQ q qi ^ 2) ∧
        (1 ≤ d → aetherCellEntropyD q qi (d + 1) = qi * aetherCellEntropyD q qi d) ∧
        α_G * M_Pl ^ (d - 2) = m ^ (d - 2)) ∧
      ((d_R - 2) * R_curv = 2 * d_R * Λ - 2 * κ * T ∧
        2 * ((d_R - 2) * R_uv) = 2 * (κ * ((d_R - 2) * T_uv - T * g_uv) + 2 * Λ * g_uv)) ∧
      ((((d : ℤ) - 4 = 0) ↔ d = 4) ∧ ((3 < d ∧ d + 1 ≤ 5) ↔ d = 4))) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
      (q qi : R) (d : ℕ),
      1 < q → q * qi = 1 → 1 ≤ d →
      (0 < aetherCellEntropyD q qi (d + 1) ∧
        aetherCellEntropyD q qi (d + 1) < aetherCellEntropyD q qi d)) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
      (p m_B m_e d_cov r_V r_W c_vol N_tet V_tet F_Bor α_G M_Pl
        r1 N1 s1 r2 N2 s2 L1 L2 C_UV b1 b2 Lb1 Lb2 : R) (d : ℕ),
      (1 - p) ^ 2 * (m_B + 2 * d_cov * r_V * r_W * m_e) =
        c_vol * (N_tet * V_tet) * F_Bor * m_e →
      α_G * M_Pl ^ (d - 2) = m_B ^ (d - 2) →
      sixBetaZeroColor r1 N1 s1 * L1 = C_UV →
      sixBetaZeroColor r2 N2 s2 * L2 = C_UV →
      0 < C_UV → 0 < b2 → b2 < b1 →
      b1 * Lb1 = C_UV → b2 * Lb2 = C_UV →
      ((1 - p) ^ (2 * (d - 2)) * α_G * M_Pl ^ (d - 2) =
        (c_vol * (N_tet * V_tet) * F_Bor * m_e -
          (1 - p) ^ 2 * (2 * d_cov * r_V * r_W) * m_e) ^ (d - 2)) ∧
      (sixBetaZeroColor r1 N1 s1 * L1 = sixBetaZeroColor r2 N2 s2 * L2) ∧
      (0 < Lb1 ∧ Lb1 < Lb2)) ∧
    (∀ {R B_bulk Z_0 : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
      [AddCommGroup B_bulk] [AddCommGroup Z_0]
      (ε₀ : B_bulk →+ Z_0) (σ : Z_0 →+ B_bulk) (ρ : B_bulk →+ R)
      (q qi lam v_sq Δρ_EW κ : R) (b : B_bulk),
      (∀ z, ε₀ (σ z) = z) →
      1 < q → q * qi = 1 → 0 < lam → 0 < κ →
      2 * lam * v_sq = bulkGapQ q qi →
      Δρ_EW = -bulkGapQ q qi * v_sq + lam * v_sq ^ 2 →
      ε₀ b = 0 → ρ b = Δρ_EW →
      ((∀ (N m : ℕ), m < N → koszulSupertrace (R := R) N m = 0) ∧
        (∀ (N : ℕ), koszulSupertrace (R := R) N N = (-1 : R) ^ N * (Nat.factorial N : R))) ∧
      (4 * lam * Δρ_EW = -(bulkGapQ q qi) ^ 2 ∧
        κ * ρ (b - σ (ε₀ b)) = κ * (ρ b - ρ (σ (ε₀ b))) ∧
        Δρ_EW < 0 ∧ κ * ρ (b - σ (ε₀ b)) < 0)) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
      (d Ω_m Ω_r Ω_Λ Ω_k q_dec w q_bar Λ_CC H_dS R_dS S_dS ℓ_Pl π_val
        w_eff E_Λ E_α u_a alpha_dot_over_H : R),
      Ω_m + Ω_r + Ω_Λ + Ω_k = 1 →
      2 * q_dec = (d - 3) * Ω_m + (d - 2) * Ω_r - 2 * Ω_Λ →
      2 * q_bar = (d - 3) + (d - 1) * w →
      2 * Λ_CC = (d - 1) * (d - 2) * H_dS ^ 2 →
      H_dS * R_dS = 1 →
      S_dS * ℓ_Pl ^ 2 = π_val * R_dS ^ 2 →
      1 < d → E_Λ ≠ 0 →
      (d - 1) * (1 + w_eff) = -E_Λ * u_a →
      alpha_dot_over_H = -E_α * u_a →
      (2 * (1 + q_dec) = (d - 1) * Ω_m + d * Ω_r + 2 * Ω_k ∧
        (q_bar < 0 ↔ (d - 1) * w < -(d - 3))) ∧
      (2 * Λ_CC * R_dS ^ 2 = (d - 1) * (d - 2) ∧
        (d = 4 → Λ_CC * R_dS ^ 2 = 3 ∧ S_dS * Λ_CC * ℓ_Pl ^ 2 = 3 * π_val)) ∧
      ((w_eff = -1 ↔ u_a = 0) ∧
        E_Λ * alpha_dot_over_H = (d - 1) * E_α * (1 + w_eff))) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
      (N_dirac T_nu T_gamma N_gen n_H B BL Ω_DM Ω_b m_p m_DM η_B η_BL η_DM : R),
      1 ≤ N_dirac → 0 < T_nu → 0 < T_gamma →
      (4 + 7 * N_dirac) * T_nu ^ 3 = 4 * T_gamma ^ 3 →
      1 ≤ N_gen → 1 ≤ n_H → 0 < BL →
      (22 * N_gen + 13 * n_H) * B = (8 * N_gen + 4 * n_H) * BL →
      (22 * N_gen + 13 * n_H) * η_B = (8 * N_gen + 4 * n_H) * η_BL →
      Ω_DM * m_p * η_B = Ω_b * m_DM * η_DM →
      (T_nu < T_gamma ∧ BL < 4 * B ∧ 11 * B < 4 * BL ∧
        (BL < 3 * B ↔ n_H < 2 * N_gen)) ∧
      ((N_gen = 3 → n_H = 1 → 79 * B = 28 * BL) ∧
        Ω_DM * m_p * (8 * N_gen + 4 * n_H) * η_BL =
          Ω_b * m_DM * (22 * N_gen + 13 * n_H) * η_DM)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro R _ q qi G_d M_Pl m α_G d_R trG R_curv T Λ κ G_uv R_uv g_uv T_uv d hqi hgm hag htrG htrE hGuv hEuv
    have hcell := generic_d_aether_cell_entropy_and_planck_scaling q qi G_d M_Pl m α_G d hqi hgm hag
    have hein := generic_d_einstein_trace_reversal_and_vacuum_cc d_R trG R_curv T Λ κ G_uv R_uv g_uv T_uv htrG htrE hGuv hEuv
    have hlock := spacetime_dimension_four_double_lock d
    exact ⟨hcell, ⟨hein.1, hein.2.2.2⟩, ⟨hlock.1, hlock.2.1⟩⟩
  · intro R _ _ _ q qi d hq hqi hd
    exact aether_cell_entropy_strict_decreasing_in_dim q qi d hq hqi hd
  · intro R _ _ _ p m_B m_e d_cov r_V r_W c_vol N_tet V_tet F_Bor α_G M_Pl r1 N1 s1 r2 N2 s2 L1 L2 C_UV b1 b2 Lb1 Lb2 d hb hp h1 h2 hC hb2 hblt hbL1 hbL2
    exact ⟨generic_strand_baryon_to_planck_cleared_bridge p m_B m_e d_cov r_V r_W c_vol N_tet V_tet F_Bor α_G M_Pl d hb hp,
      (generic_rg_hierarchy_exponent_ratios r1 N1 s1 r2 N2 s2 L1 L2 C_UV h1 h2).1,
      rg_hierarchy_exponent_strict_antitone b1 b2 Lb1 Lb2 C_UV hC hb2 hblt hbL1 hbL2⟩
  · intro R B_bulk Z_0 _ _ _ _ _ ε₀ σ ρ q qi lam v_sq Δρ_EW κ b hsplit hq hqi hlam hκ hvev hpot hcol hrho
    have hstr := koszul_supertrace_vanishes_below_rank_and_top_value (R := R)
    have h4 : 4 * lam * Δρ_EW = -(bulkGapQ q qi) ^ 2 := by
      linear_combination 4 * lam * hpot + (2 * lam * v_sq - bulkGapQ q qi) * hvev
    have hcusp := cusp_neutrality_vacuum_energy_and_colorless_higgs_obstruction ε₀ σ hsplit ρ κ b
    have hneg := n73_ewsb_vacuum_energy_strict_neg_and_unsubtracted ε₀ σ hsplit ρ q qi lam v_sq Δρ_EW κ b hq hqi hlam hκ hvev hpot hcol hrho
    exact ⟨hstr, ⟨h4, hcusp.2.2.1, hneg.1, hneg.2⟩⟩
  · intro R _ _ _ d Ω_m Ω_r Ω_Λ Ω_k q_dec w q_bar Λ_CC H_dS R_dS S_dS ℓ_Pl π_val w_eff E_Λ E_α u_a adH hc hq hb hdS hHR hGH hd1 hE heos hclk
    have hfr := generic_d_friedmann_deceleration_and_acceleration_threshold d Ω_m Ω_r Ω_Λ Ω_k q_dec w q_bar hc hq hb
    have hds := generic_d_desitter_horizon_and_entropy_lock d Λ_CC H_dS R_dS S_dS ℓ_Pl π_val hdS hHR hGH
    have hvq := generic_d_varying_q_turnaround_and_clock_nogo d w_eff E_Λ E_α u_a adH hd1 hE heos hclk
    exact ⟨⟨hfr.1, hfr.2.2.1⟩, hds, hvq⟩
  · intro R _ _ _ N_dirac T_nu T_gamma N_gen n_H B BL Ω_DM Ω_b m_p m_DM η_B η_BL η_DM hNd hTnu hTg hreh hNg hnH hBL hsph heta hadm
    have hrw := generic_reheating_and_universal_sphaleron_window N_dirac T_nu T_gamma N_gen n_H B BL hNd hTnu hTg hreh hNg hnH hBL hsph
    have hsp := generic_sphaleron_conversion_and_adm_lock N_gen n_H B BL Ω_DM Ω_b m_p m_DM η_B η_BL η_DM hsph heta hadm
    exact ⟨hrw, ⟨hsp.1, hsp.2.2.2⟩⟩

end QOU.Core.GenericGravityPlanckAndCosmologyPullback
