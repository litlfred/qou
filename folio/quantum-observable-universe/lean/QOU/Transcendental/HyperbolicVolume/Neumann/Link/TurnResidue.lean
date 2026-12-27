import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue.TorusFormNeg

/-!
# The residue along the axis

Archimedean step: T3 pathResidue_congr
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The residue does not depend on the signs.** -/
theorem pathResidue_congr {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) {E E' G G' : ℝ → SL2C} {x : ℝ} (hE : ∀ i j, ContinuousAt (fun x => E x i j) x)
    (hE' : ∀ i j, ContinuousAt (fun x => E' x i j) x) (h : ∀ᶠ y in 𝓝 x, SameFrame (E y) (E' y)) (hG : ∀ i j, ContinuousAt (fun x => G x i j) x)
    (hG' : ∀ i j, ContinuousAt (fun x => G' x i j) x) (h' : ∀ᶠ y in 𝓝 x, SameFrame (G y) (G' y)) :
    pathResidue ψ E G x = pathResidue ψ E' G' x := by
  have key : ∀ {c c' : ℝ → SL2C}, (∀ i j, ContinuousAt (fun x => c x i j) x) → (∀ i j, ContinuousAt (fun x => c' x i j) x) →
      (∀ᶠ y in 𝓝 x, SameFrame (c y) (c' y)) → (c x = c' x ∧ pathDeriv c x = pathDeriv c' x) ∨
        (c x = -c' x ∧ pathDeriv c x = fun i j => -pathDeriv c' x i j) := fun {c c'} h1 h2 h3 => by
    have hd : ∀ {d : ℝ → SL2C}, (∀ᶠ y in 𝓝 x, c y = d y) → pathDeriv c x = pathDeriv d x := fun hd => by
      funext i j
      exact Filter.EventuallyEq.deriv_eq (hd.mono fun y hy => congrArg (fun g : SL2C => g i j) hy)
    rcases eventually_eq_or_neg h1 h2 h3 with h4 | h4
    · exact Or.inl ⟨h4.self_of_nhds, hd h4⟩
    · exact Or.inr ⟨h4.self_of_nhds, (hd h4).trans (pathDeriv_neg c' x)⟩
  have hn : ∀ (g : SL2C) i j, (-g) i j = -(g i j) := fun g i j => by simp
  have e1 : formH (E x) (pathDeriv E x) = formH (E' x) (pathDeriv E' x) := by
    rcases key hE hE' h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2]
    exact formH_neg _ _
  rcases key hG hG' h' with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [pathResidue, pathResidue, e1, h1, h2]
  · rw [pathResidue, pathResidue, e1, h1, h2, formH_neg]
    simp only [hn, torusForm_neg hodd]

end QOU.HyperbolicVolume.Neumann
