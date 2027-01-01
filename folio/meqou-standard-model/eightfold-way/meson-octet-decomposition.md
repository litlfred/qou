*Let $V$ be free of rank $n \ge 1$ over a nonzero commutative ring $R$. The tensor product of $V$ and its dual
splits canonically as $V \otimes V^* = \operatorname{im} c \oplus \ker e$,
the image of coevaluation and the kernel of evaluation, of ranks $1$
and $n^2 - 1$, whenever the scalar $e \circ c$ is a unit. The second part does not split further, in each of these settings:*

1. *$\mathrm{SL}(V)$ over $R$, when $n$ is a unit of $R$: the stable submodules of $\ker e$ are exactly the $I(V \otimes V^*) \cap \ker e$, for $I$ an ideal of $R$ (reducing to $0$ and $\ker e$ whenever $0$ and $R$ are the only ideals of $R$).*
2. *$\mathrm{SU}(n)$ over $\mathbb{C}$: the only stable complex subspaces of $\ker e$ are $0$ and $\ker e$.*
3. *$U_q(\mathfrak{sl}_n)$ over $R$, when $q$ and $[n]_q = q^{n-1} + q^{n-3} + \cdots + q^{1-n}$ are units of $R$: the submodules of $V \otimes V^*$ are exactly the $I \cdot \ker e \oplus J \cdot \operatorname{im} c$, for $I$ and $J$ ideals of $R$. So for every real $q \neq 0$ the only submodules of $\ker e$ are $0$ and $\ker e$.*

*For $n = 3$ this is $\mathbf{3} \otimes \bar{\mathbf{3}} = \mathbf{8} \oplus \mathbf{1}$, the octet and the singlet.*

> **Scope.** The idempotent algebra of the splitting is valid in any linear
> category over a commutative ring. No condition is put on the order of $q$.
> The weight table below follows from the narrative argument of the proof.
> The decomposition under $\mathrm{SU}(3)$ is classical \cite{fulton-harris1991}.

This is the split of a strand's pair into [the vacuum and the carrier](#meqou-foundations:def:strand-force), with the added fact that the carrier is a single piece. For colour the carrier is [the gluon octet](#def:gluon). For $n = 2$ it is the triplet of [weak carriers](#prose:sm-fc-forces).

A meson is a quark--antiquark bound state. In the flavor
$\mathrm{SU}(3)_{\mathrm{f}}$ classification, a quark transforms in the fundamental
$\mathbf{3}$ and an antiquark in the conjugate $\bar{\mathbf{3}}$.
So a meson state lies in the octet or the singlet.

The $\mathbf{8}$ (adjoint representation) has weights forming a
regular hexagon with double multiplicity at the origin, sitting in the
$(I_3, Y_s)$ plane.  Weights are recorded in the quark-count coordinates
$(\lambda_1, \lambda_2) = (n_u - n_s,\; n_d - n_s)$ used for the
$\mathbf{3}$ in [the $A_2$ proposition](#meqou-foundations:prop:a2-from-three-strands), so
that the charge formulas
$I_3 = \tfrac{1}{2}(\lambda_1 - \lambda_2)$ and
$Y_s = \tfrac{1}{3}(\lambda_1 + \lambda_2)$
of that proposition apply verbatim to every row below:

| Weight | $I_3$ | $Y_s$ | Meson identification |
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

**In the strand picture.**
Each meson is a quark--antiquark pair joined by the $\bowtie_K$ product, and the split is the trace splitting of a :refterm[rigid category]{#meqou-annexes:rigid-category}, with $V$ the vector module of $U_q(\mathfrak{sl}_3)$. At $q = 1$ it is the
splitting of a $3 \times 3$ matrix into its trace part and its traceless
part.  The Hecke algebra $H_3(q)$ does not enter here: it has no
three-dimensional irreducible and no tensor product of modules, and it
acts on $V^{\otimes 3}$ by Schur--Weyl duality, which is the baryon side.

**Where the number three comes from.**
For colour, $W$ has degree three by [axiom S0](#def:standard-model), and
[it has three states for that reason](#meqou-foundations:prop:fundamental-strand-degree)
when its fibre is free of finite rank. For flavour, the triple $(u, d, s)$
is not one of the strands of the Standard Model. Why quarks should be grouped
in threes by flavour is open, and the meson table above depends on it.
