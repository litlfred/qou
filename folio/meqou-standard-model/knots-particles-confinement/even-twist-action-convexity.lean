import Mathlib.Tactic

/-!
# QOU.ParticleInteractions.EvenTwistActionConvexity — `prop:even-twist-action-convexity`

The trace of the even-twist torus-link braid `σ^{2k}` on two strands is a
three-term recurrence in `k`, and so is convex in `k` whenever it is positive.

Setting. `R` is a commutative ring, `q, qi ∈ R` with `q * qi = 1` (the unit `q`
and its inverse, written as a pair, ring-first), `A` is an `R`-algebra, `T ∈ A`
satisfies the Hecke quadratic relation `T * T = (q - qi) • T + 1`, and
`tr : A →ₗ[R] R` is any `R`-linear functional (a Markov trace, the categorical
trace of a rigid category, or any other linear trace).

Results.

* `sq_hecke_quadratic`: `X := T * T` satisfies `X * X = (q^2 + qi^2) • X - 1`
  (its eigenvalues are `q²` and `q⁻²`).
* `even_twist_trace_recurrence`: with `f k := tr (T^(2k))`,
  `f (k+2) + f k = (q^2 + qi^2) * f (k+1)`.
* `even_twist_trace_second_difference`:
  `f (k+2) + f k - 2 * f (k+1) = (q - qi)^2 * f (k+1)`.
* `even_twist_triple_excess`: for the genus window `k ∈ {2,3,4}`,
  `f 2 + f 3 + f 4 - 3 * f 3 = (q - qi)^2 * f 3`.
* `even_twist_triple_excess_pos` (archimedean, over `ℝ`): if `q ≠ qi` and
  `f 3 > 0` then the triple `{T(2,4), T(2,6), T(2,8)}` has strictly larger
  total trace than three copies of `T(2,6)`.

No measured value enters. Mathlib-only, standalone.

LaTeX label: `prop:even-twist-action-convexity`.
-/

namespace QOU.ParticleInteractions.EvenTwistActionConvexity

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The square `X = T²` of a Hecke generator satisfies the quadratic
relation with eigenvalues `q²`, `q⁻²`. -/
theorem sq_hecke_quadratic (q qi : R) (hq : q * qi = 1) (T : A)
    (hT : T * T = (q - qi) • T + 1) :
    (T * T) * (T * T) = (q ^ 2 + qi ^ 2) • (T * T) - 1 := by
  have key : q ^ 2 + qi ^ 2 = (q - qi) ^ 2 + 2 := by
    have : (q - qi) ^ 2 + 2 = q ^ 2 + qi ^ 2 - 2 * (q * qi) + 2 := by ring
    rw [this, hq]; ring
  have hTTT : T * ((q - qi) • T + 1) = (q - qi) • ((q - qi) • T + 1) + T := by
    rw [mul_add, mul_one, mul_smul_comm, hT]
  rw [key, hT, add_mul, one_mul, smul_mul_assoc, hTTT]
  module

/-- Even-twist traces `f k = tr (T^(2k))`. -/
def evenTwistTrace (tr : A →ₗ[R] R) (T : A) (k : ℕ) : R := tr (T ^ (2 * k))

/-- **Three-term recurrence.** -/
theorem even_twist_trace_recurrence (q qi : R) (hq : q * qi = 1) (T : A)
    (hT : T * T = (q - qi) • T + 1) (tr : A →ₗ[R] R) (k : ℕ) :
    evenTwistTrace tr T (k + 2) + evenTwistTrace tr T k
      = (q ^ 2 + qi ^ 2) * evenTwistTrace tr T (k + 1) := by
  have hX := sq_hecke_quadratic q qi hq T hT
  have hpow : ∀ n : ℕ, T ^ (2 * n) = (T * T) ^ n := fun n => by
    rw [pow_mul, sq]
  have step : (T * T) ^ (k + 2) + (T * T) ^ k
      = (q ^ 2 + qi ^ 2) • (T * T) ^ (k + 1) := by
    have : (T * T) ^ (k + 2) = (T * T) ^ k * ((T * T) * (T * T)) := by
      rw [pow_add, sq]
    rw [this, hX, mul_sub, mul_one, mul_smul_comm, ← pow_succ]
    abel
  unfold evenTwistTrace
  rw [hpow, hpow, hpow, ← map_add, step, map_smul, smul_eq_mul]

