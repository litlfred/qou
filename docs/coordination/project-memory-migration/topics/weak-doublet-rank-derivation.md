---
name: weak-doublet-rank-derivation
description: 2026-12-06 can weak doublet rank 2 be derived; PR 12550, issue 12549
---
2026-12-06 PR 12550 / issue 12549 (scope a). Weak doublet V is axiom 5 (Lambda^2 V = 1); colour W rank 3 is N34.
- Self-dual + Hecke quadratic + braid relation + End(VxV) 2-dim => TL, |d| = q+1/q (rank 2 categorical). Non-self-dual Hecke fundamentals have free N (z_N = q^N/[N]).
- Axiom 5 does NOT force fibre dim 2: explicit n=3 fibre has antisym channel rank 1. The C(n,2) count in volume-from-rigidity is classical-only. n=2 needs flat classical limit (sigma(q=1)=flip, tr = n).
- Rank 2 == convention D (y_(1^3)=0 iff z(q+1/q)=q^2). Rank-3 weak: z_3=0.4493 vs z_D=0.6127.
- Open: why V self-dual, why two channels, flatness. Next: test axioms 2-4 on n=3 model; Lean for flat limit. Wenzl/Bichon not in library.
- Round 2 (owner chose Lie-algebra reading of axiom 3): axiom 3 == V simple, fibre-blind, holds for W too, not a rank selector. Proposed split 5a categorical (TL, |dim|=q+1/q) / 5b flat classical limit (n=2); wording NOT applied, needs owner approval. n=4 fibre model also exists. 5b needed by Riemann-Roch rank factor, dim g=n^2-1 (fluid), genus-chain step 1, Gibbs pivotal spectrum (Gibbs thread told). Lean (sorry-free, PR 12550): WeakDoubletTLBraid.lean, WeakDoubletFlatRank.lean in QOU/BraidsAndKnots. Audit: docs/audits/2026-12-06-axioms-3-5-reformulation-and-downstream.md. Still open: why V self-dual, axiom 4 categorical Chern formula, z3 scoring.
- Round 3 (owner: axioms hold nothing internal; flatness is downstream, issue #12554): q-free condition (N) rank-naturality (s+r=n^2, s-r=n); block conj:fibre-rank-naturality + class RankNaturality (Conditional). Process explanation, Lean: trace of idempotent is natural, so channel ranks constant along a continuous family on preconnected space (WeakDoubletChannelRankConstant.lean). Prior art held: Bichon, Etingof-Ostrik (fibre dims free). Lit list sent to coordinator. No compute depends on (N); nothing wired. Open: fibre Lambda^3=0 test for convention D, which rows depend on n=2 alone, z3 scoring (asked neutron thread).
