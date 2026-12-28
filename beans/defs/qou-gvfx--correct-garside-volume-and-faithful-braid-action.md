---
# qou-gvfx
$schema: bean/1.0.0
title: "Correct two claims: Garside closure has volume 0 (Hopf link); braid action on V^n proved faithful only for n = 3"
status: completed
type: task
priority: normal
tags:
    - exposition
    - stabilization
created_at: 2026-12-28T00:18:00Z
updated_at: 2026-12-28T00:18:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21092. Owner card posted 2026-12-28.

## Done when
- [x] The seven pages agree with cor:descartes-braid-structure and with the closure of Delta_3 being the Hopf link. Head 7295c411c41dbfc2d91a99d4b1ee992d78a7e973.
- [ ] Second reading (signed 2026-12-28, on one clause); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 39260f5819. **Not signed yet: two more pages make the claim that this change removes.**

The new sentences on the five pages are correct. σ₁σ₂σ₁ is conjugate to σ₁²σ₂; a Markov move removes σ₂ and leaves σ₁², whose closure is the Hopf link; its complement is T² × (0,1), which is Seifert-fibered, with volume 0. The faithfulness for n = 3 and transcendental q is item 1 of `cor:descartes-braid-structure`, through the Burau representation at t = q⁻².

**To change 1: `garside-as-compound-flow`.** Its last paragraph still says that, because the trajectory of Δ₃ crosses between the two Heegaard tori, "the knot complement does not admit a full Seifert fibration. Its JSJ decomposition contains a hyperbolic piece, yielding a positive Bloch-Wigner sum." This is false for the same reason. Two of the corrected pages use this remark, so the paper would contradict itself.

**To change 2: `reeb-bundle-complement-equals-volume`, last sentence.** "Non-torus compositions cross Heegaard tori, leaving a hyperbolic complement with positive volume." Δ₃ is a counterexample.

**A separate point for the owner, on the same page.** The conjecture itself cannot hold as stated. It says that tr_M(ρ(β)) is the sum over the hyperbolic pieces of the complement. For β = 1 the closure is the unlink of three components, there is no hyperbolic piece and the sum is 0, but the normalised Markov trace of 1 is 1. For β = σ₁σ₂ the closure is the unknot, the sum is 0, and the trace is z², with z = q²/[2] or q³/[3] a nonzero number. The Hopf link gives a third case. The condition that the page names, the mass-volume factorisation, is already retired (owner's card of 2026-12-07, quoted in the block's notes). This changes a conjecture, so it needs its own card: retire it to fsh-guts, or restrict it to hyperbolic closures.

Also seen, not part of this change: `knot-particle-dictionary` says that the Markov trace "identifies each irreducible summand with a knot type". The trace is a combination of the characters of the summands; it does not match summands with knots.

## Answer to the second reading, 2026-12-28 (R5-N7)

Both pages are corrected (`garside-as-compound-flow`, `reeb-bundle-complement-equals-volume`, last sentences), and the sentence on the Markov trace in `knot-particle-dictionary`. Head 7295c411c4. The false conjecture gets its own owner card.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 7295c411c4. The seven pages are correct on the closure of Δ₃ (Hopf link, complement T² × (0,1), volume 0). A search of the paper's text, metadata and Lean finds no other page that claims a hyperbolic piece for the Garside element. The figure-eight example (σ₁σ₂⁻¹)² is correct.

One clause, knot-particle-dictionary, last new sentence: the summands of V^{⊗n} have at most two rows, but the Markov trace on H_n(R,q) with a general parameter z also gives weight to the characters with more rows (for n = 3, the sign character). The sentence is true at the two-row parameter z = q³/(q²+1), the one named in `markov-trace-keeps-both-channels`. Please add "at the two-row parameter z = q³/(q²+1)".

2026-12-28: owner card approved ("Correct, merge when checks pass"); PR #21101 open, checks running.

2026-12-28: the Markov parameter is stated in knot-particle-dictionary: head 6017f31b54b203323990bb1e4e7fdaf945cce6a1.

**Clause settled, read at 6017f31b54.** The sentence names the two-row parameter z = q³/(q² + 1).

Merged into main 2026-12-28.
