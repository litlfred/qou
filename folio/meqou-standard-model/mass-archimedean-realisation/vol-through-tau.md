**Conditional on the volume conjecture for the closure of the braid ([Kashaev–Murakami–Murakami volume conjecture](#conj:kashaev-volume-conjecture)) and on the computation rule (C) below.**
*Let $(\mathbf{C}, A, \tau)$ be a QOU with fibre functor $\tau$. Let $\beta \in B_n$ be a **braid** with image $\rho(\beta) \in H_n(R, q)$, whose closure $K_\beta$ has a hyperbolic complement of finite volume $\mathrm{Vol}(K_\beta)$. Then this volume factors strictly through $\tau$:*

$$
  \mathrm{Vol}(K_\beta)
  \;=\;
  \tau_{\mathrm{arch}}\bigl(\mathrm{Vol}_q(\beta)\bigr)
  \;=\;
  (\pi_\infty \circ \tau)\bigl(\mathrm{Vol}_q(\beta)\bigr).
$$

*Here (C) is the computation rule of the archimedean realization: $\tau_{\mathrm{arch}}$ evaluates the algebraic quantum volume $\mathrm{Vol}_q(\beta)$ as the Kashaev limit of $K_\beta$, that is, the limit exists and is this value ([Kashaev as archimedean realization](#rem:kashaev-as-archimedean-realization)). The statement assumes (C); it does not prove it.*

*For the Borromean rings, the closure of $\beta = (\sigma_1\sigma_2^{-1})^3$, [the volume conjecture is a theorem](#thm:volume-conjecture-well-posed). So (C) alone gives $\tau_{\mathrm{arch}}(\mathrm{Vol}_q(\beta)) = 8G$, where $G$ is Catalan's constant.*

The quantifier is over braids $\beta \in B_n$, not general elements of $H_n(R,q)$. The homomorphism $\rho : B_n \to H_n(R,q)$ is not surjective. For $q$ not a root of unity it is injective for $n = 2$ ($\sigma$ has eigenvalues $q$ and $-q^{-1}$) and for $n = 3$ (it contains the faithful reduced Burau representation of $B_3$), and for $n \ge 4$ its faithfulness is open. A Hecke element outside $\rho(B_n)$ has no closure as a link, so the statement assigns no volume to such an element. In particular, the linear combinations $c\,\sigma_g + d\,\mathbf{1}$ are general Hecke elements rather than braids, and the statement does not apply to them.

Why $\tau$ is expected to be the only archimedean route is discussed in [the exclusivity remark](#rem:vol-through-tau-exclusivity).
