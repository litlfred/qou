import QOU.Transcendental.MathlibExt.RationalPlus.ToCoverProj

/-!
# RationalPlus: `piTensor_coverProj_bijective`

* `kHurewicz`: **The rational Hurewicz map** `k ⊗ K_n(R) → H_n(GL(R); k)`, for `n ≥ 2`.
* `piTensor_coverProj_bijective`

Archimedean step: T3 `piTensor_coverProj_bijective`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

variable [Algebra ℚ k] [IsSemisimpleRing k] (hk : Function.Surjective (algebraMap ℚ k))

/-- **The rational Hurewicz map** `k ⊗ K_n(R) → H_n(GL(R); k)`, for `n ≥ 2`. -/
noncomputable def kHurewicz (n : ℕ) : k ⊗[ℤ] Additive (KGroupSucc R (n + 1)) →ₗ[k]
    groupHomology (Rep.trivial k (stableGL R) k) (n + 2) :=
  (plusSpace.homologyEquiv k (stableGL R) (n + 2)).toLinearMap ∘ₗ
    hurewiczPi k (bglPlus R) (plusSpace.pt (stableGL R)) n

omit [Algebra ℚ k] [IsSemisimpleRing k] in
theorem piTensor_coverProj_bijective {e : bglCover R}
    (he : plusSpace.coverProj (stableGL R) e = plusSpace.pt (stableGL R)) (n : ℕ) :
    Function.Bijective (piTensor k (plusSpace.coverProj (stableGL R)) he n) :=
  piTensor_bijective k _ he n (plusSpace.bijective_coverProj (stableGL R) he)

end KTheory
