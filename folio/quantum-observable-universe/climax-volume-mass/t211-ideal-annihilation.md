The torus knot $T_{2,11}$ claims Seifert genus $g = 5 > 4$ and represents the **first excluded generator** — the knot that would extend the torus-knot generator set if embeddable. The algebraic mechanism originates in the Chebyshev overflow within the genus-filtration ideal $\mathfrak{I}_4 = (u^5)$ ([genus-filtration ideal](#prop:genus-filtration-ideal)). The Hecke coefficient $a_{11}(u) = u^5 + 9u^4 + \cdots$ asserts degree $5 > 4$, forcing $a_{11} \in (u^5)$.

This remark maps the **consequences** of that algebraic annihilation across the jet bundle, shell structure, and symmetry group.

***

**1. Algebraic survival, physical death**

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

The bifurcation is severe: the Iwahori--Hecke algebra remains blind to the genus bound, leaving the Chebyshev degree ([genus-filtration ideal](#prop:genus-filtration-ideal)) as the sole polynomial certificate measuring membership within the spectral filter.

***

**2. Behaviour on the jet bundle**

At each brane level $n$, the jet embedding and :refterm[descent]{#descent} strictly preserve the level-$n$ spectral ideal $\mathcal{I}_4^{(n)} = \{w \in H^{(n)}(q) : g(\hat{w}) > 4\}$:

$$
  \ell_n(\mathcal{I}_4^{(n)}) \subseteq \mathcal{I}_4^{(n+1)},
  \qquad
  \mathfrak{d}_{n+1}(\mathcal{I}_4^{(n+1)}) \subseteq \mathcal{I}_4^{(n)}.
$$

The torus knot $T_{2,11}$ operates as **entirely descended** at every level:

$$
  \hat{\tau}_n(T_{(2,11)}^{(n+1)}) = T_{(2,11)}^{(n+1)},
  \qquad
  (1 - \hat{\tau}_n)(T_{(2,11)}^{(n+1)}) = 0.
$$

It retains no transient component, yields no input to the obstruction $\kappa_n$, and invokes no new physics at any level.

***

**3. No :refterm[descent]{#descent} to shells**

The torus knot $T_{2,11}$ evaluates to:

$$
  \mathcal{T}_{T_{2,11}}(q) = \mathbf{I}_{2 \times 2},
  \qquad
  F(T_{2,11}, N) = 1  \forall N.
$$

* **No shell structure**: eigenvalues $(1, 1)$ yield the degenerate Chebyshev recurrence $\hat{V}(n) = 1$ for all $n$ — flat, with no energy separation and no sub-shells.
* **No shell-transition levels**: it produces zero effective crossings on $\Sigma_4$, ensuring it cannot lift a spin-orbit level across a gap (shell-transition knot).
* **Null force operator**: the $(2,11)$ channel contributes only the identity factor to the spectral decomposition, rendering it a multiplicative ghost.

***

**4. No $S_{11}$ symmetry — crystallographic obstruction**

The symmetry group of $T_{2,11}$ is **not** $S_{11}$ but the dihedral group:

$$
  \mathrm{Sym}(T_{2,11})
  = \mathbb{Z}_{11} \rtimes \mathbb{Z}_2
  = D_{11}
  \qquad (\text{order } 22).
$$

* $\mathbb{Z}_{11}$: rotational symmetry (the winding number is $11$, independent of the strand count — $T_{2,11}$ is a 2-strand braid $\sigma_1^{11} \in B_2$).
* $\mathbb{Z}_2$: strand swap $S_2$ arising from $B_2 / \langle \sigma_1^2 = 1\rangle$.

**$\mathbb{Z}_{11}$ cannot embed in $S_5$.** The maximum element order in $S_5$ stands at $6$ (cycle type $(2,3)$), and $11 > 5$ means no element of order $11$ can exist:

$$
  \mathbb{Z}_{11} \not\hookrightarrow S_5
  = \mathrm{Aut}(\Sigma_4).
$$

This acts as a **crystallographic obstruction at the group level**: $11$-fold rotational symmetry proves incompatible with the $5$-sheet Bring surface, just as $5$-fold symmetry proves incompatible with a lattice ([fivefold symmetry](#rem:fivefold-symmetry)).

| Knot       |    Cyclic sym.    | Embeds in $S_5$? | Genus $\leq 4$? |        Status       |
| ---------- | :---------------: | :--------------: | :-------------: | :-----------------: |
| $T_{2,3}$  |   $\mathbb{Z}_3$  |        Yes       |   Yes ($g=1$)   |        Embeds       |
| $T_{2,5}$  |   $\mathbb{Z}_5$  |        Yes       |   Yes ($g=2$)   |        Embeds       |
| $T_{2,7}$  |   $\mathbb{Z}_7$  |        No        |   Yes ($g=3$)   | Embeds (sym broken) |
| $T_{2,9}$  |   $\mathbb{Z}_9$  |        No        |   Yes ($g=4$)   | Embeds (sym broken) |
| $T_{2,11}$ | $\mathbb{Z}_{11}$ |      **No**      |  **No** ($g=5$) | **Doubly excluded** |

For $T_{2,7}$ and $T_{2,9}$: the cyclic symmetry exceeds $S_5$ yet the Seifert genus fits within $g(\Sigma_4) = 4$, so their cyclic symmetries break upon embedding into $\Sigma_4$. For $T_{2,11}$: **both** criteria fail, leaving the fourth-generation candidate algebraically well-defined in $H_2(q)$ yet topologically annihilated on $\Sigma_4$.

***

**5. Skein interaction: modified crossing relation**

When $T_{2,11}$ surfaces as an $L_0$ intermediate in a Skein resolution of physical knots, the spectral filter projects it away. The physical Skein relation on $\Sigma_4$ reads:

$$
  q\mathfrak{m}[L_+] = q^{-1}\mathfrak{m}[L_-]
  \qquad\text{when } g(L_0) > 4,
$$

effectively fusing the two crossing channels. The $\mathbb{Z}_{11}$ symmetry of the intermediate term stays isolated within $\mathcal{I}_4$ and never penetrates the physical quotient.
