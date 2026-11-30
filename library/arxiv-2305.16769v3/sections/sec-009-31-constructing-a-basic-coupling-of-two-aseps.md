---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-009-31-constructing-a-basic-coupling-of-two-aseps
section_title: "Constructing a Basic Coupling of Two ASEPs"
section_number: 3.1
pages: 18-21
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
To construct a basic coupling we start with an ASEP onZ,{ξ (t)}, and also a process on the particle
labels. For some givend>0, this label process is defined by an ASEP on the half infinite lineZ ≥0 with
exactlydparticles moving with a left drift,{γ (t)}. The dynamics of{γ (t)}is restricted by the state of
{ξ(t)}, such that a particle jump over the edge (i,i+1) inγ (t) can only occur if the particlesiandi+1 in
ξ(t) are nearest neighbours. Lastly we construct a second ASEP onZ,{η (t)}, by at each time removing
the particles corresponding to the label process fromξ (t). We see that this defines a basic coupling of two
ASEPs with the second class particles being defined as the particles corresponding to the label process.
We make this procedure precise below.
3.1.1.ASEP onZ.
We consider an asymmetric simple exclusion process on , Ω ·· ={z ∈{0,1} Z :N
←
p (η),N
→
h (η)<∞},
under the blocking measureµ c (as in Section 2) At timet∈R ≥0 we will denote the state of the process
byξ (t)∈Ω.
At any timet∈R ≥0 we attach to the stateξ (t) a labelling of the particles. That is, we enumerate
the particles inξ (t) from left to right starting from 0 for the left most particle and increasing as we go
to the right. So a particle’s label is simply the number of particles to its left. When we consider second
class particles we will be interested in the label of onlyd>0 certain particles.
3.1.2.ASEP onZ ≥0 with exactlydparticles (Label process).
Alongside the asymmetric simple exclusion process{ξ (t)}t∈R≥0 we also consider an ASEP on the half
infinite integer line, with exactlyd>0 particles moving with a left drift. That is, an interacting particle
system on the state space ˆΩ·· ={z ∈{0,1} Z≥0 :
∞P
i=0
zi =d}, which evolves according to nearest neighbour
particle jumps with jump rates, (fori≥0)
ˆp(zi,zi+1) =qI{z i̸= 0}I{zi+1̸= 1}and ˆq(z i,zi+1) =I{z i+1̸= 0}I{zi̸= 1}.
Note that by the definition of the state space ˆΩ any state has exactlydparticles and so there is a closed
boundary to the left of site 0. At timet∈R ≥0 we will denote the state of this process byγ (t).
SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 19
Lety (t) = (y 1(t),...,y d(t)), with 0≤y 1(t)< y 2(t)< ... < yd(t), be the vector of sites where the
particles are inγ (t), i.e.∀j∈{1,..,d},
yj(t) =iifγ i = 1 and
iX
k=0
γk =j.
In fact, we will consider a restriction of the process{γ (t)}t∈R≥0 by conditioning on the process
{ξ(t)}t∈R≥0. We say that a particle jump which is possible over the edge (i,i+ 1) in the half-infinite
ASEP can only happen if the particles with labelsiandi+ 1 are nearest neighbours at that time in the
ASEP on Ω. So, we adjust the jump rates ˆpand ˆqto,
ˆp∗(γi(t),γi+1(t)) =qI{γ i(t)̸= 0}I{γ i+1(t)̸= 1}

X
j∈Z
I
( j−1X
k=−∞
ξk(t) =i
)
I{ξj(t) = 1}I{ξj+1(t) = 1}


and, ˆq∗(γi(t),γi+1(t)) =I{γ i+1(t)̸= 0}I{γ i(t)̸= 1}

X
j∈Z
I
( j−1X
k=−∞
ξk(t) =i
)
I{ξj(t) = 1}I{ξj+1(t) = 1}

