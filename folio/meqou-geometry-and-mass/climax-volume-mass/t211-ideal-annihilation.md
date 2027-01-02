The torus knot $T_{2,11}$ has Seifert genus $g = 5 > 4$ and represents the **first excluded generator**, the knot that would extend the torus-knot generator set if embeddable. The algebraic mechanism originates in the Chebyshev overflow within the genus-filtration ideal $\mathfrak{I}_4 = (u^5)$ ([genus-filtration ideal](#prop:genus-filtration-ideal)). The Hecke coefficient $a_{11}(u) = u^5 + 9u^4 + \cdots$ has degree $5 > 4$, forcing $a_{11} \in (u^5)$.

This remark maps the **consequences** of that algebraic annihilation across the jet bundle, shell structure, and symmetry group.

***

**1. Non-vanishing in $H_2(R, q)$ versus annihilation modulo $\mathfrak{I}_4$**

The structural relations J-1, J-2 and J-4 below are relations of [the jet catalogue](#rem:vertex-algebra-jet-relations-catalogue), which are part of the [conjectured jet presentation](#conj:vertex-algebra-jet-presentation) and are not among the relations proved in [the proposition](#prop:vertex-algebra-jet-relations). Conditional on those relations holding at every level, the torus knot $T_{2,11}$ satisfies each of them; it behaves as a perfectly sound element of the Iwahori--Hecke algebra:

| Relation (catalogue) | Status   | Detail                                               |
| -------------------- | -------- | ---------------------------------------------------- |
| Hecke (J-1)          | Survives | $T_1^{11} = a_{11}(u) T_1 + a_{10}(u) \in H_2(R, q)$ |
| Frobenius (J-2)      | Survives | $\mathrm{tr}_M(T_1^{11} \cdot T_\beta) \neq 0$       |
| Jones polynomial     | Survives | $J_{T_{2,11}}(q) \neq 0$                             |
| Translation (J-4)    | Survives | Lifts to all brane levels                            |

Yet the cohomological constraints annihilate it:

| Constraint          | Status     | Detail                                   |
| ------------------- | ---------- | ---------------------------------------- |
| Chebyshev overflow  | **Killed** | $\deg_u a_{11} = 5 > 4 = g(\Sigma_4)$    |
| Mass functional     | **Killed** | $\mathfrak{m}(T_{(2,11)}) = 0$            |
| Harmonic projection | **Killed** | $\Pi_{\mathrm{harm}} T_{(2,11)} = 0$     |
| Hodge dual          | **Killed** | $\star[T_{2,11}] = 0$ in $H^*(\Sigma_4)$ |

The Iwahori--Hecke algebra is blind to the genus bound, leaving the Chebyshev degree ([genus-filtration ideal](#prop:genus-filtration-ideal)) as the sole polynomial certificate measuring membership within the spectral filter.

***

**2. Behaviour on the jet bundle**

At each brane level $n$, the jet embedding and :refterm[descent]{#meqou-foundations:descent} preserve the level-$n$ spectral ideal $\mathcal{I}_4^{(n)} = \{w \in H^{(n)}(q) : g(\hat{w}) > 4\}$:

$$
  \ell_n(\mathcal{I}_4^{(n)}) \subseteq \mathcal{I}_4^{(n+1)},
  \qquad
  \mathfrak{d}_{n+1}(\mathcal{I}_4^{(n+1)}) \subseteq \mathcal{I}_4^{(n)}.
$$

The torus knot $T_{2,11}$ lies in the **descended image** at every level:

$$
  \hat{\tau}_n(T_{(2,11)}^{(n+1)}) = T_{(2,11)}^{(n+1)},
  \qquad
  (1 - \hat{\tau}_n)(T_{(2,11)}^{(n+1)}) = 0.
$$

It retains no transient component, yields no input to the obstruction $\kappa_n$, and invokes no new physics at any level.

***

**3. No :refterm[descent]{#meqou-foundations:descent} to shells**

The torus knot $T_{2,11}$ evaluates to:

$$
  \mathcal{T}_{T_{2,11}}(q) = \mathbf{I}_{2 \times 2},
  \qquad
  F(T_{2,11}, N) = 1  \forall N.
$$

* **No shell structure**: eigenvalues $(1, 1)$ yield the degenerate Chebyshev recurrence $\hat{V}(n) = 1$ for all $n$, flat, with no energy separation and no sub-shells.
* **No shell-transition levels**: it produces zero effective crossings on $\Sigma_4$, ensuring it cannot lift a spin-orbit level across a gap (shell-transition knot).
* **Null force operator**: the $(2,11)$ channel contributes only the identity factor to the spectral decomposition, leaving downstream spectral products unchanged.

***

**4. Period $11$: crystallographic obstruction**

The torus knot $T_{2,11}$, the closure of $\sigma_1^{11} \in B_2$, has periods $2$ and $11$: rotations of $S^3$ of those orders, taken from the circle action that preserves the standard torus, carry the knot to itself. The two rotations commute and generate a cyclic group of order $22$. They lie in that circle action, so as symmetries up to isotopy they are trivial; the symmetry group of a nontrivial torus knot is $\mathbb{Z}_2$, and $T_{2,11}$ is chiral, so there is no reflection.

*Hypothesis.* The obstruction below assumes that a period of the knot must act through an automorphism of the Bring surface. This enters as a modelling hypothesis.

**$\mathbb{Z}_{11}$ cannot embed in $S_5$.** The maximum element order in $S_5$ is $6$ (cycle type $(2,3)$), and $11 > 5$ means no element of order $11$ can exist:

$$
  \mathbb{Z}_{11} \not\hookrightarrow S_5
  = \mathrm{Aut}(\Sigma_4).
$$

This is a **crystallographic obstruction at the group level**: $11$-fold rotational symmetry is incompatible with the $5$-sheet Bring surface, just as $5$-fold symmetry is incompatible with a lattice ([fivefold symmetry](#rem:fivefold-symmetry)).

| Knot       |       Period      | Embeds in $S_5$? | Genus $\leq 4$? |        Status       |
| ---------- | :---------------: | :--------------: | :-------------: | :-----------------: |
| $T_{2,3}$  |   $\mathbb{Z}_3$  |        Yes       |   Yes ($g=1$)   |        Embeds       |
| $T_{2,5}$  |   $\mathbb{Z}_5$  |        Yes       |   Yes ($g=2$)   |        Embeds       |
| $T_{2,7}$  |   $\mathbb{Z}_7$  |        No        |   Yes ($g=3$)   | Embeds (sym broken) |
| $T_{2,9}$  |   $\mathbb{Z}_9$  |        No        |   Yes ($g=4$)   | Embeds (sym broken) |
| $T_{2,11}$ | $\mathbb{Z}_{11}$ |      **No**      |  **No** ($g=5$) | **Doubly excluded** |

For $T_{2,7}$ and $T_{2,9}$: the cyclic symmetry exceeds $S_5$ yet the Seifert genus fits within $g(\Sigma_4) = 4$, so their cyclic symmetries break upon embedding into $\Sigma_4$. For $T_{2,11}$: **both** criteria fail. The link is well-defined in $H_2(q)$, but its minimal Seifert surface does not fit on $\Sigma_4$. This concerns the odd torus links $T(2,n)$ only, and says nothing about the number of generations.

***

**5. Skein interaction: modified crossing relation**

When $T_{2,11}$ surfaces as an $L_0$ intermediate in a Skein resolution of physical knots, the spectral filter projects it away. The physical Skein relation on $\Sigma_4$ reads:

$$
  q\mathfrak{m}[L_+] = q^{-1}\mathfrak{m}[L_-]
  \qquad\text{when } g(L_0) > 4,
$$

effectively fusing the two crossing channels. The $\mathbb{Z}_{11}$ symmetry of the intermediate term stays isolated within $\mathcal{I}_4$ and never penetrates the physical quotient.
