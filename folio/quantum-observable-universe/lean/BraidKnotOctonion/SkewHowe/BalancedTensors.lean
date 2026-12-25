import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.Algebra.Algebra.Opposite
import Mathlib.Algebra.Algebra.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# Balanced tensors and split algebras

Let `H` be an algebra over a commutative ring `R`, let `C` be a left `H`-module and `F` a right
`H`-module. A tensor `w ∈ C ⊗ F` is *balanced* when `(h ⊗ 1) w = (1 ⊗ h) w` for every `h`.

`SplitSystem` is the data of a split algebra: idempotents `e l` with `e l * h * e l` a multiple of
`e l` and `e l * h * e m = 0` for `l ≠ m`, and a decomposition `1 = Σ_l Σ_s a l s * e l * b l s`.
For such an `H`, `balancedEquiv` is the decomposition

`{balanced tensors} ≃ ⨁_l (e l) C ⊗ F (e l)`.

It is compatible with all maps of `C` and `F` that commute with `H`
(`balancedEquiv_map`). Everything holds over any commutative ring.
-/

namespace QOU.SkewHowe

open scoped TensorProduct
open MulOpposite

variable {R H C F : Type*} [CommRing R] [Ring H] [Algebra R H]
  [AddCommGroup C] [Module R C] [AddCommGroup F] [Module R F]

/-- The data of a split algebra: one idempotent for each block, and the unit as a sum of
conjugates of them. -/
structure SplitSystem (R H : Type*) [CommRing R] [Ring H] [Algebra R H] (L : Type*) [Fintype L]
    (S : L → Type*) [∀ l, Fintype (S l)] where
  /-- The idempotent of the block. -/
  e : L → H
  /-- The left factors. -/
  a : ∀ l, S l → H
  /-- The right factors. -/
  b : ∀ l, S l → H
  /-- The coefficient of `e l * h * e l`. -/
  c : L → H → R
  idem : ∀ l, e l * e l = e l
  corner : ∀ l h, e l * h * e l = c l h • e l
  orth : ∀ l m h, l ≠ m → e l * h * e m = 0
  sum_one : ∑ l, ∑ s, a l s * e l * b l s = 1

/-- The coordinate map `x ↦ x t • δ_s` of `S → R`. -/
def coordUnit (R : Type*) [CommRing R] {S : Type*} [DecidableEq S] (s t : S) :
    Module.End R (S → R) :=
  LinearMap.single R (fun _ => R) s ∘ₗ LinearMap.proj t

theorem coordUnit_mul_mul {S : Type*} [DecidableEq S] (f : Module.End R (S → R)) (r s t u : S) :
    coordUnit R r s * f * coordUnit R t u = f (Pi.single t 1) s • coordUnit R r u := by
  refine LinearMap.ext fun x => ?_
  change (Pi.single r (f (Pi.single t (x u)) s) : S → R) =
    f (Pi.single t 1) s • (Pi.single r (x u) : S → R)
  have h : (Pi.single t (x u) : S → R) = x u • (Pi.single t 1 : S → R) := by
    rw [← Pi.single_smul, smul_eq_mul, mul_one]
  rw [h, map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]
  exact Pi.single_smul (f := fun _ : S => R) r (f (Pi.single t 1) s) (x u)

theorem coordUnit_mul {S : Type*} [DecidableEq S] (r s t : S) :
    coordUnit R r s * coordUnit R s t = coordUnit R r t := by
  refine LinearMap.ext fun x => ?_
  change (Pi.single r ((Pi.single s (x t) : S → R) s) : S → R) = Pi.single r (x t)
  rw [Pi.single_eq_same]

theorem sum_coordUnit {S : Type*} [Fintype S] [DecidableEq S] :
    ∑ s, coordUnit R s s = (1 : Module.End R (S → R)) := by
  refine LinearMap.ext fun x => ?_
  rw [LinearMap.sum_apply]
  exact Finset.univ_sum_single x

