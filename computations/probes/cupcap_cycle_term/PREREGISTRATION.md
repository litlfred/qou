# Relabelling-averaged triangle (K3) cup–cap term, preregistration

Written and committed before any averaged number is computed. Bean qou-brng; derivation in
`docs/audits/2026-12-11-cupcap-cycle-term.md` (PR 13472). Owner, 2026-12-11 10:12 ET: "see corpus on braid
averaging techniques".

## Corpus technique adopted (no new choice)
The relabelling average of `docs/audits/2026-12-05-braided-averaging-connected-channel.md` (bean qou-3q7t),
`computations/probes/braided_averaging/PREREGISTRATION.md`: the trace is conjugation invariant, so only the
part of the rule that depends on how the A identical-type nucleons are labelled is averaged, over the A!
labellings v, with
* primary weight μ(v) = q^{2ℓ(v)} / [A]_{q²}! (Poincaré/Mallows, the q-divided-power denominator, owner
  ruling 2026-12-04: averaging must be divided-power friendly);
* arm (u): uniform μ(v) = 1/A!.
Here the labelling dependence is which nucleon sits in the middle of the K3 route (the exact result: the
ratio is d⁻³ R(c_mid)). Arrangement v of the reference order (proton(s) first: ³H = p n n, ³He = p p n) has
inversion length ℓ(v). The averaged ratio is Σ_v μ(v) d⁻³ R(c_mid(v)) (the trace is linear: average the
word, not the logarithm). B = −E0_tower · ln(ratio), E0 from `gg-hadron-datum-table.witness.json`.

## Not averaged
Over versus under transport is the mirror q ↔ q⁻¹ on the bond (Y_under = Y_over with q ↔ q⁻¹ on the
e₁e₂ terms). By the owner's 2026-12-05 tap ("Record findings, adopt nothing", one-ordering sign bits) the
relative orientation χ is an open bit. Both are reported, neither is chosen.

## Predictions (scored after the run; AME enters only here)
P0. Bare cells: B = 3 E0 ln[2]_q exactly, under every weight (R = 1).
P1. Primary and uniform weights differ by under 2 % in B (q₀ near 1).
P2. Charge symmetry of the strong part: AME ³H − ³He = 0.764 MeV, almost all Coulomb. Pass if
    |B(³He) − B(³H)| < 0.3 MeV in the model (strong part only). Expected to FAIL: R_p < R_n, and ³He has more
    proton middles.
P3. Bar: B(³H) within 10 % of AME 8.482 MeV under the primary weight, for at least one transport.
Nothing is wired whatever the outcome.
