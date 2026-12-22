/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.BostConnes.AffineGroup
import Mathlib.Algebra.Algebra.Opposite

/-!
# The rational Hecke algebra of `(P_ℚ⁺, P_ℤ⁺)` and its generators

`HeckeQ` is the algebra of the `P_ℚ⁺`-equivariant operators on `ℚ[P_ℚ⁺/P_ℤ⁺]` with finite rows and
columns, multiplied in the order that agrees with the convolution of functions on `P_ℚ⁺`: `S * T`
applies `S` first. An element is determined by its value at the base point (`row_injective`).

The generators are, on the point masses of `ℚ/ℤ × ℚ₊`,

* `muH n : (β, α) ↦ (n β, n α)`,
* `eH γ : (β, α) ↦ (β + γ, α)`,
* `(muH n)* : (β, α) ↦ n⁻¹ ∑_{n δ = β} (δ, α / n)`.

`heckeRelations`: they satisfy the relations of Bost–Connes, Prop. 18.

The involution is the adjoint for the weight `1/α`, which scales by the modular character of
`P_ℚ⁺`. With the weight `1` the adjoint of `muH n` is `n` times the one above, and Bost and Connes
make `muH n` an isometry by the factor `n^{-1/2}`. The weight does the same without a square root.
-/

namespace BostConnes

open Finsupp MulOpposite

/-- The adjoint for the weight `1/α` is the involution. -/
noncomputable instance : StarRing (heckeAlgebra AffineQ wt) := starRing isWeight

/-- **The rational Hecke algebra of `(P_ℚ⁺, P_ℤ⁺)`.** -/
abbrev HeckeQ : Type := (heckeAlgebra AffineQ wt)ᵐᵒᵖ

instance : StarModule ℚ (heckeAlgebra AffineQ wt) where
  star_smul c T := Subtype.ext <| op_ext isWeight.isUnit fun u v => by
    change form wt u (adj (c • T) v) = form wt u ((star c • adj T) v)
    rw [← adj_spec]
    change form wt (c • T.1 u) v = form wt u (c • adj T v)
    rw [map_smul, LinearMap.smul_apply, adj_spec, map_smul]

/-- The operator of an element of the Hecke algebra. -/
def act (T : HeckeQ) : Module.End ℚ (CosetSpace →₀ ℚ) := T.unop.1

theorem act_mul (S T : HeckeQ) (u : CosetSpace →₀ ℚ) : act (S * T) u = act T (act S u) := rfl

