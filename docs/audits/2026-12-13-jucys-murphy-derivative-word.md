# Jucys–Murphy element as the derivative word: h-order of H⁴D² and ψ²H²D

Date 2026-12-13. Bean `qou-wlkl` (follow-on to `qou-ase8`). Thread "Assess q-order of
dimension 6+ operators (Opus)". Scope (a): exact arithmetic, a Reading, never Derived.
Preregistration: [`PREREGISTRATION.md`](../../computations/probes/dim6_jm_derivative/PREREGISTRATION.md),
committed before the probe ran.

## Answer first

The multiplicative Jucys–Murphy element `J_m = T_{m-1}⋯T_1T_1⋯T_{m-1}` works as a derivative
word built from the braid relations alone. Its classical image is the identity, and it departs
from `1` at order exactly `h¹` for every `m`. The `h¹` coefficient is exactly the classical additive
Jucys–Murphy element `Σ_{i<m} (i m)`, which is the S_n analogue of momentum. This was checked
for m = 2..5 and proved in Lean for every m.

With `D = J_m`, the two classes that the earlier audit left as gaps now have words:

| class | factors | connected order | placements tested |
|---|---|---|---|
| H⁴D² | H, H, D, D | **h⁴** | 12 (J₂..J₄ pairs, two orderings) |
| ψ²H²D | ψψ, H, D | **h³** | 18 (three strand layouts, J₂..J₄, two orderings) |

There were no zero divisors and no claim-1 failures. The connected order always equals the
number of factors. The plain order of every product is `h¹`, as before.

**The catch, stated plainly.** In this Reading `D` counts as one more factor, so each derivative
adds a power of `h`. In EFT power counting, both H⁴D² and ψ²H²D are tree-generated
(Arzt–Einhorn–Wudka 1995), and a derivative is a momentum, not a vertex. So these orders are
**one and two powers higher** than the `h²` the two-vertex tree classes got in the earlier
audit. The Reading does not reproduce the tree/loop split for derivative classes. Whether
`D` should be a separate factor or a dressing of a field word is a choice about the Reading.
The algebra does not settle it.

## Definitions

These are the same as [`2026-12-13-q-order-of-dimension-6-operators.md`](2026-12-13-q-order-of-dimension-6-operators.md):
H_n over Z[h] with `T_i² = 1 + hT_i`, the Matsumoto section, the departure `D(w) = w − section`,
the connected part as the product of departures, and the leading symbol as the `h^v`
coefficient in Z[S_n].

## Results

* Claim 1 passes. `ord(J_m) = 1` and the leading symbol equals `Σ_{i<m}(i m)`, exactly, for m = 2..5.
  The h-degree of `J_m` is 1. Example: `J_3 = 1 + h(T_2 + T_2T_1T_2)`.
* Claim 2 passes. 30 products give connected order equal to the number of factors, the
  leading-symbol product is nonzero, and claim 1 of the earlier probe passes on every one.
* Claim 3 (reported only). `J_m` commutes with `H_{m−1}`, as expected (e.g. `J_4` with `T_2⁸`),
  and fails to commute with generators at or beyond strand m. Commuting does not change any order.

Data: [`jm_derivative_results.json`](../../computations/probes/dim6_jm_derivative/jm_derivative_results.json),
script [`jm_derivative_probe.py`](../../computations/probes/dim6_jm_derivative/jm_derivative_probe.py)
(it reuses the exact arithmetic of `dim6_h_order/h_order_probe.py`).

## Lean

[`QOU/StandardModel/JucysMurphyDeparture.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/JucysMurphyDeparture.lean)
is sorry-free, depends only on the axiom propext, and was checked with
`lean -DautoImplicit=false -s 65536` with exit 0. The setting is a generic ring with central `h`.

* `jm_step`: if `J = 1 + hX` and `T² = 1 + hT`, then `TJT = 1 + h(T + TXT)`.
* `jm_departure`: nested conjugation of `1` by any list of Hecke generators equals `1 + hX`.
  This gives order ≥ 1 for every `J_m`.
* `j2_departure`, `j3_departure`: the explicit departures `hT₁` and `h(T₂ + T₂T₁T₂)`.

* `JucysMurphyClassical.jm_leading_symbol` (added on owner "lean prove all"): at h = 0 the recursion
  `X_{m+1} = T_m + T_m X_m T_m` gives exactly the additive JM element `Σ_{i≤m} (i, m+1)` in the integer
  group algebra of permutations, for every m. So the leading symbol is proved, not only checked for m ≤ 5.
* Not in Lean: that each of the 30 tested products has a nonzero leading-symbol product. That is an exact
  finite computation in Z[S₄] done by the probe.

Together with `ConnectedHOrder.prod_hpow_mul`, this gives connected order ≥ number of factors
for any product of JM and vertex words.

## Literature

* Jucys, *Symmetric polynomials and the center of the symmetric group ring*, Rep. Math. Phys. 5 (1974).
* Murphy, *A new construction of Young's seminormal representation*, J. Algebra 69 (1981).
* Dipper–James, *Blocks and idempotents of Hecke algebras of general linear groups*, PLMS 54 (1987), for the Hecke JM elements.
* Okounkov–Vershik, *A new approach to representation theory of symmetric groups*, Selecta Math. 2 (1996).
* Arzt–Einhorn–Wudka, Nucl. Phys. B 433 (1995), for which classes are tree-generated.
* The corpus already uses `J_m` as the Gelfand–Tsetlin eigenbasis generator
  (`braids-and-knots/feynman-eigenbasis.md`). This audit adds only its h-order as a derivative word.

## Open

1. **D as a factor or as a dressing.** Counting `D` as a factor gives h⁴ and h³, which does
   not match tree-level EFT. One alternative is to replace a field word `w` by `J_m w J_m⁻¹`
   or `J_m w` without counting a new vertex. That is not tested here. It would need its own
   preregistration.
2. The Yukawa word (`σ − σ⁻¹ = h·1`) belongs to thread "Settle weak carrier and EM exponent".
   It is not tested here.
