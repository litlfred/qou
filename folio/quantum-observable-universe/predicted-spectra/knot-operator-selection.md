**Proposition (knot operator selection: the demand–supply pairing).**
*Let $H_3(q)$ be the Hecke algebra on three strands at a real parameter $q$, with the canonical Markov trace $\mathrm{tr}_M$ at $z = q^3/(q^2+1)$ and the normal-form basis $\{b_i\} = \{1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0\}$, whose elements are read as the channels $\gamma, \sigma_0, \sigma_1, L_+, L_-, e^-$. For a state $K = \sum_i c_i b_i$, positive coefficients $c_i > 0$ are supply (channels the state provides) and negative coefficients $c_i < 0$ are demand (channels the state requires from its partner). Let $G_{ij} = \mathrm{tr}_M(b_i b_j)$ be the Gram matrix of the :refterm[Frobenius pairing]{#frobenius-pairing} $\langle K_1, K_2 \rangle_F = \mathrm{tr}_M(K_1 \cdot K_2)$. Then:*

1. *$\det G = 0$ for every real $q$: the pairing is degenerate.*
2. *Its radical $\ker G$ is exactly the line spanned by the $q$-antisymmetriser $v = (-q^3, q^2, q^2, -q, -q, 1) \neq 0$, so the pairing descends to a non-degenerate pairing on $H_3(q)/\mathrm{rad}$.*
3. *A :refterm[demand profile]{#demand-profile} $c$ admits a supply $x$ with $Gx = c$ if and only if $c$ is orthogonal to $v$; a demand profile with nonzero radical component admits no supply at all.*
4. *Two supplies for the same demand differ by a multiple of $v$: the supply is unique modulo the radical.*

The channel decomposition of the mediating endomorphism and the multi-channel reading of pair production, which use the same Wedderburn decomposition, are in [the multi-channel remark](#rem:knot-operator-selection-multichannel).
