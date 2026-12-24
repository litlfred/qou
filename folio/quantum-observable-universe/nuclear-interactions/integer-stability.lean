import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.Positivity


/-!
# QOU.Archimedean.integer_stability — exact integer minimiser of the binding energy

At fixed mass number `A = Z + N`, the nuclear binding energy is a convex
quadratic in the proton number `p`,

  `E(p) = α(A) p² − γ p + δ(A)`,  `α(A) > 0`,

so it attains its continuous minimum at `p*(A) = γ / (2 α(A))`.  Strict convexity
forces the integer minimiser to be one of the two integers nearest `p*` — there
is no approximation error.

LaTeX label: `prop:integer-stability`

## References
- [leitner2026] Ch. 6, §3
-/

namespace QOU.Archimedean

/-- The binding energy as a function of the proton number `p` at fixed mass
    number, `E(p) = α p² − γ p + δ` (`def:stable-nucleus`). -/
noncomputable def bindingEnergy (α γ δ p : ℝ) : ℝ := α * p ^ 2 - γ * p + δ

/-- The continuous optimum `p*(A) = γ / (2 α)`. -/
noncomputable def continuousOptimum (α γ : ℝ) : ℝ := γ / (2 * α)

/-- **Completing the square.**  `E(p) = α (p − p*)² + (δ − γ²/4α)`, exhibiting the
    vertex of the parabola at `p* = γ/(2α)`. -/
theorem bindingEnergy_vertex_form (α γ δ p : ℝ) (hα : α ≠ 0) :
    bindingEnergy α γ δ p
      = α * (p - continuousOptimum α γ) ^ 2 + (δ - γ ^ 2 / (4 * α)) := by
  unfold bindingEnergy continuousOptimum
  field_simp
  ring

/-- **Convex-quadratic stability of the proton number.**

    For `α > 0` the binding energy `E(p) = α p² − γ p + δ` attains its global
    minimum at the continuous optimum `p* = γ/(2α)`, i.e. `E(p*) ≤ E(p)` for
    every real `p`, with equality iff `p = p*`.  Strict convexity then forces the
    integer minimiser to lie in `{⌊p*⌋, ⌈p*⌉}` — the exactness asserted in the
    narrative statement. -/
-- Ref: [leitner2026] Ch. 6, §3
theorem integer_stability (α γ δ : ℝ) (hα : 0 < α) (p : ℝ) :
    bindingEnergy α γ δ (continuousOptimum α γ) ≤ bindingEnergy α γ δ p := by
  rw [bindingEnergy_vertex_form α γ δ p (ne_of_gt hα),
      bindingEnergy_vertex_form α γ δ (continuousOptimum α γ) (ne_of_gt hα)]
  have hsq : (0 : ℝ) ≤ α * (p - continuousOptimum α γ) ^ 2 :=
    mul_nonneg (le_of_lt hα) (sq_nonneg _)
  nlinarith [hsq]

/-- Strict version: away from the vertex the binding energy is strictly larger,
    which is what makes the integer minimiser one of the two nearest integers. -/
-- Ref: [leitner2026] Ch. 6, §3
theorem integer_stability_strict (α γ δ : ℝ) (hα : 0 < α) (p : ℝ)
    (hp : p ≠ continuousOptimum α γ) :
    bindingEnergy α γ δ (continuousOptimum α γ) < bindingEnergy α γ δ p := by
  rw [bindingEnergy_vertex_form α γ δ p (ne_of_gt hα),
      bindingEnergy_vertex_form α γ δ (continuousOptimum α γ) (ne_of_gt hα)]
  have hne : p - continuousOptimum α γ ≠ 0 := sub_ne_zero.mpr hp
  have hpos : (0 : ℝ) < α * (p - continuousOptimum α γ) ^ 2 :=
    mul_pos hα (by positivity)
  nlinarith [hpos]

/-! ### The integer minimiser and the instantiation at the liquid-drop coefficients -/

/-- Difference of two values of the convex quadratic:
    `E(x) − E(y) = (x − y)(α(x + y) − γ)`. -/
theorem bindingEnergy_sub (α γ δ x y : ℝ) :
    bindingEnergy α γ δ x - bindingEnergy α γ δ y = (x - y) * (α * (x + y) - γ) := by
  unfold bindingEnergy; ring

/-- **Integer minimiser.**  For `α > 0` and integers `lo ≤ p* ≤ hi`, the minimum of
    `E` over the integers of `[lo, hi]` is attained at `⌊p*⌋` or `⌈p*⌉`, and every
    integer minimiser on `[lo, hi]` is one of these two. -/
