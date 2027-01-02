The depth filtration of the [depth dictionary](#meqou-standard-model:def:depth-dictionary) on the :refterm[aether]{#aether} convolution algebra $\mathcal{H}_q$ has a K-theoretic side. The depth axis matches the Beilinson–Borel regulator on the algebraic K-theory of the algebraic-number field of definition. At depth 1 the regulator is known to be given by $\log|\cdot|$, and at depth 2 by the Bloch–Wigner function $D$, the single-valued version of $\mathrm{Li}_2$. At depth $n \geq 3$ the general statement, with the single-valued version of $\mathrm{Li}_n$, is Zagier's conjecture. Its form for the value of the zeta function of $F$ at $n$ is known for $n = 3$ \cite{goncharov1995} and $n = 4$ \cite{goncharov-rudenko2018}. The comparison is recorded to provide the standard period-theoretic language for the framework.

| Depth $n$ | Status | Reason |
|---|---|---|
| 1 | **theorem** | $K_1(F) = F^\times$; Dirichlet regulator + Baker–Wüstholz on $\log$-linear independence |
| 2 | **theorem** | [$D$ is the regulator on $K_3^{\mathrm{ind}}$ up to a nonzero factor](#meqou-geometry-and-mass:thm:borel-regulator-equals-bloch-wigner); injective after rationalisation, and an isomorphism onto $\mathbb{R}^{r_2}$ after tensoring with $\mathbb{R}$ |
| 3 | **mostly conjectural** | $K_5^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ has known Borel-rank; how its regulator images sit in $\mathcal{P}_3 / \mathcal{P}_2$ is open |
| $\geq 4$ | **conjectural in general** | Zagier's conjecture; its zeta-value form is known at $4$ |

This Rosetta stone is an analogy that becomes a theorem at low depth and a conjecture at high depth, not a fully-established equivalence at all depths.

| Depth $n$ | Iterated integral grouplike | Algebraic K-theory | Beilinson regulator |
|---|---|---|---|
| 0 | scalars | $K_1(F) = F^\times$ | $K_1 \to F^\times \otimes \mathbb{R}$ (Dirichlet) |
| 1 | $\log_q$ | $K_1(F)$ via Bloch logs | Dirichlet regulator |
| 2 | $\mathrm{Li}_2^q$ | $K_3^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ | Bloch–Wigner regulator $\to \mathbb{R} / \pi^2 \mathbb{Q}$ |
| 3 | $\mathrm{Li}_3^q$ | $K_5^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ | Goncharov regulator $\to \mathbb{R} / \pi^4 \mathbb{Q}$ |
| $n$ | $\mathrm{Li}_n^q$ | $K_{2n-1}^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ | Beilinson–Borel regulator $\to \mathbb{R} / \pi^{2(n-1)} \mathbb{Q}$ |

Here $F$ is $\overline{\mathbb{Q}}$ or a specific number field $\mathbb{Q}(\zeta_n)$. $K_*^{\mathrm{ind}}$ denotes the indecomposable part of higher K-theory, modulo the image of products of lower K-groups.

The [depth dictionary](#meqou-standard-model:def:depth-dictionary) sorts the values that are built from $\mathrm{Li}_k^q$ with $k \leq n$ into the step $\mathcal{P}_n$. That each step $n \geq 3$ is larger than the one before is [a conjecture](#meqou-standard-model:conj:gb-depth-period-correspondence). The regulator images of $K_{2n-1}^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ come from a part of these values only: from combinations of values of
$\mathrm{Li}_n$ that satisfy the relations of a Bloch group. A single value $\mathrm{Li}_n(\alpha)$, or a product of values of lower weight, need not be one. On the part $G^{(n)}_{\mathrm{Bl}}$ of such combinations the
comparison is:

$$
G^{(n)}_{\mathrm{Bl}}(\mathcal{H}_q) \xrightarrow{\;\;\text{evaluation}\;\;} K_{2n-1}^{\mathrm{ind}}(\mathbb{Q}(z_K)) \otimes \mathbb{Q} \xrightarrow{\;\;\text{Beilinson}\;\;} \mathcal{P}_n / \mathcal{P}_{n-1}.
$$

For a Bring-embeddable knot $K$ with shape parameter $z_K$, the field of definition is $\mathbb{Q}(z_K)$. The relevant K-group is $K_{2n-1}^{\mathrm{ind}}(\mathbb{Q}(z_K)) \otimes \mathbb{Q}$.

| Period | K-group (rationally) | Realised by |
|---|---|---|
| $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ | $K_3^{\mathrm{ind}}(\mathbb{Q}(\zeta_6)) \otimes \mathbb{Q}$ | hyperbolic 3-mfd $S^3 \setminus 4_1$ |
| Catalan $G = \mathrm{Cl}_2(\pi/2)$ | $K_3^{\mathrm{ind}}(\mathbb{Q}(\zeta_4)) \otimes \mathbb{Q}$ | Bloch regulator at 4th root of unity |
| $\mathrm{Cl}_3(2\pi/5)$; the imaginary part $S_3(2\pi/5) = 4\pi^3/125$ is [Tate-rational](#meqou-standard-model:prop:bring-trilog-imaginary-tate-rational) and projects to zero in $\mathcal{P}_3/\mathrm{Tate}$ | $K_5^{\mathrm{ind}}(\mathbb{Q}(\zeta_5)) \otimes \mathbb{Q}$ | open ([Geometric realisation of $\mathrm{Cl}_3(2\pi/5)$ as a Bring-natural depth-3 invariant](#meqou-standard-model:rem:cl3-zeta5-geometric-realization)) |
| $\zeta(3)$ | $K_5^{\mathrm{ind}}(\mathbb{Q}) \otimes \mathbb{Q}$ | Borel regulator on $\mathbb{Q}$ |

The two languages describe the same classes where both apply. The Hopf-algebra language is cleaner for structural relations between grouplikes. The K-theory language is cleaner for citing external results.

What the correspondence requires, in K-theoretic language:
1. **Inclusion.** The values of step $n$ lie in $\mathcal{P}_n$ [by construction](#meqou-standard-model:prop:polylog-weight-filtration). What is open is to compare the combinations in $G^{(n)}_{\mathrm{Bl}}$ with $K_{2n-1}^{\mathrm{ind}}(\mathbb{Q}(z_K)) \otimes \mathbb{Q}$ so that taking values is the Beilinson regulator.
2. **Growth and generation.** That $\mathcal{P}_n \neq \mathcal{P}_{n-1}$ is known for $n \leq 2$ and conjectured for $n \geq 3$. The regulator images are not expected to generate $\mathcal{P}_n / \mathcal{P}_{n-1}$, which also holds products and single values. Borel's theorem (1977) gives the rank of $K_{2n-1}^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ for $n \geq 2$. That its regulator is given by the single-valued version of $\mathrm{Li}_n$ at elements of $F$ is Zagier's conjecture.

In K-theoretic language the comparison is partly settled: Borel fixes the dimensions, and the expression of the regulator through the single-valued version of $\mathrm{Li}_n$ is the open piece in general.
