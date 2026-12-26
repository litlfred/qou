import BraidKnotOctonion.SkewHowe.BalancedTensors
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# The coinvariants of a split algebra on `C ⊗ F`

Let a split algebra `H` act on the left of `C` and on the right of `F`. `BalancedTensors` decomposes
the tensors on which the two actions agree. This file decomposes the quotient `C ⊗_H F` of `C ⊗ F`
by all `h c ⊗ f - c ⊗ f h`: it is `⨁_l (e l) C ⊗ F (e l)` again (`coinvEquiv`), over every
commutative ring.

The natural map from the balanced tensors to the quotient is multiplication by the size of the block
on each part, so it is not an isomorphism when that number is not a unit. This is why the quotient
has its own proof.
-/

namespace QOU.SkewHowe

open scoped TensorProduct
open MulOpposite

variable {R H C F : Type*} [CommRing R] [Ring H] [Algebra R H] [AddCommGroup C] [Module R C]
  [AddCommGroup F] [Module R F]
variable (ρ : H →ₐ[R] Module.End R C) (N : H →ₐ[R] (Module.End R F)ᵐᵒᵖ)

/-- The span of all `h c ⊗ f - c ⊗ f h`. -/
noncomputable def cobalanced : Submodule R (C ⊗[R] F) :=
  ⨆ h, LinearMap.range (act ρ N h 1 - act ρ N 1 h)

theorem sub_mem_cobalanced (h : H) (w : C ⊗[R] F) :
    act ρ N h 1 w - act ρ N 1 h w ∈ cobalanced ρ N :=
  Submodule.mem_iSup_of_mem h ⟨w, rfl⟩

/-- Modulo the span, `h ⊗ k` acts as `1 ⊗ k h`. -/
theorem act_sub_mem (h k : H) (w : C ⊗[R] F) :
    act ρ N h k w - act ρ N 1 (k * h) w ∈ cobalanced ρ N := by
  have := sub_mem_cobalanced ρ N h (act ρ N 1 k w)
  rwa [act_act, act_act, mul_one, mul_one, one_mul] at this

/-- Generators of `H` are enough. -/
theorem cobalanced_le {G : Set H} (hG : Algebra.adjoin R G = ⊤) {S : Submodule R (C ⊗[R] F)}
    (hS : ∀ g ∈ G, ∀ w, act ρ N g 1 w - act ρ N 1 g w ∈ S) : cobalanced ρ N ≤ S := by
  refine iSup_le fun h => ?_
  rintro _ ⟨w, rfl⟩
  have hh : h ∈ Algebra.adjoin R G := by rw [hG]; exact Algebra.mem_top
  change act ρ N h 1 w - act ρ N 1 h w ∈ S
  induction hh using Algebra.adjoin_induction generalizing w with
  | mem h hh => exact hS h hh w
  | algebraMap r =>
    rw [Algebra.algebraMap_eq_smul_one, act_smul_left, act_smul_right, sub_self]
    exact S.zero_mem
  | add x y _ _ hx hy =>
    have e : act ρ N (x + y) 1 w - act ρ N 1 (x + y) w
        = (act ρ N x 1 w - act ρ N 1 x w) + (act ρ N y 1 w - act ρ N 1 y w) := by
      simp only [act, map_add, unop_add, TensorProduct.map_add_left, TensorProduct.map_add_right,
        LinearMap.add_apply]
      abel
    rw [e]
    exact S.add_mem (hx w) (hy w)
  | mul x y _ _ hx hy =>
    have a := hx (act ρ N y 1 w)
    have b := hy (act ρ N 1 x w)
    simp only [act_act, one_mul, mul_one] at a b
    simpa using S.add_mem a b

variable {L : Type*} [Fintype L] {S : L → Type*} [∀ l, Fintype (S l)] (Q : SplitSystem R H L S)

/-- The projection of `C ⊗ F` to the part `l` of the coinvariants. -/
noncomputable def coPart (l : L) : C ⊗[R] F →ₗ[R] leftPart ρ Q l ⊗[R] rightPart N Q l :=
  ∑ s, toPart ρ N Q l ∘ₗ act ρ N (Q.b l s) (Q.a l s)

