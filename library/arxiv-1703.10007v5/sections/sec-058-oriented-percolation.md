---
doc_id: arxiv-1703.10007v5
doc_title: "A Course in Interacting Particle Systems"
section_id: sec-058-oriented-percolation
section_title: "Oriented percolation"
section_number: null
pages: 164-166
source_pdf: arxiv-1703.10007v5.pdf
source_sha256: c2548d17b24c9c5f
toc_source: outline
doc_brief: "A Course in Interacting Particle Systems — 64 sections: Front matter; Preface; Introduction"
---
7.2 Oriented percolation
In order to prepare for the proof that the critical infection rate of the contact process is finite,
in the present section, we will studyoriented(ordirected)bond percolationonZ 𝑑. For
𝑖,𝑗∈Z 𝑑, we write𝑖≤𝑗if𝑖=(𝑖 1,...,𝑖 𝑑)and𝑗=(𝑗 1,...,𝑗 𝑑)satisfy𝑖 𝑘 ≤𝑗 𝑘 for all
𝑘=1,...,𝑑. Let
A:=

(𝑖,𝑗):𝑖,𝑗∈Z 𝑑, 𝑖≤𝑗,|𝑖−𝑗|=1
	
.(7.1)
We viewZ 𝑑 as an infinite directed graph, where elements(𝑖,𝑗)∈Arepresent arrows (or
directed bonds) between neighboring sites. Note that all arrows point “upwards” in the sense
of the natural order onZ 𝑑. See Figure 7.1.
Figure 7.1Z 2 as an oriented graph.
Now fix somepercolation parameter𝑝∈[0,1]and let(𝜔 (𝑖,𝑗))(𝑖,𝑗)∈A be a collection of
i.i.d. Bernoulli random variables withP[𝜔 (𝑖,𝑗) =1]=𝑝. We say that there is anopen path
from a site𝑖∈Z 𝑑 to𝑗∈Z 𝑑 if there exist𝑛≥0 and a function𝛾:{0,...,𝑛}→Z 𝑑 such that
𝛾(0)=𝑖,𝛾(𝑛)=𝑗, and
(𝛾(𝑘−1),𝛾(𝑘))∈Aand𝜔 (𝛾(𝑘−1),𝛾(𝑘)) =1(𝑘=1,...,𝑛).
We denote the presence of an open path by{. Note that open paths must walk upwards in
the sense of the order onZ 𝑑. We write 0{∞to indicate the existence of an infinite open
path starting at the origin 0∈Z 𝑑. See Figure 7.2.
∞
Figure 7.2An infinite path in oriented percolation.
7.2 Oriented percolation155
Exercise 7.1Show that the number of vertices that can be reached by an open path from
the origin is infinite if and only if there starts an infinite open path in the origin.
Theorem 7.2(Critical percolation parameter)For oriented percolation in dimensions
𝑑≥2, there exists a critical parameter𝑝 c=𝑝 c(𝑑)such thatP[0{∞]=0for𝑝 < 𝑝 c and
P[0{∞]>0for𝑝 > 𝑝 c. One has
1
𝑑≤𝑝 c(𝑑)≤ 8
9.
ProofSet
𝑝c :=inf

𝑝∈[0,1]:P[0{∞]>0
	
.
A simple monotone coupling argument shows thatP[0{∞]=0 for𝑝 < 𝑝 c andP[0{
∞]>0 for𝑝 > 𝑝 c.
To prove that 0< 𝑝 c, let𝑁 𝑛 denote the number of open paths of length𝑛starting in 0.
Since there are𝑑 𝑛 different upward paths of length𝑛starting at the origin, and each path has
probability𝑝 𝑛 to be open, we see that
P[𝑁𝑛≠0]≤E[𝑁 𝑛]=𝑑 𝑛𝑝𝑛.
Since the events{𝑁 𝑛 ≠0}decrease as𝑛→∞to the event{0{∞}, taking the limit, we
see thatP[0{∞]=0 for all𝑝 <1/𝑑, and therefore 1/𝑑≤𝑝 c(𝑑).
To prove that𝑝 c(𝑑)≤8/9 for𝑑≥2 it suffices to consider the case𝑑=2, for we may view
Z2 as a subset ofZ𝑑(𝑑≥3)and then, if there is an open path that stays inZ 2, then certainly
there is an open path inZ 𝑑. (Note, by the way, that in𝑑=1 one hasP[0{∞]=0 for all
𝑝 <1 and hence𝑝 c(1)=1.)
We will use a Peierls argument, named after R. Peierls who used a similar argument in
1936 for the Ising model [Pei36]. In Figure 7.3, we have drawn a piece ofZ2 with a random
collection of open arrows. Sites𝑖∈Z 2 such that 0{𝑖are drawn green. These sites are
calledwet. Consider thedual lattice
ˆZ2 :={(𝑛+ 1
2,𝑚+ 1
2):(𝑛,𝑚)∈Z 2}.
If there are only finitely many wet sites, then the set of all non-wet sites inN 2 contains
one infinite connected component. (Here “connected” is to be interpreted in terms of the
undirected graphN 2 with nearest-neighbor edges.) Let𝛾be the boundary of this infinite
component. Then𝛾is a nearest-neighbor path in ˆZ2, starting in some point(𝑘+ 1
2,− 1
2)and
ending in some point(− 1
2,𝑚+ 1
2)with𝑘,𝑚≥0, such that all sites immediately to the left of
𝛾are wet, and no open arrows starting at these sites cross𝛾. In Figure 7.3, we have indicated
𝛾with red arrows.
From these considerations, we see that the following statement is true: one has 0̸{∞
if and only if there exists a path in ˆZ2, starting in some point(𝑘+ 1
2,− 1
2)(𝑘≥0), ending
in some point(− 1
2,𝑚+ 1
2)(𝑚≥0), and passing to the northeast of the origin, such that all
arrows of𝛾in the north and west directions (solid red arrows in the figure) are not crossed
by an open arrow. Let𝑀 𝑛 be the number of paths of length𝑛with these properties. Since
there are𝑛−1 dual sites from where such a path of length𝑛can start, and since in each
step, there are three directions where it can go, there are less than𝑛3𝑛 paths of length𝑛with
156Oriented percolation
Figure 7.3Peierls argument for oriented percolation. The green cluster of points
reachable from the origin is surrounded by a red contour. Thenorthandweststeps
of this contour cannot cross open arrows.
these properties. Since each path must make at least half of its steps in the north and west
directions, the expected number of these paths satisfies
E
 ∞∑︁
𝑛=2
𝑀𝑛

≤
∞∑︁
𝑛=2
𝑛3𝑛(1−𝑝) 𝑛/2<∞ (𝑝 > 8
9)
and therefore
P[0̸{∞]≤P
 ∞∑︁
𝑛=2
𝑀𝑛≥1

≤E
 ∞∑︁
𝑛=2
𝑀𝑛

<∞.
This does not quite prove what we want yet, since we need the right-hand side of this equation
to be less than one. To fix this, we use a trick. (This part of the argument comes from [Dur88,
Section 5a].) Set𝐷 𝑚 :={0,...,𝑚} 2 and let us say that a set𝑖is “wet” if𝑗{𝑖for some
𝑗∈𝐷 𝑚. If𝐷 𝑚̸{∞, then the set of wet sites must be finite, and, just as before, there must
be a dual path surrounding this set of wet sites. Then, by the same arguments as before
P[𝐷𝑚̸{∞]≤P
 ∞∑︁
𝑛=2𝑚
𝑀𝑛≥1

≤E
 ∞∑︁
𝑛=2𝑚
𝑀𝑛

≤
∞∑︁
𝑛=2𝑚
𝑛3𝑛(1−𝑝) 𝑛/2,
where now the sum starts at 2𝑚since the dual paths must surround𝐷𝑚 and hence have length
2𝑚at least. If𝑝 > 8
9, then the sum is finite so it can be made arbitrarily small by choosing𝑚
sufficiently large. It follows thatP[𝐷 𝑚 {∞]>0 for some𝑚, henceP[𝑖{∞]>0 for at
least one𝑖∈𝐷 𝑚, and therefore, by translation invariance, alsoP[0{∞]>0.
