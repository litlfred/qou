The decuplet is the block of $V^{\otimes 3}$ on which every braid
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
[the Schur--Weyl decomposition](#meqou-foundations:prop:three-fold-quantum-schur-weyl-channels) is
$\mathrm{Sym}^3 V$. A basis is the set of monomials $u^a d^b s^c$ with
$a + b + c = 3$, of which there are $\binom{3+2}{2} = 10$; on
$\mathrm{Sym}^3$ of a two-dimensional space there are $\binom{4}{3} = 4$. The weight of
$u^a d^b s^c$ in quark-count coordinates is $(a,b,c)$; these are the lattice
points of the triangle with corners $(3,0,0), (0,3,0), (0,0,3)$, and the
formulas $I_3 = \tfrac12(a - b)$, $Y_s = \tfrac13(a + b - 2c)$ give the table.
The ten weights are pairwise distinct, so each decuplet state is fixed by its weight.

*Symmetriser.* In the normalisation $(T_i - q)(T_i + q^{-1}) = 0$, that is
$T_i^2 = (q - q^{-1})T_i + 1$, put $e_{(3)} = \sum_\sigma q^{\ell(\sigma)}T_\sigma$.
For each $i$ and each $\tau$ with $\ell(s_i\tau) > \ell(\tau)$,
$T_i T_\tau = T_{s_i\tau}$ and
$T_i T_{s_i\tau} = T_i^2 T_\tau = (q - q^{-1})T_{s_i\tau} + T_\tau$, so
$T_i(T_\tau + qT_{s_i\tau}) = qT_\tau + q^2 T_{s_i\tau} = q(T_\tau + qT_{s_i\tau})$.
The sum defining $e_{(3)}$ splits into the three pairs $\{\tau, s_i\tau\}$, each
with coefficients $q^{\ell(\tau)}(T_\tau + qT_{s_i\tau})$, so $T_i e_{(3)} = q\,e_{(3)}$.
Hence $T_\sigma e_{(3)} = q^{\ell(\sigma)}e_{(3)}$ and
$e_{(3)}^2 = c\,e_{(3)}$ with $c = \sum_\sigma q^{2\ell(\sigma)} = 1 + 2q^2 + 2q^4 + q^6
= (1 + q^2)(1 + q^2 + q^4)$, which is $6$ at $q = 1$. So $c^{-1}e_{(3)}$ is an
idempotent wherever $c$ is invertible, and its image in $V^{\otimes 3}$ is the
subspace on which each $T_i$ acts by $q$, the symmetric channel. That subspace is
then free of rank ten over the base ring. Moving a letter past a smaller one costs
one factor $q$, $e_{(3)}(\cdots v_b \otimes v_a \cdots) = q\,e_{(3)}(\cdots v_a \otimes v_b \cdots)$
for $a < b$, so the images of the ten words with sorted letters span it. They are
independent: the functional that adds the coefficients of the words with given
letters, each multiplied by $q$ to the number of inversions, is multiplied by $c$ under $e_{(3)}$ and
separates the ten images. On two flavours, the crossings map words in two
of the letters to combinations of such words, so the symmetriser does too. The four images of the
sorted words $000, 001, 011, 111$ therefore span the part of the channel on these words, and they are
independent because they are four of the ten: the channel at $\dim V = 2$ is free of rank four. At $q = 1$ the
constant is $6$, which is not invertible in characteristic $2$ or $3$.

*Quantum dimensions.* For $U_q(\mathfrak{sl}_3)$,
$\dim_q V_{(3)} = [3]_q[4]_q[5]_q/([1]_q[2]_q[3]_q) = (q^2 + q^{-2})[5]_q$,
using $[4]_q = (q^2 + q^{-2})[2]_q$, and $\dim_q V_{(2,1)} = [2]_q[4]_q$. Taking
quantum dimensions on both sides of the decomposition of $V^{\otimes 3}$ gives
$(q^2 + q^{-2})[5]_q + 2[2]_q[4]_q + 1 = [3]_q^3$, which also holds directly as a Laurent
polynomial identity in $q$. Dividing by $[3]_q^3$, which needs $[3]_q \neq 0$, gives the
normalisation of the Ocneanu weights.

What is not proved: that the Borromean topology selects $\lambda = (3)$ (it
does not; the statement says so), and the spin and colour factors that select
the flavour-symmetric channel for the physical decuplet. $\square$
