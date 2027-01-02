---
doc_id: arxiv-0704.1503v2
doc_title: "A Diagrammatic Category for the Representation Theory of U_q(sl_n)"
section_id: sec-005-describing-the-kernel
section_title: "Describing the kernel"
section_number: 5
source_pdf: https://arxiv.org/pdf/0704.1503v2
source_sha256: 47347b0245fb35c7
text_source: pdftotext (embedded text; mathematics is flattened, check the PDF for formulas)
licence: CC BY 4.0
doc_brief: "A Diagrammatic Category for the Representation Theory of U_q(sl_n) — 9 sections: Front matter; Introduction; The diagrammatic category Sym_n"
---
Chapter 5

Describing the kernel
Finally, in this chapter we’ll use the methods developed to this point to try to pin
down the kernel of the representation functor. In particular, Theorems 5.1.1, 5.2.1 and 5.3.2,
stated in the three subsequent sections, describe particular classes of relations amongst
diagrams. Theorems 5.2.1 and 5.3.2 additionally rule out any other similar relations.

5.1 The I = H relations
Theorem 5.1.1. For each a, b, c ∈ {0, . . . , n} with a + b + c ≤ n, there’s an identity
= (−1)(n+1)a

,

(5.1.1)

= (−1)(n+1)a

.

(5.1.2)

and another

The proof appears in §5.7. Remark. It’s somewhat unfortunate that there’s a sign
here in the ﬁrst place, and that it depends unsymmetrically on the parameters. (See also
§6.1 and §6.3, for a discussion of sign differences between my setup and previous work.)
Replacing the vertices in Equation (5.1.1) with standard ones, we can equivalently write
this identity in the following four ways (obtaining each by ﬂipping tags, per Equation
(2.2.9)):
= (−1)(n+1)a

= (−1)(n+1)b

(5.1.3)

42

= (−1)(n+1)c

= (−1)(n+1)d

,

where here a + b + c + d = n. These signs are special cases of the 6 − j symbols for Uq (sln ).

