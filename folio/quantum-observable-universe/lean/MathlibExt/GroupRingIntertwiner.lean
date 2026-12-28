/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.Order.Group.Int
import Mathlib.Algebra.Group.TypeTags.Hom
import Mathlib.Data.Finset.Max

/-!
# Group elements of different degree have no intertwiner in the group ring

Let `deg : G → ℤ` be a homomorphism and let `u, v` be elements of `G` with `deg u ≠ deg v`.
If `X * u = v * X` in the group ring `R[G]`, then `X = 0`.

The equation says that the coefficients of `X` are constant along `g ↦ v g u⁻¹`. This step changes
the degree by `deg v - deg u`, which is never zero, so a non-zero coefficient would repeat in
infinitely many degrees. But `X` has finitely many non-zero coefficients.

`R` is any semiring; no zero-divisor hypothesis is needed, because `u` and `v` are invertible.
-/

namespace MathlibExt.GroupRingIntertwiner

variable {R G : Type*} [Semiring R] [Group G]

/-- An intertwiner has the same coefficient at `g` and at `v g u⁻¹`. -/
theorem apply_step {u v : G} {X : MonoidAlgebra R G}
    (h : X * MonoidAlgebra.single u 1 = MonoidAlgebra.single v 1 * X) (g : G) :
    X (v * g * u⁻¹) = X g := by
  have h' := congrArg (fun Y : MonoidAlgebra R G => Y (v * g)) h
  beta_reduce at h'
  rw [MonoidAlgebra.mul_single_apply, MonoidAlgebra.single_mul_apply, mul_one, one_mul,
    inv_mul_cancel_left] at h'
  exact h'

/-- **No intertwiner upwards.** If `v` has larger degree than `u`, then `X u = v X` forces `X = 0`. -/
theorem eq_zero_of_deg_lt (deg : G →* Multiplicative ℤ) {u v : G}
    (huv : (deg u).toAdd < (deg v).toAdd) {X : MonoidAlgebra R G}
    (h : X * MonoidAlgebra.single u 1 = MonoidAlgebra.single v 1 * X) : X = 0 := by
  by_contra hX
  obtain ⟨g, hg, hmax⟩ := X.support.exists_max_image (fun g => (deg g).toAdd)
    (Finsupp.support_nonempty_iff.mpr hX)
  have hmem : v * g * u⁻¹ ∈ X.support := by
    rw [Finsupp.mem_support_iff, apply_step h]
    exact Finsupp.mem_support_iff.mp hg
  have := hmax _ hmem
  simp only [map_mul, map_inv, toAdd_mul, toAdd_inv] at this
  omega

/-- **No intertwiner.** If `u` and `v` have different degrees, then `X u = v X` forces `X = 0`. -/
theorem eq_zero_of_deg_ne (deg : G →* Multiplicative ℤ) {u v : G}
    (huv : (deg u).toAdd ≠ (deg v).toAdd) {X : MonoidAlgebra R G}
    (h : X * MonoidAlgebra.single u 1 = MonoidAlgebra.single v 1 * X) : X = 0 := by
  rcases lt_or_gt_of_ne huv with hlt | hgt
  · exact eq_zero_of_deg_lt deg hlt h
  · refine eq_zero_of_deg_lt deg⁻¹ (u := u) (v := v) ?_ h
    simpa using hgt

end MathlibExt.GroupRingIntertwiner
