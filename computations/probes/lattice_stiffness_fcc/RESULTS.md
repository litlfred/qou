# Results: quadrupole stiffness of deformed FCC clusters (dossier 1A/1C)

**Date:** 2026-12-14. Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md) (pushed before the code, addendum 1
before any deformation result). Issue #14458. Diagnostic only: nothing wired, no measured input, nothing tuned.
Run: `python3 computations/probes/lattice_stiffness_fcc/stiffness_probe.py` (about 10 min on 4 cores), output
[`stiffness.out.txt`](stiffness.out.txt), witness [`stiffness.witness.json`](stiffness.witness.json).

**Gate G0 passed.** The imported production functional, on production's closed shells, gives a_vol = 14.760050 and
a_surf = 15.926586 (production 14.76 / 15.93), and the deformed-cluster selection at the hole and β = 0 returns
production's own site sets (G0b).

## Headline

κ is (1/F(0))·d²F/dα₂², averaged over 64 offsets, axis-resolved, Lebedev-26 orientation average. Continuum
references from the proved shape factors: +4/5 for a surface functional, −2/5 for Coulomb. The ± is a post-hoc
least-squares standard error from each curve's residual scatter ([`uncertainty.py`](uncertainty.py)); the
residuals are shell oscillations, not white noise, so it is a lower bound.

| A | raw missing neighbours | missing tetrahedra | arm_4 bond (÷ a_surf A^(2/3)) | site-sum Coulomb | R = κ_arm4/κ_raw (prereg band) |
|---|---|---|---|---|---|
| 150 | +0.92 ± 0.06 | +1.08 ± 0.10 | +1.11 ± 0.23 | −0.42 ± 0.01 | 1.21 ("carries surface stiffness") |
| 166 | +0.45 ± 0.08 | +0.53 ± 0.13 | −0.04 ± 0.32 | −0.44 ± 0.01 | −0.08 ("insensitive") |
| 238 | +0.93 ± 0.06 | +0.35 ± 0.08 | +1.53 ± 0.27 | −0.42 ± 0.00 | 1.63 ("carries surface stiffness") |

1. **The narrowed port cap carries no surface energy at all.** Every site of every deformed cluster keeps at least
   3 neighbours (minimum degree 3 over all 13,248 clusters), so M_port = Σ(3 − min(3, deg)) ≡ 0 identically. This
   confirms the dossier's §4.4 worry for the per-nucleon cap "total share min(3, d)": as a bond count it is blind to
   the surface and to deformation.
2. **arm_4's full functional is not blind.** Its edge shares depend on the tetrahedra and octahedra around each edge,
   and it has face, tetrahedron, hinge and octahedron terms, so it does lose binding when the surface grows. Over all
   (β, axis) cells its change tracks the raw count with slope −0.79 to −1.39 MeV per missing neighbour, against
   E_s/M_raw(0) ≈ 0.98–0.99 MeV for a pure surface reading (correlation only −0.31 to −0.41). At A = 150 and 238 its
   curvature is at or above the raw count's.
3. **But the curvature is not resolved, so no stiffness can be read off.** For the bond functionals, the residual
   scatter about the fitted parabola (arm_4: 3.7–10.6 MeV) is as large as the quadratic signal at β = 0.25
   (0.7–18.8 MeV). arm_4's κ swings from +1.1 to −0.04 to +1.5 between neighbouring A, and the central differences
   at h = 0.1 and 0.2 disagree in sign. The raw count is better resolved but still moves with A (0.92, 0.45, 0.93):
   at these sizes the shell structure of the cluster survives the 64-offset average. The dossier's claim that the
   offset × orientation cubature turns the step functions into a smooth C₂(A) does not hold here at this cubature.
4. **The site-sum Coulomb is clean and close to continuum.** κ_C = −0.42 to −0.44 (continuum −0.40), isotropic
   to within 4 % across ⟨100⟩/⟨110⟩/⟨111⟩, residual scatter about 1 MeV against a 15–35 MeV signal. The site sum is
   about 5–10 % more deformation-favouring than the uniform ball.
5. **Anisotropy is not resolved for the bond functionals** (Δ = (κ⟨111⟩ − κ⟨100⟩)/κ_avg ranges over −0.5 to +25,
   inside the errors). For Coulomb, |Δ| ≤ 0.044: isotropic at these A, within the preregistered 0.1 band.

## MeV comparison (prereg item; the surface part is not resolved, see 3)

d²E/dα₂² in MeV: the lattice value is −d²B_arm4/dα₂² + Z(Z−1)/(A(A−1))·d²S/dα₂².

| A | lattice (surface + Coulomb) | Bohr–Wheeler, production E_s and site E_C | arm_4 `db_def` (added to binding) |
|---|---|---|---|
| 150 | 291.5 (498.6 − 207.0) | 163.8 | 81.9 |
| 166 | −269.4 (−17.0 − 252.4) | 155.8 | 77.9 |
| 238 | 534.8 (933.7 − 398.8) | 111.4 | 55.7 |

The Coulomb parts (−207, −252, −399) are solid and sit 5–10 % beyond Bohr–Wheeler's −(2/5)E_C (−196, −229,
−378). The surface parts are not resolved. Separately, arm_4's `db_def = (y20/2)·c2_bw·β²` has d²/dα₂² = c2_bw
= (2/5)E_s − (1/5)E_C, half the Bohr–Wheeler curvature, and it is added to binding, not subtracted. This
probe does not decide either point.

## What this says for gap 1

* The answer to the dossier's preregistration check is mixed. The port cap as a per-nucleon bond total has no
  surface sensitivity. arm_4's actual functional has some through its simplex and share terms, but at A = 150–238
  that sensitivity is buried in lattice shell noise of the same size as the deformation signal. A lattice-native
  C₂(A) from arm_4's bond functional cannot be read at these sizes with this cubature.
* The Coulomb half of a lattice stiffness is ready: the site sum gives a clean, isotropic κ_C ≈ −0.43.
* Not run, and named for the next step: a finer offset average (for example 8³ points) to see whether the bond
  scatter falls like 1/√N (cubature noise) or stays (shell structure), and the Cauchy–Crofton continuum limit σ_FCC
  as the noise-free reference.
