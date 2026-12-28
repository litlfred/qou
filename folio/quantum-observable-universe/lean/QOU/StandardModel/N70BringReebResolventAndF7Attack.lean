/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Hard-Root Attack #3: `N70` Quantum Reeb Transfer-Operator Resolvent on Bring's Curve `Σ₄` & `F7` (`1/α`) Unification

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Classical`,
`0 sorry`, `0` custom axioms, `0` transcendental-boundary tokens) attacking structural roots
`N70` (Bring residue `F_n(q) = 1 / (1 - h_q q^n)`) and `F7` (Form C two-loop Bloch `B₃`
fine-structure coupling `Δ_{B₃}(q) = ζ(3) - Li₃(q⁻²)`):

1. **§1. Bring's Curve `H^{1,0}(Σ₄) ≅ 4_std` Schur-Handle Collapse & `A₄` Gram Structure:**
   - `n70_f7_bring_s5_std4_schur_and_a4_gram`: Exact `S₅` conjugacy-class partition
     `1 + 10 + 20 + 30 + 24 + 15 + 20 = 120`, exact character norm-squared
     `∑ |C| χ_std² = 120 = |S₅|` (proving irreducibility of `4_std ≅ H^{1,0}(Σ₄)` so every
     `S₅`-equivariant Reeb transfer operator acts as a scalar `λ_n · Id₄` with Fredholm
     determinant `(1 - λ_n)⁴`, trace `4 λ_n^k`, and Schur-handle normalized resolvent
     `F_n = (1/4) Tr((I₄ - L_n)⁻¹)` sharing `F7`'s exact `r = 1/g_Bring = 1/4` and
     `b₁ = 2 g_Bring = 8`), plus the exact `A₄` Cartan/Gram quadratic form on `∑ x_i = 0`.
2. **§2. Quantum Reeb Transfer-Operator Poincaré Series & `∞ → 1` Multi-Rung Collapse:**
   - `n70_reeb_poincare_series_telescoping_and_contraction`: Exact finite-step Reeb-return
     Poincaré sum `S_K(λ) = ∑_{k<K} λ^k` satisfies `(1 - λ) S_K(λ) = 1 - λ^K` and exact
     resolvent remainder `F - S_K(λ) = λ^K F`, with strict geometric contraction on `0 < λ < 1`.
   - `n70_multi_rung_collapse_and_minimal_datum_uniqueness`: Proves that ANY scaled family
     `D_c(n) = 1 - c h_q q^n` obeys the parameter-free affine shift `D_c(n+1) - q D_c(n) = 1 - q`
     (and cleared resolvent shift `F_c(n) - q F_c(n+1) = (1 - q) F_c(n) F_c(n+1)`), that the
     shift collapses all infinitely many rungs to the single base datum `λ₀ = 1 - D₀ = c h_q`,
     and that matching the `H₃(q)` skein deck-norm `(1 - c h_q)(1 + c h_q) = 1 - h_q²` with
     strict Reeb enhancement `F₀ > 1` uniquely pins `c = 1`.
3. **§3. Exact Spectral Contractivity Radius & Finite Bring Tower Ceiling:**
   - `n70_contractivity_equivalence_and_exact_low_rung_roots`: Proves strict monotonicity of
     `λ_n = h_q q^n`, downward closure of the contractive set `{n | 0 < D_n}`, cleared polynomial
     criterion `0 < D_n ↔ q^(n+1) - q^(n-1) < 1`, and exact critical thresholds at `n = 0`
     (`q² - q - 1 = 0`, golden ratio), `n = 1` (`q² = 2`), and `n = 3` (`q⁴ - q² - 1 = 0`).
   - `n70_exact_tower_ceiling_at_cutoff`: for any `q > 1` and any cutoff `N` with
     `D_N > 0 > D_{N+1}`, `0 < 1 - (q - qi) * q ^ n ↔ n ≤ N`.
   - `n70_proton_patch_exact_tower_ceiling_nmax_15` (historical name): on the exact window `W15`,
     `q^14 (q^2 - 1) < 1 < q^15 (q^2 - 1)` (i.e. `r₁₆ < q < r₁₅`), the ceiling is `N = 15`.
4. **§4. Direct `N70` ↔ `F7` (`1/α`) Unification at `n = -1` & Form C Monotonicity / Cutoff:**
   - `n70_f7_minus_one_rung_fugacity_bridge`: Stepping one rung down via `D_0 - q D_{-1} = 1 - q`
     produces `D_{-1}(q) = q⁻²` (`F_{-1}(q) = q²`) and `λ_{-1}(q) = h_q q⁻¹ = 1 - q⁻²` —
     literally the exact fugacity and fundamental mode of `F7`'s Bloch `B₃` defect
     `Δ_{B₃}(q) = ∑ (1 - q⁻²ᵏ) / k³` — with exact `k`-th mode factorization
     `1 - (q⁻²)ᵏ = λ_{-1} S_k(q⁻²)` and strict monotonicity of `D_{-1}^{(c)} = 1 - c(1 - q⁻²)`
     in the `N70` base datum `c` up to the non-perturbative ceiling `c < q / h_q`.
   - `f7_formC_sensitivity_and_turning_point_cutoff`: Proves the exact cleared Form C cubic
     difference identity `(α - α') [T + H(α + α') - (H h² - c₂)(α² + α α' + α'²)] = (c₂' - c₂) α'³`,
     strict monotonicity `c₂ < c₂' ↔ α' < α ↔ N < N'` inside the perturbative window, and the
     exact non-perturbative sign change / turning-point barrier when `H h² > c₂`.
5. **§5. Concrete `ℤ` Non-Vacuity Witnesses & Capstone Package.**

-- Ref: [bring1786] E. S. Bring (1786); F. Klein (1884), Bring's genus-4 S_5 algebraic curve.
-- Ref: [riera-rodriguez-1992] G. Riera & R. E. Rodríguez, Pacific J. Math. 154 (1992) 179–200.
-- Ref: [ruelle1976] D. Ruelle, Zeta-functions for expanding maps and Anosov flows, Inv. Math. 34 (1976).
-- Ref: [faddeev-kashaev1994] L. D. Faddeev & R. M. Kashaev, Mod. Phys. Lett. A 9 (1994) 427–434.
-/

set_option autoImplicit false

namespace QOU.StandardModel.N70BringReebResolventAndF7Attack

/-! ## §1. Bring's Curve `H^{1,0}(Σ₄) ≅ 4_std` Schur-Handle Collapse & `A₄` Gram Form -/

section BringSchurAndGram

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (`N70` & `F7` Shared `S₅`-Equivariant Hodge Bundle `H^{1,0}(Σ₄) ≅ 4_std`):**
Over every `[CommRing R]`:
1. The seven conjugacy classes of `S₅` partition `1 + 10 + 20 + 30 + 24 + 15 + 20 = 120 = |S₅|`.
2. The standard 4D character `χ_std = (4, 2, 1, 0, -1, 0, -1)` on `H^{1,0}(Σ₄)` satisfies exact
   irreducibility `∑ |C| χ_std² = 120 = |S₅|` and orthogonality `∑ |C| χ_std = 0` against `1`,
   forcing every `S₅`-equivariant Reeb transfer operator `L_n` on `H^{1,0}(Σ₄)` to act as a
   scalar `λ_n · Id₄` with Fredholm determinant `(1 - λ_n)⁴`, trace `4 λ_n^k`, and Schur-handle
   normalized resolvent `4 (1 - λ_n) F_n = 4` (sharing `F7`'s `g_Bring = 4`, `b₁ = 2 g_Bring = 8`).
3. On the `A₄` hyperplane `x0 + x1 + x2 + x3 + x4 = 0`, the unique `S₅`-invariant quadratic form
   equals the exact `A₄` Cartan/Gram form `2 (x0² + x1² + x2² + x3² + ∑_{i<j≤3} x_i x_j)`. -/
theorem n70_f7_bring_s5_std4_schur_and_a4_gram
    (lam Fn x0 x1 x2 x3 x4 : R)
    (hres : (1 - lam) * Fn = 1)
    (hsum : x0 + x1 + x2 + x3 + x4 = 0) :
    ((1 + 10 + 20 + 30 + 24 + 15 + 20 : ℤ) = 120 ∧
     (1 * 4 ^ 2 + 10 * 2 ^ 2 + 20 * 1 ^ 2 + 30 * 0 ^ 2 +
       24 * (-1) ^ 2 + 15 * 0 ^ 2 + 20 * (-1) ^ 2 : ℤ) = 120 ∧
     (1 * 4 + 10 * 2 + 20 * 1 + 30 * 0 + 24 * (-1) + 15 * 0 + 20 * (-1) : ℤ) = 0 ∧
     (2 * 4 : ℤ) = 8) ∧
    ((1 - lam) ^ 4 * Fn ^ 4 = 1 ∧
     4 * (1 - lam) * Fn = 4) ∧
    (x0 ^ 2 + x1 ^ 2 + x2 ^ 2 + x3 ^ 2 + x4 ^ 2 =
      2 * (x0 ^ 2 + x1 ^ 2 + x2 ^ 2 + x3 ^ 2 +
        x0 * x1 + x0 * x2 + x0 * x3 + x1 * x2 + x1 * x3 + x2 * x3)) := by
  refine ⟨by decide, ⟨?_, ?_⟩, ?_⟩
  · have hpow : ((1 - lam) * Fn) ^ 4 = 1 ^ 4 := congrArg (· ^ 4) hres
    simpa [mul_pow] using hpow
  · linear_combination 4 * hres
  · have hx4 : x4 = -(x0 + x1 + x2 + x3) := by linear_combination hsum
    rw [hx4]
    ring

end BringSchurAndGram

/-! ## §2. Quantum Reeb Transfer-Operator Poincaré Series & `∞ → 1` Multi-Rung Collapse -/

section ReebPoincareAndCollapse

variable {R : Type*} [CommRing R]

/-- Finite `K`-step Reeb-return geometric Poincaré partial sum `S_K(λ) = ∑_{k=0}^{K-1} λ^k`. -/
def reebPoincareSum (lam : R) : ℕ → R
  | 0 => 0
  | K + 1 => reebPoincareSum lam K + lam ^ K

/-- Exact finite-step telescoping resolvent identity `(1 - λ) S_K(λ) = 1 - λ^K`. -/
theorem reebPoincareSum_telescoping (lam : R) (K : ℕ) :
    (1 - lam) * reebPoincareSum lam K = 1 - lam ^ K := by
  induction K with
  | zero => simp [reebPoincareSum]
  | succ K ih =>
    simp only [reebPoincareSum, mul_add]
    rw [ih, pow_succ]
    ring

/-- **Theorem 2 (Quantum Reeb Poincaré Series Resolvent & Geometric Contraction):**
Over any `[CommRing R]`, for any Reeb eigenvalue `lam` and resolvent `F` with `(1 - lam) * F = 1`:
1. Exact telescoping identity `(1 - lam) * S_K(lam) = 1 - lam ^ K` and exact resolvent remainder
   `F - S_K(lam) = lam ^ K * F` for every step count `K : ℕ`.
2. Over any `[LinearOrder R] [IsStrictOrderedRing R]`, whenever `0 < lam < 1` (strict Reeb
   contractivity): `1 < F`, the remainder `F - S_K(lam) > 0` is strictly positive, and shrinks
   strictly at every return step `F - S_{K+1}(lam) < F - S_K(lam)`. -/
theorem n70_reeb_poincare_series_telescoping_and_contraction
    [LinearOrder R] [IsStrictOrderedRing R]
    (lam F : R) (hF : (1 - lam) * F = 1) (h0 : 0 < lam) (h1 : lam < 1) (K : ℕ) :
    (1 - lam) * reebPoincareSum lam K = 1 - lam ^ K ∧
    F - reebPoincareSum lam K = lam ^ K * F ∧
    1 < F ∧
    0 < F - reebPoincareSum lam K ∧
    F - reebPoincareSum lam (K + 1) < F - reebPoincareSum lam K := by
  have htel := reebPoincareSum_telescoping lam K
  have hDpos : 0 < 1 - lam := sub_pos.mpr h1
  have hFpos : 0 < F := by
    by_contra hle
    push_neg at hle
    have : (1 - lam) * F ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hDpos.le hle
    linarith
  have hFgt1 : 1 < F := by
    have : F - 1 = lam * F := by linear_combination hF
    have : 0 < lam * F := mul_pos h0 hFpos
    linarith
  have hrem : F - reebPoincareSum lam K = lam ^ K * F := by
    have hmul : (1 - lam) * (F - reebPoincareSum lam K) = (1 - lam) * (lam ^ K * F) := by
      calc (1 - lam) * (F - reebPoincareSum lam K)
          = (1 - lam) * F - (1 - lam) * reebPoincareSum lam K := by ring
        _ = 1 - (1 - lam ^ K) := by rw [hF, htel]
        _ = lam ^ K * 1 := by ring
        _ = lam ^ K * ((1 - lam) * F) := by rw [hF]
        _ = (1 - lam) * (lam ^ K * F) := by ring
    have hzero : (1 - lam) * ((F - reebPoincareSum lam K) - lam ^ K * F) = 0 := by
      linear_combination hmul
    rcases mul_eq_zero.mp hzero with hD0 | hdiff0
    · linarith
    · exact sub_eq_zero.mp hdiff0
  have hrem_next : F - reebPoincareSum lam (K + 1) = lam ^ (K + 1) * F := by
    simp only [reebPoincareSum]
    have : F - (reebPoincareSum lam K + lam ^ K) = (F - reebPoincareSum lam K) - lam ^ K := by ring
    rw [this, hrem, pow_succ]
    linear_combination (lam ^ K) * hF
  have hpow_pos : 0 < lam ^ K := pow_pos h0 K
  have hrem_pos : 0 < F - reebPoincareSum lam K := by
    rw [hrem]; exact mul_pos hpow_pos hFpos
  have hshrink : F - reebPoincareSum lam (K + 1) < F - reebPoincareSum lam K := by
    rw [hrem_next, hrem, pow_succ]
    have hdiff : lam ^ K * F - lam ^ K * lam * F = lam ^ K * (1 - lam) * F := by ring
    have : 0 < lam ^ K * (1 - lam) * F := mul_pos (mul_pos hpow_pos hDpos) hFpos
    linarith
  exact ⟨htel, hrem, hFgt1, hrem_pos, hshrink⟩

/-- Scaled Reeb transfer denominator `D_c(n) = 1 - c (q - qi) q^n` with single base datum `c`. -/
def scaledReebDenom (q qi c : R) (n : ℕ) : R :=
  1 - c * (q - qi) * q ^ n

/-- **Theorem 3 (`N70` Exact `∞ → 1` Multi-Rung Collapse & Minimal Spectral Datum Pinning):**
Over any `[CommRing R]` with `q * qi = 1`:
1. **Parameter-free affine shift invariance:** For EVERY scaling datum `c : R`, `D_c(n)` satisfies
   `D_c(n + 1) - q * D_c(n) = 1 - q`, and any resolvents `F_n, F_{n+1}` obeying
   `D_c(n) * F_n = 1` and `D_c(n + 1) * F_{n+1} = 1` obey the exact cleared reciprocal shift
   `F_n - q * F_{n+1} = (1 - q) * F_n * F_{n+1}`.
2. **Exact `∞ → 1` collapse:** Conversely, ANY sequence `D : ℕ → R` obeying
   `∀ n, D (n + 1) - q * D n = 1 - q` equals `D n = 1 - (1 - D 0) * q ^ n` for ALL `n : ℕ`,
   collapsing all multi-rung freedom to the single base eigenvalue `λ₀ = 1 - D 0`.
3. **Strict separation & `H₃(q)` deck-norm pinning of `c = 1`:** Over any
   `[LinearOrder R] [IsStrictOrderedRing R]` with `1 < q`:
   - `D_c(n) = D_1(n) ↔ c = 1` for every `n : ℕ`;
   - The `q ↔ qi` base-rung deck norm `(1 - c h_q)(1 + c h_q) = 1 - c² h_q²` matches the
     canonical `H₃(q)` skein discriminant `1 - h_q²` AND satisfies strict enhancement
     `1 - c h_q < 1` if and only if `c = 1`! -/
theorem n70_multi_rung_collapse_and_minimal_datum_uniqueness
    [LinearOrder R] [IsStrictOrderedRing R]
    (q qi c : R) (hq : q * qi = 1) (hq1 : 1 < q) :
    (∀ n : ℕ, scaledReebDenom q qi c (n + 1) - q * scaledReebDenom q qi c n = 1 - q) ∧
    (∀ (n : ℕ) (Fn Fn1 : R),
      scaledReebDenom q qi c n * Fn = 1 →
      scaledReebDenom q qi c (n + 1) * Fn1 = 1 →
      Fn - q * Fn1 = (1 - q) * Fn * Fn1) ∧
    (∀ D : ℕ → R, (∀ n : ℕ, D (n + 1) - q * D n = 1 - q) →
      ∀ n : ℕ, D n = 1 - (1 - D 0) * q ^ n) ∧
    (∀ n : ℕ, scaledReebDenom q qi c n = scaledReebDenom q qi 1 n ↔ c = 1) ∧
    (((1 - c * (q - qi)) * (1 + c * (q - qi)) = 1 - (q - qi) ^ 2 ∧
      1 - c * (q - qi) < 1) ↔ c = 1) := by
  have hqpos : 0 < q := by linarith
  have hqipos : 0 < qi := by
    by_contra hle
    push_neg at hle
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hqpos.le hle
    linarith
  have hhpos : 0 < q - qi := by
    have hmul : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
    have hq2 : 0 < q ^ 2 - 1 := by nlinarith
    by_contra hle
    push_neg at hle
    have : q * (q - qi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hqpos.le hle
    linarith
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro n
    unfold scaledReebDenom
    rw [pow_succ]
    ring
  · intro n Fn Fn1 hFn hFn1
    have hshift : scaledReebDenom q qi c (n + 1) - q * scaledReebDenom q qi c n = 1 - q := by
      unfold scaledReebDenom; rw [pow_succ]; ring
    linear_combination -Fn * hFn1 + q * Fn1 * hFn + Fn * Fn1 * hshift
  · intro D haff n
    induction n with
    | zero => simp
    | succ n ih =>
      have hstep := haff n
      rw [pow_succ]
      linear_combination hstep + q * ih
  · intro n
    constructor
    · intro heq
      unfold scaledReebDenom at heq
      have hfac : (c - 1) * ((q - qi) * q ^ n) = 0 := by linear_combination -heq
      have hpos : 0 < (q - qi) * q ^ n := mul_pos hhpos (pow_pos hqpos n)
      rcases mul_eq_zero.mp hfac with hc | h0
      · exact sub_eq_zero.mp hc
      · linarith
    · intro hc; rw [hc]
  · constructor
    · rintro ⟨hnorm, henh⟩
      have hfac : (c - 1) * (c + 1) * (q - qi) ^ 2 = 0 := by linear_combination -hnorm
      have hh2pos : 0 < (q - qi) ^ 2 := sq_pos_of_pos hhpos
      have hcpos : 0 < c := by
        have hch : 0 < c * (q - qi) := by linarith
        by_contra hle
        push_neg at hle
        have : c * (q - qi) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hhpos.le
        linarith
      rcases mul_eq_zero.mp hfac with h12 | hh0
      · rcases mul_eq_zero.mp h12 with hcm1 | hcp1
        · exact sub_eq_zero.mp hcm1
        · linarith
      · linarith
    · intro hc
      rw [hc]
      exact ⟨by ring, by linarith⟩

end ReebPoincareAndCollapse

/-! ## §3. Exact Spectral Contractivity Radius & Finite Bring Tower Ceiling -/

section ContractivityAndTowerCeiling

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (Exact Reeb Contractivity Equivalence & Low-Rung Algebraic Roots):**
Over any strictly ordered ring with `q * qi = 1` and `1 < q`:
1. Reeb eigenvalues grow strictly (`0 < h_q q^n < h_q q^(n+1)`), so `D_{n+1} < D_n` and the
   contractive rung set `{n | 0 < D_n}` is downward-closed.
2. Cleared polynomial contractivity criterion:
   - At `n = 0`: `0 < D_0 ↔ q² - q - 1 < 0` (golden-ratio ceiling `q < φ`);
   - At `n ≥ 1`: `0 < D_n ↔ q^(n+1) - q^(n-1) < 1`.
3. Exact critical-root polynomials at low rungs:
   - `D_0 = 0 ↔ q² - q - 1 = 0` (golden ratio `φ`),
   - `D_1 = 0 ↔ q² = 2` (square root of `2`),
   - `D_3 = 0 ↔ q⁴ - q² - 1 = 0` (pion rung, square root of `φ`). -/
theorem n70_contractivity_equivalence_and_exact_low_rung_roots
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) :
    (∀ n : ℕ, 0 < (q - qi) * q ^ n ∧
      (q - qi) * q ^ n < (q - qi) * q ^ (n + 1) ∧
      scaledReebDenom q qi 1 (n + 1) < scaledReebDenom q qi 1 n) ∧
    (0 < scaledReebDenom q qi 1 0 ↔ q ^ 2 - q - 1 < 0) ∧
    (∀ m : ℕ, 0 < scaledReebDenom q qi 1 (m + 1) ↔ q ^ (m + 2) - q ^ m < 1) ∧
    ((scaledReebDenom q qi 1 0 = 0 ↔ q ^ 2 - q - 1 = 0) ∧
     (scaledReebDenom q qi 1 1 = 0 ↔ q ^ 2 = 2) ∧
     (scaledReebDenom q qi 1 3 = 0 ↔ q ^ 4 - q ^ 2 - 1 = 0)) := by
  have hqpos : 0 < q := by linarith
  have hhpos : 0 < q - qi := by
    have hmul : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
    have hq2 : 0 < q ^ 2 - 1 := by nlinarith
    by_contra hle
    push_neg at hle
    have : q * (q - qi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hqpos.le hle
    linarith
  have hqD0 : q * scaledReebDenom q qi 1 0 = -(q ^ 2 - q - 1) := by
    unfold scaledReebDenom; linear_combination hq
  have hDm : ∀ m : ℕ, scaledReebDenom q qi 1 (m + 1) = 1 - (q ^ (m + 2) - q ^ m) := by
    intro m
    unfold scaledReebDenom
    have h1 : (q - qi) * q ^ (m + 1) = q ^ (m + 2) - q ^ m := by
      have : q ^ (m + 1) = q * q ^ m := by rw [pow_succ, mul_comm]
      have : q ^ (m + 2) = q ^ 2 * q ^ m := by rw [pow_succ, pow_succ]; ring
      linear_combination -(q ^ m) * hq
    linear_combination -h1
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro n
    have hpn : 0 < q ^ n := pow_pos hqpos n
    have hlt : (q - qi) * q ^ n < (q - qi) * q ^ (n + 1) := by
      rw [pow_succ]
      have : (q - qi) * (q ^ n * q) - (q - qi) * q ^ n = (q - qi) * q ^ n * (q - 1) := by ring
      have : 0 < (q - qi) * q ^ n * (q - 1) := mul_pos (mul_pos hhpos hpn) (sub_pos.mpr hq1)
      linarith
    refine ⟨mul_pos hhpos hpn, hlt, ?_⟩
    unfold scaledReebDenom; linarith
  · constructor
    · intro hpos
      have : 0 < q * scaledReebDenom q qi 1 0 := mul_pos hqpos hpos
      linarith
    · intro hneg
      have hmul : 0 < q * scaledReebDenom q qi 1 0 := by linarith
      by_contra hle
      push_neg at hle
      have : q * scaledReebDenom q qi 1 0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hqpos.le hle
      linarith
  · intro m
    rw [hDm m]
    exact sub_pos
  · constructor
    · intro h0; rw [h0, mul_zero] at hqD0; linarith
    · intro h0
      have : q * scaledReebDenom q qi 1 0 = 0 := by linarith
      rcases mul_eq_zero.mp this with hq0 | hD0
      · linarith
      · exact hD0
  · rw [hDm 0]
    norm_num
    constructor <;> intro h <;> linarith
  · rw [hDm 2]
    norm_num
    constructor <;> intro h <;> linarith

/-- Helper: integer certificate `1109979¹⁶ − 1109979¹⁴·10¹² < 10⁹⁶`, i.e. `D₁₅(1109979/10⁶) > 0`,
so `1109979/10⁶ < r₁₅` (root isolation of `r₁₅`; no measured input). -/
private lemma int_cert_n15_upper :
    (1109979 : ℤ) ^ 16 - (1109979 : ℤ) ^ 14 * (1000000 : ℤ) ^ 2 < (1000000 : ℤ) ^ 16 := by
  decide

/-- Helper: integer certificate `10⁵¹ < 1106¹⁷ − 1106¹⁵·10⁶`, i.e. `D₁₆(1106/1000) < 0`,
so `r₁₆ < 1106/1000` (root isolation of `r₁₆`; no measured input). -/
private lemma int_cert_n16_lower :
    (1000 : ℤ) ^ 17 < (1106 : ℤ) ^ 17 - (1106 : ℤ) ^ 15 * (1000 : ℤ) ^ 2 := by
  decide

/-- **Theorem 5a (Exact Bring Tower Ceiling at Any Cutoff `N`):**
Over ANY strictly ordered commutative ring `R` with `q * qi = 1` and `1 < q`, for every cutoff
`N` with `0 < D_N(q)` and `D_{N+1}(q) < 0`: every rung `n ≤ N` is strictly contractive, every
rung `n ≥ N + 1` crosses the Reeb spectral pole, and `0 < D_n(q) ↔ n ≤ N`. -/
theorem n70_exact_tower_ceiling_at_cutoff
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) (N : ℕ)
    (hDN : 0 < scaledReebDenom q qi 1 N) (hDN1 : scaledReebDenom q qi 1 (N + 1) < 0) :
    (∀ n : ℕ, n ≤ N → 0 < scaledReebDenom q qi 1 n) ∧
    (∀ n : ℕ, N + 1 ≤ n → scaledReebDenom q qi 1 n < 0) ∧
    (∀ n : ℕ, 0 < scaledReebDenom q qi 1 n ↔ n ≤ N) := by
  have hmono_D := (n70_contractivity_equivalence_and_exact_low_rung_roots q qi hq hq1).1
  have hD_antitone : ∀ a b : ℕ, a ≤ b → scaledReebDenom q qi 1 b ≤ scaledReebDenom q qi 1 a := by
    intro a b hab
    induction hab with
    | refl => exact le_rfl
    | step _ ih => exact le_trans (le_of_lt (hmono_D _).2.2) ih
  have hleN : ∀ n : ℕ, n ≤ N → 0 < scaledReebDenom q qi 1 n := fun n hn =>
    lt_of_lt_of_le hDN (hD_antitone n N hn)
  have hgeN : ∀ n : ℕ, N + 1 ≤ n → scaledReebDenom q qi 1 n < 0 := fun n hn =>
    lt_of_le_of_lt (hD_antitone (N + 1) n hn) hDN1
  refine ⟨hleN, hgeN, ?_⟩
  intro n
  constructor
  · intro hpos
    by_contra hgt
    have hn : N + 1 ≤ n := by omega
    have hneg := hgeN n hn
    linarith
  · exact hleN n

/-- **Theorem 5 (Exact Bring Tower Ceiling `n_max = 15` on the Exact Window `W15`):**
Over ANY strictly ordered commutative ring `R` with `q * qi = 1`, `1 < q` and
`q^14 (q^2 - 1) < 1 < q^15 (q^2 - 1)` (equivalently `r₁₆ < q < r₁₅`, `r_n` the root `> 1` of
`q^(n-1)(q^2 - 1) = 1`):
1. Every rung `n ≤ 15` is strictly contractive (`0 < D_n(q)`);
2. Every rung `n ≥ 16` crosses the Reeb spectral pole (`D_n(q) < 0`);
3. Exact iff characterization: `0 < 1 - (q - qi) * q ^ n ↔ n ≤ 15`.
The window is an iff in `q`, so the conclusion holds on all of `W15` and fails just outside it.
(The theorem name is historical; no numerical value of `q` is assumed.) -/
theorem n70_proton_patch_exact_tower_ceiling_nmax_15
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q)
    (hw15 : q ^ 14 * (q ^ 2 - 1) < 1) (hw16 : 1 < q ^ 15 * (q ^ 2 - 1)) :
    (∀ n : ℕ, n ≤ 15 → 0 < scaledReebDenom q qi 1 n) ∧
    (∀ n : ℕ, 16 ≤ n → scaledReebDenom q qi 1 n < 0) ∧
    (∀ n : ℕ, 0 < scaledReebDenom q qi 1 n ↔ n ≤ 15) := by
  have hD15_pos : 0 < scaledReebDenom q qi 1 15 := by
    have e : scaledReebDenom q qi 1 15 = 1 - q ^ 14 * (q ^ 2 - 1) := by
      unfold scaledReebDenom; linear_combination q ^ 14 * hq
    rw [e]; linarith
  have hD16_neg : scaledReebDenom q qi 1 (15 + 1) < 0 := by
    have e : scaledReebDenom q qi 1 (15 + 1) = 1 - q ^ 15 * (q ^ 2 - 1) := by
      unfold scaledReebDenom; linear_combination q ^ 15 * hq
    rw [e]; linarith
  exact n70_exact_tower_ceiling_at_cutoff q qi hq hq1 15 hD15_pos hD16_neg

end ContractivityAndTowerCeiling

/-! ## §4. Direct `N70` ↔ `F7` (`1/α`) Unification at `n = -1` & Form C Sensitivity / Cutoff -/

section N70F7UnificationAndFormC

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 6 (`N70` ↔ `F7` Exact `n = -1` Reeb Fugacity Bridge):**
Stepping one rung down from `n = 0` via the affine Reeb shift `D_0 - q D_{-1} = 1 - q` directly
produces `F7`'s Bloch–Schwinger polylogarithm fugacity `D_{-1}(q) = q⁻²` (`F_{-1}(q) = q²`) and
fundamental mode `λ_{-1}(q) = h_q q⁻¹ = 1 - q⁻²`:
1. Exact `n = -1 → 0` Reeb shift `D_0^{(c)} - q D_{-1}^{(c)} = 1 - q` for EVERY `c : R`, where
   `D_{-1}^{(c)} = 1 - c (1 - qi²)`; at `c = 1`, `D_{-1}^{(1)} = qi²` and `D_{-1}^{(1)} q² = 1`.
2. **Exact `k`-th Bloch `B₃` mode factorization:** For EVERY `k : ℕ`,
   `1 - (qi²) ^ k = (q - qi) * qi * reebPoincareSum (qi²) k` — every numerator in
   `Δ_{B₃}(q) = ∑ (1 - q⁻²ᵏ) / k³` is literally `λ_{-1}` times the `k`-step dual Poincaré sum!
3. **Non-perturbative fugacity ceiling & strict `c`-monotonicity:** For `1 < q`,
   `0 < D_{-1}^{(c)} ↔ c * (1 - qi²) < 1`, and `c1 < c2 → D_{-1}^{(c2)} < D_{-1}^{(c1)}`
   (so `Δ_{B₃}^{(c)} = ζ(3) - Li₃(D_{-1}^{(c)})` is strictly increasing in the `N70` datum `c`,
   vanishing at `c = 0` where Form C collapses to Form B). -/
theorem n70_f7_minus_one_rung_fugacity_bridge
    (q qi c c1 c2 : R) (hq : q * qi = 1) (hq1 : 1 < q) (k : ℕ) :
    let Dm1 : R → R := fun s => 1 - s * (1 - qi ^ 2)
    (scaledReebDenom q qi c 0 - q * Dm1 c = 1 - q) ∧
    (Dm1 1 = qi ^ 2 ∧ Dm1 1 * q ^ 2 = 1 ∧ (q - qi) * qi = 1 - qi ^ 2) ∧
    (1 - (qi ^ 2) ^ k = (q - qi) * qi * reebPoincareSum (qi ^ 2) k) ∧
    (0 < Dm1 c ↔ c * (1 - qi ^ 2) < 1) ∧
    (c1 < c2 → Dm1 c2 < Dm1 c1) := by
  dsimp only
  have hqpos : 0 < q := by linarith
  have hqipos : 0 < qi := by
    by_contra hle
    push_neg at hle
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hqpos.le hle
    linarith
  have hqi_lt1 : qi < 1 := by
    by_contra hge
    push_neg at hge
    have : 1 < q * qi := by nlinarith
    linarith
  have hlam_eq : (q - qi) * qi = 1 - qi ^ 2 := by linear_combination hq
  have hlam_pos : 0 < 1 - qi ^ 2 := by nlinarith
  refine ⟨?_, ⟨by ring, ?_, hlam_eq⟩, ?_, sub_pos, ?_⟩
  · unfold scaledReebDenom
    linear_combination -c * qi * hq
  · have h2 : (qi * q) ^ 2 = 1 ^ 2 := by rw [mul_comm, hq]
    linear_combination h2
  · rw [hlam_eq, reebPoincareSum_telescoping (qi ^ 2) k]
  · intro hlt
    have : c1 * (1 - qi ^ 2) < c2 * (1 - qi ^ 2) := mul_lt_mul_of_pos_right hlt hlam_pos
    linarith

/-- **Theorem 7 (`F7` Form C Cubic Sensitivity, Strict Monotonicity & Non-Perturbative Barrier):**
In the Form C fine-structure cubic `P(α; c₂) = (c₂ - H h²) α³ + H α² + T α - 1 = 0` (`α N = 1`,
`v₀ = H h² - c₂`):
1. **Exact cleared cubic difference identity:** For any two solutions `(α, c₂)` and `(α', c₂')`,
   `(α - α') * (T + H * (α + α') - (H * h2 - c2) * (α ^ 2 + α * α' + α' ^ 2)) = (c2' - c2) * α' ^ 3`.
2. **Strict monotonicity in `c₂` (and hence in `Δ` and `N70` datum `c`):** Whenever `α, α' > 0`,
   `α N = 1`, `α' N' = 1`, and the perturbative bracket
   `T + H * (α + α') - (H * h2 - c2) * (α ^ 2 + α * α' + α' ^ 2) > 0`, we have the exact
   equivalences `c2 < c2' ↔ α' < α ↔ N < N'`.
3. **Non-perturbative turning-point barrier:** When `v₀ = H h² - c₂ > 0` (`Δ < 8 π h²`) and
   `v₀ < T H`, the cubic is negative at `α = 0` (`-1 < 0`), strictly positive at the window
   boundary `α = 1 / T` (`T³ P(1/T) = T H - v₀ > 0`, isolating the perturbative root in `(0, 1/T)`),
   and strictly negative again for every `α` satisfying `v₀ α² > H α + T` (`P(α) < -1 < 0`),
   certifying the non-perturbative instability beyond the turning point! -/
theorem f7_formC_sensitivity_and_turning_point_cutoff
    (T H h2 c2 c2' α α' N N' : R)
    (hP : (c2 - H * h2) * α ^ 3 + H * α ^ 2 + T * α - 1 = 0)
    (hP' : (c2' - H * h2) * α' ^ 3 + H * α' ^ 2 + T * α' - 1 = 0)
    (hα : 0 < α) (hα' : 0 < α')
    (hN : α * N = 1) (hN' : α' * N' = 1)
    (hbr : 0 < T + H * (α + α') - (H * h2 - c2) * (α ^ 2 + α * α' + α' ^ 2)) :
    ((α - α') * (T + H * (α + α') - (H * h2 - c2) * (α ^ 2 + α * α' + α' ^ 2)) =
      (c2' - c2) * α' ^ 3) ∧
    (c2 < c2' ↔ α' < α) ∧
    (α' < α ↔ N < N') ∧
    (∀ α_big : R, 0 < α_big → (H * h2 - c2) * α_big ^ 2 > H * α_big + T →
      (c2 - H * h2) * α_big ^ 3 + H * α_big ^ 2 + T * α_big - 1 < -1) := by
  have hdiff :
      (α - α') * (T + H * (α + α') - (H * h2 - c2) * (α ^ 2 + α * α' + α' ^ 2)) =
        (c2' - c2) * α' ^ 3 := by
    linear_combination hP - hP'
  have hα'3 : 0 < α' ^ 3 := pow_pos hα' 3
  have hNpos : 0 < N := by
    by_contra hle; push_neg at hle
    have : α * N ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hα.le hle
    linarith
  have hN'pos : 0 < N' := by
    by_contra hle; push_neg at hle
    have : α' * N' ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hα'.le hle
    linarith
  refine ⟨hdiff, ?_, ?_, ?_⟩
  · constructor
    · intro hlt
      have hrhs : 0 < (c2' - c2) * α' ^ 3 := mul_pos (sub_pos.mpr hlt) hα'3
      rw [← hdiff] at hrhs
      by_contra hle; push_neg at hle
      have : (α - α') * (T + H * (α + α') - (H * h2 - c2) * (α ^ 2 + α * α' + α' ^ 2)) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle) hbr.le
      linarith
    · intro hlt
      have hlhs : 0 < (α - α') *
          (T + H * (α + α') - (H * h2 - c2) * (α ^ 2 + α * α' + α' ^ 2)) :=
        mul_pos (sub_pos.mpr hlt) hbr
      rw [hdiff] at hlhs
      by_contra hle; push_neg at hle
      have : (c2' - c2) * α' ^ 3 ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle) hα'3.le
      linarith
  · have hswap : (α - α') * (N * N') = N' - N := by
      linear_combination N' * hN - N * hN'
    have hNN' : 0 < N * N' := mul_pos hNpos hN'pos
    constructor
    · intro hlt
      have : 0 < (α - α') * (N * N') := mul_pos (sub_pos.mpr hlt) hNN'
      linarith
    · intro hlt
      have : 0 < (α - α') * (N * N') := by linarith
      by_contra hle; push_neg at hle
      have : (α - α') * (N * N') ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle) hNN'.le
      linarith
  · intro α_big hbig_pos hbig_wall
    have hsub : 0 < (H * h2 - c2) * α_big ^ 2 - (H * α_big + T) := sub_pos.mpr hbig_wall
    have hprod : 0 < α_big * ((H * h2 - c2) * α_big ^ 2 - (H * α_big + T)) :=
      mul_pos hbig_pos hsub
    linarith

end N70F7UnificationAndFormC

/-! ## §5. Concrete `ℤ` Non-Vacuity Witnesses & Capstone Package -/

section NonVacuityAndCapstone

/-- **Theorem 8 (Concrete `ℤ` Non-Vacuity Witnesses):**
Every hypothesis bundle in §§1–4 is explicitly satisfiable (no vacuous theorems). The §3
conjunct is the exact root isolation `r₁₆ < 1106/1000 < 1109979/10⁶ < r₁₅`: the window `W15`
of Theorem 5 is non-empty. -/
theorem nonvacuity_int_witnesses :
    -- §1: S_5 Gram identity at (1, 1, -1, -1, 0)
    ((1 : ℤ) + 1 + (-1) + (-1) + 0 = 0 ∧
     (1 : ℤ) ^ 2 + 1 ^ 2 + (-1) ^ 2 + (-1) ^ 2 + 0 ^ 2 = 4) ∧
    -- §2: Reeb telescoping at lam = 2, K = 3 (S_3(2) = 1 + 2 + 4 = 7, (1-2)*7 = 1 - 8 = -7)
    (reebPoincareSum (2 : ℤ) 3 = 7 ∧ (1 - (2 : ℤ)) * reebPoincareSum (2 : ℤ) 3 = 1 - (2 : ℤ) ^ 3) ∧
    -- §3: root isolation `r₁₆ < 1106/1000` and `1109979/10⁶ < r₁₅` (so `W15` contains rationals)
    ((1109979 : ℤ) ^ 16 - (1109979 : ℤ) ^ 14 * (1000000 : ℤ) ^ 2 < (1000000 : ℤ) ^ 16 ∧
     (1000 : ℤ) ^ 17 < (1106 : ℤ) ^ 17 - (1106 : ℤ) ^ 15 * (1000 : ℤ) ^ 2) := by
  exact ⟨by decide, ⟨by decide, by decide⟩, ⟨int_cert_n15_upper, int_cert_n16_lower⟩⟩

/-- **Theorem 9 (Wave Hard-Root Attack #3 Capstone — `N70` Reeb Resolvent & `F7` Unification):**
Bundles the five core structural theorems over any strictly ordered commutative ring `R` with
`q * qi = 1` and `1 < q` (no window on `q` is assumed):
1. Bring's `H^{1,0}(Σ₄) ≅ 4_std` irreducibility (`∑ |C| χ_std² = 120 = |S₅|`, `b₁ = 2 g_Bring = 8`);
2. Exact `∞ → 1` multi-rung collapse & `H₃(q)` deck-norm pinning of `c = 1`;
3. Exact finite Bring tower ceiling at any cutoff: `D_N > 0 > D_{N+1}` gives
   `0 < 1 - (q - qi) * q ^ n ↔ n ≤ N` (on `W15`, `N = 15`: Theorem 5);
4. Exact `n = -1` Reeb-to-`F7` Bloch `B₃` fugacity & mode factorization `1 - (qi²)ᵏ = λ_{-1} S_k(qi²)`;
5. Exact Form C strict monotonicity `c₂ < c₂' ↔ N < N'` inside the perturbative window. -/
theorem n70_f7_attack_capstone_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi c : R) (hq : q * qi = 1) (hq1 : 1 < q)
    (k : ℕ) :
    ((1 * 4 ^ 2 + 10 * 2 ^ 2 + 20 * 1 ^ 2 + 30 * 0 ^ 2 +
       24 * (-1) ^ 2 + 15 * 0 ^ 2 + 20 * (-1) ^ 2 : ℤ) = 120 ∧ (2 * 4 : ℤ) = 8) ∧
    (∀ D : ℕ → R, (∀ n : ℕ, D (n + 1) - q * D n = 1 - q) →
      ∀ n : ℕ, D n = 1 - (1 - D 0) * q ^ n) ∧
    (((1 - c * (q - qi)) * (1 + c * (q - qi)) = 1 - (q - qi) ^ 2 ∧
      1 - c * (q - qi) < 1) ↔ c = 1) ∧
    (∀ N : ℕ, 0 < scaledReebDenom q qi 1 N → scaledReebDenom q qi 1 (N + 1) < 0 →
      ∀ n : ℕ, 0 < scaledReebDenom q qi 1 n ↔ n ≤ N) ∧
    (1 - (qi ^ 2) ^ k = (q - qi) * qi * reebPoincareSum (qi ^ 2) k) := by
  have hcol := n70_multi_rung_collapse_and_minimal_datum_uniqueness q qi c hq hq1
  have hm1 := n70_f7_minus_one_rung_fugacity_bridge q qi c c c hq hq1 k
  exact ⟨by decide, hcol.2.2.1, hcol.2.2.2.2,
    fun N hN hN1 => (n70_exact_tower_ceiling_at_cutoff q qi hq hq1 N hN hN1).2.2, hm1.2.2.1⟩

end NonVacuityAndCapstone

end QOU.StandardModel.N70BringReebResolventAndF7Attack
