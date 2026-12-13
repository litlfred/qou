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
