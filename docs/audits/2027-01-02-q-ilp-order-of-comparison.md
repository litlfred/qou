# Is the q-ILP's order of comparison derived? (2027-01-02)

Bean qou-6ldx. Follows [the q-ILP with exchanges](2027-01-02-q-ilp-with-exchanges.md) and
[the cost order and the bond split](2026-12-27-qilp-cost-order-bond-split.md). Owner card tap 16:14:37Z,
"Yes, say it and open": the page of the q-ILP now calls the order a choice, and the super-time remark is limited to states without
exchange. The order and every number stay as they are. No measured value is used, and no order is preferred because it binds.

`def:fixed-strand-q-ilp` compares the number of crossings, then the number of active pairs, then the action.

Status words: **Lean** = `QOU/Nuclear/ExchangeOrderPrice.lean` unless another file is named; **exact** = exact arithmetic by the
scripts in `computations/probes/q_ilp_order/`; **by hand** = a short argument here; **reading** = an interpretation.
"Trace" is the normalised rank-two Markov trace with z = q³/(q² + 1). At q = 1 it is 2^(loops) / 2^(strands).

## Answer

1. **The order is a choice.** No axiom, and no principle now in the paper, fixes it. The paper supports "crossings first" inside
   two classes of words: positive words on any number of strands, and words in σ₀ and σ₁⁻¹ on three strands with at least two
   σ₁⁻¹, which includes the single nucleon. It does not for two joined nucleons, which have six strands.
2. **The choice comes down to two inputs**: whether the trace is a cost or a weight, and, if it is a cost, what one crossing
   costs.
   - *Trace as a cost, a price t for each crossing.* At q = 1 no exchange is cheaper than none when t ≥ 2, for any number of
     nucleons, and two swaps between two nucleons are cheaper than none when t < 2 (Lean). So for this trace the break-even price is exactly 2. The full-trace action in the
     definition can have another threshold (section 4).
   - *Trace as a weight*, as in a partition function. At q = 1 no exchange weighs more than none, at any price t ≥ 1 (Lean). For q a
     little above 1 and no price, two nucleons that are linked but exchange nothing weigh more than two apart (exact).
3. **The price q, the only one the paper singles out, is too low near q = 1.** It is too low for an inverse join at every q, and for a
   positive join below q ≈ 1.27 (Lean). With the framing removed both break even at the loop value q + q⁻¹, which is above q for
   every q (Lean). The paper states q as an input, for a different situation: two further crossings of the same two strands.
4. **So "crossings first" is not what least action gives once exchanges are allowed.** It is an independent choice. To
   replace it by one priced action that keeps nucleons apart, with this trace, the price must be above 2 at q = 1, and above
   q(q² + 1), about 2.5, for an inverse join at q = 1.11.

## 1. Each candidate

| Source | Does it fix an order? |
|---|---|
| The axioms of the universe and of the Standard Model | No. The pages that state them name no cost to be minimised |
| `def:confinement-ilp` | No. Its cost is an arbitrary function |
| `prop:least-action-principle` | Partly. For positive words, fewest crossings = least degree of the trace. It says nothing about active pairs, and it fails with inverse crossings: one inverse join lowers the degree by 3 |
| `prop:alternating-word-degree` | Partly. Least degree = fewest crossings for words in σ₀ and σ₁⁻¹ on three strands with at least two σ₁⁻¹. This covers one nucleon, not two |
| `thm:borromean-core-least-action`, `thm:photon-vertex-least-action` | They select by the degree of the trace, for the words they treat. They do not compare crossings with the trace |
| `prop:q-ilp-crystal-limit` | No. It weighs a state by q^(−cost), so large q picks the least cost, but the cost is put in by hand |
| `rem:knot-operator-selection-postulate` | It minimises the size of the trace, and is stated as a postulate |
| `prop:priced-least-action` | Only after a price is put in. It says so itself: "The price is an input." Its item 4 orders crossings first near q = 1 if the values differ only at second order; exchanges break that, since 1 and 1/4 differ at q = 1 |
| `super-time-open-remark`, item 2 | It says that least action gives this order "once each crossing has a price". With exchanges that fails at the price q, so the sentence now carries the limit to states without exchange |
| The confinement programs (`prop:confinement-lp`) | They minimise the trace itself and do not count crossings. So the paper already uses two different rules |
| `prop:markov-trace-gibbs-free-energy`, `prop:bond-log-ratio-is-a-free-energy` (KMS, free energy) | No order, and the opposite sign from least action; see section 3 |
| `gluon-candidate-trace-order` | It compares five words under these rules, finds that they disagree, and leaves open which rule is physical |

"Crossings first" is also not the limit of the trace at large q. There the degree decides, and for two nucleons joined by one
crossing of each sign the degree is 4 against 8. That is not evidence for joining either: no joined pair was found that passes
positivity above q of about 1.5 (previous note, samples).

## 2. Trace as a cost: what a crossing must cost

Let a state with e crossings more than the nucleons apart have the priced action t^e · trace.

Here "trace" is the rank-two trace named above. By hand: a nucleon core gives the identity permutation, and each crossing between
nucleons that is put in gives one swap. Crossings that only link leave the trace at 1 when q = 1.

- **At q = 1** each further crossing divides the trace by at most 2 (`halves_at_most`, Lean). So t^e · trace ≥ 1 for t ≥ 2
  (`apart_least`), whatever the number of nucleons. Two swaps cost two crossings and divide the trace by 4, so they win
  exactly when t < 2 (`two_swaps_cheaper_iff`).
