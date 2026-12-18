/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Order.CompleteLatticeIntervals
import Mathlib.Order.FixedPoints
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic

/-!
# The self-consistent tower star formula: a gap equation on the untruncated tower

Bean `qou-377n` (Λ/f_π option B, audit `2026-12-13-cal-to-force-scale-map.md` §12d).
`prop:vertex-operator-tower-graph` computes the traced inverse of a pivot on a block `μ` as the
Kron reduction `∑_{λ = μ + □} (y_λ/y_μ) Δ_{μλ}⁻¹` of the Bratteli star at `μ`. Making it
self-consistent, the leaf pivot `Δ_{μλ}` is shifted by the traced inverse `s_λ` one level up:

  `s_μ = ∑_{λ ∈ ch μ} p_{μλ} (Δ_{μλ} − s_λ)⁻¹`,

a Stieltjes continued fraction along the whole tower. Here the tower is an arbitrary locally
finite graph (`ch μ` a finite set of children), so nothing depends on where it is cut.

* `selfEnergy`: the map, over any commutative ring, the inverse written as `Ring.inverse` (over
  `ℝ` it is `p_{μλ} / (Δ_{μλ} − s_λ)`, `selfEnergy_real_apply`).
* `exists_least_fixedPoint`: if the conductances out of each vertex sum to at most `1` (for the
  Markov weights they sum to exactly `1`, since `y_μ = ∑_λ y_λ`) and every pivot is `≥ 2`, the
  untruncated tower has a least fixed point in `[0, 1]` (Knaster–Tarski).
* `fixedPoint_unique`, `iterate_tendsto`: if every pivot is `≥ D > 2`, that fixed point is the
  only one in `[0, 1]`, and the truncations `T^[k] s₀` (any start in the box, in particular the
  tower cut at depth `k` with zero boundary) approach it within `((D − 1)⁻²)^k`. So the cut depth
  is not a free parameter in the limit: this answers the hazard named in §12d. The limit
  statement `iterate_tendsto` is the archimedean step, in
  `QOU.Transcendental.QuantumObservableUniverses.TowerGapEquation.IterateTendsto`; this module
  keeps the bound `iterate_dist_le` it rests on. Importers import both.

Existence uses completeness of `ℝ`; the map itself is algebraic. No measured value enters; the
pivots and conductances are hypotheses. Whether the fixed point is a dimensionless number to set
against `Λ/f_π` is not addressed here (step 3 of the bean).

-- Ref: [wall1948] H. S. Wall, *Analytic Theory of Continued Fractions*, Ch. IV (positive
--   definite continued fractions; Stieltjes type)
-- Ref: [tarski1955] A. Tarski, Pacific J. Math. 5 (1955) 285–309 (lattice fixed points)
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverses.TowerGapEquation

open Finset

variable {V : Type*}

/-- The self-consistent star map `s ↦ (μ ↦ ∑_{λ ∈ ch μ} p_{μλ} / (Δ_{μλ} − s_λ))`, over any
commutative ring, with the inverse of the shifted pivot written as `Ring.inverse`. -/
noncomputable def selfEnergy {K : Type*} [CommRing K] (ch : V → Finset V) (p Δ : V → V → K)
    (s : V → K) : V → K :=
  fun μ => ∑ l ∈ ch μ, p μ l * Ring.inverse (Δ μ l - s l)