.
For this restricted process, let the vector of sites where particles are inγ (t) bex (t). Once we define a
coupling and thus definedsecond class particles,{x (t)}t∈R≥0 will be process that gives the labels for the
second class particles.
So we have an ASEP{ξ (t)}t∈R≥0 with some label process sitting on top where thedparticles of interest
can swap only when they are neighbouring another particle. For example see Figure 1 below (the red
particles inξ (t) are those which correspond to the process{x (t)}t∈R≥0). In this example the particle
jump at sites 2 and 3 is allowed but not the jump at sites 6 and 7 inγ (t).
0 1 2 3 4 5 6 7 8 9 10
γ(t) and sox (t) = (0,1,3,5,6)
−10−9−8−7−6−5−4−3−2−1 0 1 2 3 4 5 6 7 8 9 10
210 3 8 9 104 5 6 7 ξ(t)
X
q
q
Figure 1.An example of the pair (ξ (t),x (t)) whend= 5. The red arrows correspond
to a possible second class particle label jump.
We will be interested in where the second class particles are at timet. As discussed the red particles
in the above figure for example will eventually be the second class particles. We denote the positions of
the particles inξ (t) corresponding to the label processx (t) by,X (t) = (X1(t),...,X d(t)), i.e.X j(t) is the
position of the particle with labelx j(t) inξ (t). So for eachj∈{1,...,d},
Xj(t) =iifξ i(t) = 1 and
i−1X
k=0
ξk(t) =x j(t).
It is clear to see by construction that at any timet≥0 we have thatX 1(t)<X 2(t)<...<X d(t).
3.1.3.Basic Coupling of Two ASEPs.
We now construct another process{η (t)}t∈R≥0, by taking the state of the ASEP at timet,ξ (t), and
removing the particles which correspond to the label processx (t). That is, at any timet≥0,
η(t)·· =ξ (t)−
dX
j=1
δXj(t).
For example see Figure 2 below.
20 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
Supposeξ (t) andx (t) are as follows,
0 1 2 3 4 5 6 7 8 9 10
γ(t) and sox (t) = (0,1,3,5,6)
−10−9−8−7−6−5−4−3−2−1 0 1 2 3 4 5 6 7 8 9 10
210 3 8 9 104 5 6 7 ξ(t)
thenη (t) is,
−10−9−8−7−6−5−4−3−2−1 0 1 2 3 4 5 6 7 8 9 10
η(t)
Figure 2.An example of constructingη (t) from the pair (ξ (t),x (t)) (whend= 5).
Lemma 3.1.The process{η (t)}t∈R≥0 is an ASEP and the pair{η (t),ξ (t)}t∈R≥0 is a basic coupling of two
asymmetric simple exclusion processes which only differ atdmany sites at any time (i.e. the processes
evolve together with the same Poison clocks describing the particle jumps).
Proof.First we confirm that{η (t)}t∈R≥0 is an asymmetric simple exclusion process. Sinceξ (t) takes values
in the state space Ω ={z ∈{0,1} Z :N
←
p (η),N
→
h (η)<∞}and by definitionη (t) =ξ (t)− Pd
j=1δXj(t), it
is clear that the process{η (t)}t∈R≥0 also has state space Ω. Now we will show that the process{η(t)}t∈R≥0
evolves according to ASEP dynamics; that is each particle jumps left with rateqand right with rate 1
unless the jump is blocked. Let us consider the following possible cases for particle jumps in{ξ (t)}t∈R≥0:
•A particle associated to the label process (red particles in Figure 2) makes a particle jump.
When this happens the particles inξ (t) that are not associated with the label processx (t) are
not affected and so there is no change toη (t).
•A particle not associated to the label process makes a particle jump. When this jump happens
inξ (t) it will happen inη (t) with the same jump rate (qto the left and 1 to the right).
•Lastly, the label process may evolve resulting in the swapping of neighbouring particles inξ (t)
(one associated with the label process and one that is not).
–Suppose a particle at sitei≥0 inγ (t) jumps right (meaning particleiandi+ 1 are
neighbours inξ (t) say at sitesjandj+ 1). Then inξ (t) this results in particleino longer
being associated with the label process and particlei+ 1 becomes associated with the label
process. That is inη (t) the particle at sitej+ 1 jumps to the left with rate equal to a right
jump in{γ (t)}t∈R≥0 so with rateq.
–Similarly suppose that the particle at sitei >0 inγ (t) jumps left (meaning particlei−1
andiare neighbours inξ (t) say at sitesjandj+ 1). Then inξ (t) this results in particlei
no longer being associated with the label process and particlei−1 becomes associated with
the label process. That is inη (t) the particle at sitejjumps to the right with rate equal to
a left jump in{γ (t)}t∈R≥0 so with rate 1.
Thus{η (t)}t∈R≥0 evolves according to particle jumps at rates,
p(ηi(t),ηi+1(t)) =I{ξ i(t)̸= 0}I{ξ i+1(t)̸= 1}
+I{γ iP
j=−∞
ξ(t)
(t)̸= 0}I{γ iP
j=−∞
ξ(t)−1
(t)̸= 1}I{ξ i(t) = 1}I{ξi+1(t) = 1}
and,
q(ηi(t),ηi+1(t)) =q

I{ξi+1(t)̸= 0}I{ξ i(t)̸= 1}
+I{γ i−1P
j=−∞
ξ(t)
(t)̸= 0}I{γ i−1P
j=−∞
ξ(t)+1
(t)̸= 1}I{ξ i(t) = 1}I{ξi+1(t) = 1}

SECOND CLASS PARTICLE BEHAVIOUR IN BLOCKING ASEP 21
or equivalently written only in terms ofη (t),
p(ηi(t),ηi+1(t)) =I{η i(t)̸= 0}I{η i+1(t)̸= 1}andq(η i(t),ηi+1(t)) =qI{η i+1(t)̸= 0}I{η i(t)̸= 1}.
By construction it is clear that the two processes{η(t)}t∈R≥0 and{ξ (t)}t∈R≥0 evolve together according
to ASEP dynamics and thus the pair gives a basic coupling.□
This coupling defines the asymmetric exclusion process withdsecond class particles. Here,x (t) is the
label process for the second class particles andX (t) gives the positions of the second class particles at
timet.
