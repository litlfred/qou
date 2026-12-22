---
doc_id: arxiv-2305.18229v1
doc_title: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts"
section_id: sec-039-motivation-for-introducing-the-spectrum-generati
section_title: "Motivation for Introducing the Spectrum Generating Group Group SO(4,1)"
section_number: null
pages: 44-46
source_pdf: 2305.18229v1.pdf
source_sha256: 5436037262882357
toc_source: outline
doc_brief: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts — Understanding the hydrogen atom"
---
We have examined the group structure for the degenerate eigenstates of (Zα)−1 for the
Schrodinger hydrogenlike atom: the n2 degenerate states form an irreducible representation of SO(4).
The next question we might ask is: Do all or some of the states with different principal quantum
numbers form an irreducible representation of some larger group which is reducible into SO(4)
subgroups? If such a group exists then it clearly is not an invariance group of the kernel K (Eq. 106). If
we want our noninvariance group to include just some of the states then it will be a compact group,
Symmetry 2023, 00, 0 45 of 68
since unitary representations of compact groups can be finite dimensional. If we want to include all
states then it will be a noncompact group since there are an infinite number of eigenstates of (Zα)−1
and all unitary representations of noncompact groups are infinite dimensional [9].
We can find a compact noninvariance group for the first N levels of the coupling constant ,
n = 1, 2, ...N. The dimensionality of our representation is
N
∑
n=1
n2 = N(N + 1)(2N + 1)
6 . (182)
Mathematical analysis of the group SO(5) shows that this is the dimensionality of the irreducible
symmetrical tensor representation of SO(5) given by the tensor with 5 upper indices Tabc... where
a, b, .. = 1, 2, 3, 4 or 5 [11]. Reducing this representation of SO(5) into its SO(4) components gives
( symm· tensor N)SO(5) =(0, 0)⊕
 1
2, 1
2

⊕ . . . ⊕
 N− 1
2 , N− 1
2

=( symm· tensor n = 1)SO(4)⊕
( symm· tensor n = 2)SO(4)⊕
. . .⊕ ( symm· tensor n = N)SO(4)
(183)
which is precisely the structure of the first N levels of a hydrogenlike atom. If we want to include
all levels then we guess that the appropriate noncompact group is SO(4,1), whose maximal compact
subgroup is SO(4). Thus we conjecture that all states form a representation of SO(4,1).
Consider the Lie algebra of O(4,1) and the general structure of its generators in terms of the
canonical variables. The algebra of O(n) has n(n−1)
2 generators so to extend the algebra of O(n) to
O(n+1) takes n generators, which can be taken as the components of a n-vector. To extend the Lie
algebra from O(4) to O(5) or O(4,1) we can choose the additional generators Ga to be components of a
four-vector G under O(4):
[Sab, Gc] = i(Gbδac− Gaδbc) a, b, c = 1, 2, 3, 4. (184)
If we apply Jacobi’s identity to Sab, Ga, and Gb and use Eq. 184 we find
[Sab, [Ga, Gb]] = 0. (185)
We require that the Lie algebra closes, so[Ga, Gb] must be a linear combination of the generators, clearly
proportional to Sab and we choose the normalization such that
[Ga, Gb] =−iSab. (186)
If we define
G4 = S40 = S; Gi = Si0 = Bi (187)
and recall Eq. 79
Li = eijk Sjk Ai = Si4
then the additional commutation relations that realize SO(4,1) may be written in terms of L, A, B, and
S: 
Li, Bj

= iϵijk Bk [Li , S] = 0

S , Aj

= iBj

S , Bj

= iA j

Aj, Bk

= iδjkS

Bi, Bj

=−iϵijk Lk.
(188)
Symmetry 2023, 00, 0 46 of 68
The top two commutators show that B transforms as a three-vector under O(3) rotations and that S is a
scalar under rotations. Alternatively we can write the commutation relations in terms of the generators
SAB , A, B = 0, 1, 2, 3, 4 :
[SAB, SCD ] = i (gACSBD + gBDSAC− gADSBC− gBCSAD ) (189)
where g00 =−1, gaa = 1.
The commutators above follow directly from the mathematical theory of SO(4,1), but the theory
does not tell us what these generators represent, just their commutation properties. We now investigate
the general features of the representations of SO(4,1) provided by the hydrogenlike atom and how to
represent the generators in terms of the canonical variables.
