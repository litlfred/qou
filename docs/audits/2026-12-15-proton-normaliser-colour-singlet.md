# The proton's normaliser [3]_q!/q³ is the sl₃ closure of the monic colour singlet (2026-12-15)

Candidate E of the plan (`2026-12-15-proton-law-plan-of-attack.md`, PR #14717). Owner card tap 13:48:59Z, *"Normaliser as colour-singlet norm"*. Scope (a): **a reading with a mechanism, not a derivation.** Nothing is wired and no number moves. Preregistration: [`PREREGISTRATION.md`](../../computations/probes/proton_normaliser_colour_singlet/PREREGISTRATION.md), committed in 6b0806133 before the run.

## Literature and corpus first

Schur elements of H₃: Geck–Pfeiffer (2000), ch. 7–8; on main, `ProtonQ3SchurElement.lean` (`k = −3` iff `c_sign`). Colour singlet = shape `(1³)` with eigenvalue `−q⁻¹`: `2026-12-05-colour-flavour-spectral-labels.md`, N34. The trace of the antisymmetriser at the sl_N point is `ColourWeightFromTrace.tr_alt_slN` / `tr_singlet`. N30's normalised colour factor is 1 (owner ruling 2026-12-04). The quantum dimension of `Λ³V` for the vector representation of `U_q(sl_N)` is `[N][N−1][N−2]/[3]!`, which equals 1 at N = 3 (standard; e.g. Turaev, *Quantum invariants of knots and 3-manifolds*).

## Result ([`result.json`](../../computations/probes/proton_normaliser_colour_singlet/result.json); exact sympy, regular representation of balanced H₃(q))

Both gates pass: G1, `σ_i x₋ = −q⁻¹x₋`; and G2, the corpus sl₃ trace `[3]²tr(x₋) = q̄³[2]` together with `tr_{z_D}(x₋) = 0`.

| arm | colour factor | = [3]_q!/q³? | at q = 1 |
|---|---|---|---|
| A1 self-eigenvalue of monic `x₋` (`x₋² = λx₋`) | `[3]_q!/q³` | **yes** (by definition of the Schur element) | 6 |
| A2 self-eigenvalue of mirror monic `x₊` | `q³[3]_q!` | no | 6 |
| A3 N30 normalised projector | 1 | no | 1 |
| A4 sl₃ Markov trace of `x₋` | `q̄³[2]/[3]²` | no | 2/9 |
| **A5 sl₃ quantum trace (closure) `[3]³tr(x₋)`** | `q̄³[2][3] = [3]_q!/q³` | **yes** | 6 |
| A6 sl₃ Markov trace of `e₋` | `1/[3]³` (the corpus `tr_singlet` value) | no | 1/27 |
| A7 coefficient norm `Σ_w q^{−2ℓ(w)}` | `P_{S₃}(q⁻²)` | **yes** | 6 |

**What is new.** A5 is not a tautology. The Reshetikhin–Turaev closure of the monic colour singlet in the colour (sl₃) skein is `λ · dim_q(Λ³V)`, and `dim_q(Λ³V) = 1` holds exactly because there are **three** colours. For sl_N it would be `c_sign·[N][N−1][N−2]/[3]!`. So the three readings A1, A5 and A7 (self-eigenvalue, colour closure, and the q-analogue of `ε_{abc}ε^{abc} = 3! = 6`) coincide at N = 3, and all three give `k = −3`. The mirror `k = +3` comes from the mirror eigenvalue. That is excluded once the colour singlet is the `−q⁻¹` block of the ruled Hecke relation (N34).

**This also resolves the tension** recorded in `def:f-bor-borromean-observable`: there, the z_D Markov trace kills the sign block (`y_{(1³)} = 0`) while the normaliser is that block's Schur element. In this reading the two live on different factors of the labelled colour ⊠ weak trace (N30). The z_D trace reads the word on the weak/flavour factor. The normaliser is the closure of the singlet on the colour factor, at the sl₃ point, where the singlet survives.

**What stays a choice.** The singlet is taken **monic** and **unnormalised**: its coefficient of `1` is 1, and it is closed in the colour skein rather than normalised to a projector. N30 normalises it, which gives a colour factor of 1. Which one the proton uses is a modelling choice for the owner. Nothing here selects it.

## Lean (not written; needs an owner card)

`[3]³ · tr_{sl₃}(Alt₂) = symScalar(−q̄, 2)`, under the hypotheses of `tr_singlet`. It follows from `tr_singlet` and `q̄³[2][3] = (1+q̄²)(1+q̄²+q̄⁴)`, and is ring-level.
