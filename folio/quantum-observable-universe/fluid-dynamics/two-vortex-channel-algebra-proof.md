The four axioms say that $e_+$ and $e_-$ split the identity into two orthogonal pieces and that $\sigma$ acts on them by $q$ and $-u$. Everything else follows by expanding products and using the axioms to clear the cross terms, so the proof is a short computation in the commutative ring $R$.

*Idempotency.* Multiply the partition of unity by $e_+$: $e_+^2 + e_+e_- = e_+$. Orthogonality removes the second term, so $e_+^2 = e_+$. Multiplying by $e_-$ instead gives $e_-^2 = e_-$ in the same way. Idempotency is therefore a consequence of the axioms, not an extra assumption.

*Spectral square.* Square the spectral form:
$$
  \sigma^2 = (q\,e_+ - u\,e_-)^2 = q^2 e_+^2 - 2qu\,e_+e_- + u^2 e_-^2 = q^2 e_+ + u^2 e_-,
$$
using idempotency for the outer terms and orthogonality for the middle one. Only the partition and orthogonality are used here; the inverse witness is not needed.

*Hecke relation.* Expand the right-hand side with the spectral form, and write $1 = e_+ + e_-$:
$$
  (q - u)\sigma + 1 = (q^2 - qu + 1)\,e_+ + (u^2 - qu + 1)\,e_-.
$$
The inverse witness $qu = 1$ turns the two coefficients into $q^2$ and $u^2$, so the right-hand side equals the spectral square, and $\sigma^2 = (q - u)\sigma + 1$.

These three steps are the Lean theorems `idem_plus`, `idem_minus`, `braiding_sq` and `hecke_relation`, bundled as `channel_algebra`. For the companion ratio identity, multiply $qu = 1$ by $-u$ to get $-u^2 q = -u$, which is $(-q^{-1})/q = -q^{-2}$ with $u$ in place of $q^{-1}$ (`eigenvalue_ratio`). $\square$
