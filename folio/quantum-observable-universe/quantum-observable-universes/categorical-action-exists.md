Let $R$ be a commutative ring and $M$ a free $R$-module with a finite basis $(b_i)_{i \in I}$ and dual basis $(b_i^\vee)_{i \in I}$ of $M^\vee = \mathrm{Hom}_R(M, R)$; for instance a finite-rank free fibre $\tau(W) \cong R^n$ of the transcribed model of a :refterm[quantum observable universe]{#quantum-observable-universe} $(\mathbf{C}, A, \tau)$. Take $\mathrm{coev}_M \colon R \to M \otimes_R M^\vee$, $1 \mapsto \sum_{i \in I} b_i \otimes b_i^\vee$, the transposition $\mathrm{swap} \colon M \otimes_R M^\vee \to M^\vee \otimes_R M$, and the evaluation $\mathrm{ev}_M \colon M^\vee \otimes_R M \to R$, $f \otimes m \mapsto f(m)$. Then for every $R$-linear endomorphism $\Phi$ of $M$ the :refterm[categorical action]{#categorical-action} composite

$$
  \mathfrak{S}_\Phi
  = \mathrm{ev}_M \circ \mathrm{swap} \circ (\Phi \otimes \mathrm{id}_{M^\vee}) \circ \mathrm{coev}_M
$$

is the scalar $\mathrm{tr}_R(\Phi) \in R$, the module trace of $\Phi$. In particular $\mathfrak{S}_\Phi$ does not depend on the chosen basis.
