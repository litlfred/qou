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
