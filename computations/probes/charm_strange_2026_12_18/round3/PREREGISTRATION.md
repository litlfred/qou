# Round 3 preregistration (written before any computation or data look; 2026-12-25)

Corpus: read-only the repo, branch claude/tau-t26-analogues-2026-12-25 @ 4b01bd73ec9 (main c111686de37 + 1).
Paths relative to folio/quantum-observable-universe/ unless they start with docs/ or computations/.
Rules: ../common-brief.md. No empirical value in any derivation; no fitting; no choice by miss.

## Question
Bring–Prym Yukawa Y(s,t) = H(μ(s⊗t)), μ: H⁰(K+L) ⊗ H⁰(K+2L) → H⁰(2K+3L) ≅ H⁰(2K) (multiplication of sections),
Q ∈ H⁰(K+L), u^c, d^c ∈ H⁰(K+2L) (corpus), H_u, H_d ∈ H⁰(2K)^* spanning A₄-isotypic directions.
Test: (χ_u, χ_d) ∈ {1, 1', 1'', 3}², χ_u ≠ χ_d (and, for completeness, χ_u = χ_d).

## Steps and criteria (fixed now)
S1 (corpus). file:line of the Kummer-sector assignment of Q, u^c, d^c, H; classify each as DERIVED (theorem from
   stated inputs) or CHOICE (N-/F-table entry or zero-instance class). Also record any corpus A₄-character
   assignment of matter or Higgs (expected: none).
S2 (structure, no data). A₄-character of H⁰(K+L), H⁰(K+2L) (holomorphic Lefschetz + fixed points of A₄
   elements on Bring's curve, exact sympy), and of H⁰(2K). Selection rule: Q·u^c·H_u allowed iff
   1 ⊂ χ(Q)⊗χ(u^c)⊗χ_u (same for d).
S3 (textures, exact). For each allowed (χ_u, χ_d): the A₄-covariant bilinear forms (sympy linear solve), Y†Y,
   singular-value spectra per sector, 3×2 sorted-mass array, its 2×2 minors, h12, h23, CKM (= U_u† U_d,
   or "unphysical" if a sector is degenerate), possibility of the ordering u<d, c>s, t>b for SOME
   positive sector scales (scales drop out of h; ordering possible ⇔ the pattern of Lemma D(5) is realisable).
   Kill criteria, applied in this order:
   KC1  needs any number or direction not fixed by a corpus file:line (VEV alignment in a 3, copy
        coefficient when a character has multiplicity > 1, ratio of the 3_s / 3_a couplings, number of
        Higgs doublets beyond the corpus) → kill (structural results still reported, marked KC1).
   KCdeg a sector spectrum with two equal masses that the ordering needs to separate → fails KC5.
   KC5  ordering u<d, c>s, t>b impossible for all positive sector scales → kill.
   R1   texture reduces to a diagonal generation-dependent exponent (route 1) → flag, do not pursue.
S4 (lemma). Use OrderingFlipNeedsRankTwo (on main) to state which assignments can flip (nonzero minor of the
   right sign) and which cannot (rank-1 sorted-mass array).
S5 (data). ONLY for an assignment that passes KC1 and KC5. Observables and tolerance as round 2 §E
   (|ln(pred/obs)| ≤ ln 1.25 on h12, h23, u/d, c/s, t/b; q₀ = 1.10997858275 if q enters; values as round 2,
   flagged unverified). If none survives: no data are typed, the block says so.
Lean: a draft for any clean structural statement (CommRing, no sorry); single-file check with local
lean v4.24.0 if Mathlib oleans are available, else unbuilt and said so.
