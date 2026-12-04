---
doc_id: arxiv-1606.01978v2
doc_title: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES"
section_id: sec-007-41-simply-braided-words-and-bracketing-rules
section_title: "Simply braided words and bracketing rules"
section_number: 4.1
pages: 11-13
source_pdf: arxiv-1606.01978v2.pdf
source_sha256: 51cd3cea6735e04e
toc_source: outline
doc_brief: "COMBINATORIAL DESCRIPTIONS OF THE CRYSTAL STRUCTURE ON CERTAIN PBW BASES — Using the theory of PBW bases, one can realize the crystal B(∞ ) for any semisimple Lie algebra over C using Kostant"
---
B(∞) are parameterized by their i-Lusztig data, so we can think of B(∞) as a crystal
structure on ZN . Speciﬁcally, fi(c) = c′ if and only if there is some b ∈ B(∞) such that
c = ci(b) and c′ = ci(fib).
Deﬁnition 4.1. Fix a reduced expression i for w0, and i ∈ I. We say that i is simply
braided for i if one can perform a sequence of braid moves to i to get to a word i′ with
i′
1 = i, and each move in the sequence is either
• a 2-term braid move, or
• a braid move such that αi is the rightmost of the roots aﬀected.
We call i simply braided if it is simply braided for all i ∈ I.
Remark 4.2. Examples 3.2 and 3.3 both show computations in simply braided cases.
Fix i ∈ I and i ∈ R(w0) which is simply braided for i. Fix a sequence of braid moves
as in Deﬁnition 4.1, and let M1, . . . , Mk be the non-trivial braid moves. For each ℓ, let
∆ ℓ be the corresponding rank 2 root system.
Deﬁnition 4.3. Assume i ∈ R(w0) is simply braided for i. Fix an i-Lusztig datum c.
For each ℓ, let cℓ be the rank 2 Lusztig datum deﬁned by cℓ
αi = 0, and for all other
β ∈ ∆ ℓ, cℓ
β = cβ. Let
Ri;ℓ(c) = εi(cℓ) and Li;ℓ(c) = ⟨α∨
i , wt(c)⟩ + εi(cℓ) + ε∗
i (cℓ).
Set
Si(c) = ) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
Ri;k
(· · · (/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
Li;k
· · · ) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
Ri;2
(· · ·(/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
Li;2
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
Ri;1
(· · ·(/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
Li;1
) · · · )/bracehtipupleft /bracehtipdownright/bracehtipdownleft /bracehtipupright
cα i
.
Remark 4.4. The integer Li;ℓ(c) is the number of times one may apply fi to cℓ before
cℓ
αi becomes nonzero, and is sometimes called “jump,” see [ 11].
Theorem 4.5. Fix i ∈ I and assume i ∈ R(w0) simply braided for i. Then, for any
i-Lusztig datum c, fi(c) is
• the i-Lusztig datum where ck is changed to fi(ck) if the leftmost uncanceled “ (”
in Si(c) comes from a root in ∆ k, or
• the i-Lusztig datum where cαi has increased by 1 if there is no uncanceled “ (”.
Proof. Proceed by induction on the number mi(i) of braid moves required to change i
to an i-adapted word, using only moves of the form allowed by Deﬁnit ion 4.1. The case
where i1 = i is trivial. So, assume i′ is related to i by an allowable braid move and
that mi(i′) = mi(i) − 1. If the braid move from i to i′ is a 2-term braid move, then it
does not change the order of the brackets in Si(c) and, by Lemmas 2.16 and 2.18 and
Remark 2.23, it does not change any cβ, so does not change the values of Li;j and Ri;j.
This is true both before and after applying fi, so the result follows by induction.
12 BEN SALISBURY, ADAM SCHULTZE, AND PETER TINGLEY
F (1)
1 F (2)
12 F (1)
123 F (5)
1234 F (2)
2 F (3)
23 F (1)
3 F (4)
234 F (1)
34 F (1)
4
) (( ))) (( )
F (1)
1 F (2)
12 F (1)
123 F (5)
1234 F (3)
3 F (1)
23 F (4)
2 F (4)
234 F (1)
34 F (1)
4
) (( )))
F (1)
1 F (2)
12 F (1)
123 F (5)
1234 F (4)
3 F (1)
23 F (4)
2 F (4)
234 F (1)
34 F (1)
4
) (( ))) )
F (1)
1 F (2)
12 F (1)
123 F (5)
1234 F (1)
2 F (4)
23 F (1)
3 F (4)
234 F (1)
34 F (1)
4
) (( )))) ( )
Figure 4.1. The inductive step in the proof of Theorem 4.5. Here we
are applying f3 in type A3. At each step we have placed the string
of brackets S3(c) below the monomial F c (note, for example, that the
brackets for the roots F12 and F123 need to be reversed). This is the
ﬁnal case, where the ﬁrst uncanceled bracket is in c1. The ﬁrst braid
move is the move M1, and involves the roots 2, 23, and 3. The new
string of brackets after that move is obtained by deleting th e brackets
corresponding to these three roots, and replacing them with the number
of uncanceled right brackets in the string we would use to app ly f3 in that
rank 2 case. There were no uncanceled left brackets further t o the left,
so now there are no uncanceled left brackets at all, and, by in duction,
f3 increases the exponent of F3 by 1. Then we undo the move M1. The
result is the result of applying f3 to the rank 2 monomial F (2)
2 F (3)
23 F (1)
3 .
If the braid move involves more then two terms, then by deﬁnit ion it must be the
move M1. First consider the case when the leftmost uncanceled “(” is in ∆ j for j > 1.
Applying the move M1 gives a new Lusztig datum, c′, where c′
αi is the number of
uncanceled right brackets in the substring ) Ri;1(c)(Li;1(c))cα i . Doing this doesn’t change
the placement of the ﬁrst uncanceled “(”. By induction fi aﬀects a root not in ∆ 1, and
acts as in the statement. Undoing the move M1 gives the result.
It remains to consider the cases when either the leftmost unc anceled “(” is in ∆ 1 or
there is no uncanceled “(”. Again start by applying M1. The resulting Lusztig datum
has no uncanceled “(”, so by induction applying fi just adds one to cαi. Undoing M1
gives the result of applying fi. But this procedure has exactly applied fi to the Lusztig
data c1. See Figure 4.1.
Remark 4.6. Theorem 4.5 implies that the sub-root systems ∆ 1, . . . ,∆ k don’t depend
on the sequence of braid moves (provided it satisﬁes the cond itions of Deﬁnition 4.1).
Remark 4.7. The reduced expression in Example 3.1 is not simply braided, and hence
the action of f2 is more complicated: it aﬀects three roots, and it follows fro m Theorem
4.5 that this cannot happen in simply braided simply-laced case s.
COMBINATORIAL DESCRIPTIONS OF PBW CRYSTALS 13
