import QOU.StandardModel.KoideQVersion

/-!
# Backing for `prop:koide-fibre-generation-weight`

Steps 1 to 3 and 5 of the narrative proof, ring-first.

* **Step 1 (the projection algebra).** With `S = u₀ + u₁ + u₂`, the singlet projection
  is `3P₁u = S·(1,1,1)` and the doublet projection is `3P_std u = 3u − S·(1,1,1)`. The
  sector-balance condition `‖3P_std u‖² w_s = ‖3P₁u‖² w_m` expands to
  `9‖u‖² w_s = 3S² (w_s + w_m)` (`balance_expand`), and
  `3‖u‖² − S² = (u₀−u₁)² + (u₁−u₂)² + (u₂−u₀)²` (`three_normSq_sub_sq`), so over an
  ordered ring `S² ≤ 3‖u‖²` (`sq_sum_le_three_normSq`): the quotient is at least `1/3`.
* **Step 2 (the weighting functional).** A cyclic `R`-linear functional on a full
  matrix algebra is `c · trace` (`OpenStrandTraceUniqueness.tracial_eq_smul_trace`).
* **Step 3 (rank two).** `choose n 2 = 1 ↔ n = 2`
  (`KoideQVersion.classical_flip_exterior_rank_two`).
* **Step 5 (the quotient).** With weights `c(n³ − 2n)` and `c·2n` at `n = 2`, the
  balance gives `3‖u‖² = 2S²`, the cleared form of `Q(u) = 2/3`
  (`koide_fibre_generation_weight`).

Base ring: `[CommRing R]`; the only order is in `sq_sum_le_three_normSq`. No division:
`IsUnit (12 * c)` replaces dividing by the common weight.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/koide-fibre-generation-weight.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.KoideFibreGenerationWeight

open Matrix

variable {R : Type*} [CommRing R]

/-- `‖u‖² = u₀² + u₁² + u₂²`. -/
def nsq (u : Fin 3 → R) : R := u 0 ^ 2 + u 1 ^ 2 + u 2 ^ 2

/-- `S = u₀ + u₁ + u₂`. -/
def tot (u : Fin 3 → R) : R := u 0 + u 1 + u 2

/-- `‖3P_std u‖² = Σᵢ (3uᵢ − S)²`. -/
def doubletSq (u : Fin 3 → R) : R :=
  (3 * u 0 - tot u) ^ 2 + (3 * u 1 - tot u) ^ 2 + (3 * u 2 - tot u) ^ 2

/-- `‖3P₁u‖² = 3 S²`. -/
def singletSq (u : Fin 3 → R) : R := 3 * tot u ^ 2

/-- **Step 1.** The sector-balance condition expands to `9‖u‖² w_s = 3S²(w_s + w_m)`. -/
theorem balance_expand (u : Fin 3 → R) (ws wm : R)
    (hbal : doubletSq u * ws = singletSq u * wm) :
    9 * nsq u * ws = 3 * tot u ^ 2 * (ws + wm) := by
  unfold doubletSq singletSq at hbal
  unfold nsq
  unfold tot at *
  linear_combination hbal

/-- **Step 1, the floor.** `3‖u‖² − S²` is a sum of three squares. -/
theorem three_normSq_sub_sq (u : Fin 3 → R) :
    3 * nsq u - tot u ^ 2 = (u 0 - u 1) ^ 2 + (u 1 - u 2) ^ 2 + (u 2 - u 0) ^ 2 := by
  unfold nsq tot; ring

/-- Over an ordered commutative ring, `S² ≤ 3‖u‖²`: the Koide quotient is at least `1/3`. -/
theorem sq_sum_le_three_normSq {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (u : Fin 3 → K) : tot u ^ 2 ≤ 3 * nsq u := by
  have h := three_normSq_sub_sq u
  have : 0 ≤ (u 0 - u 1) ^ 2 + (u 1 - u 2) ^ 2 + (u 2 - u 0) ^ 2 := by positivity
  linarith

/-- **The Koide quotient from a dimension weight at rank two.** Let `c` be any scalar (the
normalisation of a cyclic weight). If the fibre rank `n` satisfies the exterior-rank condition
`choose n 2 = 1`, then `n = 2`; and if the sector weights are the dimension weights
`w_s = c(n³ − 2n)`, `w_m = c · 2n` and `u` satisfies the sector balance, then `3‖u‖² = 2S²`,
i.e. `Q(u) = 2/3`, provided `12c` is a unit. No matrix algebra is used. -/
theorem koide_dimension_weight (c : R) (n : ℕ) (hrank : n.choose 2 = 1)
    (u : Fin 3 → R) (ws wm : R)
    (hws : ws = c * ((n : R) ^ 3 - 2 * n)) (hwm : wm = c * (2 * n))
    (hunit : IsUnit (12 * c))
    (hbal : doubletSq u * ws = singletSq u * wm) :
    n = 2 ∧ 3 * nsq u = 2 * tot u ^ 2 := by
  have hn : n = 2 := (QOU.StandardModel.KoideQVersion.classical_flip_exterior_rank_two n).mp hrank
  refine ⟨hn, ?_⟩
  have h9 := balance_expand u ws wm hbal
  subst hn
  rw [hws, hwm] at h9
  push_cast at h9
  have key : (12 * c) * (3 * nsq u) = (12 * c) * (2 * tot u ^ 2) := by
    linear_combination h9
  exact hunit.mul_left_cancel key

/-- **The Koide quotient from a cyclic weight at rank two.** Let `f` be a cyclic linear
functional on the full matrix algebra `Matrix ι ι R` (the post-transcription
endomorphisms). Then `f = c · trace` with `c = f (E_{i₀ i₀})`, and the conclusions of
`koide_dimension_weight` hold for that `c`. -/
theorem koide_fibre_generation_weight {ι : Type*} [Fintype ι] [DecidableEq ι]
    (f : Matrix ι ι R →ₗ[R] R) (hf : ∀ A B, f (A * B) = f (B * A)) (i₀ : ι)
    (n : ℕ) (hrank : n.choose 2 = 1)
    (u : Fin 3 → R) (ws wm : R)
    (hws : ws = f (single i₀ i₀ 1) * ((n : R) ^ 3 - 2 * n))
    (hwm : wm = f (single i₀ i₀ 1) * (2 * n))
    (hunit : IsUnit (12 * f (single i₀ i₀ 1)))
    (hbal : doubletSq u * ws = singletSq u * wm) :
    (∀ A, f A = f (single i₀ i₀ 1) * A.trace) ∧ n = 2 ∧ 3 * nsq u = 2 * tot u ^ 2 :=
  ⟨QOU.StandardModel.OpenStrandTraceUniqueness.tracial_eq_smul_trace f hf i₀,
    koide_dimension_weight _ n hrank u ws wm hws hwm hunit hbal⟩

end QOU.MassTheory.Backing.KoideFibreGenerationWeight
