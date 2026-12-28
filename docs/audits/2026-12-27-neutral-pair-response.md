# Can the trace give the weak attraction between molecules?

Date: 2026-12-27. Bean `qou-zf5a`. Lean: [`QOU/Observations/NeutralPairResponse.lean`](../../folio/quantum-observable-universe/lean/QOU/Observations/NeutralPairResponse.lean), over a commutative ring (an ordered one for the sign), no measured value. Check: [`computations/probes/neutral_pair_response`](../../computations/probes/neutral_pair_response/RESULT.md).

The trace gives half of the London picture. Neutral bodies do not see each other at first order, and at second order the effect is proportional to the product of their sizes. The other half fails: the sign is wrong, and the size of an atom plays no part. The trace alone is therefore not a derivation of dispersion.

## 1. Setting

An outside strand passes once round each strand of a molecule, in the sense given by the product of the charges. For a pair of a proton and an electron this is `σ₂² · σ₂ σ₁⁻² σ₂⁻¹`. The change of the Markov trace is the counterpart of a polarizability. The charges and the rule "opposite charge, opposite sense" are the paper's. That one passage is the unit of coupling is my reading.

## 2. What is proved

| Statement | Lean |
|---|---|
| For a pair with the word `σⁿ` the trace changes by exactly `h² (1 + h z - z²) gₙ(h)`, with `g₀ = 1`, `g₁ = h`, `gₙ₊₂ = h gₙ₊₁ + gₙ`. There is no term of first order in `h = q - q⁻¹` | `response` |
| A pair bound by one inverse crossing does not answer at all | `response_inv` |
| For `q > 1` and every `n ≥ 0` the trace rises | `response_pos` |
| For links with charges `ε`, the squared sum has trace `κ (Σ ε)² + (1 - κ) Σ ε²` | `square_trace` |
| Between a neutral body with `N` strands and any body with `N'` strands this is `(1 - κ) N N'` | `neutral_count` |

The last two assume that every link has square of trace 1 and every product of two different links has trace `κ`. At `q = 1` links are transpositions and `κ = 1/4`. That the exact braid follows this count at second order is checked, not proved: eight cases with up to six strands agree exactly, with and without bonds inside the bodies (`linked_bodies.py`).

## 3. What this explains

- Two neutral molecules have no interaction at first order. The effect starts at `h²`, and it does not change when all crossings are inverted.
- The effect adds over the parts of a molecule, and between two molecules it is a product. This is the form of London's `C₆`.

## 4. What fails

1. **The sign.** The trace rises, so `Φ₁ = log tr` rises. In the model a lower `Φ₁` binds, so the linked molecules repel. London's effect is an attraction. The reason is general: a second-order shift of a ground state is downward, while the trace of an exponential of a real symmetric coupling moves upward. This concerns `σⁿ` with `n ≥ 0`; for `σ⁻³` and `σ⁻⁵` the factor changes sign.
2. **The size of the atom.** Every charged strand counts the same. Neon and methane have ten electrons each, so the rule gives them equal polarizabilities. The measured ratio is about 0.16.
3. **Hydrogen.** With the paper's attraction, one crossing `σ⁻¹`, a hydrogen atom would not answer at all. The corpus already has `α(H) = 9/2 a₀³` from the Coulomb problem.
4. **The distance.** Nothing in the count depends on the separation, so `1/R⁶` is not reached.

The alkane polarizability ratios come out within 8 %. That is not evidence, because the neon control fails and any count of electrons gives similar numbers. The `C₆` ratios fail the bar from propane on.

`rem:vdw-pskew-isolation-interpretation` identifies the van der Waals force with the part of `σ²` that is odd under `q → q⁻¹`. The leading effect found here is even in `h`. This does not refute an identification of operators, but it does not support it either. The paper's text is unchanged.

## 5. What is still needed

Polarizability is a squared length divided by an energy gap, and the trace carries neither. The route that has both is the Coulomb one, which already gives hydrogen exactly. Two steps are missing there:

- the additivity of the second-order energy over independent parts, which is algebra and can be proved;
- the size and gap of one C–H and one C–C bond, which the corpus does not have. This is the real blocker of the alkane test.

## 6. Literature

F. London, Trans. Faraday Soc. 33 (1937) 8, for the second-order form and `C₆`; A. Dalgarno and J. T. Lewis, Proc. R. Soc. A 233 (1955) 70, for hydrogen. Both are cited from the earlier corpus note `docs/audits/diatomic/2026-12-19-london-dispersion-narrowing-note.md` and were not read again.
