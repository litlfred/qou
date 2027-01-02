import BraidKnotOctonion.QuantumSerrePower
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.RingTheory.Bialgebra.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `U_q(𝔤)` by generators and relations, and its coproduct

`Uq K s C` is the algebra over `K` with generators `e_i`, `f_i`, `k_i`, `k_i⁻¹` and the relations
`IsUq` of the Cartan datum `C`, `q = s²` (`Uq.isUq`, `Uq.lift`, `Uq.hom_ext`). Its coproduct and
counit are

`Δ(e_i) = k_i ⊗ e_i + e_i ⊗ k_i⁻¹`, `Δ(f_i) = k_i ⊗ f_i + f_i ⊗ k_i⁻¹`, `Δ(k_i) = k_i ⊗ k_i`,
`ε(e_i) = ε(f_i) = 0`, `ε(k_i) = 1`.

That `Δ` is an algebra map is `IsUq.tensor`. It is coassociative with counit `ε`, so `Uq K s C` is a
bialgebra.

`Uq.act h n` is the action on `V^{⊗n}` of a representation on `V`, and
`act (n + 1) = (act n ⊗ act 1) ∘ Δ` (`Uq.act_succ`). An operator that commutes with the generators
commutes with the whole algebra (`Uq.commute_of_gen`).

## Base ring (§7c)

Any commutative ring and any unit `s`. If the `q_i - q_i⁻¹` are units, this is the usual algebra;
otherwise the relation `(q_i - q_i⁻¹) [e_i, f_i] = k_i² - k_i⁻²` is weaker than prescribing
`[e_i, f_i]`.
-/

set_option autoImplicit false

namespace QOU.QuantumSerre

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction QOU.KohnoBCD.BMWTensor

universe u

/-- The names of the generators. -/
inductive UqGen (ι : Type*)
  | e (i : ι)
  | f (i : ι)
  | k (i : ι)
  | k' (i : ι)

section Algebra

variable {ι : Type*} (K : Type*) [CommRing K] (s : Kˣ) (C : CartanDatum ι)

/-- The defining relations: pairs of elements of the free algebra that become equal. -/
inductive UqRel : FreeAlgebra K (UqGen ι) → FreeAlgebra K (UqGen ι) → Prop
  | kk' (i : ι) : UqRel (FreeAlgebra.ι K (.k i) * FreeAlgebra.ι K (.k' i)) 1
  | k'k (i : ι) : UqRel (FreeAlgebra.ι K (.k' i) * FreeAlgebra.ι K (.k i)) 1
  | kk (i j : ι) : UqRel (FreeAlgebra.ι K (.k i) * FreeAlgebra.ι K (.k j))
      (FreeAlgebra.ι K (.k j) * FreeAlgebra.ι K (.k i))
  | ke (i j : ι) : UqRel (FreeAlgebra.ι K (.k i) * FreeAlgebra.ι K (.e j))
      (((s ^ C.p i j : Kˣ) : K) • (FreeAlgebra.ι K (.e j) * FreeAlgebra.ι K (.k i)))
  | kf (i j : ι) : UqRel (FreeAlgebra.ι K (.k i) * FreeAlgebra.ι K (.f j))
      (((s ^ (-C.p i j) : Kˣ) : K) • (FreeAlgebra.ι K (.f j) * FreeAlgebra.ι K (.k i)))
  | ef (i : ι) : UqRel ((((s ^ C.p i i : Kˣ) : K) - ((s ^ (-C.p i i) : Kˣ) : K)) •
        (FreeAlgebra.ι K (.e i) * FreeAlgebra.ι K (.f i) -
          FreeAlgebra.ι K (.f i) * FreeAlgebra.ι K (.e i)))
      (FreeAlgebra.ι K (.k i) * FreeAlgebra.ι K (.k i) -
        FreeAlgebra.ι K (.k' i) * FreeAlgebra.ι K (.k' i))
  | ef_ne (i j : ι) (h : i ≠ j) : UqRel (FreeAlgebra.ι K (.e i) * FreeAlgebra.ι K (.f j))
      (FreeAlgebra.ι K (.f j) * FreeAlgebra.ι K (.e i))
  | serre_e (i j : ι) (h : i ≠ j) : UqRel
      (qSerre (s ^ C.p i i) (C.m i j) (FreeAlgebra.ι K (.e i)) (FreeAlgebra.ι K (.e j))) 0
  | serre_f (i j : ι) (h : i ≠ j) : UqRel
      (qSerre (s ^ C.p i i) (C.m i j) (FreeAlgebra.ι K (.f i)) (FreeAlgebra.ι K (.f j))) 0

/-- **`U_q(𝔤)`**, `q = s²`, by generators and relations. -/
def Uq : Type _ := RingQuot (UqRel K s C)

