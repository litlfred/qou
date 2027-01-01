---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of U_q(sl_n)"
section_id: sec-004-the-diagrammatic-gel-fand-tsetlin-functor
section_title: "The diagrammatic Gel'fand-Tsetlin functor"
section_number: 4
source_pdf: https://arxiv.org/pdf/0704.1503v2
source_sha256: 47347b0245fb35c7
text_source: pdftotext (embedded text; mathematics is flattened, check the PDF for formulas)
licence: CC BY 4.0
doc_brief: "A Diagrammatic Category for the Representation Theory of U_q(sl_n) — 9 sections: Front matter; Introduction; The diagrammatic category Sym_n"
---
Chapter 4

The diagrammatic Gel‘fand-Tsetlin
functor
It’s now time to deﬁne the diagrammatic Gel‘fand-Tsetlin functor,

dGT : Symn → Mat Symn−1 .

The ﬁrst incarnation of the diagrammatic functor will be a functor deﬁned
 (in §4.1) on the
free version of the diagrammatic category, dGT ′ : Tn → Mat Symn−1 . We’ll need to
show that it descends to the quotient Symn (in §4.2). This deﬁnition is made so that the
perimeter of the diagram
Tn ❘❘❘

(4.0.1)

Rep′

❘❘❘
❘❘Draw
❘❘❘
❘❘❘
❘❘))

Rep

++
// SFundRepUq (sln )

dGT ′

Mat(Rep)



Symn

GT

dGT

%%



Mat Symn−1



// Mat (SFundRepUq (sln−1 ))

commutes.
Happily, as an easy consequence of this, we’ll see that the representation functor
Rep : Tn → SFundRepUq (sln ) also descends to the quotient Symn .
At the end of the chapter in §4.4 we describe how to compute the diagrammatic
Gel‘fand-Tsetlin functor, and perform a few small calculations which we’ll need later.

4.1 Deﬁnition on generators
The target category for the diagrammatic Gel‘fand-Tsetlin functor is the matrix category
over Symn−1 . We thus need to send each object of Tn to a direct sum of objects of Symn−1 ,
and for each generating morphism of Tn , we need to pick an appropriate matrix of mor-

32
phisms in Symn−1 . On objects, we use the obvious

dGT ′ (a) = (a − 1) ⊕ a
′

∗

∗

dGT (a ) = (a − 1) ⊕ a

(4.1.1)
∗

(omitting the nonsensical direct summand in the case that a = 0, 0∗ , n or n∗ ), extending
to tensor products by distributing over direct sum. For morphisms we’ll take advantage
of the lack of ‘multiplicities’
 in Equation 4.1.1 to save on some notation. An arbitrary
morphism in Mat Symn−1 has rows and columns indexed by tensor products of the fundamental (and trivial) objects and their duals, 0, 1, . . . , n − 1, 0∗ , 1∗ , . . . , (n − 1)∗ . Notice,
however, that morphisms in the image of dGT ′ have distinct labels on each row (and also
on each column). Moreover, a (diagrammatic) morphism in Symn−1 explicitly encodes its
own source and target (reading across the top and bottom boundary points). We’ll thus
abuse notation, and write a sum of matrix entries, instead of the actual matrix, safe in the
knowledge that we can unambiguously reconstruct the matrix, working out which term
should sit in each matrix entry. For example, if f : a → b is a morphism
, then
 in Tn

11 f12
dGT ′ (f ) is a matrix (a − 1) ⊕ a → (b − 1) ⊕ b, which we ought to write as ff21
f22 , but
will simply write as f11 + f12 + f21 + f22 . This notational abuse is simply for the sake of
brevity when writing down matrices with many zero entries. When composing matrices
written this way, you simply distribute the composition over summation, ignoring any
non-composable terms.
That said, we now deﬁne dGT ′ on trivalent vertices by



dGT ′ 

 = (−1)c q b+c

dGT ′ 

 = (−1)c



+ (−1)a q c



+ (−1)a q −a

+ (−1)b

,

+ (−1)b q −a−b

(the right hand sides of these equations are secretly 8 × 1 and 1 × 8 matrices, respectively),
on the cups and caps by




=
= q n−a
dGT ′
+
dGT ′
+ q −a




dGT ′
=
+
dGT ′
= q a−n
+ qa
,
(4.1.2)

and on the tags by
dGT ′

!

=

dGT ′

!

= (−1)n+a

+ (−1)a q −a

+ q −a

33

dGT

′

!

= qa

dGT

′

!

