*Let $R$ be a commutative ring, $q$ a unit of $R$, $N \geq 2$, and suppose that
$[N]_q = q^{N-1} + q^{N-3} + \cdots + q^{1-N}$ is a unit of $R$. Let $V = R^N$ be the
vector module of $U_q(\mathfrak{sl}_N)$ with basis $e_1, \dots, e_N$, where
$E_i e_{i+1} = e_i$, $F_i e_i = e_{i+1}$, and let $f_1, \dots, f_N$ be the dual basis of the dual module
$V^*$. On $V \otimes V^*$ let $e(e_a \otimes f_b) = \delta_{ab}\, q^{N+1-2a}$ be the evaluation
(the quantum trace), and let $c = \sum_a e_a \otimes f_a$ be the coevaluation vector. Then:*

1. *$e$ and $c$ are invariant, $e(c) = [N]_q$, and $V \otimes V^* = \ker e \oplus R\,c$. The
   summand $\ker e$ is free of rank $N^2 - 1$.*
2. *The submodules of $V \otimes V^*$ stable under all $E_i$ and $F_i$ are exactly the
   $I \cdot \ker e \oplus J\, c$ with $I$, $J$ ideals of $R$.*
3. *If $R$ is a field, then $\ker e$ is irreducible, and the only invariant subspaces are $0$,
   $R\,c$, $\ker e$ and $V \otimes V^*$.*
4. *For $N = 3$ and $R$ an ordered field, $[3]_q = q^2 + 1 + q^{-2} \neq 0$ for every $q \neq 0$. So
   $\mathbf{3} \otimes \bar{\mathbf{3}} = \mathbf{8} \oplus \mathbf{1}$, the octet and the singlet,
   is a decomposition into irreducibles.*

No condition is put on the order of $q$. At $q = 1$ this is the decomposition of the $N \times N$
matrices into traceless and scalar matrices under $\mathfrak{sl}_N$, for $N$ a unit; for
$N = 3$ it is classical \cite{fulton-harris1991}.

A meson is a quark--antiquark bound state.  In the flavor
$\mathrm{SU}(3)_{\mathrm{f}}$ classification, a quark transforms in the fundamental
$\mathbf{3}$ and an antiquark in the conjugate $\bar{\mathbf{3}}$.
By the proposition the tensor product decomposes into the adjoint (octet) and the trivial
(singlet) representations:
$$
  \mathbf{3} \otimes \bar{\mathbf{3}}
  = \mathbf{8} \oplus \mathbf{1}.
  \qquad (9 = 8 + 1)
$$

The $\mathbf{8}$ (adjoint representation) has weights forming a
regular hexagon with double multiplicity at the origin, sitting in the
$(I_3, Y)$ plane.  Weights are recorded in the quark-count coordinates
$(\lambda_1, \lambda_2) = (n_u - n_s,\; n_d - n_s)$ used for the
$\mathbf{3}$ in [the $A_2$ proposition](#prop:a2-from-three-strands), so
that the charge formulas
$I_3 = \tfrac{1}{2}(\lambda_1 - \lambda_2)$ and
$Y = \tfrac{1}{3}(\lambda_1 + \lambda_2)$
of that proposition apply verbatim to every row below:

| Weight | $I_3$ | $Y$ | Meson identification |
|---|---|---|---|
| $(1, -1)$ | $+1$ | $0$ | $\pi^+\ (u\bar{d})$ |
| $(-1, 1)$ | $-1$ | $0$ | $\pi^-\ (d\bar{u})$ |
| $(2, 1)$ | $+\tfrac{1}{2}$ | $+1$ | $K^+\ (u\bar{s})$ |
| $(1, 2)$ | $-\tfrac{1}{2}$ | $+1$ | $K^0\ (d\bar{s})$ |
| $(-2, -1)$ | $-\tfrac{1}{2}$ | $-1$ | $K^-\ (s\bar{u})$ |
| $(-1, -2)$ | $+\tfrac{1}{2}$ | $-1$ | $\bar{K}^0\ (s\bar{d})$ |
| $(0, 0)_a$ | $0$ | $0$ | $\pi^0\ (u\bar{u} - d\bar{d})/\sqrt{2}$ |
| $(0, 0)_b$ | $0$ | $0$ | $\eta\ (u\bar{u} + d\bar{d} - 2s\bar{s})/\sqrt{6}$ |

The $\mathbf{1}$ (singlet) is the $\eta'$:
$$
  \eta' = \frac{1}{\sqrt{3}}(u\bar{u} + d\bar{d} + s\bar{s}).
$$

**QOU realization.**
In the knot-particle dictionary, each meson is a quark--antiquark pair
joined by the $\bowtie_K$ product.  The splitting
$\mathbf{3} \otimes \bar{\mathbf{3}} = \mathbf{8} \oplus \mathbf{1}$
is the trace splitting of a :refterm[rigid category]{#rigid-category}: $c$ is the
coevaluation $\mathbf{1} \to V \otimes V^*$, and $e$ is the evaluation
$V \otimes V^* \to \mathbf{1}$ twisted by the pivotal structure.
The composite $e \circ c$ is multiplication by the quantum dimension $d = [N]_q$, and
$p = d^{-1}\, c \circ e$ is an idempotent on $V \otimes V^*$.  Its
image is the singlet, and the complementary idempotent
$1 - p$ projects onto the octet.  At $q = 1$ this is the
splitting of a $3 \times 3$ matrix into its trace part and its traceless
part.  The Hecke algebra $H_3(q)$ does not enter here: it has no
three-dimensional irreducible and no tensor product of modules, and it
acts on $V^{\otimes 3}$ by Schur--Weyl duality, which is the baryon side.

The idempotent algebra holds in any category linear over a commutative ring $k$: given
$c\colon U \to W$ and $e\colon W \to U$ with $e \circ c = d \cdot 1_U$ and
$d$ a unit of $k$, the maps $p$ and $1 - p$ are complementary idempotents,
$p \circ c = c$, $e \circ p = e$, and $e \circ (1 - p) = 0$.

**Conditional on $N = 3$.**
This decomposition requires a three-dimensional fundamental
($N = 3$): the rank-three object $W$, read as the colour triple, or the derived approximate flavour triple.  The $N = 3$ question is
the chapter's central open problem.  The tensor decomposition itself
is the theorem above; its applicability
to QOU depends on resolving how the three-dimensional flavor space
arises from the multi-fibre groupoid or octonionic stabilization.
