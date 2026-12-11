---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-016-5-substitutions
section_title: "Substitutions"
section_number: 5
pages: 20-21
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
Before deﬁning the full notion of composition, we ﬁrst deﬁne substitutions (also
called right-compositions in [Sch01]).
Deﬁnition 5.1. Let T be a ﬁeld of transseries.
We say that f : T →No is
strongly additive if for every summable sequence (xi : i ∈I) in T , the sequence
(f(xi) : i ∈I) in No is summable and f(P
i∈I xi) = P
i∈I f(xi).
TRANSSERIES AS GERMS OF SURREAL FUNCTIONS
21
Deﬁnition 5.2. Let T a ﬁeld of transseries.
A substitution c : T →No is
a strongly additive map which is the identity on R and preserves log, namely
c(log(x)) = log(c(x)) for all x ∈T .
It is fairly easy to check that the substitutions are well behaved functions.
Proposition 5.3. Let c : T →No be a substitution. Then c is an ordered ﬁeld
isomorphism ﬁxing R. In particular, for all x, y ∈T we have x < y →c(x) < c(y)
and therefore x ≺y →c(x) ≺c(y).
Proof. Fix some x, y ∈T . Clearly, c is additive. Moreover, if x > 0, then log(x) ∈
T , so c(log(x)) = log(c(x)), so c(x) > 0, and in particular, c preserves the ordering.
If x, y > 0, then c(xy) = c(elog(xy)) = ec(log(x)+log(y)) = ec(log(x)) · ec(log(y)) =
c(x)c(y), and it follows easily that c is multiplicative. Therefore, c is an ordered ﬁeld
isomorphism which by deﬁnition ﬁxes R. In particular, if x < y, then c(x) < c(y).
Moreover, if x ≺y, then r|x| < |y| for all r ∈R, so r|c(x)| < |c(y)| for all r ∈R, so
c(x) ≺c(y).
□
In this section, we show how to construct inductively substitutions on ﬁelds of
the form R⟪∆⟫starting from their values on some subclass ∆⊆L. The proof that
the construction is well deﬁned is fairly complicated and technical; for the sake
of readability, the proof of one of the intermediate statement, the “summability
lemma” 5.21, will be postponed to Section 9.
