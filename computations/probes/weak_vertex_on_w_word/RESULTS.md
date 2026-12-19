# Results: is the weak-vertex factor carried by the W word?

Preregistered in `PREREGISTRATION.md` (commit fcd2d69370, before the run). Exact sympy, generic q.

| test | object | ratio for k averaged letters of `σ⁴` | `(1+o)⁻ᵏ` exactly? |
|---|---|---|---|
| T4 control | triplet projector at `z_D` | `((q²+1)/(2q²))ᵏ` | yes, k = 1..4 |
| T1 | bare W at `z_D = q³/(q²+1)` | k=1: `(q⁸+q⁶+q⁴+1)/(2(q⁸+q⁴−q²+1))` | no, k = 1..4 |
| T2 | bare W at `z = q` | `((q²+1)/(2q²))ᵏ` | yes, k = 1..4 |
| T3 | solve the k=1 equation for `z` | only `z = q` | — |

The singlet Markov weight at `z_D` is `y₋ = q²/(q²+1)²`; at `z = q` it is 0.

**Verdict (by the preregistered rule): EQUIVALENT, not carried at `z_D`.** On the W word the factor
`(1+o)⁻ᵏ` holds exactly iff the W is evaluated on the triplet channel, and on `H₂` that is the same
as the augmentation `z = q`. Lean `QOU/StandardModel/WVertexMarkovWeights.lean` (generic
`CommRing`, `IsDomain` for the iff, sorry-free, lean-direct exit 0): `z_sub_q`
(`z − q = −(q+q⁻¹)·y₋`), `singlet_weight_zero_iff`, `singlet_weight_ne_zero_at_zD`.

Scope (a). This relocates the gap rather than closing it: the factor follows if the W vertex
is the triplet projection (weak isospin 1) or, equivalently, uses `z = q`, while the decay
channel is ruled `z_D` (2026-09-08). Nothing in the corpus yet says the W vertex is projected.
The 2026-09-08 record already relates the two cells by `α = (q⁴+1)/(q²+1)²`; T1 k=2 here is
`(q²+1)²(q⁴+1)/(4(q⁸+q⁴−q²+1))`, so the same `(q⁴+1)` factor appears. That link is noted,
not tested.
