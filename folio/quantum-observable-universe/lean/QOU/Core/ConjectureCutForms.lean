import QOU.Core.LawvereCut
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Algebra.MvPolynomial.Basic

/-!
# QOU.Core.ConjectureCutForms — the vocabulary for conjectures stated on cuts

Owner, 2026-12-04 (Carl, 20:37Z, tiny-Transcendental layout): "conjectures are
restated on cuts too". Bean `qou-tnz2`.

This file gives the **shapes** a transcendental conjecture takes when every
quantity in it is a located cut over `ℚ`. It states no conjecture and adopts
none: the restatements themselves need the owner's own tap. Every notion is a
statement about rational probes only, so it lives in Core with no `ℝ`.

* `Cut.IsIrrational c`: the cut contains no rational. (Irrationality of a
  period, e.g. `Vol(4₁)`.)
* `PolyApart P c`: the polynomial `P` over `ℚ` is bounded away from `0` on some
  box of accepted probes of the tuple `c`. This is the constructive
  (apartness) reading of "`P(c) ≠ 0`": it is witnessed at a finite stage.
* `AlgIndepCuts c`: every nonzero `P` is apart at `c`. (Grothendieck /
  Kontsevich–Zagier period statements.) `LinIndepCuts c`: the same for nonzero
  integer linear forms. (Calegari–Dimitrov–Tang type statements.)
* `IsAlgebraicCut c`: some nonzero polynomial fails to be apart at `c`.
  (Rohrlich–Lang shape.)
* `CutsConverge k v` and `CutsConvergeRate k v r`: a sequence of cuts
  approaches a cut, without or with an explicit rate over `ℚ`. (Volume
  conjecture family. A known rate makes it a theorem; with no known rate it is
  a plain `Prop`, never a `[Coev]` instance.)
