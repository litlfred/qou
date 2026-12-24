# C9-F and C9-H: which principles could force them (2026-12-03)

Issue #10927. Follow-up to #10846, #10848, #10880, #10898, #10907.
Preregistration (committed first): `computations/probes/nine_strand_c9fh_principles/PREREGISTRATION.md`.
Probe: `computations/probes/nine_strand_c9fh_principles/c9fh_principles_probe.py` (sympy exact,
mpmath at the proton pin `q₀ = 1.1099785827513808`). Lean:
`QOU/Nuclear/NineStrandC9Principles.lean`.

## Summary

C9-F (`NineStrandSaddleFactorises`) and C9-H (`NineStrandHopfQuantum`) were already compiled Lean
classes. None of the candidate principles tested here forces either. Two of them give derived
negatives. Both conjectures stay open; the 9-strand `Q_β = 0.7814 MeV` stays conditional on
C9-F, C9-H and C9-Λ.

| Principle | Expected (prereg) | Found | Kind |
|---|---|---|---|
| F1: one K-grading on all nine strands, up count conserved | C9-F fails, release off by > 10 % | release `= 1.7858 × 2Λ ln q₀`; fails for all `q > 1` | derived negative |
| F2: per-sector GNS normalisation | does not decide | same space for `n`, `p` (factor cancels); lepton factor depends on the weight space chosen | neither |
| F3: hadron-only grading | gives C9-F, selected | gives C9-F; contradicts F1's conservation; nothing in the corpus implies it | selected |
| H1: rest energy is a function of the sector weight | C9-F ∧ C9-H fails | proved for every function `f` | derived negative (of the pair) |
| H2: GNS vacuum normalisation | `E_Ω ≠ 0` | `t_Ω/15 = 0.12010`, `E_Ω = 2.1194 Λ` | negative |
| H3: zero discrete quantum pressure | no node qualifies | quantum-pressure thread, PR #10906 probe: zero only at `q = 1`, or a constant amplitude (= #10880's identity-braid choice) | negative |
| H4: Ω created from the vacuum by an energy-conserving cobordism | restates C9-H | restates C9-H; inconsistent with H1 since the closure of `V₀²V₁` is not split | selected |

All results matched the preregistered expectations.

## F1 in detail

The corpus K-weight `kWeight q u n = q^(2u−n)` is one factor `q^(±1)` per strand, the eigenvalue
of `K^{⊗n}`. The corpus takes both lepton sectors on the 15-dim weight space with 2 ups of 6
(`trWL6MinWord`). Before the transition there are `1 + 2 = 3` ups (neutron, Ω); after, the proton
has 2. If the same grading counts the lepton strands and the up count is conserved, the final
lepton sector has 1 up of 6. The exact traces of `V₀²V₁` (scaled by `u⁻⁶`), all nine cost-minimal
words agreeing:

| ups `k` | dim | trace |
|---|---|---|
| 0, 6 | 1 | `1` |
| 1, 5 | 6 | `2 + q⁻⁴ − (q − q⁻¹)²` = 2.61508 at `q₀` |
| 2, 4 | 15 | `3q⁻⁴ − 4(q − q⁻¹)²` = 1.80152 at `q₀` (corpus value, checked) |
| 3 | 20 | `−2(3q⁶ − 5q⁴ + 3q² − 2)/q⁴` = 0.37289 at `q₀` |

The K-weights cancel (`f1_release`, an instance of `uniform_release_eq_lepton_ratio`), and the
release is `Λ ln(t¹/t²) = 0.372662 Λ`, against `2Λ ln q₀ = 0.208681 Λ` (ratio 1.7858).
Algebraically, `u⁶t¹ − u²·u⁶t² = u²(u²−1)(4u⁶ − 5u⁴ + 3u² − 1)`, positive for every `u > 1`, so the
two never agree at `q > 1` (`f1_release_ne_two_log`).

For comparison only (no measured value enters a proof): with `Λ = 8G·m_e` the F1 release is
1.3954 MeV under C9-H and 0.8844 MeV under the log reading (`− m_e`), against CODATA 0.78233 MeV.
These are evaluations of a refuted route, not candidates; picking between them by the residual
would be selection.

What this means: the `q²` that gives `2Λ ln q` is the up-count change of the quark core that the
lepton sector does not absorb. The corpus's C9-F therefore needs the K-grading to be
non-conserved across the transition, or to act on quarks and not on leptons (F3).

## H1 in detail

`weight_function_rest_refutes_hopf`: for any `f : Rˣ → K`, if `E_Ω = f(Z_Ω)`, `m_e = f(Z_L)`,
`Z_L = Z_Ω` (C9-F's lepton equality) and `m_e ≠ 0`, then C9-H is false (given the balance class
`NineStrandEnergyBalance`). This generalises `closure_rest_refutes_hopf` from closure invariants
to every function of the weight, including the per-sector log law `f = −Λ·L`. So C9-F and C9-H
together need a rest energy that is not determined by the KMS weight of its own sector.

## Status

C9-F: open. C9-H: open. Their conjunction is refuted under H1. No row is rewired.

## Lean verification

`lean -DautoImplicit=false -s 65536` on `NineStrandC9Principles.lean`, exit 0, against the restored cache (import cone of 25 modules rebuilt by `scripts/lean-direct-cone.sh`, 0 errors). `#print axioms` on the four main theorems shows `propext`, `Quot.sound` and, for two of them, `Classical.choice`; no `sorryAx`. The file contains no `sorry`. Probe: `python3 computations/probes/nine_strand_c9fh_principles/c9fh_principles_probe.py` (sympy and mpmath, about 2 s). `precision-gates.sh` was not run (the probe uses no float arithmetic).
