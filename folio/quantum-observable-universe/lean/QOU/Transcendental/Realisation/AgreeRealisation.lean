import QOU.Core.CutAtlas
import QOU.Transcendental.Realisation.CutRealisation

/-!
# QOU.Transcendental.Realisation.AgreeRealisation — agreeing towers have one value

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 20:59Z:
functional equations and patches in one form): a functional equation or an
overlap of patches is stated on cuts as `Agree s t` between realised stage
sequences (`QOU.Core.Atlas`). This file is the one place where such a statement
is transported to the real place: if the realised stages of two adelic steps
agree, their real values are equal (`value_eq_of_agree`); more generally, if a
rational sequence agrees with the stages of `S`, it tends to `value S`
(`tendsto_of_agree`).

Archimedean step: T2 tendsto_of_agree

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Realisation.AgreeRealisation

open QOU.Core.Atlas QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter

variable {R R' : Type*} [CommRing R] [CommRing R']

/-- A rational sequence that agrees with the stages of `S` tends to `value S`. -/
theorem tendsto_of_agree (S : AdelicStep R ℚ) {s : ℕ → ℚ} (h : Agree s S.realStage) :
    Tendsto (fun n => (s n : ℝ)) atTop (nhds (value S)) := by
  have hS := tendsto_realise S
  have hd : Tendsto (fun n => ((s n : ℝ) - S.realStage n)) atTop (nhds 0) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨δ, hδ0, hδε⟩ := exists_rat_btwn hε
    obtain ⟨N, hN⟩ := h δ (by exact_mod_cast hδ0)
    refine ⟨N, fun n hn => ?_⟩
    rw [Real.dist_eq, sub_zero]
    have := hN n hn
    have : |((s n - S.realStage n : ℚ) : ℝ)| ≤ (δ : ℝ) := by exact_mod_cast this
    push_cast at this
    linarith
  have := hd.add hS
  simp only [sub_add_cancel, zero_add] at this
  exact this

/-- **Agreeing towers have the same value.** -/
theorem value_eq_of_agree (S : AdelicStep R ℚ) (T : AdelicStep R' ℚ)
    (h : Agree S.realStage T.realStage) : value S = value T :=
  tendsto_nhds_unique (tendsto_realise S) (tendsto_of_agree T h)

end QOU.Transcendental.Realisation.AgreeRealisation
