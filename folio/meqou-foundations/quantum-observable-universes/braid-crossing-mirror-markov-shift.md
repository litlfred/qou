*Let $\beta = \sigma_{i_1}^{\epsilon_1} \cdots \sigma_{i_\ell}^{\epsilon_\ell}$ be a signed braid word on $n \ge 2$ strands with writhe character $e(\beta) = \sum_{k=1}^{\ell} \epsilon_k \in \mathbb{Z}$, and let its **crossing mirror** be $\beta^* = \sigma_{i_1}^{-\epsilon_1} \cdots \sigma_{i_\ell}^{-\epsilon_\ell}$, obtained by reversing every crossing sign at fixed generator order. Let $H_n$ carry the Iwahori--Hecke quadratic relation $\sigma_i^2 = a\,\sigma_i + 1$ over a commutative ring $R$ with $a = q - q^{-1}$, and let $\mathrm{tr}_{a,z}$ be a normalised Markov trace with parameter $z \in R$ \cite{jones1987,kauffman1991,kassel1995}. Then:*

1. *the crossing mirror is an involution, $(\beta^*)^* = \beta$, and it negates the writhe character, $e(\beta^*) = -e(\beta)$;*
2. *whenever $a \neq 0$, the crossing mirror does not preserve $\mathrm{tr}_{a,z}$ at fixed $q$: $\mathrm{tr}_{a,z}(\sigma_0) = z$ whereas $\mathrm{tr}_{a,z}(\sigma_0^{-1}) = z - a$;*
3. *(writhe-normalised mirror law) for every unit $\mu \in R^\times$ satisfying $\mu^2 z = z - a$ and every normalised Markov trace $\mathrm{tr}_{-a,\,z-a}$ with mirrored parameters $(-a, z - a)$,*
   $$
     \mu^{e(\beta^*)}\,\mathrm{tr}_{a,z}(\beta^*) \;\;=\;\; \mu^{-e(\beta)}\,\mathrm{tr}_{-a,\,z-a}(\beta).
   $$

In contrast to the [bar involution](#def:bar-involution) ($\sigma_i \mapsto \sigma_i^{-1}$ together with $q \mapsto q^{-1}$), the crossing mirror holds $q$ fixed and therefore acts on $B_n$ rather than descending as an $R$-linear algebra automorphism of $H_n(q)$ when $2a \neq 0$. Together with letter-order reversal and group inversion $\beta \mapsto \beta^{-1}$, the crossing mirror generates a Klein four-group on signed braid words.
