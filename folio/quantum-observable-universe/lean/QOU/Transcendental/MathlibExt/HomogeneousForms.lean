import QOU.Transcendental.MathlibExt.HomogeneousForms.PullEq

/-!
# Invariant forms on a homogeneous open set

Let a group `G` act by smooth maps on an open subset `U` of a real normed space, and by
continuous linear maps `σ(g)` on a normed space `F`.  Suppose that the orbit of `p` is `U`, and
let `K` be the stabiliser of `p`.

* An invariant `F`-valued form on `U` is determined by its value at `p`, which is an alternating
  form on `E` fixed by `K`.
* Every alternating form fixed by `K` is the value of an invariant form, if there is a local
  section `s` of `g ↦ g p` near `p` for which `σ(s(x))` and the derivative of `s(x)⁻¹` at `x`
  depend smoothly on `x`.
* Suppose that `G` acts trivially on `F` and that `U` has a point symmetry at `p`: a smooth map
  `U → U` that fixes `p`, has derivative `-1` there, and permutes the maps `x ↦ g x`.  Then every
  invariant form is closed.  On forms of degree `n` the symmetry acts by `(-1)ⁿ`, and `d` raises
  the degree by one and commutes with the symmetry; so `dη = -dη`.

A subgroup `Γ` of `G` leaves the `G`-invariant forms fixed.  So when `Γ` acts properly
discontinuously and `U` is star-shaped, an invariant form has a class in `H^n(Γ; F)`.

* `SmoothForms.SmoothAction.comap`: restriction of the action along a homomorphism `Γ → G`.
* `SmoothForms.SmoothAction.evalEquiv`: invariant forms are the `K`-fixed alternating forms.
* `SmoothForms.SmoothAction.PointSymmetry.d_eq_zero`: invariant forms are closed.

Archimedean step: T3 `SmoothForms.SmoothAction.PointSymmetry.d_eq_zero`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

variable {A σ}

namespace PointSymmetry

variable (S : A.PointSymmetry p)

include S in
/-- If `U` has a point symmetry, then the invariant forms are closed. -/
theorem d_eq_zero (hp : p ∈ U) (ht : ∀ x ∈ U, ∃ g, A.act g p = x) {η : smoothForms F U n}
    (hη : η ∈ (A.formsρ (1 : G →* (F →L[ℝ] F)) n).invariants) : d η = 0 := by
  have hdη : d η ∈ (A.formsρ (1 : G →* (F →L[ℝ] F)) (n + 1)).invariants := fun g =>
    (A.d_formsρ 1 g η).symm.trans (congrArg d (hη g))
  have h := (S.pull_eq hp ht hdη).symm.trans ((d_pull S.contDiffOn S.mapsTo η).symm.trans
    ((congrArg d (S.pull_eq hp ht hη)).trans (map_smul d _ η)))
  have key {M : Type} [AddCommGroup M] [Module ℝ M] {x : M} {c : ℝ} (hc : c ≠ 0)
      (h : (-c) • x = c • x) : x = 0 := by
    rw [neg_smul, neg_eq_iff_add_eq_zero, ← two_smul ℝ, smul_smul] at h
    exact (eq_zero_or_eq_zero_of_smul_eq_zero h).resolve_left (mul_ne_zero two_ne_zero hc)
  rw [pow_succ, mul_neg_one] at h
  exact key (pow_ne_zero n (by norm_num)) h

end PointSymmetry

end SmoothAction

end MathlibExt.SmoothForms
