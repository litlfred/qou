*Let $R$ be a commutative ring, let $S$ be a finite set of Young diagrams, and for each diagram $\mu$ let $c(\mu) = \sum_{(i,j) \in \mu} (j - i)$ be its total content sum. For any grading $d$, coefficients $\alpha_k \in R$, and per-diagram contributions $m(\mu) \in R$ (such as the [stratified idempotent functional](#prop:orthogonal-idempotent-stratified-functional)):*

1. *(Zero-content split.) Every stratified sum decomposes cleanly into its $c(\mu) = 0$ and $c(\mu) \neq 0$ parts:*

   $$
   \sum_{k=0}^{n-1} \alpha_k \sum_{\substack{\mu \in S \\ d(\mu) = k}} m(\mu)
   = \sum_{k=0}^{n-1} \alpha_k \sum_{\substack{\mu \in S \\ d(\mu) = k,\ c(\mu) = 0}} m(\mu)
   + \sum_{k=0}^{n-1} \alpha_k \sum_{\substack{\mu \in S \\ d(\mu) = k,\ c(\mu) \neq 0}} m(\mu).
   $$
2. *(Transpose closure.) Since $c(\mu') = -c(\mu)$ for the transposed diagram $\mu'$, one has $c(\mu') = 0 \iff c(\mu) = 0$; in particular every self-conjugate diagram ($\mu' = \mu$) has $c(\mu) = 0$.*
3. *(Strict inclusion.) The partition $(6, 3, 2, 2, 2)$ of $15$ satisfies $c(\mu) = 0$ yet is not self-conjugate, having transpose $(5, 5, 2, 1, 1, 1)$.*

For $q > 1$, one has $q^{c(\mu)} - q^{-c(\mu)} = 0$ exactly when $c(\mu) = 0$, so the zero-content part is precisely the stratum on which $(q^{c(\mu)} - q^{-c(\mu)})^2/(q - q^{-1})^2$ vanishes.
