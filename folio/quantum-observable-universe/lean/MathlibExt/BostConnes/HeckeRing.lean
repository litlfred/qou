/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.BostConnes.AffineGroup
import Mathlib.Algebra.Algebra.Opposite

/-!
# The Hecke algebra of `(P_ℚ⁺, P_ℤ⁺)` over a commutative ring

Let `R` be a commutative ring and `χ : ℚ₊ → Rˣ` a homomorphism, and put `c n = χ(n)⁻¹`. `HeckeR χ` is the
algebra of the `P_ℚ⁺`-equivariant operators on `R[P_ℚ⁺/P_ℤ⁺]` with finite rows and columns, multiplied in
the order that agrees with the convolution of functions on `P_ℚ⁺`: `S * T` applies `S` first. The involution is
the adjoint for the weight `χ(α)⁻¹`.

The generators are, on the point masses of `ℚ/ℤ × ℚ₊`,

* `mu χ n : (β, α) ↦ (n β, n α)`,
* `ee χ γ : (β, α) ↦ (β + γ, α)`,
* `(mu χ n)* : (β, α) ↦ c n · ∑_{n δ = β} (δ, α / n)`.

The results hold for every `R` and every `χ`:

* `relations`: the generators satisfy `RingRelations`. An element is determined by its value at
  the base point, so each relation is a comparison of two functions on `P_ℚ⁺/P_ℤ⁺`.
* `linearIndependent_redMon`: the reduced monomials `μ a · e γ · (μ b)*`, `a` and `b` coprime, are
  independent. The value of such a monomial at the base point is `c b` times the indicator of
  `{δ : b δ = γ} × {a / b}`, these sets are disjoint, and `c b` is a unit.
* `span_redMon`: they span. The value `f` of an element at the base point is invariant under
  `β ↦ β + α`, so it is constant on those sets, which are the orbits, and it is a finite
  combination of their indicators.
* `rowEquiv`, `row_mul_eq_sum`, `row_star`: the algebra is the space of finitely supported
  functions on the double cosets, with convolution and the twisted inversion.
* `presentation`: the algebra is universal for the relations.

For `χ = 1` the relations have integral coefficients: `(μ n)* μ n = n` and
`μ n · e γ · (μ n)* = ∑_{n δ = γ} e δ`. If every positive integer is a unit in `R`, then `χ(n) = n` is allowed
(`natChar`), the `μ n` are isometries, and the relations are those of the paper.
-/

set_option autoImplicit false

namespace BostConnes

/-- The integer `n > 0` as a positive rational. -/
def posNat (n : ℕ) (hn : 0 < n) : PosQ := ⟨n, by exact_mod_cast hn⟩

theorem posNat_mul {n m : ℕ} (hn : 0 < n) (hm : 0 < m) :
    posNat (n * m) (Nat.mul_pos hn hm) = posNat n hn * posNat m hm :=
  Subtype.ext (Nat.cast_mul n m)

namespace HeckeR

open Finsupp MulOpposite

variable {R : Type*} [CommRing R] (χ : PosQ →* Rˣ)

-- Lean v4.35 port: name the group structure so that `Module.End R (CosetSpace →₀ R)` and the
-- Hecke subalgebra find their ring structures.
noncomputable instance : AddCommGroup (CosetSpace →₀ R) := Finsupp.instAddCommGroup

/-- The weight `χ(α)⁻¹`. -/
def wt (x : CosetSpace) : R := ((χ x.2)⁻¹ : Rˣ)

theorem isWeight : IsWeight AffineQ (wt χ) fun g => (((χ g.a)⁻¹ : Rˣ) : R) where
  isUnit _ := Units.isUnit _
  smul g x := by
    rw [wt, smul_def, map_mul, mul_inv, Units.val_mul, wt]

/-- `c n = χ(n)⁻¹`, with the value `1` at `n = 0`. -/
def cc (n : ℕ) : R := if hn : 0 < n then (((χ (posNat n hn))⁻¹ : Rˣ) : R) else 1

theorem cc_of_pos {n : ℕ} (hn : 0 < n) : cc χ n = (((χ (posNat n hn))⁻¹ : Rˣ) : R) := dif_pos hn

theorem isUnit_cc {n : ℕ} (hn : 0 < n) : IsUnit (cc χ n) := by
  rw [cc_of_pos χ hn]; exact Units.isUnit _

