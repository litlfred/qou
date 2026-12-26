import BraidKnotOctonion.SkewHowe.Coinvariants
import Mathlib.Algebra.Field.IsField
import Mathlib.Algebra.Module.BigOperators
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# The commutant on the coinvariants of a split algebra

Let a split algebra `H` act on the left of `C` and on the right of `F`. The operators of `C` that
commute with `H` act on `C ⊗_H F`, and so do those of `F`. `exists_right_of_commute` shows that an
operator of `C ⊗_H F` that commutes with all the operators from `C` comes from `F`.

**Hypothesis.** Each part `M = (e l) C` is zero or has elements `x_k` and functionals `ψ_k` with
`Σ ψ_k(x_k) = 1` (`UnitTrace`). Over a field this always holds (`unitTrace_or`). Without it the
statement fails: if a nonzero `r` kills `M`, multiplication by `1 + r` on `F` cannot be told from the
identity.

**Proof.** For `x` in `M` the operator `x ψ_k` of `M` extends to an operator of `C` that commutes
with `H` (`rankOne`). So `Y [x ⊗ y] = Σ_k [x ψ_k ⊗ 1] Y [x_k ⊗ y] = [x ⊗ T y]` with
`T y = Σ_k (ψ_k ⊗ 1)(Y [x_k ⊗ y])`.
-/

namespace QOU.SkewHowe

open scoped TensorProduct
open MulOpposite

/-- The trace ideal of the module is everything. -/
def UnitTrace (R M : Type*) [CommRing R] [AddCommGroup M] [Module R M] : Prop :=
  ∃ (k : ℕ) (x : Fin k → M) (ψ : Fin k → M →ₗ[R] R), ∑ i, ψ i (x i) = 1

variable {R H C F : Type*} [CommRing R] [Ring H] [Algebra R H] [AddCommGroup C] [Module R C]
  [AddCommGroup F] [Module R F]
variable (ρ : H →ₐ[R] Module.End R C) (N : H →ₐ[R] (Module.End R F)ᵐᵒᵖ)
variable {L : Type*} [Fintype L] {S : L → Type*} [∀ l, Fintype (S l)] (Q : SplitSystem R H L S)

/-- The class of a tensor. -/
noncomputable abbrev cl : C ⊗[R] F →ₗ[R] (C ⊗[R] F) ⧸ cobalanced ρ N := (cobalanced ρ N).mkQ

theorem cl_act (h : H) (c : C) (f : F) : cl ρ N (ρ h c ⊗ₜ f) = cl ρ N (c ⊗ₜ unop (N h) f) := by
  rw [← sub_eq_zero, ← map_sub]
  refine (Submodule.Quotient.mk_eq_zero _).2 ?_
  have := sub_mem_cobalanced ρ N h (c ⊗ₜ[R] f)
  rwa [act, act, TensorProduct.map_tmul, TensorProduct.map_tmul, map_one, map_one, unop_one] at this

theorem map_left_act (g : Module.End R C) (hg : ∀ h, g * ρ h = ρ h * g) (k l : H) (w : C ⊗[R] F) :
    TensorProduct.map g 1 (act ρ N k l w) = act ρ N k l (TensorProduct.map g 1 w) := by
  have : TensorProduct.map g (1 : Module.End R F) ∘ₗ act ρ N k l
      = act ρ N k l ∘ₗ TensorProduct.map g 1 := by
    rw [act, ← TensorProduct.map_comp, ← TensorProduct.map_comp]
    exact congrArg₂ _ (hg k) rfl
  exact LinearMap.congr_fun this w

theorem map_right_act (g : Module.End R F) (hg : ∀ h, g * unop (N h) = unop (N h) * g) (k l : H)
    (w : C ⊗[R] F) :
    TensorProduct.map 1 g (act ρ N k l w) = act ρ N k l (TensorProduct.map 1 g w) := by
  have : TensorProduct.map (1 : Module.End R C) g ∘ₗ act ρ N k l
      = act ρ N k l ∘ₗ TensorProduct.map 1 g := by
    rw [act, ← TensorProduct.map_comp, ← TensorProduct.map_comp]
    exact congrArg₂ _ rfl (hg l)
  exact LinearMap.congr_fun this w

