---
# qou-tcl5
$schema: bean/1.0.0
title: 'Spanning theorem: Jones normal forms are a basis of TL_n(δ) over any R; then blocks + Ext¹/HH² vanishing'
status: completed
type: task
priority: high
tags:
    - term-completeness
    - lean
created_at: 2026-11-27T21:05:00Z
updated_at: 2026-12-22T16:29:52Z
parent: qou-tcl0
---

Owner (Carl, 2026-11-27, thread "Prove when mass and binding terms are complete"):
picked "Spanning theorem in Lean" and "A and B" (also Ext¹ / HH² vanishing), and
"we need to show we have a basis set over any R".

## State of the corpus (measured on main 58947a16b)

Proved, any commutative ring: normal forms span (`TemperleyLiebNormalFormSpanning.span_range_elt_eq_top`),
`card NormalIdx m = catalan (m+1)` (`TemperleyLiebNormalIdxCatalan`), `Σ ballot² = catalan`
(`BallotNumbers.ballot_sq_sum_catalan`), trace nondegenerate iff `[k] ≠ 0`, `3 ≤ k ≤ n+2`
(`TemperleyLiebMarkovNondegenerate.nondegenerate_iff`), Wedderburn at n = 2, 3.
OPEN, named in `TemperleyLiebNormalFormSpanning` §"What is NOT proved": linear independence
of the normal forms for general n.

## Route

1. Independence at δ = 2 over ℚ via the q = 1 spin chain `e = |s⟩⟨s|`, `s = |01⟩ − |10⟩`
   on `(ℚ²)^{⊗N}`. Measured (exact integer arithmetic, scratch probe): for N ≤ 7 the images
   of all Catalan(N) normal forms are independent, and their lexicographically least nonzero
   entries `(out, in)` are pairwise distinct with value ±1 (echelon ⇒ independent).
   The pivot words read as parenthesis words (0 = "(", 1 = ")") recover the diagram.
2. Lift to `ℤ[δ]` by the (δ − 2)-adic specialisation argument, then to any R by base change
   of the presentation (`RingQuot` of the free algebra commutes with `R ⊗ –`).
3. With every `[k]` (k ≤ n+1) a unit: Wedderburn blocks of sizes `ballot(n,k)`, and Ext¹ = 0 /
   HH² = 0. Note: trace nondegeneracy alone does NOT give semisimplicity (`K[x]/(x²)` has a
   nondegenerate trace) — use the JW projectors + the dimension count from 1–2.

## 2026-11-27 update

- Step 1 merged: #9700, `HeckeTemperleyLieb/TemperleyLiebSpinChainTwo.lean` (spinRep, TL(2) over any R).
- Owner choice (via coordinator): use the O_q(SU(2)) PBW basis (#9731,
  `CompactQuantumMetrics/OqSU2PBW.lean`, basis over any commutative R with q a unit) for
  the rank-side dimension counts. Plan: the degree-≤N part of O_q(SU(2)) has rank
  Σ_{2T≤N} (2T+1)², i.e. the matrix-coefficient count behind `multiplet_rank_count`,
  now as a basis statement over any R rather than a sum identity. The TL pivot lemma
  covers the block side.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-19 — claimed (thread "Prove TL normal forms are a basis")
Step 1-2 (basis over any R) is ALREADY ON MAIN, reached by a different route than this bean planned:
`HeckeTemperleyLieb/TLRectBridge.lean` proves `linearIndependent_elt`, `normalBasis` and
`finrank_eq_catalan` (dim TL_{n+1}(δ) = catalan(n+1), any nontrivial commutative ring, any δ), via
`toEnd` into the planar-matching category and the Orzech surjective-endomorphism argument. The
"What is NOT proved" note in `TemperleyLiebNormalFormSpanning.lean` is stale; fixing it.
Step 3 state: `KaroubiTLDecomp` gives T δ N ≅ ⨁ S_s with ballot multiplicities and Hom(S s, S t) = 0,
`KaroubiTLSemisimple.endJWRectEquiv` gives End(S) ≃ K, both when every [k] is a unit. Remaining:
the algebra-level Wedderburn iso and Ext¹/HH² vanishing. No overlap with PR 15926 (Hom(1,V^{⊗2k}) count).

