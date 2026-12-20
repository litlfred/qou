import QOU.PreTranscription.T2TLCategoryAlgebra
import QOU.PreTranscription.T2TLRigid

/-!
# Fibre-rank recurrence over the Temperley–Lieb category algebra (Conditional, no instance)

Ports the trace step and rank lemmas of `T2TLRigid` onto `TLRigidCat`
(`T2TLCategoryAlgebra`), where cup and cap run between different objects.

`trace_pieriCat` gives `τ(m (n+2)) = τ(a (n+1)) − τ(m n)`.  If tensoring with the
generator multiplies the trace by `d` (`τ (a n) = d · τ (m n)`: the trace of `P_n ⊗ 1` is
`d` times that of `P_n`), then `r n = τ (m n)` satisfies `r (n+2) + r n = d · r (n+1)`.
With `r 0 = 1` and `r 1 = d` this is `FusionRank d r`, and for `d = 2` the ranks are
`n + 1` (`fusionRank_two`).

Hypotheses, not proved: everything in `TLRigidCat`, plus the three trace normalisations
below.  There is no instance of `TLRigidCat`.  No measured value enters.  Tier T2.
-/

namespace QOU.PreTranscription

section Rank

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]
variable {u m a x y : ℕ → A} {c : ℕ → K}

/-- Rank recurrence from the Pieri link over the category algebra. -/
theorem fusionRank_of_pieriCat [PieriLinkCat u m a x y c] (τ : A →+ ℤ)
    (hτ : ∀ s t, τ (s * t) = τ (t * s)) (d : ℤ)
    (hmul : ∀ n, τ (a n) = d * τ (m n))
    (h0 : τ (m 0) = 1) (h1 : τ (m 1) = d) :
    FusionRank d (fun n => τ (m n)) := by
  refine ⟨h0, h1, fun n => ?_⟩
  have h := trace_pieriCat (u := u) (m := m) (a := a) (x := x) (y := y) (c := c) τ hτ n
  have := hmul (n + 1)
  show τ (m (n + 2)) + τ (m n) = d * τ (m (n + 1))
  linarith

/-- Rank two: the fibre ranks are `n + 1`. -/
theorem rank_two_of_pieriCat [PieriLinkCat u m a x y c] (τ : A →+ ℤ)
    (hτ : ∀ s t, τ (s * t) = τ (t * s))
    (hmul : ∀ n, τ (a n) = 2 * τ (m n))
    (h0 : τ (m 0) = 1) (h1 : τ (m 1) = 2) :
    ∀ n, τ (m n) = n + 1 :=
  fusionRank_two (r := fun n => τ (m n))
    (fusionRank_of_pieriCat (u := u) (m := m) (a := a) (x := x) (y := y) (c := c) τ hτ 2 hmul h0 h1)

end Rank
end QOU.PreTranscription
#print axioms QOU.PreTranscription.rank_two_of_pieriCat
