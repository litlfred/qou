*Let $\beta_{\mathrm{Bor}} = (\sigma_0\sigma_1^{-1})^3 \in B_3$. Call a word in
$\sigma_0^{\pm 1}, \sigma_1^{\pm 1}$ pure zero-linking if its permutation is the
identity and each of its three pairwise linking numbers is $0$. Among freely reduced
pure zero-linking words:*

1. *every word of length at most $5$ is empty;*
2. *every word of length $6$ is either the identity of $B_3$ or conjugate in $B_3$ to
   $\beta_{\mathrm{Bor}}$;*
3. *$\beta_{\mathrm{Bor}} \neq 1$ in $B_3$.*

*Proof.* The two conditions are strong together. A trivial permutation means each pair of strands crosses an even number of times, and zero linking means those crossings cancel in sign. A non-trivial word therefore needs several cancelling crossings on each pair, and the question is how short it can be. Only finitely many reduced words have a given length, so this can be settled by listing them, and the list shows why the answer is what it is: at length $6$ every candidate is either a disguised identity or the Borromean word. Items 1 and 2 are a finite check over all reduced words of length at most $6$. At
length $6$ there are $16$ such words. Four of them are $\beta_{\mathrm{Bor}}$, its
cyclic rotation, its mirror and the mirror's rotation; these are conjugate, because
exchanging $\sigma_0 \leftrightarrow \sigma_1$ is conjugation by
$\Delta = \sigma_0\sigma_1\sigma_0$. The other twelve are rotations of
$\Delta\,\Delta'^{-1}$ with $\Delta' = \sigma_1\sigma_0\sigma_1$, which is the identity
by the braid relation. For item 3, the Burau representation at $t = -1$ sends
$\beta_{\mathrm{Bor}}$ to the matrix with rows $(13, 8)$ and $(8, 5)$. This is not the identity matrix, and a representation sends the identity braid to the identity, so $\beta_{\mathrm{Bor}} \neq 1$. $\square$
