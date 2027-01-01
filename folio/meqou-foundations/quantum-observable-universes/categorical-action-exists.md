Let $R$ be a commutative ring and $M$ a finitely generated free $R$-module, with dual $M^\vee = \mathrm{Hom}_R(M, R)$; for instance a finite-rank free fibre $\tau(W) \cong R^n$ of the transcribed model of a :refterm[quantum observable universe]{#quantum-observable-universe} $(\mathbf{C}, A, \tau)$. The map $M \otimes_R M^\vee \to \mathrm{End}_R(M)$, $m \otimes f \mapsto (x \mapsto f(x)\,m)$, is a bijection, so there is exactly one element of $M \otimes_R M^\vee$ that it sends to $\mathrm{id}_M$; take $\mathrm{coev}_M \colon R \to M \otimes_R M^\vee$ to send $1$ to that element. Let $\mathrm{swap} \colon M \otimes_R M^\vee \to M^\vee \otimes_R M$ be the transposition and $\mathrm{ev}_M \colon M^\vee \otimes_R M \to R$, $f \otimes m \mapsto f(m)$, the evaluation. Then for every $R$-linear endomorphism $\Phi$ of $M$ the :refterm[categorical action]{#categorical-action} composite

$$
  \mathfrak{S}_\Phi
  = \mathrm{ev}_M \circ \mathrm{swap} \circ (\Phi \otimes \mathrm{id}_{M^\vee}) \circ \mathrm{coev}_M
$$

is the scalar $\mathrm{tr}_R(\Phi) \in R$, the module trace of $\Phi$. For any free generating family $(b_i)_{i \in I}$ of $M$ and dual linear forms $(b_i^\vee)_{i \in I}$ satisfying $b_i^\vee(b_j) = \delta_{ij}$, $\mathrm{coev}_M(1) = \sum_{i \in I} b_i \otimes b_i^\vee$.
