# The EM energy unit of m_n − m_p is not the open piece; the magnetic term has the wrong sign

**Date:** 2026-12-03 · **Beans:** `qou-tcl1`, `qou-tcl3`, `qou-mbfv` · **Issue:** #11053
**Pre-registration:** [`PREREGISTRATION.md`](../../computations/probes/np_em_unit_magnetic/PREREGISTRATION.md), commit `f0dcb9859`, before the probe.
**Probe:** [`np_em_unit_magnetic_probe.py`](../../computations/probes/np_em_unit_magnetic/np_em_unit_magnetic_probe.py) → `.out.txt`, `.result.json`. Exact Fractions on an explicit 64-dim spin ⊗ flavour space; energies mpmath 50 dps. **12/12 preregistered checks held on the first run.**
**Lean:** [`QOU/Nuclear/NucleonEMMagneticSign.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NucleonEMMagneticSign.lean): `coulomb_change`, `magnetic_change`, `sm_factors`, `magnetic_opposes_coulomb`. No conjecture class: the operator forms are explicit hypotheses. lean-direct exit 0, standard axioms only.
**Builds on:** #10923 §7 (unit α·m_N), #10962 (shared cell, c-free −0.367 MeV), #11007 (c = q₀² Conditional), #10974 (self-energy, r = 1/2 → −0.5505), audit 2026-11-27-nucleon-split-scale-ratio (charge-spin factors).

## 1. The unit (U): one unit, not two

Two EM units are on record: `α·m_π` for the nucleus Coulomb term (length `λ̄_π`, CAL-3) and
`α·m_N` for the n − p term (#10923, Compton criterion). A Coulomb energy is `α·ħc·κ·⟨1/r⟩`, and
`α·m_X·⟨λ̄_X/r⟩` equals it for every mass `m_X`. On the H-cell geometry at `c = q₀²` the two give
the same energy to 1e-40 MeV, with form factors `⟨λ̄_π/r⟩ = 0.54489` and `⟨λ̄_N/r⟩ = 0.08105`.

So the unit is `α_EM·m_π` (CAL-3 is an admissible calibration; α_EM is the corpus's derived
value, conditional on the Witten-κ Gram `sorry`), and there is nothing more to derive in it. The
#10923 statement "the open part is the form factor `⟨λ̄_N/r⟩`" and the #10962 statement "the
open part is the cell length" are the same statement. **What is open is the nucleon's length in
pion units, `c`, which the owner has ruled `q₀²` (unsigned holonomy, Conditional on
`CellFibreSteps`).** On that ruling and H-cell (`SharedCellCoulomb`):

| | MeV |
|---|---|
| Coulomb EM(n − p), `c = q₀²` | **−0.36998** |
| (#10962 arm A, `c = 1`, reproduced) | −0.45583 |

## 2. The magnetic term cannot supply the missing EM (scope (b), sign invariant)

#10962 named the magnetic term as one of two candidates for the shortfall (0.21–0.93 MeV), on
the ground that its charge-spin factor is also −1/3. The factor is right (re-derived here from
scratch: magnetic p 4/3, n 1; Coulomb p 0, n −1/3; both states checked to be S = 1/2). The
**operator sign** is the opposite:

* Coulomb `H_C = +α Σ Q_aQ_b / r_ab` → `ΔE_C(n−p) = −(α/3)⟨1/r⟩ < 0`;
* magnetic contact `H_M = −(2πα/3) Σ Q_aQ_b σ_a·σ_b δ(r_ab)/(m_a m_b)` (sign fixed by
  hydrogen: opposite charges, triplet above singlet) → `ΔE_M(n−p) = +(2πα/9m²)⟨δ⟩ > 0`.

Lean `magnetic_opposes_coulomb`: for any charges with `b² < a²` and every `α, k, m, ⟨1/r⟩, ⟨δ⟩ > 0`,
the Coulomb change is negative, the magnetic change positive, and the total lies strictly above
the Coulomb change. Both changes are `b² − a²` for any charges (`coulomb_change`,
`magnetic_change`), so this does not depend on the SM charge values, only on `|Q_d| < |Q_u|`.

**Invariant:** positivity of `⟨δ⟩`, `m²` and the operator constant. No strand mass, shape or
cell length can change the sign. Premises (stated, not derived in the corpus): the QED operator
forms, equal strand masses, one shared spatial state, and the S = 1/2 spin-flavour-symmetric
nucleon. This agrees with the standard Cottingham picture, where the magnetic elastic part
reduces the EM n − p gap; that is cited for comparison only.

Size, as a labelled arm (Gaussian 0s density with the H-cell rms radius, strand mass `m_N/3`,
both readings): `ΔE_M/ΔE_C = −(λ̄_q/b)²/12 = −0.0273`, `ΔE_M = +0.0101 MeV`, total **−0.3599 MeV**.

## 3. Where the shortfall now sits

Literature QED part of m_n − m_p (comparison only): −0.58 / −1.00 / −1.30 MeV.

| candidate for the missing EM | status |
|---|---|
| a different energy unit | **none exists** (§1): the unit and the length are one parameter |
| magnetic term | **excluded** (§2, sign) — it widens the gap by ~3 % on the arm |
| strand self-energy | #10974: same charge factor; `r = 1/2` → −0.5505, outside the band; Coulomb reading needs a core length |
| H-cell itself (nucleon cell = nucleus cell) | open; the conjecture class `SharedCellCoulomb` carries it |

So with the cell ruled at `c = q₀²`, the only remaining routes to the band are a nucleon cell
**smaller** than the nucleus cell (i.e. H-cell is wrong) or a self-energy with `r ≥ 0.58`. The
H-cell nucleon has `r_rms = 1.349 fm`; that it is larger than a nucleon is noted, but choosing a
smaller one from data would be selection and is not done.

## 4. Not done

No row is wired: the Coulomb + magnetic total misses the band, so the standing rule ("Conditional
rows only if likely to land") does not apply. Nothing in `coulomb_energy.py` changes.