/-- **Second difference.** Convexity identity. -/
theorem even_twist_trace_second_difference (q qi : R) (hq : q * qi = 1) (T : A)
    (hT : T * T = (q - qi) • T + 1) (tr : A →ₗ[R] R) (k : ℕ) :
    evenTwistTrace tr T (k + 2) + evenTwistTrace tr T k
        - 2 * evenTwistTrace tr T (k + 1)
      = (q - qi) ^ 2 * evenTwistTrace tr T (k + 1) := by
  rw [even_twist_trace_recurrence q qi hq T hT tr k]
  have : (q - qi) ^ 2 = q ^ 2 + qi ^ 2 - 2 * (q * qi) := by ring
  rw [this, hq]; ring

/-- **The genus window `{2,3,4}` against three copies of `k = 3`.** -/
theorem even_twist_triple_excess (q qi : R) (hq : q * qi = 1) (T : A)
    (hT : T * T = (q - qi) • T + 1) (tr : A →ₗ[R] R) :
    evenTwistTrace tr T 2 + evenTwistTrace tr T 3 + evenTwistTrace tr T 4
        - 3 * evenTwistTrace tr T 3
      = (q - qi) ^ 2 * evenTwistTrace tr T 3 := by
  have h := even_twist_trace_second_difference q qi hq T hT tr 2
  rw [← h]; ring

/-- **Archimedean step.** Over `ℝ`, if `q ≠ qi` and `f 3 > 0`, three copies
of `T(2,6)` have strictly smaller total trace than the triple. -/
theorem even_twist_triple_excess_pos {A : Type*} [Ring A] [Algebra ℝ A]
    (q qi : ℝ) (hq : q * qi = 1) (hne : q ≠ qi) (T : A)
    (hT : T * T = (q - qi) • T + 1) (tr : A →ₗ[ℝ] ℝ)
    (hpos : 0 < evenTwistTrace tr T 3) :
    3 * evenTwistTrace tr T 3
      < evenTwistTrace tr T 2 + evenTwistTrace tr T 3 + evenTwistTrace tr T 4 := by
  have h := even_twist_triple_excess q qi hq T hT tr
  have hsq : 0 < (q - qi) ^ 2 := by
    have : q - qi ≠ 0 := sub_ne_zero.mpr hne
    positivity
  nlinarith [mul_pos hsq hpos]

