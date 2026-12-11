**Conditional on the [Kashaev–Murakami–Murakami volume conjecture](#conj:kashaev-volume-conjecture).**
*Let $(\mathbf{C}, A, \tau)$ be a QOU with fibre functor $\tau$, and let $\beta \in B_n$ be a **braid**, with image $\rho(\beta) \in H_n(R, q)$ and closure $K_\beta$. Assume the computation rule of the [archimedean realization functor](#def:archimedean-realization-functor) for $\beta$: $\tau_{\mathrm{arch}}$ evaluates the algebraic quantum volume $\mathrm{Vol}_q(\beta)$ as the Kashaev limit of $K_\beta$,*

$$
  \tau_{\mathrm{arch}}\bigl(\mathrm{Vol}_q(\beta)\bigr) \;=\; 2\pi \lim_{N\to\infty} \frac{\log\lvert J_N(K_\beta)\rvert}{N}.
$$

*Then the real-valued knot volume $\mathrm{Vol}(K_\beta)$ factors through $\tau$:*

$$
  \mathrm{Vol}(K_\beta)
  \;=\;
  \tau_{\mathrm{arch}}\bigl(\mathrm{Vol}_q(\beta)\bigr)
  \;=\;
  (\pi_\infty \circ \tau)\bigl(\mathrm{Vol}_q(\beta)\bigr).
$$


The quantifier is over braids $\beta \in B_n$, not general elements of $H_n(R,q)$. The quotient homomorphism $\rho : B_n \to H_n(R,q)$ is neither injective nor surjective, and a Hecke element outside $\rho(B_n)$ has no link closure, so the statement assigns no volume to such an element. In particular, the linear combinations $c\,\sigma_g + d\,\mathbf{1}$ are general Hecke elements rather than braids, and their volume is $0$.

**Remark (no other route).** On the :refterm[algebraic quantum volume]{#algebraic-quantum-volume}, $\tau_{\mathrm{arch}}$ coincides with $\mathcal{R}_{\mathrm{top}} = \pi_\infty \circ \chi_{\mathrm{top}}$. The reading of this is that the fibre functor $\tau$ is the only bridge to the laboratory continuum, so that there is no other archimedean route to $\mathrm{Vol}(K_\beta)$. That exclusivity is an interpretation, not part of the proposition, and it is not proved.

**Sketch (conditional).**
The conjectural hypothesis is the Kashaev–Murakami–Murakami volume conjecture: the hyperbolic volume of the closure equals the Kashaev limit of the colored Jones polynomial ([Kashaev–Murakami–Murakami volume conjecture](#conj:kashaev-volume-conjecture)). The computation rule, assumed in the statement, evaluates $\tau_{\mathrm{arch}}$ on the algebraic quantum volume $\mathrm{Vol}_q(\beta)$ as exactly the Kashaev limit. Conditional on the conjecture, the two identifications compose to $\mathrm{Vol}(K_\beta) = \tau_{\mathrm{arch}}(\mathrm{Vol}_q(\beta))$ — this composition is the proved step, with the Kashaev identification taken as a hypothesis rather than asserted.
