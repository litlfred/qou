import QOU.MassTheory.GammaGammaNucleonThreshold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.GroupTheory.Perm.Cycle.Type

/-!
# The stage ladder in `q`: the assertions of the 2026-11-28 nucleon-threshold audit

Each statement of `docs/audits/2026-11-28-nucleon-threshold-and-pair-window.md`
§4a/§4b that admits a proof is proved here. No measured value appears.

1. **Pure photon.** `h = q − q⁻¹ = 0 ↔ q = 1` for `q > 0`; with
   `vtx_three_sub_one` this says the γγ product `V³` equals the vacuum only at `q = 1`.
2. **Turk's-head components.** The permutation of `V = σ₀σ₁⁻¹` is a 3-cycle; its
   `k`-th power is the identity iff `3 ∣ k` (three components) and is a single
   3-cycle otherwise (one component, a knot).
3. **Cosine form.** If `t = 2 cos θ` then `tr M^k = 2 cos kθ` for every 2×2 `M`
   with `M² = tM − 1`, `tr M = t`. So reading 3 for `V^k` is `cos kθ ≥ 0`.
4. **Onset.** With `θ = 2π/3 + δ`, a power `k ≡ 2 (mod 3)` is unconfined while
   `0 ≤ kδ < π/6` and on the boundary at `kδ = π/6`.
5. **No clean band.** For every `δ ∈ (0, π/3]` some `k ≡ 2 (mod 3)` has `cos kθ ≥ 0`.
6. **Photon algebra at `φ`.** `ℝ[V]` has a singular photon `1 + φV` (real `φ`)
   iff `t² ≥ 4`; for `t = −1 − x`, `x ≥ 0`, that is `x ≥ 1`.
7. **R1 is not Rydberg.** No geometric ladder `r^(n−1)` equals `1/n²` for all `n ≥ 1`.

What is *not* proved here: the bonded-pair edge `q_D` (measured only, no closed form),
any identification of a stage with a quark–gluon condensate, and any `q(t)`.
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

/-! ### 1. Pure photon -/

theorem h_eq_zero_iff {q : ℝ} (hq : 0 < q) : q - q⁻¹ = 0 ↔ q = 1 := by
  constructor
  · intro h
    have hq0 : q ≠ 0 := hq.ne'
    have h2 : q ^ 2 = 1 := by
      field_simp at h
      nlinarith [h]
    have := pow_eq_one_iff_of_nonneg hq.le (by norm_num : (2 : ℕ) ≠ 0) |>.mp h2
    exact this
  · rintro rfl
    simp

