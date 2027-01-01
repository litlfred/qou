**Conditional on the electroweak sector-selection postulate.**

*Let $R$ be a field with $\tfrac{1}{2} \in R$, and let $\sigma$ be the [spin involution](#def:spin-involution), acting on the two-dimensional sym/alt block of the [electroweak Hoefsmit cells](#meqou-foundations:thm:hoefsmit-ew-cell-content) as the swap $\sigma(x, y) = (y, x)$. Assume the following sector-selection postulate:*

- *Each electroweak carrier $c$ lies in either the $\sigma$-even sector $A_+$ or the $\sigma$-odd sector $A_-$, with $H \in A_+$ (the [self-dual Higgs carrier](#prop:self-dual-higgs-real-volume)) and $W^\pm, Z \in A_-$.*
- *Each carrier $c$ has eigenvalue $a_c = q^{2k} \in R^\times$ satisfying $a_c^2 \neq 1$, and $a_{W^-} = a_{W^+}^{-1}$ (so $W^-$ carries the $\sigma$-image of $W^+$).*

*For each carrier $c$, define its sector vector $v_c$ as the $\sigma$-even projection of $(a_c, a_c^{-1})$ when $c \in A_+$ and its $\sigma$-odd projection when $c \in A_-$. Set the sector label $2s(c) = 0$ if $\sigma v_c = v_c$ and $2s(c) = 2$ otherwise, and set the charge $Q(c) = \mathrm{skew}(v_c)$, where $\mathrm{skew}(x, y) = x - y$. Then*

$$
  2s(H) = 0, \qquad 2s(W^\pm) = 2s(Z) = 2,
$$
$$
  Q(H) = 0, \qquad Q(W^+) \neq 0, \qquad Q(W^-) = -Q(W^+).
$$

*Both the sector label and the charge are computed directly from the action of $\sigma$ on the sector vectors $v_c$.*

**Scope of the sector label.** The quantity $2s$ is a two-valued sector label of the model, called "spin" because $A_+$ is read as scalar and $A_-$ as vector; it is not a computation of Lorentz spin. The spaces $A_\pm$ are the two one-dimensional $\mathbb{Z}/2$-eigenspaces of $\sigma$, not spin multiplets.

**Relation to weak isospin.** The theorem does not assign weak isospin. As the charged components of [the weak triplet](#def:w-boson), $W^\pm$ carry weak isospin $\pm 1$, whereas the label below belongs to the involution $\sigma$. The tabulated values $2T_3(W^\pm) = \pm 1$ and $2T_3(Z) = 2T_3(H) = 0$ (giving doublet values $T_3(W^\pm) = \pm\tfrac12$ for the [spin involution](#def:spin-involution), rather than triplet values $\pm 1$) are recorded rather than derived from $\sigma$. They cannot be written as an affine function $\lambda Q + \mu$ of $Q$: the $H$ row forces $\mu = 0$, the $Z$ row forces $\lambda = 0$ because $Q(Z) \neq 0$, and the $W^+$ row then fails. The normalised charge $Q(c)/Q(W^+)$ takes the values $1, -1, 0$ on $W^+, W^-, H$ and a nonzero value on $Z$. Over an ordered field with $a_{W^+}, a_Z > 1$, the involution rule ($2T_3 = 0$ on $A_+$ and $2T_3 = \pm 1$ on $A_-$, with sign matching $Q$) yields $2T_3(H) = 0$, $2T_3(W^\pm) = \pm 1$, and $2T_3(Z) = 1$, matching the table everywhere except at $Z$. Under that rule, $T_3(H) = 0$ follows from $H \in A_+$ rather than entering as an input.

**Weinberg mixing and neutrality.** Because $Z \in A_-$, $\sigma$-parity alone forces $Q(Z) \neq 0$, and a linear orthogonal rotation does not eliminate this for a linear charge. Writing $Z = cW^3 - sB$ and $\gamma = sW^3 + cB$ with $c^2 + s^2 = 1$, and extending $Q$ linearly from $x = Q(W^3)$ and $y = Q(B)$, gives $Q(Z)^2 + Q(\gamma)^2 = x^2 + y^2$. Hence $Q(Z) = Q(\gamma) = 0$ holds only when $x = y = 0$. If $W^3$ and $B$ are $\sigma$-odd sector vectors with non-degenerate eigenvalues (as the $\sigma_5^8$ grading places $B$), then $x \neq 0$ and no mixing angle makes both $Z$ and $\gamma$ neutral.

**Comparison with the Standard Model.** In the Standard Model, $W^3$ and $B$ both carry zero electric charge, so $Z$ and $\gamma$ are neutral before and after mixing. In addition, the model value $T_3(H) = 0$ differs from the Standard Model value $T_3 = -\tfrac{1}{2}$ for the neutral component of the Higgs doublet.
