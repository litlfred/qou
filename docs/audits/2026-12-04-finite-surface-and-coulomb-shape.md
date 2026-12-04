# Finite nuclear surface from the pion range, and the Coulomb shape above Z = 8

Date: 2026-12-04. Bean `qou-jn4w` (stays open). Follows PR #11271
(`docs/audits/2026-12-04-shell-and-coulomb-attribution.md`, D1–D8). Preregistrations:
`computations/probes/shell_coulomb_attribution/PREREGISTRATION.md` (addendum D9, commit
e3596b67c, pushed before the run) and `computations/probes/coulomb_nodeless_shape/PREREGISTRATION.md`
(D10, pushed before the run). Both are diagnostics. **No production term, content block or number
changes.** AME2020 is the comparison boundary only.

## Literature

- Folded-Yukawa single-particle potential: Bolsterli, Fiset, Nix, Norton (1972); Möller & Nix
  (1981); Möller, Nix, Myers, Swiatecki, FRDM (1995). A sharp uniform sphere folded with a
  normalised Yukawa kernel; the range a = 0.8 fm is fitted.
- Woods–Saxon diffuseness a_WS ≈ 0.65 fm, 10–90 % thickness t ≈ 4.39 a_WS ≈ 2.4 fm
  (Bohr–Mottelson vol. 1, §2-4); Hofstadter's charge thickness ≈ 2.3 fm.
- Strutinsky with a finite well: the continuum is discretised in a box (Brack et al. 1972).
- Charge densities beyond 0p fill orbitals with radial nodes, 1s0d, 1p0f (de Vries, de Jager,
  de Vries 1987).

## D9. Folded-Yukawa well at the pion range

Probe `computations/probes/shell_coulomb_attribution/folded_yukawa_probe.py`, witness
`shell-coulomb-attribution-folded-yukawa.witness.json`. Shape: the production ball
R = λ̄_π A^{1/3} folded with the unit Yukawa kernel of range λ̄_π (closed form in the
preregistration). Depth V₀ = E_F + S̄(A): E_F = 24.09 MeV at the production density
ρ = 3/(4π λ̄_π³) = 0.0844 fm⁻³, S̄ = mean production B/A at A (5.18 MeV at A = 208, so
V₀ = 29.26 MeV). Box R + 8 λ̄_π, l ≤ 16, Strutinsky γ = 1.2 ħω(A), M = 2, as D7/D8.

**Baseline moved.** On today's main (F1 layer fold, corpus Coulomb) the heavy-band (A > 40)
detrended RMS is 12.68 MeV, not the 10.31 MeV of #11271, and the light band (16 ≤ A ≤ 40) is
9.37 MeV. The comparisons below are against the new baseline.

| case | δE at 28, 50, 82, 126 (ħω, A = 208) | closures at A = 208 | heavy RMS | light RMS | ²⁰⁸Pb δB |
|---|---|---|---|---|---|
| D9a, no l·s | +1.15, +1.60, +0.93, −1.29 | 2, 8, 18, 20, 34, 40, 58, 70, 92, 112 | 12.68 → 19.36 | 9.37 → 57.05 | +1.8 MeV |
| D9b, corpus C = −(q₀ − 1) | +0.11, +0.02, −1.41, **−1.26** | 2, 8, 14, 20, 28, 40, 50, 70, 82, 112 | 12.68 → 25.31 | 9.37 → 65.42 | +13.4 MeV |

- **P9 holds.** The 10–90 % thickness at A = 208 is 4.64 fm, against the literature 2.4 fm
  (×1.93). The pion range λ̄_π = 1.41 fm is about 1.8 times the fitted folded-Yukawa range
  0.8 fm, and the tail e^{−r/λ̄_π} is correspondingly too slow.
- **P10 holds.** Without l·s the folded well worsens both bands.
- **P11 fails, in an informative way.** With the corpus C the finite surface does what neither
  end of D7/D8 did: 82 and **126 are now shell minima** (δE = −1.41, −1.26 ħω) and 28, 50, 82
  appear as closures at A = 208. But 28 and 50 lose their minima (+0.11, +0.02 ħω), and both RMS
  bands get much worse. Not adopted.