/-- An operator of `C` that commutes with `H`, on the coinvariants. -/
noncomputable def leftOp (g : Module.End R C) (hg : ∀ h, g * ρ h = ρ h * g) :
    Module.End R ((C ⊗[R] F) ⧸ cobalanced ρ N) :=
  (cobalanced ρ N).mapQ _ (TensorProduct.map g 1) (iSup_le fun h => by
    rintro _ ⟨w, rfl⟩
    rw [Submodule.mem_comap, LinearMap.sub_apply, map_sub, map_left_act ρ N g hg,
      map_left_act ρ N g hg]
    exact sub_mem_cobalanced ρ N h _)

theorem leftOp_cl (g : Module.End R C) (hg : ∀ h, g * ρ h = ρ h * g) (w : C ⊗[R] F) :
    leftOp ρ N g hg (cl ρ N w) = cl ρ N (TensorProduct.map g 1 w) := rfl

/-- An operator of `F` that commutes with `H`, on the coinvariants. -/
noncomputable def rightOp (g : Module.End R F) (hg : ∀ h, g * unop (N h) = unop (N h) * g) :
    Module.End R ((C ⊗[R] F) ⧸ cobalanced ρ N) :=
  (cobalanced ρ N).mapQ _ (TensorProduct.map 1 g) (iSup_le fun h => by
    rintro _ ⟨w, rfl⟩
    rw [Submodule.mem_comap, LinearMap.sub_apply, map_sub, map_right_act ρ N g hg,
      map_right_act ρ N g hg]
    exact sub_mem_cobalanced ρ N h _)

theorem rightOp_cl (g : Module.End R F) (hg : ∀ h, g * unop (N h) = unop (N h) * g)
    (w : C ⊗[R] F) : rightOp ρ N g hg (cl ρ N w) = cl ρ N (TensorProduct.map 1 g w) := rfl

