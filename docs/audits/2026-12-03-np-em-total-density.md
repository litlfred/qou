# The n − p EM term with the strands' own-cloud energy

**Date:** 2026-12-03 · **Thread:** "Derive the n–p break" · **Builds on:** PR #10962
(`2026-12-03-np-em-shared-cell-length.md`, Lean `QOU/Nuclear/NucleonEMSharedCell.lean`)
**Pre-registration:** [`PREREGISTRATION.md`](../../computations/probes/np_em_total_density/PREREGISTRATION.md), own commit before the probe.
**Probe:** [`np_em_total_density_probe.py`](../../computations/probes/np_em_total_density/np_em_total_density_probe.py) → `.out.txt`, `.result.json`. Exact Fractions for the charge factors, mpmath 50 dps for energies. **14/14 checks; all five pre-registered predictions held.**
Probe only: no Lean, no content block, no row, nothing wired. Scope (a).

## 1. What was missing in #10962

#10962 kept the pair sum `Σ_{a≠b} Q_aQ_b` and listed the strand self-energy as missing because
"it needs a strand size". Under H-cell that is not so. H-cell already places each strand's charge
in the cell's 0s density, so a strand's size is the cell. One cloud of charge `Q` has electrostatic
energy `½Q²·I` and two uncorrelated clouds `Q_aQ_b·I`, with the **same** double integral
`I = ∫∫ρρ/|r−r'|`. The total is `½I·(ΣQ)²`, the energy of the nucleon's whole charge density.
No new length or parameter enters.

## 2. Two bookkeepings of the same H-cell density

| | charge factor n − p (ordered convention) | c-free ratio to ³He−³H | arm A (c = 1) | arm B (c³ = 3/2) | c-free × measured split |
|---|---|---|---|---|---|
| **(P)** pair only (#10962) | −2/3 | −3^{1/3}/3 = −0.4808 | −0.4558 MeV | −0.3982 MeV | −0.3672 MeV |
| **(T)** total density | **−1** (p: 1, n: 0) | **−3^{1/3}/2 = −0.7211** (cube −3/8) | **−0.6837 MeV** | **−0.5973 MeV** | **−0.5508 MeV** |

(T)/(P) = 3/2 exactly. The own-cloud part alone is `ΣQ²`: p 1, n 2/3, so it has the same sign as
the pair term and makes the neutron lighter. The ³He − ³H side is pair-only in both bookkeepings:
each proton's own-cloud energy sits on its own cell `R_1` and is already in `m_p`.

**What each means.**
* (P) books each strand's own-cloud energy to the strand. That is the QM-correct rule for a point
  quark (a single particle does not repel its own probability cloud). The u/d self-energy
  difference `−1/3` then still has to appear somewhere, and needs a strand length the corpus does
  not have.
* (T) books it to the nucleon, because under H-cell the strand has no smaller cell than the nucleon.
  This is the electrostatics of the charge density, the same object as the Cottingham elastic term
  (form-factor Coulomb energy). Its own-cloud piece is the Hartree self-interaction, which QM drops
  for a point particle.

Neither is adopted here, and the choice must not be made by which lands closer to data.

## 3. Comparison boundary (data only here)

* Literature QED part of m_n − m_p: −0.58 (GLR) / −1.00 (BMW 2015) / −1.30 (WCM) MeV.
* (T): both arms land **inside** the band; the c-free value −0.551 is 5 % short of its edge.
* (P): both arms and the c-free value are short of the whole band (#10962).

## 4. Effect on the n − p break

The strong flavour cell on record is `2E₀ ln q₀ = 0.8735` MeV (order zero, exponent 2 forced,
`NucleonSplitFullTower.markov_forces_K`; 2026-11-27 audit §4). With the c-free EM term:

| | EM (c-free) | total n − p | vs 1.2933 MeV | strong cell needs |
|---|---|---|---|---|
| (P) | −0.367 | 0.506 | 39 % | ×1.90 |
| (T) | −0.551 | **0.323** | 25 % | ×2.11 |

So the own-cloud term **does not close the n − p break; it moves the EM term into the literature
band and leaves the whole remaining gap on the strong cell's energy unit**, which is underived
(`2026-11-28-unit-localisation-np-deuteron.md`: none of the five units on record gives n − p). The
break is now localised to one open object: the unit multiplying the forced `2 ln q` flavour cell.

## 5. Not done

* No Lean: the identity `(ΣQ)² = Σ_{a≠b}Q_aQ_b + ΣQ²` and the ratio `−s/2` would extend
  `SharedCellCoulomb`; this container has no Lean toolchain, so nothing was written unverified.
* Magnetic term (−1/3 charge factor, needs a strand mass) not touched.
* Precision gates not run (`qou_substrate` not installed as a package; run with `PYTHONPATH`).

## 6. Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/np_em_total_density/np_em_total_density_probe.py