/-- Over `ℝ`, `Ring.inverse` is the ordinary inverse, so the map is the sum of quotients. -/
theorem selfEnergy_real_apply (ch : V → Finset V) (p Δ : V → V → ℝ) (s : V → ℝ) (μ : V) :
    selfEnergy ch p Δ s μ = ∑ l ∈ ch μ, p μ l / (Δ μ l - s l) := by
  simp only [selfEnergy, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Admissible data: nonnegative conductances summing to at most `1`, pivots at least `D`. -/
structure Admissible (ch : V → Finset V) (p Δ : V → V → ℝ) (D : ℝ) : Prop where
  p_nonneg : ∀ μ l, 0 ≤ p μ l
  p_sum_le : ∀ μ, ∑ l ∈ ch μ, p μ l ≤ 1
  pivot_ge : ∀ μ, ∀ l ∈ ch μ, D ≤ Δ μ l

/-- The box `[0, 1]^V`. -/
def InBox (s : V → ℝ) : Prop := ∀ μ, 0 ≤ s μ ∧ s μ ≤ 1

section

variable {ch : V → Finset V} {p Δ : V → V → ℝ} {D : ℝ}

theorem selfEnergy_inBox (h : Admissible ch p Δ D) (hD : 2 ≤ D) {s : V → ℝ} (hs : InBox s) :
    InBox (selfEnergy ch p Δ s) := by
  intro μ
  rw [selfEnergy_real_apply]
  have hterm : ∀ l ∈ ch μ, 0 ≤ p μ l / (Δ μ l - s l) ∧ p μ l / (Δ μ l - s l) ≤ p μ l := by
    intro l hl
    have h1 : 1 ≤ Δ μ l - s l := by linarith [h.pivot_ge μ l hl, (hs l).2]
    refine ⟨div_nonneg (h.p_nonneg μ l) (by linarith), ?_⟩
    rw [div_le_iff₀ (by linarith)]
    nlinarith [h.p_nonneg μ l]
  refine ⟨sum_nonneg fun l hl => (hterm l hl).1, ?_⟩
  exact (sum_le_sum fun l hl => (hterm l hl).2).trans (h.p_sum_le μ)

theorem selfEnergy_mono (h : Admissible ch p Δ D) (hD : 2 ≤ D) {s s' : V → ℝ}
    (hs' : InBox s') (hle : ∀ l, s l ≤ s' l) (μ : V) :
    selfEnergy ch p Δ s μ ≤ selfEnergy ch p Δ s' μ := by
  rw [selfEnergy_real_apply, selfEnergy_real_apply]
  refine sum_le_sum fun l hl => ?_
  have h1 : 1 ≤ Δ μ l - s' l := by linarith [h.pivot_ge μ l hl, (hs' l).2]
  exact div_le_div_of_nonneg_left (h.p_nonneg μ l) (by linarith) (by linarith [hle l])

/-- **Contraction.** On the box, the map shrinks sup-distances by `(D − 1)⁻²`. -/
theorem selfEnergy_contract (h : Admissible ch p Δ D) (hD : 2 ≤ D) {s s' : V → ℝ}
    (hs : InBox s) (hs' : InBox s') {M : ℝ} (hM : ∀ l, |s l - s' l| ≤ M) (μ : V) :
    |selfEnergy ch p Δ s μ - selfEnergy ch p Δ s' μ| ≤ M / (D - 1) ^ 2 := by
  have hM0 : 0 ≤ M := (abs_nonneg _).trans (hM μ)
  have hD1 : 0 < (D - 1) ^ 2 := pow_pos (by linarith) 2
  rw [selfEnergy_real_apply, selfEnergy_real_apply, ← sum_sub_distrib]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  have hterm : ∀ l ∈ ch μ,
      |p μ l / (Δ μ l - s l) - p μ l / (Δ μ l - s' l)| ≤ p μ l * (M / (D - 1) ^ 2) := by
    intro l hl
    have ha : D - 1 ≤ Δ μ l - s l := by linarith [h.pivot_ge μ l hl, (hs l).2]
    have hb : D - 1 ≤ Δ μ l - s' l := by linarith [h.pivot_ge μ l hl, (hs' l).2]
    have ha0 : 0 < Δ μ l - s l := by linarith
    have hb0 : 0 < Δ μ l - s' l := by linarith
    have e : p μ l / (Δ μ l - s l) - p μ l / (Δ μ l - s' l) =
        p μ l * (s l - s' l) / ((Δ μ l - s l) * (Δ μ l - s' l)) := by
      rw [div_sub_div _ _ ha0.ne' hb0.ne']; ring
    rw [e, abs_div, abs_mul, abs_of_nonneg (h.p_nonneg μ l),
      abs_of_pos (mul_pos ha0 hb0), mul_div_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (h.p_nonneg μ l)
    rw [div_le_div_iff₀ (mul_pos ha0 hb0) hD1]
    have hprod : (D - 1) ^ 2 ≤ (Δ μ l - s l) * (Δ μ l - s' l) := by
      rw [pow_two]; exact mul_le_mul ha hb (by linarith) (by linarith)
    calc |s l - s' l| * (D - 1) ^ 2 ≤ M * (D - 1) ^ 2 :=
          mul_le_mul_of_nonneg_right (hM l) hD1.le
      _ ≤ M * ((Δ μ l - s l) * (Δ μ l - s' l)) := mul_le_mul_of_nonneg_left hprod hM0
  refine (sum_le_sum hterm).trans ?_
  rw [← sum_mul]
  have hc : 0 ≤ M / (D - 1) ^ 2 := div_nonneg hM0 hD1.le
  calc (∑ l ∈ ch μ, p μ l) * (M / (D - 1) ^ 2) ≤ 1 * (M / (D - 1) ^ 2) :=
        mul_le_mul_of_nonneg_right (h.p_sum_le μ) hc
    _ = M / (D - 1) ^ 2 := one_mul _

theorem iterate_inBox (h : Admissible ch p Δ D) (hD : 2 ≤ D) {s : V → ℝ} (hs : InBox s) :
    ∀ k : ℕ, InBox ((selfEnergy ch p Δ)^[k] s)
  | 0 => hs
  | k + 1 => by
    rw [Function.iterate_succ_apply']
    exact selfEnergy_inBox h hD (iterate_inBox h hD hs k)

/-- Iterates from any point of the box approach a fixed point in the box geometrically. -/
theorem iterate_dist_le (h : Admissible ch p Δ D) (hD : 2 ≤ D) {s s₀ : V → ℝ}
    (hs : InBox s) (hfix : selfEnergy ch p Δ s = s) (hs₀ : InBox s₀) :
    ∀ (k : ℕ) (μ : V), |(selfEnergy ch p Δ)^[k] s₀ μ - s μ| ≤ ((D - 1) ^ 2)⁻¹ ^ k
  | 0, μ => by
    simp only [Function.iterate_zero, id, pow_zero]
    rw [abs_le]; constructor <;> linarith [(hs μ).1, (hs μ).2, (hs₀ μ).1, (hs₀ μ).2]
  | k + 1, μ => by
    rw [Function.iterate_succ_apply']
    conv_lhs => rw [← hfix]
    have := selfEnergy_contract h hD (iterate_inBox h hD hs₀ k) hs
      (iterate_dist_le h hD hs hfix hs₀ k) μ
    rw [pow_succ, ← div_eq_mul_inv]; exact this

/-- **Uniqueness.** With every pivot `≥ D > 2`, the box holds at most one fixed point. -/
theorem fixedPoint_unique (h : Admissible ch p Δ D) (hD : 2 < D) {s s' : V → ℝ}
    (hs : InBox s) (hfix : selfEnergy ch p Δ s = s)
    (hs' : InBox s') (hfix' : selfEnergy ch p Δ s' = s') : s' = s := by
  funext μ
  have hc0 : 0 ≤ ((D - 1) ^ 2)⁻¹ := by positivity
  have hc1 : ((D - 1) ^ 2)⁻¹ < 1 := by
    apply inv_lt_one_of_one_lt₀; nlinarith
  have hb : ∀ k : ℕ, |s' μ - s μ| ≤ ((D - 1) ^ 2)⁻¹ ^ k := by
    intro k
    have := iterate_dist_le h hD.le hs hfix hs' k μ
    rwa [Function.iterate_fixed hfix'] at this
  have hlim := tendsto_pow_atTop_nhds_zero_of_lt_one hc0 hc1
  have h0 : |s' μ - s μ| ≤ 0 := ge_of_tendsto' hlim hb
  have := abs_nonpos_iff.mp h0
  linarith

instance : Fact ((0 : ℝ) ≤ 1) := ⟨zero_le_one⟩

/-- The self-energy map as a monotone self-map of the complete lattice `V → [0, 1]`. -/
noncomputable def boxMap (h : Admissible ch p Δ D) (hD : 2 ≤ D) :
    (V → Set.Icc (0 : ℝ) 1) →o (V → Set.Icc (0 : ℝ) 1) where
  toFun b μ := ⟨selfEnergy ch p Δ (fun l => (b l : ℝ)) μ,
    selfEnergy_inBox h hD (fun l => ⟨(b l).2.1, (b l).2.2⟩) μ⟩
  monotone' b b' hbb' μ := by
    show selfEnergy ch p Δ (fun l => (b l : ℝ)) μ ≤ selfEnergy ch p Δ (fun l => (b' l : ℝ)) μ
    exact selfEnergy_mono h hD (fun l => ⟨(b' l).2.1, (b' l).2.2⟩) (fun l => hbb' l) μ

/-- **Existence on the untruncated tower.** With conductances summing to at most `1` and every
pivot `≥ 2`, there is a fixed point in `[0, 1]^V`, and it is the least one there. -/
theorem exists_least_fixedPoint (h : Admissible ch p Δ D) (hD : 2 ≤ D) :
    ∃ s : V → ℝ, InBox s ∧ selfEnergy ch p Δ s = s ∧
      ∀ s' : V → ℝ, InBox s' → selfEnergy ch p Δ s' = s' → ∀ μ, s μ ≤ s' μ := by
  set f := boxMap h hD
  refine ⟨fun μ => (f.lfp μ : ℝ), fun μ => ⟨(f.lfp μ).2.1, (f.lfp μ).2.2⟩, ?_, ?_⟩
  · funext μ
    have := congrFun (OrderHom.map_lfp f) μ
    exact congrArg Subtype.val this
  · intro s' hs' hfix' μ
    let b' : V → Set.Icc (0 : ℝ) 1 := fun l => ⟨s' l, hs' l⟩
    have hb' : f b' = b' := by
      funext l; apply Subtype.ext; show selfEnergy ch p Δ s' l = s' l; rw [hfix']
    exact OrderHom.lfp_le_fixed f hb' μ

/-! ### The graph-Laplacian pivot has no fixed point on a branching tower

Kron reduction of the graph Laplacian pivots on the vertex degree. In the star at `μ`, the leaf
`λ` has conductance `1` to its own children and `p_{μλ}` to `μ`, so its pivot is `1 + p_{μλ}`,
which lies in `(1, 2]`, below the bound of `exists_least_fixedPoint`. The next theorem shows the
bound is not an artefact of the proof: with this pivot, a tower that branches once (a vertex with
two children of positive conductance, which itself has a parent) has no fixed point with all
shifted pivots positive. -/

theorem lowerBound_laplacian (ch : V → Finset V) (p : V → V → ℝ) (hp : ∀ μ l, 0 ≤ p μ l)
    (hsum : ∀ μ, ∑ l ∈ ch μ, p μ l = 1) (s : V → ℝ)
    (hfix : selfEnergy ch p (fun μ l => 1 + p μ l) s = s)
    (hpos : ∀ μ, ∀ l ∈ ch μ, 0 < 1 + p μ l - s l) :
    ∀ (k : ℕ) (μ : V), (k : ℝ) / (k + 1) ≤ s μ
  | 0, μ => by
    rw [← hfix, selfEnergy_real_apply]
    simp only [Nat.cast_zero, zero_div]
    exact sum_nonneg fun l hl => div_nonneg (hp μ l) (hpos μ l hl).le
  | k + 1, μ => by
    have ih := lowerBound_laplacian ch p hp hsum s hfix hpos k
    have hk : (0 : ℝ) < 2 - (k : ℝ) / (k + 1) := by
      rw [sub_pos, div_lt_iff₀ (by positivity)]; linarith
    rw [← hfix, selfEnergy_real_apply]
    have hterm : ∀ l ∈ ch μ, p μ l / (2 - (k : ℝ) / (k + 1)) ≤ p μ l / (1 + p μ l - s l) := by
      intro l hl
      have hpl : p μ l ≤ 1 := by
        rw [← hsum μ]; exact single_le_sum (fun j _ => hp μ j) hl
      exact div_le_div_of_nonneg_left (hp μ l) (hpos μ l hl) (by linarith [ih l])
    refine le_trans ?_ (sum_le_sum hterm)
    rw [show ∑ l ∈ ch μ, p μ l / (2 - (k : ℝ) / (k + 1)) =
        (∑ l ∈ ch μ, p μ l) / (2 - (k : ℝ) / (k + 1)) by
      simp only [div_eq_mul_inv, ← sum_mul], hsum μ]
    rw [div_le_div_iff₀ (by positivity) hk]
    push_cast
    have hk1 : (k : ℝ) + 1 ≠ 0 := by positivity
    have e : ((k : ℝ) + 1) * (2 - (k : ℝ) / (k + 1)) = 1 * ((k : ℝ) + 1 + 1) := by
      rw [mul_sub, mul_div_cancel₀ _ hk1]; ring
    exact e.le

theorem one_le_laplacian (ch : V → Finset V) (p : V → V → ℝ) (hp : ∀ μ l, 0 ≤ p μ l)
    (hsum : ∀ μ, ∑ l ∈ ch μ, p μ l = 1) (s : V → ℝ)
    (hfix : selfEnergy ch p (fun μ l => 1 + p μ l) s = s)
    (hpos : ∀ μ, ∀ l ∈ ch μ, 0 < 1 + p μ l - s l) (μ : V) : 1 ≤ s μ := by
  by_contra h
  push_neg at h
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.mpr h)
  have := lowerBound_laplacian ch p hp hsum s hfix hpos k μ
  have hk1 : (k : ℝ) + 1 ≠ 0 := by positivity
  have e : (k : ℝ) / (k + 1) = 1 - 1 / (k + 1) := by
    rw [eq_sub_iff_add_eq, ← add_div, div_self hk1]
  linarith

/-- **No fixed point for the Laplacian pivot.** If some vertex `μ₀` has a parent and two distinct
children of positive conductance, the self-consistent equation with pivot `1 + p_{μλ}` has no
solution keeping every shifted pivot positive. -/
theorem laplacian_no_fixedPoint (ch : V → Finset V) (p : V → V → ℝ) (hp : ∀ μ l, 0 ≤ p μ l)
    (hsum : ∀ μ, ∑ l ∈ ch μ, p μ l = 1) (s : V → ℝ)
    (hfix : selfEnergy ch p (fun μ l => 1 + p μ l) s = s)
    (hpos : ∀ μ, ∀ l ∈ ch μ, 0 < 1 + p μ l - s l)
    {ν μ₀ l₁ l₂ : V} (hpar : μ₀ ∈ ch ν) (h1 : l₁ ∈ ch μ₀) (h2 : l₂ ∈ ch μ₀) (hne : l₁ ≠ l₂)
    (hp1 : 0 < p μ₀ l₁) (hp2 : 0 < p μ₀ l₂) : False := by
  classical
  have hone := one_le_laplacian ch p hp hsum s hfix hpos
  have hge1 : ∀ l ∈ ch μ₀, 0 < p μ₀ l → 1 ≤ p μ₀ l / (1 + p μ₀ l - s l) := by
    intro l hl hpl
    rw [le_div_iff₀ (hpos μ₀ l hl)]; linarith [hone l]
  have hsub : ({l₁, l₂} : Finset V) ⊆ ch μ₀ := by
    intro x hx; simp only [mem_insert, mem_singleton] at hx; rcases hx with rfl | rfl <;> assumption
  have hs2 : 2 ≤ s μ₀ := by
    rw [← hfix, selfEnergy_real_apply]
    refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg hsub
      (fun l hl _ => div_nonneg (hp μ₀ l) (hpos μ₀ l hl).le))
    rw [sum_pair hne]
    linarith [hge1 l₁ h1 hp1, hge1 l₂ h2 hp2]
  have hpν : p ν μ₀ ≤ 1 := by rw [← hsum ν]; exact single_le_sum (fun j _ => hp ν j) hpar
  linarith [hpos ν μ₀ hpar]

end

end QOU.QuantumObservableUniverses.TowerGapEquation
