*The eightfold-way multiplets --- decuplet ($\mathbf{10}$), octet
($\mathbf{8}$), and singlet ($\mathbf{1}$) --- are the quantum
Schur--Weyl partners of the Hecke algebra $H_3(q)$ acting on
$V^{\otimes 3}$, by [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality),
conditional on $\dim V = 3$ and on the hook-content dimension formula
\cite{fulton1997}, which is cited.  What is proved here is the row-cap arithmetic:
the alternating channel $\dim V_{(1^3)} = \binom{N}{3}$ vanishes if and
only if $N < 3$, and the channel sum
$N^3 = \binom{N+2}{3} + 2 \cdot 2\binom{N+1}{3} + \binom{N}{3}$ closes for every $N$.
The duality is used for $q$ not a root of unity.*

By [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality)
\cite{jimbo1986}, $\mathcal{U}_q(\mathfrak{gl}_N)$ and $H_n(q)$ are mutual
centralizers on $V^{\otimes n}$, which splits over the partitions of $n$
with at most $N$ rows.
At $n = 3$ (three-strand braiding) and $N = 3$ (three-dimensional
fundamental representation), the decomposition reads:
$$
  V^{\otimes 3}
  \cong
  \underbrace{V_{(3)}}_{\dim = 10}
    \otimes S^{(3)}
  \;\oplus\;
  \underbrace{V_{(2,1)}}_{\dim = 8}
    \otimes S^{(2,1)}
  \;\oplus\;
  \underbrace{V_{(1,1,1)}}_{\dim = 1}
    \otimes S^{(1,1,1)}.
$$

The dimensions and multiplicities are:

| $\lambda \vdash 3$ | $\dim V_\lambda^{\mathfrak{gl}_3}$ | $\dim S^\lambda_{H_3}$ | Name |
|---|---|---|---|
| $(3)$ | $10$ (decuplet) | $1$ | symmetric |
| $(2,1)$ | $8$ (octet) | $2$ | mixed |
| $(1^3)$ | $1$ (singlet) | $1$ | antisymmetric |

The total is $10 \cdot 1 + 8 \cdot 2 + 1 \cdot 1 = 27 = 3^3$, as
required.  The Hecke block dimensions $(1, 2, 1)$ are the
*multiplicities* of the flavour irreps, not the irreps themselves.

