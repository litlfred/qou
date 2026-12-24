import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HalfTurnEq

/-!
# The monodromy representation of the Casimir connection

Let `D` be `BraidedResidues`: residues `Ω_ab` with the infinitesimal braid relations and units
`S_j` with the braid relations that relabel them. The connection form

  `ω(z)(u) = κ Σ_{a,b} (u_a − u_b)/(z_a − z_b) Ω_ab`

is flat on the configuration space of `m + 1` points of `ℂ` (`kzFormOf_isFlatOn`). Let `T_j` be
its parallel transport along the half-turn `γ_j` that exchanges the points at positions `j` and
`j + 1`. **`monodromyRep`** is the homomorphism

  `B_{m+1} → Aˣ`,  `σ_j ↦ S_j T_j`.

For `Ω_ab = x_ab x_ba + x_ba x_ab` in a `𝔤𝔩_{m+1}`-module and `S_j` the Tits lifts
(`titsResidues`), this is the monodromy of the Casimir connection: the left side of Toledano
Laredo's theorem.

The proof is the one for the Knizhnik–Zamolodchikov connection (`KZHolonomy.BraidRep`), with one
change. There the permutation `σ` acts by `ρ(σ)`. Here it does not act; a word in the `S_j` over it
does. So the comparison vector `S Φ(σ)` depends on a unit `S` that carries the residues by `σ`, and
the braid relations of the `S_j` make the two sides of a braid relation end at the same `S`
(`Cocycle.gen_braid`).

`monodromyRep_zero_σ`: at `κ = 0` the representation is `σ_j ↦ S_j`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §3.

Archimedean step: T3 `BraidedResidues.monodromyRep_zero_σ` (the zero form has constant transport).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy.BraidedResidues

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  (D : BraidedResidues m A)

/-- **The monodromy representation** `B_{m+1} → Aˣ`, `σ_j ↦ S_j T_j`. -/
noncomputable def monodromyRep (κ : ℂ) : BraidGroup m →* Aˣ := (D.cocycle κ).rep

theorem monodromyRep_zero_σ (j : Fin m) : D.monodromyRep 0 (σ j) = D.S j := by
  rw [monodromyRep, Cocycle.rep_σ]
  refine Units.ext ?_
  rw [Units.val_mul, D.halfTurn_eq 0 j (U := fun _ => 1) ⟨rfl, fun t _ => by
    simpa [kzFormOf_apply] using (hasDerivWithinAt_const t (Icc (0:ℝ) 1) (1 : A))⟩, mul_one]

end KZHolonomy.BraidedResidues