theorem integer_minimiser (α γ δ : ℝ) (hα : 0 < α) (lo hi : ℤ)
    (hlo : (lo : ℝ) ≤ continuousOptimum α γ) (hhi : continuousOptimum α γ ≤ hi) :
    (∃ m : ℤ, (m = ⌊continuousOptimum α γ⌋ ∨ m = ⌈continuousOptimum α γ⌉) ∧ lo ≤ m ∧ m ≤ hi ∧
        ∀ p : ℤ, lo ≤ p → p ≤ hi → bindingEnergy α γ δ m ≤ bindingEnergy α γ δ p) ∧
    (∀ m : ℤ, lo ≤ m → m ≤ hi →
        (∀ p : ℤ, lo ≤ p → p ≤ hi → bindingEnergy α γ δ m ≤ bindingEnergy α γ δ p) →
        m = ⌊continuousOptimum α γ⌋ ∨ m = ⌈continuousOptimum α γ⌉) := by
  set ps := continuousOptimum α γ with hps
  have hγ : γ = 2 * α * ps := by
    rw [hps]; unfold continuousOptimum; field_simp
  set f := ⌊ps⌋
  set c := ⌈ps⌉
  have hf : (f : ℝ) ≤ ps := Int.floor_le ps
  have hc : ps ≤ (c : ℝ) := Int.le_ceil ps
  have hflo : lo ≤ f := Int.le_floor.mpr hlo
  have hchi : c ≤ hi := Int.ceil_le.mpr hhi
  have hfc : f ≤ c := Int.floor_le_ceil ps
  -- below the floor: strictly worse than the floor
  have below : ∀ p : ℤ, p < f → bindingEnergy α γ δ f < bindingEnergy α γ δ p := by
    intro p hp
    have hp' : (p : ℝ) + 1 ≤ f := by exact_mod_cast hp
    have h := bindingEnergy_sub α γ δ (p : ℝ) (f : ℝ)
    have : 0 < ((p : ℝ) - f) * (α * ((p : ℝ) + f) - γ) := by
      rw [hγ]
      have e : ((p : ℝ) - f) * (α * ((p : ℝ) + f) - 2 * α * ps)
          = α * (((f : ℝ) - p) * ((ps - p) + (ps - f))) := by ring
      rw [e]; apply mul_pos hα; apply mul_pos <;> linarith
    linarith
  -- above the ceiling: strictly worse than the ceiling
  have above : ∀ p : ℤ, c < p → bindingEnergy α γ δ c < bindingEnergy α γ δ p := by
    intro p hp
    have hp' : (c : ℝ) + 1 ≤ p := by exact_mod_cast hp
    have h := bindingEnergy_sub α γ δ (p : ℝ) (c : ℝ)
    have : 0 < ((p : ℝ) - c) * (α * ((p : ℝ) + c) - γ) := by
      rw [hγ]
      have e : ((p : ℝ) - c) * (α * ((p : ℝ) + c) - 2 * α * ps)
          = α * (((p : ℝ) - c) * ((p - ps) + (c - ps))) := by ring
      rw [e]; apply mul_pos hα; apply mul_pos <;> linarith
    linarith
  -- every integer is at least the smaller of the two candidate values
  have lower : ∀ p : ℤ, min (bindingEnergy α γ δ f) (bindingEnergy α γ δ c)
      ≤ bindingEnergy α γ δ p := by
    intro p
    rcases lt_or_ge p f with h1 | h1
    · exact (min_le_left _ _).trans (below p h1).le
    rcases lt_or_ge c p with h2 | h2
    · exact (min_le_right _ _).trans (above p h2).le
    -- f ≤ p ≤ c and c ≤ f + 1, so p = f or p = c
    have hcf : c ≤ f + 1 := Int.ceil_le_floor_add_one ps
    rcases (show p = f ∨ p = c by omega) with rfl | rfl
    · exact min_le_left _ _
    · exact min_le_right _ _
  refine ⟨?_, ?_⟩
  · rcases le_total (bindingEnergy α γ δ f) (bindingEnergy α γ δ c) with h | h
    · refine ⟨f, Or.inl rfl, hflo, hfc.trans hchi, fun p _ _ => ?_⟩
      have := lower p; rwa [min_eq_left h] at this
    · refine ⟨c, Or.inr rfl, hflo.trans hfc, hchi, fun p _ _ => ?_⟩
      have := lower p; rwa [min_eq_right h] at this
  · intro m _ _ hmin
    by_contra hne
    push_neg at hne
    rcases lt_or_gt_of_ne hne.1 with h1 | h1
    · have := hmin f hflo (hfc.trans hchi)
      linarith [below m h1]
    · have h2 : c < m := by
        rcases lt_or_gt_of_ne hne.2 with h | h
        · have : c ≤ f + 1 := Int.ceil_le_floor_add_one ps
          omega
        · exact h
      have := hmin c (hflo.trans hfc) hchi
      linarith [above m h2]

