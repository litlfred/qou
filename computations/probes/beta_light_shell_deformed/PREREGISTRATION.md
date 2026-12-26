# Light shell bands at the nucleus's own deformation, scored on composite β⁻ Q (2026-12-26)

Written and pushed before any run. Probe only; nothing is wired. Issue #19860, PR #19861.
Requested by the owner's tap "Try a derived band shape" (coordinator relay, 12:57Z).

## What the previous test showed (`../beta_light_shell_levels`, reading L)

Replacing the hand shell table for M ≤ 28 by the Strutinsky correction S_L1(M)·ħω(A) of the model's own
spherical levels cut the O → F residual from +5.71 to +2.69 MeV but raised the Q median (11.75 → 11.89 %)
and the binding median (0.568 → 0.611 %). Measured after that run, per proton number: L lowers binding at
mid-shell (Z = 5, 6 and Z = 22–28 lose 1–4 MeV and were already underbound). The spherical correction is
strongly negative at mid-shell: S_L1 = −0.41 ħω at M = 12 and −0.26 ħω at M = 25, about −5 and −3 MeV.
So the earlier wording "the full-size gap overbinds away from the closures" was wrong in sign: away from
the closures L underbinds.

## Literature

The spherical Strutinsky correction is negative at mid-shell, and mid-shell nuclei deform. In the
shell-correction method the correction is evaluated on the deformed single-particle levels at the
nucleus's shape, where new gaps open and the mid-shell deficit largely disappears (Strutinsky,
Nucl. Phys. A 95 (1967) 420; Brack, Damgaard, Jensen, Pauli, Strutinsky, Wong, Rev. Mod. Phys. 44
(1972) 320; Nilsson & Ragnarsson, *Shapes and Shells in Nuclear Structure* (1995), the sd-shell gaps
at 10 and 12 for prolate β ≈ 0.3–0.4). Corpus: the dn2m arc scored deformed Strutinsky (c1bP) only on
bulk-phase nuclides (A ≳ 100; stages 8 and 19), and stage 14's gap-cusp profile only for M ≥ 28. The
light bands at deformation have not been scored.

## Reading under test (D)

For a species with particle number M ≤ 28:

- spherical entry: S(M; 0)·ħω(A), as reading L;
- deformed entry (production's `sh_d`, which is the hand value × exp(−θ₂²)): S(M; β)·ħω(A), where
  S(M; β) is the Strutinsky correction of the producer's own 98 Kramers doublets at first order,
  e_i(β) = e0_unit,i + β·q_split_unit,i (each doublet twofold), β = the producer's own `b2_eff` for that
  nucleus, same width 1.2 and order 6, mpmath closed-form Gaussian–Laguerre integrals.

M > 28 keeps the hand table in both entries. Production's combination `max(sh_sph, sh_d + db_def)`,
its deformation term `db_def` and every other term are unchanged. Nothing is tuned: the width and order
are those of L, β and the doublet splittings are the producer's own. The cut at 28 is inherited from L
(still a look-elsewhere hazard); main scores exclude Z or N in {28, 29}.

Limits stated now: first-order (diagonal Y₂₀) splittings only, no ΔN = 2 mixing; β is the producer's
FCC-cluster deformation, not a shell-energy minimum.

## Scores and pass test (same as L)

Q_β two-mass median % and rms over the 1009 transitions; O → F mean residual (N = 12–18);
proton-magic mean |residual|; binding median %. Main scores exclude 28/29; unexcluded reported beside.
Reading L is re-run in the same probe as a reference.

**Pass:** against production, Q median lower AND proton-magic mean |residual| lower AND binding median
not worse.

## Predictions

- P1. Against L, binding median improves (the mid-shell deficit is reduced where β is large).
- P2. The O → F residual stays at least 2 MeV below production (O is magic and nearly spherical).
- P3. Against production, binding median still worse, so the pass test fails.

A failed prediction is reported. Scope (a).
