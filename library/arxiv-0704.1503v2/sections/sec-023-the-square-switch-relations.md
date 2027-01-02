---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of Uq(sln)"
section_id: sec-023-the-square-switch-relations
section_title: "The square-switch relations"
section_number: null
pages: 48-49
source_pdf: arxiv-0704.1503v2.pdf
source_sha256: 47347b0245fb35c7
toc_source: outline
---
The square-switch relations
We can now state the ‘square switch’ relations, which essentially say that every P-type
square can be written as a linear combination of Q-type squares, as vice versa. (Refer back
to §2.4 for the deﬁnitions of P- and Q-polygons.)
Theorem 5.2.1. The subspace (SS for ‘square switch’)
SSn
a,b =













spanA
(
Pn
a,b;l −
min b
X
m=max a
n + Σa −Σb
m + l −Σb

q
Qn
a,b;m
)min a+n
l=max b
if n + Σa −Σb ≥0
spanA
(
Qn
a,b;l −
n+min a
X
m=max b
 Σb −n −Σa
m + l −Σa −n

q
Pn
a,b;m
)min b
l=max a
if n + Σa −Σb ≤0
of APn
a,b + AQn
a,b ⊂HomSymn(∅, L(a, b)) lies in the kernel of the representation functor.
The proof appears in §5.7. Notice that we’re stating this result for all tuples a and
b, not just those for which SS is non-trivial. This is a minor point, except that it makes the
base cases of our inductive proof easy.
Remark. In the case n + Σa −Σb = 0, this becomes simply
SSn
a,b = spanA

Pn
a,b;l −Qn
a,b;Σb−l
	min a+n
l=max b .
Remark. For n + Σa −Σb ≤0, at the maximal or minimal values of l, we simply get
Pn
a,b;max b −Qn
a,b;min b (since the only terms for which the q-binomial is nonzero are m ≥
min b) and Pn
a,b;min a+n −Qn
a,b;max a (again, the q-binomials vanish unless m ≤max a). We
already knew these were identically zero in Symn, by the discussion at the end of §2.4 on
relations between P- and Q-polygons. A similar statement applies when n+Σa−Σb ≤0.
Loops, and let bigons be bygones
Over on the representation theory side, any loops or bigon must become a multiple of the
identity, by Schur’s lemma. We can see this as a special case of the SS relations. (Alterna-
tively, we’d be able to derive the same formulas from Theorem 5.3.2 in the next section.)
Consider the boundary ﬂow labels a = (0, 0), b = (k, 0), so
L(a, b) = ((0, −), (0, +), (k, −), (k, +)).
Then APn
a,b = spanA

Pn
a,b;l
	n
l=k, while AQn
a,b = spanA

Qn
a,b;0
	
. By 5.2.1, we have
SSn
a,b = spanA
(
Pn
a,b;l −
n −k
l −k

q
Qn
a,b;0
)
.
43
Diagrammatically, this says that in the quotient by ker Rep,
=
n −k
l −k

q
or, removing trivial edges, and cancelling tags
=
=
n −k
l −k

q
.
The special case k = 0 evaluates loops:
=
n
l

q
.
