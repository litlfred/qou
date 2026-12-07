**Proof.** The decuplet is the block of $V^{\otimes 3}$ on which every braid
generator acts by the same scalar $q$, so that the three strands can be
exchanged freely. Two descriptions of that block meet here: on the flavour side
it is the space of symmetric cubic polynomials in three variables, which is why
it has ten states arranged in a triangle; on the braid side it is the image of
the Hecke symmetriser. The proof computes the first description, shows that the
symmetriser projects onto the same block, and then checks that the quantum
dimensions of all three blocks add up to $[3]_q^3$, as they must if nothing is
lost. The proposition is conditional on $\dim V = 3$, and its identification of
the symmetric channel with the physical decuplet is a matching of dimensions
and weights; the proof establishes those, and no more.

*Dimension and weights.* The channel $\lambda = (3)$ of
[the Schur--Weyl decomposition](#prop:schur-weyl-eightfold) is
$\mathrm{Sym}^3 V$. A basis is the set of monomials $u^a d^b s^c$ with
$a + b + c = 3$, of which there are $\binom{3+2}{2} = 10$; on
$\mathrm{Sym}^3$ of a two-dimensional space there are $\binom{4}{3} = 4$.
Both counts, as dimensions of homogeneous polynomial spaces, are checked in
Lean in `QOU.EightfoldWay.SymmetricChannelDimension`. The weight of
$u^a d^b s^c$ in quark-count coordinates is $(a,b,c)$; these are the lattice
points of the triangle with corners $(3,0,0), (0,3,0), (0,0,3)$, and the
formulas $I_3 = \tfrac12(a - b)$, $Y = \tfrac13(a + b - 2c)$ give the table.
The ten weights are pairwise distinct, so each decuplet state is fixed by its
weight.

*Symmetriser.* The formulas $e_{(3)} = \sum_{\sigma \in S_3} T_\sigma$ and
$c = \sum_\sigma q^{\ell(\sigma)}$ hold in the normalisation
$(T_i - q)(T_i + 1) = 0$, that is $T_i^2 = (q-1)T_i + q$. There, for each $i$
and each $\tau$ with $\ell(s_i\tau) > \ell(\tau)$,
$T_i T_\tau = T_{s_i\tau}$ and $T_i T_{s_i\tau} = T_i^2 T_\tau = (q-1)T_{s_i\tau} + qT_\tau$,
so $T_i(T_\tau + T_{s_i\tau}) = q(T_\tau + T_{s_i\tau})$. Summing over the
three pairs $\{\tau, s_i\tau\}$ gives $T_i e_{(3)} = q\,e_{(3)}$, hence
$T_\sigma e_{(3)} = q^{\ell(\sigma)} e_{(3)}$ and
$e_{(3)}^2 = c\, e_{(3)}$ with $c = 1 + 2q + 2q^2 + q^3 = (1+q)(1+q+q^2)$,
which is $6$ at $q = 1$. In the balanced normalisation
$(T_i - q)(T_i + q^{-1}) = 0$ used elsewhere in the chapter, the same
computation with $T_i(T_\tau + qT_{s_i\tau}) = q(T_\tau + qT_{s_i\tau})$ shows that
the symmetriser is $\sum_\sigma q^{\ell(\sigma)} T_\sigma$, with constant
$\sum_\sigma q^{2\ell(\sigma)} = (1+q^2)(1+q^2+q^4)$. In either normalisation
$c^{-1}e_{(3)}$ is an idempotent wherever $c$ is invertible, and its image in
$V^{\otimes 3}$ is the subspace on which each $T_i$ acts by $q$, the symmetric
channel. At $q = 1$ both constants are $6$, which is not invertible in
characteristic $2$ or $3$.

*Quantum dimensions.* For $U_q(\mathfrak{sl}_3)$,
$\dim_q V_{(3)} = [3]_q[4]_q[5]_q/([1]_q[2]_q[3]_q) = (q^2 + q^{-2})[5]_q$,
using $[4]_q = (q^2 + q^{-2})[2]_q$, and $\dim_q V_{(2,1)} = [2]_q[4]_q$. Taking
quantum dimensions on both sides of the decomposition of $V^{\otimes 3}$ gives
$(q^2 + q^{-2})[5]_q + 2[2]_q[4]_q + 1 = [3]_q^3$; it is also a direct
polynomial identity in $q$, checked in Lean in
`QOU.Eightfold.HyperbolicMesonClaspAndDiquarkSplit`. Dividing by $[3]_q^3$
gives the normalisation of the Ocneanu weights.

What is not proved: that the Borromean topology selects $\lambda = (3)$ (it
does not; the statement says so), and the spin and colour factors that select
the flavour-symmetric channel for the physical decuplet. $\square$
