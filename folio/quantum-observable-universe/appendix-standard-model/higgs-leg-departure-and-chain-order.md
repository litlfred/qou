*Let $x$ satisfy $x^2 = 1 + hx$ with $h$ central.*

1. *(One leg.) For every $k$ there is $c$ with $(x^2)^k = 1 + h(kx + hc)$; in particular $x^8 = 1 + h(4x + hc)$.*
2. *(Three legs.) In an algebra over a commutative ring with $h$ a scalar, $(ha_1 + h^2c_1)(ha_2 + h^2c_2)(ha_3 + h^2c_3) = h^3a_1a_2a_3 + h^4r$ for some $r$, and $(k_1s_1)(k_2s_2)(k_3s_3) = k_1k_2k_3\,s_1s_2s_3$ for scalars $k_i$.*
3. *(Chains.) Given crossings $s_i$ that each satisfy $s_i^2 = 1 + hs_i$ (the chain reading of the Lean file), for every list $l$ of indices $\prod_{i \in l}(s_i^8 - 1) = h^{|l|}4^{|l|}\prod_{i \in l}s_i + h^{|l|+1}r$ for some $r$.*

So the connected part $\prod(\sigma^8 - 1)$ of a chain of $d$ Higgs legs is $h^d4^d\prod s_i + O(h^{d+1})$ in $h = q - q^{-1}$; that this leading term is nonzero is not part of the statement. With the term table of [the Higgs Plancherel theorem](#thm:higgs-plancherel-and-spectral-quartic) this gives the $h$-orders $2$ and $4$ of the quadratic and quartic Higgs rows; reading those rows as chains of legs is the premise.