/-- **An algebra that is a product of endomorphism algebras is split.** -/
def SplitSystem.ofBlocks {L : Type*} [Fintype L] [DecidableEq L] {S : L → Type*}
    [∀ l, Fintype (S l)] [∀ l, DecidableEq (S l)]
    (Φ : H ≃ₐ[R] ∀ l, Module.End R (S l → R)) (t : ∀ l, S l) : SplitSystem R H L S where
  e l := Φ.symm (Pi.single l (coordUnit R (t l) (t l)))
  a l s := Φ.symm (Pi.single l (coordUnit R s (t l)))
  b l s := Φ.symm (Pi.single l (coordUnit R (t l) s))
  c l h := Φ h l (Pi.single (t l) 1) (t l)
  idem l := by rw [← map_mul, ← Pi.single_mul, coordUnit_mul]
  corner l h := by
    refine Φ.injective ?_
    rw [map_mul, map_mul, map_smul, AlgEquiv.apply_symm_apply]
    funext m
    by_cases hm : m = l
    · subst hm
      simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_same]
      exact coordUnit_mul_mul _ _ _ _ _
    · simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_of_ne hm, zero_mul, smul_zero]
  orth l m h hlm := by
    refine Φ.injective ?_
    rw [map_mul, map_mul, map_zero, AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply]
    funext k
    by_cases hk : k = l
    · subst hk
      simp only [Pi.mul_apply, Pi.single_eq_of_ne hlm, mul_zero, Pi.zero_apply]
    · simp only [Pi.mul_apply, Pi.single_eq_of_ne hk, zero_mul, Pi.zero_apply]
  sum_one := by
    refine Φ.injective ?_
    simp only [map_sum, map_mul, map_one, AlgEquiv.apply_symm_apply, ← Pi.single_mul,
      coordUnit_mul]
    funext m
    simp only [Finset.sum_apply]
    rw [Finset.sum_eq_single m]
    · simp only [Pi.single_eq_same]; exact sum_coordUnit
    · intro l _ hl
      exact Finset.sum_eq_zero fun s _ => Pi.single_eq_of_ne (Ne.symm hl) _
    · intro h'; exact absurd (Finset.mem_univ m) h'

section Balanced

variable (ρ : H →ₐ[R] Module.End R C) (N : H →ₐ[R] (Module.End R F)ᵐᵒᵖ)

/-- The operator `h ⊗ k` on `C ⊗ F`: `h` acts on the left of `C`, `k` on the right of `F`. -/
noncomputable def act (h k : H) : Module.End R (C ⊗[R] F) :=
  TensorProduct.map (ρ h) (unop (N k))

theorem act_act (h h' k k' : H) (w : C ⊗[R] F) :
    act ρ N h k (act ρ N h' k' w) = act ρ N (h * h') (k' * k) w := by
  rw [act, act, act, map_mul, map_mul, unop_mul, ← LinearMap.comp_apply, ← TensorProduct.map_comp]
  rfl

theorem act_one_one (w : C ⊗[R] F) : act ρ N 1 1 w = w := by
  rw [act, map_one, map_one, unop_one]
  exact LinearMap.congr_fun TensorProduct.map_id w

theorem act_smul_left (r : R) (h k : H) (w : C ⊗[R] F) :
    act ρ N (r • h) k w = r • act ρ N h k w := by
  rw [act, act, map_smul, TensorProduct.map_smul_left]; rfl

theorem act_smul_right (r : R) (h k : H) (w : C ⊗[R] F) :
    act ρ N h (r • k) w = r • act ρ N h k w := by
  rw [act, act, map_smul, unop_smul, TensorProduct.map_smul_right]; rfl

theorem act_sum_left {ι : Type*} (s : Finset ι) (h : ι → H) (k : H) (w : C ⊗[R] F) :
    act ρ N (∑ i ∈ s, h i) k w = ∑ i ∈ s, act ρ N (h i) k w := by
  rw [act, map_sum]
  exact LinearMap.congr_fun
    (map_sum ((TensorProduct.mapBilinear (RingHom.id R) (M := C) (N := F) (M₂ := C) (N₂ := F)).flip (unop (N k))) (fun i => ρ (h i)) s) w |>.trans
      (LinearMap.sum_apply _ _ _)

theorem act_sum_right {ι : Type*} (s : Finset ι) (h : H) (k : ι → H) (w : C ⊗[R] F) :
    act ρ N h (∑ i ∈ s, k i) w = ∑ i ∈ s, act ρ N h (k i) w := by
  rw [act, map_sum, show unop (∑ i ∈ s, N (k i)) = ∑ i ∈ s, unop (N (k i)) from
    map_sum (opAddEquiv (α := Module.End R F)).symm _ _]
  exact LinearMap.congr_fun
    (map_sum (TensorProduct.mapBilinear (RingHom.id R) (M := C) (N := F) (M₂ := C) (N₂ := F) (ρ h)) (fun i => unop (N (k i))) s) w |>.trans
      (LinearMap.sum_apply _ _ _)

