---
name: typed-bor-crossings-result
description: 2026-11-18 typed crossings on β_Bor's six crossings (pre-registered in qou-99qc): tr_M same for all p/n placements; only odd-quark-in-middle is a 3-term γγ product
metadata:
  type: project
  modified: 2026-11-18T16:06:27.120Z
---
The owner asked for this on 2026-11-18. The rule was pre-registered in qou-99qc at 16:05Z:
- each crossing of β_Bor=(σ₀σ₁⁻¹)³ takes C(f,f′;σ) from def:typed-crossing-operator;
- negative crossings take C⁻¹, which is my choice;
- all six placements are computed: uud with d at position 0/1/2, udd with u at position 0/1/2.

Results, exact in q:
- tr_M at z_D is q²(3q⁴+2q²+3)²/(q²+1)⁶ for ALL six (0.99991207 at proton q₀). n is p with σ₀↔σ₁ flipped and words reversed, and the trace is invariant under that, so the trace cannot split p from n.
- Three-term photon pairs (φ₀₁=0) reach ONLY the middle placements, p:d@1 and n:u@1: two real pairs each, the same λ for p and n. Checked at q=11/10, 13/10 and 3. Bare β_Bor is not reachable by three-term pairs.
- One-term photons reach nothing (only λ=0).
- Four-term/switched photon pairs reach all six placements (numeric at q=11/10, plus the flip-reverse symmetry).

Scripts: /tmp/claude-0/-home-user/9a111df6-6046-5e3b-a603-b07b017bfd99/scratchpad/typed/.

**Why:** this is the n–p break search ([[bor-two-photon-factorisation]]).

**How to apply:** treat it as a measurement, not a selection. Do not choose the middle placement as "the" nucleon without an owner ruling.

2026-11-18 19:05Z: the owner made the switched photon last term (σ₀σ₁⁻¹) a WORKING ASSUMPTION (recorded in qou-99qc). It is the same photon set and the same three-term photon, so no scored number moves. Under it, β_Bor = γ′(0,0,qh)·γ′(0,0,−q⁻¹h). The sibling's H₅ result: placing photons on (σ₂,σ₃) inside β changes the trace by a constant that depends only on the pairing (+0.301% / +0.245% / −0.277%) and never on the slot, so it does not split p from n either.

2026-11-18 19:20Z, model A (down quark = reversed strand), closure test T1: all orientation patterns of the Borromean rings are isotopic (SnapPy L6a4 self-isometries map meridians to ±meridians, reversing one or two components). So every closed-link invariant gives p = n. A can only work through an open-element (non-closure) quantity. Sibling PR #8517 `trace_flip_reverse` proves the reversal invariance the trace no-go needed.
