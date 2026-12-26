import QOU.Transcendental.MathlibExt.KhesinClosed.DiscCrossings

/-!
# Crossings of a disc with joined and reversed curves

If two curves in the chart cross the disc `G` transversally, so does the curve that runs through
one after the other (`CrossesAt.cat`), and so does the reversed curve (`CrossesAt.rev`). The number
of crossings, with signs, is additive, and changes sign under reversal.

Archimedean step: T1 derivative of a curve that is joined from two curves
-/

set_option autoImplicit false

open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma differentiableAt_shift {f : ℝ → E3} {a t : ℝ} (h : DifferentiableAt ℝ f (t - a)) :
    DifferentiableAt ℝ (fun s => f (s - a)) t :=
  DifferentiableAt.comp t h (differentiableAt_id.sub_const a)

/-! ### Joined and reversed curves -/

/-- First `η` on `[0, a]`, then `η'`. -/
noncomputable def cat {Y : Type*} (a : ℝ) (η η' : ℝ → Y) (t : ℝ) : Y :=
  if t < a then η t else η' (t - a)

/-- The reversed curve. -/
def rev {Y : Type*} (a : ℝ) (η : ℝ → Y) (t : ℝ) : Y := η (a - t)

section

variable {Y : Type*} {a a' : ℝ} {η η' : ℝ → Y}

lemma cat_of_lt {t : ℝ} (h : t < a) : cat a η η' t = η t := if_pos h

lemma cat_of_ge {t : ℝ} (h : a ≤ t) : cat a η η' t = η' (t - a) := if_neg (not_lt.2 h)

lemma cat_of_le (he : η a = η' 0) {t : ℝ} (h : t ≤ a) : cat a η η' t = η t := by
  rcases h.lt_or_eq with h | rfl
  · exact cat_of_lt h
  · rw [cat_of_ge le_rfl, sub_self, he]

lemma cat_eventuallyEq_left {t : ℝ} (h : t < a) : cat a η η' =ᶠ[𝓝 t] η := by
  filter_upwards [gt_mem_nhds h] with s hs using cat_of_lt hs

lemma cat_eventuallyEq_right {t : ℝ} (h : a < t) :
    cat a η η' =ᶠ[𝓝 t] fun s => η' (s - a) := by
  filter_upwards [lt_mem_nhds h] with s hs using cat_of_ge hs.le

lemma continuousOn_cat [TopologicalSpace Y] (ha : 0 ≤ a) (ha' : 0 ≤ a')
    (h : ContinuousOn η (Icc 0 a)) (h' : ContinuousOn η' (Icc 0 a')) (he : η a = η' 0) :
    ContinuousOn (cat a η η') (Icc 0 (a + a')) := by
  have e : Icc 0 (a + a') = Icc 0 a ∪ Icc a (a + a') :=
    (Icc_union_Icc_eq_Icc ha (by linarith)).symm
  rw [e]
  refine ContinuousOn.union_of_isClosed ?_ ?_ isClosed_Icc isClosed_Icc
  · exact h.congr fun t ht => cat_of_le he ht.2
  · refine (h'.comp (f := fun t => t - a) (by fun_prop) fun t ht =>
      ⟨by linarith [ht.1], by linarith [ht.2]⟩).congr fun t ht => cat_of_ge ht.1

lemma continuousOn_rev [TopologicalSpace Y] (h : ContinuousOn η (Icc 0 a)) :
    ContinuousOn (rev a η) (Icc 0 a) :=
  h.comp (f := fun t => a - t) (by fun_prop) fun t ht => ⟨by linarith [ht.2], by linarith [ht.1]⟩

end

section

variable {a a' : ℝ} {η η' : ℝ → E3}

lemma deriv_shift (f : ℝ → E3) (a t : ℝ) : deriv (fun s => f (s - a)) t = deriv f (t - a) :=
  deriv_comp_sub_const f a t

lemma Reg.cat (ha : 0 ≤ a) (ha' : 0 ≤ a') (h : Reg a η) (h' : Reg a' η') (he : η a = η' 0) :
    Reg (a + a') (cat a η η') := by
  obtain ⟨h1, C, hC, B, hB⟩ := h
  obtain ⟨h2, C', hC', B', hB'⟩ := h'
  refine ⟨continuousOn_cat ha ha' h1 h2 he, insert a (C ∪ (fun t => t + a) '' C'),
    (hC.union (hC'.image _)).insert a, max B B', fun t ht => ?_⟩
  obtain ⟨ht1, ht2⟩ := ht
  rw [mem_insert_iff, mem_union, not_or, not_or] at ht2
  rcases lt_or_gt_of_ne ht2.1 with h3 | h3
  · have h4 := cat_eventuallyEq_left (η := η) (η' := η') h3
    obtain ⟨h5, h6⟩ := hB t ⟨⟨ht1.1, h3⟩, ht2.2.1⟩
    exact ⟨h4.differentiableAt_iff.2 h5, by rw [h4.deriv_eq]; exact h6.trans (le_max_left _ _)⟩
  · have h4 := cat_eventuallyEq_right (η := η) (η' := η') h3
    obtain ⟨h5, h6⟩ := hB' (t - a) ⟨⟨by linarith, by linarith [ht1.2]⟩, fun h =>
      ht2.2.2 ⟨t - a, h, sub_add_cancel t a⟩⟩
    have h7 : DifferentiableAt ℝ (fun s => η' (s - a)) t :=
      differentiableAt_shift h5
    exact ⟨h4.differentiableAt_iff.2 h7, by
      rw [h4.deriv_eq, deriv_shift]; exact h6.trans (le_max_right _ _)⟩

lemma hasDerivAt_rev {t : ℝ} (h : DifferentiableAt ℝ η (a - t)) :
    HasDerivAt (rev a η) (-deriv η (a - t)) t := by
  have h1 : HasDerivAt (fun s => a - s) (-1 : ℝ) t := by simpa using (hasDerivAt_id t).const_sub a
  have h2 := h.hasDerivAt.scomp t h1
  simpa [Function.comp_def] using h2

lemma Reg.rev (h : Reg a η) : Reg a (rev a η) := by
  obtain ⟨h1, C, hC, B, hB⟩ := h
  refine ⟨continuousOn_rev h1, (fun t => a - t) '' C, hC.image _, B, fun t ht => ?_⟩
  obtain ⟨h2, h3⟩ := hB (a - t) ⟨⟨by linarith [ht.1.2], by linarith [ht.1.1]⟩, fun h =>
    ht.2 ⟨a - t, h, sub_sub_cancel a t⟩⟩
  have h4 := hasDerivAt_rev h2
  exact ⟨h4.differentiableAt, by rw [h4.deriv, norm_neg]; exact h3⟩

end

/-! ### Crossings -/

section

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M E3} {G : ℂ → M} {a a' : ℝ}
  {η η' : ℝ → E3} {X X' : Finset (ℂ × ℝ)}

/-- The number of the crossings `X`, with signs. -/
noncomputable def crossSum (k : OpenPartialHomeomorph M E3) (G : ℂ → M) (η : ℝ → E3)
    (X : Finset (ℂ × ℝ)) : ℤ := ∑ p ∈ X, (chartSign k G η p.1 p.2 : ℤ)

lemma chartSign_congr {ζ : ℝ → E3} {t : ℝ} (h : deriv ζ t = deriv η t) (w : ℂ) :
    chartSign k G ζ w t = chartSign k G η w t := by rw [chartSign, h, chartSign]

/-- Crossings of joined curves. -/
theorem CrossesAt.cat (ha : 0 ≤ a) (ha' : 0 ≤ a') (h : CrossesAt k G a η X)
    (h' : CrossesAt k G a' η' X') :
    ∃ Y, CrossesAt k G (a + a') (cat a η η') Y ∧
      crossSum k G (cat a η η') Y = crossSum k G η X + crossSum k G η' X' := by
  let f : ℂ × ℝ → ℂ × ℝ := fun p => (p.1, p.2 + a)
  have hf : Function.Injective f := fun p q h => by
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    exact Prod.ext h1 (add_right_cancel h2)
  have hl : ∀ p ∈ X, p.2 < a := fun p hp => (h.inner p hp).2.2
  have hdl : ∀ p ∈ X, DifferentiableAt ℝ (KhesinClosed.cat a η η') p.2 ∧
      chartSign k G (KhesinClosed.cat a η η') p.1 p.2 = chartSign k G η p.1 p.2 := fun p hp =>
    ⟨(cat_eventuallyEq_left (hl p hp)).differentiableAt_iff.2 (h.diff p hp),
      chartSign_congr (cat_eventuallyEq_left (hl p hp)).deriv_eq _⟩
  have hdr : ∀ p ∈ X', DifferentiableAt ℝ (KhesinClosed.cat a η η') (p.2 + a) ∧
      chartSign k G (KhesinClosed.cat a η η') p.1 (p.2 + a) = chartSign k G η' p.1 p.2 :=
    fun p hp => by
      have h1 : a < p.2 + a := by linarith [(h'.inner p hp).2.1]
      have h2 := cat_eventuallyEq_right (η := η) (η' := η') h1
      refine ⟨h2.differentiableAt_iff.2 ?_, ?_⟩
      · refine differentiableAt_shift ?_
        rw [add_sub_cancel_right]; exact h'.diff p hp
      · rw [chartSign, h2.deriv_eq, deriv_shift, add_sub_cancel_right, chartSign]
  have hdisj : Disjoint X (X'.image f) := by
    refine Finset.disjoint_left.2 fun p hp hp' => ?_
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp'
    have h1 : q.2 + a < a := hl _ hp
    linarith [(h'.inner q hq).2.1]
  refine ⟨X ∪ X'.image f, ⟨fun w hw t ht => ?_, fun p hp => ?_, fun p hp => ?_, fun p hp => ?_⟩, ?_⟩
  · have h0 : (w, t) ∈ X'.image f ↔ (w, t - a) ∈ X' := by
      rw [Finset.mem_image]
      constructor
      · rintro ⟨q, hq, h1⟩
        have h2 : q.1 = w := congrArg Prod.fst h1
        have h3 : q.2 + a = t := congrArg Prod.snd h1
        rwa [← h2, ← h3, add_sub_cancel_right]
      · exact fun h1 => ⟨_, h1, Prod.ext rfl (sub_add_cancel t a)⟩
    rw [Finset.mem_union, h0]
    rcases lt_or_ge t a with h1 | h1
    · rw [cat_of_lt h1, h.mem w hw t ⟨ht.1, h1.le⟩]
      refine ⟨Or.inl, fun h2 => h2.resolve_right fun h3 => ?_⟩
      have := (h'.inner _ h3).2.1
      change 0 < t - a at this
      linarith
    · rw [cat_of_ge h1, h'.mem w hw (t - a) ⟨by linarith, by linarith [ht.2]⟩]
      refine ⟨Or.inr, fun h2 => h2.resolve_left fun h3 => ?_⟩
      have h4 : t < a := hl _ h3
      linarith
  · rcases Finset.mem_union.1 hp with hp | hp
    · exact ⟨(h.inner p hp).1, (h.inner p hp).2.1, by linarith [hl p hp]⟩
    · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
      obtain ⟨h1, h2, h3⟩ := h'.inner q hq
      refine ⟨h1, ?_, ?_⟩
      · change 0 < q.2 + a; linarith
      · change q.2 + a < a + a'; linarith
  · rcases Finset.mem_union.1 hp with hp | hp
    · exact (hdl p hp).1
    · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
      exact (hdr q hq).1
  · rcases Finset.mem_union.1 hp with hp | hp
    · rw [(hdl p hp).2]; exact h.sign p hp
    · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
      rw [(hdr q hq).2]; exact h'.sign q hq
  · rw [crossSum, Finset.sum_union hdisj, Finset.sum_image fun p _ q _ h => hf h]
    refine congrArg₂ _ (Finset.sum_congr rfl fun p hp => ?_) (Finset.sum_congr rfl fun p hp => ?_)
    · rw [(hdl p hp).2]
    · rw [(hdr p hp).2]

lemma det3_neg (p q v : E3) : det3 p q (-v) = -det3 p q v := by
  simp only [det3_expand, Pi.neg_apply]; ring

/-- Crossings of the reversed curve. -/
theorem CrossesAt.rev (h : CrossesAt k G a η X) :
    ∃ Y, CrossesAt k G a (rev a η) Y ∧ crossSum k G (rev a η) Y = -crossSum k G η X := by
  let f : ℂ × ℝ → ℂ × ℝ := fun p => (p.1, a - p.2)
  have hf : Function.Injective f := fun p q h => by
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    exact Prod.ext h1 (sub_right_injective h2)
  have hd : ∀ p ∈ X, DifferentiableAt ℝ (KhesinClosed.rev a η) (a - p.2) ∧
      chartSign k G (KhesinClosed.rev a η) p.1 (a - p.2) = -chartSign k G η p.1 p.2 :=
    fun p hp => by
      have h1 := hasDerivAt_rev (a := a) (η := η) (t := a - p.2)
        (by rw [sub_sub_cancel]; exact h.diff p hp)
      rw [sub_sub_cancel] at h1
      exact ⟨h1.differentiableAt, by rw [chartSign, h1.deriv, det3_neg, Left.sign_neg, chartSign]⟩
  refine ⟨X.image f, ⟨fun w hw t ht => ?_, fun p hp => ?_, fun p hp => ?_, fun p hp => ?_⟩, ?_⟩
  · have h0 : (w, t) ∈ X.image f ↔ (w, a - t) ∈ X := by
      rw [Finset.mem_image]
      constructor
      · rintro ⟨q, hq, h1⟩
        have h2 : q.1 = w := congrArg Prod.fst h1
        have h3 : a - q.2 = t := congrArg Prod.snd h1
        rwa [← h2, ← h3, sub_sub_cancel]
      · exact fun h1 => ⟨_, h1, Prod.ext rfl (sub_sub_cancel a t)⟩
    rw [h0]
    exact h.mem w hw (a - t) ⟨by linarith [ht.2], by linarith [ht.1]⟩
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
    obtain ⟨h1, h2, h3⟩ := h.inner q hq
    refine ⟨h1, ?_, ?_⟩
    · change 0 < a - q.2; linarith
    · change a - q.2 < a; linarith
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
    exact (hd q hq).1
  · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hp
    rw [(hd q hq).2]
    have := h.sign q hq
    revert this
    generalize chartSign k G η q.1 q.2 = σ
    cases σ <;> decide
  · rw [crossSum, Finset.sum_image fun p _ q _ h => hf h, crossSum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun p hp => ?_
    rw [(hd p hp).2]
    generalize chartSign k G η p.1 p.2 = σ
    cases σ <;> rfl

end

end MathlibExt.KhesinClosed
