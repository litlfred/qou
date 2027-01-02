import FothLeitner2003.QuatrissonActionSmooth

/-!
# Proposition 5.4 of [fothleitner2003] for a homogeneous space of a Lie group

Let a Lie group `G` act on a manifold `P` from the right, differentiably and transitively, and let
`o` be a point of `P`. For `Λ ∈ ⋀ 𝔤` the field `κ = Λ^ℓ − Λ^r` (`kappaField`) is the difference of
the left and right translates of `Λ`; the push-forwards are the derivatives of the translations.
The paper's case is `G = Sp(n)`, `P = Σ\Sp(n)`, `o = Σ`.

* `kappaField_mul`: `κ(g h) = (L_g)_* κ(h) + (R_h)_* κ(g)` (Lemma 5.3).
* `existsUnique_descent`: if `κ` vanishes on the stabiliser of `o`, that is, if `Λ` is invariant
  under the adjoint action of the stabiliser, then there is exactly one field `ℵ` on `P` with
  `ℵ(o·h) = p_* κ(h)`, where `p(h) = o·h`.
* `isMultiplicative_descent`: the action is multiplicative for `ℵ` and `κ`,
  `ℵ(y·g) = (β_g)_* ℵ(y) + (β_y)_* κ(g)` (Proposition 5.4, in the sense of Definition 5.2).
* `descent_stabiliser`: `ℵ` is invariant under the stabiliser of `o`.

For `Sp(n)` the invariance of `Λ` under the diagonal subgroup `Σ` is
`BruhatQuatrisson.prop_5_1_corrected`.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §5, Definition 5.2,
-- Lemma 5.3, Proposition 5.4 (erratum E5.1: the action is by right multiplication).
-/

set_option autoImplicit false

namespace FothLeitner2003.QuatrissonAction

open ExteriorAlgebra
open scoped Manifold

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  (J : ModelWithCorners ℝ E HG) {G : Type*} [TopologicalSpace G] [ChartedSpace HG G] [Group G]
  {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {HP : Type*} [TopologicalSpace HP]
  {I : ModelWithCorners ℝ V HP} {P : Type*} [TopologicalSpace P] [ChartedSpace HP P]

/-- The derivative at `h` of left translation by `g`, in the model space. -/
noncomputable def dL (g h : G) : E →L[ℝ] E := mfderiv J J (g * ·) h

/-- The derivative at `h` of right translation by `g`, in the model space. -/
noncomputable def dR (g h : G) : E →L[ℝ] E := mfderiv J J (· * g) h

/-- The field `κ = Λ^ℓ − Λ^r`: the left translate of `Λ` minus the right translate. -/
noncomputable def kappaField (Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)) (h : G) :
    ExteriorAlgebra ℝ (TangentSpace J h) :=
  (map (dL J h 1).toLinearMap Λ - map (dR J h 1).toLinearMap Λ : ExteriorAlgebra ℝ E)

variable [LieGroup J (minSmoothness ℝ 3) G]

