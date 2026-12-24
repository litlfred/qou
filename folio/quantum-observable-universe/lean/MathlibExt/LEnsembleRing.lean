/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.PrincipalMinorRing

/-!
# L-ensembles over a commutative ring

The algebraic core of a determinantal point process, over an arbitrary commutative ring `R` (so over
the vacuum ring `k = End(𝟙)`, its quadratic extension `k′`, or a ring of formal series, which is how
Borodin proves the theta-function kernel of the periodic Schur process, arXiv math/0601019, §2).

Let `L` be an endomorphism of a module with a finite basis `e`, and suppose `1 + L` is invertible,
with inverse `U⁻¹`. The `R`-valued weights `det L_S / det (1 + L)` on subsets `S` of the basis
(an L-ensemble) have correlation functions given by the principal minors of the kernel
`K = 1 − (1 + L)⁻¹ = L (1 + L)⁻¹`:

`sum_superset_principalMinor`: `∑_{S ⊇ Y} det L_S = det (1 + L) · det K_Y`.

Proof: the left side is the determinant of the columns `L eⱼ` (`j ∈ Y`), `eⱼ + L eⱼ` (`j ∉ Y`)
(multilinearity), that is of `1 + L − P_Y`; factor out `1 + L`, and what is left,
`1 − (1 + L)⁻¹ P_Y`, has determinant the principal minor of `K` on `Y`.

No division, no limit, no order. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

open Finset

namespace Module.Basis

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]

/-- Columns `L eⱼ` on `Y` and `(1 + L) eⱼ` off `Y`: the sum of the minors of `L` over the
supersets of `Y`. -/
theorem det_piecewise_one_add_eq_sum_superset (e : Basis ι R M) (L : M →ₗ[R] M) (Y : Finset ι) :
    e.det (Y.piecewise (fun j => L (e j)) fun j => e j + L (e j)) =
      ∑ S ∈ univ.filter (Y ⊆ ·), principalMinor e L S := by
  set g : ι → M := Y.piecewise (fun _ => 0) e
  have hcol : Y.piecewise (fun j => L (e j)) (fun j => e j + L (e j)) =
      (fun j => L (e j)) + g := by
    funext j
    by_cases hj : j ∈ Y
    · simp [g, Finset.piecewise_eq_of_mem _ _ _ hj]
    · simp [g, Finset.piecewise_eq_of_notMem _ _ _ hj, add_comm]
  rw [hcol]
  have h2 := e.det.toMultilinearMap.map_add_univ (fun j => L (e j)) g
  simp only [AlternatingMap.coe_multilinearMap] at h2
  rw [h2, ← Finset.sum_filter_add_sum_filter_not univ (Y ⊆ ·)]
  have hzero : ∑ T ∈ univ.filter (fun T => ¬ Y ⊆ T),
      e.det (T.piecewise (fun j => L (e j)) g) = 0 := by
    refine Finset.sum_eq_zero fun T hT => ?_
    obtain ⟨j, hjY, hjT⟩ := Finset.not_subset.mp (Finset.mem_filter.mp hT).2
    exact e.det.map_coord_zero j (by
      simp [Finset.piecewise_eq_of_notMem _ _ _ hjT, g, Finset.piecewise_eq_of_mem _ _ _ hjY])
  rw [hzero, add_zero]
  refine Finset.sum_congr rfl fun T hT => ?_
  have hYT := (Finset.mem_filter.mp hT).2
  have : T.piecewise (fun j => L (e j)) g = T.piecewise (fun j => L (e j)) e := by
    funext j
    by_cases hj : j ∈ T
    · simp [Finset.piecewise_eq_of_mem _ _ _ hj]
    · have hjY : j ∉ Y := fun h => hj (hYT h)
      simp [Finset.piecewise_eq_of_notMem _ _ _ hj, g, Finset.piecewise_eq_of_notMem _ _ _ hjY]
  rw [this, det_piecewise_eq_minor]
  rfl

/-- The correlation functions of an L-ensemble are the principal minors of
`K = 1 − (1 + L)⁻¹`: `∑_{S ⊇ Y} det L_S = det (1 + L) · det K_Y`. -/
theorem sum_superset_principalMinor (e : Basis ι R M) (L : M →ₗ[R] M) (U : (M →ₗ[R] M)ˣ)
    (hU : (U : M →ₗ[R] M) = 1 + L) (Y : Finset ι) :
    ∑ S ∈ univ.filter (Y ⊆ ·), principalMinor e L S =
      LinearMap.det (1 + L) * principalMinor e (1 - ((U⁻¹ : (M →ₗ[R] M)ˣ) : M →ₗ[R] M)) Y := by
  set V : M →ₗ[R] M := ((U⁻¹ : (M →ₗ[R] M)ˣ) : M →ₗ[R] M)
  have hUV : (U : M →ₗ[R] M) * V = 1 := U.mul_inv
  -- the coordinate projection onto `Y`
  set P : M →ₗ[R] M := e.constr R (Y.piecewise e (fun _ => 0))
  have hPe : ∀ j, P (e j) = Y.piecewise e (fun _ => 0) j := fun j => by
    simp [P]
  -- columns of `1 + L − P` and of `1 − V P`
  have h1 : e.det (Y.piecewise (fun j => L (e j)) fun j => e j + L (e j)) =
      LinearMap.det (1 + L - P) := by
    have := e.det_comp (1 + L - P) e
    rw [e.det_self, mul_one] at this
    rw [← this]; congr 1; funext j
    by_cases hj : j ∈ Y
    · simp [hPe, Finset.piecewise_eq_of_mem _ _ _ hj]
    · simp [hPe, Finset.piecewise_eq_of_notMem _ _ _ hj]
  have hfac : 1 + L - P = (U : M →ₗ[R] M) * (1 - V * P) := by
    rw [mul_sub, mul_one, ← mul_assoc, hUV, one_mul, hU]
  have h2 : LinearMap.det (1 - V * P) = principalMinor e (1 - V) Y := by
    have := e.det_comp (1 - V * P) e
    rw [e.det_self, mul_one] at this
    rw [← this, principalMinor, ← det_piecewise_eq_minor]
    congr 1; funext j
    by_cases hj : j ∈ Y
    · simp [hPe, Finset.piecewise_eq_of_mem _ _ _ hj]
    · simp [hPe, Finset.piecewise_eq_of_notMem _ _ _ hj]
  rw [← det_piecewise_one_add_eq_sum_superset, h1, hfac, map_mul, h2, hU]

end Module.Basis
