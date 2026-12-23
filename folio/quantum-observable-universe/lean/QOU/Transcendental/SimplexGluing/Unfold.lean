import QOU.Transcendental.SimplexGluing.Thicken
import QOU.Transcendental.SimplexGluing.UnfoldModel

/-!
# SimplexGluing: opening a pinch that lies on a fold line

The bottom of a folded product over `Z` is folded along a line in a closed strip `κ t d`, `-1 ≤ t ≤ 1`, by
`t ↦ -t`.

* `exists_unfold`: if the height `h` is positive on the strip outside of the line `t = 0`, it can be replaced by
  any height `c` that agrees with `h` outside of the strip and is positive on the strip. On the line itself `h`
  may vanish everywhere or in part.

Archimedean step: T3 `exists_unfold`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

/-- **A pinch on a fold line can be opened.** -/
theorem exists_unfold {Z J : Type*} [TopologicalSpace Z] [TopologicalSpace J] {κ : ℝ → J → Z}
    (hκ : IsClosedEmbedding fun x : Icc (-1 : ℝ) 1 × J => κ x.1 x.2) {C : Set Z} (hC : IsClosed C)
    (hcov : ∀ z, z ∈ C ∨ ∃ t ∈ Icc (-1 : ℝ) 1, ∃ d, κ t d = z)
    (hCκ : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, κ t d ∈ C → |t| = 1) {c h : Z → ℝ} (cc : Continuous c) (ch : Continuous h)
    (c0 : ∀ z, 0 ≤ c z) (h0 : ∀ z, 0 ≤ h z) (cκ : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, 0 < c (κ t d))
    (hhC : ∀ z ∈ C, h z = c z) (hhκ : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, t ≠ 0 → 0 < h (κ t d)) {r₀ : Z → Z → Prop}
    (hr : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, r₀ (κ t d) (κ (-t) d))
    (hr' : ∀ z z', r₀ z z' → (z ∈ C ∧ z' ∈ C) ∨ ∃ t ∈ Icc (-1 : ℝ) 1, ∃ d, z = κ t d ∧ z' = κ (-t) d)
    (r₁ : Z → Z → Prop) :
    ∃ e : Folded h r₀ r₁ ≃ Folded c r₀ r₁, Continuous e ∧ Continuous e.symm := by
  have m0 : (0 : ℝ) ∈ Icc (-1 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  have cκ' : Continuous fun x : Icc (-1 : ℝ) 1 × J => κ x.1 x.2 := hκ.continuous
  have cκ₀ : Continuous fun d => κ 0 d :=
    cκ'.comp ((continuous_const (y := (⟨0, m0⟩ : Icc (-1 : ℝ) 1))).prodMk continuous_id)
  let l : J → ℝ := fun d => min 1 (h (κ 0 d) / c (κ 0 d))
  have cl : Continuous l :=
    continuous_const.min ((ch.comp cκ₀).div₀ (cc.comp cκ₀) fun d => (cκ 0 m0 d).ne')
  have hl : ∀ d, 0 ≤ l d ∧ l d ≤ 1 := fun d =>
    ⟨le_min zero_le_one (div_nonneg (h0 _) (c0 _)), min_le_left _ _⟩
  -- A height of the form of the model.
  have ex : ∀ z, ∃ y, (z ∈ C → y = c z) ∧ ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, κ t d = z →
      y = (l d + (1 - l d) * |t|) * c z := fun z => by
    by_cases hz : z ∈ C
    · refine ⟨c z, fun _ => rfl, fun t ht d e => ?_⟩
      rw [hCκ t ht d (by rw [e]; exact hz), mul_one, add_sub_cancel, one_mul]
    · obtain ⟨t, ht, d, rfl⟩ := (hcov z).resolve_left hz
      refine ⟨(l d + (1 - l d) * |t|) * c (κ t d), fun h => absurd h hz, fun t' ht' d' e => ?_⟩
      have := @hκ.injective (⟨t, ht⟩, d) (⟨t', ht'⟩, d') e.symm
      have e1 : t = t' := congrArg (fun x => (x.1 : ℝ)) this
      have e2 : d = d' := congrArg (fun x => x.2) this
      rw [← e1, ← e2]
  choose k k1 k2 using ex
  have k3 : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, k (κ t d) = (l d + (1 - l d) * |t|) * c (κ t d) :=
    fun t ht d => k2 _ t ht d rfl
  have ck : Continuous k := by
    refine continuous_iff_isClosed.2 fun D hD => ?_
    have c1 : Continuous fun x : Icc (-1 : ℝ) 1 × J => (l x.2 + (1 - l x.2) * |(x.1 : ℝ)|) * c (κ x.1 x.2) :=
      (((cl.comp continuous_snd).add ((continuous_const.sub (cl.comp continuous_snd)).mul
        (continuous_subtype_val.comp continuous_fst).abs)).mul (cc.comp cκ'))
    have : k ⁻¹' D = (C ∩ c ⁻¹' D) ∪ (fun x : Icc (-1 : ℝ) 1 × J => κ x.1 x.2) ''
        ((fun x : Icc (-1 : ℝ) 1 × J => (l x.2 + (1 - l x.2) * |(x.1 : ℝ)|) * c (κ x.1 x.2)) ⁻¹' D) := by
      ext z
      constructor
      · intro hz
        rcases hcov z with h | ⟨t, ht, d, rfl⟩
        · exact .inl ⟨h, by change c z ∈ D; rw [← k1 z h]; exact hz⟩
        · refine .inr ⟨(⟨t, ht⟩, d), ?_, rfl⟩
          change (l d + (1 - l d) * |t|) * c (κ t d) ∈ D
          rw [← k3 t ht d]; exact hz
      · rintro (⟨h, h'⟩ | ⟨x, hx, rfl⟩)
        · change k z ∈ D; rw [k1 z h]; exact h'
        · change k (κ x.1 x.2) ∈ D; rw [k3 _ x.1.2]; exact hx
    rw [this]
    exact (hC.inter (hD.preimage cc)).union (hκ.isClosedMap _ (hD.preimage c1))
  have pos : ∀ t ∈ Icc (-1 : ℝ) 1, ∀ d, 0 ≤ l d + (1 - l d) * |t| := fun t _ d =>
    add_nonneg (hl d).1 (mul_nonneg (sub_nonneg.2 (hl d).2) (abs_nonneg _))
  have k0 : ∀ z, 0 ≤ k z := fun z => by
    rcases hcov z with h | ⟨t, ht, d, rfl⟩
    · rw [k1 z h]; exact c0 z
    · rw [k3 t ht d]; exact mul_nonneg (pos t ht d) (c0 _)
  have hk : ∀ z, h z = 0 ↔ k z = 0 := fun z => by
    rcases hcov z with hz | ⟨t, ht, d, rfl⟩
    · rw [hhC z hz, k1 z hz]
    · rw [k3 t ht d, mul_eq_zero, or_iff_left (cκ t ht d).ne']
      by_cases t0 : t = 0
      · subst t0
        rw [abs_zero, mul_zero, add_zero]
        constructor
        · intro e; change min 1 (h _ / _) = 0; rw [e, zero_div]; exact min_eq_right zero_le_one
        · intro e
          rcases min_choice 1 (h (κ 0 d) / c (κ 0 d)) with e' | e'
          · exact absurd (e'.symm.trans e) one_ne_zero
          · exact (div_eq_zero_iff.1 (e'.symm.trans e)).resolve_right (cκ 0 m0 d).ne'
      · refine iff_of_false (hhκ t ht d t0).ne' fun e => ?_
        have h1 := (hl d).1
        have h2 := mul_nonneg (sub_nonneg.2 (hl d).2) (abs_nonneg t)
        have h3 : l d = 0 := by linarith
        rw [h3, zero_add, sub_zero, one_mul] at e
        exact t0 (abs_eq_zero.1 e)
  obtain ⟨e₁, a1, a2⟩ := exists_thicken ch ck h0 k0 hk r₀ r₁
  obtain ⟨e₂, b1, b2⟩ := exists_unfold_of_eq hκ hC hcov hCκ cc ck c0 cκ (fun z h => k1 z h) cl hl k3 hr hr' r₁
  exact ⟨e₁.trans e₂.symm, b2.comp a1, a2.comp b1⟩

end QOU.Core.SimplexGluing
