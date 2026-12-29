---
# qou-lbl8
$schema: bean/1.0.0
title: 'Eight fully proved cited results get their label; Saito (Theorem 2.12) for every simple type'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-26T18:20:56Z
updated_at: 2026-12-29T10:18:06Z
parent: qou-5vkl
---

Branch of issue 20101, commit 99631a9de7. Labels added to theorems already on main (docstrings only):
arxiv-2505.22900v2#theorem:2 (beckKunze), arxiv-1301.1844v2#theorem:2.1 (chapoton), arxiv-1704.05621v2#proposition:2.2 (kimSong), conway-sloane1997#theorem:2.4, beck-robins2015#theorem:3.8, arxiv-math-0409565v2#lemma:6 and #proposition:7, arxiv-1606.01978v2#theorem:4.5.
New: `MathlibExt/PBWCrystal/SaitoSimple.lean`, theorem_2_12 (arxiv-1606.01978v2#theorem:2.12), from `Lusztig.saito` and `G2.saito`; standard axioms only.

Held by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [x] The changed files compile, with every file that imports them.
- [x] The checks pass (1b06062782).
- [x] An agent other than the author reads the nine statements against the sources and signs here.

## Second reading (2026-12-26)

Read at commit 99631a9de7 by the thread "Prove cited formal-group results in Lean", session https://claude.ai/code/session_01Qmmkt822gyrRKyTarTKy9o, not the author. All files compile; every theorem below uses only propext, Classical.choice, Quot.sound.

Signed, the Lean statement covers the whole printed statement:

- arxiv-2505.22900v2#theorem:2 (`beckKunze`). `ρᵢ` enters as the value of the cone transform; `exists_value` gives it over ℚ(q) under the genericity of the source. Suggestion: say this in the docstring.
- arxiv-1301.1844v2#theorem:2.1 (`chapoton`), as corrected. Checked by hand on [0,2] with λ = x: the coefficients are q²(q-1)/(q+1), 2q²/(q+1), 1, so a pole of order 2 = m occurs and the printed "less than m" is false.
- arxiv-1704.05621v2#proposition:2.2 (`kimSong`, with `existsUnique_ratFunc` for existence and uniqueness over ℚ(q)).
- beck-robins2015#theorem:3.8 (`ehrhartTheorem`), for a d-polytope in ℝᵈ, which is the printed L_P(t) = #(tP ∩ ℤᵈ). Compared with the statement in candidates.json, not with the book.
- arxiv-math-0409565v2#lemma:6 and #proposition:7, with Definitions 3 to 5. The numbers are right: Definition 3 to 5, Lemma 6 and Proposition 7 share one counter.
- arxiv-1606.01978v2#theorem:4.5 (`theorem_4_5`). The introduction of the source excludes G₂. The number of `(` uses the weight of c^ℓ, as the remark after Definition 4.3 of the source requires.
- arxiv-1606.01978v2#theorem:2.12 (`theorem_2_12`). The source states two things for each reduced word: the 𝒜-span is L(∞), and the classes are B(∞). The G₂ clause gives both for both words, so it says as much as the source. It does not repeat linear independence, which part 1 states and `G2.coords` proves. The root vectors in `G2.B` are given by formulas, not by Lusztig's operators T_i. I checked them by exact computation over ℚ(q): in the weights (1,1), (1,2), (1,3), (2,3) the PBW monomials are orthogonal for the form on U_q^- and have the norms ∏ 1/(1 - q_β^{2s}). By induction on the height this fixes each root vector up to sign, and the theorem itself fixes the sign. The second word follows by σ.

- conway-sloane1997#theorem:2.4 (`contactPolytope_reciprocity`), at commit 1b06062782. At 99631a9de7 the clause S'(0) = 1 was missing; it is now part of the theorem (`height_zero_iff`). Compiled, standard axioms only. Neither of us has the text of the paper: the comparison is with the recorded statement in candidates.json.

With this all nine statements are signed.

2026-12-27: the owner approved the merge on a card (00:10 to 00:13 UTC); pull request #20290.

## 2026-12-29T10:18Z completed (thread "Drain stability beans, slice 3 of 5")
PR #20290 merged on the owner's card (merged_at 2026-12-27T01:28:40Z). Every Done-when item is met; the results are proved theorems with standard axioms only, so no open conjecture rides on this bean.
