The Kashiwara crystal limit $q \to 0$ ([the crystal-graph realization](#conj:crystal-graph-realization)) has a counterpart at $q \to \infty$, obtained from it by the bar involution $q \mapsto q^{-1}$ ([Bar-involution and its $P_{\mathrm{avg}}$ / $P_{\mathrm{skew}}$ projections](#def:bar-involution), D1). This block defines that counterpart and proves that it is a crystal with the same graph.

**Setting.** Let $U_q(\mathfrak{g})$ be the quantised enveloping algebra of a symmetrisable Kac--Moody algebra over $\mathbb{Q}(q)$, with generators $E_i, F_i, K_i$. Its bar involution is the ring automorphism with $\bar q = q^{-1}$, $\bar E_i = E_i$, $\bar F_i = F_i$, $\bar K_i = K_i^{-1}$. For a dominant integral weight $\lambda$, the irreducible module $V(\lambda)$ with highest-weight vector $v_\lambda$ carries the bar involution $\psi(u\,v_\lambda) = \bar u\,v_\lambda$ \cite{lusztig1990}, \cite{kashiwara1991}. Write $A_0$ and $A_\infty$ for the rational functions in $q$ regular at $0$ and at $\infty$. The field map $f \mapsto \bar f$ sends $A_0$ onto $A_\infty$ and $qA_0$ onto $q^{-1}A_\infty$. Let $(L(\lambda), B(\lambda))$ be Kashiwara's crystal base of $V(\lambda)$ at $q = 0$, with Kashiwara operators $\tilde e_i, \tilde f_i$ \cite{kashiwara1991}.

**Definition.** The **reverse crystal** of $V(\lambda)$ is the pair $\bigl(L^\infty(\lambda), B^\infty(\lambda)\bigr) = \bigl(\psi L(\lambda),\, \psi B(\lambda)\bigr)$, where $\psi B(\lambda)$ is read in $\psi L(\lambda) / q^{-1}\psi L(\lambda)$.

**Proposition (the reverse crystal is the bar image).** *$L^\infty(\lambda)$ is a free $A_\infty$-lattice in $V(\lambda)$ stable under $\tilde e_i$ and $\tilde f_i$, and $B^\infty(\lambda)$ is a basis of $L^\infty(\lambda)/q^{-1}L^\infty(\lambda)$, so the pair is a crystal base at $q = \infty$. The map $b \mapsto \psi(b)$ is a bijection $B(\lambda) \to B^\infty(\lambda)$ that commutes with every $\tilde e_i$ and $\tilde f_i$ and preserves weights. So the reverse crystal graph is isomorphic to the Kashiwara crystal graph, with the same arrow colours and the same weights.*

*Proof.* Three facts about $\psi$ do the work.

First, $\psi$ is additive and bar-semilinear, $\psi(f v) = \bar f\,\psi(v)$. So for $a \in A_0$ and $x \in L(\lambda)$, $\bar a\,\psi(x) = \psi(a x) \in \psi L(\lambda)$: the image of an $A_0$-lattice is an $A_\infty$-lattice, free on the image of a basis, and $\psi(qL) = q^{-1}\psi(L)$. Hence $\psi$ induces a $\mathbb{Q}$-linear isomorphism $L/qL \to \psi L / q^{-1} \psi L$, which carries the basis $B(\lambda)$ to a basis.

Second, $\psi$ preserves weights. If $K_i v = q^{n} v$, then $K_i^{-1}\psi(v) = \psi(K_i v) = q^{-n}\psi(v)$, so $K_i\,\psi(v) = q^{n}\psi(v)$.

Third, $\psi$ commutes with the Kashiwara operators. Every weight vector has a unique decomposition $v = \sum_n F_i^{(n)} u_n$ with $E_i u_n = 0$, and $\tilde f_i v = \sum_n F_i^{(n+1)} u_n$, $\tilde e_i v = \sum_n F_i^{(n-1)} u_n$. The divided powers $F_i^{(n)} = F_i^n/[n]_i!$ are bar-invariant, since $[n]_i!$ is, so $\psi(v) = \sum_n F_i^{(n)} \psi(u_n)$ with $E_i\,\psi(u_n) = \psi(E_i u_n) = 0$. By uniqueness this is the decomposition of $\psi(v)$, and $\tilde f_i\,\psi(v) = \psi(\tilde f_i v)$, $\tilde e_i\,\psi(v) = \psi(\tilde e_i v)$.

By the first and third facts, $L^\infty(\lambda)$ is stable under $\tilde e_i, \tilde f_i$, and the operators act on $B^\infty(\lambda) \cup \{0\}$ exactly as they act on $B(\lambda) \cup \{0\}$ under $\psi$. By the second, weights match. $\square$

**Arrow colours.** The bar involution keeps weights, so an arrow of colour $i$ in the crystal graph goes to an arrow of colour $i$ in the reverse crystal, not of colour $-i$. What the bar involution reverses is the parameter, $q \to 0$ against $q \to \infty$, not the root data. The lattice $L^\infty(\lambda)$ is the $L_\infty$ member of Kashiwara's balanced triple $(V_{\mathbb{Q}}(\lambda), L(\lambda), \psi L(\lambda))$ \cite{kashiwara1991}, which is how the two conventions meet in the global basis.

**What the Lean covers.** `QOU.StochasticMechanics.ReverseCrystal` proves the three facts for an abstract module with a semilinear $\psi$: `smul_mem_image` ($\psi L$ is stable under $A_\infty$), `weight_preserved` (weights) and `kashiwara_commute` ($\tilde f_i$; the same argument for $\tilde e_i$, which needs the string decomposition restricted to non-zero terms, is in the prose only). The existence of the crystal base, the bar involution of $V(\lambda)$ and the uniqueness of the string decomposition are the cited inputs. Freeness of $\psi L$, the identity $\psi(qL) = q^{-1}\psi L$ and the induced isomorphism $L/qL \to \psi L/q^{-1}\psi L$ are argued in the prose only. The Hecke-algebra fragment of the same duality, the isomorphism intertwining the $q \to 0$ and $q \to \infty$ $0$-Hecke specialisations, is `HeckeTemperleyLieb.HeckeReverseLimitCanonical.evalAtInfty_comp_polyToInvPolyHomA`.

**The four canonical limits of $H_n(q)$**

| Limit | Categorical content | Pairing via bar |
|-------|---------------------|-----------------|
| **$q = 1$** (classical) | Lusztig canonical basis / KL polynomials | self-paired (bar fixes $q = 1$) |
| **$q = q_0$** (aether) | full Hecke at the framework's calibration point | bar-paired with $q = q_0^{-1}$ |
| **$q \to 0$** (Kashiwara) | crystal basis, 0-Hecke quotient | bar-paired with $q \to \infty$ (this proposition) |
| **$q \to \infty$** (reverse limit) | reverse crystal | bar-paired with $q \to 0$ |

**Significance**

If matter is identified with Kashiwara crystal fixed points (at $q \to 0$), antimatter corresponds to reverse-crystal fixed points (at $q \to \infty$), and the bar involution swaps them. This gives a structural source for matter-antimatter conjugation orthogonal to the colour-tube charge-conjugation action of [Charge conjugation $C$ as the color-sheet flavor-swap $u \leftrightarrow \bar u$, $d \leftrightarrow \bar d$](../nuclear-interactions/c-from-color-flavor-swap.md).

**Diagnostics**

- **GB filtration level**: same as the Kashiwara crystal at $q \to 0$.
- **Jet order**: $h^0$.
- **Bar-symmetry status**: bar-paired by construction.
