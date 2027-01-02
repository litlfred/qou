The descent projection goes down to level $n$, applies the descended integrand there, and comes back up. A trace does not see a change of basepoint along such a round trip: moving the final step $r_n$ round to the front leaves the trace unchanged, and in front it meets $\ell_n$, which it undoes. So the trace at level $n+1$ collapses to a trace at level $n$.

In detail, put $f = \ell_n \circ \mathfrak{d}_{n+1}(\alpha) \colon A_n \to A_{n+1}$. Then $\hat{\tau}_n(\alpha) = f \circ r_n$, first $r_n \colon A_{n+1} \to A_n$ and then $f$. For linear maps between finite free modules over a commutative ring the trace is cyclic, $\mathrm{tr}(f \circ r_n) = \mathrm{tr}_n(r_n \circ f)$, even though $f \circ r_n$ and $r_n \circ f$ live on different modules. Now $r_n \circ f = (r_n \circ \ell_n) \circ \mathfrak{d}_{n+1}(\alpha) = \mathfrak{d}_{n+1}(\alpha)$, because $r_n \circ \ell_n$ is the identity. Hence

$$
  \mathrm{tr}\bigl(\hat{\tau}_n(\alpha)\bigr)
  =
  \mathrm{tr}_n\bigl(r_n \circ \ell_n \circ \mathfrak{d}_{n+1}(\alpha)\bigr)
  =
  \mathrm{tr}_n\bigl(\mathfrak{d}_{n+1}(\alpha)\bigr).
$$

Nothing about $\alpha$ is used beyond its being an endomorphism of $A_{n+1}$; in particular the argument needs no order or norm on $R$. Under hypothesis (D) one substitutes $\alpha_0$ for $\mathfrak{d}_{n+1}(\alpha)$ in the right-hand side, which gives the second claim. Hypothesis (D) asks that compressing by $r_n$ and $\ell_n$ commute with $(\int_A \otimes \mathrm{id}) \circ \Delta$; when the retraction is a ring homomorphism this is a condition on the two Frobenius forms, that their densities correspond ([criterion](#prop:descended-integrand-density)). $\square$
