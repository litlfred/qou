# n − p EM term: the nucleon cell size and the strand size, as contact balls

**Date:** 2026-12-03 · **Issue:** #11082 · **Beans:** `qou-tcl1`, `qou-tcl3`
**Pre-registration:** [`PREREGISTRATION.md`](../../computations/probes/np_em_cell_and_strand/PREREGISTRATION.md), commit `c7a31222f`, before the probe.
**Probe:** [`np_em_cell_and_strand_probe.py`](../../computations/probes/np_em_cell_and_strand/np_em_cell_and_strand_probe.py) → `.out.txt`, `.result.json`. Exact Fractions for charges, mpmath 50 dps. **20/20 checks; P1–P6 held.**
**Lean:** [`QOU/Nuclear/NucleonContactGeometry.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NucleonContactGeometry.lean): geometry and charge algebra proved over a generic field; the contact hypothesis is the class `NucleonContactBall`, **no instance**.
**Builds on:** #10962 (H-cell), #11052 (own-cloud, factor 3/2), #10974 (self-energy needs a strand size), #11056 (the unit is α·m_π; only lengths are open).

## 1. The two open lengths

After #11056 the EM energy unit is not open. The n − p EM term depends on two lengths:

* **the nucleon's charge radius `R_N`.** H-cell sets it to the per-nucleon cell of the nucleus
  size law, `R_cell = c·λ̄_π`. On the FCC lattice (`FccContinuumPressureRadius`) that cell is the
  volume `d³/√2` a site owns, not the nucleon itself;
* **the strand's charge radius `r_s`**, which sets the self:pair integral ratio ρ. H-cell makes
  the strand cloud the nucleon cloud, ρ = 1 (#11052; #10974's r = ρ/2 = 1/2).

## 2. What the contact hypothesis gives (proved, given the hypothesis)

* Nucleon = FCC contact ball of radius `d/2`: `R_N³ = η·R_cell³`, `η = π/(3√2) = 0.74048`,
  so `R_N = 0.904700·R_cell` (`contact_ball_cube`, `packing_two_forms`).
* Strands = three equal balls touching each other and the nucleon sphere:
  `r_s = (2√3 − 3)·R_N = 0.464102·R_N` (`three_in_one`, `three_in_one_radius`).
* For uniform balls, self:pair ratio ρ = 12/5 at any radius (`contact_self_pair_ratio`), and the
  n − p energy is `−(11/30)·αħc/r_s` (`contact_strand_energy`).

The hypothesis itself is **not forced** by anything in the corpus. It is carried as
`NucleonContactBall` with no instance. Nothing here is Derived.

## 3. The grid (ratio to ³He − ³H is free of c in every cell)

| cell | strand | ratio to ³He−³H | × measured 0.7638 | arm c = q₀² | total m_n − m_p (strong cell 0.8735) |
|---|---|---|---|---|---|
| N0 H-cell | S0 point (P) | −0.48075 | −0.3672 | −0.3700 | 0.506 |
| N0 | S1 cloud = cell (T) | −0.72112 | −0.5508 | −0.5550 | 0.323 |
| N0 | S2 contact balls | −0.84866 | **−0.6482** | −0.6531 | 0.225 |
| N1 contact ball | S0 | −0.53139 | −0.4059 | −0.4090 | 0.468 |
| N1 | S1 | −0.79709 | **−0.6088** | −0.6134 | 0.265 |
| N1 | S2 | −0.93805 | **−0.7165** | −0.7219 | 0.157 |

N1 multiplies every ratio by `η^{-1/3} = 1.105339` exactly. Bold: inside the literature band
−0.58 … −1.30 MeV (GLR / BMW / WCM; comparison only).

## 4. Verdict

* **Scope (a), EM side.** Under the contact hypothesis the EM term lands in the literature band
  in three of four own-cloud cells, with no fitted parameter and independent of `c`. Which cell
  holds is a model choice (owner call), not settled by data.
* **Scope (b), the n − p break.** The EM term is negative in every cell (it makes the neutron
  lighter), so every cell that enlarges it lowers the total. With the strong cell `2E₀ ln q₀`
  the total falls from 0.323 to 0.157–0.265 MeV. **No length choice on the EM side closes
  m_n − m_p**; the strong-cell energy unit stays the bottleneck, now needing ×2.11 to ×2.30.
  Invariant: the sign of the EM charge factor (`Δ = −1/3` for pairs and for self).

## 5. What was found along the way

The first probe run had a factor-2 slip: an unordered pair carries `2f/r_rms` in the corpus's
`Z(Z−1)` normalisation. Two reproduction checks against #10962 and #11052 caught it, and it was
fixed before any result was used. The S2 rows were not affected.

## 6. Not done

* No row wired: there is no owner ruling on the contact hypothesis, and the result does not
  close n − p.
* The strand balls are taken uniform; a 0s (Gaussian) strand shape would change ρ (scope (a)).

## 7. Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/np_em_cell_and_strand/np_em_cell_and_strand_probe.py
    lean -DautoImplicit=false -s 65536 folio/quantum-observable-universe/lean/QOU/Nuclear/NucleonContactGeometry.lean

## 8. Owner ruling

2026-12-03 ~20:48Z, card answer: *"Keep as candidate, no adoption"*. `NucleonContactBall` stays without instance; nothing is wired. Recorded in `docs/coordination/owner-rulings.md`.