/-- Maps out of the coinvariants are determined on the parts. -/
theorem coinv_ext {M : Type*} [AddCommGroup M] [Module R M]
    {f f' : ((C ⊗[R] F) ⧸ cobalanced ρ N) →ₗ[R] M}
    (h : ∀ l (x : leftPart ρ Q l) (y : rightPart N Q l),
      f (cl ρ N ((x : C) ⊗ₜ (y : F))) = f' (cl ρ N ((x : C) ⊗ₜ (y : F)))) : f = f' := by
  refine Submodule.linearMap_qext _ (LinearMap.ext fun w => ?_)
  have e : cl ρ N w = cl ρ N (∑ l, ofPart ρ N Q l (coPart ρ N Q l w)) := by
    rw [eq_comm, ← sub_eq_zero, ← map_sub]
    exact (Submodule.Quotient.mk_eq_zero _).2 (sub_sum_mem ρ N Q w)
  change f (cl ρ N w) = f' (cl ρ N w)
  rw [e, map_sum, map_sum, map_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  generalize coPart ρ N Q l w = z
  induction z using TensorProduct.induction_on with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul x y => exact h l x y

/-- The operator `Σ_s a_s e (x ψ) e b_s` of `C` made from `x` and a functional `ψ` of `(e l) C`. -/
noncomputable def rankOne (l : L) (x : leftPart ρ Q l) (ψ : leftPart ρ Q l →ₗ[R] R) :
    Module.End R C :=
  ∑ s, (ψ ∘ₗ (ρ (Q.e l)).rangeRestrict ∘ₗ ρ (Q.b l s)).smulRight (ρ (Q.a l s * Q.e l) x)

theorem rankOne_apply (l : L) (x : leftPart ρ Q l) (ψ : leftPart ρ Q l →ₗ[R] R) (c : C) :
    rankOne ρ Q l x ψ c = ∑ s, ψ ((ρ (Q.e l)).rangeRestrict (ρ (Q.b l s) c)) •
      ρ (Q.a l s * Q.e l) x := by
  rw [rankOne, LinearMap.sum_apply]; rfl

/-- Right multiplication, inside the part. -/
theorem restrict_b_mul (l : L) (s : S l) (h : H) (c : C) :
    (ρ (Q.e l)).rangeRestrict (ρ (Q.b l s) (ρ h c)) =
      ∑ r, Q.c l (Q.b l s * h * Q.a l r) • (ρ (Q.e l)).rangeRestrict (ρ (Q.b l r) c) := by
  refine Subtype.ext ?_
  rw [Submodule.coe_sum]
  have := congrArg (fun k => ρ k c) (e_b_mul Q l s h)
  simp only [map_mul, map_sum, map_smul, LinearMap.sum_apply] at this
  exact this

theorem rankOne_commute (l : L) (x : leftPart ρ Q l) (ψ : leftPart ρ Q l →ₗ[R] R) (h : H) :
    rankOne ρ Q l x ψ * ρ h = ρ h * rankOne ρ Q l x ψ := by
  refine LinearMap.ext fun c => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, rankOne_apply, rankOne_apply, map_sum]
  have h1 : ∀ s, ρ h (ρ (Q.a l s * Q.e l) x) =
      ∑ r, Q.c l (Q.b l r * h * Q.a l s) • ρ (Q.a l r * Q.e l) x := fun s => by
    rw [← Module.End.mul_apply, ← map_mul, mul_a_e, map_sum, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun r _ => by rw [map_smul]; rfl
  simp only [restrict_b_mul, map_sum, map_smul, Finset.sum_smul, h1, Finset.smul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun s _ => ?_
  rw [smul_eq_mul, smul_smul, mul_comm]

/-- `Σ_s c(b_s) a_s e = e`. -/
theorem sum_a (l : L) : ∑ s, Q.c l (Q.b l s) • (Q.a l s * Q.e l) = Q.e l := by
  conv_rhs => rw [← one_mul (Q.e l), ← Q.sum_one, Finset.sum_mul]
  symm
  rw [Finset.sum_eq_single l]
  · rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun s _ => Eq.symm ?_
    calc _ = Q.a l s * (Q.c l (Q.b l s) • Q.e l) := by rw [mul_smul_comm]
      _ = _ := by rw [← Q.corner]; simp only [mul_assoc]
  · intro m _ hm
    rw [Finset.sum_mul]
    refine Finset.sum_eq_zero fun s _ => ?_
    calc _ = Q.a m s * (Q.e m * Q.b m s * Q.e l) := by simp only [mul_assoc]
      _ = 0 := by rw [Q.orth m l _ hm, mul_zero]
  · intro h'; exact absurd (Finset.mem_univ l) h'

theorem e_part (l : L) (x : leftPart ρ Q l) : ρ (Q.e l) (x : C) = x := by
  obtain ⟨x, y, rfl⟩ := x
  change ρ (Q.e l) (ρ (Q.e l) y) = ρ (Q.e l) y
  rw [← Module.End.mul_apply, ← map_mul, Q.idem]

theorem e_part' (l : L) (y : rightPart N Q l) : unop (N (Q.e l)) (y : F) = y := by
  obtain ⟨z, y, rfl⟩ := y
  change unop (N (Q.e l)) (unop (N (Q.e l)) y) = unop (N (Q.e l)) y
  rw [← Module.End.mul_apply, ← unop_mul, ← map_mul, Q.idem]

theorem rankOne_part (l : L) (x z : leftPart ρ Q l) (ψ : leftPart ρ Q l →ₗ[R] R) :
    rankOne ρ Q l x ψ z = ψ z • (x : C) := by
  have h : ∀ s, (ρ (Q.e l)).rangeRestrict (ρ (Q.b l s) z) = Q.c l (Q.b l s) • z := fun s => by
    refine Subtype.ext ?_
    change ρ (Q.e l) (ρ (Q.b l s) z) = Q.c l (Q.b l s) • (z : C)
    conv_lhs => rw [← e_part ρ Q l z]
    rw [← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul, ← map_mul, Q.corner,
      map_smul, LinearMap.smul_apply, e_part]
  rw [rankOne_apply]
  simp only [h, map_smul, smul_eq_mul]
  have e : ρ (∑ s, Q.c l (Q.b l s) • (Q.a l s * Q.e l)) x = x := by rw [sum_a, e_part]
  conv_rhs => rw [← e]
  rw [map_sum, LinearMap.sum_apply, Finset.smul_sum]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [map_smul, LinearMap.smul_apply, smul_smul, mul_comm]

/-- The contraction of the part `l` with a functional. -/
noncomputable def contract (l : L) (ψ : leftPart ρ Q l →ₗ[R] R) :
    ((C ⊗[R] F) ⧸ cobalanced ρ N) →ₗ[R] rightPart N Q l :=
  (TensorProduct.lid R _).toLinearMap ∘ₗ TensorProduct.map ψ (LinearMap.id : Module.End R (rightPart N Q l)) ∘ₗ
    (cobalanced ρ N).liftQ (coPart ρ N Q l) (coPart_cobalanced ρ N Q l)

/-- `[x ψ ⊗ 1] z = [x ⊗ (ψ ⊗ 1) z]`. -/
theorem leftOp_rankOne (l : L) (x : leftPart ρ Q l) (ψ : leftPart ρ Q l →ₗ[R] R)
    (z : (C ⊗[R] F) ⧸ cobalanced ρ N) :
    leftOp ρ N _ (rankOne_commute ρ Q l x ψ) z = cl ρ N ((x : C) ⊗ₜ (contract ρ N Q l ψ z : F)) := by
  obtain ⟨w, rfl⟩ := Submodule.mkQ_surjective _ z
  change cl ρ N (TensorProduct.map _ 1 w) = cl ρ N ((x : C) ⊗ₜ
    ((TensorProduct.lid R (rightPart N Q l) (TensorProduct.map ψ (LinearMap.id : Module.End R (rightPart N Q l)) (coPart ρ N Q l w))) : F))
  induction w using TensorProduct.induction_on with
  | zero => simp
  | add a b ha hb =>
    simp only [map_add, ha, hb, Submodule.coe_add, TensorProduct.tmul_add]
  | tmul c f =>
    rw [TensorProduct.map_tmul, rankOne_apply, Module.End.one_apply, TensorProduct.sum_tmul, map_sum,
      coPart, LinearMap.sum_apply, map_sum, map_sum, Submodule.coe_sum, TensorProduct.tmul_sum,
      map_sum]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [← TensorProduct.smul_tmul', map_smul, cl_act, ← map_smul, ← TensorProduct.tmul_smul]
    congr 2
    rw [map_mul, unop_mul]
    rfl

/-- `Σ_s c(a_s) e b_s = e`. -/
theorem sum_b (l : L) : ∑ s, Q.c l (Q.a l s) • (Q.e l * Q.b l s) = Q.e l := by
  conv_rhs => rw [← mul_one (Q.e l), ← Q.sum_one, Finset.mul_sum]
  symm
  rw [Finset.sum_eq_single l]
  · rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun s _ => Eq.symm ?_
    calc _ = (Q.c l (Q.a l s) • Q.e l) * Q.b l s := by rw [smul_mul_assoc]
      _ = _ := by rw [← Q.corner]; simp only [mul_assoc]
  · intro m _ hm
    rw [Finset.mul_sum]
    refine Finset.sum_eq_zero fun s _ => ?_
    calc _ = Q.e l * Q.a m s * Q.e m * Q.b m s := by simp only [mul_assoc]
      _ = 0 := by rw [Q.orth l m _ (Ne.symm hm), zero_mul]
  · intro h'; exact absurd (Finset.mem_univ l) h'

/-- The operator of `F` with the given restrictions to the parts. -/
noncomputable def extendRight (T : ∀ l, Module.End R (rightPart N Q l)) : Module.End R F :=
  ∑ l, ∑ s, unop (N (Q.e l * Q.b l s)) ∘ₗ (rightPart N Q l).subtype ∘ₗ T l ∘ₗ
    (unop (N (Q.e l))).rangeRestrict ∘ₗ unop (N (Q.a l s))

theorem extendRight_apply (T : ∀ l, Module.End R (rightPart N Q l)) (f : F) :
    extendRight N Q T f = ∑ l, ∑ s, unop (N (Q.e l * Q.b l s))
      (T l ((unop (N (Q.e l))).rangeRestrict (unop (N (Q.a l s)) f))) := by
  simp only [extendRight, LinearMap.sum_apply]; rfl

theorem restrict_mul_a (l : L) (s : S l) (h : H) (f : F) :
    (unop (N (Q.e l))).rangeRestrict (unop (N (Q.a l s)) (unop (N h) f)) =
      ∑ r, Q.c l (Q.b l r * h * Q.a l s) •
        (unop (N (Q.e l))).rangeRestrict (unop (N (Q.a l r)) f) := by
  refine Subtype.ext ?_
  rw [Submodule.coe_sum]
  have := congrArg (fun k => unop (N k) f) (mul_a_e Q l s h)
  simp only [map_mul, map_sum, map_smul, unop_mul, Finset.unop_sum, unop_smul,
    LinearMap.sum_apply] at this
  exact this

theorem extendRight_commute (T : ∀ l, Module.End R (rightPart N Q l)) (h : H) :
    extendRight N Q T * unop (N h) = unop (N h) * extendRight N Q T := by
  refine LinearMap.ext fun f => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, extendRight_apply, extendRight_apply, map_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  have h1 : ∀ s (v : F), unop (N h) (unop (N (Q.e l * Q.b l s)) v) =
      ∑ r, Q.c l (Q.b l s * h * Q.a l r) • unop (N (Q.e l * Q.b l r)) v := fun s v => by
    rw [← Module.End.mul_apply, ← unop_mul, ← map_mul, e_b_mul, map_sum, Finset.unop_sum,
      LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun r _ => by rw [map_smul]; rfl
  simp only [restrict_mul_a, map_sum, map_smul, h1, Submodule.coe_sum, Submodule.coe_smul]
  rw [Finset.sum_comm]

theorem extendRight_part (T : ∀ l, Module.End R (rightPart N Q l)) (l : L) (y : rightPart N Q l) :
    extendRight N Q T y = T l y := by
  have h : ∀ m s, unop (N (Q.e m)) (unop (N (Q.a m s)) (y : F))
      = unop (N (Q.e l * Q.a m s * Q.e m)) y := fun m s => by
    conv_lhs => rw [← e_part' N Q l y]
    simp only [← Module.End.mul_apply, ← unop_mul, ← map_mul, mul_assoc]
  rw [extendRight_apply, Finset.sum_eq_single l]
  · have h1 : ∀ s, (unop (N (Q.e l))).rangeRestrict (unop (N (Q.a l s)) y)
        = Q.c l (Q.a l s) • y := fun s => by
      refine Subtype.ext ?_
      change unop (N (Q.e l)) (unop (N (Q.a l s)) (y : F)) = Q.c l (Q.a l s) • (y : F)
      rw [h, Q.corner, map_smul, unop_smul, LinearMap.smul_apply, e_part']
    simp only [h1, map_smul]
    have e : unop (N (∑ s, Q.c l (Q.a l s) • (Q.e l * Q.b l s))) (T l y : F) = T l y := by
      rw [sum_b, e_part']
    conv_rhs => rw [← e]
    rw [map_sum, Finset.unop_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [map_smul, unop_smul, LinearMap.smul_apply, Submodule.coe_smul, map_smul]
  · intro m _ hm
    refine Finset.sum_eq_zero fun s _ => ?_
    have h1 : (unop (N (Q.e m))).rangeRestrict (unop (N (Q.a m s)) y) = 0 := by
      refine Subtype.ext ?_
      change unop (N (Q.e m)) (unop (N (Q.a m s)) (y : F)) = 0
      rw [h, Q.orth l m _ (Ne.symm hm), map_zero]; rfl
    rw [h1, map_zero]
    exact map_zero _
  · intro h'; exact absurd (Finset.mem_univ l) h'

/-- **The commutant of the operators from `C` consists of the operators from `F`.** -/
theorem exists_right_of_commute
    (hM : ∀ l, (∀ x : leftPart ρ Q l, x = 0) ∨ UnitTrace R (leftPart ρ Q l))
    (Y : Module.End R ((C ⊗[R] F) ⧸ cobalanced ρ N))
    (hY : ∀ g hg, Y * leftOp ρ N g hg = leftOp ρ N g hg * Y) :
    ∃ g, ∃ hg : ∀ h, g * unop (N h) = unop (N h) * g, Y = rightOp ρ N g hg := by
  have key : ∀ l, ∃ T : Module.End R (rightPart N Q l), ∀ (x : leftPart ρ Q l) (y : rightPart N Q l),
      Y (cl ρ N ((x : C) ⊗ₜ (y : F))) = cl ρ N ((x : C) ⊗ₜ (T y : F)) := by
    intro l
    rcases hM l with h0 | ⟨k, x', ψ, h1⟩
    · refine ⟨0, fun x y => ?_⟩
      rw [h0 x]; simp
    · refine ⟨∑ i, contract ρ N Q l (ψ i) ∘ₗ Y ∘ₗ cl ρ N ∘ₗ
        TensorProduct.mk R C F (x' i) ∘ₗ (rightPart N Q l).subtype, fun x y => ?_⟩
      have e : (x : C) ⊗ₜ[R] (y : F) = ∑ i, TensorProduct.map (rankOne ρ Q l x (ψ i)) 1
          ((x' i : C) ⊗ₜ[R] (y : F)) := by
        simp only [TensorProduct.map_tmul, rankOne_part, Module.End.one_apply]
        rw [← TensorProduct.sum_tmul, ← Finset.sum_smul, h1, one_smul]
      rw [e, map_sum, map_sum, LinearMap.sum_apply, Submodule.coe_sum, TensorProduct.tmul_sum,
        map_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      have h2 := LinearMap.congr_fun (hY _ (rankOne_commute ρ Q l x (ψ i)))
        (cl ρ N ((x' i : C) ⊗ₜ[R] (y : F)))
      rw [Module.End.mul_apply, Module.End.mul_apply, leftOp_cl, leftOp_rankOne] at h2
      exact h2
  choose T hT using key
  refine ⟨extendRight N Q T, extendRight_commute N Q T, coinv_ext ρ N Q fun l x y => ?_⟩
  rw [hT, rightOp_cl, TensorProduct.map_tmul, extendRight_part, Module.End.one_apply]

/-- Over a field every module is zero or has a unit trace. -/
theorem unitTrace_or {K M : Type*} [CommRing K] (hK : IsField K) [AddCommGroup M] [Module K M] :
    (∀ x : M, x = 0) ∨ UnitTrace K M := by
  letI := hK.toField
  by_cases h : ∀ x : M, x = 0
  · exact Or.inl h
  · push_neg at h
    obtain ⟨x, hx⟩ := h
    obtain ⟨ψ, hψ⟩ : ∃ ψ : M →ₗ[K] K, ψ x ≠ 0 := by
      by_contra hc
      push_neg at hc
      exact hx ((Module.forall_dual_apply_eq_zero_iff K x).1 hc)
    exact Or.inr ⟨1, fun _ => x, fun _ => (ψ x)⁻¹ • ψ, by simp [hψ]⟩

end QOU.SkewHowe
