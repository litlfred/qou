# One density for the three radius-reading terms: the units fix exposes a strong-binding shortfall

**Date:** 2026-12-07 · **Source finding:** units analysis of the tetrahedron folding (2026-12-07, finding F1)
**Preregistration:** [`computations/probes/one_density_three_radii/PREREGISTRATION.md`](../../computations/probes/one_density_three_radii/PREREGISTRATION.md), committed alone first (`f04e62c12`), addendum for V5 committed alone before V5 ran (`cd1e4c31e`). Not blind: the inputs below were known.
**Probe:** [`one_density_probe.py`](../../computations/probes/one_density_three_radii/one_density_probe.py), witness `one-density-three-radii.witness.json`. mpmath 50 dps; g_Y by certified ball integration (python-flint `acb.integral`, radius < 1e-40); the shell term is float64-intentional, as in production.
**Nothing is wired.** No production number, content block or scorecard row changes. AME2020 is the comparison boundary only; no measured value is in any proof. Scope (a), Conditional comparison.

## 1. The defect

One production binding row reads R = c·λ̄_π·A^{1/3} (λ̄_π = ħc/m_π, CAL-3) with three different c:

| Term | Power of m_π | c in production |
|---|---|---|
| Coulomb (`coulomb_energy.coulomb_energy_mev`) | 1 (E_C ∝ α m_π/c) | q₀² = 1.2321 |
| Folded-Yukawa shell term (`nuclear_shell_term.ShellTerm`): well radius, Fermi depth, ħω | 2 | 1 |
| Pauli ladder (Conditional row, `pauli_ladder_conditional`) | 2 (a_kin ∝ m_π²/(m_N c²)) | c_fcc = 0.829003 |

These are three nuclear volumes for one nucleus (pion masses 113 / 140 / 168 MeV). The docstring of
`coulomb_isospin_channel.r_rms_cal3_conditional` still said "coefficient 1"; it returns c = q₀². Fixed on main in parallel (docstring only); this branch takes that version.

## 2. Literature first

- Helm 1956; Friedrich–Voegler 1982; Myers 1973: one diffuse density has several radii; the Coulomb radius is an rms-equivalent moment, larger than the half-density radius. Corpus form: Law H, [`2026-12-05-one-radius-law-two-moments.md`](2026-12-05-one-radius-law-two-moments.md).
- Krappe–Nix–Sierk 1979; FRDM (Möller, Nix, Myers, Swiatecki 1995): the density is a sharp sphere folded with a Yukawa of finite range. Corpus form: [`2026-12-05-surface-width-from-strand-pair.md`](2026-12-05-surface-width-from-strand-pair.md), FCC core folded with the strand-pair range λ̄_π/2 predicts c_eff(3) = 1.2423 against q₀² (0.83 %), with no anchor.
- Myers–Swiatecki droplet model: local-density kinetic symmetry energy, a_eff = a_kin(ρ_core)·g(A), g = (1/A)∫ρ(ρ/ρ_core)^{2/3}.
- Site-sum Coulomb (PR 12624, Coulomb thread): charges on the packed FCC sites at spacing (3/2)λ̄_π.

## 3. The one density

D_A = uniform core of radius c_fcc·λ̄_π·A^{1/3} folded with the unit Yukawa kernel of range λ̄_π/2. The production
shell well is already this profile with c = 1. Each term reads D_A once, and the differences between terms are
structure (which moment, sites or continuum), not separate c values:

* Coulomb: the exact self-energy of D_A (V4), or the same core on sites (V5, site sum);
* shell term: the well D_A/ρ_core, depth E_F(ρ_core) + B_pre/A, ħω at c_fcc;
* ladder: a_eff(A) = 11.6732·g_Y(A) (g_Y: 0.607 at A = 16, 0.731 at 56, 0.824 at 208).

## 4. Results (every scored row)

Binding: 2542 nuclides. Q_β⁻: 1009 transitions. Mirror: all 36 measured T = ½ pairs (A = 3 to 75).

