The plan is to take a positive word apart one crossing at a time, in such a way that every term that appears has a positive leading coefficient. Then nothing cancels, and the degree can be read off by counting. Only the braid relations, the quadratic relation, $\mathrm{tr}_M(1) = 1$ and the Markov property are used. That a trace with these properties exists on every number of strands is the theorem of Ocneanu \cite{jones1987}.

*A word can always be shortened.* Let $w$ be a positive word whose largest letter is $\sigma_k$. Braid moves alone, which do not change the number of letters, can bring $w$ to a form that contains a square $\sigma_i\sigma_i$, or that contains $\sigma_k$ only once. Suppose $\sigma_k$ occurs twice, and take two neighbouring occurrences, $\sigma_k\,u\,\sigma_k$, where $u$ uses smaller letters only. By induction on $k$, either $u$ can be brought to contain a square, and the claim holds, or $\sigma_{k-1}$ occurs in it at most once. If it does not occur, every letter of $u$ commutes with $\sigma_k$, and the two $\sigma_k$ meet in a square. If it occurs once, write $u = a\,\sigma_{k-1}\,b$, where $a$ and $b$ commute with $\sigma_k$. Then
$$
  \sigma_k\,a\,\sigma_{k-1}\,b\,\sigma_k = a\,\sigma_k\sigma_{k-1}\sigma_k\,b = a\,\sigma_{k-1}\sigma_k\sigma_{k-1}\,b,
$$
which has one $\sigma_k$ fewer. Repeating this proves the claim.

*The degree.* By induction on the length $\ell$, the trace $\mathrm{tr}_M(T_w)$ has degree $\ell$ and a positive leading coefficient. The empty word has trace $1$. If $w$ contains a square, then $T_i^2 = hT_i + 1$ with $h = q - q^{-1}$ gives
$$
  \mathrm{tr}_M(T_w) = h\,\mathrm{tr}_M(T_{w'}) + \mathrm{tr}_M(T_{w''}),
$$
where $w'$ has $\ell - 1$ letters and $w''$ has $\ell - 2$. The first term has degree $1 + (\ell - 1) = \ell$ and the second only $\ell - 2$, so the sum has degree $\ell$ and the leading coefficient of the first term. If the largest letter occurs once, the Markov property removes it: $\mathrm{tr}_M(T_w) = z\,\mathrm{tr}_M(T_{w'})$ with $\ell - 1$ letters in $w'$. Since $z = q^3/(q^2+1)$ has degree $1$ and positive leading coefficient, the degree is again $\ell$. In this way the degree of every positive word is its crossing count, and minimising one over $F$ is minimising the other.

*Least trace is a different rule.* By the Markov property $\mathrm{tr}_M(T_1) = z$ and $\mathrm{tr}_M(T_1 T_2) = z^2$. If $q > 0$ and $q^3 < q^2 + 1$, then $0 < z < 1$, so $0 < z^2 < z$. $\square$
