*The fully symmetric channel $\lambda = (3)$ of the classical Schur--Weyl
decomposition of $V^{\otimes 3}$, that is $\mathrm{Sym}^3 V$, at $\dim V = 3$ is $10$-dimensional,
with the ten pairwise distinct weights of the baryon decuplet; at
$\dim V = 2$ it is $4$-dimensional. The Borromean baryon
([Definition](#def:borromean-baryon)) with symmetric quark content is a
consistent carrier of this channel, not a selector of it.*

The Schur--Weyl decomposition at $N = 3$, $n = 3$ assigns the
partition $\lambda = (3)$ to the fully symmetric subspace of
$V^{\otimes 3}$, which has dimension $\binom{N+n-1}{n} = \binom{5}{3}
= 10$.  The $10$ states correspond to the $10$ elements of the weight
diagram, a triangle with vertices at $(3,0,0)$, $(0,3,0)$, $(0,0,3)$ in
quark-count coordinates $(n_u, n_d, n_s)$, that is, the corners
$\Delta^{++}\ (uuu)$, $\Delta^{-}\ (ddd)$ and $\Omega^{-}\ (sss)$.  The
remaining seven states fill the edges and the centre, with
$\Sigma^{*0}\ (uds)$ at the centre:

| State | Content | $I_3$ | $Y_s$ |
|---|---|---|---|
| $\Delta^{++}$ | $uuu$ | $+3/2$ | $+1$ |
| $\Delta^{+}$ | $uud$ | $+1/2$ | $+1$ |
| $\Delta^{0}$ | $udd$ | $-1/2$ | $+1$ |
| $\Delta^{-}$ | $ddd$ | $-3/2$ | $+1$ |
| $\Sigma^{*+}$ | $uus$ | $+1$ | $0$ |
| $\Sigma^{*0}$ | $uds$ | $0$ | $0$ |
| $\Sigma^{*-}$ | $dds$ | $-1$ | $0$ |
| $\Xi^{*0}$ | $uss$ | $+1/2$ | $-1$ |
| $\Xi^{*-}$ | $dss$ | $-1/2$ | $-1$ |
| $\Omega^{-}$ | $sss$ | $0$ | $-2$ |

**Borromean realization.**
Each decuplet state is a Borromean baryon: three quark-unknots joined
by the Borromean link $\mathcal{B}_3$.  The counts above are those of the classical $\mathrm{Sym}^3 V$.  On the
Hecke side the partition $\lambda = (3)$ labels the symmetrizer
$e_{(3)} = \sum_{\sigma \in S_3} q^{\ell(\sigma)} T_\sigma$ (in the normalisation
$(T_i - q)(T_i + q^{-1}) = 0$), which satisfies
$e_{(3)}^2 = c\, e_{(3)}$ with $c = \sum_{\sigma \in S_3} q^{2\ell(\sigma)} = (1 + q^2)(1 + q^2 + q^4)$,
so it is idempotent only after division by $c$; at the
:refterm[classical limit]{#meqou-foundations:classical-limit-functor} $q = 1$, $c = |S_3| = 6$, which is not invertible in
characteristic $2$ or $3$.  The proposition does not identify the image of
the normalised $e_{(3)}$ on a $q$-deformed $V^{\otimes 3}$ with $\mathrm{Sym}^3 V$;
that identification would need a Hecke action on tensor space and is not
proved here.

**What the Borromean topology does and does not supply.**
The Borromean link carries an $S_3$ symmetry permuting its three
components, so it is a *consistent* carrier for the symmetric channel.
It does not, however, *select* that channel: the octet $(2,1)$ and the
singlet $(1^3)$ live on the same three strands and are equally available
to the same link.  Brunnian-ness, the property that removing any one component
frees the other two, is a statement about sublink triviality, and no
argument in this framework connects it to the Young-symmetriser
decomposition of $V^{\otimes 3}$.  The channel
selection is carried by the symmetriser, not by the topology.

**Missing ingredient: spin and colour.**
The physical decuplet is spin-$3/2$, and what forces the *flavour*-symmetric
channel for it is the requirement that the total wavefunction be
antisymmetric once three-colour degrees of freedom are included, as
originally proposed via parastatistics by O. W. Greenberg \cite{greenberg1964}
and via explicit three-triplet $\mathrm{SU}(3)_{\mathrm{c}}$ symmetry by
M. Y. Han and Y. Nambu \cite{han-nambu1965}: with colour antisymmetric and
spin symmetric, flavour must be symmetric.  This chapter derives neither
the spin factor nor the colour antisymmetry, so the identification
$\lambda = (3) \leftrightarrow$ decuplet is at present a *matching of
dimensions and weights*, not a derivation of the spin--flavour--colour
selection rule.  This is recorded as an open item in
[the open-problems section](#sec:eightfold-open-problems).

**Octet versus decuplet and quantum dimension balance.**
The mixed partition $\lambda = (2,1)$ gives the $8$-dimensional
baryon octet (:refterm[proton]{#categorical-proton}, :refterm[neutron]{#categorical-neutron}, $\Sigma$, $\Lambda$, $\Xi$).  The
antisymmetric partition $\lambda = (1^3)$ gives the singlet.  In the
classical count the decuplet is the $(3)$-isotypic part and the octet
the $(2,1)$-isotypic part, whose Specht modules $S^{(3)}$ and
$S^{(2,1)}$ are one- and two-dimensional.  Over any field, for $q \neq 0$ with $[3]_q \neq 0$, the quantum
dimensions $\dim_q(\mathbf{10}) = (q^2 + q^{-2})[5]_q$,
$\dim_q(\mathbf{8}) = [2]_q[4]_q$, and $\dim_q(\mathbf{1}) = 1$
satisfy the identity
$$
  (q^2 + q^{-2})[5]_q + 2\,[2]_q[4]_q + 1 \;=\; [3]_q^3,
$$
and dividing by $[3]_q^3$ normalizes the
rank-$3$ Ocneanu weights $w_\lambda(q, z_3) =
\dim_q(V_\lambda)/[3]_q^3$ at $z_3 = q^3/[3]_q$ to
$w_{(3)} + 2\,w_{(2,1)} + w_{(1^3)} = 1$. At $q_0$ the quantum dimensions
are $10.6690$, $8.2641$ and $1$, and $10.6690 + 2 \times 8.2641 + 1
= 28.1973 = [3]_{q_0}^3$.

**Conditional on $N = 3$.**
As with all eightfold-way content, this derivation is conditional on
the rank-three object $W$ being three-dimensional (read as the colour
triple, so $\mathrm{Sym}^3 W$ counts colour
monomials; the flavour triple is derived and approximate)
([Proposition](#meqou-foundations:prop:three-fold-quantum-schur-weyl-channels)).  Realised on degree-$3$
homogeneous polynomials, $\dim_K \mathrm{Sym}^3(W_3^*) = \binom{5}{3}
= 10$ whereas $\dim_K \mathrm{Sym}^3(V_2^*) = \binom{4}{3} = 4$, so at
$N = 2$ the symmetric partition $(3)$ yields only a $4$-dimensional
spin-$3/2$ quadruplet, not a decuplet.
