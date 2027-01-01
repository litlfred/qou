import MathlibExt.DualQuasiBialgebra.OfBialgebra
import Mathlib.CategoryTheory.Preadditive.Biproducts

/-!
# Finite sums of comodules

The comodules of a dual quasi-bialgebra over a commutative ring have finite sums: the carrier of `⨁ X i` is the product of
the carriers, and the coaction is taken in each place (`sumComod`).
-/

set_option autoImplicit false

open TensorProduct CategoryTheory Limits

namespace DualQuasiBialgebra

universe u w

variable {R : Type u} {H : Type w} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]

section Sum

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {V : ι → Type*} [∀ i, AddCommGroup (V i)] [∀ i, Module R (V i)]
  (X : ∀ i, Coaction R H (V i))

/-- The coaction in each place. -/
noncomputable def Coaction.sumρ : (∀ i, V i) →ₗ[R] (∀ i, V i) ⊗[R] H :=
  ∑ i, TensorProduct.map (LinearMap.single R V i) .id ∘ₗ (X i).ρ ∘ₗ LinearMap.proj i

theorem Coaction.sumρ_apply (v : ∀ i, V i) :
    Coaction.sumρ X v = ∑ i, TensorProduct.map (LinearMap.single R V i) .id ((X i).ρ (v i)) := by
  rw [sumρ, LinearMap.sum_apply]; rfl

theorem Coaction.sumρ_single (i : ι) :
    Coaction.sumρ X ∘ₗ LinearMap.single R V i = TensorProduct.map (LinearMap.single R V i) .id ∘ₗ (X i).ρ := by
  refine LinearMap.ext fun v => ?_
  rw [LinearMap.comp_apply, sumρ_apply, Finset.sum_eq_single i (fun j _ hj => ?_) fun h => absurd (Finset.mem_univ i) h]
  · rw [LinearMap.single_apply, Pi.single_eq_same]; rfl
  · rw [LinearMap.single_apply, Pi.single_eq_of_ne hj, map_zero, map_zero]

theorem Coaction.proj_sumρ (i : ι) :
    (X i).ρ ∘ₗ LinearMap.proj i = TensorProduct.map (LinearMap.proj i) .id ∘ₗ Coaction.sumρ X := by
  refine LinearMap.pi_ext' fun j => ?_
  rw [LinearMap.comp_assoc, LinearMap.comp_assoc, sumρ_single, ← LinearMap.comp_assoc _ _ (TensorProduct.map _ _),
    ← TensorProduct.map_comp, LinearMap.id_comp]
  by_cases h : i = j
  · subst h
    rw [LinearMap.proj_comp_single_same, TensorProduct.map_id, LinearMap.comp_id, LinearMap.id_comp]
  · rw [LinearMap.proj_comp_single_ne R V i j h, TensorProduct.map_zero_left, LinearMap.comp_zero, LinearMap.zero_comp]

/-- The sum of coactions. -/
noncomputable def Coaction.sum : Coaction R H (∀ i, V i) where
  ρ := Coaction.sumρ X
  coassoc v := by
    rw [← Finset.univ_sum_single v]
    simp only [map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    have h1 : sumρ X (Pi.single i (v i)) = TensorProduct.map (LinearMap.single R V i) .id ((X i).ρ (v i)) :=
      LinearMap.congr_fun (sumρ_single X i) (v i)
    have h2 := congrArg (TensorProduct.map (LinearMap.single R V i) .id) ((X i).coassoc (v i))
    have h3 : ∀ t : V i ⊗[R] H, TensorProduct.assoc R _ H H (TensorProduct.map (sumρ X) .id
        (TensorProduct.map (LinearMap.single R V i) .id t)) =
          TensorProduct.map (LinearMap.single R V i) .id (TensorProduct.assoc R _ H H (TensorProduct.map (X i).ρ .id t)) :=
      fun t => by
        induction t with
        | add a b ha hb => simp only [map_add, ha, hb]
        | tmul a b =>
          have h4 : sumρ X (LinearMap.single R V i a) = TensorProduct.map (LinearMap.single R V i) .id ((X i).ρ a) :=
            LinearMap.congr_fun (sumρ_single X i) a
          simp only [TensorProduct.map_tmul, h4, LinearMap.id_apply]
          generalize (X i).ρ a = z
          induction z with
          | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, hx, hy]
          | tmul x y => rfl
    have h5 : ∀ t : V i ⊗[R] H, TensorProduct.map .id Coalgebra.comul (TensorProduct.map (LinearMap.single R V i) .id t) =
        TensorProduct.map (LinearMap.single R V i) .id (TensorProduct.map .id Coalgebra.comul t) := fun t => by
      induction t with
      | add a b ha hb => simp only [map_add, ha, hb]
      | tmul a b => rfl
    rw [h1, h3, h5, h2]
  rid_counit v := by
    rw [← Finset.univ_sum_single v]
    simp only [map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    have h1 : sumρ X (Pi.single i (v i)) = TensorProduct.map (LinearMap.single R V i) .id ((X i).ρ (v i)) :=
      LinearMap.congr_fun (sumρ_single X i) (v i)
    have h2 := congrArg (LinearMap.single R V i) ((X i).rid_counit (v i))
    rw [h1]
    refine Eq.trans ?_ h2
    generalize (X i).ρ (v i) = t
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => exact (map_smul (LinearMap.single R V i) _ _).symm

end Sum

namespace Comod

variable {Q : DualQuasiBialgebra R H} {n : ℕ} (X : Fin n → Comod Q)

/-- **The sum of finitely many comodules.** -/
noncomputable def sumComod : Comod Q := ⟨∀ i, (X i).carrier, Coaction.sum fun i => (X i).coaction⟩

/-- The sum, with its inclusions and projections. -/
noncomputable def sumBicone : Bicone X where
  pt := sumComod X
  ι i := homMk (X := X i) (Y := sumComod X) (LinearMap.single R (fun i => (X i).carrier) i)
    (Coaction.sumρ_single (fun i => (X i).coaction) i)
  π i := homMk (X := sumComod X) (Y := X i) (LinearMap.proj i) (Coaction.proj_sumρ (fun i => (X i).coaction) i)
  ι_π i j := by
    split_ifs with h
    · subst h; exact Hom.ext (LinearMap.proj_comp_single_same R (fun i => (X i).carrier) i)
    · exact Hom.ext (LinearMap.proj_comp_single_ne R (fun i => (X i).carrier) j i (Ne.symm h))

/-- **Comodules have finite sums.** -/
instance : HasFiniteBiproducts (Comod Q) where
  out n := { has_biproduct := fun X => hasBiproduct_of_total (sumBicone X) (by
    refine Hom.ext (LinearMap.ext fun v => ?_)
    have h1 : ∀ f : Fin n → (sumComod X ⟶ sumComod X), (∑ j, f j).lin = ∑ j, (f j).lin := fun f =>
      map_sum (AddMonoidHom.mk' (fun g : sumComod X ⟶ sumComod X => g.lin) fun _ _ => rfl) f Finset.univ
    refine (LinearMap.congr_fun (h1 _) v).trans ?_
    exact (LinearMap.sum_apply _ _ _).trans (Finset.univ_sum_single v)) }

instance : HasBinaryBiproducts (Comod Q) := hasBinaryBiproducts_of_finite_biproducts _

end Comod

end DualQuasiBialgebra
