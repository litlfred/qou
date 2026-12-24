import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RepAddWeights
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalHalfTurn
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpMul

/-!
# The Casimir monodromy of a `𝔤𝔩_n`-module, and its twist

Let `x_ab` satisfy the `𝔤𝔩_n` commutation relations in a Banach algebra `A`, `n = m + 1`. The
Casimir residues `x_ab x_ba + x_ba x_ab` with the Tits lifts
`S_j = exp(x_{j,j+1}) exp(−x_{j+1,j}) exp(x_{j,j+1})` are `casimirBraided`. Their monodromy over `ℂ`
is `monodromyRep`; over `A⟦h⟧` it is `casimirFormalRep`, the representation on the left of Toledano
Laredo's theorem.

`casimir_twist` compares it with the Knizhnik–Zamolodchikov connection of `𝔤𝔩_k`: on polynomials in
a `k × n` matrix the residues `x_ab x_ba + x_ba x_ab − x_aa − x_bb` are twice the split Casimir of
`𝔤𝔩_k` (`MatrixWeyl.casimirK_eq`).

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Cor. 3.6, Theorem 7.1.

Archimedean step: T3 `casimir_twist` (from `monodromyRep_addWeights_σ`).
-/

set_option autoImplicit false

open Complex

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {x : Fin (m + 1) → Fin (m + 1) → A}

/-- The Casimir residues of a `𝔤𝔩_{m+1}`-module, with the Tits lifts. -/
noncomputable def casimirBraided (hx : GLRelations x) : BraidedResidues m A :=
  titsResidues hx (expRootUnits hx)

/-- **The formal monodromy of the Casimir connection** of a `𝔤𝔩_{m+1}`-module. -/
noncomputable def casimirFormalRep (hx : GLRelations x) : BraidGroup m →* (PowerSeries A)ˣ :=
  (casimirBraided hx).formalRep

/-- **Toledano Laredo, Corollary 3.6.** The monodromy with residues
`x_ab x_ba + x_ba x_ab − x_aa − x_bb` is, up to conjugation by one unit, the Casimir monodromy
with `σ_j` multiplied by `exp(−2πi κ (x_jj + x_{j+1,j+1}))`. -/
theorem casimir_twist (hx : GLRelations x) (κ : ℂ) :
    ∃ G : Aˣ, ∀ j : Fin m,
      (((casimirBraided hx).addWeights (titsResidues_weights hx _)).monodromyRep κ (σ j) : A) =
        G * ((casimirBraided hx).monodromyRep κ (σ j) * NormedSpace.exp ℂ ((2 * Real.pi * I * κ) •
          (-x j.castSucc j.castSucc + -x j.succ j.succ))) * ↑G⁻¹ :=
  ((casimirBraided hx).monodromyRep_addWeights_σ κ (titsResidues_weights hx _)).imp fun _ h => h.2

end KZHolonomy