- **Why both bands blow up: the well is too shallow to hold the nucleons.** (Post-run diagnostic, not preregistered.) Counting bound levels
  (E < 0) per species: 10 at A = 20, 20 at A = 40, 70 at A = 100, 112 at A = 208. So at A = 208
  the 126 neutrons already run 14 levels into the box continuum, and lighter nuclei sit at the
  edge. Strutinsky smoothing over box states is not meaningful there (the light band jumping to
  57–65 MeV is that failure, not physics). The shallow depth comes from the production density:
  ρ = 0.084 fm⁻³ is about half the saturation density 0.16 fm⁻³, so E_F is 24 MeV instead of
  about 37 MeV. This is the same r₀ = λ̄_π problem #11271 flagged (radius about 16 % large,
  volume about 1.6 times large), seen from the single-particle side.

Scope (a): the pion-range fold gives a surface about twice too thick, and with the corpus density
the well does not bind a heavy nucleus. The finite thickness is the right direction for 126
(Conditional on the C premise and on the bond-range premise, which is on a card), but no number
here is usable until the radius law is derived. Open: (1) the corpus radius law (r₀ against
λ̄_π, `coulomb-pshell-wired` arc), which fixes both the depth and the surface; (2) a
continuum-safe smoothing (Kruppa 1998) before any finite-well shell energy is scored.

## D10. Nodeless q-Bessel Coulomb shape for Z = 9..50

Same construction as the wired p-shell f(Z) (ν = l + ½, Hahn–Exton J_ν on the 1/q₀ lattice,
n = 0), extended by filling the nodeless orbitals 0d, 0f, 0g, 0h in order of l, 2(2l + 1) each.
Probe `computations/probes/coulomb_nodeless_shape/coulomb_nodeless_shape_probe.py`, witness
`coulomb-nodeless-shape.witness.json`.

- f(Z) falls monotonically from 0.5200 (Z = 2) through 0.5088 (Z = 8), 0.4990 (Z = 20), 0.4907
  (Z = 40) to 0.4884 (Z = 50). It stays 5–12 % above the imported ball 0.4648 at every Z, i.e.
  every Coulomb energy rises by that much against production.
- Mirror displacement energies (production radius, comparison only):

| mirror pair | AME2020 (MeV) | ball | nodeless | ball error | nodeless error |
|---|---|---|---|---|---|
| ¹⁷O/¹⁷F | 3.543 | 3.803 | 4.094 | +7.3 % | +15.6 % |
| ²⁹Si/²⁹P | 5.725 | 5.569 | 5.974 | −2.7 % | +4.4 % |
| ³⁹K/³⁹Ca | 7.307 | 6.848 | 7.248 | −6.3 % | −0.8 % |
| ⁴¹Ca/⁴¹Sc | 7.278 | 7.089 | 7.500 | −2.6 % | +3.1 % |

- **P12 failed**, because my bound was wrong, not the probe: I predicted 0.4648 < f < 0.5, taking
  0.5 (thin shell) as an upper limit. It is not one for a diffuse density; f > 0.5 for Z ≤ 18.
- **P13 failed in the mixed direction.** The nodeless shape is better at A = 39 and worse at
  A = 17, 29 and 41; mean absolute error 4.7 % (ball) against 6.0 % (nodeless). There is no
  clean improvement to claim, and choosing it for A = 39 would be selection against the target.
- **P14 holds (scope).** The nodeless filling disagrees with the oscillator order past Z = 8 (1s
  enters with 0d). The corpus construction has no radial-node rule, so it cannot be wired above
  Z = 8 until one is derived. The ball stays the stated import above A = 16.

Consistent with #11271: the Coulomb shape moves binding by under 1 % and is not where the binding
error is. The open item is the radial-node rule for the q-Bessel shells.

## Related

