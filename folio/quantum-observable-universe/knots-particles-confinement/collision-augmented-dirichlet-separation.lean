/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.ElectricalCollisionSaddle

/-!
# Content-Block Formalisation: `prop:collision-augmented-dirichlet-separation`

Conjunction witness packaging complementary-slackness tie flatness, quadratic Dirichlet separation,
and minimax-vs-average / parallel-cut composition from `ToricConicOpt.ElectricalCollisionSaddle`.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Optimization.CollisionBarrier
open QOU.Optimization.LagrangianCollisionFlow
open ToricConicOpt.ElectricalCollisionSaddle

/-! ## The two-peak ripple `(0, 6, 2, 6, 0)` as a collision gap

The library records the ripple only as arithmetic (`(6 + 0 + 4 + 0)/4 < max 6 6 < 6 + 4`). Here the
minimax barrier `6` is derived as the collision gap of the five-state path `0 ↔ 1 ↔ 2 ↔ 3 ↔ 4`
with heights `(0, 6, 2, 6, 0)`: every walk leaving `0` passes through `1`. -/

section Ripple

/-- The path graph `0 ↔ 1 ↔ 2 ↔ 3 ↔ 4`. -/
def rippleAdj (i j : Fin 5) : Prop := (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i

/-- The ripple heights `(0, 6, 2, 6, 0)`. -/
def rippleH : Fin 5 → ℕ := ![0, 6, 2, 6, 0]

/-- The endpoints are the confined states. -/
def rippleConf (i : Fin 5) : Prop := i = 0 ∨ i = 4

/-- Every walk from `0` that leaves `0` passes through state `1`, so its ceiling is at least
`h 1`. -/
lemma ripple_reach_ceiling {L : ℕ} {y : Fin 5} (hr : Reach rippleAdj rippleH L 0 y) :
    y ≠ 0 → rippleH 1 ≤ L := by
  induction hr with
  | refl => intro h; exact absurd rfl h
  | @tail b c _hab hbc ih =>
      intro _
      by_cases hb : b = 0
      · subst hb
        rcases hbc with ⟨hadj, _, hcL⟩
        have hc1 : c = 1 := by
          rcases hadj with h | h
          · exact Fin.ext (by simpa using h.symm)
          · exact absurd h (by simp)
        subst hc1; exact hcL
      · exact ih hb

theorem ripple_allowed_six : Allowed rippleAdj rippleH rippleConf 6 0 4 := by
  refine ⟨Or.inl rfl, Or.inr rfl, ?_⟩
  have st : ∀ i j : Fin 5, (i : ℕ) + 1 = j → rippleH i ≤ 6 → rippleH j ≤ 6 →
      Within rippleAdj rippleH (rippleH 0 + 6) i j :=
    fun i j h hi hj => ⟨Or.inl h, by simpa [rippleH] using hi, by simpa [rippleH] using hj⟩
  exact Relation.ReflTransGen.tail (Relation.ReflTransGen.tail (Relation.ReflTransGen.tail
    (Relation.ReflTransGen.single (st 0 1 rfl (by decide) (by decide)))
    (st 1 2 rfl (by decide) (by decide))) (st 2 3 rfl (by decide) (by decide)))
    (st 3 4 rfl (by decide) (by decide))

theorem ripple_connected : ∃ E, Allowed rippleAdj rippleH rippleConf E 0 4 :=
  ⟨6, ripple_allowed_six⟩

/-- **The ripple barrier is the maximum, not the mean or the sum.** On `(0, 6, 2, 6, 0)` the
collision gap from `0` to `4` is `6`, strictly between the mean rise over the four steps
`(6 + 0 + 4 + 0)/4 = 5/2` and the sum of positive rises `6 + 4 = 10`. -/
theorem ripple_gap_eq_six :
    gap 0 4 ripple_connected = 6 ∧ ((6 + 0 + 4 + 0 : ℚ) / 4 < 6) ∧ (6 < 6 + 4) := by
  refine ⟨le_antisymm ((allowed_iff_gap_le ripple_connected 6).1 ripple_allowed_six) ?_,
    by norm_num, by norm_num⟩
  have hall := (allowed_iff_gap_le ripple_connected _).2 le_rfl
  have := ripple_reach_ceiling hall.2.2 (by decide)
  simpa [rippleH] using this

end Ripple

/-- **Complementary-slackness tie flatness and quadratic Dirichlet separation of confined basins
(`prop:collision-augmented-dirichlet-separation`).** -/
theorem collision_augmented_dirichlet_separation :
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}
       (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) (w : ι → K),
      (∀ s, 0 ≤ w s) → (∑ s, w s = 1) →
      (∀ j, 0 ≤ μ j) → (∀ j, 0 ≤ ∑ s, w s * χ s j) →
      dual c χ μ ≤ ∑ s, w s * c s ∧
        (∑ s, w s * c s = dual c χ μ →
          ∀ s₀, 0 < w s₀ → linLagr c χ μ s₀ = dual c χ μ ∧ Active c χ μ s₀)) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {ι : Type*} [DecidableEq ι] {m : ℕ}
       (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K)
       {s_conf : ι} (_hconf : ∀ j, 0 ≤ χ s_conf j)
       (U : Finset ι) (_hU : ∀ u ∈ U, ∃ j, χ u j < 0)
       {ρ : K} (_hρ : rhoMinSeparate c χ μ s_conf U < ρ),
      augHeight c χ μ ρ s_conf = linLagr c χ μ s_conf ∧
        ∀ u ∈ U, augHeight c χ μ ρ s_conf < augHeight c χ μ ρ u) ∧
    -- (2, first bullet) on a confined state the penalty vanishes: `H = L` for every `ρ`
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {ι : Type*} {m : ℕ} (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) (ρ : K) {s : ι},
      (∀ j, 0 ≤ χ s j) → augHeight c χ μ ρ s = linLagr c χ μ s) ∧
    -- (2, first bullet, second half) zero character vector: `H = c`
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {ι : Type*} {m : ℕ} (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) (ρ : K) {s : ι},
      (∀ j, χ s j = 0) → augHeight c χ μ ρ s = c s) ∧
    -- (2, second bullet) every unconfined state is lifted strictly above `g(μ)` for `ρ > 0`
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}
       (c : ι → K) (χ : ι → Fin m → K) (μ : Fin m → K) {ρ : K} {s : ι},
      (∃ j, χ s j < 0) → 0 < ρ → dual c χ μ < augHeight c χ μ ρ s) ∧
    (∀ (h : Fin 3 → ℕ) (Confined : Fin 3 → Prop) (h0 : Confined 0) (h2 : Confined 2),
      gap (Adj := twoStepAdj) (h := h) (Confined := Confined) 0 2
        (twoStep_connected h Confined h0 h2) = max (h 1 - h 0) (h 2 - h 0)) ∧
    -- (3) the barrier `(0, 10, 0)`: gap `10`, mean step rise `5 < 10`
    (let hEx : Fin 3 → ℕ := ![0, 10, 0]
     let cEx : Fin 3 → Prop := fun i => i = 0 ∨ i = 2
     gap (Adj := twoStepAdj) (h := hEx) (Confined := cEx) 0 2
       (twoStep_connected hEx cEx (Or.inl rfl) (Or.inr rfl)) = 10 ∧
     ((hEx 1 - hEx 0) + (hEx 2 - hEx 1)) / 2 <
       gap (Adj := twoStepAdj) (h := hEx) (Confined := cEx) 0 2
         (twoStep_connected hEx cEx (Or.inl rfl) (Or.inr rfl))) ∧
    -- (3) the ripple `(0, 6, 2, 6, 0)`: gap `6`, between mean `5/2` and sum `10`
    (gap 0 4 ripple_connected = 6 ∧ ((6 + 0 + 4 + 0 : ℚ) / 4 < 6) ∧ (6 < 6 + 4)) ∧
    (∀ {R : Type*} [CommRing R] {E : Type*} [DecidableEq E]
       (C C₁ C₂ : Finset E) (_hdisj : Disjoint C₁ C₂) (c b : E → R) (φ₁ φ₀ : R),
      (∑ e ∈ C, c e * (φ₁ - φ₀) ^ 2 = (∑ e ∈ C, c e) * (φ₁ - φ₀) ^ 2) ∧
        (∑ e ∈ C₁ ∪ C₂, b e = (∑ e ∈ C₁, b e) + (∑ e ∈ C₂, b e))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, sequential_gap_eq_max_and_avg_counterexample.{0, 0}.2.2.1,
    ripple_gap_eq_six, ?_⟩
  · intro K _ _ _ ι _ _ m c χ μ w hw_nn hw_sum hμ_nn hprim
    exact complementary_slackness_ties_fractional_support c χ μ w hw_nn hw_sum hμ_nn hprim
  · intro K _ _ _ ι _ m c χ μ s_conf hconf U hU ρ hρ
    exact augmented_dirichlet_strictly_separates_confined c χ μ hconf U hU hρ
  · intro K _ _ _ ι m c χ μ ρ s hconf
    exact augHeight_eq_linLagr_of_confined c χ μ ρ hconf
  · intro K _ _ _ ι m c χ μ ρ s hz
    exact augHeight_eq_cost_of_zero_char c χ μ ρ hz
  · intro K _ _ _ ι _ _ m c χ μ ρ s hu hρ
    exact augmented_dirichlet_strictly_lifts_unconfined.2.1 c χ μ hu hρ
  · exact sequential_gap_eq_max_and_avg_counterexample.{0, 0}.2.1
  · intro R _ E _ C C₁ C₂ hdisj c b φ₁ φ₀
    have hp := parallel_cut_cost_eq_sum C C₁ C₂ hdisj c b φ₁ φ₀
    exact ⟨hp.1, hp.2.2⟩

end QOU.Confinement