/-- **Shortest even twist has least action (archimedean).** Over `ℝ`, if
`q > qi` (so `q > 1` when `q * qi = 1` and `q > 0`), `tr 1 > 0` and `tr T > 0`,
then every `f k` is positive and `f` is strictly increasing. -/
theorem even_twist_trace_strictMono {A : Type*} [Ring A] [Algebra ℝ A]
    (q qi : ℝ) (hq : q * qi = 1) (hgt : qi < q) (T : A)
    (hT : T * T = (q - qi) • T + 1) (tr : A →ₗ[ℝ] ℝ)
    (h1 : 0 < tr 1) (hz : 0 < tr T) :
    ∀ k : ℕ, 0 < evenTwistTrace tr T k ∧
      evenTwistTrace tr T k < evenTwistTrace tr T (k + 1) := by
  have hh : 0 < q - qi := sub_pos.mpr hgt
  have f0 : evenTwistTrace tr T 0 = tr 1 := by simp [evenTwistTrace]
  have f1 : evenTwistTrace tr T 1 = (q - qi) * tr T + tr 1 := by
    simp [evenTwistTrace, pow_two, hT, map_add, map_smul]
  intro k
  induction k with
  | zero =>
    refine ⟨by rw [f0]; exact h1, ?_⟩
    rw [f0, zero_add, f1]; nlinarith [mul_pos hh hz]
  | succ n ih =>
    obtain ⟨hpos, hlt⟩ := ih
    have hd := even_twist_trace_second_difference q qi hq T hT tr n
    have hsq : 0 < (q - qi) ^ 2 := by positivity
    have hpos' : 0 < evenTwistTrace tr T (n + 1) := lt_trans hpos hlt
    refine ⟨hpos', ?_⟩
    nlinarith [mul_pos hsq hpos']

/-- **The two genus sets under the Bring budget.** Three positive genera
`g₁ ≤ g₂ ≤ g₃ ≤ 3` with `g₁ + g₂ + g₃ = 6` are `(1,2,3)` or `(2,2,2)`. -/
theorem bring_budget_three_slots (g₁ g₂ g₃ : ℕ) (h1 : 1 ≤ g₁) (h12 : g₁ ≤ g₂)
    (h23 : g₂ ≤ g₃) (h3 : g₃ ≤ 3) (hs : g₁ + g₂ + g₃ = 6) :
    (g₁ = 1 ∧ g₂ = 2 ∧ g₃ = 3) ∨ (g₁ = 2 ∧ g₂ = 2 ∧ g₃ = 2) := by
  omega

/-- **The electroweak triple is the unique maximiser** of the total even-twist
trace among three positive genera `≤ 3` with total `6`, under the hypotheses of
`even_twist_triple_excess_pos`. -/
theorem ew_triple_unique_maximiser {A : Type*} [Ring A] [Algebra ℝ A]
    (q qi : ℝ) (hq : q * qi = 1) (hne : q ≠ qi) (T : A)
    (hT : T * T = (q - qi) • T + 1) (tr : A →ₗ[ℝ] ℝ)
    (hpos : 0 < evenTwistTrace tr T 3)
    (g₁ g₂ g₃ : ℕ) (h1 : 1 ≤ g₁) (h12 : g₁ ≤ g₂) (h23 : g₂ ≤ g₃) (h3 : g₃ ≤ 3)
    (hs : g₁ + g₂ + g₃ = 6) :
    evenTwistTrace tr T (g₁ + 1) + evenTwistTrace tr T (g₂ + 1) + evenTwistTrace tr T (g₃ + 1)
        ≤ evenTwistTrace tr T 2 + evenTwistTrace tr T 3 + evenTwistTrace tr T 4 ∧
      (evenTwistTrace tr T (g₁ + 1) + evenTwistTrace tr T (g₂ + 1) + evenTwistTrace tr T (g₃ + 1)
        = evenTwistTrace tr T 2 + evenTwistTrace tr T 3 + evenTwistTrace tr T 4 →
        g₁ = 1 ∧ g₂ = 2 ∧ g₃ = 3) := by
  have hx := even_twist_triple_excess_pos q qi hq hne T hT tr hpos
  rcases bring_budget_three_slots g₁ g₂ g₃ h1 h12 h23 h3 hs with
    ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · exact ⟨le_rfl, fun _ => ⟨rfl, rfl, rfl⟩⟩
  · refine ⟨by linarith, fun h => ?_⟩
    exfalso; linarith

/-- **All items of the page.** Over a commutative ring: (1) the quadratic relation of `T²`; (2) the
recurrence of `f k = tr (T^{2k})`; (3) its second difference; (4) the case `k ∈ {2, 3, 4}`. Over the real
numbers: (5) the strict inequality; (6) positivity and strict growth; (7) the two triples of genera, and
the triple `(1, 2, 3)` is the unique maximiser of the total trace. -/
theorem even_twist_action_convexity :
    (∀ {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (q qi : R), q * qi = 1 → ∀ T : A,
      T * T = (q - qi) • T + 1 →
        (T * T) * (T * T) = (q ^ 2 + qi ^ 2) • (T * T) - 1 ∧
        ∀ tr : A →ₗ[R] R,
          (∀ k, evenTwistTrace tr T (k + 2) + evenTwistTrace tr T k
            = (q ^ 2 + qi ^ 2) * evenTwistTrace tr T (k + 1)) ∧
          (∀ k, evenTwistTrace tr T (k + 2) + evenTwistTrace tr T k - 2 * evenTwistTrace tr T (k + 1)
            = (q - qi) ^ 2 * evenTwistTrace tr T (k + 1)) ∧
          evenTwistTrace tr T 2 + evenTwistTrace tr T 3 + evenTwistTrace tr T 4 - 3 * evenTwistTrace tr T 3
            = (q - qi) ^ 2 * evenTwistTrace tr T 3) ∧
    (∀ {A : Type*} [Ring A] [Algebra ℝ A] (q qi : ℝ), q * qi = 1 → ∀ T : A,
      T * T = (q - qi) • T + 1 → ∀ tr : A →ₗ[ℝ] ℝ,
        (q ≠ 1 → q ≠ -1 → 0 < evenTwistTrace tr T 3 →
          3 * evenTwistTrace tr T 3
            < evenTwistTrace tr T 2 + evenTwistTrace tr T 3 + evenTwistTrace tr T 4) ∧
        (qi < q → 0 < tr 1 → 0 < tr T → ∀ k, 0 < evenTwistTrace tr T k ∧
          evenTwistTrace tr T k < evenTwistTrace tr T (k + 1)) ∧
        (q ≠ 1 → q ≠ -1 → 0 < evenTwistTrace tr T 3 → ∀ g₁ g₂ g₃ : ℕ, 1 ≤ g₁ → g₁ ≤ g₂ → g₂ ≤ g₃ → g₃ ≤ 3 →
          g₁ + g₂ + g₃ = 6 →
          evenTwistTrace tr T (g₁ + 1) + evenTwistTrace tr T (g₂ + 1) + evenTwistTrace tr T (g₃ + 1)
              ≤ evenTwistTrace tr T 2 + evenTwistTrace tr T 3 + evenTwistTrace tr T 4 ∧
            (evenTwistTrace tr T (g₁ + 1) + evenTwistTrace tr T (g₂ + 1) + evenTwistTrace tr T (g₃ + 1)
              = evenTwistTrace tr T 2 + evenTwistTrace tr T 3 + evenTwistTrace tr T 4 →
              g₁ = 1 ∧ g₂ = 2 ∧ g₃ = 3))) ∧
    ∀ g₁ g₂ g₃ : ℕ, 1 ≤ g₁ → g₁ ≤ g₂ → g₂ ≤ g₃ → g₃ ≤ 3 → g₁ + g₂ + g₃ = 6 →
      (g₁ = 1 ∧ g₂ = 2 ∧ g₃ = 3) ∨ (g₁ = 2 ∧ g₂ = 2 ∧ g₃ = 2) := by
  have hne : ∀ q qi : ℝ, q * qi = 1 → q ≠ 1 → q ≠ -1 → q ≠ qi := by
    rintro q _ h h1 h2 rfl
    rcases mul_self_eq_one_iff.1 h with h | h
    exacts [h1 h, h2 h]
  exact ⟨fun q qi hq T hT => ⟨sq_hecke_quadratic q qi hq T hT, fun tr =>
      ⟨even_twist_trace_recurrence q qi hq T hT tr, even_twist_trace_second_difference q qi hq T hT tr,
        even_twist_triple_excess q qi hq T hT tr⟩⟩,
    fun q qi hq T hT tr => ⟨fun h1 h2 h => even_twist_triple_excess_pos q qi hq (hne q qi hq h1 h2) T hT tr h,
      fun h h1 h2 => even_twist_trace_strictMono q qi hq h T hT tr h1 h2,
      fun h1 h2 h g₁ g₂ g₃ a b c d e =>
        ew_triple_unique_maximiser q qi hq (hne q qi hq h1 h2) T hT tr h g₁ g₂ g₃ a b c d e⟩,
    bring_budget_three_slots⟩

end QOU.ParticleInteractions.EvenTwistActionConvexity
