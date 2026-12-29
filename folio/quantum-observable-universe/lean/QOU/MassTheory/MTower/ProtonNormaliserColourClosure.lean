/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.MTower.ColourWeightFromTrace
import MathlibExt.QStep

/-!
# The proton's normaliser is the colour closure of the monic colour singlet

Owner card tap 2026-12-15 13:54:43Z, option *"Named reading + Lean lemma"* (thread "Plan the
attack on the proton mass law"). Probe and audit: `computations/probes/proton_normaliser_colour_singlet/`,
`docs/audits/2026-12-15-proton-normaliser-colour-singlet.md`.

The Borromean observable carries the normaliser `[3]_q!/q³ = (1 + q̄²)(1 + q̄² + q̄⁴)`, the Schur
element of the sign character of `H₃` (`ProtonQ3Schur.fBor_normaliser_eq_schurSign`). The colour
singlet of three strands is the antisymmetriser `Alt₂ = Sym T (−q̄) b 2`, the braid sum with
coefficient `1` on the identity (monic), which absorbs every generator as `−q̄`
(`ColourWeightFromTrace.alt_hqh`). This file proves, over any commutative ring and any braided Markov
tower at the `sl₃` parameter `[3]·z = q³`:

* `colour_closure_monic_singlet`: `[3]³ · tr(Alt₂) = (1 + q̄²)(1 + q̄² + q̄⁴)`. The unnormalised
  `sl₃` closure (`[3]` per strand) of the monic singlet is the proton's normaliser.
* `colour_closure_eq_selfScalar`: the same number is the scalar of `Alt₂² = c · Alt₂`
  (`symScalar (−q̄) 2`). Since `Alt₂ = c · e` for the singlet idempotent `e`, the closure of `e`
  is `1`: this is the colour factor `1` of the labelled trace (N30). The two readings use the same
  trace and differ only in whether the singlet is taken monic (`c`) or as a projector (`1`).

Why `N = 3`: the closure of `Alt₂` is `c · dim_q(Λ³V)`, and `dim_q(Λ³V) = 1` only for three colours
(`tr_alt_slN` gives the general product). Nothing here says the proton uses the monic singlet; that is
the named reading `rem:proton-normaliser-colour-closure`. No measured value, no division.

-- Ref: [geckpfeiffer2000] Geck, Pfeiffer, Characters of finite Coxeter groups and Iwahori–Hecke algebras (2000), ch. 7–8.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ProtonNormaliserColourClosure

open QStep (qIntSym)

open QOU.MathlibExt.OcneanuTrace QOU.MassTheory.MTower.CableSymmetriser QOU.MassTheory.MTower.CableCut QOU.MathlibExt.HeckeSandwichReduces
  QOU.MassTheory.MTower.ColourWeightFromTrace Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

/-- The self-scalar of the monic colour singlet is the proton's normaliser written in `q̄`:
`symScalar (−q̄) 2 = (1 + q̄²)(1 + q̄² + q̄⁴)`. -/
theorem selfScalar_singlet (qi : R) :
    symScalar (-qi) 2 = (1 + qi ^ 2) * (1 + qi ^ 2 + qi ^ 4) := by
  simp [symScalar, prod_range_succ, sum_range_succ]

/-- **The colour closure of the monic singlet is the proton's normaliser.** At the `sl₃` parameter,
`[3]³ · tr(Alt₂) = (1 + q̄²)(1 + q̄² + q̄⁴)`. -/
theorem colour_closure_monic_singlet (q qi : R) (hqq : q * qi = 1) [BraidedTower T]
    (hq : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (hz : qIntSym q qi 3 * T.z = q ^ 3) (b : ℕ) :
    qIntSym q qi 3 ^ 3 * T.tr (Sym T (-qi) b 2) = (1 + qi ^ 2) * (1 + qi ^ 2 + qi ^ 4) := by
  have h := tr_singlet q qi hqq hq hz b
  have e : qIntSym q qi 3 ^ 3 * T.tr (Sym T (-qi) b 2) = qIntSym q qi 3 * (qi ^ 3 * qIntSym q qi 2) := by
    rw [← h]; ring
  rw [e]
  simp only [qIntSym, sum_range_succ, sum_range_zero]
  norm_num
  linear_combination (q ^ 2 * qi ^ 2 + 2 * q * qi ^ 3 + q * qi + 2 * qi ^ 4 + 2 * qi ^ 2 + 1) * hqq

/-- **Monic versus projector.** The colour closure of the monic singlet equals its self-scalar
`c` in `Alt₂² = c · Alt₂`; the projector `Alt₂ / c` (the labelled trace's singlet, N30) closes to `1`. -/
theorem colour_closure_eq_selfScalar (q qi : R) (hqq : q * qi = 1) [BraidedTower T]
    (hq : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1) (hz : qIntSym q qi 3 * T.z = q ^ 3) (b : ℕ) :
    qIntSym q qi 3 ^ 3 * T.tr (Sym T (-qi) b 2) = symScalar (-qi) 2 ∧
      Sym T (-qi) b 2 * Sym T (-qi) b 2 = symScalar (-qi) 2 • Sym T (-qi) b 2 :=
  ⟨(colour_closure_monic_singlet q qi hqq hq hz b).trans (selfScalar_singlet qi).symm,
    sym_mul_sym (-qi) (q - qi) hq (alt_hqh q qi hqq) b 2⟩

end QOU.MassTheory.MTower.ProtonNormaliserColourClosure