/-- The adjoint for the weight `1/α` is the involution. -/
noncomputable instance : StarRing (heckeAlgebra AffineQ (wt χ)) := starRing (isWeight χ)

/-- **The Hecke algebra of `(P_ℚ⁺, P_ℤ⁺)` over `R`**, with the involution twisted by `χ`. -/
abbrev _root_.BostConnes.HeckeR : Type _ := (heckeAlgebra AffineQ (wt χ))ᵐᵒᵖ

/-- The involution is `R`-linear. -/
theorem star_smul' (c : R) (T : HeckeR χ) : star (c • T) = c • star T :=
  unop_injective <| Subtype.ext <| op_ext (isWeight χ).isUnit fun u v => by
    change form (wt χ) u (adj (c • T.unop) v) = form (wt χ) u (c • adj T.unop v)
    rw [← adj_spec]
    change form (wt χ) (c • T.unop.1 u) v = _
    rw [map_smul, LinearMap.smul_apply, adj_spec, map_smul]

variable {χ}

/-- The operator of an element of the Hecke algebra. -/
def act (T : HeckeR χ) : Module.End R (CosetSpace →₀ R) := T.unop.1

theorem act_mul (S T : HeckeR χ) (u : CosetSpace →₀ R) : act (S * T) u = act T (act S u) := rfl

