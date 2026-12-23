/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.BostConnes.Generators

/-!
# Bost–Connes, Prop. 18: the presentation of the rational Hecke algebra

Source: J.-B. Bost and A. Connes, *Hecke algebras, type III factors and phase transitions with
spontaneous symmetry breaking in number theory*, Selecta Math. (N.S.) 1 (1995) 411–457,
https://doi.org/10.1007/BF01589495.

* `heckeRelations`: the generators satisfy the relations. An element is determined by its value at
  the base point, so each relation is a comparison of two functions on `P_ℚ⁺/P_ℤ⁺`.
* `linearIndependent_redMon`: the reduced monomials `μ a · e γ · (μ b)*`, `a` and `b` coprime, are
  independent. The value of such a monomial at the base point is `b⁻¹` times the indicator of
  `{δ : b δ = γ} × {a / b}`, and these sets are disjoint.
* `span_redMon`: they span. The value `f` of an element at the base point is invariant under
  `β ↦ β + α`, so it is constant on those sets, which are the orbits, and it is a finite
  combination of their indicators.
* `rowEquiv`, `row_mul_eq_sum`, `row_star`: the algebra is the space of finitely supported
  functions on the double cosets, with convolution and the twisted inversion.
* `bostConnesProp18_heckeQ`: the algebra is universal for the relations.
-/

namespace BostConnes

open Finsupp

/-! ## The relations -/

theorem divs_base {n : ℕ} (hn : 0 < n) {q : PosQ} :
    act (star (muH n)) (single ((0, q) : CosetSpace) 1) =
      (n : ℚ)⁻¹ • ∑ δ ∈ divs n hn 0, single (δ, (posNat n hn)⁻¹ * q) (1 : ℚ) := by
  rw [act_star_muH hn, divOp_single]

/-- The value of `μ a · e γ · (μ b)*` at the base point. -/
theorem row_mon {a b : ℕ} (ha : 0 < a) (hb : 0 < b) (γ : QmodZ) :
    row (mon muH eH a b γ) =
      (b : ℚ)⁻¹ • ∑ δ ∈ divs b hb γ, single (δ, (posNat b hb)⁻¹ * posNat a ha) (1 : ℚ) := by
  have h : addPt γ (mulPt a ha base) = (γ, posNat a ha) :=
    Prod.ext (by simp [addPt, mulPt, base]) (by simp [addPt, mulPt, base])
  rw [mon, row_mul, row_mul, row_apply, act_muH ha, act_eH, h, act_star_muH hb, divOp_single]

theorem row_muH {n : ℕ} (hn : 0 < n) : row (muH n) = single (0, posNat n hn) 1 := by
  rw [row_apply, act_muH hn]
  congr 1
  exact Prod.ext (smul_zero n) (mul_one _)

theorem row_eH (γ : QmodZ) : row (eH γ) = single (γ, 1) 1 := by
  rw [row_apply, act_eH]
  congr 1
  exact Prod.ext (zero_add γ) rfl

theorem row_one : row 1 = single base 1 := rfl