/-- On the Hoefsmit block (`q > 1`), the γγ product `V³` is never the vacuum. -/
theorem hoefsmitVtx_cube_ne_one {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (hb : b ≠ 0) : hoefsmitVtx q b ^ 3 ≠ 1 := by
  have hq : 0 < q := by linarith
  obtain ⟨_, hh, ha, ha', hbb, hq21⟩ := hoefsmit_relations hq1 hbr
  intro h3
  have h0 := (vtx_three_eq_one_iff hq hb hh ha ha' hbb hq21).mp h3
  rw [hh, h_eq_zero_iff hq] at h0
  exact hq1.ne' h0

/-! ### 2. Turk's-head components -/

/-- The permutation of `σ₀σ₁⁻¹` on three strands. -/
def vtxPerm : Equiv.Perm (Fin 3) := Equiv.swap 0 1 * Equiv.swap 1 2

theorem vtxPerm_cube : vtxPerm ^ 3 = 1 := by decide

theorem vtxPerm_pow_mod (k : ℕ) : vtxPerm ^ k = vtxPerm ^ (k % 3) := by
  conv_lhs => rw [← Nat.div_add_mod k 3, pow_add, pow_mul, vtxPerm_cube, one_pow, one_mul]

theorem vtxPerm_pow_eq_one_iff (k : ℕ) : vtxPerm ^ k = 1 ↔ 3 ∣ k := by
  rw [vtxPerm_pow_mod, Nat.dvd_iff_mod_eq_zero]
  have : k % 3 < 3 := Nat.mod_lt _ (by norm_num)
  interval_cases (k % 3) <;> decide

/-- Off multiples of 3 the power is one 3-cycle: the closure has one component. -/
theorem vtxPerm_pow_cycleType {k : ℕ} (hk : ¬ 3 ∣ k) :
    (vtxPerm ^ k).cycleType = {3} := by
  rw [vtxPerm_pow_mod]
  rw [Nat.dvd_iff_mod_eq_zero] at hk
  have : k % 3 < 3 := Nat.mod_lt _ (by norm_num)
  interval_cases h : (k % 3)
  · exact absurd rfl hk
  · decide
  · decide

/-! ### 3. Cosine form -/

theorem trace_pow_eq_two_cos (M : Matrix (Fin 2) (Fin 2) ℝ) (θ : ℝ)
    (hM : M * M = (2 * Real.cos θ) • M - 1) (htr : M.trace = 2 * Real.cos θ) (k : ℕ) :
    (M ^ k).trace = 2 * Real.cos (k * θ) := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp [Matrix.trace_one]
    | 1, _ => simp [htr]
    | k + 2, ih =>
      rw [trace_pow_add_two M _ hM k, ih (k + 1) (by omega), ih k (by omega)]
      push_cast
      have e1 : ((k : ℝ) + 2) * θ = ((k : ℝ) + 1) * θ + θ := by ring
      have e2 : (k : ℝ) * θ = ((k : ℝ) + 1) * θ - θ := by ring
      rw [e1, e2, Real.cos_add, Real.cos_sub]
      ring

/-- Reading 3 for `V^k` on the Hoefsmit block is `cos kθ ≥ 0`, for any `θ` with
`2 cos θ = −1 − h²`. -/
theorem vertexPow_feasible_iff_cos {q b θ : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (hθ : 2 * Real.cos θ = -1 - hOf q ^ 2) (y : H3Block → ℝ) (hy : 0 < y .std) (k : ℕ) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow k) ↔ 0 ≤ Real.cos (k * θ) := by
  have hq : 0 < q := by linarith
  rw [hoefsmitH3_vertexPow_iff hq y k]
  have hsq := hoefsmitVtx_sq hq1 hbr
  have htr := hoefsmitVtx_trace hq1 hbr
  rw [← hθ] at hsq htr
  rw [trace_pow_eq_two_cos _ θ hsq htr k]
  constructor
  · intro h; have := h hy; linarith
  · intro h _; linarith

/-! ### 4. Onset of a length-`k` knot, `k ≡ 2 (mod 3)` -/

theorem cos_angle_mod_two {m : ℕ} (δ : ℝ) :
    Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) =
      -Real.cos (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) := by
  have e : ((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ) =
      (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) + Real.pi + (m : ℝ) * (2 * Real.pi) := by
    push_cast; ring
  rw [e, Real.cos_add_nat_mul_two_pi, Real.cos_add_pi]

theorem knot_unconfined_before_onset {m : ℕ} {δ : ℝ}
    (h0 : 0 ≤ ((3 * m + 2 : ℕ) : ℝ) * δ) (h1 : ((3 * m + 2 : ℕ) : ℝ) * δ < Real.pi / 6) :
    Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) < 0 := by
  rw [cos_angle_mod_two]
  have : 0 < Real.cos (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) := by
    apply Real.cos_pos_of_mem_Ioo
    constructor <;> nlinarith [Real.pi_pos]
  linarith

theorem knot_boundary_at_onset {m : ℕ} {δ : ℝ}
    (h : ((3 * m + 2 : ℕ) : ℝ) * δ = Real.pi / 6) :
    Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) = 0 := by
  rw [cos_angle_mod_two, h]
  have : Real.pi / 3 + Real.pi / 6 = Real.pi / 2 := by ring
  rw [this, Real.cos_pi_div_two, neg_zero]

/-- Confined (`cos ≥ 0`) whenever `π/6 ≤ kδ ≤ 7π/6`. -/
theorem knot_confined_of_mem {m : ℕ} {δ : ℝ}
    (h0 : Real.pi / 6 ≤ ((3 * m + 2 : ℕ) : ℝ) * δ)
    (h1 : ((3 * m + 2 : ℕ) : ℝ) * δ ≤ 7 * Real.pi / 6) :
    0 ≤ Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) := by
  rw [cos_angle_mod_two]
  have : Real.cos (Real.pi / 3 + ((3 * m + 2 : ℕ) : ℝ) * δ) ≤ 0 := by
    apply Real.cos_nonpos_of_pi_div_two_le_of_le <;> linarith
  linarith

/-! ### 5. No clean period-3 band for any `δ > 0` -/

theorem exists_confined_knot {δ : ℝ} (hδ : 0 < δ) (hδ' : δ ≤ Real.pi / 3) :
    ∃ m : ℕ, 0 ≤ Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) := by
  by_cases hsmall : Real.pi / 6 ≤ 2 * δ
  · refine ⟨0, knot_confined_of_mem ?_ ?_⟩ <;> push_cast <;> nlinarith [Real.pi_pos]
  · push_neg at hsmall
    set x : ℝ := (Real.pi / 6 - 2 * δ) / (3 * δ)
    have hx : 0 < x := div_pos (by linarith) (by linarith)
    set m := ⌈x⌉₊
    have hm1 : x ≤ m := Nat.le_ceil x
    have hm2 : (m : ℝ) < x + 1 := Nat.ceil_lt_add_one hx.le
    have hxd : x * (3 * δ) = Real.pi / 6 - 2 * δ := div_mul_cancel₀ _ (by linarith)
    refine ⟨m, knot_confined_of_mem ?_ ?_⟩ <;> push_cast <;> nlinarith [Real.pi_pos]

