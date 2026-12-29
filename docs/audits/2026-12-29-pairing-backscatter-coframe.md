# Pairing staggering from back-scatter and the coframe action

Date 2026-12-29. Thread "Derive pairing staggering for decay Q" (accuracy-map target 2). Scope (a):
this rule and these three arms only. Nothing is selected or wired. Preregistration (committed before
the first run): [`PREREGISTRATION.md`](../../computations/probes/pairing_backscatter_coframe/PREREGISTRATION.md).
Probe and witness: [`computations/probes/pairing_backscatter_coframe/`](../../computations/probes/pairing_backscatter_coframe/).
Lean: [`QOU/Nuclear/BackscatterCoframePairing.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/BackscatterCoframePairing.lean).

## Question

The owner asked to derive the rules from back-scatter and the coframe action, for the pairing
staggering between neighbouring nuclei. Odd-odd to even-even β Q is the worst class (median 12.5 %
on the production model, against 11.4 % for odd A).

## Literature

- Seniority and quasi-spin (Racah; Kerman 1961; Talmi): the odd-even gap is `GΩ/2`, independent of
  filling. Corpus Lean `QOU.Nuclear.QuasiSpinSeniorityStaggering` holds this; the coefficient `G(A)` is
  not derived (audit 2026-12-11).
- Odd-odd residual pn interaction: Gallagher and Moszkowski (1958), the Nordheim rules. Production
  carries a signed Nordheim shift `6 w_tet/A · (1 + σ_pn/3)`; the 6 and the 1/3 are chosen.
- Coframe: Heckenberger and Schmüdgen, the covariant first-order calculus `Γ₁` on quantum `SU(2)`;
  Majid (hep-th/0507271). In the corpus, the θ part of `dx = θx − xθ` is the quantum Casimir minus the
  vacuum, `c(a) = (q^{a+1} + q^{-a-1})/(q + q⁻¹) − 1`, acting through the total generator on commuting
  strands (`ThetaPartIsCasimir.lean`). Owner rulings: back-scatter is the bar image, round trip `q⁻²`.

## Rule R (the derivation)

A like pair closed by a cup–cap (back-scatter, Temperley–Lieb `e_i`) carries label 0 and pays no θ
cost. An open strand carries label 1 and pays `c(1)`. A proton and a neutron strand cannot cup (they
carry different flavour labels), so an odd-odd nucleus has two open strands that couple to label 0
or 2. Averaging over the two couplings with quantum-dimension weights gives identity I:

`[2] · (c̃(0) + [3] c̃(2)) = (1 + [3]) · c̃(1)²`, with `c̃(a) = q^{a+1} + q^{-a-1}` and `1 + [3] = [2]²`,

so the averaged odd-odd cost is the square of the one-strand factor. With unit `U`, odd A costs
`U c₁` and odd-odd costs `U(2c₁ + c₁²)`, and the odd-odd residual is `r = −Δ c₁`. Spin-resolved, the
singlet coupling gives `r/Δ = +2` and the triplet `r/Δ = 2 − c₂/c₁ = −0.679`.

At the proton `q₀`: `c₁ = 0.016316`, `c₂ = 0.043706`.

## Results

| Test | Prediction | Result |
|---|---|---|
| T1 identity I (exact, and Lean) | pass | **pass** |
| T2 measured `r/Δ` against `−c₁` | fail | **fail**: measured `r/Δ` is +0.377, +0.327, +0.246, +0.218 in bands A<40, 40–100, 100–150, ≥150 (n 44, 117, 128, 197) |
| T3 arm C1 against production B0 | fail | **pass** (a miss in our favour) |

T3, β Q over 1009 nuclei (median % error) and binding over 2548:

| Arm | all β Q | odd A | oo → ee | ee → oo | rms (MeV) | binding |
|---|---|---|---|---|---|---|
| B0 production (`−pu + Nordheim`) | 11.97 % | 11.43 % | 12.51 % (mean −0.468) | 14.17 % (mean +0.329) | 1.119 | 0.557 % |
| C1 rule R (`−pu(1+c₁)`, no Nordheim) | 11.75 % | 11.43 % | 11.16 % (mean −0.185) | 15.58 % (mean +0.024) | 1.071 | 0.555 % |
| C0 control (`−pu`, no Nordheim) | 11.84 % | 11.43 % | 11.18 % (mean −0.201) | 15.46 % (mean +0.041) | 1.072 | 0.555 % |

## Reading the result

- Most of the gain comes from removing production's chosen Nordheim shift (B0 → C0). The derived
  `c₁` term adds a little more (C0 → C1). So the honest claim is: the derived counting does better than
  the chosen shift, and the chosen shift over-binds odd-odd nuclei.
- The oo → ee class improves and the ee → oo class worsens in median, while both mean residuals move
  towards zero. The odd-odd mean residual is still −0.185 MeV.
- T2 shows a real attractive odd-odd residual in measured masses, falling with A, about 0.2 to 0.4 of
  the gap. Rule R does not supply it (it predicts a small repulsion). The C1 gain therefore most likely
  reflects cancellation against other model errors, not a complete pairing rule.
- The unit `pu = 3 w_tet/√A` is unchanged and remains a Reading.

## Check against PR 21588 (term completeness by sector)

PR 21588 shows a pair term has one factor per sector and no mixed one. In that picture proton and
neutron sit in one isospin sector, so the premise "p and n strands cannot cup" is part of rule R, not a
consequence of the sector theorem. The same PR's isospin-from-colour result (a pair bond at `q` is
`[2]/2` times the bond at 1) is a candidate route to a pn pair term and could supply the attractive
residual of T2. Not tested here.

## Open

- What supplies the attractive odd-odd residual (T2), derived rather than chosen.
- The unit `U(A)` (seniority coefficient `G(A)`), still a Reading.
- Whether to show C1 as a Conditional comparison column; that needs a compiled conjecture class and
  the owner's call.

## Part 2: the pn cup in isospin (owner card 2026-12-29, "Derive the pn attraction first")

Preregistration: [`PREREGISTRATION_PN.md`](../../computations/probes/pairing_backscatter_coframe/PREREGISTRATION_PN.md),
committed before the run. Probe `probe_pn.py`, witness `pairing-backscatter-coframe-pn.witness.json`.

**Correction to rule R.** In `IsospinFromColour.lean` (PR 21588) the nucleon bond is `[2]` times the
projector onto the isospin singlet of a p and an n strand. So a p strand and an n strand *can* cup, in
isospin. Rule R′ lets the two open strands of an odd-odd nucleus close with weight `w`; then
`r/Δ = 2w − (1 − w)c₁` (Lean `oddodd_residual_weighted`, lean-direct exit 0, no sorry). Two readings
fix `w` without fitting: D1, the Markov share of the singlet among pn and np, `w = 1/2` at every `q`;
D2, the singlet share of a ground state of isospin `T_c = |N − Z|/2`, `w = (T_c + 1)/(2T_c + 1)`.

| Test | Predicted | Result |
|---|---|---|
| T4, measured `r/Δ` against D1 = 0.992 | fail | **fail**: measured is 0.38, 0.33, 0.25, 0.22 of D1 by A band |
| T5, A < 60: `|N − Z| ≤ 2` against `≥ 4` | pass (ratio ≥ 1.3) | **pass**: medians 0.501 (n 39) and 0.336 (n 42), ratio 1.49 |
| T6, β Q with the D1 odd-odd term | fail | **fail**: median 16.54 % (C1 11.75 %); oo→ee 21.6 %, ee→oo 28.0 % |

**Reading.** The isospin cup gives the right sign of the residual and its rise towards N = Z (T5, the
Wigner-energy shape). It gives 2.6 to 4.5 times too much, and the shortfall grows with A. A full cup
needs the odd proton and the odd neutron in matching orbitals; in heavier nuclei they sit in different
shells. That orbital-matching factor is the missing piece. It is not derived here and was not fitted;
the measured ratio to D1 (0.38 → 0.22) is what it would have to supply.

Next candidates, none started: the overlap of two through-strands carrying different orbital labels
(a Markov-trace share over the shell's labels, which would bring an A-dependence through the shell
capacity), and the spin channel of the T = 0 pair (the deuteron pair is a spin triplet).

## Part 3: orbital matching for the pn cup (owner card 2026-12-29 19:15Z)

Preregistration: [`PREREGISTRATION_ORBITAL.md`](../../computations/probes/pairing_backscatter_coframe/PREREGISTRATION_ORBITAL.md),
committed before the run; it declares in advance that the ratio to D1 had been seen to track `A^{-1/3}`
(1.18, 1.36, 1.25, 1.29 times `A^{-1/3}`), which no reading uses. Probe `probe_orbital.py`, witness
`pairing-backscatter-coframe-orbital.witness.json`. Labels are harmonic-oscillator major shells.

| Band | n | measured | same-shell share | O1 median (mean) | O3 median (mean) |
|---|---|---|---|---|---|
| A<40 | 44 | 0.377 | 0.75 | 0.992 (0.740) | 0.152 (0.140) |
| 40–100 | 117 | 0.327 | 0.56 | 0.992 (0.544) | 0.051 (0.035) |
| 100–150 | 128 | 0.246 | 0.40 | −0.016 (0.385) | −0.016 (0.010) |
| ≥150 | 197 | 0.218 | 0.31 | −0.016 (0.296) | −0.016 (−0.001) |

Both readings **fail**, as predicted. O1 (same major shell) is all-or-nothing per nucleus, so its medians
jump between 0.99 and −0.02. O3 (same orbital label) is far too small.

**Diagnostic, not preregistered.** Measured `r/Δ` split by whether the odd p and odd n share a major shell:

| Band | same shell (n, median) | different shells (n, median) |
|---|---|---|
| A<40 | 33, 0.477 | 11, 0.215 |
| 40–100 | 65, 0.350 | 52, 0.324 |
| 100–150 | 51, 0.251 | 77, 0.240 |
| ≥150 | 61, 0.210 | 136, 0.223 |

The oscillator shell matters in light nuclei and not at all from A ≈ 40 on, where the spin-orbit force
mixes oscillator shells. So oscillator major shells are not the label the pn cup needs in heavy nuclei.
The attraction in heavy nuclei is about 0.22 Δ whether or not the shells match, which points to a smooth,
label-blind suppression rather than a matching rule. Open; not derived; nothing fitted.

## Part 4: spin channel and spin-orbit j-shell labels

Owner card (19:17Z) chose j-shell labels; the spin channel was run as the card's backup option under the
standing rule of 2026-12-06. Preregistrations
[`PREREGISTRATION_SPIN.md`](../../computations/probes/pairing_backscatter_coframe/PREREGISTRATION_SPIN.md) and
[`PREREGISTRATION_JSHELL.md`](../../computations/probes/pairing_backscatter_coframe/PREREGISTRATION_JSHELL.md),
both committed before the run. Probe `probe_spin_jshell.py`, witness
`pairing-backscatter-coframe-spin-jshell.witness.json`.

**Spin channel (T8, T9).** S1 (T = 0 pair as spin triplet, `w = ½[3]/[2]²`) predicts 0.743; S2 (cup in
both spin and isospin, `w = ½/[2]²`) predicts 0.233. Measured 0.377, 0.327, 0.246, 0.218. S1 fails
everywhere; S2 fails only in the A<40 band (off by 0.144) and is within 0.1 in the other three (off by
0.094, 0.013, 0.015). Both are A-independent, so neither explains the fall with A. Caveat: in a nucleus a
spin-singlet, isospin-singlet pair needs odd orbital motion; S2 is a statement about strands only.
β Q with the S2 term (T9): median 11.93 % (C1 11.75 %, production 11.97 %); oo→ee 12.39 %, ee→oo 13.81 %.
Fails the preregistered bar (must beat C1 on both), as predicted, but it is the only arm so far that
improves ee→oo on production (14.17 → 13.81 %) without spoiling oo→ee.

**j-shell labels (T10).** J1 (same spin-orbit major shell) and J3 (same j-subshell) both fail as
predicted (all-or-nothing medians). The measured split by label:

| Band | J1 same / different (median r/Δ) | J3 same / different |
|---|---|---|
| A<40 | 0.477 (33) / 0.215 (11) | 0.513 (18) / 0.281 (26) |
| 40–100 | 0.373 (61) / 0.293 (56) | 0.437 (24) / 0.308 (93) |
| 100–150 | 0.218 (58) / 0.283 (70) | 0.221 (1) / 0.248 (127) |
| ≥150 | 0.138 (29) / 0.242 (168) | — (0) / 0.218 (197) |

The preregistered side prediction (split ≤ 0.05 for A ≥ 100) **fails, the other way round**: in heavy
nuclei sharing a spin-orbit shell goes with a *smaller* residual (0.138 against 0.242 at A ≥ 150). Below
A ≈ 100, sharing a j-subshell raises it by about 0.13 to 0.23, the Nordheim/Brennan–Bernstein pattern.
In heavy nuclei the odd p and odd n almost never share a j-subshell (1 of 325), yet the residual stays at
about 0.22 Δ. So the heavy-nucleus attraction is not carried by any shell-label match. Open.

**Summary of the pn attraction so far.** The isospin cup gives the sign and the N = Z rise. Its size is
right only for a spin-and-isospin cup (S2) in nuclei above A ≈ 40, and nothing tested here gives the
larger value in light nuclei except shell matching, which fails as a rule because it is all-or-nothing.

## Part 5: backup readings B1 (surface strands) and B2 (S2 + shared j-subshell)

Run under the standing backup rule. Preregistration
[`PREREGISTRATION_BACKUPS.md`](../../computations/probes/pairing_backscatter_coframe/PREREGISTRATION_BACKUPS.md),
committed before the run; probe `probe_backups.py`, witness `pairing-backscatter-coframe-backups.witness.json`.

| Band | measured | B1 (`w = ½ s(A)`) | B2 | B2 on shared j-subshell: predicted / measured (n) |
|---|---|---|---|---|
| A<40 | 0.377 | 0.901 | 0.233 | 0.992 / 0.513 (18) |
| 40–100 | 0.327 | 0.760 | 0.233 | 0.992 / 0.437 (24) |
| 100–150 | 0.246 | 0.677 | 0.233 | 0.992 / 0.221 (1) |
| ≥150 | 0.218 | 0.618 | 0.233 | — (0) |

Both fail, as predicted. B1 falls with A (ratio 0.69 from the first band to the last; measured 0.58) but is
2.4 to 2.8 times too large. B2 reduces to S2 wherever the subshell is not shared, and on a shared subshell
the full cup is about twice the measured value. β Q (T12): B1 14.37 %, B2 12.05 % (C1 11.75 %); both fail.

**Where the pn attraction stands after five rounds.** Sign and N = Z rise: from the isospin cup. Size
above A ≈ 40: S2, the cup closed in spin and isospin, within 0.1 with no fitted constant. Light nuclei
and shared subshells sit about halfway between S2 and the full isospin cup; no rule tested gives that.