| Variant | E_C(²⁰⁸Pb) | Binding mean / median | Ladder-row binding mean | Q_β⁻ median, production / ladder row | Mirror median (A ≥ 19) |
|---|---:|---:|---:|---:|---:|
| V0 production (q₀² / 1 / c_fcc) | 556.0 | **6.11 / 5.43 %** | 11.17 % | 129.5 / 69.2 % | 23.2 % (23.5) |
| V1 one c = c_fcc (ball) | 826.4 | 19.07 / 19.52 % | 24.07 % | 225.7 / 73.9 % | 14.2 % (13.7) |
| V2 one c = 1 | 685.0 | 12.33 / 12.05 % | 15.71 % | 168.0 / 74.5 % | 6.08 % (5.72) |
| V3 one c = q₀² | 556.0 | **6.07 / 5.28 %** | **8.13 %** | 130.9 / **69.2 %** | 23.2 % (23.5) |
| V4 one density (continuum) | 791.6 | 16.84 / 17.23 % | 20.23 % | 205.2 / 81.5 % | 2.66 % (2.62) |
| V5 one density (site sum) | 781.0 | 16.16 / 16.55 % | 19.54 % | 198.6 / 78.4 % | **1.83 % (1.47)** |

Signed binding error by band (production row), V0 → V5: A 2–16 −5.9 → −4.3 %; 17–56 −10.3 → −11.7 %; 57–150 −6.7 → −15.4 %; 151+ −3.1 → −17.5 %.

Post-hoc diagnostic (not preregistered): change only the Coulomb term and keep the production shell and ladder. The
binding mean is then 19.1 % (ball at c_fcc), 16.9 % (V4 Coulomb) and 16.2 % (site sum). That is the full V1/V4/V5
change, so **the binding change is the Coulomb term**; the shell term's change (13.6 to 15.1 MeV r.m.s.) nets out on the mean.

Predictions: P1 held (V1 worse by 13.0 points). P2 held (V4 mirror 2.66 % < 6 %). P3 failed (V4 binding +10.7 points,
not within 2). P4 failed (V4 ladder Q_β 81.5 % vs 69.2 %). P5 failed (g_Y rises monotonically, but its minimum is 0.488 at the lightest A, below 0.6).
P6 failed (shell term moves 15.1 MeV r.m.s. from c = 1 to c_fcc, not under 5). P7 failed (V5 mirror 1.83 % < 2.66 % held,
but binding is +10.1 points, not within 3). Sanity: V0 reproduces every production B_pred to 2e-5 MeV; the Coulomb
term scales exactly as 1/c and a_kin as 1/c² (to 3e-51).

## 5. What this settles

* **The three radii are not a harmless convention: they hide a compensation.** The density that the Coulomb data
  want (mirror pairs: 23.2 % → 1.8 %) raises E_C by about 40 % (²⁰⁸Pb 556 → 781 MeV), and the production strong part
  does not carry the extra binding. Production's 6.1 % binding mean rests on an undersized Coulomb. Read in units:
  the k = 1 Coulomb at c = q₀² absorbs a k = 0 strong-part shortfall that grows with A: about 1.4 points of B at A = 17–56, 8.7 at 57–150 and 14.4 above 150 (A ≤ 16 improves by 1.6).
* **The shortfall is now a number with a home.** At one density, the missing binding is ΔE_C = E_C(D_A) − E_C(q₀²)
  ≈ 0.40·E_C(q₀²), which is the strong-volume / extensive term question (bean qou-brng, brief 4). That work can now
  score against a Coulomb that fits the mirror data instead of one that compensates.
* **V3 (one c = q₀²) is the only shared convention that keeps the headline.** It changes binding by −0.04 points and
  improves the ladder-row binding (11.2 → 8.1 %), but it keeps the 23 % mirror error, because q₀² is the A = 3
  value of the Coulomb moment, not the bulk density.
* **The shell term depends on the density more than expected** (P6): 15 MeV r.m.s. between c = 1 and c_fcc, mostly
  through the Fermi depth (∝ 1/c²). It is not only a fluctuation term at this level.
* **The ladder's light band improves with one density** (ladder row A 2–16: −53.0 % → −26.7 %), through g_Y < 1 at light A.

## 6. What is not settled

* No convention is derived. c_fcc is the FCC packing reading; the strand-pair range is the owner-ruled premise
  `CrossingStrandBondRangeHypothesis`; q₀² is `CellFibreSteps` (Conditional, no instance).
* Wiring any variant as a Conditional row would need a Lean conjecture class "one density D_A for every radius-reading term" (none written; no row added here) and the owner's tap.
* The strong-part shortfall is measured here only as a difference against AME. No proof uses it.

## 7. Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python OMP_NUM_THREADS=1 \
      nice -n 15 python3 -u computations/probes/one_density_three_radii/one_density_probe.py V0_production   # one per variant, in parallel
    PYTHONPATH=computations:tools/qou-substrate/python \
      nice -n 15 python3 -u computations/probes/one_density_three_radii/one_density_probe.py                 # combine + diagnostic