= (−1)a q a

+ (−1)n+a

+

.

(4.1.3)

The functor dGT ′ then extends to all of Tn as a tensor functor.
Proposition 4.1.1. The outer square of Equation (4.0.1) commutes.
Proof. Straight from the deﬁnitions; compare the deﬁnition above with the deﬁnition of
Rep′ from §3.6, and use the inductive Deﬁnitions 3.5.1 and 3.5.6 of the generating morphisms over in the representation theory.

4.2 Descent to the quotient
Proposition 4.2.1. The functor dGT ′ descends from Tn to the quotient Symn , where we call it
simply dGT .
Proof. Read the following Lemmas 4.2.2, 4.2.3, 4.2.4, 4.2.5 and 4.2.6.
Lemma 4.2.2. We ﬁrst check the relation in Equation (2.2.4).













dGT ′ 

 = dGT ′ 



′
 = dGT 

dGT ′ 

 = dGT ′ 



′
 = dGT 









.
.

Proof. This is direct from the deﬁnitions in Equation (4.1.2), and using the fact that we can
straighten strands in the target category Symn−1 .
Lemma 4.2.3. Next, the relations in Equation (2.2.5).
dGT

′

dGT

′





!

= dGT

′

= dGT

′





!

.
.

34
Proof.
dGT

′





= q n−a

+ (−1)a

= q n−a

+ (−1)a


= dGT

′



making use of the deﬁnitions in Equations (4.1.2) and (4.1.3), and the identity appearing in
Equation (2.2.5) for Symn−1 , and
!

dGT ′

=

+ (−1)a q −a

=

+ (−1)a q −a
!

= dGT ′

.

Lemma 4.2.4. We check the ‘rotation relation’ from Equation (2.2.7) is in the kernel of dGT ′ , which
of course implies the ‘2π rotation relation from Equations (2.2.3) is also in the kernel.



dGT ′ 

(4.2.1)




+ (−1)a q −a

= (−1)c


= dGT ′ 




dGT ′ 

+ (−1)b q −a−b




.
(4.2.2)




= (−1)c q b+c


= dGT ′ 

+ (−1)a q c


.

+ (−1)b

35
Proof. The statement of the lemma essentially contains the proof; we’ll spell out Equation
(4.2.1) in gory detail:



dGT ′ 




= dGT ′
=







1c∗ ⊗





◦

+ (−1)c q −c

(−1)b





 ⊗ 1c  ◦ dGT ′

◦ 1c∗ ⊗ dGT ′ 


+
◦





q c−n

+ qc



⊗ 1a⊗b⊗c





!

⊗ 1c

!

◦



+ (−1)a q −a

= (−1)c

⊗ 1a⊗b⊗c

+

+ (−1)a q −c−a
◦



+ (−1)b q −a−b



= dGT ′ 

.

Going from the third last to the second last line, we simply throw out all non-composable
cross terms.
The next two lemmas are similarly direct.
Lemma 4.2.5.
dGT ′

!

′

!

dGT

+ (−1)a q −a

=

=q

= (−1)(n+1)a dGT ′

n+a

a

(n+1)a

+ (−1)

= (−1)

dGT

Lemma 4.2.6.
dGT

dGT





!

,



 = dGT

′



 = dGT

′

!

.

′
′

!
′

.

!

.

36
We can now give the
Proof of Proposition 3.6.1. Somewhat surprisingly, the fact that dGT ′ descends from Tn to
Symn implies that Rep′ : Tn → SFundRepUq (sln ) also descends to Symn , simply because
the outer square of Equation (4.0.1) commutes, as pointed out in Proposition 4.1.1.

4.3 Calculations on small webs
We’ll begin with some calculations of dGT on the ﬂow vertices introduced in §2.3.
























dGT 
dGT 

+ (−1)n+b

 = (−1)a 


+ (−1)n+b q b


a
 = (−1) 


dGT 

dGT 

 = (−1)a 

+ q −a

+



dGT 

=
+ q −a

+ q −a






+




+ (−1)n+b q a−n

We’ll also need the following formulas for two vertex webs:





+

+ (−1)n+b q b


a a
 = (−1) q







+

+

+ (−1)b+c q b

+

(4.3.1)

37



dGT 





 = qb


+

+

+

+

+ (−1)a+c q b+c−n

+ qb

(4.3.2)

