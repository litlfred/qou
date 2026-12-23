import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# SimplexGluing: folding the bottom of a rectangle, in formulas

The rectangle `0 ≤ x ≤ 2`, `0 ≤ s ≤ 1` is mapped to itself, depending on a parameter `0 ≤ δ ≤ 1`. The part
`x ≤ 1` of the bottom goes to the side `x = 0`, and the part `x ≥ 1` of the bottom is stretched over the bottom.

* `exists_zip`: this is a homeomorphism `F`, jointly continuous in `δ`, with inverse `G`. The top is fixed. For
  `δ = 0` only the points with `x < 1` are taken, and they go to the points with `x < 1` that are not on the
  bottom.

With the mirror image at `x = 0`, this folds the part `|x| ≤ 1` of the bottom by `x ↦ -x`.

Archimedean step: T3 `exists_zip`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

/-- Continuity on two pieces that are given by an inequality. -/
private theorem continuousOn_pieces {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    {A : Set X} {u v : X → ℝ} (cu : Continuous u) (cv : Continuous v) (f₁ : ContinuousOn f (A ∩ {x | u x ≤ v x}))
    (f₂ : ContinuousOn f (A ∩ {x | v x ≤ u x})) : ContinuousOn f A := by
  have key : ∀ {K : Set X}, IsClosed K → ContinuousOn f (A ∩ K) → ∀ x ∈ A, ContinuousWithinAt f (A ∩ K) x := by
    intro K hK hf x hx
    by_cases hx' : x ∈ K
    · exact hf x ⟨hx, hx'⟩
    · refine continuousWithinAt_of_notMem_closure fun hc => hx' ?_
      exact closure_minimal inter_subset_right hK hc
  intro x hx
  have := (key (isClosed_le cu cv) f₁ x hx).union (key (isClosed_le cv cu) f₂ x hx)
  have e : {x | u x ≤ v x} ∪ {x | v x ≤ u x} = univ := eq_univ_of_forall fun y => le_total (u y) (v y)
  rwa [← inter_union_distrib_left, e, inter_univ] at this

/-- **Folding the bottom of a rectangle.** -/
theorem exists_zip : ∃ F G : ℝ × ℝ × ℝ → ℝ × ℝ,
    ContinuousOn F {y | (0 ≤ y.1 ∧ y.1 ≤ 1) ∧ (0 ≤ y.2.1 ∧ y.2.1 ≤ 2) ∧ (0 ≤ y.2.2 ∧ y.2.2 ≤ 1) ∧
      (y.1 = 0 → y.2.1 < 1)} ∧
    ContinuousOn G {y | (0 ≤ y.1 ∧ y.1 ≤ 1) ∧ (0 ≤ y.2.1 ∧ y.2.1 ≤ 2) ∧ (0 ≤ y.2.2 ∧ y.2.2 ≤ 1) ∧
      (y.1 = 0 → y.2.1 < 1 ∧ 0 < y.2.2)} ∧
    ∀ δ, 0 ≤ δ → δ ≤ 1 →
      (∀ x s, 0 ≤ x → x ≤ 2 → 0 ≤ s → s ≤ 1 → (δ = 0 → x < 1) →
        (0 ≤ (F (δ, x, s)).1 ∧ (F (δ, x, s)).1 ≤ 2) ∧ (0 ≤ (F (δ, x, s)).2 ∧ (F (δ, x, s)).2 ≤ 1) ∧
        (δ = 0 → (F (δ, x, s)).1 < 1 ∧ 0 < (F (δ, x, s)).2) ∧ G (δ, F (δ, x, s)) = (x, s) ∧
        ((F (δ, x, s)).1 = 0 ↔ x = 0 ∨ (s = 0 ∧ x ≤ 1)) ∧ ((F (δ, x, s)).2 = 0 ↔ s = 0 ∧ 1 ≤ x)) ∧
      (∀ x s, 0 ≤ x → x ≤ 2 → 0 ≤ s → s ≤ 1 → (δ = 0 → x < 1 ∧ 0 < s) →
        (0 ≤ (G (δ, x, s)).1 ∧ (G (δ, x, s)).1 ≤ 2) ∧ (0 ≤ (G (δ, x, s)).2 ∧ (G (δ, x, s)).2 ≤ 1) ∧
        (δ = 0 → (G (δ, x, s)).1 < 1) ∧ F (δ, G (δ, x, s)) = (x, s)) ∧
      (∀ x, 0 ≤ x → x ≤ 2 → F (δ, x, 1) = (x, 1)) ∧
      (∀ s, 0 ≤ s → s ≤ 1 → (F (δ, 2, s) = (2, s))) ∧
      ∀ x, 1 ≤ x → 0 < δ → F (δ, x, 0) = (2 * (x - 1), 0) := by
  -- The three formulas for the map and for its inverse.
  let F₁ : ℝ × ℝ × ℝ → ℝ × ℝ := fun y => (y.2.2 / max (y.2.2 + 1 - y.2.1) y.1, y.2.2 + (1 - y.2.1) / 2)
  let F₂ : ℝ × ℝ × ℝ → ℝ × ℝ := fun y => (y.2.1, (1 + y.2.2) / 2)
  let F₃ : ℝ × ℝ × ℝ → ℝ × ℝ := fun y =>
    (y.2.2 / max y.2.2 y.1 + (y.2.1 - 1) * (2 - y.2.2 / max y.2.2 y.1), y.2.2)
  let G₁ : ℝ × ℝ × ℝ → ℝ × ℝ := fun y =>
    (1 - 2 * (y.2.2 - y.2.1 * max y.1 (2 * y.2.2 / (1 + y.2.1))), y.2.1 * max y.1 (2 * y.2.2 / (1 + y.2.1)))
  let G₂ : ℝ × ℝ × ℝ → ℝ × ℝ := fun y => (y.2.1, 2 * y.2.2 - 1)
  let G₃ : ℝ × ℝ × ℝ → ℝ × ℝ := fun y =>
    (1 + (y.2.1 - y.2.2 / max y.2.2 y.1) / (2 - y.2.2 / max y.2.2 y.1), y.2.2)
  let F : ℝ × ℝ × ℝ → ℝ × ℝ := fun y => if 1 ≤ y.2.1 then F₃ y else if y.2.2 ≤ y.2.1 then F₁ y else F₂ y
  let G : ℝ × ℝ × ℝ → ℝ × ℝ := fun y => if y.2.2 < y.2.1 * max y.2.2 y.1 then G₃ y else
    if 2 * y.2.2 ≤ 1 + y.2.1 then G₁ y else G₂ y
  -- The pieces agree where they meet.
  have hF₃ : ∀ {δ x s : ℝ}, 1 ≤ x → F (δ, x, s) = F₃ (δ, x, s) := fun h => if_pos h
  have hF₁ : ∀ {δ x s : ℝ}, x ≤ 1 → s ≤ x → F (δ, x, s) = F₁ (δ, x, s) := by
    intro δ x s h1 h2
    rcases h1.eq_or_lt with rfl | h
    · rw [hF₃ le_rfl]
      change (s / max s δ + (1 - 1) * _, s) = (s / max (s + 1 - 1) δ, s + (1 - 1) / 2)
      rw [sub_self, zero_mul, add_zero, zero_div, add_zero, add_sub_cancel_right]
    · exact (if_neg (not_le.2 h)).trans (if_pos h2)
  have hF₂ : ∀ {δ x s : ℝ}, δ ≤ 1 → x ≤ 1 → s ≤ 1 → x ≤ s → F (δ, x, s) = F₂ (δ, x, s) := by
    intro δ x s hδ h1 hs h2
    rcases h2.eq_or_lt with rfl | h
    · rw [hF₁ h1 le_rfl]
      change (x / max (x + 1 - x) δ, x + (1 - x) / 2) = (x, (1 + x) / 2)
      rw [add_sub_cancel_left, max_eq_left hδ, div_one]
      exact Prod.ext rfl (by dsimp only; ring)
    · exact (if_neg (not_le.2 (h.trans_le hs))).trans (if_neg (not_le.2 h))
  have hG₁ : ∀ {δ x s : ℝ}, x * max s δ ≤ s → 2 * s ≤ 1 + x → G (δ, x, s) = G₁ (δ, x, s) := fun h1 h2 =>
    (if_neg (not_lt.2 h1)).trans (if_pos h2)
  have hle : ∀ {δ x s : ℝ}, δ ≤ 1 → 0 ≤ x → x ≤ 1 → 1 + x ≤ 2 * s → x * max s δ ≤ s := by
    intro δ x s hδ h0 h1 h2
    rcases max_choice s δ with e | e <;> rw [e]
    · exact mul_le_of_le_one_left (by linarith) h1
    · exact (mul_le_of_le_one_right h0 hδ).trans (by linarith)
  have hG₂ : ∀ {δ x s : ℝ}, δ ≤ 1 → 0 ≤ x → x ≤ 1 → 1 + x ≤ 2 * s → G (δ, x, s) = G₂ (δ, x, s) := by
    intro δ x s hδ h0 h1 h2
    rcases h2.eq_or_lt with h | h
    · rw [hG₁ (hle hδ h0 h1 h2) h.ge]
      change (1 - 2 * (s - x * max δ (2 * s / (1 + x))), x * max δ (2 * s / (1 + x))) = (x, 2 * s - 1)
      rw [← h, div_self (by linarith), max_eq_right hδ]
      exact Prod.ext (by dsimp only; linarith) (by dsimp only; linarith)
    · exact (if_neg (not_lt.2 (hle hδ h0 h1 h2))).trans (if_neg (not_le.2 h))
  have hG₃ : ∀ {δ x s : ℝ}, 0 ≤ δ → 0 ≤ s → s ≤ 1 → δ ≤ 1 → 0 < max s δ → s ≤ x * max s δ →
      G (δ, x, s) = G₃ (δ, x, s) := by
    intro δ x s hδ hs hs1 hδ1 hm h
    rcases h.eq_or_lt with h | h
    · have hx : x = s / max s δ := by rw [eq_div_iff hm.ne']; exact h.symm
      have x1 : x ≤ 1 := by rw [hx]; exact (div_le_one hm).2 (le_max_left _ _)
      have x0 : 0 ≤ x := by rw [hx]; exact div_nonneg hs hm.le
      have hsx : s ≤ x := by
        rw [h]; exact mul_le_of_le_one_right x0 (max_le hs1 hδ1)
      rw [hG₁ h.ge (by linarith)]
      have key : x * max δ (2 * s / (1 + x)) = s := by
        rcases le_total s δ with hc | hc
        · rw [max_eq_right hc] at h
          rw [max_eq_left, ← h]
          rw [div_le_iff₀ (by linarith)]
          nlinarith
        · rw [max_eq_left hc] at h hm
          have : x = 1 := by
            have : (1 - x) * s = 0 := by linarith
            exact (by linarith [(mul_eq_zero.1 this).resolve_right hm.ne'])
          rw [this, one_mul, show 2 * s / (1 + 1) = s by ring, max_eq_right hc]
      change (1 - 2 * (s - x * max δ (2 * s / (1 + x))), x * max δ (2 * s / (1 + x))) =
        (1 + (x - s / max s δ) / (2 - s / max s δ), s)
      rw [key, ← hx, sub_self, sub_self, zero_div, mul_zero, sub_zero, add_zero]
    · exact if_pos h
  have hlam : ∀ {δ s : ℝ}, 0 ≤ s → 0 < max s δ → 0 ≤ s / max s δ ∧ s / max s δ ≤ 1 := fun hs hm =>
    ⟨div_nonneg hs hm.le, (div_le_one hm).2 (le_max_left _ _)⟩
  -- The first piece and its inverse.
  have m₁ : ∀ {δ x s : ℝ}, 0 ≤ δ → δ ≤ 1 → 0 ≤ s → x ≤ 1 → s ≤ x → 0 < max (s + 1 - x) δ →
      ∃ X S, F₁ (δ, x, s) = (X, S) ∧ (0 ≤ X ∧ X ≤ 1) ∧ X * max S δ ≤ S ∧ 2 * S ≤ 1 + X ∧ (X = 0 ↔ s = 0) ∧
        S = s + (1 - x) / 2 ∧ (δ = 0 → x < 1 → X < 1) ∧ G₁ (δ, X, S) = (x, s) := by
    intro δ x s hδ hδ1 hs hx hsx hm
    obtain ⟨m, hme⟩ : ∃ m, m = max (s + 1 - x) δ := ⟨_, rfl⟩
    rw [← hme] at hm
    have m1 : m ≤ 1 := by rw [hme]; exact max_le (by linarith) hδ1
    have ma : s + 1 - x ≤ m := by rw [hme]; exact le_max_left _ _
    have mb : δ ≤ m := by rw [hme]; exact le_max_right _ _
    have hX : s / m * m = s := div_mul_cancel₀ _ hm.ne'
    have X0 : 0 ≤ s / m := div_nonneg hs hm.le
    have X1 : s / m ≤ 1 := (div_le_one hm).2 (by linarith)
    have hsX : s ≤ s / m := by rw [le_div_iff₀ hm]; exact mul_le_of_le_one_right hs m1
    refine ⟨s / m, s + (1 - x) / 2, by rw [hme], ⟨X0, X1⟩, ?_, by linarith, ?_, rfl, ?_, ?_⟩
    · rcases max_choice (s + (1 - x) / 2) δ with e | e <;> rw [e]
      · exact mul_le_of_le_one_left (by linarith) X1
      · exact (mul_le_mul_of_nonneg_left mb X0).trans (by linarith)
    · rw [div_eq_zero_iff]; exact or_iff_left hm.ne'
    · intro _ hx'; rw [div_lt_one hm]; linarith
    · have key : max δ (2 * (s + (1 - x) / 2) / (1 + s / m)) = m := by
        have e1 : (1 + s / m) * m = m + s := by rw [add_mul, hX, one_mul]
        have pos : 0 < 1 + s / m := by linarith
        rcases max_choice (s + 1 - x) δ with e | e <;> rw [e] at hme
        · rw [max_eq_right]
          · rw [div_eq_iff pos.ne', mul_comm m, e1, hme]; ring
          · refine mb.trans ?_
            rw [le_div_iff₀ pos, mul_comm, e1]; linarith
        · rw [← hme, max_eq_left]
          rw [div_le_iff₀ pos, mul_comm m, e1]; linarith
      change (1 - 2 * (s + (1 - x) / 2 - s / m * max δ (2 * (s + (1 - x) / 2) / (1 + s / m))),
        s / m * max δ (2 * (s + (1 - x) / 2) / (1 + s / m))) = _
      rw [key, hX]
      exact Prod.ext (by dsimp only; ring) rfl
  have n₁ : ∀ {δ X S : ℝ}, 0 ≤ δ → δ ≤ 1 → 0 ≤ X → X ≤ 1 → 0 ≤ S → X * max S δ ≤ S → 2 * S ≤ 1 + X →
      (δ = 0 → 0 < S) → ∃ x s, G₁ (δ, X, S) = (x, s) ∧ (0 ≤ s ∧ s ≤ x ∧ x ≤ 1) ∧ (δ = 0 → X < 1 → x < 1) ∧
        F₁ (δ, x, s) = (X, S) := by
    intro δ X S hδ hδ1 h0 h1 hS hXS h2 hd
    have pos : 0 < 1 + X := by linarith
    obtain ⟨m, hme⟩ : ∃ m, m = max δ (2 * S / (1 + X)) := ⟨_, rfl⟩
    have ma : δ ≤ m := by rw [hme]; exact le_max_left _ _
    have mb : 2 * S / (1 + X) ≤ m := by rw [hme]; exact le_max_right _ _
    have mb' : 2 * S ≤ m * (1 + X) := (div_le_iff₀ pos).1 mb
    have m1 : m ≤ 1 := by rw [hme]; exact max_le hδ1 ((div_le_one pos).2 h2)
    have hm : 0 < m := by
      rcases hδ.eq_or_lt with h | h
      · exact lt_of_lt_of_le (div_pos (by linarith [hd h.symm]) pos) mb
      · exact h.trans_le ma
    have hXm : X * m ≤ S := by
      rcases max_choice δ (2 * S / (1 + X)) with e | e <;> rw [hme, e]
      · exact (mul_le_mul_of_nonneg_left (le_max_right _ _) h0).trans hXS
      · rw [← mul_div_assoc, div_le_iff₀ pos]; nlinarith
    have hm' : max (X * m + 1 - (1 - 2 * (S - X * m))) δ = m := by
      have e0 : X * m + 1 - (1 - 2 * (S - X * m)) = 2 * S - X * m := by ring
      rw [e0]
      rcases max_choice δ (2 * S / (1 + X)) with e | e <;> rw [e] at hme
      · rw [max_eq_right (by linarith), hme]
      · have : m * (1 + X) = 2 * S := by rw [hme]; exact div_mul_cancel₀ _ pos.ne'
        rw [show 2 * S - X * m = m by linarith, max_eq_left ma]
    refine ⟨1 - 2 * (S - X * m), X * m, by rw [hme], ⟨mul_nonneg h0 hm.le, ?_, by linarith⟩, ?_, ?_⟩
    · have : X * m ≤ X := mul_le_of_le_one_right h0 m1
      nlinarith
    · intro h hX
      have : X * m < S := by
        rcases max_choice δ (2 * S / (1 + X)) with e | e <;> rw [e] at hme
        · linarith
        · have : m * (1 + X) = 2 * S := by rw [hme]; exact div_mul_cancel₀ _ pos.ne'
          nlinarith
      linarith
    · change (X * m / max (X * m + 1 - (1 - 2 * (S - X * m))) δ, X * m + (1 - (1 - 2 * (S - X * m))) / 2) = _
      rw [hm', mul_div_cancel_right₀ _ hm.ne']
      exact Prod.ext rfl (by dsimp only; ring)
  -- The outer piece and its inverse.
  have m₃ : ∀ {δ x s : ℝ}, 0 ≤ s → 0 < max s δ → 1 ≤ x → x ≤ 2 → (0 ≤ (F₃ (δ, x, s)).1 ∧ (F₃ (δ, x, s)).1 ≤ 2) ∧
      s ≤ (F₃ (δ, x, s)).1 * max s δ ∧ G₃ (δ, F₃ (δ, x, s)) = (x, s) := by
    intro δ x s hs hm h1 h2
    obtain ⟨l0, l1⟩ := hlam hs hm
    have hX : s / max s δ * max s δ = s := div_mul_cancel₀ _ hm.ne'
    change (0 ≤ s / max s δ + (x - 1) * (2 - s / max s δ) ∧ s / max s δ + (x - 1) * (2 - s / max s δ) ≤ 2) ∧
      s ≤ (s / max s δ + (x - 1) * (2 - s / max s δ)) * max s δ ∧
      (1 + (s / max s δ + (x - 1) * (2 - s / max s δ) - s / max s δ) / (2 - s / max s δ), s) = (x, s)
    have p : 0 ≤ (x - 1) * (2 - s / max s δ) := mul_nonneg (by linarith) (by linarith)
    refine ⟨⟨by linarith, by nlinarith⟩, ?_, ?_⟩
    · rw [add_mul, hX]; linarith [mul_nonneg p hm.le]
    · rw [add_sub_cancel_left, mul_div_cancel_right₀ _ (by linarith : (0 : ℝ) < 2 - s / max s δ).ne']
      exact Prod.ext (by dsimp only; ring) rfl
  have n₃ : ∀ {δ X S : ℝ}, 0 ≤ S → 0 < max S δ → S ≤ X * max S δ → X ≤ 2 →
      (1 ≤ (G₃ (δ, X, S)).1 ∧ (G₃ (δ, X, S)).1 ≤ 2) ∧ F₃ (δ, G₃ (δ, X, S)) = (X, S) := by
    intro δ X S hS hm h h2
    obtain ⟨l0, l1⟩ := hlam hS hm
    have hX : S / max S δ ≤ X := (div_le_iff₀ hm).2 h
    have p : 0 < 2 - S / max S δ := by linarith
    change (1 ≤ 1 + (X - S / max S δ) / (2 - S / max S δ) ∧ 1 + (X - S / max S δ) / (2 - S / max S δ) ≤ 2) ∧
      (S / max S δ + (1 + (X - S / max S δ) / (2 - S / max S δ) - 1) * (2 - S / max S δ), S) = (X, S)
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · linarith [div_nonneg (sub_nonneg.2 hX) p.le]
    · linarith [(div_le_one p).2 (by linarith : X - S / max S δ ≤ 2 - S / max S δ)]
    · rw [add_sub_cancel_left, div_mul_cancel₀ _ p.ne', add_sub_cancel]
  have pm : ∀ {δ s : ℝ}, 0 ≤ δ → (δ = 0 → 0 < s) → 0 < max s δ := by
    intro δ s hδ h
    rcases hδ.eq_or_lt with h' | h'
    · exact lt_max_of_lt_left (h h'.symm)
    · exact lt_max_of_lt_right h'
  have c1 : Continuous fun y : ℝ × ℝ × ℝ => y.1 := continuous_fst
  have c2 : Continuous fun y : ℝ × ℝ × ℝ => y.2.1 := continuous_fst.comp continuous_snd
  have c3 : Continuous fun y : ℝ × ℝ × ℝ => y.2.2 := continuous_snd.comp continuous_snd
  refine ⟨F, G, ?_, ?_, fun δ hδ hδ1 => ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · refine continuousOn_pieces (u := fun y : ℝ × ℝ × ℝ => y.2.1) (v := fun _ => 1) c2 continuous_const ?_ ?_
    · refine continuousOn_pieces c3 c2 ?_ ?_
      · refine ContinuousOn.congr (f := F₁) ?_ fun y hy => hF₁ hy.1.2 hy.2
        refine (c3.continuousOn.div (((c3.add continuous_const).sub c2).max c1).continuousOn ?_).prodMk
          (c3.add ((continuous_const.sub c2).div_const 2)).continuousOn
        rintro ⟨δ, x, s⟩ ⟨⟨⟨⟨h1, h2⟩, h3, h4, h5⟩, h6⟩, h7⟩
        dsimp only at h1 h2 h3 h4 h5 h6 h7
        exact (pm h1 fun h => by linarith [h5 h, h4.1]).ne'
      · exact ContinuousOn.congr (f := F₂) (c2.prodMk ((continuous_const.add c3).div_const 2)).continuousOn
          fun y hy => hF₂ hy.1.1.1.2 hy.1.2 hy.1.1.2.2.1.2 hy.2
    · refine ContinuousOn.congr (f := F₃) ?_ fun y hy => hF₃ hy.2
      have cl : ContinuousOn (fun y : ℝ × ℝ × ℝ => y.2.2 / max y.2.2 y.1)
          ({y | (0 ≤ y.1 ∧ y.1 ≤ 1) ∧ (0 ≤ y.2.1 ∧ y.2.1 ≤ 2) ∧ (0 ≤ y.2.2 ∧ y.2.2 ≤ 1) ∧
            (y.1 = 0 → y.2.1 < 1)} ∩ {y | 1 ≤ y.2.1}) := by
        refine c3.continuousOn.div (c3.max c1).continuousOn ?_
        rintro ⟨δ, x, s⟩ ⟨⟨h1, h2, h3, h4⟩, h5⟩
        dsimp only at h4 h5
        exact (pm h1.1 fun h => absurd (h4 h) (not_lt.2 h5)).ne'
      exact (cl.add ((c2.sub continuous_const).continuousOn.mul (continuousOn_const.sub cl))).prodMk
        c3.continuousOn
  · have hpos : ∀ y ∈ {y : ℝ × ℝ × ℝ | (0 ≤ y.1 ∧ y.1 ≤ 1) ∧ (0 ≤ y.2.1 ∧ y.2.1 ≤ 2) ∧
        (0 ≤ y.2.2 ∧ y.2.2 ≤ 1) ∧ (y.1 = 0 → y.2.1 < 1 ∧ 0 < y.2.2)}, 0 < max y.2.2 y.1 := fun y hy =>
      pm hy.1.1 fun h => (hy.2.2.2 h).2
    refine continuousOn_pieces (c2.mul (c3.max c1)) c3 ?_ ?_
    · refine continuousOn_pieces (u := fun y : ℝ × ℝ × ℝ => 2 * y.2.2) (v := fun y => 1 + y.2.1)
        (continuous_const.mul c3) (continuous_const.add c2) ?_ ?_
      · refine ContinuousOn.congr (f := G₁) ?_ fun y hy => hG₁ hy.1.2 hy.2
        have ca : ContinuousOn (fun y : ℝ × ℝ × ℝ => y.2.1 * max y.1 (2 * y.2.2 / (1 + y.2.1)))
            {y | 0 ≤ y.2.1} := by
          refine c2.continuousOn.mul (continuous_max.comp_continuousOn (c1.continuousOn.prodMk
            ((continuous_const.mul c3).continuousOn.div (continuous_const.add c2).continuousOn ?_)))
          intro y hy
          have : 0 ≤ y.2.1 := hy
          exact (by linarith : (0 : ℝ) < 1 + y.2.1).ne'
        exact (((continuousOn_const.sub (continuousOn_const.mul (c3.continuousOn.sub ca))).prodMk ca).mono
          fun y hy => hy.1.1.2.1.1)
      · refine ContinuousOn.congr (f := G₂)
          (c2.prodMk ((continuous_const.mul c3).sub continuous_const)).continuousOn ?_
        rintro ⟨δ, x, s⟩ ⟨⟨⟨h1, h2, h3, h4⟩, h5⟩, h6⟩
        dsimp only [mem_setOf_eq] at h1 h2 h3 h4 h5 h6
        exact hG₂ h1.2 h2.1 (by linarith) h6
    · refine ContinuousOn.congr (f := G₃) ?_ fun y hy =>
        hG₃ hy.1.1.1 hy.1.2.2.1.1 hy.1.2.2.1.2 hy.1.1.2 (hpos y hy.1) hy.2
      have cl : ContinuousOn (fun y : ℝ × ℝ × ℝ => y.2.2 / max y.2.2 y.1)
          ({y | (0 ≤ y.1 ∧ y.1 ≤ 1) ∧ (0 ≤ y.2.1 ∧ y.2.1 ≤ 2) ∧ (0 ≤ y.2.2 ∧ y.2.2 ≤ 1) ∧
            (y.1 = 0 → y.2.1 < 1 ∧ 0 < y.2.2)} ∩ {y | y.2.2 ≤ y.2.1 * max y.2.2 y.1}) :=
        c3.continuousOn.div (c3.max c1).continuousOn fun y hy => (hpos y hy.1).ne'
      refine (continuousOn_const.add ((c2.continuousOn.sub cl).div (continuousOn_const.sub cl) ?_)).prodMk
        c3.continuousOn
      intro y hy
      have := (hlam hy.1.2.2.1.1 (hpos y hy.1)).2
      exact (by linarith : (0 : ℝ) < 2 - y.2.2 / max y.2.2 y.1).ne'
  · intro x s x0 x2 s0 s1 hd
    rcases le_total 1 x with h | h
    · have hδ' : 0 < δ := hδ.lt_of_ne fun h' => absurd (hd h'.symm) (not_lt.2 h)
      have hm : 0 < max s δ := lt_max_of_lt_right hδ'
      obtain ⟨a, b, c⟩ := m₃ (δ := δ) s0 hm h x2
      obtain ⟨l0, l1⟩ := hlam (δ := δ) s0 hm
      rw [hF₃ h]
      refine ⟨a, ⟨s0, s1⟩, fun h' => absurd h' hδ'.ne', (hG₃ hδ s0 s1 hδ1 hm b).trans c, ?_, ?_⟩
      · change s / max s δ + (x - 1) * (2 - s / max s δ) = 0 ↔ _
        have p : 0 ≤ (x - 1) * (2 - s / max s δ) := mul_nonneg (by linarith) (by linarith)
        constructor
        · intro e
          have e1 : s / max s δ = 0 := by linarith
          have e2 : s = 0 := (div_eq_zero_iff.1 e1).resolve_right hm.ne'
          rw [e1] at e
          exact .inr ⟨e2, by linarith⟩
        · rintro (e | ⟨e, e'⟩)
          · linarith
          · rw [e, zero_div, le_antisymm e' h]; ring
      · exact ⟨fun e => ⟨e, h⟩, fun e => e.1⟩
    · rcases le_total s x with h' | h'
      · have hm : 0 < max (s + 1 - x) δ := pm hδ fun e => by linarith [hd e]
        obtain ⟨X, S, e, ⟨X0, X1⟩, a, b, c, d, f, g⟩ := m₁ hδ hδ1 s0 h h' hm
        rw [hF₁ h h', e]
        dsimp only
        refine ⟨⟨X0, by linarith⟩, ⟨by linarith, by linarith⟩, fun e => ⟨f e (hd e), by linarith [hd e]⟩,
          (hG₁ a b).trans g, ?_, ?_⟩
        · rw [c]
          exact ⟨fun e => .inr ⟨e, h⟩, fun e => e.elim (fun e => by linarith) fun e => e.1⟩
        · rw [d]
          exact ⟨fun e => ⟨by linarith, by linarith⟩, fun e => by rw [e.1, le_antisymm h e.2]; ring⟩
      · rw [hF₂ hδ1 h s1 h']
        change (0 ≤ x ∧ x ≤ 2) ∧ (0 ≤ (1 + s) / 2 ∧ (1 + s) / 2 ≤ 1) ∧ (δ = 0 → x < 1 ∧ 0 < (1 + s) / 2) ∧
          G (δ, x, (1 + s) / 2) = (x, s) ∧ _ ∧ ((1 + s) / 2 = 0 ↔ _)
        refine ⟨⟨x0, x2⟩, ⟨by linarith, by linarith⟩, fun e => ⟨hd e, by linarith⟩, ?_, ?_, ?_⟩
        · rw [hG₂ hδ1 x0 h (by linarith)]
          exact Prod.ext rfl (by change 2 * ((1 + s) / 2) - 1 = s; ring)
        · exact ⟨.inl, fun e => e.elim id fun e => by change x = 0; linarith⟩
        · exact ⟨fun e => by linarith, fun e => by linarith⟩
  · intro x s x0 x2 s0 s1 hd
    have hm : 0 < max s δ := pm hδ fun h => (hd h).2
    rcases le_total s (x * max s δ) with h | h
    · obtain ⟨a, b⟩ := n₃ s0 hm h x2
      rw [hG₃ hδ s0 s1 hδ1 hm h]
      refine ⟨⟨by linarith, a.2⟩, ⟨s0, s1⟩, fun e => ?_, (hF₃ a.1).trans b⟩
      obtain ⟨h1, h2⟩ := hd e
      rw [e, max_eq_left s0] at h
      nlinarith
    · rcases le_total (2 * s) (1 + x) with h' | h'
      · have x1 : x ≤ 1 := by
          have : x * max s δ ≤ 1 * max s δ := h.trans (by rw [one_mul]; exact le_max_left _ _)
          exact le_of_mul_le_mul_right this hm
        obtain ⟨X, S, e, ⟨a, b, c⟩, d, f⟩ := n₁ hδ hδ1 x0 x1 s0 h h' fun h => (hd h).2
        rw [hG₁ h h', e]
        exact ⟨⟨by change 0 ≤ X; linarith, by change X ≤ 2; linarith⟩, ⟨a, by change S ≤ 1; linarith⟩,
          fun e => d e (hd e).1, (hF₁ c b).trans f⟩
      · have x1 : x ≤ 1 := by linarith
        rw [hG₂ hδ1 x0 x1 h']
        refine ⟨⟨x0, x2⟩, ⟨by change 0 ≤ 2 * s - 1; linarith, by change 2 * s - 1 ≤ 1; linarith⟩,
          fun e => (hd e).1, ?_⟩
        change F (δ, x, 2 * s - 1) = _
        have hx : x ≤ 2 * s - 1 := by linarith
        rw [hF₂ hδ1 x1 (by linarith) hx]
        exact Prod.ext rfl (by change (1 + (2 * s - 1)) / 2 = s; ring)
  · intro x x0 x2
    rcases le_total x 1 with h | h
    · rw [hF₂ hδ1 h le_rfl h]
      exact Prod.ext rfl (by change (1 + 1 : ℝ) / 2 = 1; norm_num)
    · rw [hF₃ h]
      change (1 / max 1 δ + (x - 1) * (2 - 1 / max 1 δ), (1 : ℝ)) = _
      rw [max_eq_left hδ1, div_one]
      exact Prod.ext (by dsimp only; ring) rfl
  · intro s _ _
    rw [hF₃ one_le_two]
    exact Prod.ext (by change s / max s δ + (2 - 1) * (2 - s / max s δ) = 2; ring) rfl
  · intro x h h'
    rw [hF₃ h]
    change (0 / max 0 δ + (x - 1) * (2 - 0 / max 0 δ), (0 : ℝ)) = _
    rw [zero_div, zero_add, sub_zero]
    exact Prod.ext (by dsimp only; ring) rfl

end QOU.Core.SimplexGluing