theorem ofPart_coPart (l : L) (w : C ⊗[R] F) : ofPart ρ N Q l (coPart ρ N Q l w)
    = ∑ s, act ρ N (Q.e l * Q.b l s) (Q.a l s * Q.e l) w := by
  rw [coPart, LinearMap.sum_apply, map_sum]
  exact Finset.sum_congr rfl fun s _ => by rw [LinearMap.comp_apply, ofPart_toPart, act_act]

theorem ofPart_injective (l : L) : Function.Injective (ofPart ρ N Q l) :=
  Function.LeftInverse.injective (toPart_ofPart ρ N Q l)

theorem coPart_cobalanced (l : L) : cobalanced ρ N ≤ LinearMap.ker (coPart ρ N Q l) := by
  refine iSup_le fun h => ?_
  rintro _ ⟨w, rfl⟩
  rw [LinearMap.mem_ker]
  refine ofPart_injective ρ N Q l ?_
  rw [LinearMap.sub_apply, map_sub, map_sub, map_zero, sub_eq_zero, ofPart_coPart, ofPart_coPart]
  simp only [act_act, one_mul, mul_one]
  simp only [e_b_mul, mul_a_e, act_sum_left, act_sum_right, act_smul_left, act_smul_right]
  rw [Finset.sum_comm]

