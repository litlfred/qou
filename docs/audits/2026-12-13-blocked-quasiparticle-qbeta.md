# Blocked-quasiparticle odd-species cost in composite Q_β⁻: a scope-(a) negative (bean `qou-ik28`)

2026-12-13. Thread "Apply recent results to accuracy gaps". Preregistration: [`computations/nuclear/PREREGISTRATION_blocked_quasiparticle_qbeta.md`](../../computations/nuclear/PREREGISTRATION_blocked_quasiparticle_qbeta.md) (commit `ff89d56b4`, pushed before the first run). Probe: [`blocked_quasiparticle_qbeta_probe.py`](../../computations/nuclear/blocked_quasiparticle_qbeta_probe.py); witness `blocked-quasiparticle-qbeta.witness.json`. Zero fit, `selected = "none"`.

## Result

Choosing the odd nucleon's orbital by the lowest blocked quasiparticle makes composite Q_β⁻ **worse**. Both blocking arms fail the primary criterion P1 and miss the bean's 200 keV target.

| Arm | 1,009 median \|ΔQ\| | median % | odd-A keV | ee→oo keV | oo→ee keV | 2,548 B median |
|---|---:|---:|---:|---:|---:|---:|
| B0 control (smooth odd cost; #13354 arm_1) | **444.5** | 9.595 % | 414.7 | 496.5 | 454.3 | 0.5605 % |
| B1 blocked BCS, spherical levels | 526.0 | 12.49 % | 509.3 | 591.1 | 493.2 | 0.5497 % |
| B2 blocked BCS, Nilsson levels at β₂_eff | 525.3 | 12.25 % | 469.9 | 546.9 | 598.0 | 0.5665 % |

Only one figure improves: B1 lowers the median binding error by 0.011 points. That is a reporting note, not a criterion.

## What it says

On average the blocked staggering has the right size. Its median ratio to the smooth cost `pu` is 1.19 (spherical, 2,329 values) and 0.98 (deformed, 4,293 values). So the loss is not a scale error. What the blocked staggering adds is level-by-level shell scatter in the odd system, and the Q_β data do not carry that scatter at this level. A Q_β difference amplifies the scatter, because parent and daughter block different species.

The likely reason, which is not tested here: the construction is half-microscopic. The odd system's cost now follows the discrete spectrum, while the even systems keep the smooth `pu` and the Strutinsky-smoothed shell term. Satuła, Dobaczewski and Nazarewicz (1998) show that Δ⁽³⁾ centred on odd M measures pairing only when even and odd systems are treated alike. The preregistration named this limit in advance.

## Scope

This is scope (a): this construction alone, with a constant-G window BCS on the model's spectrum, does not reproduce the Q_β residual. It does not exclude blocking as an ingredient. Blocking inside a consistent microscopic pairing, with the same BCS for the even systems and the shell term taken from the same spectrum, is untested. Running it would need a new preregistration; it is not a variant to try after seeing these numbers.

## Inherited choices

The level spectrum carries `D_N = 11/500` (N50, relabelled a fit). The pairing strength and `pu` come from the LN table at `A_ref = 150` (N52). Nothing new was introduced.

## Method notes

- The first version of the gap solver ran a damped fixed point with an 80-step cap. Near the critical strength it stopped short of convergence: at G = 0.2 on a test spectrum it was 1.9×10⁻⁴ off a 2000-step reference. The probe uses the corrected solver, which agrees with that reference to 16 digits. Nothing was scored with the old one.
- Runtime is 22 minutes (6,622 blocked staggerings at 30 dps in mpmath), against 38 s for the control model.

## Literature

Nilsson 1955; Gallagher and Moszkowski 1958; Möller, Nix, Myers and Swiatecki 1995 (FRDM: LN with blocking of the lowest quasiparticle); Satuła, Dobaczewski and Nazarewicz 1998; Ring and Schuck §6.3.5. These serve as comparison only.

## Addendum: two-sided arms B3 / B4 (owner chose "Both sides microscopic", 2026-12-13)

Preregistered in `computations/nuclear/PREREGISTRATION_two_sided_blocked_qbeta.md` (commit `66c7611e4`) before the run. Every species with M >= 3, even or odd, takes half the window-BCS three-point staggering in place of the smooth +-pu/2. Producer `computations/nuclear/two_sided_blocked_qbeta_probe.py`, witness `two-sided-blocked-qbeta.witness.json` (q0Anchor proton), 53 min, 13,418 staggerings.

| Arm | 1,009 median \|dQ\| | median % | odd-A keV | ee->oo keV | oo->ee keV | binding median |
|---|---|---|---|---|---|---|
| B0 control | 444.540 keV | 9.595 % | 414.744 | 496.464 | 454.341 | 0.5605 % |
| B3 two-sided, spherical | 558.521 keV | 12.712 % | 518.073 | 661.073 | 591.506 | 0.5799 % |
| B4 two-sided, Nilsson | 484.900 keV | 12.438 % | 450.484 | 549.809 | 510.197 | 0.5767 % |

P1, P2 and the 200 keV target all fail for both arms. The binding median rises by 0.019 / 0.016 pp, inside the 0.05 pp tolerance. Staggering/smooth medians over all parities: 1.318 (spherical) and 1.084 (deformed).

Reading (scope a). Making both sides microscopic narrows the deformed loss (525 -> 485 keV) but does not beat the smooth cost. So one-sidedness was part of the B1/B2 loss, not all of it. The residual loss is the shell scatter of a constant-G window BCS on this model's own spectrum, which is larger than the scatter the measured Q values allow. This does not exclude blocking as an ingredient (no invariant forbids it). It says that this spectrum plus constant G, used alone, is too noisy.

The other option on the card, signed Gallagher-Moszkowski / Nordheim odd-odd coupling, is already on record: `shared-alpha-octupole-and-gm-spin-qbeta.witness.json` arm_7 moves the 1,009 median from 434.5 to 436.0 keV (neutral). It was not re-run here.
