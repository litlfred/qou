# Preregistration: does the skein Q-value track the measured β⁻ Q-value?

Written 2026-12-26, before the probe first ran. Owner card 2026-12-26 ("2: Test why it is flat").
Scope (a): a measurement only. Nothing is wired, fitted or selected.

## Literature and prior work

- Corpus: `computations/spectral_decomposition_qvalue_d.py` (the scored D producer, six decays);
  `docs/audits/2026-12-13-qvalue-q-weighted-stage-convention-d-prereg.md` (the q-weighted stage
  under D: +99 % to −98.5 %, no single sign); `computations/probes/qvalue_skein_ordering_sensitivity/`
  (`Q_bare` moves by up to 17 % with the nucleon ordering, so the ordering is an unstated choice);
  `computations/probes/composite_beta_error_split/` (for the binding-difference route, 99 % of the
  squared error is the binding difference, dominated by the asymmetry term).
- None of these looks beyond the six benchmark decays. Whether the route tracks Q at all across
  the chart has not been measured.
- External: the β⁻ Q-value is the atomic mass difference; its systematics across the chart are the
  asymmetry and Coulomb terms of the mass formula (Weizsäcker; Bethe–Bacher). The probe uses their
  **shapes only**, never fitted coefficients.

## Object

`Q_bare(Z,N) = |ln P(Z+1,N−1) − ln P(Z,N)| · (ħ_q/ln q) · m_e/3`, exactly as the producer computes
it: convention D (`z = q³/(q²+1)`), proton pin, second-row readout, crossing coefficients
pp (1,0), nn (1,−h), pn (1,−h/2), protons-first ordering, mpmath 70 dps. Because the `T(1,d)`
commute, `M_i` depends only on how many protons and neutrons follow `i`; the probe uses that to
build `M_i` from powers, and must reproduce the producer's `delta_ln_P_D` for the six benchmarks to
better than `1e-40` before anything else is reported.

Side column (reported, never used for the decision): neutrons-first ordering.

## Population (fixed in advance)

Every AME2020 entry in `library/ame-2020/values.json` with `estimated = false`,
`beta_decay_energy_keV > 0`, `Z ≥ 1` and `N ≥ 2` (the daughter keeps a neutron).
`Q_exp` is that entry's `beta_decay_energy_keV`.

## Shape variables (no coefficients)

- `x_a = (N − Z − 1)/A`: the change in `(N−Z)²/A` under `(Z,N) → (Z+1,N−1)`, divided by 4.
- `x_c = Z/A^{1/3}`: the change in `Z(Z−1)/A^{1/3}`, divided by 2.

## Hypotheses and decision rules

Spearman rank correlation `ρ` (average ranks for ties), computed in mpmath.

- **H1 (tracks Q).** `ρ(Q_bare, Q_exp)`. `≥ 0.5`: tracks. `< 0.2`: flat. Otherwise weak.
- **H2 (carries the asymmetry or Coulomb shape).** `ρ(Δ, x_a)` and `ρ(Δ, x_c)` with
  `Δ = ln P(daughter) − ln P(parent)` (signed). Passes if either `|ρ| ≥ 0.5`.
- **Reference (sanity, not a hypothesis).** `ρ(Q_exp, x_a)` is reported, to show the shape
  variable itself does track the data.

Reading fixed in advance:
- H1 fails and H2 fails: the skein log-ratio carries neither the size nor the shape of the Q-value;
  the route cannot be repaired by a scale or shell factor.
- H1 fails and H2 passes: it carries the right shape but the map to MeV (absolute value, scale,
  sign) is wrong; a normalisation follow-up is worth doing.
- H1 passes: the six-decay miss is a small-sample or shell effect, not a structural one.

Also reported, without a rule: median `Q_bare/Q_exp` in bins A < 20, 20–59, 60–149, ≥ 150.