theorem heckeRelations : HeckeRelations HeckeQ QmodZ muH eH where
  isometry n hn := row_injective <| by
    have hn' : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
    rw [row_mul, row_apply, base, divs_base hn, map_smul, map_sum, row_one]
    have : ∀ δ ∈ divs n hn 0, act (muH n)
        (single (δ, (posNat n hn)⁻¹ * 1) (1 : ℚ)) = single base 1 := fun δ hδ => by
      rw [act_muH hn]
      congr 1
      exact Prod.ext (mem_divs.mp hδ) (by simp [mulPt, base])
    rw [Finset.sum_congr rfl this, Finset.sum_const, card_divs, smul_single, smul_single]
    congr 1
    rw [nsmul_eq_mul, mul_one, smul_eq_mul, inv_mul_cancel₀ hn']
  mul n m hn hm := row_injective <| by
    rw [row_mul, row_muH hn, act_muH hm, row_muH (Nat.mul_pos hn hm)]
    congr 1
    refine Prod.ext (smul_zero m).symm (Subtype.ext ?_)
    change ((n * m : ℕ) : ℚ) = (m : ℚ) * n
    push_cast
    ring
  commute_coprime n m hn hm hnm := row_injective <| by
    rw [row_mul, row_mul, row_muH hn, divs_base hm, row_apply, base, divs_base hm, map_smul,
      map_sum]
    congr 1
    have h := image_smul_divs hm hnm 0
    rw [smul_zero] at h
    conv_lhs => rw [← h, Finset.sum_image (smul_injOn_divs hm hnm 0)]
    refine Finset.sum_congr rfl fun δ _ => ?_
    rw [act_muH hn]
    congr 1
    exact Prod.ext rfl (by simp [mulPt, mul_comm])
  e_zero := row_injective <| by rw [row_eH, row_one]; rfl
  e_add γ γ' := row_injective <| by
    rw [row_mul, row_eH, row_eH, act_eH]; rfl
  e_star := star_eH
  e_mu n γ hn := row_injective <| by
    rw [row_mul, row_mul, row_eH, row_muH hn, act_muH hn, act_eH]
    congr 1
    exact Prod.ext (zero_add _).symm (mul_one _)
  average n γ hn := row_injective <| by
    change row (mon muH eH n n γ) = _
    rw [row_mon hn hn, finsum_mem_eq_finite_toFinset_sum _ (finite_division n hn γ), map_smul,
      map_sum, inv_mul_cancel]
    congr 1
    exact Finset.sum_congr rfl fun δ _ => (row_eH δ).symm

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
    row (redMon muH eH i) x = if i.1.1.2 • x.1 = i.2 ∧
      x.2 = (posNat i.1.1.2 i.1.2.2.1)⁻¹ * posNat i.1.1.1 i.1.2.1
      then (i.1.1.2 : ℚ)⁻¹ else 0 := by
  rw [redMon, row_mon i.1.2.1 i.1.2.2.1, Finsupp.smul_apply, sum_divs_apply]
  split_ifs <;> simp

theorem linearIndependent_redMon : LinearIndependent ℚ (redMon muH eH) := by
  -- the values at the base point are independent
  refine LinearIndependent.of_comp row (linearIndependent_iff'.2 fun s c hc i hi => ?_)
  obtain ⟨δ, hδ⟩ : (divs i.1.1.2 i.1.2.2.1 i.2).Nonempty := by
    rw [← Finset.card_pos, card_divs]; exact i.1.2.2.1
  rw [mem_divs] at hδ
  have h := DFunLike.congr_fun hc
    ((δ, (posNat i.1.1.2 i.1.2.2.1)⁻¹ * posNat i.1.1.1 i.1.2.1) : CosetSpace)
  rw [Finsupp.finset_sum_apply, Finset.sum_eq_single_of_mem i hi] at h
  · rw [Finsupp.smul_apply, Function.comp_apply, row_redMon_apply, if_pos ⟨hδ, rfl⟩] at h
    have hb : (i.1.1.2 : ℚ)⁻¹ ≠ 0 := inv_ne_zero (by exact_mod_cast i.1.2.2.1.ne')
    exact (mul_eq_zero.mp h).resolve_right hb
  · intro j _ hj
    rw [Finsupp.smul_apply, Function.comp_apply, row_redMon_apply, if_neg, smul_zero]
    rintro ⟨h1, h2⟩
    obtain ⟨h3, h4⟩ := coprime_ratio _ _ _ _ i.1.2.2.2 j.1.2.2.2 h2
    refine hj (Prod.ext (Subtype.ext (Prod.ext h3.symm h4.symm)) ?_)
    rw [← h1, ← h4]
    exact hδ

/-- The value at the base point is invariant under `β ↦ β + z α`. -/
theorem row_invariant (T : HeckeQ) (z : ℤ) (x : CosetSpace) :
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
  exact mapDomain_apply (MulAction.injective g) _ _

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
def invariants : Submodule ℚ (CosetSpace →₀ ℚ) where
  carrier := {f | ∀ (z : ℤ) x, f (((z * x.2 : ℚ) : QmodZ) + x.1, x.2) = f x}
  zero_mem' _ _ := rfl
  add_mem' hf hg z x := congrArg₂ (· + ·) (hf z x) (hg z x)
  smul_mem' c _ hf z x := congrArg (c * ·) (hf z x)

theorem mem_span_row_redMon (n : ℕ) : ∀ f ∈ invariants, f.support.card ≤ n →
    f ∈ Submodule.span ℚ (Set.range fun i => row (redMon muH eH i)) := by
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
    let c : ℚ := f (δ, (posNat b hb)⁻¹ * posNat a ha) * b
    let f' := f - c • row (redMon muH eH i)
    have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast hb.ne'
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
        rw [h3, smul_eq_mul, mul_assoc, mul_inv_cancel₀ hb', mul_one, sub_self]
      · rw [smul_zero, sub_zero]
    have hlt : f'.support.card < f.support.card := by
      refine Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨fun x hx' => ?_, fun e => ?_⟩)
      · rw [mem_support_iff, hval] at hx'
        rw [mem_support_iff]
        exact fun h => hx' (by rw [h, ite_self])
      · rw [← e, mem_support_iff, hval, if_pos ⟨rfl, rfl⟩] at hx
        exact hx rfl
    have hf' : f' ∈ invariants := sub_mem hinv (invariants.smul_mem c (row_invariant _))
    have := add_mem (ih f' hf' (by omega))
      (Submodule.smul_mem _ c (Submodule.subset_span ⟨i, rfl⟩))
    rwa [sub_add_cancel] at this

theorem mem_map_span {f : CosetSpace →₀ ℚ} (hf : f ∈ invariants) :
    f ∈ (Submodule.span ℚ (Set.range (redMon muH eH))).map row := by
  rw [Submodule.map_span, ← Set.range_comp]
  exact mem_span_row_redMon _ f hf le_rfl

theorem span_redMon : ⊤ ≤ Submodule.span ℚ (Set.range (redMon muH eH)) := fun T _ => by
  obtain ⟨S, hS, hST⟩ := mem_map_span (row_invariant T)
  exact row_injective hST ▸ hS

/-! ## The algebra as functions on the double cosets -/

/-- **An element of the Hecke algebra is a finitely supported function on the double cosets**
`P_ℤ⁺ \ P_ℚ⁺ / P_ℤ⁺`. -/
noncomputable def rowEquiv : HeckeQ ≃ₗ[ℚ] invariants :=
  LinearEquiv.ofBijective (row.codRestrict invariants row_invariant)
    ⟨fun _ _ h => row_injective (congrArg Subtype.val h), fun f =>
      let ⟨T, _, hT⟩ := mem_map_span f.2; ⟨T, Subtype.ext hT⟩⟩

/-- **The product is convolution**: `(S * T) = ∑_{x = gΓ} S(x) · T(g⁻¹ ·)`, with `g x` any
representative of the coset `x`. -/
theorem row_mul_eq_sum (S T : HeckeQ) (g : CosetSpace → AffineQ) (hg : ∀ x, g x • base = x)
    (y : CosetSpace) :
    row (S * T) y = (row S).sum fun x s => s * row T ((g x)⁻¹ • y) := by
  have h : ∀ x s, act T (single x s) y = s * row T ((g x)⁻¹ • y) := by
    intro x s
    have e : single x s = s • translate AffineQ (g x) (single base (1 : ℚ)) := by
      rw [translate_single, hg, smul_single, smul_eq_mul, mul_one]
    have e' : translate AffineQ (g x) (row T) y = row T ((g x)⁻¹ • y) := by
      conv_lhs => rw [← smul_inv_smul (g x) y]
      exact mapDomain_apply (MulAction.injective (g x)) _ _
    rw [e, map_smul, act_translate, Finsupp.smul_apply, ← row_apply, e', smul_eq_mul]
  rw [row_mul]
  conv_lhs => rw [← Finsupp.sum_single (row S)]
  rw [Finsupp.sum, map_sum, Finsupp.finset_sum_apply]
  exact Finset.sum_congr rfl fun x _ => h x _

/-- **The involution is `T*(g⁻¹) = T(g) / a`** for `g = (1 b; 0 a)`: inversion, twisted by the
character `a`. -/
theorem row_star (T : HeckeQ) (g : AffineQ) :
    row (star T) (g⁻¹ • base) = (g.a : ℚ)⁻¹ * row T (g • base) := by
  have h := adj_spec T.unop (single base 1) (single (g • base) 1)
  have e : translate AffineQ g (row (star T)) base = row (star T) (g⁻¹ • base) := by
    conv_lhs => rw [← smul_inv_smul g base]
    exact mapDomain_apply (MulAction.injective g) _ _
  have h1 : wt base = 1 := inv_one
  rw [form_comm, form_single, form_single, isWeight.smul, h1, ← translate_single] at h
  change _ = 1 * (1 * act (star T) (translate AffineQ g (single base 1)) base) at h
  rw [act_translate, ← row_apply, e] at h
  simpa using h.symm

/-- **Bost–Connes, Prop. 18.** The rational Hecke algebra of `(P_ℚ⁺, P_ℤ⁺)` is the algebra with
involution generated by the `μ n` and the `e γ` subject to `HeckeRelations`, and no others.

Cited result: bost-connes1995#proposition:18 -/
theorem bostConnesProp18_heckeQ : BostConnesProp18 HeckeQ muH eH :=
  bostConnesProp18_of_basis heckeRelations linearIndependent_redMon span_redMon

end BostConnes
