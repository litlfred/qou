---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-085-122-h-0nsd-deformations-and-brst-invariant-count
section_title: "H 0,n(s|d): Deformations and BRST-invariant counterterms"
section_number: 12.2
pages: 118-120
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
erms
We now turn to the local BRST cohomology at ghost number zero. This case covers
deformations of the action and controls therefore the stabi lity of the theory. We ﬁrst
make the results of theorem 11.1 more explicit for the partic ular value 0 of the ghost
number; we then discuss the implications.
The most general solution of the consistency condition with ghost number 0 and
form-degreen is
ω0,n ∼I n +B0,n +V 0,n +W 0,n
where:
1. I n ∈ I , i.e., I n is a strictly gauge invariant n-form,
Case I: I n =dnxI inv(x, [F,ψ ]D)
Case II: I n =dnxI inv([F,ψ ]D).
(we recall that in case I, one computes the cohomology in the a lgebra of forms
having a possible explicit x-dependence; while the forms in case II have no
explicit x-dependence and are Lorentz-invariant)
2. B0,n is a linear combination of the independent Chern-Simons n-forms, see Eq.
(10.40). Solutions B0,n can thus only exist in odd spacetime dimensions.
3. V 0,n are linear combinations of the solutions V∆ α (11.21) related to global sym-
metries. In order that V∆ α has ghost number 0, the Θ α which appears in it
must have ghost number 1. There are such Θ α only when the gauge group has
abelian factors, in which case the Θ α are the abelian ghosts. In the absence of
abelian factors, there are thus no V∆ α at ghost number zero. Using Eq. (12.1),
one gets explicitly
V 0,n =
∑
I:abelian
λ∆
I (K∆ C I +j∆ AI)
= dnx
∑
I:abelian
λ∆
I
[
A∗µ
J QJ
∆ µC I +ψ∗
iQi
∆ C I − (−)ǫ∆ jµ
∆ AI
µ
]
(12.3)
where the jµ
∆ are the nontrivial gauge invariant Noether currents, QJ
∆ µ andQi
∆
are the corresponding gauge covariant symmetries, and ǫ∆ is the parity of jµ
∆
(e.g.,ǫ∆ = 1 when jµ
∆ is the conserved current of a global supersymmetry). We
stress again that the sets of Q’s and j’s are diﬀerent in case I and case II, see
text after Eq. (11.19).
4. W 0,n are linear combinations of solutions WΓ (11.33) with ghost number 0; such
solutions exist only for peculiar choices of Lagrangians di scussed below - and
again only when there are abelian factors.
Nontriviality of the solutions. A solution I n +B0,n +V 0,n +W 0,n is only trivial
when B0,n, V 0,n and W 0,n all vanish and I n is weakly d-exact,
I n +B0,n +V 0,n +W 0,n ∼ 0 ⇔ B0,n =V 0,n =W 0,n = 0, In ≈dωn−1.
I n ≈dωn−1 is equivalent to I n ≈dI n−1 +P (F ) for some I n−1 ∈ I and some charac-
teristic class P (F ).
Semisimple gauge group. When the gauge group G is semisimple there are no
solutionsV 0,n orW 0,n at all because all these solutions require the presence of ab elian
gauge symmetries. Hence, when G is semisimple, all representatives of H 0,n(s|d) can
be taken to be strictly gauge invariant except for the Chern- Simons forms in odd
spacetime dimensions. In particular, the antiﬁelds can the n be removed from all
BRST-invariant counterterms and integrated composite ope rators by adding coho-
mologically trivial terms, and the gauge transformations a re stable, i.e., they cannot
be deformed in a continuous and nontrivial manner. This resu lt implies, in particular,
the structural stability of eﬀective Yang-Mills theories i n the sense of [117].
Comment. We add a comment on Chern-Simons forms which should also eluc idate
a bit the distinction between case I and case II. Chern-Simon s forms B0,n are Lorentz-
invariant inn-dimensional spacetime and occur thus among the solutions b oth in case
I and in case II. However, these are not the only solutions con structible out of Chern-
Simons forms. For instance, in 4 dimensions there is the solu tionω0,4 =B0,3dx0 where
B0,3 is a Chern-Simons 3-form. This solution is not Lorentz-inva riant and is thus
present only in case I but not in case II. Have we missed this so lution? The answer
is “no” because it is equivalent to the solution I 4 = x0P (F ) where P (F ) = dB0,3.
Namely we have B0,3dx0 =d(−x0B0,3) +x0dB0,3 and thus indeed B0,3dx0 ∼x0P (F ).
Note that in order to establish this equivalence it is essent ial that we work in the
space of local forms that may depend explicitly on the xµ.
The exceptional solutions W 0,n. The existence of a solutionW 0,n requires a rela-
tionkiNi =kAαPA(F )Θ α at ghost number 1, cf. Eq. (11.27). The Ni with ghost num-
ber number 1 are linear combinations of terms ( C IF J −C JF I)P (F ) where C I, C J ,
F I,F J are abelian and P (F ) is some characteristic class. The Θ α with ghost number
1 are the abelian ghosts, and the PA(F ) are characteristic classes which are trivial in
the equivariant characteristic cohomology H n
char(d, I). Hence, in order that a solution
W 0,n exists, a nonvanishing linear combination of terms ( C IF J −C JF I)P (F ) must
be equal to a linear combination of the PA(F )C I, where C I,C J ,F I, F J are abelian.
The gauge group must therefore contain at least two abelian f actors and, addition-
ally, there must be at least two diﬀerent PA(F ) containing abelian ﬁeld strengths.
This is really a very special situation not met in practice (t o our knowledge), which
must be included in the discussion because we allow here for g eneral Lagrangians.
We illustrate it with a simple example:
n = 4, L =
2∑
I=1
[
− 1
4F I
µνF µνI − 1
2 (∂µφI)∂µφI + 1
4φIǫµνρσF I
µνF 2
ρσ
]
where F I
µν = ∂µAI
ν − ∂νAI
µ are abelian ﬁeld strengths and φ1 and φ2 are real
scalar ﬁelds. In this case we have {PA(F )} = {F 1F 2,F 2F 2} with corresponding
{−I 3
A} = {⋆dφ1,⋆dφ 2} and {KA} = {⋆φ∗
1,⋆φ ∗
2}. Furthermore we have one NΓ with
ghost number 1 given by ǫJ IC IF JF 2 and corresponding b4
Γ given by (1/2)ǫIJAIAJF 2
(ǫIJ = −ǫJ I). (11.33) gives now the following solution:
W 0,4 =d4x
2∑
I,J =1
ǫIJ [ 1
4ǫµνρσAI
µAJ
νF 2
ρσ +AI
µ∂µφJ −φ∗
IC J ]. (12.4)