4.4 A path model, and polygons.
Call a diagram in Symn in which all vertices are ﬂow vertices and there are no tags (except
those implicitly hidden inside the vertices) a ﬂow diagram. In particular, the ﬂow vertices
themselves, and the P- and Q-polygons described in §2.4 are ﬂow diagrams. A reduction
path on a ﬂow diagram is some disjoint union of cycles and paths beginning and ending
at the boundary of the diagram, always matching the orientations on the edges of the
diagram. We then notice that if v is a ﬂow vertex, the three terms of dGT (v) correspond
to the three reduction paths on the vertex. Speciﬁcally, for each reduction path, in the
corresponding term of dGT (v) the label on each traversed edge has been reduced by one.
Each term additionally has a coefﬁcient ±q k for some integer k.
It’s easy to see that this condition must also hold for larger ﬂow diagrams. For a
reduction path π on a diagram D ∈ Symn , write π(D) for the diagram in Symn−1 obtained
from D by reducing the label on each edge traversed by π. Further, write t(π) for the subset
of the tensor factors in the target of D which π reaches, and s(π) for the subset of the tensor
factors in the source.
Proposition 4.4.1. The result of applying dGT to a ﬂow diagram D is a sum over the reduction
paths on D:
X
dGT (D) =
±q • π(D).
(4.4.1)
reduction
paths π

Further, two terms
in this sum lie in same matrix entry (remember, dGT is a functor Symn →

Mat Symn−1 ) iff the boundaries of the two reduction paths agree.

Proof. Certainly this is true for the generators which can appear in a ﬂow diagram; caps,
cups, and ﬂow vertices. The condition is also preserved under tensor product and composition.
To see this, suppose we have two ﬂow diagrams
P D1 and D2 in Symn , with families of reduction paths P1 and P2 , so that dGT (Di ) = π∈Pi ±q • π(Di ). Now the reduction

38
paths P for D1 ⊗ D2 are exactly those of the form π1 ∪ π2 for some π1 ∈ P1 , π2 ∈ P2
(remember tensor product of diagrams is side-by-side disjoint union). Thus
dGT (D1 ⊗ D2 ) = dGT (D1 ) ⊗ dGT (D2 )

 

X
X
(−1)• q • π2 (D2 )
(−1)• q • π1 (D1 ) ⊗ 
=
π2 ∈P2

π1 ∈P1

=

X

π1 ∈P1
π2 ∈P2

=

X

π∈P

(−1)• q • (π1 ∪ π2 )(D1 ⊗ D2 )

(−1)• q • π(D1 ⊗ D2 ).

The argument for compositions is a tiny bit more complicated. Supposing D1 and D2 are
composable, the reduction paths P for D1 ◦ D2 are those of the form π1 ∪ π2 , for some
π1 ∈ P1 , π2 ∈ P2 such that s(π1 ) = t(π2 ). Thus
dGT (D1 ◦ D2 ) = dGT (D1 ) ◦ dGT (D2 )

 

X
X
±q • π2 (D2 )
±q • π1 (D1 ) ◦ 
=
π2 ∈P2

π1 ∈P1

=

X

π1 ∈P1
π2 ∈P2

=

X

π∈P

•

±q δs(π1 ),t(π2 ) (π1 ∪ π2 )(D1 ◦ D2 )

±q • π(D1 ⊗ D2 ).

We’ll now calculate dGT on the P- and Q-polygons. On a P-polygon, there are
two reduction paths which do not traverse any boundary points; the empty reduction
path, and the path around the perimeter of the polygon. We’ll call these πP;∅ and πP;◦ .
Otherwise, there is a unique reduction path for each (cyclic) subsequence of boundary
points which alternately includes incoming and outgoing edges. We’ll write πP;s for this,
where s is the subset of {1, . . . , 2k} corresponding to the points on boundary traversed
by the path components. The reduction path has one component for each such pair of
incoming and outgoing edges, and traverses the perimeter of the polygon counterclockwise between them. On a Q-polygon, there are two reductions paths which traverse every
boundary point; in one, each component enters at an incoming edge, and traverse counterclockwise, departing at the nearest outgoing edge, while in the other each component
traverses clockwise. We’ll call these πQ; and πQ; . Otherwise, there is a unique reduction
path for each disjoint collection of adjacent pairs of boundary edges; the path connects
each pair, traversing a single edge of the polygon between them, and again, we’ll write
πQ;s , where s is the subset of {1, . . . , 2k} corresponding to the subset of the boundary consisting of the union of all the pairs. All these statements about reduction paths should
be immediately obvious, looking at the deﬁnition of the P- and Q-polygons in Equations
(2.4.1) and (2.4.2).