* RH needs no cut at all: its arithmetic form is
  `MertensConvolution.MertensSqrtBound` (on main, #11394), and
  `QOU.Core.MertensEpsForm` (separate PR on main) shows it is the same as the
  `ε = p/q` form.

The matching realisation theorems (each form is equivalent to the usual
statement about the real point) are in
`QOU/Transcendental/Realisation/ConjectureCutRealisation.lean`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ConjectureCutForms

open QOU.Core.LawvereCut

/-! ## Irrationality -/

/-- A cut over `ℚ` is irrational when it contains no rational. -/
def IsIrrationalCut (c : Cut ℚ) : Prop := ∀ q : ℚ, ¬ c.Contains q

/-- **Irrationality is witnessed by one probe.** If the cut is located, it
fails to contain `q` exactly when some accepted probe is strictly on the far
side of `q`. -/
theorem not_contains_iff (c : Cut ℚ) (q : ℚ) :
    ¬ c.Contains q ↔ (∃ a, c.lower a ∧ q < a) ∨ (∃ b, c.upper b ∧ b < q) := by
  unfold Cut.Contains
  constructor
  · intro h
    by_cases h1 : ∀ a, c.lower a → a ≤ q
    · right
      have h2 : ¬ ∀ b, c.upper b → q ≤ b := fun h2 => h ⟨h1, h2⟩
      push_neg at h2
      exact h2
    · left
      push_neg at h1
      exact h1
  · rintro (⟨a, ha, hqa⟩ | ⟨b, hb, hbq⟩) ⟨h1, h2⟩
    · exact absurd (h1 a ha) (not_le.mpr hqa)
    · exact absurd (h2 b hb) (not_le.mpr hbq)

/-! ## Apartness of polynomials, algebraic and linear independence -/

/-- A box of accepted probes for a tuple of cuts. -/
def ProbeBox {n : ℕ} (c : Fin n → Cut ℚ) (a b : Fin n → ℚ) : Prop :=
  ∀ i, (c i).lower (a i) ∧ (c i).upper (b i)

/-- **Apartness.** `P` is bounded away from `0`, by a rational `δ > 0`, at every
rational point of some probe box of `c`. -/
def PolyApart {n : ℕ} (P : MvPolynomial (Fin n) ℚ) (c : Fin n → Cut ℚ) : Prop :=
  ∃ δ : ℚ, 0 < δ ∧ ∃ a b : Fin n → ℚ, ProbeBox c a b ∧
    ∀ y : Fin n → ℚ, (∀ i, a i ≤ y i ∧ y i ≤ b i) → δ ≤ |MvPolynomial.eval y P|

/-- **Algebraic independence on cuts.** Every nonzero polynomial over `ℚ` is
apart from zero at the tuple. -/
def AlgIndepCuts {n : ℕ} (c : Fin n → Cut ℚ) : Prop :=
  ∀ P : MvPolynomial (Fin n) ℚ, P ≠ 0 → PolyApart P c

/-- The integer linear form `∑ vᵢ Xᵢ`. -/
noncomputable def linForm {n : ℕ} (v : Fin n → ℤ) : MvPolynomial (Fin n) ℚ :=
  ∑ i, (v i : ℚ) • MvPolynomial.X i

/-- **Linear independence on cuts.** Every nonzero integer linear form is apart
from zero at the tuple. -/
def LinIndepCuts {n : ℕ} (c : Fin n → Cut ℚ) : Prop :=
  ∀ v : Fin n → ℤ, v ≠ 0 → PolyApart (linForm v) c

/-- Algebraic independence on cuts implies linear independence on cuts
(a nonzero integer vector gives a nonzero linear form). -/
theorem AlgIndepCuts.linIndep {n : ℕ} {c : Fin n → Cut ℚ} (h : AlgIndepCuts c) :
    LinIndepCuts c := by
  intro v hv
  apply h
  intro h0
  apply hv
  funext i
  have := congrArg (fun p => AddMonoidAlgebra.coeff p (Finsupp.single i 1)) h0
  simp only [linForm, MvPolynomial.coeff_sum, MvPolynomial.coeff_smul,
    MvPolynomial.coeff_X', MvPolynomial.coeff_zero] at this
  simpa [Finsupp.single_left_inj one_ne_zero, Finset.sum_ite_eq'] using this

/-- **Algebraic on cuts.** Some nonzero one-variable polynomial over `ℚ` is *not*
apart from zero at the cut. (Used by Rohrlich–Lang and period statements of the
form "this value is algebraic only if …".) -/
def IsAlgebraicCut (c : Cut ℚ) : Prop :=
  ∃ P : Polynomial ℚ, P ≠ 0 ∧ ¬ PolyApart (P.toMvPolynomial 0) ![c]

/-! ## Convergence of cut sequences (volume-conjecture shape) -/

/-- `k N` approaches `v`: for every rational `ε > 0`, eventually some probes of
`k N` and of `v` lie together in an interval of width `ε`. -/
def CutsConverge (k : ℕ → Cut ℚ) (v : Cut ℚ) : Prop :=
  ∀ ε : ℚ, 0 < ε → ∃ N₀, ∀ N, N₀ ≤ N → ∃ a b a' b' : ℚ,
    (k N).lower a ∧ (k N).upper b ∧ v.lower a' ∧ v.upper b' ∧ max b b' - min a a' ≤ ε

/-- The same with an explicit rate `r N` over `ℚ`: at level `N` the common
interval has width at most `r N`, and `r` gets below every rational `ε > 0`
from some level on. -/
def CutsConvergeRate (k : ℕ → Cut ℚ) (v : Cut ℚ) (r : ℕ → ℚ) : Prop :=
  (∀ N, ∃ a b a' b' : ℚ,
    (k N).lower a ∧ (k N).upper b ∧ v.lower a' ∧ v.upper b' ∧ max b b' - min a a' ≤ r N) ∧
  (∀ ε : ℚ, 0 < ε → ∃ N₀, ∀ N, N₀ ≤ N → r N ≤ ε)

/-- A rate gives convergence. -/
theorem CutsConvergeRate.converge {k : ℕ → Cut ℚ} {v : Cut ℚ} {r : ℕ → ℚ}
    (h : CutsConvergeRate k v r) : CutsConverge k v := by
  intro ε hε
  obtain ⟨N₀, hN₀⟩ := h.2 ε hε
  refine ⟨N₀, fun N hN => ?_⟩
  obtain ⟨a, b, a', b', ha, hb, ha', hb', hw⟩ := h.1 N
  exact ⟨a, b, a', b', ha, hb, ha', hb', hw.trans (hN₀ N hN)⟩

end QOU.Core.ConjectureCutForms
