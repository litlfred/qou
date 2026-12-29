import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings.Det3Neg

/-!
# Crossings of a disc with joined and reversed curves

If two curves in the chart cross the disc `G` transversally, so does the curve that runs through
one after the other (`CrossesAt.cat`), and so does the reversed curve (`CrossesAt.rev`). The number
of crossings, with signs, is additive, and changes sign under reversal.

Archimedean step: T1 CrossesAt.rev of a curve that is joined from two curves
-/

set_option autoImplicit false
open Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M E3} {G : ℂ → M} {a a' : ℝ}
  {η η' : ℝ → E3} {X X' : Finset (ℂ × ℝ)}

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