5.2 The square-switch relations
We can now state the ‘square switch’ relations, which essentially say that every P-type
square can be written as a linear combination of Q-type squares, as vice versa. (Refer back
to §2.4 for the deﬁnitions of P- and Q-polygons.)
Theorem 5.2.1. The subspace (SS for ‘square switch’)

)min a+n
(

min
b 

X

n
+
Σa
−
Σb

n

Qna,b;m

spanA Pa,b;l −
m
+
l
−
Σb
q
m=max a
l=max
SS na,b =
)minbb
(

n+min
a 

X

Σb − n − Σa

n

Pn

spanA Qa,b;l −
m + l − Σa − n q a,b;m
m=max b

l=max a

if n + Σa − Σb ≥ 0
if n + Σa − Σb ≤ 0

of AP na,b + AQna,b ⊂ HomSymn (∅, L(a, b)) lies in the kernel of the representation functor.
The proof appears in §5.7. Notice that we’re stating this result for all tuples a and
b, not just those for which SS is non-trivial. This is a minor point, except that it makes the
base cases of our inductive proof easy.
Remark. In the case n + Σa − Σb = 0, this becomes simply
 n
min a+n
n
− Qna,b;Σb−l l=max b .
= spanA Pa,b;l
SSa,b

Remark. For n + Σa − Σb ≤ 0, at the maximal or minimal values of l, we simply get
n
n
Pa,b;max
b − Qa,b;min b (since the only terms for which the q-binomial is nonzero are m ≥
n
n
min b) and Pa,b;min
a+n − Qa,b;max a (again, the q-binomials vanish unless m ≤ max a). We
already knew these were identically zero in Symn , by the discussion at the end of §2.4 on
relations between P- and Q-polygons. A similar statement applies when n + Σa − Σb ≤ 0.
Loops, and let bigons be bygones
Over on the representation theory side, any loops or bigon must become a multiple of the
identity, by Schur’s lemma. We can see this as a special case of the SS relations. (Alternatively, we’d be able to derive the same formulas from Theorem 5.3.2 in the next section.)
Consider the boundary ﬂow labels a = (0, 0), b = (k, 0), so

Then AP na,b = spanA



L(a, b) = ((0, −), (0, +), (k, −), (k, +)).
 n
n
n
n
Pa,b;l
,
while
AQ
=
span
Qa,b;0 . By 5.2.1, we have
A
a,b
l=k
(
)


n−k
n
n
n
SS a,b = spanA Pa,b;l −
Q
.
l − k q a,b;0

43
Diagrammatically, this says that in the quotient by ker Rep,

=




n−k
l−k q

or, removing trivial edges, and cancelling tags




n−k
=
l−k q

=

.

The special case k = 0 evaluates loops:
 
n
=
.
l q

5.3 The Kekulé relations
Friedrich August Kekulé is generally thought to have been the ﬁrst to suggest the cyclic
structure of the benzene molecule [38]. A simplistic description of the benzene molecule is
as the quantum superposition of two mesomers, each with alternating double bonds

.

The similarity to the relation between the two hexagonal diagrams in Sym4 / ker,
+

=

+

(5.3.1)

discovered by Kim [21], prompted Kuperberg to suggest the name ‘Kekulé relation’, even
though in my classiﬁcation all of the relations for Uq (sl2 ) and Uq (sl3 ) are also of this type!
P
P
In the following, we’ll use the convenient notation x = Σx − max x, x =
P
P
Σx − min x. (With the convention that ∅ = ∅ = 0.)

Deﬁnition 5.3.1. We’ll say a set of ﬂow labels (a, b) is n-hexagonal if there’s a sequence of
six elements of L(a, b), each non-trivial for n, i.e. between 1 and n − 1 inclusive, which are
alternately incoming and outgoing edges.

44

Remark. It’s not enough to simply say there are 6 non-trivial edges. For example, the
boundary labels
((5, +), (1, −), (0, +), (1, −), (0, +), (1, −), (0, +), (1, −), (0, +), (1, −), (0, +), (1, −))
seem to allow hexagonal webs, but modulo the I = H relations, the P-polygons are all
actually bigons in disguise.
Theorem 5.3.2. The subspaces APRna,b ⊂ AP na,b ⊂ HomSymn (∅, L(a, b)) and AQRna,b ⊂
AQna,b ⊂ HomSymn (∅, L(a, b)) deﬁned by
 P
Σa+n−1
a+1

 

− X

j + k − max b min a + n − j − k
n
(−1)j+k
APRna,b = spanA
Pa,b;j+k


j − Σb
Σa + n − 1 − j q
P
q
k=−

b

j=Σb

(5.3.2)

 P
n|∂|



− b+
X2 +1
n
j+k j + k − max a
AQRa,b = spanA
(−1)
×

j − Σa
 k=−Pa
q
×



min b − j − k



Σb − n( |∂|
2 − 1) − 1 − j q

Qna,b;j+k

Σb−n( |∂| −1)−1
2







(5.3.3)

j=Σa

are in the kernel of the representation functor. Moreover, when the representation functor is restricted to AP na,b , its kernel is exactly APRna,b , and similarly for AQna,b and AQRna,b . Further, in
the case that (a, b) is n-hexagonal, when the representation functor is restricted to AP na,b + AQna,b ,
its kernel is exactly APRna,b + AQRna,b .
The proof appears in §5.7.
Remark. It’s worth being a little careful here; remember from Lemma 2.4.1 that sometimes
AP na,b ∩AQna,b 6= 0; when a or b is constant, the intersection is 1 dimensional, and when both
are constant, but not equal, it’s 2 dimensional. Besides this, however, you can understand
the second half of the above Theorem as saying that there are no relations between P-type
polygons, and Q-type polygons, when those polygons are at least hexagons. In particular,
this contradicts the conjecture of [11], which expected to ﬁnd relations looking like the
‘square-switch’ relations described in Theorem 5.2.1 amongst largerP
polygons.
P
n
The elements of APRa,b described above have ‘breadth’ b − a + 2; that is,
they have that many terms. We can generalise the deﬁnition of n-hexagonal to say that a
pair (a, b) has n-circumference at least 2k if there’s a sequence of 2k edges in L(a, b), which
are nontrivial for n and alternately incoming and outgoing. Then
Lemma 5.3.3. If (a, b) has n-circumference at least 2k, the breadth of the relations in APRna,b is
at least k + 1. In particular, the only place that relations of breadth 2 appear is when (a, b) has
n-circumference no more than 2.
The proof appears in §5.7, after Lemma 5.7.7.

45

5.4 More about squares
Theorem 5.4.1. Further, when n + Σa − Σb ≥ 0, the space AQRna,b of relations amongst the Qsquares becomes 0, and in fact APRna,b ⊂ SS na,b . (Conversely, when n+Σa−Σb ≤ 0, APRna,b = 0
and AQRna,b ⊂ SS na,b .) When n + Σa − Σb ≥ 0, deﬁning
n
SS ′ a,b = spanA

(

Qna,b;m −

n+min
Xa

)min b

m
+
l
−
1
−
Σb
(−1)m+l+n+Σa
Pn
m + l − n − Σa q a,b;l


l=n+Σa−m

m=max a

n = APRn ⊕ SS ′n . When n + Σa − Σb ≤ 0, we deﬁne instead
we ﬁnd that SSa,b
a,b
a,b
n
SS ′ a,b = spanA

(

n
−
Pa,b;m

min
Xb

m+l+Σb

(−1)

l=Σb−m



)min a+n

m + l − n − 1 − Σa
n
Qa,b;l
m + l − Σb
q

m=max b

′n .
and ﬁnd that SS na,b = AQRna,b ⊕ SSa,b

n .
Corollary 5.4.2. The kernel of Rep on AP na,b + AQna,b , in the case of squares, is exactly SSa,b

Proof. This follows from Theorems 5.3.2 and 5.4.1. Suppose x ∈ ker Repn ∩(AP na,b +
n . In fact, (AP n +
AQna,b ), we’ll show that it’s zero as an element of (AP na,b + AQna,b )/SSa,b
a,b
n = AP n /SS n = AP n /APRn , by Theorem 5.4.1, and by Theorem 5.3.2,
AQna,b )/SSa,b
a,b
a,b
a,b
a,b
(ker Repn ∩AP na,b )/APRna,b = 0.

5.5 A conjecture
I wish I could prove the following
Conjecture. The kernel of the representation functor is generated, as a pivotal category ideal, by
the elements described in Theorems 5.1.1, 5.2.1 and 5.3.2.
Evidence. First of all, we have Corollary 5.4.2, which conﬁrms that the conjecture holds for
diagrams with at most four boundary points.
Second, Theorem 5.3.2 tells us more than simply that certain elements are in the
kernel; it tells us exactly the kernel of the representation functor when restricted to diagrams with a single (hexagonal or bigger) polygonal face. Any relations not generated by
those discovered here must then be ‘more nonlocal’, in the sense that they involve diagrams with multiple polygons.
Finally, there’s some amount of computer evidence. I have a Mathematica package, sadly unreleased at this point, which can explicitly produce intertwiners between representations of arbitrary quantum groups Uq g. A program which can translate diagrams
into instructions for taking tensor products and compositions of elementary morphisms
(i.e. an implementation of the representation functor described in §3.6) can then automatically look for linear dependencies amongst diagrams. For small values of n (up to 8
or 9), I used such a program to look for relations involving two adjacent hexagons, but
found nothing besides relations associated, via Theorem 5.3.2, to one of the individual
hexagons.

46

5.6 Examples: Uq (sln ), for n = 2, 3, 4 and 5.
For each n, we can enumerate the ﬁnite list of examples of each of the three families of relations. To enumerate APRn relations, we ﬁnd each set of ﬂow labels (a, b) such that every
element of L(a, b) is between 1 and n − 1 inclusive, and dim APRna,b = n + Σa − Σb > 0.
When sets of ﬂow labels (a, b) and (rotlk (a), rotlk (b)) differ by a cyclic permutation, we’ll
only discuss the lexicographically smaller one. There’s no need to separately enumerate
the AQRn relations; they’re just rotations of the APRn relations. To enumerate SS n relations, we’ll do this same, but weakening the inequality to n + Σa − Σb ≥ 0. Recall that
we don’t need to look at the extreme values of l in the SS relations in Theorem 5.2.1; those
relations automatically hold already in Symn .
For n = 2 and n = 3, there are no APRna,b relations with a, b of length 3 or more;
the relations of length 2 or less follow from the SS n relations. We recover exactly the
Temperley-Lieb loop relation for n = 2, and Kuperberg’s loop, bigon and square relations
for n = 3, from SS 3(0,0),(0,0) , SS 3(0,0),(0,1) and SS 3(0,0),(1,1) respectively.
For n = 4, we have non-trivial APR4a,b spaces for


(∅, ∅)
(a, b) = ((0), (1)), ((0), (2)), or ((0), (3))


((0, 0), (1, 1)), ((0, 0), (1, 2)), or ((0, 0), (2, 2))

when k = 0
when k = 1
when k = 2

and for k = 3

(a, b) = ((0, 0, 0), (1, 1, 1)).
Thus we have relations involving loops:
n
4
4
4
4
− P∅,∅;1
, − [3]q P∅,∅;1
+ [2]q P∅,∅;2
,
APR4∅,∅ = spanA [4]q P∅,∅;0

4
4
3
4
[2]q P∅,∅;2
− [3]q P∅,∅;3
, −P∅,∅;3
+ [4]q P∅,∅;4


= spanA [4]q −

, − [3]q

[2]q

− [3]q

+ [2]q
,−

,


+ [4]q ,

o

(5.6.1)

47
and bigons:

and

n
4
4
4
4
+ P(0),(1);2
, [2]q P(0),(1);2
− [2]q P(0),(1);3
,
APR4(0),(1) = spanA − [3]q P(0),(1);1
o
4
4
−P(0),(1);3
+ [3]q P(0),(1);4






= spanA − [3]q
+
, [2]q
− [2]q
,
(5.6.2)




o
n
4
4
4
4
− P(0),(2);3
, −P(0),(2);3
+ [2]q P(0),(2);4
APR4(0),(2) = spanA [2]q P(0),(2);2






,
(5.6.3)
= spanA [2]q −




o
n
4
4
= 0,
+ P(0),(3);4
APR4(0),(3) = spanA −P(0),(3);3

(5.6.4)

4
4
4
(there’s a redundancy in each AP R(0),(k)
space, since P(0),(k);k
= P(0),(k);4
) and then relations involving squares:
n
4
4
4
+ [2]q P(0,0),(1,1);2
− P(0,0),(1,1);3
,
APR4(0,0),(1,1) = spanA − [3]q P(0,0),(1,1);1
o
4
4
4
P(0,0),(1,1);2
− [2]q P(0,0),(1,1);3
+ [3]q P(0,0),(1,1);4
(

= spanA

− [3]q

−

+ [2]q

− [2]q

,

)

+ [3]q

o
n
4
4
4
− P(0,0),(1,2);3
+ P(0,0),(1,2);4
APR4(0,0),(1,2) = spanA P(0,0),(1,2);2
(
)
= spanA

−

+

,

,

(5.6.5)

(5.6.6)

and
n
o
4
4
4
APR4(0,1),(2,2) = spanA P(0,1),(2,2);2
− P(0,1),(2,2);3
+ P(0,1),(2,2);4
)
(
= spanA

−

+

,

(5.6.7)

48
and ﬁnally the eponymous Kekulé relation, involving hexagons:
n
4
4
+ P(0,0,0),(1,1,1);2
−
APR4(0,0,0),(1,1,1) = spanA −P(0,0,0),(1,1,1);1

4
4
−P(0,0,0),(1,1,1);3
+ P(0,0,0),(1,1,1);4

= spanA





−

+

−

o
+




.



(5.6.8)

Here we’re telling some small lies; APR4a,b is always a subspace of HomSym4 (∅, L(a, b)),
but I’ve drawn some of these diagrams as elements of other Hom spaces, via rotations.
The interesting SS 4 spaces are
n
4
− Q4(0,0),(1,1);0 − [2]q Q4(0,0),(1,1);1 ,
SS 4(0,0),(1,1) = spanA P(0,0),(1,1);2
o
4
P(0,0),(1,1);3
− [2]q Q4(0,0),(1,1);0 − Q4(0,0),(1,1);1



= spanA
−
− [2]q
,





,
− [2]q
−


n
o
4
SS 4(0,0),(1,2) = spanA P(0,0),(1,2);3
− Q4(0,0),(1,2);0 − Q4(0,0),(1,2);1






= spanA
−
−
,




o
n
4
− Q4(0,0),(2,2);1
SS 4(0,0),(2,2) = spanA P(0,0),(2,2);3






= spanA
−
,





and

o
n
4
− Q4(0,1),(2,2);1 − Q4(0,1),(2,2);2
SS 4(0,1),(2,2) = spanA P(0,1),(2,2);3






−
−
= spanA
.





49
Notice the redundancies here: SS 4(0,0),(1,1) = APR4(0,0),(1,1) , SS 4(0,0),(1,2) = APR4(0,0),(1,2)
and SS 4(0,1),(2,2) = APR4(0,1),(2,2) , but SS 4(0,0),(2,2) is independent of any of the APR relations.
For n = 5, we’ll just look at non-trivial APR5a,b spaces where a and b are each of
length at least 3; we know what the length 0 and 1 relations look like (loops and bigons),
and the length 2 relations all follow from SS relations. Thus we have
(a, b) = ((0, 0, 0), (1, 1, 1)), ((0, 0, 0), (1, 1, 2)), ((0, 0, 1), (1, 2, 2)), ((0, 1, 1), (2, 2, 2))
or
= ((0, 0, 0, 0), (1, 1, 1, 1)).
Then
APR5 (0,0,0),(1,1,1) =
n
5
5
5
5
= spanA − [4]q P−
→−
→ + [3]q P−
→−
→ − [2]q P−
→−
→ + P−
→−
→ ,
0 , 1 ;1
0 , 1 ;2
0 , 1 ;3
0 , 1 ;4

5
5
5
5
P−
→−
→ − [2]q P−
→−
→ + [3]q P−
→−
→ − [4]q P−
→−
→
0 , 1 ;2
0 , 1 ;3
0 , 1 ;4
0 , 1 ;5



= spanA − [4]q


− [2]q

+ [3]q

− [2]q

+ [3]q

o
+

,

− [4]q





(5.6.9)
n
5
5
− P(0,0,0),(1,1,2);3
+
APR5(0,0,0),(1,1,2) = spanA P(0,0,0),(1,1,2);2

5
5
+P(0,0,0),(1,1,2);4
− P(0,0,0),(1,1,2);5

= spanA







−










(5.6.10)

5
5
+P(0,0,1),(1,2,2);4
− P(0,0,1),(1,2,2);5

= spanA

−

+

n
5
5
− P(0,0,1),(1,2,2);3
+
APR5(0,0,1),(1,2,2) = spanA P(0,0,1),(1,2,2);2




o

−

+

o
−







(5.6.11)

50
n
5
5
− P(0,1,1),(2,2,2);3
+
APR5(0,1,1),(2,2,2) = spanA P(0,1,1),(2,2,2);2

5
5
+P(0,1,1),(2,2,2);4
− P(0,1,1),(2,2,2);5

= spanA







−

o





−

+




(5.6.12)

n
5
5
5
+ P(0,0,0,0),(1,1,1,1);2
− P(0,0,0,0),(1,1,1,1);3
+
APR5(0,0,0,0),(1,1,1,1) = spanA −P(0,0,0,0),(1,1,1,1);1
o
5
5
+P(0,0,0,0),(1,1,1,1);4
− P(0,0,0,0),(1,1,1,1);5




+
−
+
= spanA −







+
(5.6.13)
−



The interesting SS 5 relations are
n
5
− Q5(0,0),(1,1);0 − [3]q Q5(0,0),(1,1);1 ,
SS 5(0,0),(1,1) = spanA P(0,0),(1,1);2

= spanA







5
P(0,0),(1,1);3
− [3]q Q5(0,0),(1,1);0 − [3]q Q5(0,0),(1,1);1 ,
o
5
P(0,0),(1,1);4
− [3]q Q5(0,0),(1,1);0 − Q5(0,0),(1,1);1

−

− [3]q

− [3]q

− [3]q

,

− [3]q

−

,






,

51
n
5
− Q5(0,0),(1,2);0 − [2]q Q5(0,0),(1,2);1 ,
SS 5(0,0),(1,2) = spanA P(0,0),(1,2);3

5
P(0,0),(1,2);4
− [2]q Q5(0,0),(1,2);0 − Q5(0,0),(1,2);1

= spanA







−

− [2]q

− [2]q

,




−

,



o

n
5
− Q5(0,0),(1,3);0 − Q5(0,0),(1,3);1
SS 5(0,0),(1,3) = spanA P(0,0),(1,3);4








= spanA
,
−
−






n
5
− Q5(0,0),(2,2);1 − Q5(0,0),(2,2);2 ,
SS 5(0,0),(2,2) = spanA P(0,0),(2,2);3

5
P(0,0),(2,2);4
− Q5(0,0),(2,2);0 − Q5(0,0),(2,2);1

= spanA







−

−

−

o

,




−

,




n
5
− Q5(0,1),(2,2);1 − [2]q Q5(0,1),(2,2);2 ,
SS 5(0,1),(2,2) = spanA P(0,1),(2,2);3

5
P(0,1),(2,2);4
− [2]q Q5(0,1),(2,2);1 − Q5(0,1),(2,2);2

= spanA







−

− [2]q

− [2]q

o

o

,

−

n
o
5
SS 5(0,1),(2,3) = spanA P(0,1),(2,3);4
− Q5(0,1),(2,3);1 − Q5(0,1),(2,3);2






−
−
= spanA











,

52

and

o
n
5
− Q5(0,1),(3,2);1 − Q5(0,1),(3,2);2
SS 5(0,1),(3,2) = spanA P(0,1),(3,2);4






= spanA
,
−
−




o
n
5
− Q5(0,2),(3,3);2 − Q5(0,2),(3,3);3
SS 5(0,2),(3,3) = spanA P(0,2),(3,3);4






= spanA
−
−
.





5.7 Proofs of Theorems 5.1.1, 5.2.1 and 5.3.2
5.7.1 The I = H relations

Proof of Theorem 5.1.1. We’ll just show the calculation for Equation (5.1.1), with ‘merging’
vertices; the calculation for Equation (5.1.2) is identical. It’s an easy induction, beginning
by calculating dGT of both sides, using the calculations from §4.3.




dGT 




 = (−1)c


+ (−1)b q −a−b

+ (−1)n+b+c q −a

+ (−1)b

+

,

while




dGT 






 = (−1)n+a+c

+ (−1)a+b q −a−b

+ (−1)n+a+b+c q −a

+ (−1)a+b

+

53

+ (−1)na (−1)n+a+b+c q −a

= (−1)n(a−1) (−1)n+a+c

+ (−1)na (−1)a+b q −a−b

+

+ (−1)na (−1)a+b

,

which differs by exactly an overall factor of (−1)(n+1)a .
For the base cases of the induction, we need consider the possibility that a, b or
c is 0 or a + b + c = n. It’s actually more convenient to consider one of the equivalent
relations in Equation (5.1.3), where the corresponding base cases are a, b, c or d = 0. Then
I claim
= (−1)(n+1)a

(5.7.1)

in Symn (and similarly in the other 3 cases when instead b, c or d is zero), and so the
difference is automatically in the kernel of Rep. Each of the four variations of Equation
(5.7.1) follows from the ‘degeneration’ relations in Symn , given in Equation (2.2.10). If
a = 0, we have

=

=

= (−1)(n+1)0

.

(5.7.2)

The middle equality here uses ‘tag cancellation’ from Equation (2.2.8). The other cases are
similar, but use ‘tag ﬂipping’ from Equation (2.2.9), producing the desired signs.

5.7.2 The square-switch relations
Proof of Theorem 5.2.1. This is quite straightforward, by induction. We’ll just do the n +
Σa − Σb ≥ 0 case; the other follows immediately by rotation, by §2.4.1.
The base cases are easy; since either each bi ≥ ai , or AP na,b = AQna,b = 0, when
we’re at n = 0 the only interesting case is a = b = (0, 0). Then SS 0(0,0),(0,0) is simply the
0
span of P(0,0),(0,0);0
− Q0(0,0),(0,0);0 ; this element is actually zero in Sym0 , by Lemma 2.4.1,
and so automatically in the kernel of Rep.
For the inductive step, we simply show that for l = max b, . . . , min a + n the
component of
!
min
Xb n + Σa − Σb
n
n
(5.7.3)
Q
dGT Pa,b;l −
m + l − Σb q a,b;m
m=max a

54
n−1
′ ′
in HomSymn−1 (∅, L(a + a′ , b + b′ )) lies in SS a+a
′ ,b+b′ for each a , b . The expression in Equation (5.7.3) has one matrix for each subset of the four boundary points. The only nonzero
matrix entries correspond to those subsets for which there is a reduction path with endpoints coinciding with the subset. Thus, numbering the four boundary points 1, 2, 3 and 4,
we have dGT = dGT ∅ + dGT {1,2} + dGT {1,4} + dGT {3,4} + dGT {3,2} + dGT ∂ . In the notation
of §4.4,

dGT {1,2}|AP = dGT (1,1),(0,1) ,

dGT {1,2}|AQ = dGT (0,0),(−1,0) ,

dGT {1,4}|AP = dGT (1,0),(0,0) ,

dGT {1,4}|AQ = dGT (1,0),(0,0) ,

dGT {3,4}|AP = dGT (1,1),(1,0) ,

dGT {3,4}|AQ = dGT (0,0),(0,−1) ,

dGT {3,2}|AP = dGT (0,1),(0,0) ,

dGT {3,2}|AQ = dGT (0,1),(0,0) .

We now compute all of the components of Equation (5.7.3). First, use Equations (4.4.2) and
(4.4.3) to write down

n−1
n
dGT {1,2} Pa,b;l
,
= (−1)Σa q −n−Σa+Σb Pa+(1,1),b+(0,1);l

n−1
dGT {1,2} Qna,b;l = (−1)Σa q −n−Σa+Σb Qa+(0,0),b+(−1,0);l
n−1
,
= (−1)Σa q −n−Σa+Σb Qa+(1,1),b+(0,1);l+1


n−1
n
dGT {1,4} Pa,b;l
= q −n−a1 +b2 Pa+(1,0),b+(0,0);l
,

n−1
dGT {1,4} Qna,b;l = q −n−a1 +b2 Qa+(1,0),b+(0,0);l
,

n−1
n
dGT {3,4} Pa,b;l
,
= (−1)Σa q −n−Σa+Σb Pa+(1,1),b+(1,0);l

n−1
dGT {3,4} Qna,b;l = (−1)Σa q −n−Σa+Σb Qa+(0,0),b+(0,−1);l

n−1
,
= (−1)Σa q −n−Σa+Σb Qa+(1,1),b+(1,0);l+1

and


n
n−1
dGT {3,2} Pa,b;l
,
= q −a1 +b1 Pa+(0,1),b+(0,0);l

n−1
dGT {3,2} Qna,b;l = q −a1 +b1 Qa+(0,1),b+(0,0);l

and notice that the coefﬁcients appearing are in each case independent of whether we’re
acting on AP or AQ, and moreover that the coefﬁcients
are independent of the internal

n+Σa−Σb n 
P b
n
− min
ﬂow labels l. We can use this to show that dGT {i,j} Pa,b;l
m=max a m+l−Σb q Qa,b;m

55
lies in SS n−1 for each of the four pairs {i, j}. For example,
!
min
Xb n + Σa − Σb
n
n
=
dGT {1,2} Pa,b;l −
Q
m + l − Σb q a,b;m
m=max a
= (−1)Σa q −n−Σa+Σb ×
×

n−1
−
Pa+(1,1),b+(0,1);l

min
Xb

!

n + Σa − Σb
n−1
Q
m + l − Σb q a+(1,1),b+(0,1);m+1
m=max a


= (−1)Σa q −n−Σa+Σb ×

n−1
−
× Pa+(1,1),b+(0,1);l
!
min
Xb n − 1 + Σ(a + (1, 1)) − Σ(b + (0, 1))
n−1
Qa+(1,1),b+(0,1);m+1
−
m
+
1
+
l
−
Σ(b
+
(0,
1))
q
m=max a
which becomes, upon reindexing the summation,
(−1)Σa q −n−Σa+Σb ×

n−1
−
× Pa+(1,1),b+(0,1);l
!

min
b+1 
X
n − 1 + Σ(a + (1, 1)) − Σ(b + (0, 1))
n−1
−
Qa+(1,1),b+(0,1);m
m
+
l
−
Σ(b
+
(0,
1))
q
m=max a+1
Now, making use of the fact that if min b + 1 > min (b + (0, 1)), the last term vanishes since
n−1
Qa+(1,1),b+(0,1);min
b+1 = 0, we can rewrite the summation limits and obtain
min
Xb

!

n + Σa − Σb
n
=
Q
dGT {1,2}
m + l − Σb q a,b;m
m=max a

n−1
−
= (−1)Σa q −n−Σa+Σb × Pa+(1,1),b+(0,1);l
n
Pa,b;l
−



min (b+(0,1))

−

X

m=max (a+(1,1))+1





n − 1 + Σ(a + (1, 1)) − Σ(b + (0, 1))
n−1
.
Qa+(1,1),b+(0,1);m
m + l − Σ(b + (0, 1))
q

n−1
.
The parenthesised expression is exactly an element of the spanning set for SS a+(1,1),b+(0,1)

It remains to show that dGT ∅ and dGT ∂ carry SS n into SS n−1 . Both are similar; here’s the
calculation establishing the ﬁrst.
dGT ∅

min
Xb

!

n
+
Σa
−
Σb
n
Pa,b;l
−
Qna,b;m =
m
+
l
−
Σb
q
m=max a
=q

−a1



n−1
n−1
−
+ q l−n−Σa+Σb Pa,b;l−1
q Pa,b;l
l

min
Xb

m=max a

q

−m Σb

q



!

n + Σa − Σb
n−1
,
Q
m + l − Σb q a,b;m

56

 
 
t−s s−1 , we can rewrite as
which, using the q-binomial identity st q = q t s−1
t q +q
t−1 q
min
Xb




n − 1 + Σa − Σb
n−1
q
=q
Qa,b;m
+
m
+
l
−
Σb
q
m=max a
!


min
Xb
n−1
l−n−Σa+Σb n − 1 + Σa − Σb
l−n−Σa+Σb n−1
q
q
Pa,b;l−1 −
Q
,
m + l − 1 − Σb q a,b;m
m=max a
−a1

n−1
q Pa,b;l
−
l

l

n−1
.
which is in SS a,b

5.7.3 The Kekulé relations
We now prove Theorem 5.3.2, describing the relations amongst polygonal diagrams. We
begin with a slight reformulation of the goal; it turns out that the orthogonal complement
APR⊥ of the relations in the dual space AP ∗ is easier to describe.

Lemma 5.7.1. The orthogonal complement APRna,b ⊥ in AP na,b ∗ is spanned by the elements
eP,n
a,b;j ∗ =

n+Σa
X 

k ∗ =Σb

for j ∗ = −

P

b, . . . , −

P


n + Σa − Σb
n
∗
(Pa,b;k
∗ +j ∗ )
k∗ − Σb
q

a.

Proof. First note that APRna,b ⊂ AP na,b is an (n + Σa − Σb)-dimensional subspace of AP na,b ;
the spanning set we’ve described for it really is linearly independent in Symn . It’s a subspace of a (min a − max P
b+n+
P1)-dimensional vector space, so we expect the orthogonal
complement to be (1 + b − a)-dimensional, as claimed in the lemma. We thus need
P,n
only check that each eP,n
a,b;j ∗ annihilates each da,b;j , for j = Σb, . . . , Σa + n − 1. Thus we
calculate
min(−
P,n
eP,n
j ∗ (dj ) =

P

a+1,j ∗ −j+n+Σa)

k=max(−

X

P

j+k

(−1)

b,Σb+j ∗ −j)




j + k − max b
×
j − Σb
q

 

min a + n − j − k
n + Σa − Σb
×
Σa + n − 1 − j q j − j ∗ + k − Σb q

and observe that the limits of the summation are actually irrelevant; outside the limits at
least one of the three quantum binomial coefﬁcients is zero.
Lemma A.1.1 in the appendix §A.1 shows that this q-binomial sum is zero.
Corollary 5.7.2. The orthogonal complement AQRna,b ⊥ in AQna,b ∗ is spanned by the elements
Σb−n

eQ,n
a,b;j ∗ =



X

k ∗ =Σa





|∂|
−1
2




P
P
−
1
.
for j ∗ = − a, . . . , − b + n |∂|
2

Σb − Σa − n






|∂|
2 −1

k∗ − Σa

q

Qna,b;j ∗ +k∗ ⊥

57
Proof. This follows immediately from the previous lemma, by rotation, as in §2.4.1.
The proof of Theorem 5.3.2 now proceeds inductively. We’ll assume that
n−1
n−1
ker Rep ∩AP a,b
= APRa,b

for all ﬂows a, b. We’ll look at dGT ∅ ﬁrst; we know that anything in ker Rep ∩AP na,b must
n−1
n−1
−1
n
lie inside dGT −1
∅ (APRa,b ), and we’ll discover that in fact dGT ∅ (APRa,b ) = APRa,b , in
n
Lemma 5.7.3. Subsequently, we need to check, in Lemma 5.7.4, that dGT a′ ,b′ (APRa,b ) ⊂
n−1
′ ′
APRa+a
′ ,b+b′ for each allowed pair of boundary ﬂow reduction patterns a , b . Modulo
these lemmas, that proves the ﬁrst part of Theorem 5.3.2 (at least the statements about
APR; Lemma 5.7.5 deals with the statements about AQR). Later, Lemma 5.7.8 deals with
the other parts of Theorem 5.3.2.
Explicit formulas for dGT ∅ and dGT a′ ,b′ are easy to come by, from §4.4:



n−1
n−1
n
dGT ∅ Pa,b;l
(5.7.4)
+ q Σb−Σa−n Pa,b;l−1
= q l−a1 Pa,b;l

and

′

′

n−1
n
) = κn,a,b,a′ ,b′ q −l(m(a ,b )−1) Pa+a
dGT a′ ,b′ (Pa,b;l
′ ,b+b′ ;l

(5.7.5)

where here κn,a,b,a′ ,b′ is some constant not depending on l, which for now we don’t need to
keep track of, but can be reconstructed from Equation (4.4.2), and m(a′ , b′ ) is the number
of components of the reduction path indexed by a′ , b′ , which is just Σa′ − Σb′ .
It’s worth noting at this point that the P-webs appearing in the right hand sides
of Equations (5.7.4) and (5.7.5) are sometimes zero; the internal ﬂow value might be out of
the allowable range.
n
∈ AP na,b are l = max b, . . . , min a+n,
In particular, the allowed values of l for Pa,b;l
and so the target of dGT ∅ is one dimension smaller than its source. Moreover, it’s easy to
see from Equation (5.7.4) that the kernel of dGT ∅ is exactly one dimensional. Life is a little
more complicated for dGT a′ ,b′ ; if b′i = 1 for any i where bi = max b, then

n
dGT a′ ,b′ Pa,b;max
b =0
and if a′i = 1 for every i where ai = min a, then


n
dGT a′ ,b′ Pa,b;min
a+n = 0

and otherwise dGT a′ ,b′ is actually nonzero on each P-web. Thus the kernel of dGT a′ ,b′ may
be 0, 1 or 2 dimensional.
Lemma 5.7.3. The only candidates for the kernel of the representation functor on AP na,b are in
APRna,b , since
n−1
n
dGT −1
∅ (APRa,b ) = APRa,b .

58
Proof. We’ve already noticed that the kernel of dGT ∅ is 1-dimensional, so we actually only
n−1
need to check that dGT ∅ APRna,b ⊂ APRa,b
, or, equivalently, that
⊥

n−1
dGT ∗∅ (APRa,b
) ⊂ APRna,b ⊥ .

Easily, we obtain


∗
n−1 ∗
n
Σb−Σa−n+1 n
l∗ −a1
dGT ∗∅ (Pa,b;l
Pa,b;l
Pa,b;l∗ +1 ∗ ,
∗ + q
∗ ) = q

simply by taking duals in Equation (4.4.4). Then
n−1+Σa
X 

!

n − 1 + Σa − Σb
n−1
∗
(Pa,b;k
∗ +j ∗ )
k∗ − Σb
q
∗
k =Σb

 
n−1+Σa

X
∗
∗ n − 1 + Σa − Σb
∗
∗
n
Σb−Σa−n+1 n
= q −a1
q k +j
P
+
q
P
∗
∗
∗
∗
a,b;k +j
a,b;k +j +1
k∗ − Σb
q
∗

P,n−1
∗
dGT ∗∅ (ea,b;j
∗ ) = dGT ∅

k =Σb

and by reindexing the summation of the second terms, we can rewrite this as
n+Σa
X




n − 1 + Σa − Σb
q
+
k∗ − Σb
q
∗
k =Σb

 !
∗
n
−
1
+
Σa
−
Σb
∗
n
q k −n−Σa
Pa,b;k
∗ +j ∗
∗
k − 1 − Σb
q


n+Σa
X n + Σa − Σb
∗
∗
n
= q j −a1 +Σb
Pa,b;k
∗ +j ∗
∗ − Σb
k
q
∗

P,n−1
j ∗ −a1 +Σb
dGT ∗∅ (ea,b;j
∗ ) = q

k ∗ −Σb

k =Σb
j ∗ −a1 +Σb P,n
=q
ea,b;j ∗ ,

tidily completing the proof.

Remark. By rotation, we can also claim that
n−1
n
dGT −1
∂ (AQRa,b ) = AQRa,b ,

and that if you’re in the kernel of Rep, and in AQna,b , you must also be in AQRna,b .
Lemma 5.7.4. The candidate relations APRna,b really are in the kernel of the representation functor,
since
n−1
dGT a′ ,b′ (APRna,b ) ⊂ APRa+a
′ ,b+b′

→
−
→
−
for each pair a′ , b′ (other than the pairs a′ = b′ = 0 and a′ = b′ = 1 ; the previous Lemma dealt
with that matrix entry of dGT ).

59
Proof. For this we need the quantum Vandermonde identity [39],



  

y
X
x+y
x
−(x+y)i y
yz
q
=q
.
z q
i q z−i q
i=0

Throughout, we’ll write m = Σa′ − Σb′ for the number of components of the reduction
path. We want to show
P,n−1
dGT ∗a′ ,b′ (ea+a
′ ,b+b′ ;j ∗ ) = κn,a+a′ ,b+b′ ,a′ ,b′ ×

×

n+Σa+m−1
X

∗

∗

′

q −(j +k +Σb )(m−1)

k ∗ =Σb




n − Σa − Σb + m − 1
∗
n
Pa,b;k
(5.7.6)
∗ +j ∗ +Σb
k∗ − Σb
q

is equal to
m−1
X
i=0

Xi eP,n
a,b,j ∗ +Σb+i =

m−1
X

Xi

i=0

n+Σa
X 

k∗ =Σb


n + Σa − Σb
∗
n ⊥
n
Pa,b;k
∗
′ ∈ APRa,b
∗ +j +i+Σb
k∗ − Σb
q

n
n
in Equation (5.7.6)
for some coefﬁcients Xi . Looking at the coefﬁcient of Pa,b;k
∗ +j ∗ +Σb′
and applying the quantum Vandermonde identity with x = n + Σa − Σb, y = m − 1, and
z = k∗ − Σb, we obtain
∗

∗

′

∗

κn,a+a′ ,b+b′ ,a′ ,b′ q −(j +k +Σb )(m−1) q (m−1)(k −Σb) ×

 

m−1
X
n + Σa − Σb
−(n+Σa−Σb+m−1) m − 1
q
×
∗
i
q k − Σb − i q
i=0

∗

′

Choosing Xi = κn,a+a′ ,b+b′ ,a′ ,b′ q (m−1)(−j −Σb−Σb ) q −(n+Σa−Σb+m−1)i , (which, note, is independent of k∗ , the index of the term we’re looking at) this is exactly the coefﬁcient of
P
P,n
n
n
in m−1
Pa,b;k
∗ +j ∗ +Σb′
i=0 Xi ea,b,j ∗ +Σb+i .
Lemma 5.7.5. The intersection of ker Rep and AQ is exactly AQR.

Proof. Again, this is just by rotation, see §2.4.1.
The next two Lemmas, and the subsequent proof of Lemma 5.3.3, are kinda hairy.
Hold on tight!
Lemma 5.7.6. For any n-hexagonal ﬂows (a, b) of length k ≥ 3 such that AP na,b 6= 0 one of the
following must hold:
1. The ﬂows (a, b) are also (n − 1)-hexagonal.

→
−
2. The ﬂows (a + 1 , b) are (n − 1)-hexagonal.
3. There is some (a′ , b′ ) ∈ ({0, 1}k )2 , so (a + a′ , b + b′ ) is (n − 1)-hexagonal and moreover
n−1
dGT a′ ,b′ maps AP na,b faithfully into AP a+a
′ ,b+b′ .

60
4. n ≤ 3.
Proof. For (a, b) not to be (n − 1)-hexagonal, at least k − 5 edge labels must be (n − 1), and
→
−
for (a + 1 , b) not to be (n − 1)-hexagonal, at least k − 5 edge labels must be 1. Already, this
establishes the lemma for k > 10 and n > 2 (and it’s trivially true for n ≤ 2).
We thus need to deal with k = 6, 8 or 10. If k = 10, one of the ﬁrst two alternatives
hold, unless L(a, b) is some permutation of (1, 1, 1, 1, 1, n − 1, n − 1, n − 1, n − 1, n − 1). It’s
easy enough to see that no permutation is possible, given the condition that the incoming
edges and outgoing edges have the same sum. For k = 6 or 8, we can be sure that both 1
and n − 1 ∈ L(a, b). Notice that this implies APRna,b = AQRna,b = 0, and both AP na,b and
n
n
AQna,b are at most 2-dimensional, with AP na,b spanned by Pa,b;max
b and Pa,b;min a+n and
n
n
n
AQa,b spanned by Qa,b;max a and Qa,b;min b . Let’s now assume that we never see (not even
‘cyclically’) as contiguous sequences of boundary edges labels either
((n − 1, −), (∗ ≤ 1, +), (∗, −), (∗ ≤ 1, +), (∗, −), . . . , (∗, −), (∗ ≤ 1, +), (n − 1, −)) (5.7.7a)
or
((n − 1, +), (∗ ≤ 1, −), (∗, +), (∗ ≤ 1, −), (∗, +), . . . , (∗, +), (∗ ≤ 1, −), (n − 1, +)). (5.7.7b)
We can then prescribe a reduction path on the P-polygons, which corresponds to a pair
(a′ , b′ ) establishing the third alternative above. Consider the reduction path which starts
at each incoming edge labeled n − 1, and ends at the next (heading counterclockwise) outgoing edge with a label greater than 1, and which additionally ends at each outgoing edge
labeled n−1, having started at the previous incoming edge with a label greater than 1. That
this forms a valid reduction path (i.e. there are no overlaps between the components described) follows immediately from the assumption of the previous paragraph, that certain
sequences do not appear. The pair (a′ , b′ ) corresponding (via the correspondence discussed
in §4.4) to this reduction path then satisﬁes the ﬁrst condition of the third alternative above,
that (a + a′ , b + b′ ) be (n − 1)-hexagonal. However, it doesn’t obviously satisfy the second
n
condition. The only way that dGT a′ ,b′ might not be faithful on AP na,b is if it kills Pa,b;max
b
n
n
or Pa,b;min a+n (remember max b = min a + n − 1 or min a + n, since 0 < dim AP a,b ≤ 2). To
n
kill Pa,b;max
b , the reduction path we’ve described would have to traverse an internal edge
labeled 0. However, it turns out there’s ‘no room’ for this. Consider some component of
the reduction path starting at an incoming edge labeled n − 1. It then looks like:

for some 0 ≤ l ≤ n, 1 < κ ≤ n, λi = 0 or 1 and 0 ≤ µi ≤ n. If any internal 0 edge gets
reduced, there must be some i so that the internal edge li also gets
P reduced. However,
l1 = l + n − 1 − λ1 ≥ l + n − 2, and generally li = l + n − 1 + i−1
j=1 (−λj + µi ) − λi ≥
l + n + ♯ (µi ≥ 1) − i − 1. Thus for li to be 0, we must have
m ≥ i ≥ n − 1 + ♯ (µi ≥ 1) .

(5.7.8)

61
Now, if k = 6, none of the external edges can be zero, since (a, b) is n-hexagonal. Thus
♯ (µi ≥ 1) = m, so as long as n ≥ 2, the inequality of Equation (5.7.8) cannot be satisﬁed.
If, on the other hand k = 8, we can only say ♯ (µi ≥ 1) ≥ m − 1 (since any non-adjacent
pair of external edges being zero makes it impossible to satisfy the ‘alternating’ part of the
condition for being n-hexagon), so m ≥ n − 1 + m − 1, or n ≤ 2. The argument preventing
n
dGT a′ ,b′ from killing Pa,b;min
a+n is much the same.
Finally, we need to show that the appearance of one of the ‘forbidden sequences’
from Equation (5.7.7) forces n ≤ 3, so that the last alternative holds. Suppose that, for
some m ≥ 0, ((n − 1, −), (λ1 , +), (κ1 , −), . . . , (κm , −), (λm+1 , +), (n − 1, −) with λi = 0 or 1
appears as a contiguous subsequence of L(a,
edge labels on either side of
P b). The
Pinternal
m+1
this subsequence then differ by 2n − 2 + m
κ
−
λ
.
We
know this quantity must
i
i=1 i
i=1
n
n
be no more than n, since AP a,b 6= 0, i.e., there is some internal ﬂow value l so Pa,b;l
6= 0.
Pm
Pm+1
However, n−2+ i=1 κi − i=1 λi ≥ n−2+♯ (κi 6= 0)−♯ (λi = 1) ≥ n+♯ (κi 6= 0)−m−3.
Thus we must have n ≤ m + 3 − ♯ (κi 6= 0). If such a subsequence appears with m = 0,
this immediately forces n ≤ 3. If such a subsequence appears with m > 0, either n ≤ 3 or
♯ (κi 6= 0) < m, so there’s at least one κi = 0. This certainly isn’t possible for k = 3; (a, b)
couldn’t be n-hexagonal.
We’re now left with a fairly ﬁnite list of cases to check for the k = 4 case; for
each one, even in the presence of a ‘forbidden sequence’ we’ll explicitly describe an ad
hoc reduction path, so that the corresponding (a′ , b′ ) pair satisﬁes the third alternative. We
need to consider both m = 1 and m = 2; there’s no room for m ≥ 3 if k = 4. For m = 1, the
boundary edges (up to a rotation) are
((n − 1, −), (λ1 , +), (0, −), (λ2 , +), (n − 1, −), (µ1 , +), (µ2 , −), (µ3 , +))
with λi = 0 or 1 and some µi . In order for this to be n-hexagon, we can’t have µ1 = n,
µ2 = 0, µ3 = n or both λi = 0. Subject then to the condition that incoming and outgoing
labels have the same sum, we must have one of
µ1 = n − 1

µ3 = n − 1,

µ2 = 2

λ1 = 1

λ2 = 1

µ2 = 1

λ1 = 1

λ2 = 1

µ2 = 1

λ1 = 1

λ2 = 1

µ2 = 1

λ1 = 0

λ2 = 1

µ1 = n − 1

µ3 = n − 1,

µ2 = 1

λ1 = 1

λ2 = 0

µ1 = n − 1

µ3 = n − 1.

µ1 = n − 2

µ1 = n − 1

µ3 = n − 1,

µ3 = n − 2,

or

For the ﬁrst three, however, there’s an (a′ , b′ ) pair:
((1, 0, 1, 1), (0, 0, 0, 0)),
((1, 1, 1, 0), (0, 1, 0, 0)),
or
((1, 0, 1, 1), (0, 0, 0, 1)),

62
and for the last two, we ﬁnd that AP na,b = 0. For m = 2, the boundary edges are
((n − 1, −), (λ1 , +), (κ1 , −), (λ2 , +), (κ2 , −), (λ3 , +), (n − 1, −), (µ, +))
with λi = 0 or 1 and at least one of the κi = 0. If both κi = 0, or if µ = n, we can’t achieve
n-hexagon-ness. But then the sum of the incoming labels is 2n − 2 + κ1 + κ2 ≥ 2n − 1, while
the sum of the outgoing edges is λ1 + λ2 + λ3 + µ ≤ n + 2. If 2n − 1 ≤ n + 2, n ≤ 3 anyway,
and we’re done.
The argument for the forbidden sequence with opposite orientations is almost
identical.
n
o
n
n
n
P
Lemma 5.7.7. The intersection APRna,b ∩ spanA Pa,b;max
,
P
,
.
.
.
,
P
is
b
a,b;max b+1
a,b;Σb− a
zero.
PPb−Pa
n
∗
xi Pa,b;max
Proof. Say x = i=0
b+i , write imax for the greatest i so xi 6= 0. Deﬁne j =
P
P
P
imax − Σb, and note that since max b ≤ imax ≤ Σb − a we must have − b ≤ j ∗ ≤ − a.
Then apply eP,n
a,b;j ∗ , as deﬁned in Lemma 5.7.1 to x, obtaining:
eP,n
a,b;j ∗ (x) = ximax 6= 0,
so x ∈
/ APRna,b .
We now give the proof of an earlier lemma, as we’re about to need it.
Proof of Lemma 5.3.3. We can just prove the ∞-circumference case. Moreover, if we’re assuming (a, b) has ∞-circumference 2k, we can further assume that a and b each actually
have length k. (Otherwise, there’s some i so bi = ai , or bi = ai+1 ; in that case, ‘snip
out’ those entries from a and b.) Now, pick some imin so aimin = min a, and then pick as
imax the ﬁrstP
valueP
of i ≥Pimin (in the cyclic sense) so that bimax = max b. If imax = imin ,
we’re done; b − a = i6=imax bi − ai ≥ k − 1. Otherwise, we’ll show how to modify a
P
P
and b, preserving the value of b − a, to make imax − imin (again, measured cyclically)
smaller. Speciﬁcally, for each imin ≤ i < imax , increase bi by bimax − bimax −1 , and for each
imax < i ≤ imax , increase ai by the same. The resulting sequence is still valid, in the sense
that bi ≥ ai , ai+1 for each i. Clearly, this doesn’t change any of max b, min a, Σb or Σa, but
it reduces the minimal value of imax − imin by one.
We the previous three monstrosities tamed, we can ﬁnish of Theorem 5.3.2.
Lemma 5.7.8. If (a, b) is a pair of ﬂow labels of length at least 3, and all the external edge labels
in L(a, b) are between 1 and n − 1 inclusive, the intersection of ker Rep and AP na,b + AQna,b is
APRna,b + AQRna,b .
Proof. If AQna,b 6= 0 but AP na,b = 0, ﬁrst apply a rotation, as described in §2.4.1. We need to
deal with the four alternatives of the previous lemma.
Suppose n−1 ∈
/ L(a, b), so we’re in the ﬁrst alternative. Then after applying dGT ∅ ,
we’re in a situation where 5.3.2 holds in full; the kernel of Rep is just APRn−1 + AQRn−1 .
(The argument below works also if 1 ∈
/ L(a, b) and we’re in the second alternative, mutatis

63
mutandis, exchanging the roles of dGT ∅ and dGT ∂ .) Thus suppose X ∈ AP n + AQn is in
ker Rep. Then dGT ∅ (X) = X∅;P + X∅;Q , for some X∅;P ∈ APRn−1 and X∅;Q ∈ AQRn−1 .
Pick some XP ∈ dGT −1
∅ (X∅;P ), which we know by Lemma 5.7.3 must also be an element
n
of APR . Now dGT ∅ (X − XP ) = X∅;Q ∈ AQRn−1 , so X − XP must lie in AQn . We want
to show it’s actually in AQRn . We know (via Lemma 5.7.4), that X − XP ∈ ker Rep, so
dGT ∂ (X − XP ) ∈ AQRn−1 , by the remark following Lemma 5.7.3. Thus X − XP ∈ AQRn .
The decomposition X = XP + (X − XP ) establishes the desired result.
Suppose that there’s some (a′ , b′ ) with dGT a′ ,b′ |AP na,b faithful and (a + a′ , b + b′ )
(n−1)-hexagonal. Now, if 1, n−1 ∈
/ L(a, b), as in the last lemma we know AP na,b is spanned
n
n
n
n
n
by Pa,b;max
b and Pa,b;min a+n and AQa,b is spanned by Qa,b;max a and Qa,b;min b (remember
that in each case the pairs of elements might actually coincide). Thus

n
b′ ·a+rotl(a) max b(Σb′ −Σa′ +1)
dGT a′ ,b′ Pa,b;max
q
×
b = (−1)
′

′

′

n−1
× q rotl(a )·b−b ·a−a1 −na1 Pa+a
′ ,b+b′ ;max b 6= 0,


n
b′ ·a+rotl(a) (min a+n)(Σb′ −Σa′ +1)
dGT a′ ,b′ Pa,b;min
q
×
a+n = (−1)
′

′

′

n−1
× q rotl(a )·b−b ·a−a1 −na1 Pa+a
′ ,b+b′ ;min a+n 6= 0,


′
′
′ |∂|
dGT a′ ,b′ Qna,b;max a = (−1)b ·a+rotl(a) q max a(Σa −Σb − 2 +1) ×
′

′

′

′

n−1
× q Σb−nΣb +b ·rotl(a)−a ·b−a1 −na1 Qa+a
′ ,b+b′ ;max a ,

and

′
′
′ |∂|
dGT a′ ,b′ Qna,b;min b = (−1)b ·a+rotl(a) q min b(Σa −Σb − 2 +1) ×
′

′

′

′

n−1
× q Σb−nΣb +b ·rotl(a)−a ·b−a1 −na1 Qa+a
′ ,b+b′ ;min b .

n
n
n
n
Thus suppose x1 Pa,b;max
b + x2 Pa,b;min a+n + y1 Qa,b;max a + y2 Qa,b;min b is in ker Repn . Then
n−1
′ n−1
′ n−1
′ n−1
x′1 Pa+a
′ ,b+b′ ;max b + x2 Pa+a′ ,b+b′ ;min a+n + y1 Qa+a′ ,b+b′ ;max a + y2 Qa+a′ ,b+b′ ;min b

is in ker Repn−1 , where x′1 is a nonzero multiple of x1 , and x′2 is a nonzero multiple of x2 ,
by the formulas above. Since (a+a′ , b+b′ ) is (n−1)-hexagonal, we can inductively assume
n−1
n−1
′ n−1
′ n−1
ker Repn−1 = APRa+a
′ ,b+b′ + AQRa+a′ ,b+b′ , so x1 Pa+a′ ,b+b′ ;max b + x2 Pa+a′ ,b+b′ ;min a+n ∈
n−1
APRa+a
′ ,b+b′ . However, by Lemma 5.7.7, along with the knowledge that the relations in
n−1
′
′
APRa+a
′ ,b+b′ have ‘breadth’ at least 3, as per Lemma 5.3.3, this implies x1 = x2 = 0, and
thus x1 = x2 = 0. Now we know y1 Qna,b;max a + y2 Qna,b;min b is in ker Repn , which when
restricted to AQna,b is just AQRna,b , by Lemma 5.7.5. Again by Lemma 5.7.7, y1 = y2 = 0.
The ﬁnal alternative is n ≤ 3, where the lemma is obvious from the known complete descriptions of ker Rep2 and ker Rep3 .

5.7.4 More about squares
To prove Theorem 5.4.1, that SS = APR ⊕ SS ′ , we need to establish the following three
lemmas. (Trivially, APR ∩ SS ′ = 0.) We’ll in fact only deal with the n + Σa − Σb > 0 case
of Theorem 5.4.1; the n + Σa − Σb = 0 is trivial, and, as usual, the n + Σa − Σb < 0 case
follows by rotation.

64
Lemma 5.7.9. APR ⊂ SS.
Proof. In the quotient (AP + AQ)/SS,
P
a+1

X

(−1)j+k

X

j+k

P
k=− b
P
a+1

(−1)

P
k=− b



 

j + k − max b min a + n − j − k
n
Pa,b;j+k
=
j − Σb
Σa
+
n
−
1
−
j
q
q



 
 min
Xb  n + Σa − Σb 
j + k − max b min a + n − j − k
Qna,b;m .
j − Σb
m
+
j
+
k
−
Σb
Σa
+
n
−
1
−
j
q
q
q m=max a

The coefﬁcient of Qna,b;m in this is
P

a+1

min
Xb

X

j+k

(−1)

P
k=− b m=max a


 
 

j + k − max b min a + n − j − k
n + Σa − Σb
.
j − Σb
Σa + n − 1 − j q m + j + k − Σb q
q

Not only does this vanish, but each term indexed by a particular value of m vanishes
separately: replacing m with −j ∗ , this is precisely the q-binomial identity of Lemma A.1.1.
Lemma 5.7.10. SS ′ ⊂ SS.
Proof. We need to show that each element of the spanning set of SS ′ presented in Theorem
5.4.1 is in SS. In SS ′ /(SS ∩ SS ′ ),
Qna,b;m −

n+min
Xa

m+l+n+Σa

(−1)

l=n+Σa−m

= Qna,b;m −

n+min
Xa




m + l − 1 − Σb
Pn =
m + l − n − Σa q a,b;l

m+l+n+Σa

(−1)

l=n+Σa−m




m + l − 1 − Σb
m + l − n − Σa q

min
Xb

m′ =max a




n + Σa − Σb
Qn ′ .
m + l − Σb q a,b;m

The coefﬁcient of Qna,b;m′ here is
m+n+Σa

δmm′ − (−1)

n+min
Xa



 

m + l − 1 − Σb
n + Σa − Σb
(−1)
.
m + l − n − Σa q m′ + l − Σb q

l=n+Σa−min b

l

That this is zero follows from the q-binomial identity proved in §A.1 as Lemma A.1.2.
Lemma 5.7.11. SS ⊂ SS ′ + APR.
Proof. We take an element of the spanning set described for SS, considered as an element
of (AP + AQ)/SS ′ . Using the relations from SS ′ , we write this as an element of AP/SS ′ ,

65
and check that this element is annihilated by each element of the spanning set for APR⊥
described in Lemma 5.7.1. Thus,
min
Xb




n + Σa − Σb
Qna,b;m =
m
+
l
−
Σb
q
m=max a

 n+min


min
b
′
Xa
X
n + Σa − Σb
m+l′ +n+Σa m + l − 1 − Σb
n
n
(−1)
= Pa,b;l −
Pa,b;l
′.
′ − n − Σa
m
+
l
−
Σb
m
+
l
q ′
q
m=max a

n
−
Pa,b;l

l =n+Σa−m

Applying


Pn+Σa n+Σa−Σb
k ∗ =Σb

k ∗ −Σb


n + Σa − Σb
δl,k∗ +j ∗ −
k∗ − Σb
q
min
Xb

q

∗
n
(Pa,b;k
∗ +j ∗ ) to this we get

n+min
Xa

n+Σa
X




n + Σa − Σb
(−1)
m + l − Σb q
m=max a l′ =n+Σa−m k ∗ =Σb

 

m + l′ − 1 − Σb
n + Σa − Σb
δl′ ,k∗ +j ∗ .
m + l′ − n − Σa q
k∗ − Σb
q
m+l′ +n+Σa

First noticing that the lower limit for l′ is redundant, a slight variation Lemma A.1.2 lets
us evaluate the sum over m, obtaining





n+min
X a n+Σa
X
n + Σa − Σb
n + Σa − Σb
δl,k∗ +j ∗ −
δl,l′
δl′ ,k∗ +j ∗
k∗ − Σb
k∗ − Σb
q
q
′
∗
l =−∞ k =Σb

n+Σa
X n + Σa − Σb
n + Σa − Σb
∗
∗
=
δl,k +j −
δl,k∗ +j ∗
k∗ − Σb
k∗ − Σb
q
q
∗
k =Σb




n + Σa − Σb
n + Σa − Σb
=
δl,k∗ +j ∗ −
δl,k∗ +j ∗
k∗ − Σb
k∗ − Σb
q
q



= 0.



66