/-! ### 6. Photon algebra: singular real photons appear at `t² ≥ 4` -/

theorem det_one_add_smul (M : Matrix (Fin 2) (Fin 2) ℝ) (φ : ℝ) :
    (1 + φ • M).det = 1 + φ * M.trace + φ ^ 2 * M.det := by
  simp [Matrix.det_fin_two, Matrix.trace_fin_two]
  ring

theorem exists_singular_photon_iff (M : Matrix (Fin 2) (Fin 2) ℝ) (hdet : M.det = 1) :
    (∃ φ : ℝ, (1 + φ • M).det = 0) ↔ 4 ≤ M.trace ^ 2 := by
  simp only [det_one_add_smul, hdet, mul_one]
  constructor
  · rintro ⟨φ, hφ⟩
    nlinarith [sq_nonneg (2 * φ + M.trace)]
  · intro h
    refine ⟨(-M.trace + Real.sqrt (M.trace ^ 2 - 4)) / 2, ?_⟩
    have hs := Real.sq_sqrt (show 0 ≤ M.trace ^ 2 - 4 by linarith)
    nlinarith [hs]

theorem disc_ge_four_iff {x : ℝ} (hx : 0 ≤ x) : 4 ≤ (-1 - x) ^ 2 ↔ 1 ≤ x := by
  constructor
  · intro h; nlinarith
  · intro h; nlinarith

/-! ### 7. Route R1 (transfer-matrix powers) is not the Rydberg ladder -/

theorem geometric_ne_rydberg : ¬ ∃ r : ℝ, ∀ n : ℕ, 1 ≤ n →
    r ^ (n - 1) = 1 / (n : ℝ) ^ 2 := by
  rintro ⟨r, hr⟩
  have h2 := hr 2 (by norm_num)
  have h3 := hr 3 (by norm_num)
  norm_num at h2 h3
  rw [h2] at h3
  norm_num at h3

/-! ### 8. Closed-form onsets -/

/-- The figure-eight `4₁ = Th(3,2)` is confined iff `h⁴ + 2h² ≥ 1`, i.e. `h² ≥ √2 − 1`. -/
theorem fourOne_feasible_iff {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (y : H3Block → ℝ) (hy : 0 < y .std) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow 2) ↔ 1 ≤ (hOf q ^ 2) ^ 2 + 2 * hOf q ^ 2 := by
  have hq : 0 < q := by linarith
  obtain ⟨_, t2, _, _, _⟩ := hoefsmitVtx_traces hq1 hbr
  rw [hoefsmitH3_vertexPow_iff hq y 2, t2]
  exact ⟨fun h => by have := h hy; linarith, fun h _ => by linarith⟩

theorem sq_add_two_mul_ge_one_iff {x : ℝ} (hx : 0 ≤ x) :
    1 ≤ x ^ 2 + 2 * x ↔ Real.sqrt 2 - 1 ≤ x := by
  have h2 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have hs := Real.sqrt_nonneg 2
  constructor
  · intro h; nlinarith [sq_nonneg (x + 1 - Real.sqrt 2), sq_nonneg (x + 1 + Real.sqrt 2)]
  · intro h; nlinarith

theorem sq_add_two_mul_le_two_iff {x : ℝ} (hx : 0 ≤ x) :
    x ^ 2 + 2 * x ≤ 2 ↔ x ≤ Real.sqrt 3 - 1 := by
  have h3 := Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have hs := Real.sqrt_nonneg 3
  constructor
  · intro h; nlinarith [sq_nonneg (x + 1 - Real.sqrt 3)]
  · intro h; nlinarith

/-- The general onset: for `k = 3m + 2`, at `θ = 2π/3 + π/(6k)` the power `V^k` sits on the
boundary of reading 3, so its onset is `h² = −1 − 2 cos(2π/3 + π/(6k))`. -/
theorem onset_closed_form {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b) (m : ℕ)
    (hx : hOf q ^ 2 = -1 - 2 * Real.cos (2 * Real.pi / 3 + Real.pi / (6 * (3 * m + 2 : ℕ))))
    (y : H3Block → ℝ) (hy : 0 < y .std) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow (3 * m + 2)) := by
  set δ : ℝ := Real.pi / (6 * (3 * m + 2 : ℕ))
  have hθ : 2 * Real.cos (2 * Real.pi / 3 + δ) = -1 - hOf q ^ 2 := by rw [hx]; ring
  rw [vertexPow_feasible_iff_cos hq1 hbr hθ y hy]
  have hk : ((3 * m + 2 : ℕ) : ℝ) * δ = Real.pi / 6 := by
    have : ((3 * m + 2 : ℕ) : ℝ) ≠ 0 := by positivity
    simp only [δ]; field_simp
  rw [knot_boundary_at_onset hk]

