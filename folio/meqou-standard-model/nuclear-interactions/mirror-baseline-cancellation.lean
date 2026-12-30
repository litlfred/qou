import QOU.BraidsAndKnots.DeltaLambdaExponentKeystone

/-!
# Co-Located Complete Proof Bundle for `prop:mirror-baseline-cancellation`

Bundles every clause of [`prop:mirror-baseline-cancellation`](mirror-baseline-cancellation.md) and
[`mirror-baseline-cancellation-proof.md`](mirror-baseline-cancellation-proof.md) into a single
division-free, zero-`ℝ` theorem `mirror_baseline_cancellation_complete`:

1. **Crossing statistics of the atomic braid word (`1 ≤ Z + N`):**
   `σ + σ⁻¹ = 10A - 2`, `avg = 2A + 1`, and `w = σ - σ⁻¹ = 4Z` (`A = Z + N`).
2. **Mirror invariance of both bar-even statistics:**
   `(σ + σ⁻¹)(Z, N) = (σ + σ⁻¹)(N, Z)` and `avg(Z, N) = avg(N, Z)`.
3. **Bar-odd writhe difference and uniqueness:**
   `w(Z, N) - w(N, Z) = 4(Z - N)`; among the three crossing statistics
   `(σ + σ⁻¹, avg, w)`, writhe (`i = 2`) is the unique statistic that distinguishes mirror pairs,
   and every affine combination of the three statistics over `[CommRing R]` has mirror difference
   `c₃ * (4 * (Z - N))`, determined solely by its writhe coordinate `c₃`.
4. **Exact mirror baseline cancellation over any `[AddCommGroup K]`:**
   for any `f(Z, N) = β(Z + N) + ζ(Z - N)`, `f(Z, N) - f(N, Z) = ζ(Z - N) - ζ(N - Z)`.

-- Ref: [leitner2026] prop:mirror-baseline-cancellation — content block
-/

namespace QOU.BraidKnot

/-- Enumeration of the three crossing statistics of the atomic braid word over `ℤ`:
`0 ↦ σ + σ⁻¹ = 10(Z + N) - 2`, `1 ↦ avg = 2(Z + N) + 1`, `2 ↦ w = 4Z`. -/
def atomicCrossingStatistic : Fin 3 → Nat → Nat → Int
  | 0, Z, N => (protonCrossings Z N + neutronCrossings Z N : Nat)
  | 1, Z, N => (2 * (Z + N) + 1 : Nat)
  | 2, Z, N => (atomWrithe Z N : Nat)

/-- Among the three crossing statistics `(σ + σ⁻¹, avg, w)`, the writhe (`2 : Fin 3`) is the
unique statistic that is not mirror-invariant on `1 ≤ Z + N`. -/
theorem writhe_unique_distinguishing_statistic :
    ∃! i : Fin 3, ¬ (∀ Z N : Nat, 1 ≤ Z + N →
      atomicCrossingStatistic i Z N = atomicCrossingStatistic i N Z) := by
  refine ⟨2, ?_, ?_⟩
  · intro hall
    have h10 := hall 1 0 (by omega)
    simp [atomicCrossingStatistic, atomWrithe, protonCrossings, neutronCrossings] at h10
  · intro i hi
    fin_cases i
    · exfalso
      apply hi
      intro Z N hZN
      simp only [atomicCrossingStatistic]
      exact_mod_cast crossing_sum_mirror_invariant Z N hZN
    · exfalso
      apply hi
      intro Z N _
      simp only [atomicCrossingStatistic]
      exact_mod_cast averaged_count_mirror_invariant Z N
    · rfl

/-- Over any `[CommRing R]`, every affine combination of the three crossing statistics has mirror
difference determined exclusively by the writhe coefficient `c₃`. -/
theorem affine_crossing_statistic_mirror_difference
    {R : Type*} [CommRing R] (c₀ c₁ c₂ c₃ : R) (Z N : Nat) :
    let S := fun a b : Nat =>
      c₀ + c₁ * (10 * ((a : R) + (b : R)) - 2) +
        c₂ * (2 * ((a : R) + (b : R)) + 1) + c₃ * (4 * (a : R))
    S Z N - S N Z = c₃ * (4 * ((Z : R) - (N : R))) := by
  dsimp only
  ring

/-- **Complete Theorem Bundle for `prop:mirror-baseline-cancellation`.** -/
theorem mirror_baseline_cancellation_complete :
    -- 1. Explicit formulas, mirror-invariance of bar-even statistics, and writhe mirror difference
    (∀ Z N : Nat, 1 ≤ Z + N →
      protonCrossings Z N + neutronCrossings Z N = 10 * (Z + N) - 2 ∧
      atomWrithe Z N = 4 * Z ∧
      protonCrossings Z N + neutronCrossings Z N =
        protonCrossings N Z + neutronCrossings N Z ∧
      2 * (Z + N) + 1 = 2 * (N + Z) + 1 ∧
      (atomWrithe Z N : Int) - (atomWrithe N Z : Int) = 4 * ((Z : Int) - (N : Int))) ∧
    -- 2. Writhe is the unique distinguishing statistic among the three crossing statistics
    (∃! i : Fin 3, ¬ (∀ Z N : Nat, 1 ≤ Z + N →
      atomicCrossingStatistic i Z N = atomicCrossingStatistic i N Z)) ∧
    -- 3. Any affine combination's mirror difference depends solely on the writhe coordinate
    (∀ (R : Type) [CommRing R] (c₀ c₁ c₂ c₃ : R) (Z N : Nat),
      (c₀ + c₁ * (10 * ((Z : R) + (N : R)) - 2) +
        c₂ * (2 * ((Z : R) + (N : R)) + 1) + c₃ * (4 * (Z : R))) -
      (c₀ + c₁ * (10 * ((N : R) + (Z : R)) - 2) +
        c₂ * (2 * ((N : R) + (Z : R)) + 1) + c₃ * (4 * (N : R))) =
        c₃ * (4 * ((Z : R) - (N : R)))) ∧
    -- 4. Exact mirror cancellation of any A-dependent baseline in any abelian group K
    (∀ (K : Type) [AddCommGroup K] (baseline : Nat → K) (zCorr : Int → K) (f : Nat → Nat → K),
      (∀ a b : Nat, f a b = baseline (a + b) + zCorr ((a : Int) - (b : Int))) →
      ∀ Z N : Nat,
        f Z N - f N Z = zCorr ((Z : Int) - (N : Int)) - zCorr ((N : Int) - (Z : Int))) := by
  refine ⟨?_, writhe_unique_distinguishing_statistic, ?_, ?_⟩
  · intro Z N hZN
    exact ⟨crossing_sum_cancels Z N hZN,
      atomWrithe_eq_four_Z Z N hZN,
      crossing_sum_mirror_invariant Z N hZN,
      averaged_count_mirror_invariant Z N,
      atomWrithe_mirror_difference Z N hZN⟩
  · intro R _ c₀ c₁ c₂ c₃ Z N
    exact affine_crossing_statistic_mirror_difference c₀ c₁ c₂ c₃ Z N
  · intro K _ baseline zCorr f hf Z N
    exact mirror_baseline_cancels baseline zCorr f hf Z N

end QOU.BraidKnot
