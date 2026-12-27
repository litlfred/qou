import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.ChartSignCongr

/-!
# Crossings of a disc with joined and reversed curves: `CrossesAt.cat`

One step towards `CrossesAt.rev`; see `JoinCrossings.lean`.

Archimedean step: T1 CrossesAt.cat
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M E3} {G : ℂ → M} {a a' : ℝ}
  {η η' : ℝ → E3} {X X' : Finset (ℂ × ℝ)}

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

end

end MathlibExt.KhesinClosed
