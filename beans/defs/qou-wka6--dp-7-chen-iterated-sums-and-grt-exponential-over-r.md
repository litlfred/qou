---
# qou-wka6
$schema: bean/1.0.0
title: DP-7 Chen iterated sums and GRT exponential over R
status: completed
type: feature
priority: normal
tags:
    - constructive
    - divided-powers
created_at: 2026-11-29T14:24:43Z
updated_at: 2026-12-22T19:40:29Z
parent: qou-ifwe
---

LiftingDescent/ChenMultiplicativeIntegralBridge (wordProd x w / |w|!; the word-product part is algebraic), BraidsAndKnots/RationalAssociator/GRTFlow and ExpHalfTrunc (Exp(y) = Σ L_y^k(1)/k!). Noncommutative: needs divided powers in a completed free or shuffle algebra; MathlibExt/MagnusChenAndAssociatorConjugation already has a division-free Magnus. Coordinate with qou-3fdg.


- **2026-12-01 (`17:07 EST` Owner Milestone Consolidation):** Re-parented from retired milestone `qou-b86f` onto unified milestone **`qou-ifwe`**.


- **2026-12-03T13:23Z (session_0151ZZJy1AVkFZ7kVUxgipSw), triage, no code:** the commutative Hurwitz construction (MathlibExt/HurwitzExpLog.lean, qou-w8fg) does not cover this: Chen's wordProd x w/|w|! and Exp(y) = Σ L_y^k(1)/k! are noncommutative. The natural home is the shuffle algebra over R, where a letter's divided powers are a^{[n]} = aⁿ (the word) since a^{⧢n} = n!·aⁿ, and the Chen series is group-like for the deconcatenation coproduct with no 1/n!. Plan: shuffle-algebra divided powers + group-likeness over R, coordinated with qou-3fdg. Research-sized; not started.

- **2026-12-07 (session_01Qmmkt7b4Fs8C9ztoj6BeGR):** Chen part done in PR #12754 (issue #12753): ChenDividedPowerSignature.lean, DP group-likeness + concatenation over CommRing via Hurwitz lift C(S w)·γ_|w|. GRT exponential (ExpHalfTrunc/GRTFlow) next.

- **2026-12-07 (session_01Qmmkt7b4Fs8C9ztoj6BeGR), GRT triage:** GRTFlow/ExpHalfTrunc are not a mechanical restatement. The rational associator has genuine denominators (phiPoly (1/24)), the doubling lemma evaluates at x ∈ ℚ and inverts 2^j − 2, and Exp(y) = Σ L_y^k(1)/k! is integral only if L_y has divided powers on the free algebra, which is a research question. The division-free form k!·e_k = L_y^k(1) is already factorial_smul_expTerm. Owner card posted: keep over ℚ, or attempt the integral DP form.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** divided powers of the GRT flow L_y on the free algebra over Z, or a proof that they do not exist.

## 2026-12-22T17:51:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Claimed and settled in the negative, on branch claude/project-thread-khtbm3 at 37e49cf3df (owner card open, not on main). `IntegralExpObstruction.lean`, `eq_zero_of_expTerm_mem_ZForm`: if y is primitive without constant term and every L_y^k(1)/k! lies in Z<X,Y>, then y = 0. Reason: Exp(y) is group-like, so its coefficients are a shuffle character, and the k-th shuffle power of a word is k! times an integral element; a nonzero integer coefficient would have a k-th power divisible by k! for every k. So the exponential stays over Q; the division-free form over Z is k!·e_k = L_y^k(1) (`factorial_smul_expTerm`).
**Missing before this can close:** the merge.

## 2026-12-22T18:04:15Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Pushed to PR #17456 at 61448cba64 (owner tapped "Add to the open PR", 2026-12-22T18:03Z). Merging waits on its own card.

## 2026-12-22T19:40:29Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Merged to main in PR #17456 (owner approved the merge on a card, 2026-12-22 18:09Z; merged). Closing.
