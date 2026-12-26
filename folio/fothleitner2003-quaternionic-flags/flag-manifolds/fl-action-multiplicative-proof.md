Straightforward. $\square$

> **Erratum E5.1.** Gap: the proof is left as "straightforward". Also, left multiplication does not descend to the coset space $\Sigma\backslash\mathrm{Sp}(n)$; the action meant is right multiplication, $\Sigma h\cdot g := \Sigma hg$, and Definition 5.2 is read for a right action: $\aleph(y\cdot g)=\beta_{g*}\aleph(y)+\beta_{y*}\kappa(g)$ with $\beta_g(y)=y\cdot g$ and $\beta_y(g)=y\cdot g$. The proof below supplies the argument.

**Proof (this edition, erratum E5.1).** Write $p\colon\mathrm{Sp}(n)\to\Sigma\backslash\mathrm{Sp}(n)$, $h\mapsto\Sigma h$, and $L_g$, $R_g$ for left and right translation by $g$. By [Proposition 5.1](#prop:fl-bruhat-quatrisson-flag), $\aleph$ is the descent of $\kappa$: $\aleph(p(h))=p_*\kappa(h)$ for every $h\in\mathrm{Sp}(n)$, and the right side depends only on $p(h)$.

Fix $y=p(h)$ and $g\in\mathrm{Sp}(n)$. Since $p(h'g)=p(h')\cdot g$ and $p(hg')=y\cdot g'$ for all $h',g'$, the two translation maps of the action factor through $p$:
$$
\beta_g\circ p=p\circ R_g,\qquad \beta_y=p\circ L_h .
$$
By [Lemma 5.3](#lem:fl-kappa-multiplicative), $\kappa(hg)=L_{h*}\kappa(g)+R_{g*}\kappa(h)$. Apply $p_*$:
$$
\aleph(y\cdot g)=\aleph(p(hg))=p_*\kappa(hg)=(p\circ L_h)_*\kappa(g)+(p\circ R_g)_*\kappa(h)=\beta_{y*}\kappa(g)+\beta_{g*}\bigl(p_*\kappa(h)\bigr)=\beta_{y*}\kappa(g)+\beta_{g*}\aleph(y).
$$
This is the multiplicativity identity of Definition 5.2 for the action, with respect to $\kappa\oplus\aleph$. $\square$

Lean: `FothLeitner2003.FlagManifold.prop_5_4` proves this for every $n$, on the Lie group $\mathrm{Sp}(n)$ and the manifold $\Sigma\backslash\mathrm{Sp}(n)$, with the derivatives of the translations and of the action. The charts of $\mathrm{Sp}(n)$ are Cayley transforms, and those of $\Sigma\backslash\mathrm{Sp}(n)$ come from a local slice of $\Sigma$ (`UnitaryLie.Expectation.exists_slice`). The descent of $\kappa$ is part of the statement: $\kappa$ vanishes on $\Sigma$ because $\mathrm{Ad}_\sigma\Lambda=\Lambda$, so $p_*\kappa(h)$ depends only on $p(h)$. For $n\ge3$ the field $\aleph$ is not quatrisson (erratum E5.4), so Definition 5.2 is read for a $4$-vector field without that condition.
