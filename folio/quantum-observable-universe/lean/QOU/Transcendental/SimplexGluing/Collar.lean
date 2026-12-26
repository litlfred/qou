import QOU.Transcendental.SimplexGluing.Rescale

/-!
# SimplexGluing: a pinched layer is absorbed by a collar

Over a space `Z` lies a layer of height `m z ≥ 0` on top of a collar of depth `d z ≥ 0`. Both may vanish
at some points, as a tetrahedron glued on along two of its faces is pinched along the edges round them.

* `exists_collar_equiv`: if the collar has positive depth wherever the layer has positive height, then
  collar and layer together are homeomorphic to the collar alone, over `Z`. The bottom `s = -d z` stays
  fixed and the top `s = m z` of the layer goes to the top `s = 0` of the collar.

Archimedean step: T3 `exists_collar_equiv`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- **A pinched layer is absorbed by a collar.** -/
theorem exists_collar_equiv {Z : Type*} [TopologicalSpace Z] {m d : Z → ℝ} (hm : Continuous m)
    (hd : Continuous d) (hm0 : ∀ z, 0 ≤ m z) (hd0 : ∀ z, 0 ≤ d z) (hmd : ∀ z, d z = 0 → m z = 0) :
    ∃ f : {x : Z × ℝ // -d x.1 ≤ x.2 ∧ x.2 ≤ m x.1} ≃ {x : Z × ℝ // -d x.1 ≤ x.2 ∧ x.2 ≤ 0},
      Continuous f ∧ Continuous f.symm ∧ (∀ x, (f x).1.1 = x.1.1) ∧
        (∀ x, x.1.2 = -d x.1.1 → (f x).1.2 = -d x.1.1) ∧ ∀ x, x.1.2 = m x.1.1 → (f x).1.2 = 0 := by
  have hs : ∀ z, d z + m z = 0 → d z = 0 := fun z h =>
    le_antisymm (by linarith [hm0 z]) (hd0 z)
  have hb : ∀ {u b c : ℝ}, 0 ≤ u → u ≤ b → 0 ≤ c → 0 ≤ u * c / b ∧ u * c / b ≤ c := by
    intro u b c h0 h1 h2
    refine ⟨div_nonneg (mul_nonneg h0 h2) (h0.trans h1), ?_⟩
    rcases (h0.trans h1).eq_or_lt with h | h
    · rw [← h, div_zero]; exact h2
    · rw [div_le_iff₀ h, mul_comm]; exact mul_le_mul_of_nonneg_left h1 h2
  have hinv : ∀ {u b c : ℝ}, 0 ≤ u → u ≤ b → (c = 0 → b = 0) → u * c / b * b / c = u := by
    intro u b c h0 h1 h2
    by_cases hB : b = 0
    · rw [hB, mul_zero, zero_div]; exact le_antisymm h0 (hB ▸ h1)
    · rw [div_mul_cancel₀ _ hB, mul_div_assoc, div_self fun h => hB (h2 h), mul_one]
  -- The two maps: rescale the distance from the bottom.
  let F : {x : Z × ℝ // -d x.1 ≤ x.2 ∧ x.2 ≤ m x.1} → {x : Z × ℝ // -d x.1 ≤ x.2 ∧ x.2 ≤ 0} :=
    fun x => ⟨(x.1.1, (x.1.2 + d x.1.1) * d x.1.1 / (d x.1.1 + m x.1.1) - d x.1.1), by
      have := hb (u := x.1.2 + d x.1.1) (b := d x.1.1 + m x.1.1) (by linarith [x.2.1])
        (by linarith [x.2.2]) (hd0 x.1.1)
      constructor <;> dsimp only <;> linarith [this.1, this.2]⟩
  let G : {x : Z × ℝ // -d x.1 ≤ x.2 ∧ x.2 ≤ 0} → {x : Z × ℝ // -d x.1 ≤ x.2 ∧ x.2 ≤ m x.1} :=
    fun x => ⟨(x.1.1, (x.1.2 + d x.1.1) * (d x.1.1 + m x.1.1) / d x.1.1 - d x.1.1), by
      have := hb (u := x.1.2 + d x.1.1) (b := d x.1.1) (by linarith [x.2.1])
        (by linarith [x.2.2]) (add_nonneg (hd0 x.1.1) (hm0 x.1.1))
      constructor <;> dsimp only <;> linarith [this.1, this.2]⟩
  have hGF : ∀ x, G (F x) = x := fun x => Subtype.ext (Prod.ext rfl (by
    change ((x.1.2 + d x.1.1) * d x.1.1 / (d x.1.1 + m x.1.1) - d x.1.1 + d x.1.1) *
      (d x.1.1 + m x.1.1) / d x.1.1 - d x.1.1 = x.1.2
    rw [sub_add_cancel, hinv (by linarith [x.2.1]) (by linarith [x.2.2])
      fun h => by rw [h, hmd _ h, add_zero], add_sub_cancel_right]))
  have hFG : ∀ x, F (G x) = x := fun x => Subtype.ext (Prod.ext rfl (by
    change ((x.1.2 + d x.1.1) * (d x.1.1 + m x.1.1) / d x.1.1 - d x.1.1 + d x.1.1) * d x.1.1 /
      (d x.1.1 + m x.1.1) - d x.1.1 = x.1.2
    rw [sub_add_cancel, hinv (by linarith [x.2.1]) (by linarith [x.2.2]) (hs _),
      add_sub_cancel_right]))
  have c1 : ∀ {p : Z × ℝ → Prop}, Continuous fun x : Subtype p => x.1.1 :=
    continuous_fst.comp continuous_subtype_val
  have c2 : ∀ {p : Z × ℝ → Prop}, Continuous fun x : Subtype p => x.1.2 :=
    continuous_snd.comp continuous_subtype_val
  refine ⟨⟨F, G, hGF, hFG⟩, ?_, ?_, fun _ => rfl, fun x hx => ?_, fun x hx => ?_⟩
  · exact Continuous.subtype_mk (c1.prodMk ((continuous_mul_div (c2.add (hd.comp c1))
      ((hd.comp c1).add (hm.comp c1)) (hd.comp c1) (fun x => by dsimp; linarith [x.2.1])
      (fun x => by dsimp; linarith [x.2.2]) (fun x => hd0 _) fun x => hs _).sub (hd.comp c1))) _
  · exact Continuous.subtype_mk (c1.prodMk ((continuous_mul_div (c2.add (hd.comp c1))
      (hd.comp c1) ((hd.comp c1).add (hm.comp c1)) (fun x => by dsimp; linarith [x.2.1])
      (fun x => by dsimp; linarith [x.2.2]) (fun x => add_nonneg (hd0 _) (hm0 _))
      fun x h => by dsimp at h ⊢; rw [h, hmd _ h, add_zero]).sub (hd.comp c1))) _
  · change (x.1.2 + d x.1.1) * d x.1.1 / (d x.1.1 + m x.1.1) - d x.1.1 = _
    rw [hx, neg_add_cancel, zero_mul, zero_div, zero_sub]
  · change (x.1.2 + d x.1.1) * d x.1.1 / (d x.1.1 + m x.1.1) - d x.1.1 = 0
    rw [hx, add_comm (m _)]
    by_cases h : d x.1.1 + m x.1.1 = 0
    · rw [h, div_zero, hs _ h, sub_zero]
    · rw [mul_div_assoc, mul_div_cancel₀ _ h, sub_self]

end QOU.Core.SimplexGluing
