**Item 1: components.** The components of a closed braid are the cycles of its permutation \cite{lickorish1997}. The generator $\sigma_1 \in B_2$ maps to the transposition $s = (0\,1)$ of $S_2$, so $\sigma_1^{\,n}$ maps to $s^n$. Since $s^2 = 1$, this is the identity when $n$ is even, giving two cycles, and $s$ itself when $n$ is odd, giving one.

**Item 2: the Conway polynomial.** At a crossing of $T(2,n+2)$, the skein triple consists of $L_+ = T(2,n+2)$, $L_- = T(2,n)$ (the crossing changed, after which a cancelling pair $\sigma_1 \sigma_1^{-1}$ is removed) and $L_0 = T(2,n+1)$ (the crossing smoothed, which deletes one letter of the word). The Conway polynomial is the link invariant with $\nabla(\text{unknot}) = 1$ and the skein relation $\nabla(L_+) - \nabla(L_-) = z\,\nabla(L_0)$, and it vanishes on split links \cite{lickorish1997}. The skein relation therefore gives

$$
  \nabla_{n+2} = z\,\nabla_{n+1} + \nabla_n, \qquad \nabla_0 = 0, \quad \nabla_1 = 1,
$$

because $T(2,0)$ is the two-component unlink and $T(2,1)$ is the unknot. By induction $\nabla_{n+1}$ is monic of degree $n$: the term $z\nabla_{n+1}$ is monic of degree $n+1$, and $\nabla_n$ has degree $n - 1 < n + 1$ (or is $0$), so it cannot change the leading term. Running the recursion up to $n = 8$ gives $z^7 + 6z^5 + 10z^3 + 4z$.

**Item 3: the genus.** *Upper bound.* Seifert's algorithm \cite{seifert1935} applied to the closed braid $\widehat{\sigma_1^{\,n}}$ produces one Seifert circle for each strand and one twisted band for each crossing. That is $2$ discs and $n$ bands, a connected surface with $\chi = 2 - n$. For $n = 2k$ it has $\mu = 2$ boundary components by item 1, so $2 - 2g - \mu = 2 - 2k$ gives $g = k - 1$.

*Lower bound.* If $S$ is any connected Seifert surface of a link $L$ with $\mu$ components, then $S$ has a Seifert matrix $V$ of size $2g(S) + \mu - 1$, and $\nabla_L(t^{1/2} - t^{-1/2}) = \det(t^{1/2}V - t^{-1/2}V^{\mathsf T})$ \cite{lickorish1997}. The right side is a polynomial of degree at most $2g(S) + \mu - 1$ in $z = t^{1/2} - t^{-1/2}$. For $T(2,2k)$, item 2 gives degree $2k - 1$, so $2g(S) + 1 \ge 2k - 1$, that is $g(S) \ge k - 1$.

The two bounds meet, so the Seifert genus of $T(2,2k)$ is $k - 1$, attained by the braid surface. This agrees with the general fact that Seifert's algorithm is genus-minimising on homogeneous, in particular positive, braids \cite{cromwell1989}. For $k = 4$ the surface has $\chi = 2 - 8 = -6$ and genus $3$.
