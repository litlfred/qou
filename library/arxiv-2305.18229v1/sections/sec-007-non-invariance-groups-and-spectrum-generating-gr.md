---
doc_id: arxiv-2305.18229v1
doc_title: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts"
section_id: sec-007-non-invariance-groups-and-spectrum-generating-gr
section_title: "Non-Invariance Groups and Spectrum Generating Group"
section_number: null
pages: 11-13
source_pdf: 2305.18229v1.pdf
source_sha256: 5436037262882357
toc_source: outline
doc_brief: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts — Understanding the hydrogen atom"
---
As we have discussed, the symmetry algebra contains conserved generators Si that transform one
energy eigenstate into a linear combination of eigenstates all with the same energy. To illustrate with
hydrogen atom eigenstates:
Si|nlm⟩ = Snl′m′
nlm |nl′m′⟩ (12)
where|nlm⟩ refers to a state with energy En, angular momentum l(l + 1) and lz = m.
A non-invariance algebra contains generators Di that can be used to transform one energy
eigenstate|nlm⟩ into a linear combination of other eigenstates, with the same or a different energy,
different angular momentum l and different azimuthal angular momentum m:
D|nlm⟩ = Dn′l′m′
nlm |n′l′m′⟩. (13)
Since the set of energy eigenstates is complete, the action of the most general operator would be
identical to that shown to Eq 13. Therefore this requirement alone is not sufficient to select the
generators needed.
Symmetry 2023, 00, 0 12 of 68
The goal is to expand the degeneracy group with its generators Si into a larger group, so that
some or all of the eigenstates form a representation of the larger group with the degeneracy group as a
subgroup. Thus we need to add generators Gi such that the combined set of generators
{Si, Gj; for all i, j}≡{ Dk; for all k}
forms an algebra that closes
[Di, Dj] = iϵijk Dk. (14)
This is the Lie algebra for the expanded group. To illustrate with a specific example, consider the
O(4) degeneracy group with 6 generators. One can expand the group to O(5) or O(4,1) which has ten
generators by adding a 4-vector of generators. One component might be a scalar and the other 3 a
three-vector. The question then is can some or all of the energy eigenstates provide a representation
of O(5)? If so, then this would be considered a non-invariance group. The group might be expanded
further in order to obtain generators of a certain type or to include all states in the representation. For
the H atom the generators Di can transform between different energy eigenvalues meaning between
eigenfunctions with different principal quantum numbers.
Another way to view the expansion of the Lie algebra of the symmetry group is to consider
additional generators Di that are constants in time[105] but do not commute with the Hamiltonian so
dDi
dt = 0 = i
¯h [H, D ˙i] + ∂Di
∂t .
If we make the additional assumption that the time dependence of the generators is harmonic
∂2Di(t)
∂t2 = ωinDn(t).
then generators Di, and the first and second partial derivatives with respect to time could close under
commutation, forming an algebra. This approach does not tell us what generators to add, but as we
demonstrate in Section 7.5 it does reflect the behavior of the generators that have been added to form
the spectrum generating group in the case of the hydrogen atom.
We may look for the largest set of generators Di which can transform the set of solutions into
itself in an irreducible fashion (meaning no more generators than necessary). These generators form
the Lie algebra for the non-invariance or spectrum generating algebra[32][95]. If the generators for the
spectrum generating algebra can be exponentiated, then we have a group of transformations for the
spectrum generating group. The corresponding wave functions form the basis for a single irreducible
representation of this group. This group generates transformations among all the solutions for all
energy eigenvalues and is called the Spectrum Generating Group [96]. For the H atom, SO(4,1) is a
spectrum generating group or non-invariance group, which can be reduced to contain one separate
SO(4) subgroup for each value of n.
To get a representation of SO(4,1) we need an infinite number of states, which we have for the H
atom. This group has been expanded by adding a five vector to form SO(4,2) because the additional
generators can be used to express the Hamiltonian and the dipole transition operator. The group
SO(p,q) is the group of orthogonal transformations that preserve the quantity X = x2
1 + x2
2 + ... +
x2
p− ...− x2
p+q, which may be viewed as the norm or a p+q-dimensional vector in a space that has a
metric with p plus signs and q minus signs. The letters SO stand for special orthogonal, meaning the
orthogonal transformations have determinant equal to +1.
In terms of group theory there is a significant difference between a group like SO(4) and SO(4,1).
SO(4) and SO(3) are both compact groups, while SO(4,1) and SO(4,2) are non-compact groups. A
continuous group G is compact if each function f(g), continuous for all elements g of the group G, is
bounded. The rotation group in three dimensions O(3), which conserves the quantityr2 = x2
1 + x2
2 + x2
3
is an example of a compact group.
Symmetry 2023, 00, 0 13 of 68
For a non-compact group consider the Lorentz group O(3,1) of transformations to a coordinate
system moving with a velocity v. The transformations preserve the quantity r2− c2t2. The matrix
elements of the Lorentz transformations are proportional to 1/
p
1− β2, where β = v/c, and are
not bounded as β→ 1. Therefore r and ct may increase without bound while the difference of the
squares remains constant. Unitary representations of non-compact groups are infinite dimensional,
for example the representation of the non-invariance group SO(4,1) has an infinite number of states.
Unitary representations of compact groups can be finite dimensional, for example our representation
of SO(4) for an energy level En has dimension n2.
In the nineteen sixties and later, the spectrum generating group was of special interest in particle
physics, because it was believed it could provide guidance where the precise particle dynamics were
not known. The hydrogen atom provided a physical system as a model. Because the application was in
particle physics, there was less interest in exploring representations in terms of the dynamical variables
for position and momentum.
The expansion of the group from SO(4,1) to SO(4,2) was motivated by the fact that the additional
generators could be used to write Schrodinger’s equation entirely in terms of the generators, and
to express the dipole transition operator. This allowed algebraic techniques and group theoretical
methods to be used to obtain solutions, calculate matrix elements, and other quantities[33][38].
