# Preregistration: N46 as co-amenability in a general braided category, and the Morrison–Peters–Snyder survivors

Date: 2026-12-13. Written and committed before any Lean for this test was run.
Thread: "Restate N46 as co-amenability" (synthesis PR 14200, attack A1; B3 and B5 in passing).
Owner steer, 21:27Z: "try to work on braided monoidal for many... it is clearer/cleaner".

## Literature first (all held as references)

- Kyed 2008 (`kyed2008-l2-betti-coamenable`, arXiv 0704.1582): Kesten criterion; a compact
  quantum group is co-amenable iff `dim u` lies in the spectrum of `Re χ_u` (Banica's proof).
- Neshveyev–Tuset 2014 (`neshveyev-tuset2014-cqg`), §2.7: co-amenability is equivalent to the
  classical dimension function being the amenable one, i.e. `dim F(X) = ‖Γ_X‖` for every
  object, where `‖Γ_X‖` is the norm of the fusion matrix. When the fusion ring is amenable
  (TL, SO(3)_q, (G₂)_q at generic q all are: their fusion rings are those of compact Lie groups),
  `‖Γ_X‖` is the Frobenius–Perron dimension.
- Banica–Vergnioux 2009 (`banica-vergnioux2008-growth-estimates`), Prop 2.1: polynomial growth
  implies co-amenability (formalised over ℕ in PR 14188).
- Bichon 2003 (`bichon2003`): TL has fibre functors of every rank n ≥ 2.
- EGNO 2015 (`egno2015`), §3.3: FPdim; §4: a fibre functor on a fusion category preserves FPdim.
- Morrison–Peters–Snyder 2017 (`morrison-peters-snyder2017`, arXiv 1501.06869), as read in the
  uploads audit (PR 14197): the nondegenerate braided trivalent categories under the
  1, 0, 1, 1, 4 bound are OSp(1|2), SO(3)_q and (G₂)_q. Their hypotheses include that the
  generating object X is self-dual with dim Hom(1, X) = 0, dim Hom(1, X⊗X) = 1,
  dim Hom(1, X^{⊗3}) = 1.

Already in the corpus (not repeated): `FibreCoamenability.lean` (PR 14108) and
`FibreGrowthWeakPremises.lean` (PR 14188) prove the Kesten bound ⇔ n = 2 for the TL Catalan
counts. The N46 thread recorded (21:26Z) that a count of dim Hom(1, X^{⊗k}) alone cannot pick a
fibre rank, since all Bichon fibres share them.

## What is new here

One theorem, stated for any generating object of any rigid braided category, with the category
entering through two integer data only:

- `m k = dim Hom(1, X^{⊗pk})` (a categorical count, period p: p = 2 for TL's V, p = 3 for the
  colour W, p = 1 for a trivalent X), and
- an integer `d` with `d^{pk} ≤ P(k)·m k` and `m k ≤ d^{pk}` for a polynomial P (the exact,
  limit-free statement that FPdim X = d).

## Predictions (fixed now)

P1. For a fibre functor of rank n with `m k ≤ n^{pk}` (invariants are a subspace), the Kesten
    co-amenability bound `n^{pk} ≤ C(k+1)^e m k` holds iff `n = d`. Expected: provable over ℕ,
    no sorry. This is "co-amenable ⇔ the fibre functor preserves FPdim".
P2. TL instance (p = 2, m = Cat_k, d = 2) recovers N46: n = 2. Expected: yes, reusing the
    Catalan bounds.
P3. Restriction: a rank-n TL fibre restricts to rank n² − 1 on V₂ (the SO(3)_q generator). If
    co-amenability holds on that subcategory with d = 3, then n² − 1 = 3, so n = 2. Expected:
    yes; the rank-3 survivor is the adjoint shadow of rank 2, not a rival rank.
P4. MPS does not narrow the TL fibre rank. Expected: within each survivor category,
    co-amenability forces rank = FPdim (3 for SO(3)_q, 7 for (G₂)_q, superdimension for
    OSp(1|2)); it never chooses between categories. Rank 2 is fixed by choosing TL, a category
    with no trivalent vertex (dim Hom(1, V^{⊗3}) = 0 by parity).
P5. B5 colour test: the colour object W (Λ³W invertible) is not self-dual
    (dim Hom(1, W⊗W) = 0), and its self-dual adjoint has dim Hom(1, X^{⊗3}) = 2 > 1. So the
    colour sector is outside the MPS hypotheses, and MPS does not narrow the colour rank to
    {3, 7}. Expected: negative (scope a). The "3" of SO(3)_q is a real self-dual 3, not the
    complex colour 3.

## What would count as failure

- P1 false or needing an extra hypothesis beyond the two inequalities: report it.
- P5: if the corpus colour vertex is in fact self-dual with a one-dimensional trivalent space,
  MPS would apply and narrow the colour rank; report that instead.

## Scope

A restatement: the N-count does not fall. Co-amenability is a premise (no instance), as in
PR 14108. No measured value enters any statement. Lean over ℕ, no q, no reals.