- **For every q** a crossing that joins a fresh strand multiplies the trace by z, and its inverse by z − (q − q⁻¹). Without the
  framing factors q² and q⁻² both are 1/(q + q⁻¹) (`join_price`). So q + q⁻¹ is the price of closing two loops into one.
- **With the framing kept**, at the price q an inverse join lowers the value for every q > 0
  (`inverse_join_at_price_q`), and a positive join lowers it exactly when q⁴ < q² + 1, that is q below about 1.27
  (`positive_join_at_price_q`).

These two items for general q are about one join. The value of two swaps between two nucleons at q ≠ 1 is not a
product of two such factors, though at q = 1.11 it is close to one for some words.

The owner's remark that an exchange "does not meet least action principles" is therefore true with crossings first and at q = 1, with a
price above 2 (about 2.5 for inverse joins at q = 1.11). It is false near q = 1 for the trace alone or with the price q.

## 3. Trace as a weight: the free-energy reading

If the trace stands for a partition function Z, the preferred state has the *largest* Z, since F = −kT ln Z. The value at q = 1 is
largest when nothing is exchanged (`apart_weighs_most`, Lean), and a cost for each crossing only adds to that (`weight_apart`).
So at q = 1 this reading favours no exchange, with no condition on the price. A pair that is only linked ties with two apart there.

For q above 1 it favours positive links unless a crossing has a price (exact, `linked_pair_weight.py`; all words pass the rows):

| q | apart | linked by two positive crossings | two swaps, largest |
|---|---|---|---|
| 1.01 | 1.000 | 1.010 | 0.260 |
| 1.05 | 1.000 | 1.054 | 0.303 |
| 1.11 | 0.997 | 1.125 | 0.374 |

A price of about 1.06 for each crossing reverses the first two at q = 1.11.

- The paper's binding functional ln(Z_free / Z_joined) is positive when the joined trace is *smaller*. In the usual sign that is a
  joined state of *higher* free energy. So calling it a free-energy difference does not say that the joined state is preferred.
  This is a point of sign for the two pages above, not an error in their numbers.
- The two pages do not say the same. `markov-trace-gibbs-free-energy` calls the reading a formal analogy and concludes that the trace
  "cannot occupy the partition-function slot": it satisfies KMS at β = 0, no dynamics is given, and one summand is negative.
  `bond-log-ratio-is-a-free-energy` calls the logarithm "a free-energy difference in the standard sense", of a signed observable,
  and leaves open whether it is the binding energy. Neither derives an order.
- Weighing a permutation by 2^(loops) is standard: it is Tóth's representation of the spin-½ Heisenberg *ferromagnet*
  (Lett. Math. Phys. 28, 1993). There the number of transpositions is random, with a weight for each, and the trace is a weight.
  The source was found through Goldschmidt, Ueltschi and Windridge, arXiv:1104.0983; Tóth's paper was not read.

## 4. What each order implies

| | Crossings first | Trace alone as a cost | Trace as a weight |
|---|---|---|---|
| Two nucleons, near q = 1 | apart | two swaps, trace 1/4 | no exchange at q = 1; for q > 1 without a price, linked |
| Proton–neutron against neutron–neutron | no difference | both join; isospin 0 falls further | no exchange in either, at q = 1 |
| Larger nuclei | apart, whatever Z and N are | everything joins into one body | no exchange at q = 1 |

**Isospin** (exact, q = 1). With each nucleon a colour singlet of isospin ½, the values are 4 apart, and 2/9 (isospin 0) or 14/27
(isospin 1) with two swaps. If these projected values are used in place of the full trace, two swaps win for t² < 18 in isospin 0
and for t² < 54/7 in isospin 1. So for a price between √(54/7) ≈ 2.78 and √18 ≈ 4.24 the isospin 0 pair joins and two neutrons
stay apart. No price there is derived. At q and at 2 both pairs join. The colour loop value, 3 at q = 1, lies in the interval, but nothing
makes it the price of a crossing. With only the colour singlets projected, two swaps win for t² < 12.
Spin is not included. Choosing a price there because it separates the two would be a fit.

**Larger nuclei, trace alone** (exact, q = 1, rows (A,A,A) for colour and all two-row characters for isospin). The most joins c that the
rows allow on A nucleons:

| A | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|
| c | 0 | 2 | 5 | 7 | 11 | 13 | 16 | 18 | 22 | 25 |
| best split into two | – | 0 | 2 | 5 | 7 | 11 | 13 | 16 | 18 | 22 |

- Up to A = 10 one body always beats any split by two joins or more. In particular four nucleons (7) beat two pairs (4), and three (5) beat
  a pair and one apart (2). A rule that counts bonds pair by pair does not do this.
- c is less than 3A, so the gain for each nucleon stays bounded.
- The rows do not depend on Z and N, so with the full rank-two trace this order does not tell nuclei of equal A apart.
- No nucleus is special in this count, and nothing in it stops a large body from growing.
- c counts exchanges that pass the rows at q = 1. That each is reached by a braid that also passes near q = 1, and with only c
  crossings, was not checked. Without that, nothing is claimed here for a price between 1 and 2.

## 5. What the paper now says

Three consistent statements were possible:

- (a) keep crossings first, and call it a choice on the page;
- (b) one priced action, with the price as a named input;
- (c) the trace alone.

The owner chose (a), which changes no result. Either of the others would change the definition and needs the owner's tap.
