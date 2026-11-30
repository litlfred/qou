import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# M_tower front F10: the SU_q(2) Haar state, the symmetric Jackson integral, and the pentagon

This is probe-side Lean for `computations/probes/mtower/f10_suq2_haar_probe.py` (epic `qou-mfx2`,
PR #10489); it is not a content block. Throughout, `q > 1`, `h = q − q⁻¹`, and
`p = q⁻²` is Woronowicz's `μ²` with `μ = q⁻¹`.

* `jackson_moment_hasSum`: `Σₖ (1 − p) pᵏ (pᵏ)ⁿ = (1 − p)/(1 − pⁿ⁺¹)` for `0 ≤ p < 1`. This is
  real analysis, with no hypothesis.
* `IsWoronowiczHaarSpectral` is a **named hypothesis**, not an axiom: Woronowicz's theorem (1987)
  that the Haar state on functions of `ζ = γ*γ` is the Jackson `p`-integral. `haar_moment` gives
  the moments under it. The algebraic Haar moments are already proved in
  `CompactQuantumMetrics/OqSU2HaarState.lean` (`haarMoment`), and little q-Jacobi orthogonality
  in `OqSU2LittleQJacobiBasis.lean` (`haarState_jacobiPoly_orthogonal`).
* `inv_n_qint_eq_haar_moment`: `(q − q⁻¹)/(qⁿ − q⁻ⁿ) = q · q⁻ⁿ · (1 − q⁻²)/(1 − q⁻²ⁿ)`, i.e.
  `1/[n]_q = q^{1−n} · H(ζ^{n−1})`. So the code's coefficients `1/(n[n]_q)` are Haar moments
  shifted by one order and rescaled by `q^{1−n}`.
* `towerSum_symm_qdiff`: `F(x) = h Σₘ ln(1 + x q^{−(2m+1)})` (the code's `−Li₂^q(−x)`) solves the
  symmetric q-difference equation `F(qx) − F(x/q) = h ln(1 + x)` for `x ≥ 0`. So `F` is the
  symmetric Jackson integral of `ln(1+t)/t`. `symm_coeff_forced` shows the power-series
  coefficients of any solution are forced to `(−1)ⁿ⁺¹/(n[n]_q)`.
* `midpoint_weight`: the node `q^{−(2m+1)}` is the geometric midpoint of the Jackson cell
  `[q^{−2m−2}, q^{−2m}]`, and (cell width)/(node) `= q − q⁻¹ = h`. This is where the offset
  `q⁻¹` and the prefactor `h` come from.
* `zD_eq_q_sub_inv_qint2`: `q³/(q² + 1) = q − 1/[2]`. `kappa4_eq`: F2b's
  `(z − q)(qz + 1)/q = −[3]/[2]²` at `z = z_D`.
* `no_qWeyl_of_character`: if an algebra has a character `χ` with `χ(X₀) = χ(X₁) = c ≠ 0`, then
  `X₁X₀ = r X₀X₁` forces `r = 1`. The Hecke algebra has the trivial character `sᵢ ↦ q` (and
  `P₊ ↦ 1`), so adjacent letters `sᵢ` or `P₊ᵢ` are never a q-Weyl pair with `r = q⁻² ≠ 1`. The
  premise of the quantum pentagon fails for them.
-/

namespace QOU.MTowerF10

open Finset

/-! ## Jackson moments and the named Woronowicz hypothesis -/

theorem jackson_moment_hasSum {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    HasSum (fun k : ℕ => (1 - p) * p ^ k * (p ^ k) ^ n) ((1 - p) / (1 - p ^ (n + 1))) := by
  have hpn0 : 0 ≤ p ^ (n + 1) := pow_nonneg hp0 _
  have hpn1 : p ^ (n + 1) < 1 := pow_lt_one₀ hp0 hp1 (Nat.succ_ne_zero n)
  have hg := (hasSum_geometric_of_lt_one hpn0 hpn1).mul_left (1 - p)
  convert hg using 1
  · funext k
    rw [← pow_mul, ← pow_mul, mul_assoc, ← pow_add]
    congr 2
    ring
  · rw [div_eq_mul_inv]

/-- Woronowicz's theorem (1987; Klimyk–Schmüdgen §4.3), as a **named hypothesis**: the Haar state
evaluated on `g(γ*γ)` is the Jackson `p`-integral `Σₖ (1 − p) pᵏ g(pᵏ)` whenever that sum
converges. -/
def IsWoronowiczHaarSpectral (p : ℝ) (haar : (ℝ → ℝ) → ℝ) : Prop :=
  ∀ g : ℝ → ℝ, Summable (fun k : ℕ => (1 - p) * p ^ k * g (p ^ k)) →
    haar g = ∑' k : ℕ, (1 - p) * p ^ k * g (p ^ k)

theorem haar_moment {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) {haar : (ℝ → ℝ) → ℝ}
    (hW : IsWoronowiczHaarSpectral p haar) (n : ℕ) :
    haar (fun t => t ^ n) = (1 - p) / (1 - p ^ (n + 1)) := by
  have hs := jackson_moment_hasSum hp0 hp1 n
  rw [hW _ hs.summable, hs.tsum_eq]

/-! ## Code coefficients are shifted Haar moments -/

theorem inv_n_qint_eq_haar_moment {q : ℝ} (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n) :
    (q - q⁻¹) / (q ^ n - q⁻¹ ^ n) = q * q⁻¹ ^ n * ((1 - q⁻¹ ^ 2) / (1 - (q⁻¹ ^ 2) ^ n)) := by
  have hq0 : q ≠ 0 := by positivity
  have hqn : 1 < q ^ n := one_lt_pow₀ hq (by omega)
  have hden : q ^ n - q⁻¹ ^ n ≠ 0 := by
    have : q⁻¹ ^ n < 1 := pow_lt_one₀ (by positivity) (inv_lt_one_of_one_lt₀ hq) (by omega)
    linarith
  have hden2 : 1 - (q⁻¹ ^ 2) ^ n ≠ 0 := by
    have : (q⁻¹ ^ 2) ^ n < 1 :=
      pow_lt_one₀ (by positivity) (by
        have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
        nlinarith [inv_pos.mpr (lt_trans zero_lt_one hq)]) (by omega)
    linarith
  rw [div_eq_iff hden]
  field_simp
  ring

/-- The power-series coefficients of a solution of `F(qx) − F(x/q) = h ln(1+x)`, `F(0) = 0`, are
forced: `aₙ (qⁿ − q⁻ⁿ) = h (−1)ⁿ⁺¹/n` gives `aₙ = (−1)ⁿ⁺¹ (q − q⁻¹)/(n (qⁿ − q⁻ⁿ))`. -/
theorem symm_coeff_forced {q a : ℝ} (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n)
    (ha : a * (q ^ n - q⁻¹ ^ n) = (q - q⁻¹) * ((-1) ^ (n + 1) / n)) :
    a = (-1) ^ (n + 1) / (n * ((q ^ n - q⁻¹ ^ n) / (q - q⁻¹))) := by
  have hqn : q⁻¹ ^ n < q ^ n := by
    have h1 : q⁻¹ ^ n < 1 := pow_lt_one₀ (by positivity) (inv_lt_one_of_one_lt₀ hq) (by omega)
    have h2 : 1 < q ^ n := one_lt_pow₀ hq (by omega)
    linarith
  have hd : q ^ n - q⁻¹ ^ n ≠ 0 := by linarith
  have hh : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  have hn0 : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  field_simp
  field_simp at ha
  linear_combination ha

/-- The geometric midpoint node and the weight `h`. -/
theorem midpoint_weight {q : ℝ} (hq : q ≠ 0) (m : ℕ) :
    (q⁻¹ ^ (2 * m) - q⁻¹ ^ (2 * m + 2)) / q⁻¹ ^ (2 * m + 1) = q - q⁻¹ ∧
      (q⁻¹ ^ (2 * m + 1)) ^ 2 = q⁻¹ ^ (2 * m) * q⁻¹ ^ (2 * m + 2) := by
  constructor
  · have : q⁻¹ ^ (2 * m + 1) ≠ 0 := by positivity
    rw [div_eq_iff this]
    field_simp
    ring
  · ring

/-! ## The symmetric q-difference equation for the code's tower sum -/

/-- The code's tower term: `F(x) = h Σₘ ln(1 + x q^{−(2m+1)}) = −Li₂^q(−x)`. -/
noncomputable def towerSum (q x : ℝ) : ℝ :=
  (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))

theorem summable_log_geom {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) (j : ℕ) :
    Summable (fun m : ℕ => Real.log (1 + x * q⁻¹ ^ (2 * m + j))) := by
  have hu0 : 0 ≤ q⁻¹ := by positivity
  have hu1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hg : Summable (fun m : ℕ => x * q⁻¹ ^ j * (q⁻¹ ^ 2) ^ m) :=
    (summable_geometric_of_lt_one (by positivity) (by nlinarith)).mul_left _
  refine Summable.of_nonneg_of_le (fun m => Real.log_nonneg (by
      have : 0 ≤ x * q⁻¹ ^ (2 * m + j) := by positivity
      linarith)) (fun m => ?_) hg
  have hpos : 0 < 1 + x * q⁻¹ ^ (2 * m + j) := by
    have : 0 ≤ x * q⁻¹ ^ (2 * m + j) := by positivity
    linarith
  calc Real.log (1 + x * q⁻¹ ^ (2 * m + j)) ≤ 1 + x * q⁻¹ ^ (2 * m + j) - 1 :=
        Real.log_le_sub_one_of_pos hpos
    _ = x * q⁻¹ ^ j * (q⁻¹ ^ 2) ^ m := by ring

theorem towerSum_symm_qdiff {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) :
    towerSum q (q * x) - towerSum q (x / q) = (q - q⁻¹) * Real.log (1 + x) := by
  have hq0 : q ≠ 0 := by positivity
  set b : ℕ → ℝ := fun m => Real.log (1 + x * q⁻¹ ^ (2 * m)) with hb
  have hA : ∀ m : ℕ, Real.log (1 + q * x * q⁻¹ ^ (2 * m + 1)) = b m := by
    intro m
    simp only [hb]
    congr 2
    field_simp
    ring
  have hB : ∀ m : ℕ, Real.log (1 + x / q * q⁻¹ ^ (2 * m + 1)) = b (m + 1) := by
    intro m
    simp only [hb]
    congr 2
    field_simp
    ring
  have hbs : Summable b := by
    simpa using summable_log_geom hq hx 0
  unfold towerSum
  simp_rw [hA, hB]
  rw [hbs.tsum_eq_zero_add]
  simp [hb]
  ring

/-! ## Markov weights (convention D) -/

theorem zD_eq_q_sub_inv_qint2 {q : ℝ} (hq : 0 < q) :
    q ^ 3 / (q ^ 2 + 1) = q - 1 / (q + q⁻¹) := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  field_simp
  ring

/-- F2b's leading connected moment at convention D: `(z − q)(qz + 1)/q = −[3]/[2]² = −τ(P₊)`. -/
theorem kappa4_eq {q : ℝ} (hq : 0 < q) :
    let z := q ^ 3 / (q ^ 2 + 1)
    (z - q) * (q * z + 1) / q = -((q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2) := by
  intro z
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h0 : q ≠ 0 := hq.ne'
  simp only [z]
  field_simp
  ring

theorem qint3_div_qint2_sq {q : ℝ} (hq : 0 < q) :
    ((q ^ 3 - q⁻¹ ^ 3) / (q - q⁻¹)) / ((q ^ 2 - q⁻¹ ^ 2) / (q - q⁻¹)) ^ 2 =
      (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 ∨ q = 1 := by
  by_cases h : q = 1
  · exact Or.inr h
  left
  have h0 : q ≠ 0 := hq.ne'
  have hh : q - q⁻¹ ≠ 0 := by
    intro e
    have : q * q = 1 := by field_simp at e; nlinarith
    have : q = 1 := by nlinarith
    exact h this
  have h2 : q ^ 2 - q⁻¹ ^ 2 ≠ 0 := by
    intro e
    have : (q - q⁻¹) * (q + q⁻¹) = 0 := by ring_nf; ring_nf at e; linarith
    rcases mul_eq_zero.mp this with h' | h'
    · exact hh h'
    · have : 0 < q + q⁻¹ := by positivity
      linarith
  have h3 : q ^ 2 + 1 ≠ 0 := by positivity
  field_simp
  ring

/-! ## The pentagon premise fails for adjacent Hecke letters -/

theorem no_qWeyl_of_character {A : Type*} [Ring A] [Algebra ℝ A] (χ : A →ₐ[ℝ] ℝ)
    (X₀ X₁ : A) {c r : ℝ} (hc : c ≠ 0) (h0 : χ X₀ = c) (h1 : χ X₁ = c)
    (hW : X₁ * X₀ = algebraMap ℝ A r * (X₀ * X₁)) : r = 1 := by
  have := congrArg χ hW
  simp only [map_mul, AlgHom.commutes, h0, h1, Algebra.id.map_eq_id, RingHom.id_apply] at this
  have hcc : c * c ≠ 0 := mul_ne_zero hc hc
  field_simp at this
  have : (r - 1) * (c * c) = 0 := by linarith
  rcases mul_eq_zero.mp this with h | h
  · linarith
  · exact absurd h hcc

/-- The trivial character `s ↦ q` respects the Hecke relation `s² = h s + 1`. -/
theorem trivial_character_hecke (q : ℝ) (hq : q ≠ 0) : q * q = (q - q⁻¹) * q + 1 := by
  field_simp
  ring

end QOU.MTowerF10
