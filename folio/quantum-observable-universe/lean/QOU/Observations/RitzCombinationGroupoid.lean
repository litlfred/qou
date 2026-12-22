import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Tactic.Abel
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Algebra.Group.Hom.Defs

/-!
# QOU.Observations.RitzCombinationGroupoid — the Ritz combination rule as functoriality

Research file (owner card 2026-12-13, hydrogen-isotope thread, PR #14119).

**Setting.** A group `G` (for hydrogen: braid words) acts on a set `S` of states,
transitively. A *transition word* from state `n` to state `m` is any `g : G` with
`g • n = m`. A scalar `χ : G →* Multiplicative A`, valued in an additive group `A`,
assigns each word its *line* `toAdd (χ g)`. In the corpus the scalar is the eigenvalue
`q^{2c}` of the central full twist, whose integer exponent `c` is the content sum
(`QOU.Observations.RydbergContentLadder.murphyProd_twoRow_pauli`); this file is
generic and does not depend on that.

**What this file proves (sorry-free, no empirical input).**

1. `wellDefined_iff`: the line of a transition depends only on its two end states
   (not on the braid word chosen) **iff** `χ` is trivial on every stabiliser. This is
   the only non-formal content of the Ritz rule: the words between two states differ
   by stabiliser elements, and those must act by `1`.
2. `ritz`: given that, `line n k + line k m = line n m` (the Ritz combination
   principle), because `χ` is a homomorphism and transitions compose.
3. `line_eq_term_sub`: every line is a difference of *term values*,
   `line n m = T m - T n` with `T := line o` for any base state `o`.
4. `coboundary_of_cocycle`: conversely, any function on pairs obeying the
   combination rule is a difference of term values. So "lines obey Ritz" and
   "states carry energies" are the same statement.
5. `not_wellDefined_example`: the stabiliser hypothesis is not vacuous: a scalar
   nontrivial on a stabiliser gives two words between the same states with
   different lines.

**What this file does not prove.** Which term values `T` occur. That is the integer
square of `RydbergContentLadder`, conditional on the Pauli relation. Nor that the
hydrogen transition scalar is trivial on stabilisers; that is the hypothesis of (1)–(2).
-/

namespace QOU.Observations.RitzCombinationGroupoid

variable {G S A : Type*} [Group G] [MulAction G S] [AddCommGroup A]

/-- The line of a braid word: the additive value of its scalar. -/
def lineOf (χ : G →* Multiplicative A) (g : G) : A := Multiplicative.toAdd (χ g)

theorem lineOf_mul (χ : G →* Multiplicative A) (g h : G) :
    lineOf χ (g * h) = lineOf χ g + lineOf χ h := by
  simp [lineOf, map_mul, toAdd_mul]

/-- Lines are well defined on pairs of states: any two words with the same end states
carry the same scalar. -/
def WellDefined (χ : G →* Multiplicative A) : Prop :=
  ∀ (n m : S) (g g' : G), g • n = m → g' • n = m → χ g = χ g'

/-- Well-definedness is exactly triviality of `χ` on stabilisers. -/
theorem wellDefined_iff (χ : G →* Multiplicative A) :
    WellDefined (S := S) χ ↔ ∀ (n : S) (g : G), g • n = n → χ g = 1 := by
  constructor
  · intro h n g hg
    have := h n n g 1 hg (one_smul G n)
    simpa using this
  · intro h n m g g' hg hg'
    have hs : (g⁻¹ * g') • n = n := by
      rw [mul_smul, hg', ← hg, inv_smul_smul]
    have h1 := h n _ hs
    rw [map_mul, map_inv] at h1
    exact (inv_mul_eq_one.mp h1)

variable [MulAction.IsPretransitive G S]

/-- The line between two states, through a chosen transition word. -/
noncomputable def line (χ : G →* Multiplicative A) (n m : S) : A :=
  lineOf χ (MulAction.exists_smul_eq G n m).choose

theorem line_eq_lineOf (χ : G →* Multiplicative A) (hW : WellDefined (S := S) χ)
    {n m : S} {g : G} (hg : g • n = m) : line χ n m = lineOf χ g := by
  unfold line lineOf
  rw [hW n m _ g (MulAction.exists_smul_eq G n m).choose_spec hg]

/-- **Ritz combination principle.** -/
theorem ritz (χ : G →* Multiplicative A) (hW : WellDefined (S := S) χ) (n k m : S) :
    line χ n k + line χ k m = line χ n m := by
  obtain ⟨g₁, h₁⟩ := MulAction.exists_smul_eq G n k
  obtain ⟨g₂, h₂⟩ := MulAction.exists_smul_eq G k m
  have h₃ : (g₂ * g₁) • n = m := by rw [mul_smul, h₁, h₂]
  rw [line_eq_lineOf χ hW h₁, line_eq_lineOf χ hW h₂, line_eq_lineOf χ hW h₃,
    lineOf_mul, add_comm]

theorem line_self (χ : G →* Multiplicative A) (hW : WellDefined (S := S) χ) (n : S) :
    line χ n n = 0 := by
  have := ritz χ hW n n n
  have h2 : line χ n n + line χ n n = line χ n n + 0 := by rw [this, add_zero]
  exact add_left_cancel h2

/-- Every line is a difference of term values `T := line o`. -/
theorem line_eq_term_sub (χ : G →* Multiplicative A) (hW : WellDefined (S := S) χ)
    (o n m : S) : line χ n m = line χ o m - line χ o n := by
  rw [← ritz χ hW o n m]; abel

end QOU.Observations.RitzCombinationGroupoid

namespace QOU.Observations.RitzCombinationGroupoid

/-- **Ritz ⇒ term values.** A function on pairs obeying the combination rule is a
difference of term values. -/
theorem coboundary_of_cocycle {S A : Type*} [AddCommGroup A] (ν : S → S → A)
    (hν : ∀ n k m, ν n k + ν k m = ν n m) (o n m : S) : ν n m = ν o m - ν o n := by
  rw [← hν o n m]; abel

/-- `ℤ` (multiplicatively) acting trivially on a point. -/
def trivialAct : MulAction (Multiplicative ℤ) Unit where
  smul _ u := u
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

/-- The stabiliser hypothesis is not vacuous: for the trivial action of `ℤ` on a point and the
identity scalar, two words from the point to itself carry different lines. -/
theorem not_wellDefined_example :
    ¬ @WellDefined (Multiplicative ℤ) Unit ℤ _ trivialAct _ (MonoidHom.id _) := by
  intro h
  have := h () () 1 (Multiplicative.ofAdd 1) rfl rfl
  exact absurd (congrArg Multiplicative.toAdd this) (by decide)

end QOU.Observations.RitzCombinationGroupoid
