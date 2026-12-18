# Cup eigenspace and the vacuum algebra (2026-12-18)

Owner 19:52Z: "prove all assertions in lean (dispatch siblings as needed)", on five assertions about R and the cup relation made in the project chat.

## Verdicts

| # | Assertion as posted | Verdict | Where |
|---|---|---|---|
| 1 | R = End(𝟙) is the degree-0 part of Vac(V), so 3(b) makes R Noetherian | True | `isNoetherianRing_of_augmentation` (augmentation is a split surjection) |
| 2 | The relation space of Vac(V) is R·η, inside the cup eigenspace of the braiding | True, and sharper: R·η **is** the cup eigenspace | `mem_cupEigen_iff`, `range_sigma_sub_eq_span` |
| 3 | R·η equals that eigenspace exactly when n = 2; then Vac(V) is the quantum symmetric algebra | **False as stated** for the snake braiding: R·η is the whole cup eigenspace at every n, and Vac(V) is the quantum symmetric algebra of σ at every n. True in the classical count (rank naturality, eigenspace rank C(n,2)) | `mem_cupEigen_iff`; `choose_two_eq_one_iff` |
| 4 | For n ≥ 3 the line is strictly smaller than the eigenspace | **False** for the snake braiding; true in the classical count | `one_lt_choose_two` |
| 5 | 3(b) ⇔ the cup eigenvalue is simple (multiplicities (3,1)) | **False**: simple at every n, multiplicities (n²−1, 1). (n²−1, 1) = (3, 1) ⇔ n = 2 is arithmetic. 3(b) ⇔ n = 2 is a growth statement (Hilbert series 1/(1−nt+t²)) | `mem_otherEigen_iff`, `isCompl_span_ker`, `multiplicity_three_one_iff` |

Koszul dual ranks 1, 2, 1 at n = 2 and Noetherianity of the quantum plane at every q (so n = 2 ⇒ 3(b)) are with sibling threads (briefs `/mnt/project-files/cup-eigenspace-2026-12-18/sibling-briefs.md`). n ≥ 3 ⇒ not Noetherian is PR 15586 (`CupAlgebra.not_isNoetherianRing_of_three_le`, algebraically closed field).

## Lean

`QOU/BraidsAndKnots/CupEigenspace.lean`, any commutative ring, any module M = τ(V⊗V); no sorry; axioms propext, Classical.choice, Quot.sound. Hypotheses: ε(η) = δ a unit; b regular on M (eigenspaces) or a unit (relation space). Not formalised: the rank count n² − 1 of ker ε on a free module of rank n² (the complement and the rank-one line are formalised).

## Literature

Quantum symmetric algebras of a Hecke/TL braiding: Gurevich (1991); the algebra T(V)/(η) of a bilinear form: Dubois-Violette–Launer (1990), Zhang (1998). The TL braiding σ = a + b e on V⊗V for a nondegenerate bilinear form at any rank is the braiding of the quantum group of a bilinear form (Dubois-Violette–Launer; Bichon 2003).