/-- The value at the base point, a function on `P_ℚ⁺/P_ℤ⁺`. -/
noncomputable def row : HeckeR χ →ₗ[R] (CosetSpace →₀ R) where
  toFun T := act T (single base 1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem row_apply (T : HeckeR χ) : row T = act T (single base 1) := rfl

theorem row_mul (S T : HeckeR χ) : row (S * T) = act T (row S) := rfl

theorem act_translate (T : HeckeR χ) (g : AffineQ) (u : CosetSpace →₀ R) :
    act T (translate AffineQ g u) = translate AffineQ g (act T u) :=
  LinearMap.congr_fun (T.unop.2.1 g) u

theorem row_injective : Function.Injective (row (χ := χ)) := by
  intro S T h
  refine unop_injective (Subtype.ext (Finsupp.lhom_ext' fun x => LinearMap.ext_ring ?_))
  obtain ⟨g, rfl⟩ := exists_smul_base x
  change act S (single (g • base) 1) = act T (single (g • base) 1)
  rw [← translate_single, act_translate, act_translate]
  exact congrArg _ h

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

/-- The operator `(β, α) ↦ c n ∑_{n δ = β} (δ, α / n)`. -/
noncomputable def divOp (χ : PosQ →* Rˣ) (n : ℕ) (hn : 0 < n) : Module.End R (CosetSpace →₀ R) :=
  linearCombination R fun x =>
    cc χ n • ∑ δ ∈ divs n hn x.1, single (δ, (posNat n hn)⁻¹ * x.2) (1 : R)

theorem divOp_single (n : ℕ) (hn : 0 < n) (x : CosetSpace) :
    divOp χ n hn (single x 1) =
      cc χ n • ∑ δ ∈ divs n hn x.1, single (δ, (posNat n hn)⁻¹ * x.2) (1 : R) := by
  rw [divOp, linearCombination_single, one_smul]

/-- A sum of point masses over the solutions of `n δ = γ`. -/
theorem sum_divs_apply (n : ℕ) (hn : 0 < n) (γ : QmodZ) (q : PosQ) (x : CosetSpace) :
    (∑ δ ∈ divs n hn γ, single ((δ, q) : CosetSpace) (1 : R)) x =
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
    form (wt χ) (lmapDomain R R (mulPt n hn) (single x 1)) (single y 1) =
      form (wt χ) (single x 1) (divOp χ n hn (single y 1)) := by
  rw [lmapDomain_apply, mapDomain_single, form_single, form_single, divOp_single,
    Finsupp.smul_apply, sum_divs_apply]
  by_cases h : mulPt n hn x = y
  · subst h
    have h1 : x.2 = (posNat n hn)⁻¹ * (mulPt n hn x).2 := by simp [mulPt]
    rw [single_eq_same, if_pos ⟨rfl, h1⟩]
    have h2 : wt χ (mulPt n hn x) = cc χ n * wt χ x := by
      rw [wt, wt, cc_of_pos χ hn, ← Units.val_mul, ← mul_inv, ← map_mul]; rfl
    rw [h2, smul_eq_mul]
    ring
  · rw [single_eq_of_ne h, if_neg]
    · simp
    · rintro ⟨h1, h2⟩
      exact h (Prod.ext h1 (by rw [mulPt, h2, mul_inv_cancel_left]))

theorem form_addPt (γ : QmodZ) (x y : CosetSpace) :
    form (wt χ) (lmapDomain R R (addPt γ) (single x 1)) (single y 1) =
      form (wt χ) (single x 1) (lmapDomain R R (addPt (-γ)) (single y 1)) := by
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
noncomputable def muP (χ : PosQ →* Rˣ) (n : ℕ) (hn : 0 < n) : HeckeR χ :=
  op ⟨lmapDomain R R (mulPt n hn), mem_heckeAlgebra
    (w := wt χ) (fun g x => by simp [mulPt_smul]) (form_mulPt n hn)⟩

/-- `μ n`, with the value `0` at `n = 0`, which the relations do not see. -/
noncomputable def mu (χ : PosQ →* Rˣ) (n : ℕ) : HeckeR χ := if hn : 0 < n then muP χ n hn else 0

/-- `e γ`. -/
noncomputable def ee (χ : PosQ →* Rˣ) (γ : QmodZ) : HeckeR χ :=
  op ⟨lmapDomain R R (addPt γ), mem_heckeAlgebra
    (w := wt χ) (fun g x => by simp [addPt_smul]) (form_addPt γ)⟩

theorem mu_of_pos {n : ℕ} (hn : 0 < n) : mu χ n = muP χ n hn := dif_pos hn

theorem act_mu {n : ℕ} (hn : 0 < n) (x : CosetSpace) (c : R) :
    act (mu χ n) (single x c) = single (mulPt n hn x) c := by
  rw [mu_of_pos hn]
  exact mapDomain_single

theorem act_ee (γ : QmodZ) (x : CosetSpace) (c : R) :
    act (ee χ γ) (single x c) = single (addPt γ x) c := mapDomain_single

theorem act_star_mu {n : ℕ} (hn : 0 < n) : act (star (mu χ n)) = divOp χ n hn := by
  rw [mu_of_pos hn]
  exact adj_eq (isWeight χ).isUnit _ (form_mulPt n hn)

theorem star_ee (γ : QmodZ) : star (ee χ γ) = ee χ (-γ) :=
  unop_injective (Subtype.ext (adj_eq (isWeight χ).isUnit _ (form_addPt γ)))

/-! ## The relations -/

theorem divs_base {n : ℕ} (hn : 0 < n) {q : PosQ} :
    act (star (mu χ n)) (single ((0, q) : CosetSpace) 1) =
      cc χ n • ∑ δ ∈ divs n hn 0, single (δ, (posNat n hn)⁻¹ * q) (1 : R) := by
  rw [act_star_mu hn, divOp_single]

/-- The value of `μ a · e γ · (μ b)*` at the base point. -/
theorem row_mon {a b : ℕ} (ha : 0 < a) (hb : 0 < b) (γ : QmodZ) :
    row (mon (mu χ) (ee χ) a b γ) =
      cc χ b • ∑ δ ∈ divs b hb γ, single (δ, (posNat b hb)⁻¹ * posNat a ha) (1 : R) := by
  have h : addPt γ (mulPt a ha base) = (γ, posNat a ha) :=
    Prod.ext (by simp [addPt, mulPt, base]) (by simp [addPt, mulPt, base])
  rw [mon, row_mul, row_mul, row_apply, act_mu ha, act_ee, h, act_star_mu hb, divOp_single]

theorem row_mu {n : ℕ} (hn : 0 < n) : row (mu χ n) = single (0, posNat n hn) 1 := by
  rw [row_apply, act_mu hn]
  congr 1
  exact Prod.ext (smul_zero n) (mul_one _)

theorem row_ee (γ : QmodZ) : row (ee χ γ) = single (γ, 1) 1 := by
  rw [row_apply, act_ee]
  congr 1
  exact Prod.ext (zero_add γ) rfl

theorem row_one : row (1 : HeckeR χ) = single base 1 := rfl

/-- **The generators satisfy the relations**, with `c n = χ(n)⁻¹`. -/
theorem relations : RingRelations R (HeckeR χ) QmodZ (cc χ) (mu χ) (ee χ) where
  isometry n hn := row_injective <| by
    rw [row_mul, row_apply, base, divs_base hn, map_smul, map_sum, map_smul, row_one]
    have : ∀ δ ∈ divs n hn 0, act (mu χ n)
        (single (δ, (posNat n hn)⁻¹ * 1) (1 : R)) = single base 1 := fun δ hδ => by
      rw [act_mu hn]
      congr 1
      exact Prod.ext (mem_divs.mp hδ) (by simp [mulPt, base])
    rw [Finset.sum_congr rfl this, Finset.sum_const, card_divs, smul_single, smul_single, smul_single]
    congr 1
    rw [nsmul_eq_mul, smul_eq_mul, smul_eq_mul, mul_one, mul_one, mul_comm]
  mul n m hn hm := row_injective <| by
    rw [row_mul, row_mu hn, act_mu hm, row_mu (Nat.mul_pos hn hm)]
    congr 1
    refine Prod.ext (smul_zero m).symm (Subtype.ext ?_)
    change ((n * m : ℕ) : ℚ) = (m : ℚ) * n
    push_cast
    ring
  commute_coprime n m hn hm hnm := row_injective <| by
    rw [row_mul, row_mul, row_mu hn, divs_base hm, row_apply, base, divs_base hm, map_smul,
      map_sum]
    congr 1
    have h := image_smul_divs hm hnm 0
    rw [smul_zero] at h
    conv_lhs => rw [← h, Finset.sum_image (smul_injOn_divs hm hnm 0)]
    refine Finset.sum_congr rfl fun δ _ => ?_
    rw [act_mu hn]
    congr 1
    exact Prod.ext rfl (by simp [mulPt, mul_comm])
  e_zero := row_injective <| by rw [row_ee, row_one]; rfl
  e_add γ γ' := row_injective <| by
    rw [row_mul, row_ee, row_ee, act_ee]; rfl
  e_star := star_ee
  e_mu n γ hn := row_injective <| by
    rw [row_mul, row_mul, row_ee, row_mu hn, act_mu hn, act_ee]
    congr 1
    exact Prod.ext (zero_add _).symm (mul_one _)
  average n γ hn := row_injective <| by
    change row (mon (mu χ) (ee χ) n n γ) = _
    rw [row_mon hn hn, finsum_mem_eq_finite_toFinset_sum _ (finite_division n hn γ), map_smul,
      map_sum, inv_mul_cancel]
    congr 1
    exact Finset.sum_congr rfl fun δ _ => (row_ee δ).symm

/-! ## The reduced monomials are a basis -/

/-- `b⁻¹ a = b'⁻¹ a'` for coprime pairs forces `a = a'` and `b = b'`. -/
theorem coprime_ratio {a b a' b' : ℕ} (ha : 0 < a) (hb : 0 < b) (ha' : 0 < a') (hb' : 0 < b')
    (h : Nat.Coprime a b) (h' : Nat.Coprime a' b')
    (e : (posNat b hb)⁻¹ * posNat a ha = (posNat b' hb')⁻¹ * posNat a' ha') :
    a = a' ∧ b = b' := by
  rw [inv_mul_eq_iff_eq_mul, mul_left_comm, eq_inv_mul_iff_mul_eq] at e
  have e' : b' * a = b * a' := by
    have := congrArg Subtype.val e
    change (b' : ℚ) * a = b * a' at this
    exact_mod_cast this
  have h1 : a = a' := Nat.dvd_antisymm
    (h.dvd_of_dvd_mul_left (e' ▸ dvd_mul_left a b'))
    (h'.dvd_of_dvd_mul_left (e'.symm ▸ dvd_mul_left a' b))
  subst h1
  exact ⟨rfl, (Nat.eq_of_mul_eq_mul_right ha e').symm⟩

theorem row_redMon_apply (i : RedIdx) (x : CosetSpace) :
    row (redMon (mu χ) (ee χ) i) x = if i.1.1.2 • x.1 = i.2 ∧
      x.2 = (posNat i.1.1.2 i.1.2.2.1)⁻¹ * posNat i.1.1.1 i.1.2.1
      then cc χ i.1.1.2 else 0 := by
  rw [redMon, row_mon i.1.2.1 i.1.2.2.1, Finsupp.smul_apply, sum_divs_apply]
  split_ifs <;> simp

theorem linearIndependent_redMon : LinearIndependent R (redMon (mu χ) (ee χ)) := by
  -- the values at the base point are independent
  refine LinearIndependent.of_comp (row (χ := χ)) (linearIndependent_iff'.2 fun s c hc i hi => ?_)
  obtain ⟨δ, hδ⟩ : (divs i.1.1.2 i.1.2.2.1 i.2).Nonempty := by
    rw [← Finset.card_pos, card_divs]; exact i.1.2.2.1
  rw [mem_divs] at hδ
  have h := DFunLike.congr_fun hc
    ((δ, (posNat i.1.1.2 i.1.2.2.1)⁻¹ * posNat i.1.1.1 i.1.2.1) : CosetSpace)
  rw [Finsupp.finset_sum_apply, Finset.sum_eq_single_of_mem i hi] at h
  · rw [Finsupp.smul_apply, Function.comp_apply, row_redMon_apply, if_pos ⟨hδ, rfl⟩] at h
    exact (isUnit_cc χ i.1.2.2.1).mul_left_eq_zero.1 h
  · intro j _ hj
    rw [Finsupp.smul_apply, Function.comp_apply, row_redMon_apply, if_neg, smul_zero]
    rintro ⟨h1, h2⟩
    obtain ⟨h3, h4⟩ := coprime_ratio _ _ _ _ i.1.2.2.2 j.1.2.2.2 h2
    refine hj (Prod.ext (Subtype.ext (Prod.ext h3.symm h4.symm)) ?_)
    rw [← h1, ← h4]
    exact hδ

/-- The value at the base point is invariant under `β ↦ β + z α`. -/
theorem row_invariant (T : HeckeR χ) (z : ℤ) (x : CosetSpace) :
    row T (((z * x.2 : ℚ) : QmodZ) + x.1, x.2) = row T x := by
  let g : AffineQ := ⟨z, 1⟩
  have hg : g • base = base := by
    have : g ∈ MulAction.stabilizer AffineQ base := by
      rw [stabilizer_base]; exact ⟨rfl, z, rfl⟩
    exact this
  have h : row T = translate AffineQ g (row T) := by
    rw [row_apply, ← act_translate, translate_single, hg]
  have hx : g • x = (((z * x.2 : ℚ) : QmodZ) + x.1, x.2) := by
    rw [smul_def]; exact Prod.ext rfl (one_mul _)
  rw [← hx]
  conv_lhs => rw [h]
  exact mapDomain_apply_of_injective (MulAction.injective g) _ _

/-- A positive rational is `b⁻¹ a` with `a`, `b` coprime. -/
theorem exists_coprime_ratio (q : PosQ) : ∃ (a b : ℕ) (ha : 0 < a) (hb : 0 < b),
    Nat.Coprime a b ∧ q = (posNat b hb)⁻¹ * posNat a ha := by
  have hnum : 0 < q.1.num := Rat.num_pos.mpr q.2
  refine ⟨q.1.num.natAbs, q.1.den, Int.natAbs_pos.mpr hnum.ne', q.1.den_pos, q.1.reduced, ?_⟩
  rw [eq_inv_mul_iff_mul_eq]
  refine Subtype.ext ?_
  change (q.1.den : ℚ) * q.1 = ((q.1.num.natAbs : ℕ) : ℚ)
  rw [Rat.den_mul_eq_num]
  have : ((q.1.num.natAbs : ℕ) : ℤ) = q.1.num := Int.natAbs_of_nonneg hnum.le
  rw [← Int.cast_natCast, this]

/-- A finitely supported function on `P_ℚ⁺/P_ℤ⁺` that is invariant under `P_ℤ⁺`, that is, under
`β ↦ β + z α`: a finitely supported function on the double cosets. -/
def invariants (R : Type*) [CommRing R] : Submodule R (CosetSpace →₀ R) where
  carrier := {f | ∀ (z : ℤ) x, f (((z * x.2 : ℚ) : QmodZ) + x.1, x.2) = f x}
  zero_mem' _ _ := rfl
  add_mem' hf hg z x := congrArg₂ (· + ·) (hf z x) (hg z x)
  smul_mem' c _ hf z x := congrArg (c * ·) (hf z x)

theorem mem_span_row_redMon (n : ℕ) : ∀ f ∈ invariants R, f.support.card ≤ n →
    f ∈ Submodule.span R (Set.range fun i => row (redMon (mu χ) (ee χ) i)) := by
  induction n with
  | zero =>
    intro f _ hf
    rw [support_eq_empty.mp (Finset.card_eq_zero.mp (Nat.le_zero.mp hf))]
    exact zero_mem _
  | succ n ih =>
    intro f hinv hf
    by_cases h0 : f = 0
    · rw [h0]; exact zero_mem _
    obtain ⟨⟨δ, q⟩, hx⟩ := support_nonempty_iff.mpr h0
    obtain ⟨a, b, ha, hb, hab, rfl⟩ := exists_coprime_ratio q
    let i : RedIdx := ⟨⟨(a, b), ha, hb, hab⟩, b • δ⟩
    let c : R := f (δ, (posNat b hb)⁻¹ * posNat a ha) * χ (posNat b hb)
    let f' := f - c • row (redMon (mu χ) (ee χ) i)
    have hval : ∀ x, f' x =
        if b • x.1 = b • δ ∧ x.2 = (posNat b hb)⁻¹ * posNat a ha then 0 else f x := by
      intro x
      rw [Finsupp.sub_apply, Finsupp.smul_apply, row_redMon_apply]
      split_ifs with h1
      · obtain ⟨β, α⟩ := x
        obtain ⟨h2, rfl⟩ := h1
        obtain ⟨z, rfl⟩ := exists_zsmul_of_smul_eq hb hab h2.symm
        have hq : (((posNat b hb)⁻¹ * posNat a ha : PosQ) : ℚ) = a / b := by
          rw [Positive.val_mul, div_eq_inv_mul]; rfl
        have h3 := hinv z (δ, (posNat b hb)⁻¹ * posNat a ha)
        simp only [hq] at h3
        rw [h3, smul_eq_mul, mul_assoc, cc_of_pos χ hb, Units.mul_inv, mul_one, sub_self]
      · rw [smul_zero, sub_zero]
    have hlt : f'.support.card < f.support.card := by
      refine Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨fun x hx' => ?_, fun e => ?_⟩)
      · rw [mem_support_iff, hval] at hx'
        rw [mem_support_iff]
        exact fun h => hx' (by rw [h, ite_self])
      · rw [← e, mem_support_iff, hval, if_pos ⟨rfl, rfl⟩] at hx
        exact hx rfl
    have hf' : f' ∈ invariants R := sub_mem hinv ((invariants R).smul_mem c (row_invariant _))
    have := add_mem (ih f' hf' (by omega))
      (Submodule.smul_mem _ c (Submodule.subset_span ⟨i, rfl⟩))
    rwa [sub_add_cancel] at this

theorem mem_map_span {f : CosetSpace →₀ R} (hf : f ∈ invariants R) :
    f ∈ (Submodule.span R (Set.range (redMon (mu χ) (ee χ)))).map (row (χ := χ)) := by
  rw [Submodule.map_span, ← Set.range_comp]
  exact mem_span_row_redMon _ f hf le_rfl

theorem span_redMon : ⊤ ≤ Submodule.span R (Set.range (redMon (mu χ) (ee χ))) := fun T _ => by
  obtain ⟨S, hS, hST⟩ := mem_map_span (row_invariant T)
  exact row_injective hST ▸ hS

/-! ## The algebra as functions on the double cosets -/

/-- **An element of the Hecke algebra is a finitely supported function on the double cosets**
`P_ℤ⁺ \ P_ℚ⁺ / P_ℤ⁺`. -/
noncomputable def rowEquiv : HeckeR χ ≃ₗ[R] invariants R :=
  LinearEquiv.ofBijective (row.codRestrict (invariants R) row_invariant)
    ⟨fun _ _ h => row_injective (congrArg Subtype.val h), fun f =>
      let ⟨T, _, hT⟩ := mem_map_span f.2; ⟨T, Subtype.ext hT⟩⟩

/-- **The product is convolution**: `(S * T) = ∑_{x = gΓ} S(x) · T(g⁻¹ ·)`, with `g x` any
representative of the coset `x`. -/
theorem row_mul_eq_sum (S T : HeckeR χ) (g : CosetSpace → AffineQ) (hg : ∀ x, g x • base = x)
    (y : CosetSpace) :
    row (S * T) y = (row S).sum fun x s => s * row T ((g x)⁻¹ • y) := by
  have h : ∀ x s, act T (single x s) y = s * row T ((g x)⁻¹ • y) := by
    intro x s
    have e : single x s = s • translate AffineQ (g x) (single base (1 : R)) := by
      rw [translate_single, hg, smul_single, smul_eq_mul, mul_one]
    have e' : translate AffineQ (g x) (row T) y = row T ((g x)⁻¹ • y) := by
      conv_lhs => rw [← smul_inv_smul (g x) y]
      exact mapDomain_apply_of_injective (MulAction.injective (g x)) _ _
    rw [e, map_smul, act_translate, Finsupp.smul_apply, ← row_apply, e', smul_eq_mul]
  rw [row_mul]
  conv_lhs => rw [← Finsupp.sum_single (row S)]
  rw [Finsupp.sum, map_sum, Finsupp.finset_sum_apply]
  exact Finset.sum_congr rfl fun x _ => h x _

/-- **The involution is `T*(g⁻¹) = T(g) / a`** for `g = (1 b; 0 a)`: inversion, twisted by the
character `χ`. -/
theorem row_star (T : HeckeR χ) (g : AffineQ) :
    row (star T) (g⁻¹ • base) = ((χ g.a)⁻¹ : Rˣ) * row T (g • base) := by
  have h := adj_spec T.unop (single base 1) (single (g • base) 1)
  have e : translate AffineQ g (row (star T)) base = row (star T) (g⁻¹ • base) := by
    conv_lhs => rw [← smul_inv_smul g base]
    exact mapDomain_apply_of_injective (MulAction.injective g) _ _
  have h1 : wt χ base = 1 := by rw [wt, base, map_one, inv_one, Units.val_one]
  rw [form_comm, form_single, form_single, (isWeight χ).smul, h1, ← translate_single] at h
  change _ = 1 * (1 * act (star T) (translate AffineQ g (single base 1)) base) at h
  rw [act_translate, ← row_apply, e] at h
  simp only [one_mul, mul_one] at h
  exact h.symm


/-! ## The presentation -/

/-- **The reduced monomials are a basis** of the Hecke algebra over `R`. -/
noncomputable def basis : Module.Basis RedIdx R (HeckeR χ) := .mk linearIndependent_redMon span_redMon

/-- **The presentation of the Hecke algebra over a commutative ring** (Bost–Connes, Prop. 18, for `R = ℚ`
and `χ(n) = n`). Every `R`-algebra with `R`-linear involution and elements that satisfy the relations
receives exactly one `*`-homomorphism that matches the generators. -/
theorem presentation {B : Type*} [Ring B] [StarRing B] [Algebra R B]
    (hsm : ∀ (r : R) (x : B), star (r • x) = r • star x) {μ : ℕ → B} {e : QmodZ → B}
    (h : RingRelations R B QmodZ (cc χ) μ e) :
    ∃! f : HeckeR χ →⋆ₐ[R] B, (∀ n, 0 < n → f (mu χ n) = μ n) ∧ ∀ γ, f (ee χ γ) = e γ :=
  RingRelations.universal_of_basis (H := HeckeR χ) (c := cc χ) (μ := mu χ) (e := ee χ) (star_smul' χ)
    (isUnit_cc χ one_pos) relations linearIndependent_redMon span_redMon hsm h

theorem cc_one (n : ℕ) : cc (1 : PosQ →* Rˣ) n = 1 := by
  rw [cc]; split_ifs
  · rw [MonoidHom.one_apply, inv_one, Units.val_one]
  · rfl

/-- **The integral form**: over every commutative ring, with `(μ n)* μ n = n` and
`μ n · e γ · (μ n)* = ∑_{n δ = γ} e δ`. -/
theorem relations_one : RingRelations R (HeckeR (1 : PosQ →* Rˣ)) QmodZ (fun _ => 1) (mu 1) (ee 1) :=
  funext (cc_one (R := R)) ▸ relations

end HeckeR

end BostConnes
