---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-044-d2-random-walks
section_title: "D.2 Random walks"
section_number: null
pages: 65-66
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
The network random walk (Yj)j>0 on Gr with initial statex0 is deﬁned byY0 =x0 and jumps
∀x,y∈ Vr, P x,y = Px0[Yj+1 =y|Yj =x] =



ρm(xy)
ρm(x) if y∼x,
0 otherwise ,
where
ρm(x) =
∑
y∈Vr:y∼x
ρm(xy) =



∑
y∈V:y∼x
ρ(xy) +m2(x) if x⁄= r,
∑
y∈V
m2(y) if x = r. (73)
The Markov matrix P = (Px,y) is related to the Laplacian ∆ r as follows: if Ar denotes the
diagonal matrix whose entries are the diagonal entries of the Laplacian ∆ r, then
P =I + (Ar)−1∆r. (74)
This random walk is positive recurrent. The potential Vr(x,y ) of this random walk is deﬁned
as the diﬀerence in expectation of the number of visits at y starting from x and from y:
Vr(x,y ) = Ex
[∞∑
j=0
I{Yj=y}
]
− Ey
[∞∑
j=0
I{Yj=y}
]
.
Although both sums separately are inﬁnite, the diﬀerence makes sense and is ﬁnite, as can be
seen by computingVr(x,y ) with a coupling of the random walks starting from x andy, where
they evolve independently until they meet (in ﬁnite time a.s.), and stay together afterward.
Because (Yj) is (positive) recurrent, the time τr for (Yj) to hit r is ﬁnite a.s. We can deﬁne
the killed random walk ( Xj) = (Yj∧(τr−1)), absorbed at the root r. The process ( Xj) visits
only a ﬁnite number of vertices of G before being absorbed: every vertex is thus transient.
If x and y are two vertices of G, then we can deﬁne the potential of ( Xj), Vm(x,y ), as the
expected number of visits at y of (Xj) starting from x, before it gets absorbed. Vm and Vr
are linked by the formula below, which directly follows from the strong Markov property:
∀ x,y∈ G, V m(x,y ) =Vr(x,y )−Vr(r,y ). (75)
As a matrix, Vm is equal to (I−Qm)−1 whereQm is the substochastic transition matrix for
the killed process (Xj). Given that Qm =I− (Am)−1· ∆m, where Am is the diagonal matrix
extracted from ∆m, Vm is related to the Green function by the following formula:
Vm(x,y ) = 1
Amx,x
(∆m)−1
x,y = Gm(x,y )
ρm(x) . (76)
Another quantity related to the potential is the transfer impedance matrix H, whose rows
and columns are indexed by oriented edges of the graph. If e = (x,y ) and e′ = (x′,y′) are
65
two directed edges of Gr, the coeﬃcient H(e,e′) is the expected number of times that this
random walk (Yj), started at x and stopped the ﬁrst time it hits x, crosses the edge (x′,y′)
minus the expected number of times that it crosses the edge ( y′,x′):
H(e,e′) = [Vr(x,x′)−Vr(y,x′)]Px′,y′− [Vr(x,y′)−Vr(y,y′)]Py′,x′.
The quantity H(e,e′)/ρ(e′) is symmetric in e and e′, and is changed to its opposite if the
orientation of one edge is reversed.
Whene ande′ are in fact edges of G, by (75) and the deﬁnition of the transition probabilities
for the processes ( Yj) and (Xj), Vr(x,x′)−Vr(y,x′) = Vm(x,x′)−Vm(y,x′) and Px′,y′ =
Qx′,y′ =ρ(x′y′)/ρm(x) (and similarly when exchanging the roles of x′ and y′). Therefore,
H(e,e′) = [Vm(x,x′)−Vm(y,x′)]Qx′,y′− [Vm(x,y′)−Vm(y,y′)]Qy′,x′
=ρ(x′y′)[Gm(x,x′)−Gm(y,x′)−Gm(x,y′)−Gm(y,y′)]. (77)
If one of the vertices of e or e′ is r, then the same formula holds if we replace Gm by ~Gm,
i.e., if we put to 0 all the terms involving the root r.
