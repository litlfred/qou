import QOU.Core.MilnorK.CentralExtension
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Tactic.Group
import Mathlib.Algebra.BigOperators.Fin

/-!
# BraidClosureLift

The group of a one-component closed braid, presented by its Artin action, and the lifting of its representations through a central extension.
-/

set_option autoImplicit false
namespace QOU.Core.MilnorK

/-- a closed braid with one component, read through its Artin action on the free group: the generator
`x_{e t}` goes to a conjugate FreeGroup.of `x_{e (t + 1)}`, so the permutation FreeGroup.of the braid is one `n`-cycle, and the
product `x₁ ⋯ xₙ` is fixed -/
structure BraidClosure (n : ℕ) where
  φ : FreeGroup (Fin n) →* FreeGroup (Fin n)
  w : Fin n → FreeGroup (Fin n)
  e : Equiv.Perm (Fin n)
  conj : ∀ t, φ (FreeGroup.of (e t)) = w (e t) * FreeGroup.of (e (finRotate n t)) * (w (e t))⁻¹
  prod : φ (List.ofFn fun i => FreeGroup.of i).prod = (List.ofFn fun i => FreeGroup.of i).prod

namespace BraidClosure
variable {n : ℕ} (β : BraidClosure n)

/-- the relations `xᵢ = φ(xᵢ)` -/
def rels : Set (FreeGroup (Fin n)) := {r | ∃ i, r = (FreeGroup.of i)⁻¹ * β.φ (FreeGroup.of i)}

/-- the knot group FreeGroup.of the closed braid -/
abbrev group := PresentedGroup β.rels

theorem mk_phi (u : FreeGroup (Fin n)) : (PresentedGroup.mk β.rels (β.φ u)) = PresentedGroup.mk β.rels u := by
  induction u using FreeGroup.induction_on with
  | one => rw [map_one, map_one]
  | of i => exact (PresentedGroup.mk_eq_mk_of_inv_mul_mem (rels := β.rels) ⟨i, rfl⟩).symm
  | inv_of i h => rw [map_inv, map_inv, h, map_inv]
  | mul u v hu hv => rw [map_mul, map_mul, hu, hv, map_mul]


/-- the cocycle along an `n`-cycle with product one is a coboundary -/
theorem cycle_solve {A : Type*} [CommGroup A] {n : ℕ} (e : Equiv.Perm (Fin n)) (a : Fin n → A) (h : ∏ i, a i = 1) :
    ∃ c : Fin n → A, ∀ t, c (e (finRotate n t)) * a (e t) = c (e t) := by
  have hb : ∏ t, a (e t) = 1 := by rw [Equiv.prod_comp e a]; exact h
  generalize hbdef : (fun t => a (e t)) = b at hb
  have hb' : ∀ t, a (e t) = b t := fun t => by rw [← hbdef]
  cases n with
  | zero => exact ⟨fun _ => 1, fun t => t.elim0⟩
  | succ m =>
    refine ⟨fun i => ∏ s ∈ Finset.univ.filter (· < e.symm i), (b s)⁻¹, fun t => ?_⟩
    simp only [Equiv.symm_apply_apply, hb']
    by_cases ht : t = Fin.last m
    · subst ht
      rw [finRotate_last, Finset.filter_eq_empty_iff.2 (fun s _ => Fin.not_lt_zero s), Finset.prod_empty, one_mul]
      have := Finset.prod_filter_mul_prod_filter_not Finset.univ (· < Fin.last m) b
      have e2 : Finset.univ.filter (fun s => ¬ s < Fin.last m) = {Fin.last m} := by
        ext s; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton, not_lt]
        exact ⟨fun h => le_antisymm (Fin.le_last s) h, fun h => h ▸ le_rfl⟩
      rw [e2, Finset.prod_singleton, hb, mul_eq_one_iff_eq_inv] at this
      rw [Finset.prod_inv_distrib, this, inv_inv]
    · have hr := coe_finRotate_of_ne_last ht
      have e2 : Finset.univ.filter (· < finRotate (m + 1) t) = insert t (Finset.univ.filter (· < t)) := by
        ext s; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Fin.lt_iff_val_lt_val, hr, Fin.ext_iff]
        omega
      rw [e2, Finset.prod_insert (by simp), mul_comm, ← mul_assoc, mul_inv_cancel, one_mul]

section Lift
variable {G E : Type*} [Group G] [Group E] (p : E →* G) (hc : ∀ z, p z = 1 → ∀ x, z * x = x * z)
include hc

theorem lift_central (y c : Fin n → E) (hcz : ∀ i, p (c i) = 1) (u : FreeGroup (Fin n)) :
    ∃ z, p z = 1 ∧ FreeGroup.lift (fun i => c i * y i) u = z * FreeGroup.lift y u := by
  induction u using FreeGroup.induction_on with
  | one => exact ⟨1, map_one p, by simp⟩
  | of i => exact ⟨c i, hcz i, by simp⟩
  | inv_of i _ => exact ⟨(c i)⁻¹, by rw [map_inv, hcz i, inv_one], by
      simp only [map_inv, FreeGroup.lift_apply_of, mul_inv_rev]; exact (hc _ (by rw [map_inv, hcz i, inv_one]) _).symm⟩
  | mul u v hu hv =>
    obtain ⟨z, hz, eu⟩ := hu; obtain ⟨z', hz', ev⟩ := hv
    refine ⟨z * z', by rw [map_mul, hz, hz', one_mul], ?_⟩
    rw [map_mul, map_mul, eu, ev, mul_assoc, ← mul_assoc (FreeGroup.lift y u), ← hc z' hz' (FreeGroup.lift y u)]; group

