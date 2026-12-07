---
# qou-wka6
title: DP-7 Chen iterated sums and GRT exponential over R
status: in-progress
type: feature
priority: normal
tags:
    - constructive
    - divided-powers
created_at: 2026-11-29T14:24:43Z
updated_at: 2026-12-07T04:25:19Z
parent: qou-ifwe
---

LiftingDescent/ChenMultiplicativeIntegralBridge (wordProd x w / |w|!; the word-product part is algebraic), BraidsAndKnots/RationalAssociator/GRTFlow and ExpHalfTrunc (Exp(y) = Σ L_y^k(1)/k!). Noncommutative: needs divided powers in a completed free or shuffle algebra; MathlibExt/MagnusChenAndAssociatorConjugation already has a division-free Magnus. Coordinate with qou-3fdg.


- **2026-12-01 (`17:07 EST` Owner Milestone Consolidation):** Re-parented from retired milestone `qou-b86f` onto unified milestone **`qou-ifwe`**.


- **2026-12-03T13:23Z (session_0151ZZJy1AVkFZ7kVUxgipSw), triage, no code:** the commutative Hurwitz construction (MathlibExt/HurwitzExpLog.lean, qou-w8fg) does not cover this: Chen's wordProd x w/|w|! and Exp(y) = Σ L_y^k(1)/k! are noncommutative. The natural home is the shuffle algebra over R, where a letter's divided powers are a^{[n]} = aⁿ (the word) since a^{⧢n} = n!·aⁿ, and the Chen series is group-like for the deconcatenation coproduct with no 1/n!. Plan: shuffle-algebra divided powers + group-likeness over R, coordinated with qou-3fdg. Research-sized; not started.

- **2026-12-07 (session_01Qmmkt7b4Fs8C9ztoj6BeGR):** Chen part done in PR #12754 (issue #12753): ChenDividedPowerSignature.lean, DP group-likeness + concatenation over CommRing via Hurwitz lift C(S w)·γ_|w|. GRT exponential (ExpHalfTrunc/GRTFlow) next.
