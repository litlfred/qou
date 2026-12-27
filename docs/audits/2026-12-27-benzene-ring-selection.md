# Does the model select the shared ring of electrons in benzene?

Date: 2026-12-27. Bean `qou-vg0g`, `conj:benzene-threading-emergence`. Lean: [`QOU/Observations/RingOfElectrons.lean`](../../folio/quantum-observable-universe/lean/QOU/Observations/RingOfElectrons.lean), over an ordered commutative ring, no logarithm, axioms `propext`, `Classical.choice`, `Quot.sound`.

Yes, among the candidates in the paper's table, when each candidate is measured by the Markov trace of its braid word. The proof also covers the chain of bonds that the paper compares with the ring. Two statements beside the conjecture are wrong, and one rule has to be written down for the selection to hold.

## 1. The candidates

There are six `π` electrons, so every candidate is a word on six strands. A shared pair is two crossings (`rem:covalent-bond-order-and-lp-selection` counts `2k` for order `k`).

| Candidate | Word | Trace |
|---|---|---|
| Ring `T(2,6)` | `(σ₁ σ₂ σ₃ σ₄ σ₅)²` | `z⁴ tr 6` |
| Three pairs (Kekulé, Dewar) | `σ₁² σ₃² σ₅²`, moved by a braid | `(tr 2)³` |
| Chain of five bonds | `σ₁² σ₂² σ₃² σ₄² σ₅²` | `(tr 2)⁵` |

Here `tr n` is the trace of `σⁿ` on two strands and `z = q³/(q² + 1)` is the trace of one crossing. The inverse crossing has trace `q⁻¹/(q² + 1)`. The three traces are proved from the relations of the Hecke algebra and the Markov rule (`trace_ring`, `trace_pairs`, `trace_links`).

**What is assumed.** `Φ₁` is read as the logarithm of the trace, as in the H₂ item. The skeleton of 120 strands is the same for all candidates and is taken to contribute a common factor. The paper writes a braid word only for the ring. The words of the pairs and of the chain are my choice, with two crossings for a shared pair. These are readings of the paper's text, not theorems.

## 2. The result

| Crossing | Range | Ring lies below | Lean |
|---|---|---|---|
| `σ⁻¹`, the paper's attraction | every `q > 1` | up to five separate bonds | `ring_lt_bonds_inv` |
| `σ` | `1 < q`, `2 q² ≤ 3` | any number of separate bonds, also none | `ring_lt_bonds` |

The model's `q`, about 1.11, lies inside both ranges. The hypothesis class `BenzeneThreadingSelection` now has instances for both signs (`selection_inv`, `selection`). For `σ` some upper bound on `q` is needed: at `q = 1.5` the ring has trace 10.4 and three pairs have 6.5.

## 3. What does not hold

1. **Kekulé is not below Dewar.** `rem:benzene-threading-selection` writes `Φ₁(Kekulé) < Φ₁(Dewar)`. Both are three pairs along arcs that do not cross. A braid carries one set of arcs to the other, and a trace does not change under conjugation (`trace_conj`), so the two tie. The two Kekulé structures tie for the same reason. This is the same symmetry as in CH₄, but here it does no harm, because the ring is not one of the tied candidates.
2. **The number of crossings is not the reason.** The word of the ring has 10 crossings, as `ex:benzene-ring` says. The 12 in the table counts electron and proton crossings, which are not in the word.
3. **The rule "a shared pair is two crossings" is needed.** The word `σ₁ σ₂ σ₃ σ₄ σ₅`, one crossing for each neighbouring pair, has trace `z⁵` and lies below the ring for both signs and every `q > 1` (`chain_lt_ring_inv`, `chain_lt_ring`). It is not made of bonds, so the rule excludes it. The conjecture does not state the rule.

Point 3 also shows where the advantage of the ring comes from. Joining the strands into one word gives the factor `z⁴`, and `z < 1`. It is not special to the closed ring.

## 4. What this leaves

- The candidates are the table and the chains of bonds. A minimum over all words on six strands is false without the rule in point 3, and is not proved with it.
- The energy `E_res = α (Φ₁(Kekulé) - Φ₁(T(2,6)))` is positive, but its size is not claimed. The scale `α` is not derived.
- The chapter on organic chemistry compares the ring and the chain by an Alexander weight, 3 against 5. That is a different quantity from the trace. The two agree on the order of the ring and the chain of bonds.
- The paper's text is unchanged. The two corrections in section 3 and the rule in point 3 would be a separate change.

## 5. Literature

The Markov trace on the Hecke algebra and its use for torus links are due to Ocneanu and Jones (V. F. R. Jones, "Hecke algebra representations of braid groups and link polynomials", Ann. of Math. 126 (1987) 335). The step used here, which removes one strand of the ring and raises a power by one, is the usual reduction of `T(6,2)` to `T(2,6)`. No published result on benzene was used. This was written from memory of the paper by Jones and not checked against its text.

## All words made of shared pairs: no such minimum

The wider claim, that the ring is least among all words made of shared pairs, fails if the pairs may be braided freely. Take two pairs on three strands, `σ₁⁻²` and `σ₂ᵏ σ₁⁻² σ₂⁻ᵏ`. A numerical evaluation of the Markov trace in `H₃(q)` (floating point, not a proof) gives

| `q` | k = 1 | 5 | 11 | 21 | 31 | 41 |
|---|---|---|---|---|---|---|
| 1.05 | 0.914 | 0.913 | 0.911 | 0.903 | 0.880 | 0.820 |
| 1.11 | 0.838 | 0.829 | 0.773 | 0.203 | −4.4 | −41.5 |
| 1.30 | 0.720 | 0.136 | −15.4 | −3077 | −585011 | −1.1 × 10⁸ |

So the trace is not bounded below on such words, and it passes through zero, where `ln |tr|` has no lower bound. The paper therefore compares the ring with the named words only and states no conjecture beyond them.