/-- At `k = 2` the closed form is `√2 − 1`: `−1 − 2 cos(3π/4) = √2 − 1`. -/
theorem onset_two_eq : -1 - 2 * Real.cos (2 * Real.pi / 3 + Real.pi / (6 * 2)) =
    Real.sqrt 2 - 1 := by
  have : 2 * Real.pi / 3 + Real.pi / (6 * 2) = Real.pi - Real.pi / 4 := by ring
  rw [this, Real.cos_pi_sub, Real.cos_pi_div_four]
  ring

/-! ### 9. Pair edges (polynomial part)

The (5,1) and (4,2) characters of the bonded pair `(3,3,m)` in `H₆` were recovered exactly as
polynomials in `x = h²` (probe `nucleon_pair_edge_exact_probe.py`):
`χ_(5,1)(3,3,2) = −(1+x)²(2x² + 6x − 5)` and `χ_(4,2)(3,3,1) = −(1+x)²(x² + 4x − 1)`.
The lemmas below give the exact edges of those polynomials; the `H₆` characters themselves are
not formalised here. -/

theorem pair_two_edge {x : ℝ} (hx : 0 ≤ x) :
    0 ≤ -(1 + x) ^ 2 * (2 * x ^ 2 + 6 * x - 5) ↔ x ≤ (Real.sqrt 19 - 3) / 2 := by
  have h19 := Real.sq_sqrt (show (0 : ℝ) ≤ 19 by norm_num)
  have hs := Real.sqrt_nonneg 19
  have hp : 0 < (1 + x) ^ 2 := by positivity
  have key : 0 ≤ -(1 + x) ^ 2 * (2 * x ^ 2 + 6 * x - 5) ↔ 2 * x ^ 2 + 6 * x - 5 ≤ 0 := by
    constructor
    · intro h; by_contra hc; push_neg at hc; nlinarith [mul_pos hp hc]
    · intro h; nlinarith [mul_nonpos_iff.mpr (Or.inl ⟨hp.le, h⟩)]
  rw [key]
  constructor
  · intro h; nlinarith [sq_nonneg (2 * x + 3 - Real.sqrt 19)]
  · intro h; nlinarith

theorem pair_one_edge {x : ℝ} (hx : 0 ≤ x) :
    0 ≤ -(1 + x) ^ 2 * (x ^ 2 + 4 * x - 1) ↔ x ≤ Real.sqrt 5 - 2 := by
  have h5 := Real.sq_sqrt (show (0 : ℝ) ≤ 5 by norm_num)
  have hs := Real.sqrt_nonneg 5
  have hp : 0 < (1 + x) ^ 2 := by positivity
  have key : 0 ≤ -(1 + x) ^ 2 * (x ^ 2 + 4 * x - 1) ↔ x ^ 2 + 4 * x - 1 ≤ 0 := by
    constructor
    · intro h; by_contra hc; push_neg at hc; nlinarith [mul_pos hp hc]
    · intro h; nlinarith [mul_nonpos_iff.mpr (Or.inl ⟨hp.le, h⟩)]
  rw [key]
  constructor
  · intro h; nlinarith [sq_nonneg (x + 2 - Real.sqrt 5)]
  · intro h; nlinarith

/-- The ordering of the closed-form edges: `√5 − 2 < √2 − 1 < (√19 − 3)/2 < √3 − 1 < 1`. -/
theorem edges_ordered :
    Real.sqrt 5 - 2 < Real.sqrt 2 - 1 ∧ Real.sqrt 2 - 1 < (Real.sqrt 19 - 3) / 2 ∧
      (Real.sqrt 19 - 3) / 2 < Real.sqrt 3 - 1 ∧ Real.sqrt 3 - 1 < 1 := by
  have h2 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have h3 := Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have h5 := Real.sq_sqrt (show (0 : ℝ) ≤ 5 by norm_num)
  have h19 := Real.sq_sqrt (show (0 : ℝ) ≤ 19 by norm_num)
  have s2 := Real.sqrt_nonneg 2
  have s3 := Real.sqrt_nonneg 3
  have s5 := Real.sqrt_nonneg 5
  have s19 := Real.sqrt_nonneg 19
  refine ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith [sq_nonneg (Real.sqrt 2 - Real.sqrt 5),
    sq_nonneg (Real.sqrt 19 - 2 * Real.sqrt 2), sq_nonneg (Real.sqrt 19 - 2 * Real.sqrt 3),
    mul_pos (by norm_num : (0:ℝ) < 1) (by norm_num : (0:ℝ) < 1)]

end QOU.Mass.GammaGammaStageLadder
