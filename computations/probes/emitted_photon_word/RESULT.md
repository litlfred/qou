# Result: no emitted photon comes out of the γγ words up to 14 crossings

2026-12-26. Setting, conditions and tests: `PREREGISTRATION.md`, with its amendment of S2.

| list | words that decay and keep the strands (S1, S3) | linked (S2′) | P1 exact | P2 neutral part | neutral part in the class of `1 + xV` |
|---|---|---|---|---|---|
| up to 4 vertices (8 crossings), main | 23 | 7 | 0 | 1 | 0 |
| 5 and 6 vertices | 495 | 212 | 0 | 76 | 0 |
| 7 vertices (added after the main list) | 1946 | 1118 | 0 | 395 | 0 |
| with mirror vertices, up to 4 (not ruled) | 418 | 184 | 0 | 47 | 0 |

* **P1 fails for every linked word**: 1337 with the ruled vertices, 184 with mirrors. In each the photon
  strands also carry isospin. `B` itself is never invariant, so conjugation cannot help and the failure
  covers the whole class of the photon.
* **P2 holds for some**, so the photon of the definition appears as the isospin-free part of the final state. The
  shortest is `V₃V₂V₃V₂ = σ₃(σ₂²σ₄⁻²)σ₃⁻¹`, 8 crossings, with `φ = (−(q²+1)/q³, 0, 0)`. It uses no `V` on the photon strands.
* **Every P2 hit is a product `(1 + aσ₀)(1 + bσ₁)`**, up to a factor. The two crossings then act one after the other. Any
  such product satisfies the definition, so P2 is a weak test here.
* **The photon of the γγ words does not appear.** Those photons are `γ(0,0,x) = 1 + xV`. Whenever the neutral part is one
  element (words not covered: see below), its characters differ from those of every `s(1 + xV)`. Characters do not change under
  conjugation, so the whole class is excluded for these words.

Words not covered by the last item, ruled vertices: 101 (68 have no neutral part, 33 have entries with different
elements). With mirrors: 6 (no neutral part).

**Answer under the preregistered rule: it pops out only as a neutral part, not exactly.** The vertex photon does not pop
out even as a neutral part. The last test was added after the first run.

## What a failure of P1 rules out

It rules out the photon of `def:photon`, which commutes with isospin. It does not rule out a physical photon: the
electromagnetic current has a part of isospin 0 and a part of isospin 1. The photon strands never carry a net `I₃`: the
nucleon gains one unit, the lepton strand loses it, and every crossing preserves the sum. So what leaves is neutral, and
"carries isospin" above means total isospin only. How much of it has isospin 0, 1, 2 or 3 has not been computed.

## Expected and found

P1 fails: expected (85 %). P2 holds for some word: not expected (25 %). P3: 45 %, holds.

## Checks

* Controls: `1 + xV` and a general `γ(φ)` placed by hand are recognised; `σ₃²` is seen to carry isospin; the earlier count, 23 of
  30 decay words in `V₀, V₁`, is reproduced.
* `confirm.py` repeats three P2 hits over `ℤ[q]`: `V₃V₂V₃V₂`, `V₁V₃V₄V₂²`, `V₃V₂²V₄V₂`. The other zeros, including "split", are
  zeros modulo `2147483629` at two random `q`. That is not a proof, against the preregistration, which asked for an exact
  check of each; the chance of a false zero is negligible.
* S4: the first two of these three words pass the sign test at `q₀`; `V₃V₂²V₄V₂` fails it at the shape `(4,3)`.

## Limits

The three dual strands of the photon pair do not cross anything (choice). The lepton strand is a second copy of `V` (assumed). The
image of `H₃` in `End(V^{⊗3})` does not see its sign character. Words longer than 14 crossings are not covered, and there is no
general proof that P1 fails.