theorem act_zero_left (k : H) (w : C ⊗[R] F) : act ρ N 0 k w = 0 := by simp [act]

/-- The balanced tensors. -/
noncomputable def balanced : Submodule R (C ⊗[R] F) where
  carrier := {w | ∀ h, act ρ N h 1 w = act ρ N 1 h w}
  add_mem' hv hw h := by rw [map_add, map_add, hv h, hw h]
  zero_mem' h := by rw [map_zero, map_zero]
  smul_mem' r w hw h := by rw [map_smul, map_smul, hw h]

theorem mem_balanced {w : C ⊗[R] F} :
    w ∈ balanced ρ N ↔ ∀ h, act ρ N h 1 w = act ρ N 1 h w := Iff.rfl

theorem act_of_balanced {w : C ⊗[R] F} (hw : w ∈ balanced ρ N) (h k : H) :
    act ρ N h k w = act ρ N (h * k) 1 w := by
  have h1 := act_act ρ N h 1 1 k w
  have h2 := act_act ρ N h k 1 1 w
  rw [mul_one, mul_one] at h1
  rw [one_mul] at h2
  rw [← h1, ← hw k, h2]

variable {L : Type*} [Fintype L] {S : L → Type*} [∀ l, Fintype (S l)] (Q : SplitSystem R H L S)

/-- The part `(e l) C`. -/
noncomputable abbrev leftPart (l : L) : Submodule R C := LinearMap.range (ρ (Q.e l))

/-- The part `F (e l)`. -/
noncomputable abbrev rightPart (l : L) : Submodule R F := LinearMap.range (unop (N (Q.e l)))

/-- The projection `C ⊗ F → (e l) C ⊗ F (e l)`. -/
noncomputable def toPart (l : L) : C ⊗[R] F →ₗ[R] leftPart ρ Q l ⊗[R] rightPart N Q l :=
  TensorProduct.map (ρ (Q.e l)).rangeRestrict (unop (N (Q.e l))).rangeRestrict

/-- The inclusion `(e l) C ⊗ F (e l) → C ⊗ F`. -/
noncomputable def ofPart (l : L) : leftPart ρ Q l ⊗[R] rightPart N Q l →ₗ[R] C ⊗[R] F :=
  TensorProduct.map (Submodule.subtype _) (Submodule.subtype _)

theorem ofPart_toPart (l : L) (w : C ⊗[R] F) :
    ofPart ρ N Q l (toPart ρ N Q l w) = act ρ N (Q.e l) (Q.e l) w := by
  rw [ofPart, toPart, ← LinearMap.comp_apply, ← TensorProduct.map_comp]
  rfl

theorem toPart_ofPart (l : L) (x : leftPart ρ Q l ⊗[R] rightPart N Q l) :
    toPart ρ N Q l (ofPart ρ N Q l x) = x := by
  rw [ofPart, toPart, ← LinearMap.comp_apply, ← TensorProduct.map_comp]
  have h1 : (ρ (Q.e l)).rangeRestrict ∘ₗ (leftPart ρ Q l).subtype = LinearMap.id := by
    ext ⟨_, y, rfl⟩
    change ρ (Q.e l) (ρ (Q.e l) y) = ρ (Q.e l) y
    rw [← Module.End.mul_apply, ← map_mul, Q.idem]
  have h2 : (unop (N (Q.e l))).rangeRestrict ∘ₗ (rightPart N Q l).subtype = LinearMap.id := by
    ext ⟨_, y, rfl⟩
    change unop (N (Q.e l)) (unop (N (Q.e l)) y) = unop (N (Q.e l)) y
    rw [← Module.End.mul_apply, ← unop_mul, ← map_mul, Q.idem]
  rw [h1, h2, TensorProduct.map_id]
  rfl

theorem act_e_ofPart (l : L) (x : leftPart ρ Q l ⊗[R] rightPart N Q l) :
    act ρ N (Q.e l) (Q.e l) (ofPart ρ N Q l x) = ofPart ρ N Q l x := by
  rw [← ofPart_toPart, toPart_ofPart]

