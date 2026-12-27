# gr H₃ as the quadratic algebra on the photons: results (2026-12-22)

`python3 probe.py` → `probe.json`. Exact sympy arithmetic over ℤ[h]. Preregistration:
`PREREGISTRATION.md`, committed first. The sanity checks pass: both Hecke relations, the braid
relation, and V = σ₀σ₁⁻¹.

| prediction | outcome |
|---|---|
| Q1 μ onto over ℤ[h]; R free of rank 7 with an integral basis | **pass** |
| Q2 W⊗R + R⊗W = W⊗³ over ℚ(h) (rank 27) | **pass** |
| Q3 the same over ℤ[h] (unit invariant factors) | **pass**: 27 pivots, every one ±1 |
| Q4 dim(R ∩ τR) = 5 | **pass** (rank R + τR = 9) |

## The relations

Write a, b, v for the images of σ₀, σ₁, V in gr₁. Over ℤ[h], R has the basis

    a² = 0,  ab = 0,  av = 0,  b² = 0,  vb = 0,
    va = bv + h·ba,      v² = ba.

So gr₂ is free on ba and bv. The quadratic algebra T(W)/(R) has Hilbert series 1 + 3t + 2t², the same
as gr H₃ (ranks 1, 3, 2), over every commutative ring.

## Why degree 3 vanishes (the human reason behind Q3)

In degree 2, every element is a combination of ba and bv: the seven relations rewrite all nine
monomials into these two. A degree-3 monomial is x·y·z = x·(yz), and yz is a combination of ba and bv,
so x·y·z is a combination of xba and xbv. But xb = 0 for every generator x, because ab = b² = vb = 0.
So every degree-3 monomial vanishes. No division is used. That is why the elimination needed only
unit pivots.

## What this changes

Nothing in any content block. The audit row "gr H₃ quadratic, dim R = 7: measured, not Lean" can now
be stated over any commutative ring, and the argument above is short enough to formalise directly.
The relation va = bv + h·ba carries the one place where q enters. At h = 0, gr H₃ is the same quadratic
algebra with va = bv.