**The $N = 3$ question.**
The single-fibre tower of the
[braiding](#chap:path-integrals-braiding) and
[Bring's-surface](#chap:brings-surface) chapters has
$\dim V = 2$ (the standard single-fibre construction yields a quantum
form of $\mathrm{SU}(2)$; the :refterm[Descartes condition]{#archimedean-condition} $\chi(\mathcal{A}) = -6$
is compatible with but does not uniquely force $N = 2$ --- see the
$\chi$-rank audit).  The
decomposition at $N = 2$ is:
$$
  V^{\otimes 3}
  \cong V_{(3)} \otimes S^{(3)}
  \;\oplus\;
  V_{(2,1)} \otimes S^{(2,1)},
  \qquad
  4 \cdot 1 + 2 \cdot 2 = 8 = 2^3.
$$
The antisymmetric partition $(1^3)$ is *absent* (three rows exceed
$N = 2$).  No choice of $q$ restores it: the row cap is
$\ell(\lambda) \leq \dim V$, which the single-fibre construction fixes at $2$,
and the Drinfeld--Jimbo quantisation does not change dimensions.

**The obstruction, and what is proved about it.**
The following are proved:

- The alternating channel
  $\dim V_{(1^3)} = \binom{N}{3}$ vanishes *if and only if* $N < 3$.
  This is the obstruction in one line.
- If the symmetric channel has
  dimension $10$ then $N = 3$.  The implication runs from the decuplet
  dimension to the flavour dimension, in that direction.
- A one-dimensional alternating
  channel likewise pins $N = 3$.
- The channel arithmetic closes for every $N$: by Worpitzky's identity
  $N^3 = \binom{N+2}{3} + 4\binom{N+1}{3} + \binom{N}{3}$. The two cases of this
  chapter are $8 = 4 + 4 + 0$ at $N = 2$ and $27 = 10 + 16 + 1$ at $N = 3$, so the $N = 2$ deficit sits precisely in the
  vanishing alternating channel and not in some unaccounted-for piece.

**Pending** (see [the open problems of this chapter](#rem:eightfold-open-problems)).
The same caveat applies here as to the
[$q$-deformation of the weight lattice](#rem:q-deformation-weight-lattice) above, and here it matters
because $N = 3$ is the chapter's central open problem.  What is
proved is the *arithmetic* of the row cap on the channel
dimensions: $\dim V_{(1^3)}^{\mathfrak{gl}_N}$ is *taken* to be
$\binom{N}{3}$ and the reasoning is about $\binom{N}{3}$ alone, every step
an elementary binomial identity, a finite check, or linear integer
arithmetic.  That the hook-content
formula gives $\dim V_{(1^3)} = \binom{N}{3}$ is standard and cited; the
Schur--Weyl row cap $\ell(\lambda) \leq N$ is part of
[quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality).  So the tier is *standard mathematics, with a
proved arithmetic instance* --- not *proved* in the sense the other
proved rows of this chapter use.

The conclusion is nonetheless correct, because the one cited input, the
hook-content formula, is textbook.  The eightfold-way classification is not "approximately available"
at $N = 2$ --- it is structurally unavailable.  This is a structural
exclusion, and the invariant justifying it is the Schur--Weyl row cap.

**The duality itself is proved for every $N$.**
Over $\mathbb{C}$, and in the formal proof over any field, for $q \neq 0$ not a root of unity, the images of
$\mathcal{U}_q(\mathfrak{gl}_N)$ and $H_n(q)$ on $V^{\otimes n}$ are each other's commutants
([quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality)). For $\dim V = 2$ and $q \in \mathbb{C}$ more is known:
the induced trace is the Markov trace with $z = q^3/(q^2+1)$, the kernel of the action is
exactly the trace radical, that is, the blocks with three or more rows, and the image has
dimension the Catalan number ([Jones--Markov trace](#thm:jones-markov-trace)).

The two pinning results above, from the decuplet and from the singlet, run from an
*observed* channel dimension to $N = 3$; what the framework requires is
$N = 3$ *supplied* by a construction.  That is the affirmative half, and it
remains open.

Therefore, realising the full eightfold way requires $N = 3$.  Within
QOU, this $N = 3$ cannot arise from a single fibre.  The remaining
construction directions are:

1. **Multi-fibre groupoid:** inequivalent fibre objects
   whose interaction space is three-dimensional.
2. **Octonionic $G_2$ stabilizer:** the Günaydin--Gürsey
   $\mathbf{7} = \mathbf{1} \oplus \mathbf{3} \oplus \bar{\mathbf{3}}$
   provides a non-self-dual triple from $\mathrm{SU}(3)_{\mathrm{c}} \subset G_2$.

**Status of the $\mathrm{Sym}^2$ gate.**  The gate is the
requirement that $\mathrm{Sym}^2(W)$ contain no singlet.  Its
representation-theoretic content is proved: at dimension three, passing
the gate forces a complex-type summand,
so the icosahedral triple $T_1$ --- a rotation representation of
$A_5 \subset \mathrm{SO}(3)$, hence real --- fails
, while the octonionic $\mathbf{3}$ of the decomposition
$\mathrm{Im}(\mathbb{O}) \cong \mathbb{R} \oplus \mathbb{C}^3$
\cite{gunaydin-gursey1973} **passes**.  That the Günaydin--Gürsey triple is
complex type is proved ([Proposition](#prop:color-su3-from-g2)): on the colour triplet
$(\mathbb{Q}^6, J_6)$ with the stabilizer $\mathfrak{su}(3) \subset
\mathrm{Der}(\mathbb{O})$ acting, every $J_6$-compatible invariant bilinear
form vanishes, so $\mathrm{Sym}^2(\mathbf{3})$ has no singlet and
$\mathbf{3} \not\cong \bar{\mathbf{3}}$
(two stabilizer elements already force it).  The underlying real $\mathbf{6}$ does carry the
invariant norm form, and it fails exactly the $J_6$-compatibility, so the
statement is about the complex triple.  Whether the route yields *flavour*
$\mathrm{SU}(3)_{\mathrm{f}}$ (not just colour $\mathrm{SU}(3)_{\mathrm{c}}$)
remains open.