## 2026-12-19 PR 15956
PR https://github.com/litlfred/qou/pull/15956 — KaroubiTLWedderburn.lean (TL_n ≅ ∏ Module.End blocks of size tlMult, semisimple and Ext¹ = 0 when Gram values are units; non-vacuous at TL_4(5/2) over ℚ) plus the stale basis note fix. Checks: strangler clean, nonexact green, KG pass, axioms clean. Open: HH² vanishing. Bean stays in-progress.

## 2026-12-19 HH¹ = HH² = 0 added to PR 15956 (b86364444)
`HeckeTemperleyLieb/KaroubiTLRigidity.lean`: separability family for TL_{n+1}(δ) (matrix units of the Wedderburn blocks, carried along `tlWedderburnAlg`, which fixes scalars), hence `tl_hh2_eq_zero` (every K-bilinear 2-cocycle is a coboundary) and `tl_hh1_eq_zero` (derivations inner), over any commutative ring with the [k] units. Axioms clean; strangler/nonexact/KG pass. Every step of this bean is now proved; complete it when PR 15956 merges. Not covered (outside scope): bimodule coefficients, roots of unity.

## 2026-12-19 bimodule coefficients + root-of-unity counterexample (PR 15956, 617e1e23a)
`tl_hh2_bimod_eq_zero`, `tl_hh1_bimod_eq_zero` (any TL-bimodule, generic q). `tl2_zero_hh2_ne_zero`: at δ = 0, TL₂ → K[ε] and f(a,b) = ε(a)ε(b) is a non-trivial 2-cocycle, any nontrivial K. Open follow-up (not this bean's scope): HH² of TL_{n+1} at other roots of unity / more strands.

## 2026-12-19 15:3x literature check for the root-of-unity follow-up
Held source: Marin–Wagner, *Markov traces on the BMW algebras* (library/arxiv-1403.4021v2, §6.5). Their algebra TL̃_n(1) (x = a = ±1) is TL_n at δ = a = ±1 extended by one extra element C with C² = 0, e_i C = C e_i = δ C, and e_i e_j e_i = e_i + 2C for |i−j| = 1; free of rank 1 + Cat_n (their Prop. in §6.5, proved via BMW / Morton–Wassermann). So it is a square-zero extension of TL_n(±1) by the 1-dimensional bimodule where every e_i acts by δ. It does not split (checked by hand, char ≠ 2): a section s(e_i) = e_i + λC must have λ = 0 from s(e_i)² = δ s(e_i), and then the braid-like relation is off by 2C. Hence HH²(TL_n(±1), K_δ) ≠ 0 for every n ≥ 3 (δ = ±1, i.e. q a primitive 3rd/6th root of unity), cited, not yet in Lean. Formalizing needs TL̃_n as an algebra with a basis (Marin–Wagner's injectivity goes through BMW), which is the expensive part. Other roots of unity remain open here.

## 2026-12-19 δ² = 1 formalized (owner chose "Formalize it in Lean"), PR 16004, issue 16003
`HeckeTemperleyLieb/TLRootOfUnityHH2.lean`: `hh2_ne_zero` (cup product P∪Q of a (χ,χ₀)- and a (χ₀,χ)-derivation read off 2×2 triangular reps; not a coboundary when (p₀−p₁)(q₀−q₁) ≠ 0), `tl3_hh2_ne_zero`, `tl4_hh2_ne_zero` over any nontrivial K. Axioms clean. Open: n ≥ 5 strands (this construction degenerates; Marin–Wagner cover it, not formalized) and other roots of unity.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
PRs #15956 and #16004 merged. Re-checking the Lean on main before closing.

## 2026-12-22 completed (session_01Qmmkt8g4fxNdSNvS5gDFek)
PRs 15956 and 16004 are merged. On current main the cone compiles (45 modules), and `tl_hh2_eq_zero`, `tl_hh2_bimod_eq_zero`, `tl2_zero_hh2_ne_zero`, `tl3_hh2_ne_zero`, `tl4_hh2_ne_zero` print standard axioms only. The root-of-unity follow-up is qou-tcl6.
