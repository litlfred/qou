# Deligne full faithfulness and global KZ solutions: vet of an external proposal

**Date:** 2026-12-03 · **Base:** main `64848dbbb` · **Issue:** #10914
**Earlier verdict:** rows 9A–9C of [`2026-12-03-nine-gap-external-review.md`](2026-12-03-nine-gap-external-review.md).
This note checks the same proposal against what the corpus actually uses.

## 1. What the corpus claims, and where

Both items belong to Bridge A of the mass pipeline: the categorical braiding should be the
monodromy of a flat connection on configuration space, and that connection should be KZ.

| Statement | Lean | Status |
|---|---|---|
| Under P1–P3 the `n`-body form **equals** the KZ form (`κ = β/2`, `c = −α/β`, read off the residue) | `BridgeAStokes.nbodyForm_eq_kzForm` | proved |
| Its transport along the half-turn `γ_j`, times `ρ(s_j)`, is `kzBraidRep(σ_j)` | `BridgeAStokes.nbody_generator_monodromy` | proved |
| One invertible `W` conjugates all generators to Jimbo's `Ř_{j,j+1}(q)`, `q` not a root of unity; real `q₀ > 1` included | `KohnoAssembly.kz_conj_jimbo_complex`, `kz_conj_jimbo_real`, `BridgeAStokes.nbody_monodromy_conj_jimbo` | proved |
| The weighted R-matrix trace is the limit of multiplicative (Chen) integrals of KZ | `BridgeAMultiplicativeIntegral.tendsto_massClass` | proved |
| Same statement over `ℚ[X]/(X^N)`, no ODE | `HAdicDrinfeld.Sl2HeckeAndMassTrace` | proved for `N ≤ 5` |
| Algebraic gauge Lagrangian → KZ | `BridgeAStokesAlgebraic.lagrangian_gauge_to_KZ_algebraic` | proved, gauge `= 1`, **no Deligne full faithfulness** |
| Monodromy-only route B to the same gauge | `BridgeADeligneGauge.gauge_of_conj_monodromy` | takes `DeligneFullyFaithful` as a hypothesis |
| An algebraic KZ fundamental solution has the analytic KZ monodromy (`hKZ`) | `BridgeAStokesAlgebraic`, hypothesis | open: needs a ring of multivalued functions on the universal cover |

So **"Deligne full faithfulness" is used only on route B**, which the P1–P3 route made unnecessary
(also recorded in `docs/coordination/2026-11-22-l2-1ppq-coordination-plan.md`, gap-3 entry).
**"Global KZ solutions" is `hKZ`.** It is needed only to repackage the analytic monodromy as the
monodromy of an algebraic `FundamentalSolution` (and `BridgeADeligneTrivialCover` shows that
packaging cannot pin the monodromy by itself). Every statement the mass pipeline consumes, the
conjugacy to Jimbo and the trace as a multiplicative integral, is already proved on the analytic
side without it.

What is genuinely open is upstream of both: that the aether connection is of Arnold class with
constant residues (P1–P3; triple-collision residues for `n ≥ 4`, `LagrangianKZInputs` Part III), and
the `n = 3` pull-back hypothesis `KZPullbackGenerators` (`hecke-monodromy-step-two.md`). No part
of the proposal touches these.

## 2. The proposal, step by step

| Step | Correct? | Needed by the corpus? |
|---|---|---|
| **A. Drinfeld rational associator on `U(t_n)`**; pentagon and hexagon "already formalised" | Existence of a rational group-like associator is a theorem (Drinfeld 1990). The corpus has a large partial formalisation (`BraidsAndKnots/RationalAssociator/`, 47 files), but `rational_associator_compatible_of_tower` assumes a compatible tower of `K`-associators; transitivity of the `GRT₁` action is not formalised. A rational associator is a formal series in `h`: it gives nothing at a numerical coupling, so it cannot evaluate at `q₀`, and it gives no global solution of any ODE. | No. The `h`-adic statement it would feed is already proved for `N ≤ 5` without it. |
| **B. 1D ODE on `(0,1)` for the KZ associator** | Correct as mathematics: for `n = 3`, `G' = (A/z + B/(z−1))G` and `Φ_KZ = G₁⁻¹G₀` with normalised solutions `G₀ ~ z^A`, `G₁ ~ (1−z)^B`. Formalising it needs normalised asymptotic solutions at two regular-singular endpoints (non-resonance conditions, Frobenius series). | No. The corpus computes monodromy by transport along half-turn paths that avoid the singular locus (`KZHolonomy`, Grönwall-based `AnalyticChenKZODE`), which already avoids multivariable ODEs. The associator is a tangential-basepoint normalisation the conjugacy statements do not use. |
| **C. Deligne full faithfulness by 1D Grönwall + Liouville on punctured `ℙ¹`** | The standard proof on a curve, with two corrections: "Liouville" should be "a function meromorphic on `ℙ¹` is rational", and the growth bound must hold uniformly on sectors, followed by Riemann's removable-singularity theorem on `t^N h`. One variable suffices only for `n = 3` (`M_{0,4} = ℙ¹ ∖ {0,1,∞}`); for `n ≥ 4`, `M_{0,n+1}` has dimension `n − 2`. | No, on the P1–P3 route (gauge is the identity). Only route B uses it. |
| **D. q-KZ difference equations at real `q₀ > 1`** | A different object: its connection matrices are elliptic in general and its "monodromy" is not a braid-group local system on `Conf_n`. | No. It does not answer the KZ question. Real `q₀ > 1` is already covered by KZ at imaginary level (`kz_conj_jimbo_real`). |

## 3. What was formalised

The cheapest correct piece is the Grönwall half of step C:
[`QOU/Transcendental/MassTheory/BridgeALogPoleModerateGrowth.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BridgeALogPoleModerateGrowth.lean).

* `norm_le_rpow_of_logPole`: `‖f' t‖ ≤ (K/t)‖f t‖` on `(0,1]` gives `‖f t‖ ≤ ‖f 1‖ t^{-K}`.
* `norm_le_rpow_of_linear_logPole`: for `f' = (t⁻¹ A + B(t)) f` with `‖B‖ ≤ C`, exponent `‖A‖ + C`.

Proof by `t = e^{-s}` and Mathlib's Grönwall inequality. It is the moderate-growth estimate along a
ray; the sector-uniform bound, the removable-singularity step and rationality on `ℙ¹` are not
formalised, and the file says so. It is **off the critical path** and is recorded as the honest
size of what the proposal's cheapest step buys.

## 4. Literature named in the request

Barbasch–Ciubotaru–Trapa, Cherednik's trigonometric KZ, Drinfeld and Toledano Laredo were named as
possibly relevant. Only Drinfeld 1990 and Kohno 1987 are used above, both already cited in the
corpus. None of the others is held in `library/`, and none was needed for any statement here, so
none is cited.

## 5. Recommendation (judgement, not a finding)

Retire "Deligne full faithfulness" and "global KZ solutions" from the open-blocker list: the first is
not used on the live route, and the second only repackages results already proved analytically.
Replace them with the actual open input: **P1–P3 for the aether connection** (Arnold class with
constant residues, and the `n ≥ 4` triple-collision residues), and `KZPullbackGenerators` for `n = 3`.
If nothing is changed, the blocker list keeps pointing agents at two items whose closure would not
move any proved or scored statement.