noncomputable instance : Ring (Uq K s C) := inferInstanceAs (Ring (RingQuot (UqRel K s C)))

noncomputable instance : Algebra K (Uq K s C) :=
  inferInstanceAs (Algebra K (RingQuot (UqRel K s C)))

namespace Uq

variable {K s C}

/-- The generators of `U_q(𝔤)`. -/
noncomputable def gen (x : UqGen ι) : Uq K s C :=
  RingQuot.mkAlgHom K (UqRel K s C) (FreeAlgebra.ι K x)

/-- The generators satisfy the relations. -/
theorem isUq : IsUq s C (fun i => gen (.e i) : ι → Uq K s C) (fun i => gen (.f i))
    (fun i => gen (.k i)) (fun i => gen (.k' i)) := by
  obtain ⟨φ, hφ, h⟩ : ∃ φ : FreeAlgebra K (UqGen ι) →ₐ[K] Uq K s C,
      (∀ x, φ (FreeAlgebra.ι K x) = gen x) ∧ ∀ {x y}, UqRel K s C x y → φ x = φ y :=
    ⟨RingQuot.mkAlgHom K (UqRel K s C), fun _ => rfl, fun hxy => RingQuot.mkAlgHom_rel K hxy⟩
  refine ⟨fun i => ?_, fun i => ?_, fun i j => ?_, fun i j => ?_, fun i j => ?_, fun i => ?_,
    fun i j hij => ?_, fun i j hij => ?_, fun i j hij => ?_⟩
  · simpa only [hφ, map_mul, map_one] using h (.kk' i)
  · simpa only [hφ, map_mul, map_one] using h (.k'k i)
  · simpa only [hφ, map_mul] using h (.kk i j)
  · simpa only [hφ, map_mul, map_smul] using h (.ke i j)
  · simpa only [hφ, map_mul, map_smul] using h (.kf i j)
  · simpa only [hφ, map_mul, map_smul, map_sub] using h (.ef i)
  · simpa only [hφ, map_mul] using h (.ef_ne i j hij)
  · simpa only [hφ, map_qSerre, map_zero] using h (.serre_e i j hij)
  · simpa only [hφ, map_qSerre, map_zero] using h (.serre_f i j hij)

variable {A : Type*} [Ring A] [Algebra K A]

/-- The value of a generator. -/
def val (e f k k' : ι → A) : UqGen ι → A
  | .e i => e i
  | .f i => f i
  | .k i => k i
  | .k' i => k' i

/-- **The universal property**: elements that satisfy the relations give an algebra map. -/
noncomputable def lift {e f k k' : ι → A} (h : IsUq s C e f k k') : Uq K s C →ₐ[K] A :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (val e f k k'), fun {x y} hxy => by
    have hv (g : UqGen ι) : FreeAlgebra.lift K (val e f k k') (FreeAlgebra.ι K g) =
        val e f k k' g := FreeAlgebra.lift_ι_apply _ _
    cases hxy with
    | kk' i => rw [map_mul, map_one, hv, hv]; exact h.kk' i
    | k'k i => rw [map_mul, map_one, hv, hv]; exact h.k'k i
    | kk i j => rw [map_mul, map_mul, hv, hv]; exact h.kk i j
    | ke i j => rw [map_mul, map_smul, map_mul, hv, hv]; exact h.ke i j
    | kf i j => rw [map_mul, map_smul, map_mul, hv, hv]; exact h.kf i j
    | ef i =>
      rw [map_smul, map_sub, map_sub, map_mul, map_mul, map_mul, map_mul, hv, hv, hv, hv]
      exact h.ef i
    | ef_ne i j hij => rw [map_mul, map_mul, hv, hv]; exact h.ef_ne i j hij
    | serre_e i j hij => rw [map_qSerre, map_zero, hv, hv]; exact h.serre_e i j hij
    | serre_f i j hij => rw [map_qSerre, map_zero, hv, hv]; exact h.serre_f i j hij⟩

@[simp] lemma lift_gen {e f k k' : ι → A} (h : IsUq s C e f k k') (x : UqGen ι) :
    lift h (gen x) = val e f k k' x :=
  (RingQuot.liftAlgHom_mkAlgHom_apply K _ _ _).trans (FreeAlgebra.lift_ι_apply _ _)

/-- Algebra maps from `U_q(𝔤)` are determined by the generators. -/
@[ext high] theorem hom_ext {φ ψ : Uq K s C →ₐ[K] A} (h : ∀ x, φ (gen x) = ψ (gen x)) : φ = ψ :=
  RingQuot.ringQuot_ext' K φ ψ (FreeAlgebra.hom_ext (funext h))

/-- `U_q(𝔤)` is generated by the `gen x`. -/
theorem adjoin_gen : Algebra.adjoin K (Set.range (gen : UqGen ι → Uq K s C)) = ⊤ := by
  let S := Algebra.adjoin K (Set.range (gen : UqGen ι → Uq K s C))
  let φ : FreeAlgebra K (UqGen ι) →ₐ[K] Uq K s C := RingQuot.mkAlgHom K (UqRel K s C)
  refine Algebra.eq_top_iff.2 fun x => ?_
  obtain ⟨y, rfl⟩ : ∃ y, φ y = x := RingQuot.mkAlgHom_surjective K _ x
  induction y using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact S.algebraMap_mem r
  | grade1 g => exact Algebra.subset_adjoin ⟨g, rfl⟩
  | mul a b ha hb => rw [map_mul]; exact S.mul_mem ha hb
  | add a b ha hb => rw [map_add]; exact S.add_mem ha hb

/-- **What commutes with the generators commutes with the algebra.** -/
theorem commute_of_gen (φ : Uq K s C →ₐ[K] A) {c : A} (h : ∀ x, Commute c (φ (gen x)))
    (u : Uq K s C) : Commute c (φ u) := by
  have hu : u ∈ Algebra.adjoin K (Set.range (gen : UqGen ι → Uq K s C)) := by
    rw [adjoin_gen]; trivial
  induction hu using Algebra.adjoin_induction with
  | mem x hx => obtain ⟨g, rfl⟩ := hx; exact h g
  | algebraMap r => rw [AlgHom.commutes]; exact Algebra.commutes r c |>.symm
  | add x y _ _ hx hy => rw [map_add]; exact hx.add_right hy
  | mul x y _ _ hx hy => rw [map_mul]; exact hx.mul_right hy

/-! ### The bialgebra structure -/

/-- **The coproduct.** -/
noncomputable def comul : Uq K s C →ₐ[K] Uq K s C ⊗[K] Uq K s C := lift (isUq.tensor isUq)

/-- The counit. -/
noncomputable def counit : Uq K s C →ₐ[K] K := lift (IsUq.trivial s C)

noncomputable instance : Bialgebra K (Uq K s C) := by
  refine Bialgebra.ofAlgHom comul counit ?_ ?_ ?_
  · refine hom_ext fun x => ?_
    cases x <;> simp [comul, val, tmul_add, add_tmul, add_assoc]
  · refine hom_ext fun x => ?_
    cases x <;> simp [comul, counit, val]
  · refine hom_ext fun x => ?_
    cases x <;> simp [comul, counit, val]

end Uq

end Algebra

section Action

variable {ι : Type*} {K : Type u} [CommRing K] {V : Type u} [AddCommGroup V] [Module K V]
  {s : Kˣ} {C : CartanDatum ι} {e f k k' : ι → Module.End K V}

namespace Uq

/-- The action on `M ⊗ V` is given by the coproduct. -/
theorem lift_tensorEnd {M : Type u} [AddCommGroup M] [Module K M]
    {e₂ f₂ k₂ k₂' : ι → Module.End K M} (h₂ : IsUq s C e₂ f₂ k₂ k₂') (h : IsUq s C e f k k') :
    lift (h₂.tensorEnd h) = ((Module.endTensorEndAlgHom (R := K) (S := K) (A := K)).comp
      (Algebra.TensorProduct.map (lift h₂) (lift h))).comp comul := by
  refine hom_ext fun x => ?_
  rw [lift_gen, AlgHom.comp_apply, AlgHom.comp_apply, comul, lift_gen]
  cases x <;> simp only [val, map_add, Algebra.TensorProduct.map_tmul, lift_gen,
    Module.endTensorEndAlgHom_apply, AlgebraTensorModule.map_eq]

/-- The action of `U_q(𝔤)` on `V^{⊗n}`. -/
noncomputable def act (h : IsUq s C e f k k') (n : ℕ) : Uq K s C →ₐ[K] Module.End K (TPow K V n) :=
  lift (h.power n)

/-- **The action on `V^{⊗(n+1)}` is the action on `V^{⊗n} ⊗ V` through the coproduct.** -/
theorem act_succ (h : IsUq s C e f k k') (n : ℕ) :
    act h (n + 1) = ((Module.endTensorEndAlgHom (R := K) (S := K) (A := K)).comp
      (Algebra.TensorProduct.map (act h n) (lift h))).comp comul := by
  refine Eq.trans (hom_ext fun x => ?_) (lift_tensorEnd (h.power n) h)
  refine (lift_gen (h.power (n + 1)) x).trans (Eq.trans ?_ (lift_gen _ x).symm)
  cases x with
  | e i => exact multiCop_succ n _ _ _
  | f i => exact multiCop_succ n _ _ _
  | _ => rfl

end Uq

end Action

end QOU.QuantumSerre
