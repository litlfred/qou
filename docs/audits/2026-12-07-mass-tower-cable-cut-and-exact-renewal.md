# Mass tower: the cut through a cable, and exact locality (2026-12-07)

Closes gap 2 of `2026-12-07-mass-tower-colour-walk-and-cabled-cut.md` (PR #12643) and replaces the
`ε`–`N` reading of `FilteredLocality` with exact identities. Owner, verbatim: "Ok. Go"
(colour-`k` cabled trace); "Can you make the bound exact with the categorical setup? Not just an
epsilon Delta bound".

No measured value enters any statement below.

## Literature first

- Ocneanu / Jones conditional expectation and the Markov property: Jones, *Index for subfactors*
  (Invent. Math. 1983) §3; Jones, *Hecke algebra representations of braid groups and link
  polynomials* (Ann. Math. 1987) §5.
- Jones–Wenzl projectors absorb generators as scalars (`P g_i = q P` for the `q`-symmetriser):
  Wenzl 1987; Kauffman–Lins 1994, ch. 3.
- Corpus: `OcneanuExpectationLadder.E_step` (one expectation step keeps a window, preserves the
  trace, is `H n`-bilinear on it), `OcneanuExpectationHecke` (the expectation constructed on the
  Hecke tower), `HeckeSandwichReduces.towerSpan_of_braided`. Corpus grep found no cut through a
  multi-strand cable (`cable` + `tr (` under `QOU/MassTheory`, `HeckeTemperleyLieb`); `CableTrap`
  treats two crossing cables.

## Results (Lean, standard axioms only)

`QOU/MassTheory/MTower/CableCut.lean`, on any braided Markov tower with an Ocneanu expectation:

| Theorem | Statement |
|---|---|
| `E_left_linear` | `E(M+1)(x y) = x E(M+1)(y)` for `x` in the window `0 … M` (from the tower span and the two Ocneanu rules). |
| `reduce_to_cable` | Each `b` in the window `n … L+j` has a stand-in `b'` on the cable window `n … L` with `tr(c b) = tr(c b')` for all `c` in `0 … L`, and `tr b = tr b'`. |
| `absorbs_of_gens` | If `P g_m = c_m P` and `P g_m⁻¹ = d_m P` on the cable generators, then `P y ∈ K·P` on the whole cable algebra. |
| `cable_cut` | If `P` is in the cable algebra and absorbs it: `tr(a P b)·tr(P) = tr(a P)·tr(P b)`. |

No idempotence and no division are used. This is the colour-`k` analogue of the one-strand cut
`chain_tr`: pieces glued along a `k`-strand cable carrying `P_k` factorise, with one factor `tr(P)`
per interface.

`QOU/MassTheory/MTower/LocalityRenewal.lean`, over any commutative ring:

| Theorem | Statement |
|---|---|
| `observation_renewal` | `S_{N+j}(c) = S_N(c) + ρᴺ·S_j(c(N+·))`: the remainder beyond radius `N` is exactly the same law, scaled by the weight `ρᴺ` of the pure raising word. |
| `slot_renewal` | `f_{N+j}(x) = f_N(x) + f_j(q^{−2N} x)`: the depth beyond `N` is exactly the same slot at the rescaled argument (the `q`-shift of `Li₂^q`). |

So locality is exact, not an `ε` statement: the remainder is a known computation (the same
law, or the same slot at a shifted argument), and its size bound in `FilteredLocality` is a
consequence.

## Named gaps

1. Instantiate `cable_cut` with `P = P_k` on the Hecke tower: show the `q`-symmetriser lies in
   the cable window and satisfies the generator absorption of `absorbs_of_gens`. That is the
   standard Jones–Wenzl relation, but it is not instantiated here.
2. Carry `cable_cut` through a chain of more than two pieces (the colour-`k` `chart_chain`).
   It should be the same induction as `AtomWordCutTrace.chain_tr`, but that is not done here.
