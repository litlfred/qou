# N28: the metric, lift and Levi-Civita statements formalised (2026-12-23)

The N28 row of [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md) said that three things rest on a symbolic computation over `ℚ(q)`, not on a formal proof: that the polynomial conditions are the metric, torsion and compatibility conditions, that the lift is unique, and hence that the Levi-Civita statements hold. They are now proved in Lean from the definitions, over an arbitrary commutative ring. The count of named choices does not change.

## Setting

`R` is a commutative ring, `q` a unit, `A = O_q(SL_2)` over `R`. The left-invariant one-forms are `V = E₊ ⊗ E₋`: `E` is the fundamental comodule, with the action read off from the crossing on `E₊` and from the inverse crossing on `E₋`. The inner form `θ` is the invariant vector. *Generic* means that no `qⁿ - 1`, `n > 0`, is a zero divisor. `[2] = q + q⁻¹`.

## What is proved

All files are in [`CompactQuantumMetrics/FourDCalculus/`](../../folio/quantum-observable-universe/lean/CompactQuantumMetrics/FourDCalculus/). No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`.

| Statement | Hypotheses | Lean |
|---|---|---|
| The action satisfies the relations of `O_q(SL_2)` and is Yetter–Drinfeld compatible with the coaction | none | `actV_isModule`, `actV_isYD` |
| The morphisms `V ⊗ V → V ⊗ V` are exactly a four-parameter family; Woronowicz's braiding is one of them | generic (braiding: none) | `hom_VV_iff`, `sig_eq` |
| The central bi-invariant metrics are the multiples of one form | generic | `metric_iff` |
| A Ricci lift exists exactly when `[2]` is a unit, and is then unique | generic | `lift_existsUnique_iff` |
| Classification of bicovariant bimodule connections; there is no non-zero morphism `V → V ⊗ V` | generic | `conn_iff`, `hom_V_VV` |
| No such connection is torsion-free with `∇g = 0` | generic, `[2]² + 2` not a zero divisor, `R ≠ 0` | `no_strict_leviCivita` |
| If `[2]² = -2` there is one, so that hypothesis cannot be dropped | `[2]² = -2` | `strict_neg_two` |
| Exactly one is torsion-free and satisfies Heckenberger–Schmüdgen's condition if and only if `2` divides `[2]` | generic, `2` not a zero divisor | `hs_leviCivita_existsUnique` |
| Exactly one is torsion-free and satisfies Bhowmick–Mukhopadhyay's condition if and only if `q² + q⁻²` divides `q³ + q⁻³` | generic | `bm_leviCivita_existsUnique` |
| The maps of comodules `V → V ⊗ V`, which are the bicovariant left connections, are exactly a five-parameter family | generic | `colin_iff` |
| Heckenberger–Schmüdgen's connection is the only torsion-free one with their condition among all bicovariant left connections | generic, `2` not a zero divisor; existence: `2` divides `[2]` | `hs_left_unique`, `hs_left_existsUnique` |
| The same for Bhowmick–Mukhopadhyay's | generic; existence: `q² + q⁻²` divides `q³ + q⁻³` | `bm_left_unique`, `bm_left_existsUnique` |
| No torsion-free bimodule connection satisfies both | generic, `R ≠ 0` | `hs_ne_bm` |

The metric in the rows on torsion-free connections is any central one that no non-zero scalar kills.

**New here.** The 2026-12-19 audit left open whether the Bhowmick–Mukhopadhyay connection is a bimodule connection. There is a bimodule connection satisfying their condition (`bm_leviCivita_iff`), and by `bm_left_unique` it is their connection. So requiring a bimodule connection does not decide between the two conditions.

## What is not proved

1. **The passage from forms to left-invariant forms.** The definitions are the left-invariant parts of the usual ones; the bimodule `A ⊗ V` itself is described in the doc-strings, not constructed.
2. **That `V` is the left-invariant part of Heckenberger and Schmüdgen's `Γ_1(u)`** in their basis, and that the central metric is the member `β = -q⁴α` of their family. This is the exact computation of the 2026-12-18 audit.
3. **The choice itself:** Heckenberger–Schmüdgen's condition over Bhowmick–Mukhopadhyay's, and the soldering of the curvature in `R_∫`.

## New wording of the N28 row (owner card 2026-12-23)

Old sentence:

> That these polynomial conditions are the metric, torsion and compatibility conditions, and the lift's uniqueness, rest on an exact symbolic computation over `ℚ(q)`, recorded in the audit, not on a formal proof.

New sentence:

> The uniqueness of the metric and of the lift, the absence of a strict connection, and the existence and uniqueness of each of the two connections among bicovariant bimodule connections are proved over any commutative ring in which no `qⁿ - 1` is a zero divisor, under explicit divisibility conditions. Uniqueness of the two connections among all bicovariant left connections, and the identification of the coordinates with those of Heckenberger and Schmüdgen, rest on the literature and on an exact symbolic computation.

After the uniqueness proofs `hs_left_unique` and `bm_left_unique`, a second owner card the same day replaced it by:

> The uniqueness of the metric and of the lift, the absence of a strict connection, and the existence and uniqueness of each of the two connections among all bicovariant left connections are proved over any commutative ring in which no `qⁿ - 1` is a zero divisor, under explicit regularity and divisibility conditions. The identification of the coordinates with those of Heckenberger and Schmüdgen rests on an exact symbolic computation.

## Literature

- Heckenberger, Schmüdgen, *Levi-Civita connections on the quantum groups SL_q(N), O_q(N) and Sp_q(N)*, [q-alg/9512001](https://arxiv.org/abs/q-alg/9512001): the compatibility condition and uniqueness among left connections.
- Bhowmick, Mukhopadhyay, *Covariant connections on bicovariant differential calculus*, [1912.04689](https://arxiv.org/abs/1912.04689), and Mukhopadhyay, *Levi-Civita connection for SU_q(2)*, [2003.14196](https://arxiv.org/abs/2003.14196): the second condition.
- Beggs, Majid, *\*-Compatible connections in noncommutative Riemannian geometry*, [0904.0539](https://arxiv.org/abs/0904.0539): bimodule connections and strict metric compatibility, worked out for the three-dimensional calculus on quantum `SU(2)`. Only the abstract and introduction were read.
- A web search on 2026-12-23 found no published classification of bicovariant bimodule connections on the four-dimensional calculus. That is one search, not a survey.

Earlier audits: [2026-12-18](2026-12-18-n28-n44-sibling-narrowing.md), [2026-12-19](2026-12-19-n28-literature-claims-settled.md).
