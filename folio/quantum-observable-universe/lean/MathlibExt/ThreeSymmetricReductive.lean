import MathlibExt.ThreeSymmetricEinstein
import Mathlib.Algebra.Lie.Basic

/-!
# The Lie algebra of a homogeneous nearly Kähler space of dimension 6

Let `𝔤 = 𝔥 ⊕ 𝔪` be a reductive pair whose space `𝔪` carries an invariant nearly Kähler structure of
dimension 6 that is not Kähler. This file proves `𝔤 = 𝔥 + [𝔤, 𝔤]`, in the form that a linear
functional on `𝔤` that vanishes on `𝔥` and on all brackets is zero (`functional_eq_zero`).

In the proof of Lemma 5.1 Butruille uses Myers' theorem and the homotopy sequence of `G → G/H` to
exclude the pairs `(𝔰𝔲(2) ⊕ 3𝔲(1), 0)`, `(6𝔲(1), 0)` and `(𝔰𝔲(3) ⊕ 𝔲(1), 𝔰𝔲(2))`. In each of them
such a functional exists, so `functional_eq_zero` excludes them by algebra.

The pair is given by the maps `ι : 𝔪 → 𝔤` and `π : 𝔤 → 𝔪` with `π ∘ ι = 1`, and `𝔥` is the kernel of
`π`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {R L M : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [AddCommGroup M] [Module R M]

/-- A reductive pair `𝔤 = 𝔥 ⊕ 𝔪`, where `𝔥` is the kernel of `π`. -/
structure IsReductive (ι : M →ₗ[R] L) (π : L →ₗ[R] M) : Prop where
  proj : ∀ x, π (ι x) = x
  lie_mem : ∀ a b, π a = 0 → π b = 0 → π ⁅a, b⁆ = 0
  lie_stable : ∀ a x, π a = 0 → ι (π ⁅a, ι x⁆) = ⁅a, ι x⁆

/-- The action of an element of `𝔤` on `𝔪`. -/
def isotropyAction (ι : M →ₗ[R] L) (π : L →ₗ[R] M) : L →ₗ[R] Module.End R M :=
  LinearMap.mk₂ R (fun a x => π ⁅a, ι x⁆)
    (fun a a' x => by simp only [add_lie, map_add]) (fun c a x => by simp only [smul_lie, map_smul])
    (fun a x x' => by simp only [map_add, lie_add]) (fun c a x => by
      simp only [map_smul, lie_smul])

theorem isotropyAction_apply (ι : M →ₗ[R] L) (π : L →ₗ[R] M) (a : L) (x : M) :
    isotropyAction ι π a x = π ⁅a, ι x⁆ := rfl

/-- The part of `[x, y]` in `𝔥`. -/
def isotropyPart (ι : M →ₗ[R] L) (π : L →ₗ[R] M) (x y : M) : L :=
  ⁅ι x, ι y⁆ - ι (π ⁅ι x, ι y⁆)

/-- The action of the part of `[x, y]` in `𝔥` on `𝔪`. -/
def isotropyCurvature (ι : M →ₗ[R] L) (π : L →ₗ[R] M) : M →ₗ[R] M →ₗ[R] Module.End R M :=
  LinearMap.mk₂ R (fun x y => isotropyAction ι π (isotropyPart ι π x y))
    (fun x x' y => by
      rw [← map_add]; refine congrArg _ ?_; simp only [isotropyPart, map_add, add_lie]; abel)
    (fun c x y => by
      rw [← map_smul]; refine congrArg _ ?_; simp only [isotropyPart, map_smul, smul_lie, smul_sub])
    (fun x y y' => by
      rw [← map_add]; refine congrArg _ ?_; simp only [isotropyPart, map_add, lie_add]; abel)
    (fun c x y => by
      rw [← map_smul]; refine congrArg _ ?_; simp only [isotropyPart, map_smul, lie_smul, smul_sub])

variable {ι : M →ₗ[R] L} {π : L →ₗ[R] M} (hr : IsReductive ι π)
include hr

theorem IsReductive.part_mem (x y : M) : π (isotropyPart ι π x y) = 0 := by
  rw [isotropyPart, map_sub, hr.proj, sub_self]

variable {Λ : M →ₗ[R] Module.End R M} (htor : ∀ x y, Λ x y - Λ y x = π ⁅ι x, ι y⁆)
include htor

omit hr in
/-- The first Bianchi identity, from the Jacobi identity in `𝔤`. -/
theorem bianchi_isotropy (x y z : M) :
    curvature Λ (isotropyCurvature ι π) x y z + curvature Λ (isotropyCurvature ι π) y z x +
      curvature Λ (isotropyCurvature ι π) z x y = 0 := by
  have hD : ∀ x y z, isotropyCurvature ι π x y z =
      π ⁅⁅ι x, ι y⁆, ι z⁆ - (Λ (Λ x y - Λ y x) z - Λ z (Λ x y - Λ y x)) := fun x y z => by
    rw [htor, htor]
    change π ⁅⁅ι x, ι y⁆ - ι (π ⁅ι x, ι y⁆), ι z⁆ = _
    rw [sub_lie, map_sub]
  have hj : π ⁅⁅ι x, ι y⁆, ι z⁆ + π ⁅⁅ι y, ι z⁆, ι x⁆ + π ⁅⁅ι z, ι x⁆, ι y⁆ = 0 := by
    have e : ⁅⁅ι x, ι y⁆, ι z⁆ + ⁅⁅ι y, ι z⁆, ι x⁆ + ⁅⁅ι z, ι x⁆, ι y⁆ = 0 := by
      rw [← lie_skew ⁅ι x, ι y⁆ (ι z), ← lie_skew ⁅ι y, ι z⁆ (ι x), ← lie_skew ⁅ι z, ι x⁆ (ι y),
        ← neg_eq_zero, ← lie_jacobi (ι x) (ι y) (ι z)]
      abel
    rw [← map_add, ← map_add, e, map_zero]
  simp only [curvature_apply, hD, map_sub, LinearMap.sub_apply]
  rw [← neg_eq_zero, ← hj]
  abel

variable {g : LinearMap.BilinForm R M} (hg : ∀ x, (∀ y, g x y = 0) → x = 0)
  (h2 : IsUnit (2 : R)) (hsymm : ∀ x y, g x y = g y x)
  (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
  (hinv : ∀ a x y, π a = 0 → g (π ⁅a, ι x⁆) y = -g x (π ⁅a, ι y⁆))
include hg h2 hsymm hΛ hinv

/-- The Levi-Civita connection is invariant under `𝔥`. -/
theorem IsReductive.connection_invariant {a : L} (ha : π a = 0) (x y : M) :
    π ⁅a, ι (Λ x y)⁆ = Λ (π ⁅a, ι x⁆) y + Λ x (π ⁅a, ι y⁆) := by
  -- the difference `T x y` is skew for `g` in `y` and symmetric in `x, y`
  let A : Module.End R M := isotropyAction ι π a
  have hA : ∀ x, A x = π ⁅a, ι x⁆ := fun _ => rfl
  have hAg : ∀ x y, g (A x) y = -g x (A y) := fun x y => hinv a x y ha
  let T : M → M → M := fun x y => A (Λ x y) - Λ (A x) y - Λ x (A y)
  have hbr : ∀ x y, A (Λ x y - Λ y x) = (Λ (A x) y - Λ y (A x)) + (Λ x (A y) - Λ (A y) x) :=
    fun x y => by
      rw [htor, htor, htor, hA, hA, hA, hr.lie_stable a x ha, hr.lie_stable a y ha, ← map_add,
        ← leibniz_lie]
      have e : ⁅a, ⁅ι x, ι y⁆⁆ = ⁅a, ι (π ⁅ι x, ι y⁆)⁆ + ⁅a, isotropyPart ι π x y⁆ := by
        rw [isotropyPart, lie_sub]; abel
      rw [e, map_add, hr.lie_mem a _ ha (hr.part_mem x y), add_zero]
  have hTs : ∀ x y, T x y = T y x := fun x y => by
    have := hbr x y
    rw [map_sub] at this
    change A (Λ x y) - Λ (A x) y - Λ x (A y) = A (Λ y x) - Λ (A y) x - Λ y (A x)
    rw [← sub_eq_zero, ← sub_eq_zero.2 this]
    abel
  have hTg : ∀ x y z, g (T x y) z = -g (T x z) y := fun x y z => by
    change g (A (Λ x y) - Λ (A x) y - Λ x (A y)) z = -g (A (Λ x z) - Λ (A x) z - Λ x (A z)) y
    simp only [map_sub, LinearMap.sub_apply]
    linear_combination hAg (Λ x y) z - hΛ (A x) y z - hΛ x (A y) z + hAg (Λ x z) y -
      hΛ x (A z) y - hsymm (Λ x y) (A z) + hsymm y (Λ (A x) z) + hsymm (A y) (Λ x z)
  have h0 : T x y = 0 := hg _ fun z => by
    refine h2.mul_right_eq_zero.1 ?_
    have e1 := hTg x y z
    have e2 := hTg z x y
    have e3 := hTg y z x
    rw [hTs x z] at e1
    rw [hTs z y] at e2
    rw [hTs y x] at e3
    linear_combination e1 - e2 + e3
  rw [← sub_eq_zero, ← h0]
  change _ = A (Λ x y) - Λ (A x) y - Λ x (A y)
  rw [hA, hA, hA]
  abel

variable {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R} {b : Basis (Fin 3 ⊕ Fin 3) R M}
  (h : IsAdapted g J P μ b) (hμ : ∀ r : R, r * μ = 0 → r = 0) (h3 : IsUnit (3 : R))
  (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
  (hJinv : ∀ a x, π a = 0 → π ⁅a, ι (J x)⁆ = J (π ⁅a, ι x⁆))
  (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y) (hP : ∀ x y, P x y = -P y x)
include h hμ h3 hJ hgJ hJinv hdJ hP

omit hg in
/-- **`𝔤 = 𝔥 + [𝔤, 𝔤]` for a homogeneous nearly Kähler space of dimension 6.** The hypothesis `hpos`
holds over `ℝ`: `A` is symmetric, so the trace of `A ∘ A` is a sum of squares. -/
theorem IsReductive.functional_eq_zero
    (hpos : ∀ (A : Module.End R M) (w : M), (∀ x y, g (A x) y = g (A y) x) →
      5 * μ ^ 2 * g w w + LinearMap.trace R M (A * A) = 0 → w = 0)
    {f : L →ₗ[R] R} (hf : ∀ a, π a = 0 → f a = 0) (hf' : ∀ a c : L, f ⁅a, c⁆ = 0) : f = 0 := by
  have hg : ∀ x, (∀ y, g x y = 0) → x = 0 := fun x hx =>
    h.bijective.1 (by rw [map_zero]; exact LinearMap.ext hx)
  obtain ⟨v, hv⟩ := h.bijective.2 (f ∘ₗ ι)
  have hv' : ∀ x, g v x = f (ι x) := fun x => LinearMap.congr_fun hv x
  have hsplit : ∀ a, f a = f (ι (π a)) := fun a => by
    rw [← sub_eq_zero, ← map_sub]
    exact hf _ (by rw [map_sub, hr.proj, sub_self])
  have hav : ∀ a, π a = 0 → π ⁅a, ι v⁆ = 0 := fun a ha => hg _ fun y => by
    rw [hinv a v y ha, hv', ← hsplit, hf', neg_zero]
  have hv0 : v = 0 := by
    refine closed_oneForm_eq_zero h hμ h2 h3 hsymm hΛ (bianchi_isotropy htor) (fun x y => ?_)
      (fun x y z t => hinv (isotropyPart ι π x y) z t (hr.part_mem x y)) hJ hgJ
      (fun x y z => hJinv (isotropyPart ι π x y) z (hr.part_mem x y))
      hdJ hP (fun x y z w => ?_) (fun x y => hav _ (hr.part_mem x y)) (fun x y => ?_) hpos
    · change isotropyAction ι π _ = -isotropyAction ι π _
      rw [← map_neg]
      congr 1
      rw [isotropyPart, isotropyPart, ← lie_skew (ι x) (ι y), map_neg, map_neg]
      abel
    · have ha := hr.part_mem x y
      have c := hr.connection_invariant htor hg h2 hsymm hΛ hinv ha
      change π ⁅isotropyPart ι π x y, ι (P z w)⁆ = P (π ⁅isotropyPart ι π x y, ι z⁆) w +
        P z (π ⁅isotropyPart ι π x y, ι w⁆)
      rw [← hdJ, ← hdJ, ← hdJ, map_sub, lie_sub, map_sub, c, hJinv _ _ ha, hJinv _ _ ha, c, map_add]
      abel
    · rw [hΛ, hΛ, neg_inj, ← sub_eq_zero, ← map_sub, htor, hv', ← hsplit, hf']
  refine LinearMap.ext fun a => ?_
  rw [hsplit, ← hv', hv0, map_zero]
  rfl

end MathlibExt.ThreeSymmetric