/-- **Statement of `prop:integer-stability`.**  Let `A ≥ 1`, `a_C, a_A > 0`, and let
    `t > 0` with `t³ = A` (so `t = A^{1/3}`, `t² = A^{2/3}`).  Put
    `α(A) = a_C/t + 4a_A/A` and `γ = 4a_A`.  Then

    1. for every `p`, `a_C p²/t + a_A (A − 2p)²/A + δ₀ = α p² − γ p + δ(A)` with
       `δ(A) = a_A A + δ₀` independent of `p` (any `p`-independent `δ₀`);
    2. `α(A) > 0`, so `E` is strictly convex in `p`;
    3. `p*(A) = γ/(2α(A)) = A / (2 + (a_C/(2a_A)) A^{2/3})`, and `0 < p*(A) < A/2`;
    4. the minimum of `E(·, A)` over `p ∈ {0, 1, …, A}` is attained at `⌊p*⌋` or
       `⌈p*⌉`, and every minimiser over `{0, …, A}` is one of these two. -/
theorem integer_stability_statement (A : ℕ) (hA : 1 ≤ A) (aC aA t δ₀ : ℝ)
    (hC : 0 < aC) (hAA : 0 < aA) (ht : 0 < t) (ht3 : t ^ 3 = A) :
    let α := aC / t + 4 * aA / A
    let γ := 4 * aA
    (∀ p : ℝ, aC * p ^ 2 / t + aA * ((A : ℝ) - 2 * p) ^ 2 / A + δ₀
        = bindingEnergy α γ (aA * A + δ₀) p) ∧
    0 < α ∧
    continuousOptimum α γ = (A : ℝ) / (2 + aC / (2 * aA) * t ^ 2) ∧
    0 < continuousOptimum α γ ∧ continuousOptimum α γ < (A : ℝ) / 2 ∧
    (∃ m : ℤ, (m = ⌊continuousOptimum α γ⌋ ∨ m = ⌈continuousOptimum α γ⌉) ∧ 0 ≤ m ∧
        m ≤ A ∧ ∀ p : ℤ, 0 ≤ p → p ≤ A →
          bindingEnergy α γ (aA * A + δ₀) m ≤ bindingEnergy α γ (aA * A + δ₀) p) ∧
    (∀ m : ℤ, 0 ≤ m → m ≤ A →
        (∀ p : ℤ, 0 ≤ p → p ≤ A →
          bindingEnergy α γ (aA * A + δ₀) m ≤ bindingEnergy α γ (aA * A + δ₀) p) →
        m = ⌊continuousOptimum α γ⌋ ∨ m = ⌈continuousOptimum α γ⌉) := by
  intro α γ
  have hA0 : (0 : ℝ) < A := by exact_mod_cast hA
  have hα : 0 < α := by positivity
  have hopt : continuousOptimum α γ = (A : ℝ) / (2 + aC / (2 * aA) * t ^ 2) := by
    simp only [continuousOptimum, α, γ]
    rw [← ht3]
    field_simp
    ring
  have hden : 0 < 2 + aC / (2 * aA) * t ^ 2 := by positivity
  have hpos : 0 < continuousOptimum α γ := by rw [hopt]; positivity
  have hlt : continuousOptimum α γ < (A : ℝ) / 2 := by
    rw [hopt, div_lt_div_iff₀ hden (by norm_num)]
    have : 0 < aC / (2 * aA) * t ^ 2 := by positivity
    nlinarith
  have hlo : ((0 : ℤ) : ℝ) ≤ continuousOptimum α γ := by push_cast; exact hpos.le
  have hhi : continuousOptimum α γ ≤ ((A : ℤ) : ℝ) := by push_cast; linarith
  obtain ⟨h1, h2⟩ := integer_minimiser α γ (aA * A + δ₀) hα 0 A hlo hhi
  refine ⟨fun p => ?_, hα, hopt, hpos, hlt, h1, h2⟩
  simp only [bindingEnergy, α, γ]
  field_simp
  ring

end QOU.Archimedean