/-- The balanced tensor of an element of `(e l) C ⊗ F (e l)`. -/
noncomputable def spread (l : L) : leftPart ρ Q l ⊗[R] rightPart N Q l →ₗ[R] C ⊗[R] F :=
  ∑ s, act ρ N (Q.a l s) (Q.b l s) ∘ₗ ofPart ρ N Q l

theorem spread_apply (l : L) (x) :
    spread ρ N Q l x = ∑ s, act ρ N (Q.a l s * Q.e l) (Q.e l * Q.b l s)
      (ofPart ρ N Q l x) := by
  rw [spread, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [LinearMap.comp_apply, ← act_act, act_e_ofPart]

/-- Left multiplication on the elements `a l s * e l`. -/
theorem mul_a_e (l : L) (s : S l) (h : H) : h * (Q.a l s * Q.e l) =
    ∑ r, Q.c l (Q.b l r * h * Q.a l s) • (Q.a l r * Q.e l) := by
  conv_lhs => rw [← one_mul (h * _), ← Q.sum_one, Finset.sum_mul]
  rw [Finset.sum_eq_single l]
  · rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [← mul_smul_comm, ← Q.corner]
    simp only [mul_assoc]
  · intro m _ hm
    rw [Finset.sum_mul]
    refine Finset.sum_eq_zero fun r _ => ?_
    have := Q.orth m l (Q.b m r * h * Q.a l s) hm
    calc _ = Q.a m r * (Q.e m * (Q.b m r * h * Q.a l s) * Q.e l) := by simp only [mul_assoc]
      _ = 0 := by rw [this, mul_zero]
  · intro h'; exact absurd (Finset.mem_univ l) h'

/-- Right multiplication on the elements `e l * b l s`. -/
theorem e_b_mul (l : L) (s : S l) (h : H) : Q.e l * Q.b l s * h =
    ∑ r, Q.c l (Q.b l s * h * Q.a l r) • (Q.e l * Q.b l r) := by
  conv_lhs => rw [← mul_one (_ * h), ← Q.sum_one, Finset.mul_sum]
  rw [Finset.sum_eq_single l]
  · rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [← smul_mul_assoc, ← Q.corner]
    simp only [mul_assoc]
  · intro m _ hm
    rw [Finset.mul_sum]
    refine Finset.sum_eq_zero fun r _ => ?_
    have := Q.orth l m (Q.b l s * h * Q.a m r) (Ne.symm hm)
    calc _ = (Q.e l * (Q.b l s * h * Q.a m r) * Q.e m) * Q.b m r := by simp only [mul_assoc]
      _ = 0 := by rw [this, zero_mul]
  · intro h'; exact absurd (Finset.mem_univ l) h'

theorem spread_mem (l : L) (x) : spread ρ N Q l x ∈ balanced ρ N := fun h => by
  rw [spread_apply, map_sum, map_sum]
  have hL : ∀ s, act ρ N h 1 (act ρ N (Q.a l s * Q.e l) (Q.e l * Q.b l s)
      (ofPart ρ N Q l x)) = ∑ r, Q.c l (Q.b l r * h * Q.a l s) •
        act ρ N (Q.a l r * Q.e l) (Q.e l * Q.b l s) (ofPart ρ N Q l x) := fun s => by
    rw [act_act, mul_one, mul_a_e, act_sum_left]
    exact Finset.sum_congr rfl fun r _ => act_smul_left ρ N _ _ _ _
  have hR : ∀ s, act ρ N 1 h (act ρ N (Q.a l s * Q.e l) (Q.e l * Q.b l s)
      (ofPart ρ N Q l x)) = ∑ r, Q.c l (Q.b l s * h * Q.a l r) •
        act ρ N (Q.a l s * Q.e l) (Q.e l * Q.b l r) (ofPart ρ N Q l x) := fun s => by
    rw [act_act, one_mul, e_b_mul, act_sum_right]
    exact Finset.sum_congr rfl fun r _ => act_smul_right ρ N _ _ _ _
  rw [Finset.sum_congr rfl fun s _ => hL s, Finset.sum_congr rfl fun s _ => hR s,
    Finset.sum_comm]

theorem act_e_spread_ne {l m : L} (hlm : m ≠ l) (x) :
    act ρ N (Q.e m) (Q.e m) (spread ρ N Q l x) = 0 := by
  rw [spread_apply, map_sum]
  refine Finset.sum_eq_zero fun s _ => ?_
  rw [act_act, ← mul_assoc, Q.orth m l _ hlm, act_zero_left]

theorem act_e_spread (l : L) (x) :
    act ρ N (Q.e l) (Q.e l) (spread ρ N Q l x) = ofPart ρ N Q l x := by
  rw [spread_apply, map_sum]
  have h1 : ∀ s, act ρ N (Q.e l) (Q.e l) (act ρ N (Q.a l s * Q.e l) (Q.e l * Q.b l s)
      (ofPart ρ N Q l x)) =
        act ρ N ((Q.c l (Q.a l s) * Q.c l (Q.b l s)) • Q.e l) (Q.e l)
          (ofPart ρ N Q l x) := fun s => by
    rw [act_act, ← mul_assoc, Q.corner, Q.corner, act_smul_left, act_smul_right, act_smul_left,
      smul_smul]
  rw [Finset.sum_congr rfl fun s _ => h1 s, ← act_sum_left]
  have h2 : ∑ s, (Q.c l (Q.a l s) * Q.c l (Q.b l s)) • Q.e l = Q.e l := by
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
  rw [h2, act_e_ofPart]

/-- Every balanced tensor is the sum of its spread parts. -/
theorem sum_spread {w : C ⊗[R] F} (hw : w ∈ balanced ρ N) :
    ∑ l, spread ρ N Q l (toPart ρ N Q l w) = w := by
  have h : ∀ l, spread ρ N Q l (toPart ρ N Q l w) =
      act ρ N (∑ s, Q.a l s * Q.e l * Q.b l s) 1 w := fun l => by
    rw [spread_apply, act_sum_left]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [ofPart_toPart, act_act, act_of_balanced ρ N hw]
    congr 2
    calc _ = Q.a l s * (Q.e l * Q.e l) * (Q.e l * Q.e l) * Q.b l s := by
          simp only [mul_assoc]
      _ = _ := by rw [Q.idem, mul_assoc (Q.a l s), Q.idem]
  rw [Finset.sum_congr rfl fun l _ => h l, ← act_sum_left, Q.sum_one, act_one_one]

/-- **Balanced tensors over a split algebra**: `{balanced} ≃ ⨁_l (e l) C ⊗ F (e l)`. -/
noncomputable def balancedEquiv : balanced ρ N ≃ₗ[R]
    ∀ l, leftPart ρ Q l ⊗[R] rightPart N Q l where
  toFun w l := toPart ρ N Q l w
  map_add' v w := by funext l; exact map_add _ _ _
  map_smul' r w := by funext l; exact map_smul _ _ _
  invFun x := ⟨∑ l, spread ρ N Q l (x l), Submodule.sum_mem _ fun l _ => spread_mem ρ N Q l _⟩
  left_inv w := Subtype.ext (sum_spread ρ N Q w.2)
  right_inv x := by
    funext m
    change toPart ρ N Q m (∑ l, spread ρ N Q l (x l)) = x m
    have h : ofPart ρ N Q m (toPart ρ N Q m (∑ l, spread ρ N Q l (x l))) =
        ofPart ρ N Q m (x m) := by
      rw [ofPart_toPart, map_sum, Finset.sum_eq_single m, act_e_spread]
      · intro l _ hl; exact act_e_spread_ne ρ N Q (Ne.symm hl) _
      · intro h'; exact absurd (Finset.mem_univ m) h'
    have h' := congrArg (toPart ρ N Q m) h
    rwa [toPart_ofPart, toPart_ofPart] at h'

/-- The decomposition commutes with maps `g ⊗ g'` for which `g` commutes with the action on `C`
and `g'` with the action on `F`. -/
theorem balancedEquiv_map (g : Module.End R C) (g' : Module.End R F) (l : L) (w : C ⊗[R] F)
    (hg : ∀ h, g ∘ₗ ρ h = ρ h ∘ₗ g) (hg' : ∀ h, g' ∘ₗ unop (N h) = unop (N h) ∘ₗ g') :
    ofPart ρ N Q l (toPart ρ N Q l (TensorProduct.map g g' w)) =
      TensorProduct.map g g' (ofPart ρ N Q l (toPart ρ N Q l w)) := by
  rw [ofPart_toPart, ofPart_toPart, act, ← LinearMap.comp_apply, ← LinearMap.comp_apply,
    ← TensorProduct.map_comp, ← TensorProduct.map_comp, hg, hg']

end Balanced

end QOU.SkewHowe
