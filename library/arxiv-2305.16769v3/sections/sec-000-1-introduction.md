---
doc_id: arxiv-2305.16769v3
doc_title: "Second Class Particle Behaviour in Blocking ASEP"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-2
source_pdf: arxiv-2305.16769v3.pdf
source_sha256: e835e1f04cdca4f7
toc_source: outline
doc_brief: "Second Class Particle Behaviour in Blocking ASEP — We consider any fixedd∈Z >0 number of second class particles in the asymmetric simple exclusion process (ASEP), constructed via a basic coupling of"
---
The Asymmetric Simple Exclusion Process (ASEP) is a classic nearest-neighbour interacting particle
system onZ, introduced in 1970 by Spitzer [28]. In 1976, Liggett [26] showed that ASEP has reversible
stationary measures known as blocking measures. Blocking measures concentrate on a countable set of
states where informally speaking an ASEP state can be split into blocks, an infinite block of empty sites
to the left, an infinite block of full sites to the right and some block in the middle of empty and full sites.
The infinite block of full sites to the right means that any given particle can only drift so far to the right,
i.e. it’s motion is blocked, hence the name blocking measure. The simplest form of blocking measures are
of product structure, however these are not ergodic as they possess a conserved quantity. Conditioning
on this quantity gives rise to ergodic blocking measures.
These measures were further investigated for a family of interacting particle systems by Bal´ azs and
Bowen in [7]; here we return to ASEP only and extend the work of [7] by considering the distribution of
second class particles. Whilst second class particles have been well studied under non-reversible scenarios,
the blocking case has been investigated much less.
Second class particles are natural coupling objects that arise from attractive interacting particle sys-
tems, like ASEP. The coupled particle systems are referred to as a multi-species particle system. Station-
ary measures of such systems have drawn lots of interest, for examples in the translation invariant case
see Angel [6], Ferrari and Martin [19] and also, in terms of last passage percolation, Fan and Sepp¨ al¨ ainen
[17]. In [11], Belitsky and Sch¨ utz constructed stationary measures for then-species priority ASEP on a
finite integer lattice, they also studied the hydrodynamic limit for this process.
Informally, a two-species ASEP can be described in the following way. Both species of particles attempt
to evolve as the single species ASEP would, i.e. obeying the exclusion rule within their own species. The
two species can interact as follows, a first class particle may jump into the space of a second and hence
swap position with the second class particle. However if a second class particle attempts to jump into
the space of a first class particle the jump is blocked.
In this paper we give explicit formulas for the distribution of a fixed number of second class particles
under both the product and ergodic blocking measures for ASEP. Along the way we identify the distri-
bution for the number of first class particles in finite and semi-infinite intervals in both the product and
ergodic blocking scenarios. The well known particle-hole symmetry of ASEP takes an interesting form in
this context which we also formulate.
A. Bufetov and K. Chen, [12], about the same time as our manuscript, achieved distributional results
on second and higher class particles via arguments involving the Mallows measure. Instead, our second
class particle arguments rely on an interpretation of the two species ASEP as a single species ASEP with
a second ASEP on the particle labels using the first as a dynamic background. It turns out that both
these ASEPs are in their stationary blocking distributions, which allows us to perform calculations. Both
for the distribution of the number of particles and positions of second class particles, we use probabilistic
arguments that lead to various recursions. Finding the solutions of these gives rise to our proofs.
Blocking measures have a special algebraic structure which allowed Bal´ azs and Bowen [7] to derive
a probabilistic proof of the Jacobi triple product identity. In that paper the authors considered ASEP
1
arXiv:2305.16769v3  [math.PR]  27 Feb 2026
2 DANIEL ADAMS, M ´ARTON BAL´AZS, AND JESSICA JAY
and its equivalent description in terms of the Asymmetric Zero-Range Process. Comparing the blocking
measures for each process led to their result. In 2022, this method was generalised by Bal´ azs, Fretwell and
Jay [8], where new identities of combinatorial significance were proved by considering blocking measures
of more general particle systems. Other combinatorial identities were found by Jay and Lees [25], by
considering a family of inhomogeneous Ising chains and equivalent family of nearest neighbour particle
systems.
As a byproduct of our methods we give purely probabilistic proofs to further well-known and non-
trivial combinatorial identities. The ones we cover are the Durfee rectangles identity, Euler’s identity,
theq-Binomial Theorem and an identity relating to Dyson’s crank, each fundamental to the theory of
integer partitions. Probabilistic methods are certainly not the common way of proving such identities,
which gives a unique perspective to this paper.
