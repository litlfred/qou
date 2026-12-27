import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealTube
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Cusp.LocalFormulaCusp

/-!
# An ideal point as a labelled point

Archimedean step: T1 ConeLabel.local_formula
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {u : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- **The label of an ideal point** `z`, on a neighbourhood `M`: a linear form `x` and its logarithm for the frame, and logarithms `c` of the determinants
with the forms of the labelled points. -/
structure ConeLabel (L : LabelSystem u A) (M : Set (Fin 3 → ℝ)) where
  z : ℂ
  x : Fin 2 → ℂ
  β : (Fin 3 → ℝ) → SL2C
  l : (Fin 3 → ℝ) → ℂ
  K : ℝ
  chart : IsIdealChart u x M β l K
  c : A → ℂ
  det : ∀ a, x 0 * L.x a 1 - x 1 * L.x a 0 ≠ 0 ∧ Complex.exp (2 * c a) = (x 0 * L.x a 1 - x 1 * L.x a 0) ^ 2

/-- The labelled points together with the ideal point. -/
noncomputable def ConeLabel.sys {L : LabelSystem u A} {M : Set (Fin 3 → ℝ)} (T : ConeLabel L M) : LabelSystem u (Option A) where
  pos a := a.elim ![T.z.re, T.z.im, 0] L.pos
  x a := a.elim T.x L.x
  c a b := a.elim (b.elim 0 T.c) fun a => b.elim (T.c a) (L.c a)
  l a := a.elim T.l L.l
  N a := a.elim M L.N
  isOpen a := match a with
    | none => T.chart.sheet.isOpen
    | some a => L.isOpen a
  smooth a := match a with
    | none => T.chart.smooth
    | some a => L.smooth a
  log a p hp β hβ := match a, hp with
    | none, hp => by
        have h1 := T.chart.exp p hp
        have h2 : columnForm T.x β p ^ 2 = columnForm T.x T.β p ^ 2 := by
          have hn : ∀ (g : SL2C) i, (-g) i 1 = -g i 1 := fun g i => rfl
          rcases hβ with e | e <;> rcases T.chart.sheet.same p hp with e' | e' <;> rw [e] at e' <;> unfold columnForm
          · rw [e']
          · rw [e', hn, hn]; ring
          · rw [← e', hn, hn]; ring
          · rw [neg_inj.1 e']
        have h3 : Complex.exp (2 * T.l p) = columnForm T.x β p ^ 2 := by rw [h2, h1, two_mul, Complex.exp_add, sq]
        exact ⟨fun h0 => Complex.exp_ne_zero (2 * T.l p) (by rw [h3, show columnForm T.x β p = 0 from h0]; ring), h3⟩
    | some a, hp => L.log a p hp β hβ

/-- **The local formula at an ideal point.** The simplex from the ideal point to a triangle in its neighbourhood. -/
theorem ConeLabel.local_formula {L : LabelSystem u A} {H : SL2} {C : Set (ℝ × ℂ × ℝ)} (hC : IsIdealCone C) (T : ConeLabel L (idealNbhd H C)) {r₀ : ℝ} (h0 : 0 ≤ r₀)
    (hz : hermAct (ent H) (hermVec ![T.z.re, T.z.im, 0]) = r₀ • (1, 0, 0)) {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ p ∈ idealNbhd H C, κ p = density T.β p)
    {w : Fin 3 → A} (hw : ∀ i, L.pos (w i) ∈ idealNbhd H C) (hN : ∀ i, ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ w) r ∈ L.N (w i))
    (hc : ∀ i j, i < j → IsLogPair (labelP L.x) L.c (w i) (w j)) :
    Integrable (fun y => (deg Hyperbolic.volForm (hermVec ∘ T.sys.pos ∘ (Fin.cons none (some ∘ w) : Fin 4 → Option A)) (liftH y) : ℂ) *
        (κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3)) H3.vol ∧
      cls (-∫ y, (deg Hyperbolic.volForm (hermVec ∘ T.sys.pos ∘ (Fin.cons none (some ∘ w) : Fin 4 → Option A)) (liftH y) : ℂ) *
          (κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3) ∂H3.vol) + rogQuad (labelP T.sys.x) T.sys.c none (some (w 0)) (some (w 1)) (some (w 2)) =
        L.triTerm T.β w - ∑ j : Fin 3, ((-1 : ℤ) ^ (j : ℕ)) • T.sys.triTerm T.β (Fin.cons none (some ∘ w ∘ j.succAbove)) := by
  set a : Fin 4 → Option A := Fin.cons none (some ∘ w) with ha
  have ha1 : ∀ j : Fin 3, a j.succ = some (w j) := fun j => rfl
  have hin : ∀ q ∈ corner ℝ 3 \ {0}, straightPt (T.sys.pos ∘ a) q ∈ idealNbhd H C := straightPt_mem_idealNbhd hC H h0 hz fun j => hw j
  obtain ⟨h1, h2⟩ := T.sys.local_formula_cusp T.chart.sheet (a := a) (fun j => (hw j).1) (fun q hq => ⟨hin q hq, hin q hq⟩) (fun i r hr => by
      have e : straightPt (T.sys.pos ∘ a) (face 0 r) = straightPt (L.pos ∘ w) r := (contDiffOn_straightPt (T.sys.pos ∘ a)).2.2 (T.sys.pos ∘ a) 0 r
      refine Fin.cases ?_ (fun j => ?_) i
      · refine hin _ ⟨?_, ?_⟩
        · refine ⟨fun j => ?_, ?_⟩
          · fin_cases j
            · show 0 ≤ 1 - r 0 - r 1
              have := hr.2; rw [Fin.sum_univ_two] at this; linarith
            · exact hr.1 0
            · exact hr.1 1
          · rw [Fin.sum_univ_three]
            show 1 - r 0 - r 1 + r 0 + r 1 ≤ 1
            linarith
        · intro h0
          have e0 : 1 - r 0 - r 1 = 0 := congrFun h0 0
          have e1 : r 0 = 0 := congrFun h0 1
          have e2 : r 1 = 0 := congrFun h0 2
          rw [e1, e2] at e0; norm_num at e0
      · rw [e]; exact hN j r hr)
    (fun i j hij => by
      revert hij
      refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j <;> intro hij
      · exact absurd hij (lt_irrefl _)
      · exact T.det (w j)
      · exact absurd hij (Fin.not_lt_zero _)
      · exact hc i j (Fin.succ_lt_succ_iff.1 hij))
    (fun p hp i => T.chart.diag_le p hp.1 i) (fun p hp i => T.chart.log_le p hp.1 i) (fun p hp => T.chart.density_le p hp.1) fun p hp => hκ p hp.1
  refine ⟨h1, h2.trans ?_⟩
  have e : ∀ j : Fin 3, a ∘ Fin.succAbove j.succ = Fin.cons none (some ∘ w ∘ j.succAbove) := fun j => funext fun k => by
    refine Fin.cases ?_ (fun k => ?_) k
    · show a (j.succ.succAbove 0) = _
      rw [Fin.succ_succAbove_zero]; rfl
    · show a (j.succ.succAbove k.succ) = _
      rw [Fin.succ_succAbove_succ]; rfl
  rw [show a ∘ Fin.succAbove 1 = _ from e 0, show a ∘ Fin.succAbove 2 = _ from e 1, show a ∘ Fin.succAbove 3 = _ from e 2, Fin.sum_univ_three]
  have e0 : T.sys.triTerm T.β (a ∘ Fin.succAbove 0) = L.triTerm T.β w := rfl
  rw [e0]
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one, one_smul, neg_smul, even_two, Even.neg_pow, one_pow]
  abel

end QOU.HyperbolicVolume.Neumann
