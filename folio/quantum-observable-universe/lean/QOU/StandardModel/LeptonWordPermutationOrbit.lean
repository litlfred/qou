/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.Particles.Words

/-!
# The three lepton words do not form a cyclic orbit in `S₃`

Brannen's form of Koide's relation places the three charged leptons on one orbit of a cyclic
shift of order three. At `q = 1` the braid group `B₃` acts through `S₃`, and a braid word acts by
`closurePerm`. For the ruled words `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `τ = σ₀⁶σ₁⁻¹`:

* `closurePerm_electron`, `closurePerm_muon`, `closurePerm_tau`: the images are the transpositions
  `(0 2)`, `(1 2)`, `(1 2)`;
* `closurePerm_electron_ne_muon`: the electron and muon images differ;
* `no_cyclic_shift`: a map `f` of `S₃` to itself with `μ ↦ τ` does not send `τ ↦ e`. So no map, a
  group translation or a conjugation in particular, gives the cycle `e ↦ μ ↦ τ ↦ e`.

The reason is that `τ μ⁻¹ = σ₀²` (`tauR_mul_mu_inv`, `QOU.Observations.TauConnectorMonodromy`) is a
pure braid, so `μ` and `τ` cannot be told apart in `S₃`. All three images are transpositions, so
every connector between two of the words is even: the identity or a three-cycle. No mass enters.
-/

namespace QOU.StandardModel.LeptonWordPermutationOrbit

open QOU.Knot.BraidClosure QOU.StandardModel.Particles

theorem closurePerm_electron : closurePerm electronWord = Equiv.swap (0 : Fin 3) 2 := by decide

theorem closurePerm_muon : closurePerm muonWord = Equiv.swap (1 : Fin 3) 2 := by decide

theorem closurePerm_tau : closurePerm tauWord = Equiv.swap (1 : Fin 3) 2 := by decide

theorem closurePerm_electron_ne_muon : closurePerm electronWord ≠ closurePerm muonWord := by
  decide

/-- **No cyclic shift of `S₃` carries the electron to the muon, the muon to the tau and the tau
to the electron.** The last two steps already exclude each other: the muon and the tau have the same
image, so the shift would send that image both to itself and to the electron's. -/
theorem no_cyclic_shift (f : Equiv.Perm (Fin 3) → Equiv.Perm (Fin 3))
    (hμτ : f (closurePerm muonWord) = closurePerm tauWord) :
    f (closurePerm tauWord) ≠ closurePerm electronWord := by
  have h : closurePerm tauWord = closurePerm muonWord := by
    rw [closurePerm_tau, closurePerm_muon]
  intro hτe
  rw [h] at hμτ hτe
  exact closurePerm_electron_ne_muon (hτe.symm.trans hμτ)

end QOU.StandardModel.LeptonWordPermutationOrbit
