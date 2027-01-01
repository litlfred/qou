---
# qou-jenr
$schema: bean/1.0.0
title: 'N46 Kesten/FPdim principle: does the fibre functor preserve FPdim? (conj:fibre-preserves-fpdim)'
status: todo
type: task
priority: normal
created_at: 2026-12-13T13:09:34Z
updated_at: 2027-01-01T20:00:00Z
parent: qou-nr46
targets:
    - 'conj:fibre-preserves-fpdim'
    - 'conj:fibre-polynomial-growth'
---

Tracks conj:fibre-preserves-fpdim (added 2026-12-13, thread Close fundamental named choices, PR 14108). Principle: rank tau(V) = FPdim V, Kesten form n^{2k} <= C(k+1)^e dim Hom(1,V^{2k}). Proved: equivalent to n=2 given Catalan counts (FibreCoamenability.lean). Open: (a) derive the principle from the QU axioms or show it independent; (b) formalise dim Hom(1,V^{2k}) = Cat_k for TL in Lean; (c) the owner's remark that frame coaction gives Dirac jet order may bear on it. Do not close while the principle is open.


## Progress (2026-12-17T06:40:41Z)
- Merged PR `#15366` (`9569529bfe17`): 28-theorem ring-first Lean 4 module `QOU.BraidsAndKnots.MaximalTorusWeightCompletenessAndSl3ModularN46` + 85-dps witness (`9/9` assertions) proving Option-4 2-strand maximal-torus & intrinsic KMS/Reeb modular-clock `[Temperley-Lieb Process x KMS Clock]` CSCO completeness (`2n^2 - (2 + n(n+1)) = (n-2)(n+1) <= 0 <-> n = 2`), universal rank-3 degree-5 tensor-clock collapse, Reeb spinor neutral-vector obstruction `U_* v_0 = v_0`, division-free companion independence witness `E in SL_3(Z[q,q^-1])`, and modular `M_E` spectrum.
- Merged PR `#15367` (`3a0265221ccf`): upgraded `conj:fibre-polynomial-growth` (`fibre-polynomial-growth.md`), `DR-1101.json`, `intro-named-choices.md`, and 5-locale `introduction.po` (`5/5` untainted blind round-trip QA), keeping `N46` counted in the `16` active named choices per owner Q2 tap.

## 2026-12-20 — tensor-power dimensions in Lean (PR #16127)
Ribbon trace multiplicative (#16086) gives dimR [n] = δ^{n+1} in the TL ribbon category (dimR_vpow, dimR_incl). Remaining for the principle: positivity / uniqueness of the positive character (Perron–Frobenius) and the identification with the fibre rank. Session https://claude.ai/code/session_01Qmmkt6YsGenE59W7DeRwEr
- 2026-12-20: owner picked N46 on a card. PR #16139: dimR_retract, dimR_split (dimension additive over direct sums). With #16086 the quantum dimension is a fusion-ring character. Next: identify it with the fibre rank / FPdim (positivity + uniqueness).

## 2026-12-20 — co-amenability derived from axiom 3(b) (PR #16148, issue #16144)
Owner steer: "Try. On observability axioms. See noether cooev ring". `QOU/Core/VacuumNoetherianCoamenable.lean`: condition 3(b) (Noetherian vacuum ring, `fibreRank_le_two`) gives n ≤ 2; faithfulness on the TL invariants (`InvariantsFit 2 n catalan`, Cat₂ = 2) gives n ≥ 2; so n = 2 = FPdim V (`fibreRank_eq_FPdim`) and the fibre functor is co-amenable (`QuantumObservableUniverse.coamenable`). The co-amenability premise is no longer an assumption. What is still assumed: the invariant embedding (InvariantsFit), i.e. that Hom(1, V^{⊗2k}) has the TL count Cat_k and embeds in the fibre.

## 2026-12-20 — n ≥ 2 from the axioms given loop scalar ≠ 1 (PR #16162, issue #16161)
Owner: "Can we. Derive?" (the invariant-embedding premise of #16148). It is used only for n ≥ 2. `QOU/Core/FibreRankLoopScalar.lean`: n = 0 is excluded by the axioms (volume form + faithful τ); n = 1 forces the loop scalar τ(ev∘coev) = 1 (snake identity). So loopScalar ≠ 1 + axiom 3(b) ⇒ n = 2 ⇒ co-amenable (`coamenable_of_loopScalar_ne_one`). Rank-one fibres exist at loop value 1 (Bichon 2003), so the condition is needed unless added as an axiom; owner card pending.

- 2026-12-20 13:11Z owner card: "Keep it as a hypothesis" (loop scalar ≠ 1 stays a hypothesis, not an axiom; no paper change).

## 2026-12-20 — rank one excluded by two-strand chirality (PR #16196, issue #16195)
Owner: "look at observability axioms ... all the axioms". Condition 5 chirality τ(β) ≠ τ(β⁻¹) excludes rank one (rank one forces τ(β)² = id via snake + hexagon + naturality against ev). `fibreRank_eq_two_of_chiral`, `coamenable_of_chiral`: N46 now rests only on stated axioms. Lean structure lacks the chirality clause; stated as hypothesis `TwoStrandChiral`. Paper axiom 3(b) says "(b) fixes the fibre rank two ... which no other condition here does" — inaccurate for rank one (R[x]/(x²) is Noetherian); wording fix offered to owner.

## 2027-01-01T19:30Z claimed (thread "Narrow the mass tower's unknowns")
Claimed for the Jan 1 one-rule sort of the mass and spectrum group plus loose singles (list: /mnt/project-files/conjecture-tally-2027-01-01/tally.md). Verdicts: /mnt/project-files/conjecture-tally-2027-01-01/mass-loose-verdicts.md.

## 2027-01-01T20:00Z claim released (thread "Narrow the mass tower's unknowns")
PR 22581 merged 19:56Z applied the one rule to its block (see the verdict file). This bean's own task is not finished by that, so it returns to the pool.
