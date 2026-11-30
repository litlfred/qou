---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-014-44-queueing-type-algorithm-for-and-tazrp-embeddi
section_title: "Queueing type algorithm for and TAZRP embedding"
section_number: 4.4
pages: 15-16
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
friendly perceivable algorithm to derive the n-TAZRP state π(x)∈ S(m) in multiset representation
from an n-line state x = x1⊗···⊗ xn∈ B(m). We illustrate it along the same example x =
114⊗ 202⊗ 210⊗ 001 and π(x) = (3 , 3, 1124) with ( n, L) = (4 , 3) as Example 3.2 and 4.3.
First draw the dot diagram (I) of x = x1⊗···⊗ xn as in (3.5).
(I)
x4
x3
x2
x1
•
•• •
•• ••
• • ••
••
... ...
4
(II)
••
• ••
• • •••
...... ......
3 3 4
(III)
•
•
••
... ...
3 3 24
(IV)
••
3 3 1124
Do the following procedure for a = n, n− 1, . . . ,1 in this order.
Draw an H-line from each dot in xa by applying the NY-rule repeatedly until it
reaches some dot in the bottom row which belongs to x1. Record the captured
dots in x1 as particle of species a and erase all the dots connected by the H-lines.
The array of multiset of particles gives the n-TAZRP conﬁguration, i.e., the image of π.
For the procedure with a = 1, no H-line needs to be drawn and one just assigns 1 to the existing
dots. For each a, the H-lines depend on the order of picking the dots in xa but the ﬁnal output of
the procedure does not depend on it thanks to Remark 4.1 (1). In t he present example, one gets
(I)→ (II)→ (III)→ (IV) as the procedure is executed for a = 4 , 3, 2, 1. (We omitted the empty
diagram produced by the last a = 1 case.)
The equivalence of the above algorithm for π and the deﬁnition (4.7) is shown easily if one
notices that the composition of the combinatorial R to get πa(x) as in Example 4.3 is described
as a repeated application of the NY-rule in a dot diagram.
One can further reformulate the algorithm inductively with respect to n so as to produce n-
TAZRP states from ( n− 1)-TAZRP states and Bℓ1. Consider the above example for n = 4. The
x2⊗ x3⊗ x4 without the bottom row x1 is an 3-line state whose projection is the 3-TAZRP state
16 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
(13,∅, 22). Increase the species uniformly by 1 to get (24 ,∅, 33)4 and (V) below.
(V)
3-TAZRP
x1
2 4 3 3
• • ••••
(VI)
3-TAZRP
4-TAZRP
2 4 3 3
• • ••••
...... ......
3 3 1124
Regard the 3-TAZRP state as a collection of particles with species a = 2 , 3, . . . , n (n = 4 in our
ongoing illustration). Draw H-lines from them to the dots in x1 in the order a = n, n− 1, . . . ,2
according to the NY-rule. For each a, the set of dots linked with the particles of species a is
independent of the order of picking the particles due to Remark 4.1 ( 1). Regard the dots in
x1∈ Bℓ1 connected to the particles a also as particles a. Dots in x1∈ Bℓ1 not captured by any
H-line is regard as particle 1. Then the bottom row gives the n-TAZRP state. See (VI). In general
the procedure (V)→ (VI) to get n-TAZRP states from Bℓ1 and (n−1)-TAZRP states (with species
from [2 , n]) is a modiﬁcation of the NY-rule in that the one set of the dots is assig ned with species
and larger species ones have the priority to emanate an H-line. We call it the TAZRP embedding
rule. For n-line states x = x1⊗···⊗ xn∈ B(m), set
{(k− 1)− TAZRP states}× Bℓn−k+1 −→{ k− TAZRP states}
(σ , xn−k+1) ↦−→ Φ k,xn−k+1(σ ) ( k∈ [2, n]).
Here Φ k,xn−k+1 signiﬁes the TAZRP embedding rule; one increases the species of par ticles in σ by
1 and uses the resulting state as the top row and xn−k+1 as the bottom row in the diagram like
(VI) to produce a k-TAZRP state. Regarding xn as a 1-TAZRP state naturally, we have
π(x1⊗···⊗ xn) = Φ n,x1◦ Φ n−1,x2◦···◦ Φ 2,xn−1(xn).
This construction is a TAZRP analogue of the nested Bethe ansatz w hich diagonalizes the Hamil-
tonian of integrable sl(n) spin chains inductively on n.
The algorithms explained in this subsection are the TAZRP counterpa rt of the multiple queueing
process introduced for the TASEP [8]. Its reformulation by crysta ls and combinatorial R in [17] is
quite parallel with the content here. They oﬀer a uniﬁed perspectiv e into the multispecies TAZRP
and TASEP on the periodic chain ZL as the sister models corresponding to the symmetric and the
antisymmetric tensor representations of the quantum aﬃne algeb ra Uq( ˆslL) at q = 0.