/-- The value at the base point, a function on `P_ℚ⁺/P_ℤ⁺`. -/
noncomputable def row : HeckeQ →ₗ[ℚ] (CosetSpace →₀ ℚ) where
  toFun T := act T (single base 1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem row_apply (T : HeckeQ) : row T = act T (single base 1) := rfl

theorem row_mul (S T : HeckeQ) : row (S * T) = act T (row S) := rfl

theorem act_translate (T : HeckeQ) (g : AffineQ) (u : CosetSpace →₀ ℚ) :
    act T (translate AffineQ g u) = translate AffineQ g (act T u) :=
  LinearMap.congr_fun (T.unop.2.1 g) u

theorem row_injective : Function.Injective row := by
  intro S T h
  refine unop_injective (Subtype.ext (Finsupp.lhom_ext' fun x => LinearMap.ext_ring ?_))
  obtain ⟨g, rfl⟩ := exists_smul_base x
  change act S (single (g • base) 1) = act T (single (g • base) 1)
  rw [← translate_single, act_translate, act_translate]
  exact congrArg _ h

/-- The integer `n > 0` as a positive rational. -/
def posNat (n : ℕ) (hn : 0 < n) : PosQ := ⟨n, by exact_mod_cast hn⟩

/-- `(β, α) ↦ (n β, n α)`. -/
def mulPt (n : ℕ) (hn : 0 < n) (x : CosetSpace) : CosetSpace := (n • x.1, posNat n hn * x.2)

/-- `(β, α) ↦ (β + γ, α)`. -/
def addPt (γ : QmodZ) (x : CosetSpace) : CosetSpace := (x.1 + γ, x.2)

theorem mulPt_smul (n : ℕ) (hn : 0 < n) (g : AffineQ) (x : CosetSpace) :
    mulPt n hn (g • x) = g • mulPt n hn x := by
  refine Prod.ext ?_ (mul_left_comm _ _ _)
  change n • (((g.b * x.2 : ℚ) : QmodZ) + x.1) =
    ((g.b * (posNat n hn * x.2 : PosQ) : ℚ) : QmodZ) + n • x.1
  rw [smul_add, nsmul_mk, Positive.val_mul]
  congr 2
  change (n : ℚ) * _ = g.b * ((n : ℚ) * _)
  ring

theorem addPt_smul (γ : QmodZ) (g : AffineQ) (x : CosetSpace) :
    addPt γ (g • x) = g • addPt γ x :=
  Prod.ext (add_assoc _ _ _) rfl

/-- The operator `(β, α) ↦ n⁻¹ ∑_{n δ = β} (δ, α / n)`. -/
noncomputable def divOp (n : ℕ) (hn : 0 < n) : Module.End ℚ (CosetSpace →₀ ℚ) :=
  linearCombination ℚ fun x =>
    (n : ℚ)⁻¹ • ∑ δ ∈ divs n hn x.1, single (δ, (posNat n hn)⁻¹ * x.2) (1 : ℚ)

theorem divOp_single (n : ℕ) (hn : 0 < n) (x : CosetSpace) :
    divOp n hn (single x 1) =
      (n : ℚ)⁻¹ • ∑ δ ∈ divs n hn x.1, single (δ, (posNat n hn)⁻¹ * x.2) (1 : ℚ) := by
  rw [divOp, linearCombination_single, one_smul]

/-- A sum of point masses over the solutions of `n δ = γ`. -/
theorem sum_divs_apply (n : ℕ) (hn : 0 < n) (γ : QmodZ) (q : PosQ) (x : CosetSpace) :
    (∑ δ ∈ divs n hn γ, single ((δ, q) : CosetSpace) (1 : ℚ)) x =
      if n • x.1 = γ ∧ x.2 = q then 1 else 0 := by
  rw [Finsupp.finset_sum_apply]
  obtain ⟨β, α⟩ := x
  by_cases h : n • β = γ ∧ α = q
  · obtain ⟨h1, rfl⟩ := h
    rw [if_pos ⟨h1, rfl⟩, Finset.sum_eq_single_of_mem β (mem_divs.mpr h1), single_eq_same]
    intro δ _ hδ
    exact single_eq_of_ne fun e => hδ (Prod.ext_iff.mp e).1.symm
  · rw [if_neg h]
    refine Finset.sum_eq_zero fun δ hδ => single_eq_of_ne fun e => h ?_
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp e
    exact ⟨mem_divs.mp hδ, rfl⟩

theorem form_mulPt (n : ℕ) (hn : 0 < n) (x y : CosetSpace) :
    form wt (lmapDomain ℚ ℚ (mulPt n hn) (single x 1)) (single y 1) =
      form wt (single x 1) (divOp n hn (single y 1)) := by
  have hn' : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [lmapDomain_apply, mapDomain_single, form_single, form_single, divOp_single,
    Finsupp.smul_apply, sum_divs_apply]
  by_cases h : mulPt n hn x = y
  · subst h
    have h1 : x.2 = (posNat n hn)⁻¹ * (mulPt n hn x).2 := by simp [mulPt]
    rw [single_eq_same, if_pos ⟨rfl, h1⟩]
    have h2 : wt (mulPt n hn x) = (n : ℚ)⁻¹ * wt x := by
      rw [wt, wt, ← mul_inv]
      exact congrArg _ (Positive.val_mul _ _)
    rw [h2, smul_eq_mul]
    ring
  · rw [single_eq_of_ne h, if_neg]
    · simp
    · rintro ⟨h1, h2⟩
      exact h (Prod.ext h1 (by rw [mulPt, h2, mul_inv_cancel_left]))

theorem form_addPt (γ : QmodZ) (x y : CosetSpace) :
    form wt (lmapDomain ℚ ℚ (addPt γ) (single x 1)) (single y 1) =
      form wt (single x 1) (lmapDomain ℚ ℚ (addPt (-γ)) (single y 1)) := by
  rw [lmapDomain_apply, mapDomain_single, form_single, form_single, lmapDomain_apply,
    mapDomain_single]
  by_cases h : addPt γ x = y
  · subst h
    have h1 : addPt (-γ) (addPt γ x) = x := Prod.ext (add_neg_cancel_right _ _) rfl
    rw [h1, single_eq_same, single_eq_same]
    rfl
  · have h' : addPt (-γ) y ≠ x := by
      rintro rfl
      exact h (Prod.ext (neg_add_cancel_right _ _) rfl)
    rw [single_apply, single_apply, if_neg (Ne.symm h), if_neg h']
    simp

/-- `μ n`, for `n > 0`. -/
noncomputable def muP (n : ℕ) (hn : 0 < n) : HeckeQ :=
  op ⟨lmapDomain ℚ ℚ (mulPt n hn), mem_heckeAlgebra
    (fun g x => by simp [mulPt_smul]) (form_mulPt n hn)⟩

/-- `μ n`, with the value `0` at `n = 0`, which the relations do not see. -/
noncomputable def muH (n : ℕ) : HeckeQ := if hn : 0 < n then muP n hn else 0

/-- `e γ`. -/
noncomputable def eH (γ : QmodZ) : HeckeQ :=
  op ⟨lmapDomain ℚ ℚ (addPt γ), mem_heckeAlgebra
    (fun g x => by simp [addPt_smul]) (form_addPt γ)⟩

theorem muH_of_pos {n : ℕ} (hn : 0 < n) : muH n = muP n hn := dif_pos hn

theorem act_muH {n : ℕ} (hn : 0 < n) (x : CosetSpace) (c : ℚ) :
    act (muH n) (single x c) = single (mulPt n hn x) c := by
  rw [muH_of_pos hn]
  exact mapDomain_single

theorem act_eH (γ : QmodZ) (x : CosetSpace) (c : ℚ) :
    act (eH γ) (single x c) = single (addPt γ x) c := mapDomain_single

theorem act_star_muH {n : ℕ} (hn : 0 < n) : act (star (muH n)) = divOp n hn := by
  rw [muH_of_pos hn]
  exact adj_eq isWeight.isUnit _ (form_mulPt n hn)

theorem star_eH (γ : QmodZ) : star (eH γ) = eH (-γ) :=
  unop_injective (Subtype.ext (adj_eq isWeight.isUnit _ (form_addPt γ)))

end BostConnes
