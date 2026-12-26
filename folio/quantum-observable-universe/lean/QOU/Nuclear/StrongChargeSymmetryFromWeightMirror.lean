import QOU.Nuclear.EdgeIsospinChannelSymmetry
import QOU.Nuclear.MirrorPlacementSymmetry

/-!
# Strong charge symmetry from the weight-space mirror

Group G4 of `docs/audits/2026-12-13-derived-vs-conditional-audit.md`. Preregistration:
`computations/probes/g4_charge_symmetry/PREREGISTRATION.md`. Audit:
`docs/audits/2026-12-13-g4-production-binding-identification-vs-choice.md`.

By Jimbo's quantum Schur–Weyl duality every element of `H_n(q)` acting on `(ℂ²)^{⊗n}` commutes
with `U_q(sl₂)`, so a weight-space readout of such an element is a sum over isotypic blocks
(`EdgeIsospinChannelSymmetry.weightSpaceTrace`). That sum is invariant under `m₂ ↦ −m₂`
(`weightSpaceTrace_mirror`). This file turns that into instances of the two charge-symmetry
premises used by the production binding rows:

* `strongChargeSymmetric_readout`: a readout whose block traces depend on the mass number only
  satisfies `MirrorPlacement.StrongChargeSymmetric`.
* `pairReadout_pp_eq_nn`: a pair-isospin readout has `χ(pp) = χ(nn)`.

What is not proved here, and is named: the block form `1 ⊗ M` (Jimbo 1986, cited), and the
identification that the model's strong part *is* such a readout. The production placement
evaluator is not one (it fills a preferred sublattice with protons first), which is why the
mirror rule `mirrorSym` exists; by `eq_mirrorSym_of_symm_of_agree` a readout that agrees with
that evaluator on the side `z ≤ n` equals `mirrorSym S`.

-- Ref: [jimbo1986] Jimbo, Lett. Math. Phys. 11 (1986) 247–252

Generic commutative ring, no `sorry`, no measured value.
-/

namespace QOU.Nuclear.StrongChargeSymmetryFromWeightMirror

open QOU.Nuclear.EdgeIsospinChannelSymmetry QOU.Nuclear.MirrorPlacement

variable {R : Type*} [CommRing R]

/-- Strong readout of `z` protons and `n` neutrons: the weight-space trace at `m₂ = z − n`
(`m₂ = 2T_z`) of block traces that depend on the mass number `A = z + n` only. -/
def strongReadout (t : ℕ → ℕ → R) (s : ℕ → Finset ℕ) (z n : ℕ) : R :=
  weightSpaceTrace (t (z + n)) (s (z + n)) ((z : ℤ) - n)

/-- **The readout is charge symmetric.** -/
theorem strongReadout_symm (t : ℕ → ℕ → R) (s : ℕ → Finset ℕ) (z n : ℕ) :
    strongReadout t s z n = strongReadout t s n z := by
  unfold strongReadout
  rw [Nat.add_comm z n, ← weightSpaceTrace_mirror (t (n + z)) (s (n + z)) ((z : ℤ) - n),
    neg_sub]

instance strongChargeSymmetric_readout (t : ℕ → ℕ → R) (s : ℕ → Finset ℕ) :
    StrongChargeSymmetric (strongReadout t s) :=
  ⟨strongReadout_symm t s⟩

/-- A charge-symmetric readout that agrees with a placement evaluator `S` on `z ≤ n` is the
mirror rule `mirrorSym S` everywhere. -/
theorem strongReadout_eq_mirrorSym (t : ℕ → ℕ → R) (s : ℕ → Finset ℕ) (S : ℕ → ℕ → R)
    (hagree : ∀ z n, z ≤ n → strongReadout t s z n = S z n) (z n : ℕ) :
    strongReadout t s z n = mirrorSym S z n :=
  eq_mirrorSym_of_symm_of_agree _ S hagree z n

/-- **Pair readout: `χ(pp) = χ(nn)`.** For pair-isospin blocks `t` on `s`, the readout at
`m₂ = 2` (`pp`) equals the one at `m₂ = −2` (`nn`). -/
theorem pairReadout_pp_eq_nn (t : ℕ → R) (s : Finset ℕ) :
    weightSpaceTrace t s 2 = weightSpaceTrace t s (-2) :=
  (weightSpaceTrace_mirror t s 2).symm

end QOU.Nuclear.StrongChargeSymmetryFromWeightMirror