/-- The coefficients of a block. -/
theorem sum_corner (l : L) : ∑ s, (Q.c l (Q.a l s) * Q.c l (Q.b l s)) • Q.e l = Q.e l := by
  have h3 : Q.e l * 1 * Q.e l = Q.e l := by rw [mul_one, Q.idem]
  conv_rhs => rw [← h3, ← Q.sum_one, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_eq_single l]
  · rw [Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun s _ => ?_
    calc _ = Q.c l (Q.a l s) • (Q.c l (Q.b l s) • Q.e l) := by rw [smul_smul]
      _ = (Q.e l * Q.a l s * Q.e l) * Q.b l s * Q.e l := by
        rw [Q.corner, smul_mul_assoc, smul_mul_assoc, Q.corner]
      _ = _ := by simp only [mul_assoc]
  · intro m _ hm
    rw [Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_eq_zero fun s _ => ?_
    calc _ = (Q.e l * Q.a m s * Q.e m) * Q.b m s * Q.e l := by simp only [mul_assoc]
      _ = 0 := by rw [Q.orth l m _ (Ne.symm hm), zero_mul, zero_mul]
  · intro h'; exact absurd (Finset.mem_univ l) h'

theorem coPart_ofPart (l : L) (x : leftPart ρ Q l ⊗[R] rightPart N Q l) :
    coPart ρ N Q l (ofPart ρ N Q l x) = x := by
  refine ofPart_injective ρ N Q l ?_
  rw [ofPart_coPart]
  have h : ofPart ρ N Q l x = ∑ s, act ρ N ((Q.c l (Q.a l s) * Q.c l (Q.b l s)) • Q.e l) (Q.e l)
      (ofPart ρ N Q l x) := by
    rw [← act_sum_left, sum_corner, act_e_ofPart]
  conv_rhs => rw [h]
  refine Finset.sum_congr rfl fun s _ => ?_
  conv_lhs => rw [← act_e_ofPart, act_act, Q.corner, ← mul_assoc, Q.corner]
  rw [act_smul_left, act_smul_right, act_smul_left, smul_smul, mul_comm]

theorem coPart_ofPart_ne {l m : L} (hlm : m ≠ l) (x : leftPart ρ Q l ⊗[R] rightPart N Q l) :
    coPart ρ N Q m (ofPart ρ N Q l x) = 0 := by
  refine ofPart_injective ρ N Q m ?_
  rw [ofPart_coPart, map_zero, ← act_e_ofPart]
  refine Finset.sum_eq_zero fun s _ => ?_
  rw [act_act, Q.orth m l _ hlm, act_zero_left]

/-- Modulo the span, every tensor is the sum of its parts. -/
theorem sub_sum_mem (w : C ⊗[R] F) :
    ∑ l, ofPart ρ N Q l (coPart ρ N Q l w) - w ∈ cobalanced ρ N := by
  have e : w = ∑ l, ∑ s, act ρ N 1 (Q.a l s * Q.e l * (Q.e l * Q.b l s)) w := by
    conv_lhs => rw [← act_one_one ρ N w]
    rw [← Q.sum_one, act_sum_right]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [act_sum_right]
    refine Finset.sum_congr rfl fun s _ => ?_
    congr 2
    rw [mul_assoc (Q.a l s) (Q.e l) (Q.e l * Q.b l s), ← mul_assoc (Q.e l), Q.idem, mul_assoc]
  have e' : ∑ l, ofPart ρ N Q l (coPart ρ N Q l w) - w
      = ∑ l, ∑ s, (act ρ N (Q.e l * Q.b l s) (Q.a l s * Q.e l) w
        - act ρ N 1 (Q.a l s * Q.e l * (Q.e l * Q.b l s)) w) := by
    simp only [Finset.sum_sub_distrib, ofPart_coPart, ← e]
  rw [e']
  exact Submodule.sum_mem _ fun l _ => Submodule.sum_mem _ fun s _ => act_sub_mem ρ N _ _ w

/-- **Coinvariants of a split algebra**: `C ⊗_H F ≃ ⨁_l (e l) C ⊗ F (e l)`. -/
noncomputable def coinvEquiv : ((C ⊗[R] F) ⧸ cobalanced ρ N) ≃ₗ[R]
    ∀ l, leftPart ρ Q l ⊗[R] rightPart N Q l :=
  LinearEquiv.ofLinear
    ((cobalanced ρ N).liftQ (LinearMap.pi (coPart ρ N Q)) fun w hw => by
      rw [LinearMap.mem_ker]
      funext l
      exact coPart_cobalanced ρ N Q l hw)
    ((cobalanced ρ N).mkQ ∘ₗ ∑ l, ofPart ρ N Q l ∘ₗ LinearMap.proj l)
    (LinearMap.ext fun x => funext fun m => by
      change coPart ρ N Q m ((∑ l, ofPart ρ N Q l ∘ₗ LinearMap.proj l) x) = x m
      rw [LinearMap.sum_apply, map_sum, Finset.sum_eq_single m]
      · exact coPart_ofPart ρ N Q m (x m)
      · intro l _ hl; exact coPart_ofPart_ne ρ N Q (Ne.symm hl) _
      · intro h'; exact absurd (Finset.mem_univ m) h')
    (Submodule.linearMap_qext _ (LinearMap.ext fun w => by
      change (cobalanced ρ N).mkQ ((∑ l, ofPart ρ N Q l ∘ₗ LinearMap.proj l)
        fun l => coPart ρ N Q l w) = (cobalanced ρ N).mkQ w
      rw [← sub_eq_zero, ← map_sub, LinearMap.sum_apply]
      exact (Submodule.Quotient.mk_eq_zero _).2 (sub_sum_mem ρ N Q w)))

theorem coinvEquiv_mk (w : C ⊗[R] F) (l : L) :
    coinvEquiv ρ N Q ((cobalanced ρ N).mkQ w) l = coPart ρ N Q l w := rfl

/-- The projections commute with maps `g ⊗ g'` for which `g` commutes with the action on `C` and `g'`
with the action on `F`. -/
theorem ofPart_coPart_map (g : Module.End R C) (g' : Module.End R F) (l : L) (w : C ⊗[R] F)
    (hg : ∀ h, g ∘ₗ ρ h = ρ h ∘ₗ g) (hg' : ∀ h, g' ∘ₗ unop (N h) = unop (N h) ∘ₗ g') :
    ofPart ρ N Q l (coPart ρ N Q l (TensorProduct.map g g' w)) =
      TensorProduct.map g g' (ofPart ρ N Q l (coPart ρ N Q l w)) := by
  rw [ofPart_coPart, ofPart_coPart, map_sum]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [act, ← LinearMap.comp_apply, ← LinearMap.comp_apply, ← TensorProduct.map_comp,
    ← TensorProduct.map_comp, hg, hg']

end QOU.SkewHowe
