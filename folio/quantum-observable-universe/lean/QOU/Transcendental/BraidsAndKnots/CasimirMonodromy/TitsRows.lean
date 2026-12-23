import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirUntwist
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpFinite
import BraidKnotOctonion.MatrixRows

/-!
# The Tits lifts on polynomials in a matrix

`tits_rows`: on the polynomials with row degrees `ν` the product `exp(x_{j,j+1}) exp(−x_{j+1,j}) exp(x_{j,j+1})` exchanges the columns
`j` and `j+1` and multiplies by `(−1)^d`, `d` the degree of the column `j`. The three series are finite on every polynomial
(`tits_mon`).

Archimedean step: T3 `tits_rows`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.SchurWeyl.MatrixFock QOU.KZ.AssociatorLaws

theorem tits_rows {m n : ℕ} (ν : Fin (n + 1) → ℕ) (j : Fin m) :
    (rows ℂ m ν).subtype ∘ₗ titsEnd (rE ℂ m ν) j =
      titsM ℂ m n j.castSucc j.succ ∘ₗ (rows ℂ m ν).subtype := rows_ext fun M hM => by
  obtain ⟨g₁, g₂, h1, h2, h3⟩ := tits_mon (R := ℂ) (n := n) (Fin.castSucc_lt_succ (i := j)).ne M
  have hneg : ∀ v ∈ rows ℂ m ν, (-mE ℂ m n j.succ j.castSucc) v ∈ rows ℂ m ν := fun v hv =>
    Submodule.neg_mem _ (mE_stable ν _ _ v hv)
  obtain ⟨i1, h1⟩ := h1.restrict (mE_stable ν _ _) (mon_mem_rows hM)
  obtain ⟨i2, h2⟩ := h2.restrict hneg i1
  obtain ⟨i3, h3⟩ := h3.restrict (mE_stable ν _ _) i2
  have a1 : expEnd (rE ℂ m ν j.castSucc j.succ) ⟨Finsupp.single M 1, mon_mem_rows hM⟩ =
    ⟨g₁, i1⟩ := exp_apply_of_expAt h1
  have a2 : expEnd (-rE ℂ m ν j.succ j.castSucc) ⟨g₁, i1⟩ = ⟨g₂, i2⟩ := exp_apply_of_expAt h2
  have a3 : expEnd (rE ℂ m ν j.castSucc j.succ) ⟨g₂, i2⟩ = ⟨_, i3⟩ := exp_apply_of_expAt h3
  rw [LinearMap.comp_apply, LinearMap.comp_apply, titsEnd, Module.End.mul_apply, Module.End.mul_apply, a1, a2, a3]
  rfl

end KZHolonomy
