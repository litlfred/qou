# Where the α-decay Q error comes from on the production binding

**Date:** 2026-12-07 · **Scope:** (a) diagnostic only; nothing fitted, nothing wired, no number in ACCURACY.md changed · **Probe:** [`computations/probes/alpha_q_structure/diagnose.py`](../../computations/probes/alpha_q_structure/diagnose.py), output `diagnose.out.json` (mpmath 30 dps). AME2020 is the comparison side only.

Builds on the error attribution ([`2026-12-04-error-attribution.md`](2026-12-04-error-attribution.md): 98 % of the α error is the parent–daughter step), the site-sum Coulomb ([`2026-12-07-coulomb-site-sum-all-mirror-pairs.md`](2026-12-07-coulomb-site-sum-all-mirror-pairs.md)) and the placement arms of PR #12901.

## Literature
Q_α = B(Z−2, N−2) + B(⁴He) − B(Z, N) (Gamow 1928; the standard atomic-mass frame). Bethe–Weizsäcker: an α step keeps N − Z fixed, so in a smooth mass formula it reads the isoscalar A-slope, the A-dependence of the symmetry term and the Coulomb step, never the isovector Z-slope. The measured Q_α is smooth along a chain except at the 82/126 closures (Mayer 1949; Haxel–Jensen–Suess 1949). No number from these enters.

## Results (1051 emitters, measured ⁴He binding, so the parent–daughter step only)

1. **The error is mostly roughness, not a wrong trend.** Production: median |ΔQ|/Q 128 %, median |ΔQ| 5.27 MeV. Splitting ΔQ into its local mean along the same N − Z (|ΔA| ≤ 8) and the rest, the rough part has median 4.42 MeV and carries 81 % of the summed squared error. The measured Q_α has a rough part of only 0.30 MeV.
2. **The roughness is in the strong step.** Rough part, median |·|: strong step 4.53 MeV, shell step 0.71 MeV, Coulomb step 0.005 MeV.
3. **Inside the strong step it is the mixed-isospin faces.** Across A = 202–226 the edge step stays at −20 to −25 MeV, while the face step (triangles with one or two protons) jumps from −13 to −39.5 MeV at A = 222 and back to −13.6 at A = 226. Face and tetrahedron counts depend on which sites carry protons (`p_pref` order), so the jumps come from the proton labelling of the placement, not from the geometry of the cluster.
4. **The production Coulomb hides a strong-slope deficit.** Swapping the production ball Coulomb (24 % weak on mirror pairs) for the site-sum Coulomb (1.8 % on 36 mirror pairs) moves the α median from 128 % to 193 % (signed median −0.9 → +8.9 MeV), the β⁻ median from 121 % to 188 %, and the binding median from 5.4 % to 16.3 %. With a correct Coulomb, the strong part gains about 9 MeV too little per α step at heavy A. Fixing Coulomb alone makes every Q worse.
5. **No existing placement arm removes both parts.** PR #12901 arms: ground state 110 % (rough 3.4 MeV), row `p_pref` 140 % (rough 4.7 MeV), S_A average 302 % (rough 1.6 MeV but smooth offset 14.6 MeV). The averaged labelling is smooth; the ordered labellings get the level closer but are rough.

## What this points to
Two separate structural causes, both in the strong part: (i) the proton labelling of the ordered placement makes the mixed-cell counts jump by up to 25 MeV per α step; (ii) the isoscalar A-slope of the strong part is short by about 9 MeV per α step at heavy A once Coulomb is right (the "extensive strong deficit" of the 2026-12-04 attribution, owned by the binding thread). Cause (i) is a labelling choice and is the target of the next, preregistered probe.
