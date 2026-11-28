---
doc_id: arxiv-math-0503040v3
doc_title: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005"
section_id: sec-026-to-the-memory-of-d-coxeter-page-27
section_title: "To the memory of D. Coxeter (page 27)"
section_number: null
pages: 27-27
source_pdf: 0503040v3.pdf
source_sha256: bf19d2e52303f20f
toc_source: inferred
doc_brief: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005 — The present paper is a revised Russian translation of the paper “A new approach to representation theory of symmetric groups,” Selecta Math., New Series"
---
8. Characters of the symmetric groups
In this section, we give a sketch of the proof of the Murnaghan–Nakayama rule
for characters of the symmetric groups. In contrast to the previous sections, we
do not recall deﬁnitions of some well-known notions. The key role in the proof is
played by Proposition 8.3 based on Theorem 7.3.
Recall that a Young diagram γ is called a hook if γ = (a + 1, 1b) for some
a, b ∈Z+ . The number b is called the height of the hook γ. Recall also that a
skew diagram λ/µ is called a skew hook if it is connected and does not have two
boxes on the same diagonal. In other words, λ/µ is a skew hook if the contents of
all boxes of λ/µ form an interval (of cardinality |λ/µ|) in Z. The number of rows
occupied by λ/µ minus 1 is called the height of λ/µ and is denoted by ⟨λ/µ⟩. Put
k = |λ/µ|. Let V λ/µ be the representation of Sk indexed by a skew diagram λ/µ,
and let χλ/µ be the corresponding character. Our aim is to prove the following
well-known theorem.
Theorem 8.1. There is the following formula:
χλ/µ((12 . . . k)) =
 (−1)⟨λ/µ⟩
if λ/µ is a skew hook,
0
otherwise.
(8.1)
Now suppose that ρ is a partition of k. Consider the following permutation from
the conjugacy class corresponding to ρ:
(12 . . . ρ1)(ρ1 + 1 . . . ρ1 + ρ2)(. . . ) . . . .
It is clear that repeatedly applying the theorem to the action of this permutation
in the Young basis, we obtain the following classical rule.
Murnaghan–Nakayama rule. Let ρ be a partition of k. The value χλ/µ
ρ
of the
character χλ/µ on a permutation of cycle type ρ equals
χλ/µ
ρ
=
X
S
(−1)
⟨S⟩,
where the sum is over all sequences S,
µ = λ0 ⊂λ1 ⊂λ2 · · · = λ ,
such that λi/λi−1 is a skew hook with ρi boxes and
⟨S⟩=
X
i
⟨λi/λi−1⟩.
It is well known and can easily be proved (see, for example, [23, Chap. 1,
Ex. 3.11]) that this rule is equivalent to all other descriptions of the characters,
such as the relation
pρ =
X
λ
χλ
ρ sλ
for symmetric functions (see [23]) or the determinantal formula (see [23, 18]). Note
that the theorem we are going to prove is obviously a special case of the Murnaghan–
Nakayama rule.
The same proof of the following proposition was also given in [15].
27
