import QOU.Core.MilnorK.BraidClosureLift

/-!
# BraidSymbol

**`2 {l, m} = 0` for a closed braid**: commuting elements of the knot group sent to upper triangular matrices with diagonal entries `l, m` give `2 {l, m} = 0` in `K₂(k)`.
-/

set_option autoImplicit false
namespace QOU.Core.MilnorK
variable {k : Type*} [Field k] [DecidableEq k]
open SL2

/-- the central subgroup as a homomorphism -/
noncomputable def Ext.ι : Multiplicative (MilnorK2 k) →* Ext k where
  toFun a := Ext.central a.toAdd
  map_one' := rfl
  map_mul' a b := by
    rw [Ext.central_mul]; refine Ext.ext ?_ ?_
    · change a.toAdd + b.toAdd = a.toAdd + b.toAdd; rfl
    · rfl

/-- **for a closed-braid knot group, `2 {l, m} = 0`**: if `ρ` sends two commuting elements of the knot
group to upper triangular matrices with diagonal entries `l` and `m`, then `2 {l, m} = 0` in `K₂(k)` -/
theorem two_sym2_eq_zero_of_braid {n : ℕ} (β : BraidClosure n) (ρ : β.group →* SL2 k) (g h : β.group) (hgh : g * h = h * g)
    (hg : (ρ g).c = 0) (hh : (ρ h).c = 0) :
    2 • sym2 (Units.mk0 (ρ g).a (upper_a_ne hg)) (Units.mk0 (ρ h).a (upper_a_ne hh)) = 0 := by
  have hc : ∀ z : Ext k, Ext.proj z = 1 → ∀ x, z * x = x * z := fun z hz x => by
    have : z = Ext.central z.z := Ext.ext rfl hz
    rw [this, Ext.central_mul]; refine Ext.ext ?_ ?_
    · change z.z + x.z = x.z + z.z + sigma x.g 1; rw [sigma_one_right, add_zero, add_comm]
    · exact (mul_one x.g).symm
  obtain ⟨ρ', hρ'⟩ := β.exists_lift Ext.proj hc (A := Multiplicative (MilnorK2 k)) Ext.ι
    (fun a b h => congrArg Ext.z h) (fun z hz => ⟨Multiplicative.ofAdd z.z, Ext.ext rfl hz.symm⟩) (fun _ => rfl)
    (fun g => ⟨⟨0, g⟩, rfl⟩) ρ
  have e : ∀ x, (ρ' x).g = ρ x := fun x => DFunLike.congr_fun hρ' x
  have hX : (ρ' g).g.c = 0 := by rw [e]; exact hg
  have hY : (ρ' h).g.c = 0 := by rw [e]; exact hh
  have := two_sym2_eq_zero_of_commute hX hY (by rw [← map_mul, hgh, map_mul])
  convert this using 3 <;> exact Units.ext (by simp only [Units.val_mk0, e])
end QOU.Core.MilnorK

#print axioms QOU.Core.MilnorK.two_sym2_eq_zero_of_braid