lemma dL_comp (g h k : G) : (dL J g (h * k)).comp (dL J h k) = dL J (g * h) k := by
  have h1 := mfderiv_comp (I := J) (I' := J) (I'' := J) k
    (mdiff_mul_left g (h * k))
    (mdiff_mul_left h k)
  have h2 : (g * ·) ∘ (h * ·) = (g * h * ·) := funext fun x => (mul_assoc g h x).symm
  rw [h2] at h1
  exact h1.symm

lemma dR_comp (g h k : G) : (dR J h (k * g)).comp (dR J g k) = dR J (g * h) k := by
  have h1 := mfderiv_comp (I := J) (I' := J) (I'' := J) k
    (mdiff_mul_right h (k * g))
    (mdiff_mul_right g k)
  have h2 : (· * h) ∘ (· * g) = (· * (g * h)) := funext fun x => mul_assoc x g h
  rw [h2] at h1
  exact h1.symm

lemma dL_dR_comm (g h k : G) :
    (dL J g (k * h)).comp (dR J h k) = (dR J h (g * k)).comp (dL J g k) := by
  have h1 := mfderiv_comp (I := J) (I' := J) (I'' := J) k
    (mdiff_mul_left g (k * h))
    (mdiff_mul_right h k)
  have h3 := mfderiv_comp (I := J) (I' := J) (I'' := J) k
    (mdiff_mul_right h (g * k))
    (mdiff_mul_left g k)
  have h2 : (g * ·) ∘ (· * h) = (· * h) ∘ (g * ·) := funext fun x => (mul_assoc g x h).symm
  rw [h2] at h1
  exact h1.symm.trans h3

lemma map_comp_apply {V₁ V₂ V₃ : Type*} [NormedAddCommGroup V₁] [NormedSpace ℝ V₁]
    [NormedAddCommGroup V₂] [NormedSpace ℝ V₂] [NormedAddCommGroup V₃] [NormedSpace ℝ V₃]
    (S : V₂ →L[ℝ] V₃) (T : V₁ →L[ℝ] V₂) (x : ExteriorAlgebra ℝ V₁) :
    map S.toLinearMap (map T.toLinearMap x) = map (S.comp T).toLinearMap x := by
  rw [← AlgHom.comp_apply, map_comp_map]; rfl

/-- **Lemma 5.3**: `κ(g h) = (L_g)_* κ(h) + (R_h)_* κ(g)`. -/
theorem kappaField_mul (Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)) (g h : G) :
    (kappaField J Λ (g * h) : ExteriorAlgebra ℝ E) =
      map (dL J g h).toLinearMap (kappaField J Λ h : ExteriorAlgebra ℝ E) +
        map (dR J h g).toLinearMap (kappaField J Λ g : ExteriorAlgebra ℝ E) := by
  have a1 := dL_comp J g h 1
  have a2 := dR_comp J g h 1
  have a3 := dL_dR_comm J g h 1
  rw [mul_one] at a1 a3
  rw [one_mul] at a2 a3
  have key : ∀ x : ExteriorAlgebra ℝ E,
      map (dL J (g * h) 1).toLinearMap x - map (dR J (g * h) 1).toLinearMap x =
        map (dL J g h).toLinearMap (map (dL J h 1).toLinearMap x - map (dR J h 1).toLinearMap x) +
          map (dR J h g).toLinearMap
            (map (dL J g 1).toLinearMap x - map (dR J g 1).toLinearMap x) := fun x => by
    rw [map_sub, map_sub, map_comp_apply, map_comp_apply, map_comp_apply, map_comp_apply, a1, a2,
      a3]
    abel
  exact key Λ

variable {J}
variable {act : P → G → P} (ha : SmoothAction J I Side.right act) (o : P)
include ha

/-- The derivative at `h` of the orbit map of `p`, in the model spaces. -/
noncomputable def dOrb (_ : SmoothAction J I Side.right act) (p : P) (h : G) : E →L[ℝ] V :=
  mfderiv J I (act p) h

lemma dOrb_comp_dL (p : P) (g h : G) : (dOrb ha p (g * h)).comp (dL J g h) = dOrb ha (act p g) h := by
  have h1 := mfderiv_comp (I := J) (I' := J) (I'' := I) h
    (ha.mdiff_right p (g * h)) (mdiff_mul_left g h)
  have h2 : act p ∘ (g * ·) = act (act p g) := funext fun x => ha.mul p g x
  rw [h2] at h1
  exact h1.symm

lemma dAct_comp_dOrb (p : P) (g h : G) :
    (show V →L[ℝ] V from mfderiv I I (act · g) (act p h)).comp (dOrb ha p h) =
      (dOrb ha p (h * g)).comp (dR J g h) := by
  have h1 := mfderiv_comp (I := J) (I' := I) (I'' := I) h
    (ha.mdiff_left g (act p h)) (ha.mdiff_right p h)
  have h3 := mfderiv_comp (I := J) (I' := J) (I'' := I) h
    (ha.mdiff_right p (h * g)) (mdiff_mul_right g h)
  have h2 : (act · g) ∘ act p = act p ∘ (· * g) := funext fun x => (ha.mul p x g).symm
  rw [h2] at h1
  exact h1.symm.trans h3

/-- `p_* κ(h)` depends only on `p(h) = o·h`, when `κ` vanishes on the stabiliser of `o`. -/
lemma push_kappa_eq {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)}
    (hΛ : ∀ σ : G, act o σ = o → kappaField J Λ σ = 0) {h h' : G} (hh : act o h = act o h') :
    map (dOrb ha o h).toLinearMap (kappaField J Λ h : ExteriorAlgebra ℝ E) =
      map (dOrb ha o h').toLinearMap (kappaField J Λ h' : ExteriorAlgebra ℝ E) := by
  have hσ : act o (h' * h⁻¹) = o :=
    (ha.mul o h' h⁻¹).trans ((congrArg (act · h⁻¹) hh.symm).trans (ha.act_inv o h))
  obtain ⟨σ, rfl⟩ : ∃ σ, h' = σ * h := ⟨h' * h⁻¹, by group⟩
  rw [mul_inv_cancel_right] at hσ
  have h0 : (kappaField J Λ σ : ExteriorAlgebra ℝ E) = 0 := hΛ σ hσ
  have key : ∀ x y z : ExteriorAlgebra ℝ E, y = 0 →
      z = map (dL J σ h).toLinearMap x + map (dR J h σ).toLinearMap y →
      map (dOrb ha o h).toLinearMap x = map (dOrb ha o (σ * h)).toLinearMap z := by
    rintro x _ _ rfl rfl
    rw [map_zero, add_zero, map_comp_apply, dOrb_comp_dL, hσ]
  exact key _ _ _ h0 (kappaField_mul J Λ σ h)

/-- **The descent of `κ`** (the part of Proposition 5.1 that holds for every `n`): if `Λ` is
invariant under the stabiliser of `o`, there is exactly one field `ℵ` on `P` with
`ℵ(o·h) = p_* κ(h)`. -/
theorem existsUnique_descent (htr : ∀ p, ∃ h, act o h = p)
    {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)}
    (hΛ : ∀ σ : G, act o σ = o → kappaField J Λ σ = 0) :
    ∃! ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p),
      ∀ h, (ℵ (act o h) : ExteriorAlgebra ℝ V) =
        map (dOrb ha o h).toLinearMap (kappaField J Λ h : ExteriorAlgebra ℝ E) := by
  choose s hs using htr
  refine ⟨fun p => (map (dOrb ha o (s p)).toLinearMap
    (kappaField J Λ (s p) : ExteriorAlgebra ℝ E) : ExteriorAlgebra ℝ V),
    fun h => push_kappa_eq ha o hΛ (hs _), fun ℵ hℵ => funext fun p => ?_⟩
  have h1 := hℵ (s p)
  rwa [hs p] at h1

/-- **Proposition 5.4** of [fothleitner2003], for the right action of a Lie group on a homogeneous
space: if `ℵ` is the descent of `κ`, then `ℵ(y·g) = (β_g)_* ℵ(y) + (β_y)_* κ(g)`. -/
theorem isMultiplicative_descent (htr : ∀ p, ∃ h, act o h = p)
    {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)}
    {ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)}
    (hℵ : ∀ h, (ℵ (act o h) : ExteriorAlgebra ℝ V) =
      map (dOrb ha o h).toLinearMap (kappaField J Λ h : ExteriorAlgebra ℝ E)) :
    IsMultiplicative (pushforwards ha) ℵ (kappaField J Λ) := by
  intro y g
  obtain ⟨h, rfl⟩ := htr y
  have h1 : (ℵ (act (act o h) g) : ExteriorAlgebra ℝ V) =
      map (dOrb ha o (h * g)).toLinearMap (kappaField J Λ (h * g) : ExteriorAlgebra ℝ E) :=
    (congrArg (fun p => (show ExteriorAlgebra ℝ V from ℵ p)) (ha.mul o h g).symm).trans
      (hℵ (h * g))
  have h2 : (ℵ (act (act o h) g) : ExteriorAlgebra ℝ V) =
      map (show V →L[ℝ] V from mfderiv I I (act · g) (act o h)).toLinearMap
        (ℵ (act o h) : ExteriorAlgebra ℝ V) +
      map (dOrb ha (act o h) g).toLinearMap (kappaField J Λ g : ExteriorAlgebra ℝ E) := by
    have key : ∀ (x y z : ExteriorAlgebra ℝ E) (w : ExteriorAlgebra ℝ V),
        z = map (dL J h g).toLinearMap y + map (dR J g h).toLinearMap x →
        w = map (dOrb ha o h).toLinearMap x →
        map (dOrb ha o (h * g)).toLinearMap z =
          map (show V →L[ℝ] V from mfderiv I I (act · g) (act o h)).toLinearMap w +
            map (dOrb ha (act o h) g).toLinearMap y := by
      rintro x y _ _ rfl rfl
      rw [map_add, map_comp_apply, map_comp_apply, map_comp_apply, dOrb_comp_dL, dAct_comp_dOrb,
        add_comm]
    exact h1.trans (key _ _ _ _ (kappaField_mul J Λ h g) (hℵ h))
  exact h2

/-- `ℵ` is invariant under the stabiliser of `o`. -/
theorem descent_stabiliser (htr : ∀ p, ∃ h, act o h = p)
    {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)}
    (hΛ : ∀ σ : G, act o σ = o → kappaField J Λ σ = 0)
    {ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)}
    (hℵ : ∀ h, (ℵ (act o h) : ExteriorAlgebra ℝ V) =
      map (dOrb ha o h).toLinearMap (kappaField J Λ h : ExteriorAlgebra ℝ E))
    {σ : G} (hσ : act o σ = o) (p : P) :
    ℵ (act p σ) = map (mfderiv I I (act · σ) p).toLinearMap (ℵ p) := by
  have h1 := isMultiplicative_descent ha o htr hℵ p σ
  rw [hΛ σ hσ, map_zero, add_zero] at h1
  exact h1

end FothLeitner2003.QuatrissonAction
