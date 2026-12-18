# Results: S₅ types of the Bring 1-form Laplacian (bean qou-02zy)

Run of `probe.py` against PREREGISTRATION.md (4c37757733). All four predictions pass, in exact
arithmetic.

| check | result |
|---|---|
| P1: d₁d₀ = 0, every R(h) commutes with Δ₁ | pass |
| P2: spec Δ₁ = 0⁸ ∪ nonzero spec Δ₀ ∪ nonzero spec Δ₂ | pass |
| P3: every eigenspace is a sum of whole isotypic pieces | pass |
| P4: the harmonic space is one 4-dimensional type | pass |

**C¹ as an S₅-module.** The character on oriented edges is 60 on the identity, −6 on
transpositions and 0 elsewhere, so

C¹ = sgn ⊕ 4 ⊕ 3·4′ ⊕ 2·5 ⊕ 3·5′ ⊕ 3·6,

where 4 is the standard representation, 4′ = 4 ⊗ sgn, and 5′ = 5 ⊗ sgn (characters by cycle type
in `probe.py`). The trivial representation does not occur.

**Typed spectrum of Δ₁** (dimension of each eigenspace within each type):

| type | copies in C¹ | eigenvalue (dimension) |
|---|---|---|
| sgn | 1 | 10 (1) |
| 4 | 1 | 5 (4) |
| 4′ | 3 | **0 (8)**, 7 (4) |
| 5 | 2 | 2 (5), 4 (5) |
| 5′ | 3 | 4 (5), 6 (10) |
| 6 | 3 | 2 (6), 5 + √5 (6), 5 − √5 (6) |

Total: 0⁸ 2¹¹ 4¹⁰ 5⁴ 6¹⁰ 7⁴ 10¹ (5 ± √5)⁶, which is the Hodge split 60 = 29 + 23 + 8 with each
nonzero eigenvalue inherited from Δ₀ (through d₀) or Δ₂ (through d₁ᵀ).

**The harmonic space is 4′ ⊕ 4′**: the eight handle fields form two copies of the standard
representation twisted by the sign, under the left action on oriented edges used here. The
irrational pair 5 ± √5 lives entirely in the 6-dimensional type.

## What this does not establish

- It is a computation on one finite complex, not a Lean proof. The bean's "done when" asks for
  Lean; the Green function and harmonic projector are already in Lean on main, and the typed
  decomposition here is not.
- Which 4-dimensional type carries H¹ depends on the orientation convention for the action on
  1-cochains (an orientation-reversing convention twists by the sign); the probe fixes one and
  says which.
