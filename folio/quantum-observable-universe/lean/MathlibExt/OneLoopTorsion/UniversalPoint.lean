import MathlibExt.OneLoopTorsion.DualUnit
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.RingTheory.Localization.Basic
import Mathlib.RingTheory.OreLocalization.Ring

/-!
# A ring of functions near a point with unit coordinates

Let `x` be a family of units of a commutative ring `B`. The polynomials over `B` whose value at `x` is a unit
form a submonoid, and the localization at it is a ring `A` of functions near `x`: it has an evaluation
`A → B` that reflects units, unit coordinates, and the partial derivatives
(`OneLoopTorsion.exists_functions_near`). So an identity between derivatives of functions near `x` applies at
every solution of a system of equations in units, over every commutative ring.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open DualNumber

universe u v

variable {A : Type*} [CommRing A] {B : Type v} [CommRing B] [Algebra B A]

/-- A homomorphism to the dual numbers over the identity is a derivation. -/
noncomputable def derivationOfDual (G : A →ₐ[B] A[ε]) (hG : ∀ a, (G a).fst = a) : Derivation B A A :=
  Derivation.mk' ((TrivSqZeroExt.sndHom A A).restrictScalars B ∘ₗ G.toLinearMap) fun a b => by
    change (G (a * b)).snd = a • (G b).snd + b • (G a).snd
    rw [map_mul, TrivSqZeroExt.snd_mul, hG, hG]
    simp only [smul_eq_mul, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op]
    ring

theorem derivationOfDual_apply (G : A →ₐ[B] A[ε]) (hG : ∀ a, (G a).fst = a) (a : A) :
    derivationOfDual G hG a = (G a).snd := rfl

/-- The evaluation at `x` of the polynomials. -/
noncomputable def evalAt {ι : Type*} (x : ι → Bˣ) : MvPolynomial ι B →ₐ[B] B := MvPolynomial.aeval fun i => (x i : B)

/-- The polynomials whose value at `x` is a unit. -/
noncomputable def unitsAt {ι : Type*} (x : ι → Bˣ) : Submonoid (MvPolynomial ι B) :=
  (IsUnit.submonoid B).comap (evalAt x : MvPolynomial ι B →* B)

theorem exists_functions_near_aux {ι : Type*} [DecidableEq ι] (x : ι → Bˣ) [Algebra (MvPolynomial ι B) A]
    [IsScalarTower B (MvPolynomial ι B) A] [IsLocalization (unitsAt x) A] :
    ∃ (ev : A →ₐ[B] B) (X : ι → Aˣ) (d : ι → Derivation B A A),
      (∀ a, IsUnit (ev a) → IsUnit a) ∧ (∀ i, Units.map (ev : A →* B) (X i) = x i) ∧
        ∀ i j, d i (X j) = if i = j then 1 else 0 := by
  have hT : ∀ y : unitsAt x, IsUnit (evalAt x y) := fun y => y.2
  let ev : A →ₐ[B] B := IsLocalization.liftAlgHom (M := unitsAt x) (f := evalAt x) hT
  have hev : ∀ q, ev (algebraMap _ A q) = evalAt x q := fun q => IsLocalization.lift_eq _ q
  have hu : ∀ q, IsUnit (evalAt x q) → IsUnit (algebraMap _ A q) := fun q hq =>
    IsLocalization.map_units A (⟨q, hq⟩ : unitsAt x)
  have hX : ∀ i, IsUnit (algebraMap (MvPolynomial ι B) A (MvPolynomial.X i)) := fun i => hu _ (by
    rw [evalAt, MvPolynomial.aeval_X]; exact (x i).isUnit)
  -- The coordinate `i` moves by `ε`.
  let F : ι → MvPolynomial ι B →ₐ[B] A[ε] := fun i => MvPolynomial.aeval fun j =>
    TrivSqZeroExt.inl (algebraMap (MvPolynomial ι B) A (MvPolynomial.X j)) + TrivSqZeroExt.inr (if i = j then 1 else 0)
  have hF : ∀ i, (TrivSqZeroExt.fstHom B A A).comp (F i) = IsScalarTower.toAlgHom B _ A := fun i => by
    refine MvPolynomial.algHom_ext fun j => ?_
    rw [AlgHom.comp_apply, MvPolynomial.aeval_X]
    change (_ : A) + 0 = _
    exact add_zero _
  have hF' : ∀ i q, (F i q).fst = algebraMap _ A q := fun i q => DFunLike.congr_fun (hF i) q
  have hFu : ∀ i (y : unitsAt x), IsUnit (F i y) := fun i y => by
    obtain ⟨v, hv⟩ := hu y y.2
    have : F i y = dualUnit v (F i y).snd := by
      ext
      · rw [dualUnit_fst, hv, hF']
      · rw [dualUnit_snd]
    rw [this]; exact Units.isUnit _
  let G : ι → A →ₐ[B] A[ε] := fun i => IsLocalization.liftAlgHom (M := unitsAt x) (f := F i) (hFu i)
  have hG : ∀ i q, G i (algebraMap _ A q) = F i q := fun i q => IsLocalization.lift_eq _ q
  have hGf : ∀ i a, (G i a).fst = a := fun i a => by
    have : ((TrivSqZeroExt.fstHom B A A).comp (G i) : A →ₐ[B] A).toRingHom = RingHom.id A := by
      refine IsLocalization.ringHom_ext (unitsAt x) (RingHom.ext fun q => ?_)
      change (G i (algebraMap _ A q)).fst = algebraMap _ A q
      rw [hG, hF']
    exact DFunLike.congr_fun this a
  refine ⟨ev, fun i => (hX i).unit, fun i => derivationOfDual (G i) (hGf i), ?_, ?_, ?_⟩
  · intro a ha
    obtain ⟨⟨q, t⟩, hq⟩ := IsLocalization.surj (unitsAt x) a
    have h1 : IsUnit (evalAt x q) := by
      rw [← hev, ← hq, map_mul, hev]; exact ha.mul t.2
    exact isUnit_of_mul_isUnit_left (hq ▸ hu q h1)
  · intro i
    refine Units.ext ?_
    change ev (algebraMap _ A (MvPolynomial.X i)) = _
    rw [hev, evalAt, MvPolynomial.aeval_X]
  · intro i j
    change (G i (algebraMap _ A (MvPolynomial.X j))).snd = _
    rw [hG, MvPolynomial.aeval_X]
    change 0 + (_ : A) = _
    exact zero_add _

/-- **Functions near a point**: a ring with an evaluation at `x` that reflects units, unit coordinates and the
partial derivatives. -/
theorem exists_functions_near {ι : Type u} [DecidableEq ι] (x : ι → Bˣ) :
    ∃ (A : Type (max u v)) (_ : CommRing A) (_ : Algebra B A) (ev : A →ₐ[B] B) (X : ι → Aˣ)
      (d : ι → Derivation B A A),
      (∀ a, IsUnit (ev a) → IsUnit a) ∧ (∀ i, Units.map (ev : A →* B) (X i) = x i) ∧
        ∀ i j, d i (X j) = if i = j then 1 else 0 :=
  ⟨Localization (unitsAt x), inferInstance, inferInstance, exists_functions_near_aux x⟩

end OneLoopTorsion
