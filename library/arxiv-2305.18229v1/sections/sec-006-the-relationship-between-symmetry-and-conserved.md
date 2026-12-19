---
doc_id: arxiv-2305.18229v1
doc_title: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts"
section_id: sec-006-the-relationship-between-symmetry-and-conserved
section_title: "The Relationship between Symmetry and Conserved Quantities"
section_number: null
pages: 10-11
source_pdf: 2305.18229v1.pdf
source_sha256: 5436037262882357
toc_source: outline
doc_brief: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts — Understanding the hydrogen atom"
---
The nature of the relationship between symmetry, degeneracy, and conserved operators is implicit
in the equation
[H, S] = 0 (1)
where H is the Hamiltonian of our system, S is a Hermitian operator, and the brackets signify a
commutator if we are discussing a quantum mechanical system, or i times a Poisson bracket if we are
discussing a classical system. If S is viewed as the generator of a transformation on H, then Eq. 1 says
the transformation leaves H unchanged. We therefore say S is a symmetry operator of H and leaves
the energy invariant. The fact that a non- trivial S exists means that there is a degeneracy. To show this,
consider the action of the commutator on an energy eigenstate|E⟩:
[H, S]|E⟩ = 0 (2)
or
H(S|E⟩) = E(S|E⟩). (3)
If S is nontrivial then S|E⟩ is a different state from|E⟩ but has the same energy eigenvalue. If we label
all such degenerate states by
|E, m⟩, m = 1, ..., N (4)
then clearly S|E, m⟩ is a linear combination of degenerate states:
S|E, m⟩ = Sms|E, s⟩. (5)
Sms is a matrix representation of S in the subspace of degenerate states. In a classical Kepler system
S generates an orbit deformation that leaves H invariant. The existence of a nontrivial S therefore
implies degeneracy in which multiple states have the same energy eigenvalue. We can show that the
complete set of symmetry operators for H forms a Lie algebra by applying Jacobi’s identity to our set
of Hermitian operators Si :
[H, Si] = 0, i = 1, . . . , L. (6)
[Sj, [H, Si]] + [Si, [Sj, H]] + [H, [Si, Sj]] = 0 (7)
so
[H, [Si, Sj]] = 0. (8)
Symmetry 2023, 00, 0 11 of 68
The commutator of Si and Sj is therefore a symmetry operator of H. Either the commutator is a
linear combination of all the symmetry operators Si, i = 1, ..., L:
[Si, Sj] = Ck
ijSk (9)
or the commutator defines a new symmetry operator which we label SL+1. We repeat this procedure
until the Lie algebra closes as in Eq. 9.
By exponentiation we assume we can locally associate a group of unitary transformations
eiSiai
(10)
for real ai with our Lie algebra and so conclude that a group of transformations exists under which
the Hamiltonian is invariant[89]. We call this the symmetry or degeneracy group of H. Our energy
eigenstates states form a realization of this group.
It is possible to form scalar operators, called Casimir operators, from the generators of the group
that commute with all the generators of the group, and therefore have numerical values. The values
of the Casimir operators characterize the particular representation of the group. For example, for the
rotation group in three dimensions, the generators are L = ( L1, L2, L3) and the quantity L2 = L(L + 1)
commutes with all the generators. L can have any positive integer value for a particular representation.
The Casimir operator for O(3) is L2. The number of Casimir operators that characterize a group is
called the rank of the group. O(3) is rank 1 and SO(4,2) is rank 3.
Now let us consider Eq. 1 in a different way. If we view H as the generator of translations in time,
then we recall that the total time derivative of an operator Si is
dSi
dt = i
¯h [H, S ˙i] + ∂Si
∂t (11)
where the commutator and the partial derivative give the implicit and explicit time dependence
respectively. Provided that the symmetry operators have no explicit time dependence ( ∂Si
dt = 0), then
Eq. 11 implies that Eq. 1 means that the symmetry operators S are conserved in time and dSi
dt = 0.
Conversely we can say that conserved Hermitian operators with no explicit time dependence are
symmetry operators of H. This very important relationship between conserved Hermitian operators
and symmetry was first discovered by German mathematician Emmy Nother in 1917, and is called
Nother’s Theorem [8] [90][91][92][93][94].