- #11260 (merged): the extensive strong deficit is volume-shaped and per-contact; W6 supplies its
  volume part. Open PR #11330 (Lean, sorry-free) bounds strand-pair routings at 3A/2 merges
  against the ceiling 3A − 1, so W6's doubled budget is many-body routing, not more pair bonds.
  Once #11330 merges, the #11260 audit should cite it.
- The depth failure in D9 and the r₀ = λ̄_π radius in #11271 are one open item: the corpus
  radius law.

## D11. Labelled diagnostic: continuum-safe smoothing and the radius (owner card 2026-12-04)

Owner card choice *"Yes, as a labelled diagnostic"* on "Run the soft-surface test at a fitted
radius to see if radius alone fixes it?". Probe `kruppa_radius_probe.py`, witness
`shell-coulomb-attribution-kruppa-radius.witness.json`, preregistered (addendum D11, D11c added
before the full run). D9b geometry with Kruppa's (1998) continuum-safe Strutinsky: the smoothed
free-box levels are subtracted. Heavy baseline 12.68 MeV, light 9.37 MeV. **Nothing is wired;
D11b uses a fitted radius and is a Reading.**

| case | r₀ (fm) | δE at 28, 50, 82, 126 (ħω, A = 208) | bound levels A = 208 | heavy RMS | light RMS | ²⁰⁸Pb δB |
|---|---|---|---|---|---|---|
| D11a production | 1.414 (λ̄_π) | +0.07, −0.35, −0.71, +0.46 | 112 | 13.62 | 9.40 | +1.2 MeV |
| D11b fitted (Reading) | 1.200 | +0.46, +0.17, +0.10, −3.06 | 106 | 14.18 | 9.91 | +14.8 MeV |
| D11c corpus FCC packing | 1.172 | +0.52, +0.26, +0.27, −3.81 | 96 | 14.84 | 9.98 | +17.7 MeV |

- **P15 holds.** The continuum-safe smoothing removes the D9 blow-up (light band 57–65 → 9.4 MeV),
  so that part of D9's failure was the method. The heavy band is still slightly worse (13.62).
- **P16 and P17 fail.** A smaller radius does not help: the heavy RMS rises (14.18 fitted,
  14.84 FCC), 126 becomes strongly bound but 28, 50 and 82 lose their minima. So **the radius
  alone does not fix the shells, and a fitted radius is worse than today's production**
  (owner question "if fitted, is it no worse than current?": no).
- **What it points to (post-run reading).** The number of bound levels at A = 208 *falls* as the
  radius shrinks (112 → 106 → 96), although the depth rises. With a 1.41 fm fold the surface
  is a large fraction of a small nucleus, so the well loses volume faster than it gains depth;
  in every case 1,856–2,430 of the 4,968 proton/neutron species have more nucleons than bound
  levels. The pion-range surface (now the named premise `CrossingStrandBondRangeHypothesis`,
  PR #11342) is the binding constraint, not r₀. A surface about half as thick (the fitted
  folded-Yukawa 0.8 fm) is what the literature uses; the corpus has no derived reason for a
  shorter range. Open: does the bond range per crossing strand shrink with the number of
  strands crossing (`strands_compose`: k strands give range λ̄_π/k), and is k = 2 forced at the
  surface? That would give 0.71 fm without a fit. Not tested here.

## D12. Surface range λ̄_π/2 from production's strand-pair bond rule

