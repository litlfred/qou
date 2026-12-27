/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.MZVPeriodConjectureCuts
import QOU.Transcendental.Zeta.BraidPeriodRealisation
import QOU.Transcendental.MathlibExt.MultipleZetaReal.TendstoZetaTrunc
import QOU.Transcendental.Realisation.ConjectureCutRealisation

/-!
# QOU.Transcendental.Bridges.Periods.MZVPeriodConjecture — the multiple zeta cuts mean what they say

Naming bridge (Periods family). Only another bridge or the root imports this file.

Human statement: the located cut of a multiple zeta word `w` (`QOU.Core.MZVStep.mzvCut`) has the
real point `ζ(w) = MZV.mzv w`. Hence the period conjecture on cuts for any set of relations
(`QOU.Core.MZVPeriodConjectureCuts.PeriodConjectureCut`) holds exactly when its real form
`BraidPeriod.PeriodConjecture rel mzvVal` holds (`periodConjectureCut_iff`). The braid and
double-shuffle conjectures are the instances `rel = D.rel` and `rel = doubleShuffle`.
The conjectures are open and
nothing here assumes them.

Archimedean step: T3 periodConjectureCut_iff

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.MZVPeriodConjecture

open QOU.Core.LawvereCut QOU.Core.ArchimedeanStep QOU.Core.ConjectureCutForms
open QOU.Core.MZVStep QOU.Core.MZVPeriodConjectureCuts BraidPeriod MZV Filter Topology
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation

/-- **The period conjecture for `rel`: cut form ⇔ real form.** For every set `rel` of polynomial
relations among the multiple zeta symbols, the cut statement `PeriodConjectureCut rel` holds exactly
when `PeriodConjecture rel mzvVal` does. With `rel = D.rel` this is the braid period conjecture
(`BraidPeriodConjectureCut D ↔ BraidPeriodConjecture D`, both sides unfold to the instance), and
with `rel = doubleShuffle` the double-shuffle conjecture.

The proof realises each word cut once: the rational partial sums of `mzvStep` are the real
truncations `zetaTrunc`, which increase to `mzv` (`MZV.tendsto_zetaTrunc`). -/
theorem periodConjectureCut_iff (rel : Set (MvPolynomial MZVWord ℚ)) :
    PeriodConjectureCut rel ↔ PeriodConjecture rel mzvVal := by
  -- the rational truncation, cast to `ℝ`, is the real truncation
  have hcast : ∀ (l : List ℕ) (N : ℕ), ((zq l N : ℚ) : ℝ) = zetaTrunc l N := by
    intro l
    induction l with
    | nil => intro N; simp [zq, zetaTruncField]
    | cons s l ih =>
      intro N
      rw [zq, zetaTruncField_cons, zetaTrunc_cons]
      push_cast
      exact Finset.sum_congr rfl fun n _ => by rw [← ih n]
  -- each word cut realises its multiple zeta value
  have hval : ∀ w : MZVWord, realise (wordCut w) (wordCut_located w) = mzvVal w := by
    rintro ⟨_ | ⟨s, l⟩, h⟩
    · exact (h.2 rfl).elim
    have h3 := tendsto_realise (mzvStep s l (head_two h.1) (tail_one h.1))
    have h4 : (fun m => ((mzvStep s l (head_two h.1) (tail_one h.1)).realStage m : ℝ)) =
        zetaTrunc (s :: l) := by
      funext m
      rw [mzvStep_realStage, hcast]
    rw [h4] at h3
    exact tendsto_nhds_unique h3 (tendsto_zetaTrunc h.1)
  have key : ∀ (n : ℕ) (w : Fin n → MZVWord) (P : MvPolynomial (Fin n) ℚ),
      PolyApart P (fun i => wordCut (w i)) ↔
        MvPolynomial.aeval mzvVal (MvPolynomial.rename w P) ≠ 0 := by
    intro n w P
    rw [polyApart_iff P _ fun i => wordCut_located (w i), evalR, ← MvPolynomial.eval₂_eq_eval_map,
      ← MvPolynomial.aeval_def, MvPolynomial.aeval_rename]
    have : realiseTuple (fun i => wordCut (w i)) (fun i => wordCut_located (w i)) = mzvVal ∘ w :=
      funext fun i => hval (w i)
    rw [this]
  constructor
  · intro h P hP
    rw [RingHom.mem_ker] at hP
    by_contra hns
    obtain ⟨n, f, -, q, rfl⟩ := MvPolynomial.exists_fin_rename P
    exact (key n f q).1 (h n f q hns) hP
  · intro h n w P hP
    rw [key]
    intro h0
    exact hP (h (RingHom.mem_ker.2 h0))
example (D : BraidPeriodData) : BraidPeriodConjectureCut D ↔ BraidPeriodConjecture D :=
  periodConjectureCut_iff D.rel

example : DoubleShuffleConjectureCut ↔ DoubleShuffleConjecture :=
  periodConjectureCut_iff doubleShuffle

end QOU.Transcendental.Bridges.Periods.MZVPeriodConjecture
