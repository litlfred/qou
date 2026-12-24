import QOU.Core.CutAtlas
import QOU.Core.ExpStep
import QOU.Core.DividedPowerGrowth
import Mathlib.Topology.Sheaves.LocalPredicate

/-!
# QOU.Core.CutSheaf — the sheaf of functions that are locally a tower

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 21:30Z:
"cohomological description on types of patch data? patch data takes values in
something ... topos? ... keep it all categorical?"; card 21:42Z "Sheaf/topos
layer + growth classes").

The patch data of a `CutAtlas` takes values in **located cuts**, here as the type
`CutVal` of rational sequences up to `Agree`. On a topological space `S` with a
rational coordinate `ev : S → ℚ`, a function `f : U → CutVal` is **locally a
tower** if near every point it is given by one `X`-adic tower
`T : AdicCut ℚ[X]` evaluated at the coordinate, with one tail rate uniform on the
neighbourhood (`towerPred`). This is a local predicate, so by Mathlib's
`TopCat.subsheafToTypes` it defines a **sheaf of types** `cutSheaf ev` on `S`
(gluing and locality hold by construction, `cutSheaf`).

* A `CutAtlas` whose patches carry uniform towers is a family of local sections;
  its overlap rule is the sheaf compatibility, and its jumps are the Čech
  1-cochain of `QOU.Core.CutAtlasCech`.
* The internal real numbers of the topos `Sh(S)` are the located cuts; working
  "on cuts" is working internally. (Stated here as the design; the comparison with
  Mathlib's ℝ is the one realisation in `QOU/Transcendental/Realisation/`.)
* Growth classes (`QOU.Core.DividedPowerGrowth`) are sub-predicates: requiring the
  tower's divided-power coefficients to have exponential type `≤ τ` cuts out a
  subsheaf, graded by `τ` in the additive quantale.

Human statement of `cutSheaf`: *functions on `S` that are locally the uniform
limit, at the coordinate, of one rational polynomial tower form a sheaf.*

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.CutSheaf

open QOU.Core.Atlas QOU.Core.LawvereCut CategoryTheory TopologicalSpace Polynomial

/-- `Agree` as an equivalence relation on rational sequences. -/
def agreeSetoid : Setoid (ℕ → ℚ) where
  r := Agree
  iseqv := ⟨Agree.refl, Agree.symm, Agree.trans⟩

/-- **Values of patch data**: rational sequences up to agreement (located cuts
in sequence form). -/
def CutVal : Type := Quotient agreeSetoid

/-- The class of a sequence. -/
def CutVal.mk (s : ℕ → ℚ) : CutVal := Quotient.mk agreeSetoid s

theorem CutVal.mk_eq_mk {s t : ℕ → ℚ} (h : Agree s t) : CutVal.mk s = CutVal.mk t :=
  Quotient.sound h

variable {S : TopCat} (ev : S → ℚ)

/-- **Locally one tower**, prelocal form: on `U`, `f` is the class of the
realised stages of one `X`-adic tower at the coordinate, with one rate that
works at every point of `U`. -/
def towerPred : TopCat.PrelocalPredicate (fun _ : S => CutVal) where
  pred {U} f := ∃ (T : AdicCut ℚ[X]) (r : ℕ → ℚ),
    (∀ ε : ℚ, 0 < ε → ∃ n, r n < ε) ∧
    (∀ x : U, ∀ n m, n ≤ m → |(T.stage m).eval (ev x) - (T.stage n).eval (ev x)| ≤ r n) ∧
    ∀ x : U, f x = CutVal.mk fun n => (T.stage n).eval (ev x)
  res {U V} i f := by
    rintro ⟨T, r, hr, ht, hf⟩
    exact ⟨T, r, hr, fun x => ht (i x), fun x => hf (i x)⟩

/-- **The sheaf of functions that are locally a tower** (gluing and locality by
`TopCat.subsheafToTypes`). -/
def cutSheaf : TopCat.Sheaf (Type) S :=
  TopCat.subsheafToTypes (towerPred ev).sheafify

/-- A tower with a rate uniform on `U` gives a section of `cutSheaf` over `U`. -/
theorem section_of_uniform {U : Opens S} (T : AdicCut ℚ[X]) (r : ℕ → ℚ)
    (hr : ∀ ε : ℚ, 0 < ε → ∃ n, r n < ε)
    (ht : ∀ x : U, ∀ n m, n ≤ m → |(T.stage m).eval (ev x) - (T.stage n).eval (ev x)| ≤ r n) :
    (towerPred ev).sheafify.pred (fun x : U => CutVal.mk fun n => (T.stage n).eval (ev x)) :=
  TopCat.PrelocalPredicate.sheafifyOf ⟨T, r, hr, ht, fun _ => rfl⟩

open QOU.Core.ExpStep QOU.Core.DividedPowerGrowth in
/-- **Growth class `τ`, prelocal form**: locally one divided-power tower
`Σ_{k<n} aₖ γₖ(1) Xᵏ` whose Hurwitz coefficients `aₖ` have exponential type `≤ τ`,
with a uniform rate. -/
def growthPred (τ : ℚ) : TopCat.PrelocalPredicate (fun _ : S => CutVal) where
  pred {U} f := ∃ (a : ℕ → ℚ) (r : ℕ → ℚ), ExpTypeLE τ a ∧
    (∀ ε : ℚ, 0 < ε → ∃ n, r n < ε) ∧
    (∀ x : U, ∀ n m, n ≤ m →
      |∑ k ∈ Finset.Ico n m, a k * γ.dpow k (ev x)| ≤ r n) ∧
    ∀ x : U, f x = CutVal.mk fun n => ∑ k ∈ Finset.range n, a k * γ.dpow k (ev x)
  res {U V} i f := by
    rintro ⟨a, r, ha, hr, ht, hf⟩
    exact ⟨a, r, ha, hr, fun x => ht (i x), fun x => hf (i x)⟩

/-- **The growth-class subsheaf** of exponential type `≤ τ`. -/
def growthSheaf (τ : ℚ) : TopCat.Sheaf (Type) S :=
  TopCat.subsheafToTypes (growthPred ev τ).sheafify

open QOU.Core.ExpStep QOU.Core.DividedPowerGrowth in
/-- The grading is monotone: type `≤ τ` sections are type `≤ σ` sections for `τ ≤ σ`. -/
theorem growthPred_mono {τ σ : ℚ} (h0 : 0 ≤ τ) (hle : τ ≤ σ) {U : Opens S}
    {f : U → CutVal} (hf : (growthPred ev τ).pred f) : (growthPred ev σ).pred f := by
  obtain ⟨a, r, ha, hr, ht, hf⟩ := hf
  exact ⟨a, r, ha.mono h0 hle, hr, ht, hf⟩

end QOU.Core.CutSheaf
