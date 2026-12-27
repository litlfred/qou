import QOU.Transcendental.Observations.MappingTorusHomeomorph
import QOU.Transcendental.SimplexGluing.SlabQuotient

/-!
# A pinched product with its top glued to its bottom is a mapping torus

* `exists_mappingTorus`: let `ψ` be a homeomorphism of `Z` and `h ≥ 0` continuous. If every orbit of `ψ` meets a point with `h > 0` in `N` steps,
  then the part `0 ≤ s ≤ h z` of `Z × ℝ` with its top glued to its bottom by `ψ` is the mapping torus of `ψ`. The height `h` may be zero in places.

**Why.** Only the zeros of `h` matter, so we may take a height with a sum of at least `1` over `N` steps. Then the space is a quotient of `Z × ℝ`
(`exists_slab_quotient`), and a shear of `Z × ℝ` changes the height into this sum, which is positive. So we may take the height `1`.

Archimedean step: T3 `exists_mappingTorus`
-/

set_option autoImplicit false

namespace QOU.Core.ClosedProduct

open QOU.Observations.MappingTori

/-- A homeomorphism that respects two relations, for their quotients. -/
def quotHomeo {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {r : X → X → Prop} {s : Y → Y → Prop} (e : X ≃ₜ Y)
    (h : ∀ x y, r x y ↔ s (e x) (e y)) : Quot r ≃ₜ Quot s where
  toEquiv := Quot.congr e.toEquiv h
  continuous_toFun := continuous_quot_lift _ (continuous_quot_mk.comp e.continuous)
  continuous_invFun := continuous_quot_lift _ (continuous_quot_mk.comp e.symm.continuous)

variable {Z : Type*} [TopologicalSpace Z]

/-- **A pinched product with its top glued to its bottom** is the mapping torus. -/
theorem exists_mappingTorus (ψ : Z ≃ₜ Z) {h : Z → ℝ} (hc : Continuous h) (h0 : ∀ z, 0 ≤ h z) {N : ℕ}
    (hN : ∀ z, ∃ k < N, 0 < h ((ψ.toEquiv ^ k) z)) :
    Nonempty (Quot (SlabGlue ψ.toEquiv h) ≃ₜ MappingTorus ψ fun t : ℝ => t - 1) := by
  -- only the zeros of the height matter
  have scale : ∀ {f g c : Z → ℝ}, Continuous c → (∀ z, 0 < c z) → (∀ z, g z = c z * f z) →
      Nonempty (Quot (SlabGlue ψ.toEquiv f) ≃ₜ Quot (SlabGlue ψ.toEquiv g)) := fun {f g c} hc c0 hg => by
    let e : slab f ≃ₜ slab g :=
      { toFun := fun p => ⟨(p.1.1, c p.1.1 * p.1.2), mul_nonneg (c0 _).le p.2.1, by
          show _ ≤ g p.1.1; rw [hg]; exact mul_le_mul_of_nonneg_left p.2.2 (c0 _).le⟩
        invFun := fun p => ⟨(p.1.1, (c p.1.1)⁻¹ * p.1.2), mul_nonneg (inv_nonneg.2 (c0 _).le) p.2.1, by
          show _ ≤ f p.1.1; rw [inv_mul_le_iff₀ (c0 _), ← hg]; exact p.2.2⟩
        left_inv := fun p => Subtype.ext (Prod.ext rfl (inv_mul_cancel_left₀ (c0 _).ne' _))
        right_inv := fun p => Subtype.ext (Prod.ext rfl (mul_inv_cancel_left₀ (c0 _).ne' _))
        continuous_toFun := by fun_prop
        continuous_invFun := by
          have := hc.inv₀ fun z => (c0 z).ne'
          exact Continuous.subtype_mk ((continuous_fst.comp continuous_subtype_val).prodMk
            ((this.comp (continuous_fst.comp continuous_subtype_val)).mul (continuous_snd.comp continuous_subtype_val))) _ }
    refine ⟨quotHomeo e fun p q => ?_⟩
    constructor
    · rintro ⟨a, b⟩
      exact ⟨by show c p.1.1 * p.1.2 = g p.1.1; rw [a, hg], by show (q.1.1, c q.1.1 * q.1.2) = _; rw [b, mul_zero]; rfl⟩
    · rintro ⟨a, b⟩
      have b1 : q.1.1 = ψ.toEquiv p.1.1 := congrArg Prod.fst b
      have b2 : c q.1.1 * q.1.2 = 0 := congrArg Prod.snd b
      have a : c p.1.1 * p.1.2 = g p.1.1 := a
      rw [hg] at a
      exact ⟨mul_left_cancel₀ (c0 _).ne' a, Prod.ext b1 ((mul_eq_zero.1 b2).resolve_left (c0 _).ne')⟩
  have hψ : ∀ k : ℕ, Continuous ⇑(ψ.toEquiv ^ k) := fun k => by
    induction k with
    | zero => exact continuous_id
    | succ k ih => rw [pow_succ]; exact ih.comp ψ.continuous
  have hψ' : ∀ k : ℕ, Continuous ⇑(ψ.toEquiv ^ k)⁻¹ := fun k => by
    induction k with
    | zero => exact continuous_id
    | succ k ih => rw [pow_succ, mul_inv_rev]; exact ψ.symm.continuous.comp ih
  -- a height with a sum of at least one
  let m : Z → ℝ := fun z => ∑ k ∈ Finset.range N, h ((ψ.toEquiv ^ k) z)
  have hm : Continuous m := continuous_finset_sum _ fun k _ => hc.comp (hψ k)
  have m0 : ∀ z, 0 < m z := fun z => by
    obtain ⟨k, hk, h1⟩ := hN z
    exact Finset.sum_pos' (fun _ _ => h0 _) ⟨k, Finset.mem_range.2 hk, h1⟩
  by_cases hZ : Nonempty Z
  swap
  · haveI := not_nonempty_iff.1 hZ
    haveI : IsEmpty (Quot (SlabGlue ψ.toEquiv h)) := ⟨fun x => by obtain ⟨p, -⟩ := Quot.exists_rep x; exact isEmptyElim p.1.1⟩
    haveI : IsEmpty (MappingTorus ψ fun t : ℝ => t - 1) := ⟨fun x => by obtain ⟨p, -⟩ := Quot.exists_rep x; exact isEmptyElim p.1⟩
    exact ⟨Homeomorph.empty⟩
  have N0 : 0 < N := let ⟨k, hk, _⟩ := hN hZ.some; pos_of_gt hk
  have N0' : (0 : ℝ) < N := Nat.cast_pos.2 N0
  let C : Z → ℝ := fun z => ∑ j ∈ Finset.range N, N / m ((ψ.toEquiv ^ j)⁻¹ z)
  have hC : Continuous C := continuous_finset_sum _ fun j _ => continuous_const.div (hm.comp (hψ' j)) fun z => (m0 _).ne'
  have C0 : ∀ z, 0 < C z := fun z => Finset.sum_pos (fun j _ => div_pos N0' (m0 _)) ⟨0, Finset.mem_range.2 N0⟩
  let c : Z → ℝ := fun z => (max (h z) (C z)⁻¹)⁻¹
  have c0 : ∀ z, 0 < c z := fun z => inv_pos.2 (lt_max_of_lt_right (inv_pos.2 (C0 z)))
  have hcc : Continuous c := (hc.max (hC.inv₀ fun z => (C0 z).ne')).inv₀ fun z => (lt_max_of_lt_right (inv_pos.2 (C0 z))).ne'
  let f : Z → ℝ := fun z => c z * h z
  have hf : Continuous f := hcc.mul hc
  have f0 : ∀ z, 0 ≤ f z := fun z => mul_nonneg (c0 z).le (h0 z)
  let H : Z → ℝ := fun z => ∑ k ∈ Finset.range N, f ((ψ.toEquiv ^ k) z)
  have hH : Continuous H := continuous_finset_sum _ fun k _ => hf.comp (hψ k)
  have H1 : ∀ z, 1 ≤ H z := fun z => by
    obtain ⟨k, hk, h1⟩ : ∃ k ∈ Finset.range N, m z / N ≤ h ((ψ.toEquiv ^ k) z) := by
      by_contra hall
      push Not at hall
      have := Finset.sum_lt_sum_of_nonempty ⟨0, Finset.mem_range.2 N0⟩ hall
      rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_div_cancel₀ _ N0'.ne'] at this
      exact lt_irrefl _ this
    have h2 : N / m z ≤ C ((ψ.toEquiv ^ k) z) := by
      have := Finset.single_le_sum (f := fun j => N / m ((ψ.toEquiv ^ j)⁻¹ ((ψ.toEquiv ^ k) z))) (fun j _ => (div_pos N0' (m0 _)).le) hk
      simpa using this
    have h3 : (C ((ψ.toEquiv ^ k) z))⁻¹ ≤ h ((ψ.toEquiv ^ k) z) := by
      refine le_trans ?_ h1
      rw [← inv_div]
      exact inv_anti₀ (div_pos N0' (m0 z)) h2
    have h4 : f ((ψ.toEquiv ^ k) z) = 1 := by
      show (max _ _)⁻¹ * _ = _
      rw [max_eq_left h3]
      exact inv_mul_cancel₀ ((div_pos (m0 z) N0').trans_le h1).ne'
    rw [← h4]
    exact Finset.single_le_sum (f := fun k => f ((ψ.toEquiv ^ k) z)) (fun j _ => f0 _) hk
  obtain ⟨e₁⟩ := scale (f := h) (g := f) hcc c0 fun _ => rfl
  obtain ⟨e₂⟩ := exists_slab_quotient ψ hf f0 H1
  -- the shear
  have hs : Continuous (shear ψ.toEquiv f N) := continuous_finset_sum _ fun k _ => continuous_finset_sum _ fun j _ => hf.comp (hψ j)
  let S : (Z × ℝ) ≃ₜ (Z × ℝ) :=
    { toFun := fun p => (p.1, N * p.2 - shear ψ.toEquiv f N p.1)
      invFun := fun p => (p.1, (N : ℝ)⁻¹ * (p.2 + shear ψ.toEquiv f N p.1))
      left_inv := fun p => Prod.ext rfl (by simp only [sub_add_cancel]; exact inv_mul_cancel_left₀ N0'.ne' _)
      right_inv := fun p => Prod.ext rfl (by simp only [mul_inv_cancel_left₀ N0'.ne', add_sub_cancel_right])
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have e₃ : (Quot fun p q : Z × ℝ => q = slide ψ.toEquiv f p) ≃ₜ Quot fun p q : Z × ℝ => q = slide ψ.toEquiv H p :=
    quotHomeo S fun p q => by
      rw [show slide ψ.toEquiv H (S p) = S (slide ψ.toEquiv f p) from ?_, S.injective.eq_iff]
      refine Prod.ext rfl ?_
      show N * p.2 - shear ψ.toEquiv f N p.1 - H p.1 = N * (p.2 - f p.1) - shear ψ.toEquiv f N (ψ.toEquiv p.1)
      rw [slide_shear]
      ring
  have one : ∀ {g : Z → ℝ}, (∀ z, 1 ≤ g z) → ∀ z, 1 ≤ ∑ j ∈ Finset.range 1, g ((ψ.toEquiv ^ j) z) := fun hg z => by simpa using hg z
  obtain ⟨e₄⟩ := exists_slab_quotient ψ hH (fun z => zero_le_one.trans (H1 z)) (one H1)
  have H0 : ∀ z, H z ≠ 0 := fun z => (zero_lt_one.trans_le (H1 z)).ne'
  obtain ⟨e₅⟩ := scale (f := H) (g := fun _ => 1) (hH.inv₀ H0) (fun z => inv_pos.2 (zero_lt_one.trans_le (H1 z)))
    fun z => (inv_mul_cancel₀ (H0 z)).symm
  obtain ⟨e₆⟩ := exists_slab_quotient ψ (f := fun _ => 1) continuous_const (fun _ => zero_le_one) (one fun _ => le_rfl)
  exact ⟨e₁.trans (e₂.trans (e₃.trans (e₄.symm.trans (e₅.trans e₆))))⟩

end QOU.Core.ClosedProduct