39
Now,
n−1
n
) = Pa,b;l
πP;∅ (Pa,b;l

and
n
πP;◦ (Pa,b;l
) = P n−1
−
→

n
−
→ = Pa,b;l−1 .
a+ 1 ,b+ 1 ;l

Further
n−1
n
) = Pa+a
πP;s (Pa,b;l
′ ,b+b′ ;l ,

where a′ , b′ ∈ {0, 1}k is determined from s by 2i − 1 ∈ s iff a′i = 1 and b′i = 0, and 2i ∈ s
iff a′i+1 = 1 and b′i = 0. The condition that s contains alternately incoming and outgoing
edges translates to b′i ≤ a′i , a′i+1 ; we’ll call such pairs a′ , b′ P-admissible. Note that πP;∅ and
→
−
→
−
πP;◦ correspond to two exceptional pairs, a′ = b′ = 0 and a′ = b′ = 1 respectively.
, πQ; (Qna,b;l ) =
On the Q-polygons, we have πQ; (Qna,b;l ) = Qn −→ = Qn −
→

a,b+−1;l
a+ 1 ,b;l+1
n−1
′
k
n
n
Q −
and πQ;s (Qa,b;l ) = Qa+a′ ,b+b′ ;l , where a ∈ {0, 1, } and b′ ∈ {−1, 0}k are deter→
a+ 1 ,b;l

mined by 2i − 1 ∈ s iff ai = 1 or bi = −1, and 2i ∈ s iff ai+1 = 1 or bi = −1. The
condition that the points in s come in disjoint adjacent pairs translates to the condition
a′i b′i = 0 = a′i+1 b′i ; such pairs a′ , b′ are called Q-admissible. Note that πQ; and πQ; corre→
−
−
→
→
−
→
−
spond to two exceptional pairs, a′ = 0 , b′ = −1 and a′ = 1 , b′ = 0 respectively. Also,
→
−
note that a pair a′ , b′ is both P- and Q-admissible exactly if b′ = 0 ; any a′ ∈ {0, 1}k is
allowed.
Thus we have
X


n
n
dGT Pa,b;l
=
dGT a′ ,b′ Pa,b;l
a′ ,b′ P-admissible

and

dGT Qna,b;l =

X

a′ ,b′ Q-admissible

dGT a′ ,b′ Qna,b;l



where

′
′
′
′
′
′
n−1
n
dGT a′ ,b′ Pa,b;l
= (−1)b ·a+rotl(a) q l(Σb −Σa +1) q rotl(a )·b−b ·a−a1 −na1 Pa+a
′ ,b+b′ ;l ,

(4.4.2)

and


′
′
′ |∂|
′
′
′
′
n−1
dGT a′ ,b′ Qna,b;l = (−1)b ·a+rotl(a) q l(Σa −Σb − 2 +1) q Σb−nΣb +b ·rotl(a)−a ·b−a1 −na1 Qa+a
′ ,b+b′ ;l .
(4.4.3)
The coefﬁcients here are products of the coefﬁcients appearing in the formulas for dGT on
the two vertex webs in Equations (4.3.1) and (4.3.2). We’ll often also use the notation dGT ∅

40
for the terms corresponding to reduction paths not traversing any boundary edges, and
dGT ∂ for the terms corresponding to reduction paths traversing all boundary edges. Thus



n
n
n
→ Pa,b;l
→ Pa,b;l
→−
→−
dGT ∅ Pa,b;l
= dGT −
+ dGT −
0,0
1,1
n−1
n−1
,
+ q l−a1 +Σb−Σa−n Pa,b;l−1
= q l−a1 Pa,b;l


l|∂|
n−1
l−a1 Σb− 2
→−
→ Qn
,
Qa,b;l
dGT ∅ Qna,b;l = dGT −
q
a,b;l = q
0,0


l|∂|
n
n
→−
→ Pa,b;l
dGT ∂ Pa,b;l
= dGT −
= q l−a1 −n q Σb− 2 P n−1
−
→
1,0

a+ 1 ,b;l

and




→−
→ Qn
→−
→ Qn
dGT ∂ Qna,b;l = dGT −
a,b;l + dGT −
a,b;l
0 ,−1
1,0
n|∂|

= q l−a1 +Σb−Σa− 2 Qn−1−
→

a+ 1 ,b;l+1

(4.4.4)

(4.4.5)
,

+ q l−a1 −n Qn−1−
→

a+ 1 ,b;l

(4.4.6)

.

(4.4.7)

41