theorem lift_conj (y c : Fin n → E) (hcz : ∀ i, p (c i) = 1) (u : FreeGroup (Fin n)) (j : Fin n) :
    FreeGroup.lift (fun i => c i * y i) (u * FreeGroup.of j * u⁻¹) = c j * FreeGroup.lift y (u * FreeGroup.of j * u⁻¹) := by
  obtain ⟨z, hz, eu⟩ := lift_central p hc y c hcz u
  rw [map_mul, map_mul, map_inv, eu, FreeGroup.lift_apply_of, map_mul, map_mul, map_inv, FreeGroup.lift_apply_of]
  have h1 := hc (c j) (hcz j)
  have h2 := hc z hz
  set A := FreeGroup.lift y u
  calc z * A * (c j * y j) * (z * A)⁻¹ = z * (A * (c j * y j) * A⁻¹) * z⁻¹ := by group
    _ = A * (c j * y j) * A⁻¹ := by rw [h2, mul_inv_cancel_right]
    _ = c j * (A * y j * A⁻¹) := by rw [← mul_assoc A (c j), ← h1 A]; group

omit hc in
theorem prod_ofFn_mul_central {m : ℕ} (a y : Fin m → E) (ha : ∀ i, p (a i) = 1) (hc : ∀ z, p z = 1 → ∀ x, z * x = x * z) :
    (List.ofFn fun i => a i * y i).prod = (List.ofFn a).prod * (List.ofFn y).prod := by
  induction m with
  | zero => simp
  | succ m ih =>
    simp only [List.ofFn_succ, List.prod_cons]
    rw [ih (fun i => a i.succ) (fun i => y i.succ) (fun i => ha _)]
    have hz : p (List.ofFn fun i => a i.succ).prod = 1 := by
      have : (List.ofFn fun i => a i.succ).prod ∈ p.ker := list_prod_mem fun x hx => by
        obtain ⟨i, rfl⟩ := List.mem_ofFn.1 hx; exact ha _
      exact this
    rw [mul_assoc, mul_assoc, ← mul_assoc (y 0), ← hc _ hz (y 0)]; group

/-- **lifting**: every representation of the knot group of a closed braid into `G` lifts to any
central extension `E` of `G`, given with its kernel as the image of a commutative group `A` -/
theorem exists_lift {A : Type*} [CommGroup A] (ι : A →* E) (hιi : Function.Injective ι) (hι : ∀ z, p z = 1 → ∃ a, ι a = z) (hιp : ∀ a, p (ι a) = 1)
    (hp : Function.Surjective p) (ρ : β.group →* G) : ∃ ρ' : β.group →* E, p.comp ρ' = ρ := by
  choose y hy using fun i => hp (ρ (PresentedGroup.of i))
  have hY0 : ∀ u, p (FreeGroup.lift y u) = ρ (PresentedGroup.mk β.rels u) := fun u => by
    have : p.comp (FreeGroup.lift y) = ρ.comp (PresentedGroup.mk β.rels) := FreeGroup.ext_hom _ _ fun i => by
      simp only [MonoidHom.comp_apply, FreeGroup.lift_apply_of, hy]; rfl
    exact DFunLike.congr_fun this u
  have ha : ∀ i, p (FreeGroup.lift y (β.φ (FreeGroup.of i)) * (y i)⁻¹) = 1 := fun i => by
    simp only [map_mul, map_inv, hY0, mk_phi, hy]; exact mul_inv_cancel _
  choose a' ha' using fun i => hι _ (ha i)
  have hφy : ∀ i, FreeGroup.lift y (β.φ (FreeGroup.of i)) = ι (a' i) * y i := fun i => by rw [ha' i, inv_mul_cancel_right]
  -- the product of the `a' i` is one
  have hprod : ∏ i, a' i = 1 := by
    have h1 := congrArg (FreeGroup.lift y) β.prod
    simp only [map_list_prod, List.map_ofFn] at h1
    have h2 : (FreeGroup.lift y ∘ β.φ ∘ fun i => FreeGroup.of i) = fun i => ι (a' i) * y i := funext fun i => hφy i
    have h3 : (FreeGroup.lift y ∘ fun i => FreeGroup.of i) = y := funext fun i => by simp
    rw [h2, h3, prod_ofFn_mul_central p (fun i => ι (a' i)) y (fun i => hιp _) hc, mul_eq_right] at h1
    refine hιi ?_
    rw [map_one, ← List.prod_ofFn, map_list_prod, List.map_ofFn, ← h1]; rfl
  obtain ⟨c, hc'⟩ := cycle_solve β.e a' hprod
  have hrel : ∀ r ∈ β.rels, FreeGroup.lift (fun i => ι (c i) * y i) r = 1 := by
    rintro _ ⟨i, rfl⟩
    obtain ⟨t, rfl⟩ := β.e.surjective i
    rw [map_mul, map_inv, inv_mul_eq_one, FreeGroup.lift_apply_of, β.conj t,
      lift_conj p hc y (fun i => ι (c i)) (fun i => hιp _), ← β.conj t, hφy, ← mul_assoc, ← map_mul, hc' t]
  refine ⟨PresentedGroup.toGroup hrel, PresentedGroup.ext fun i => ?_⟩
  rw [MonoidHom.comp_apply, PresentedGroup.toGroup.of, map_mul, hιp, one_mul, hy]

end Lift
end BraidClosure
end QOU.Core.MilnorK
