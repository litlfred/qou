*The knot operator energy $E(\lambda, q) = |u_\lambda(q)|$ ([knot operator energy](#def:knot-operator-energy)) is **uniquely determined** by:*

1. *the partition $\lambda \vdash k$ (a classical Young diagram — $q$-independent indexing),*
2. *the :refterm[aether deformation parameter]{#aether-parameter} $q$ in the generic locus,*
3. *the choice of absolute value $|\cdot|_v$ on $R$ (archimedean or non-archimedean).*

*Uniqueness holds up to equivalence of absolute values: if $|\cdot|_{v'} = |\cdot|_v^{\,s}$ with $s > 0$, the energies satisfy $E_{v'}(\lambda, q) = E_v(\lambda, q)^{s}$; in particular they are equal for the normalised representative of the equivalence class.*

**Proof.** *By [knot operator energy](#def:knot-operator-energy), the shadow price is given in closed form by $u_\lambda(q) = w_\lambda(q)/d_\lambda(q) - 1/[k]_q!$ with $w_\lambda(q) = d_q(\lambda)^2/[k]_q!$ and $d_\lambda(q) = \dim_q V_\lambda$, so it is a single element of $R$ determined by $\lambda \vdash k$ and $q$ in the generic locus, where $[k]_q!$ and $d_\lambda(q)$ are invertible. No uniqueness of LP dual optima is used; dual optimal solutions need not be unique in general, and the definition fixes this one. Hence $E(\lambda, q) = |u_\lambda(q)|_v$ is determined by $\lambda$, $q$ and $|\cdot|_v$. Equivalent absolute values are related by $|\cdot|_{v'} = |\cdot|_v^{\,s}$ for some $s > 0$, so the energies they yield are related by $E_{v'} = E_v^{\,s}$; and over $\mathbb{Q}$ every non-trivial absolute value is equivalent to the real one or to a $p$-adic one by Ostrowski's theorem. For $R \in \{\mathbb{R}, \mathbb{Q}_p\}$ the base ring fixes the canonical choice; $\mathbb{F}_p$ carries only the trivial absolute value, as recorded in the definition.*