Preregistered (addendum D12, written after D11; disclosure there). Production bonds use one
conjugate strand pair (p = 2, `portCap_two_eq_cap3Strand`). Under the owner-ruled
`CrossingStrandBondRangeHypothesis` (PR #11342, merged), `strands_compose` gives a two-strand bond
the range λ̄_π/2 = 0.707 fm. No constant is chosen. Probe `two_strand_range_probe.py`, witness
`shell-coulomb-attribution-two-strand-range.witness.json`; Kruppa smoothing, corpus C, depth
rule as D11.

| case | r₀ (fm) | δE at 28, 40, 50, 82, 126 (ħω, A = 208) | bound levels A = 208 | heavy RMS | light RMS | ²⁰⁸Pb δB |
|---|---|---|---|---|---|---|
| D12a production | 1.414 | **−0.13, +0.09, −0.56, −1.06, −0.96** | 126 | 12.68 → 14.81 | 9.37 → 9.26 | +10.2 MeV |
| D12b corpus FCC | 1.172 | +0.19, −0.37, −0.21, −0.76, −1.27 | 112 | 12.68 → 14.23 | 9.37 → 10.41 | +10.2 MeV |

- **Surface thickness 2.31 fm** at A = 208, against Hofstadter's 2.3 fm and the Woods–Saxon
  2.4 fm. No fit: it follows from the ruled bond range and the production p = 2 rule.
- **D12a gives the spin-orbit magic pattern at A = 208:** 28, 50, 82 and 126 are all shell
  minima and the oscillator closure 40 is not. No earlier case (D4–D11) did this without a
  scanned constant. This was *not* a preregistered prediction for D12a (P19 was stated for
  D12b), so it is reported as observed. The well also binds exactly 126 levels at A = 208.
- **P18 fails.** Adding the shell energy at coefficient 1 still raises the heavy RMS
  (12.68 → 14.81 MeV). ²⁰⁸Pb gains 10.2 MeV against the 3.5–6.3 MeV magic underbinding found in
  #11271, so the shell energy is about twice too large where it is right in sign. Candidate
  reasons, untested: the depth rule (E_F at the production density), the Strutinsky width, or
  shell structure already partly present in the layered F1 placement.
- **P19 fails.** At the FCC radius 28 is not a minimum.

Status: the shell *pattern* and the surface *thickness* come out of corpus objects at the
production radius, Conditional on `CrossingStrandBondRangeHypothesis` and on the C premise of
`RadialSpinOrbitReductionHypothesis`. The shell *energy* does not yet improve the binding table,
so nothing is wired. Note (thread "Test the nuclear binding conjectures", PR #11366): if the
port-cap rule in production changes (geometric mean → min), the baseline here moves and D9–D12
should be rerun.

## D13. Is the D12 shell energy twice too large? No: production already carries shell structure

Preregistered (addendum D13). Probe `redetrend_shell_probe.py`, witness
`shell-coulomb-attribution-redetrend.witness.json`. D12a geometry exactly; the four-term smooth
basis is refitted with the shell energy present.

- **Literature.** Strutinsky shell corrections for ²⁰⁸Pb are about −10 to −14 MeV (Brack et al.
  1972; Möller et al. 1995). D12a gives −10.2 MeV, inside that range. The "twice too large" in D12
  compared it with D1's magic dip, which is not like for like.
- **P20 fails.** Re-detrended heavy RMS 12.68 → 14.45 MeV (light 9.37 → 9.25). Absorbing the smooth
  part (mean δB = −3.0 MeV) is not what goes wrong.
- **P21 fails, and shows why.** Magic-distance bins of the detrended residual on *today's* main
  (mean residual B_pred − B_AME, MeV, at magic distance 0 and ≥ 4):

| | Z, d = 0 | Z, d ≥ 4 | N, d = 0 | N, d ≥ 4 |
|---|---|---|---|---|
| main, no shell term | +1.68 | −2.21 | −1.93 | +0.03 |
| with D12a shell term | +5.80 | −3.05 | +2.69 | −0.84 |

  D1 (#11271, radial placement) found magic nuclei *underbound* by 3.5 MeV (Z) and 6.3 MeV (N).
  On today's main, after the tetrahedral-layer fold with F1 fill (owner rulings 2026-12-04),
  magic-Z nuclei are already **overbound** by 3.9 MeV against their neighbours and magic-N nuclei
  are underbound by only 2.0 MeV; ²⁰⁸Pb sits at +11.1 MeV before any shell term. So the layered
  placement already carries most of the shell binding, and a Strutinsky term on top counts it a
  second time. That is the doubled count, not the size of δE.

Consequence: a shell term can be wired only if it *replaces* the shell structure the layer fold
already induces, not on top of it. The baselines in D9–D12 (12.68 MeV) all include the layer
fold, so their "worse" verdicts are partly this double count. Open: separate the layer fold's
shell energy from its smooth part (e.g. the same Strutinsky average applied to the placement
energy itself), so the two can be compared on one footing. Nothing wired.

Coordinator lead (centre average E_Z, PR #11420): checked structurally, not applicable; the shell
sum counts each (n, l, j, m) state once per species and has no doubled word W†W.

## D14. Removing the double count: radial placement plus the shell term (owner: "fix")

Preregistered (addendum D14). Probe `radial_plus_shell_probe.py`, witness
`shell-coulomb-attribution-radial-plus-shell.witness.json`. Both placements evaluated here with the
production pieces (strong part minus corpus Coulomb); 2,484 measured nuclides with A ≥ 16.

| model | detrended heavy RMS (MeV) | mean abs. error | magic dip Z (MeV) | magic dip N (MeV) |
|---|---|---|---|---|
| production (layer fold, F1) | 12.68 | 30.69 % | +3.90 (overbound) | −1.97 |
| radial placement | 10.31 | 30.03 % | −4.31 | −7.88 |
| **radial + D12a shell term** | **9.73** | 30.31 % | **+0.65** | −2.38 |
| layer fold + shell term (double count) | 14.45 | 30.97 % | +8.86 | +3.53 |

- **P22 holds:** radial + shell has the lowest detrended heavy RMS of the four (9.73 against 12.68).
- **P23 holds:** mean error 30.31 % against production's 30.69 % (radial alone is 30.03 %).
- **P24 fails narrowly:** the Z dip falls from 3.90 to 0.65 MeV, but the N dip is 2.38 against 1.97.
- Reading: the shell term does on the radial placement what the layer fold does by placement,
  and does it better (RMS 9.73 vs 12.68), with magic-Z binding almost exactly right. On top of the
  layer fold it double counts (14.45).

Status: the shell term is Conditional on `CrossingStrandBondRangeHypothesis` (range λ̄_π/2 via
`StrandPairBondRange.pair_range`) and on the C premise of `RadialSpinOrbitReductionHypothesis`.
Method choices, not fitted to this table: Strutinsky width 1.2 ħω and order M = 2 (standard,
Brack et al. 1972), Kruppa continuum subtraction, depth E_F + S̄ from production. Switching
production back to the radial placement reverses the 2026-12-04 layer-fold ruling, so it is put
to the owner on a card. Nothing wired here.

## Wiring (owner card 2026-12-04 19:34Z, "Switch, as a Conditional row")

Production now places nucleons radially (`build_fcc_shell_ordering(layers=False)` is the default
again) and adds the shell term of `computations/nuclear_shell_term.py` to `B_pred_MeV` for A ≥ 16
(column `B_shell_MeV`). The reason is the derivation, not the score: the layer fold builds shell
closures into the placement, so a shell energy on top of it counts the shell twice (D13); radial
placement has none of its own, so the shell enters once (D14).

Changes from the D14 probe: the depth uses the nucleus's own pre-shell binding
(radial strong part minus corpus Coulomb) instead of the mean production B/A at A, so the term
never reads production; ħ²/m uses the predicted proton mass instead of CODATA m_p. Lean:
`QOU.Nuclear.FoldedYukawaShellTerm.ShellTerm` (no instance; `range_pair`, `spinOrbit_eq`,
`deltaB_swap`, `binding_sub_place` proved), `conj:folded-yukawa-shell-term`.

Impact (reported, not the reason): on the 2,542 measured nuclides the production binding mean
error goes 30.37 % → 30.01 %; on the 2,484 with A ≥ 16 the detrended heavy RMS goes
12.68 → 9.76 MeV and the magic-Z dip +3.90 → +0.69 MeV (N dip −1.97 → −2.32 MeV).
δB_shell(²⁰⁸Pb) = 10.16 MeV. Measured with the corpus Coulomb cell c = 1 (PR #11344 not on main).
