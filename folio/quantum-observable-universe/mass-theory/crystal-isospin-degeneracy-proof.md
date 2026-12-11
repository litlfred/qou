**Argument sketch.** The crystal-limit character $\chi^\lambda_{\mathrm{crystal}}(\sigma)$
on a single Hecke generator $\sigma$ is, by
[crystal-graph realisation](#conj:crystal-graph-realization),
the trace of the signed-permutation action

$$
  \sigma_i : T \;\longmapsto\; \mathrm{sign}(\rho_T(i)) \cdot T,
  \qquad \rho_T(i) := c(T(i+1)) - c(T(i))
$$

on the standard-Young-tableaux basis $\mathrm{SYT}(\lambda)$, where
$c(\cdot)$ is the cell content
([content scaling](#prop:content-scaling-correspondence)).
The crystal model takes $\sigma_i^{-1}$ to act by the same sign on
the same line:

$$
  \sigma_i^{-1} : T \;\longmapsto\; \mathrm{sign}(\rho_T(i)) \cdot T
  \;=\; \sigma_i \cdot T
$$

acting on the same SYT eigenline.  This is an input of the model
(the $\lvert i\rvert$ reduction in the crystal computation), not a
consequence of the Hecke relation, and it is the only property of
the model used below: every letter $\sigma_i^{\pm1}$ acts diagonally
on the SYT basis, and its eigenvalue on $T$, namely
$\mathrm{sign}(\rho_T(i))$, depends on $i$ but not on the exponent
$\pm1$.  (In $H_n(q)$ itself the situation is different: at generic
$q$ the relation $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ gives
$\sigma_i^{-1} = \sigma_i - (q - q^{-1})$, so $\sigma_i$ and
$\sigma_i^{-1}$ have eigenvalues $\{q, -q^{-1}\}$ and
$\{q^{-1}, -q\}$, and in the seminormal form $\sigma_i$ mixes $T$
with $s_i T$; the relation cannot be specialised at $q = 0$.)
For any fixed $T \in \mathrm{SYT}(\lambda)$, the
eigenvalue product along a braid word

$$
  \mu^\lambda_T(\beta) \;:=\; \prod_{\ell \,\in\, \beta} \mathrm{eigval}_T(\ell)
$$

is therefore unchanged under $\beta \to \beta'$, since each factor is.  Note that
$\mu^\lambda_T$ is *not* the character $\chi^\lambda$ — it is the
eigenvalue product *on the line through $T$*; the character is the
trace

$$
  \chi^\lambda_{\mathrm{crystal}}(\beta) \;=\; \sum_{T \in \mathrm{SYT}(\lambda)}
      \mu^\lambda_T(\beta).
$$

The trace is *not* multiplicative in $\beta$, but it is a sum of
sign-flip-invariant per-eigenline contributions, so

$$
  \chi^\lambda_{\mathrm{crystal}}(\beta_A)
    \;=\; \sum_{T \in \mathrm{SYT}(\lambda)} \mu^\lambda_T(\beta_A)
    \;=\; \sum_{T \in \mathrm{SYT}(\lambda)} \mu^\lambda_T(\beta_A')
    \;=\; \chi^\lambda_{\mathrm{crystal}}(\beta_A')
$$

per partition.  Summing against the (sign-independent) Plancherel
weight $w_\lambda(q = 1) = (f^\lambda)^2 / (3A)!$ yields the claim.

**Conditional corollary (disjoint-product convention).**
*Suppose tritium and helium-3 are presented by the simplified
disjoint-product words*

$$
  \tilde\beta_T = \sigma_1\sigma_2\sigma_1^{-1}\sigma_4\sigma_5^{-1}\sigma_4
              \sigma_7\sigma_8^{-1}\sigma_7,
  \qquad
  \tilde\beta_{{}^3\mathrm{He}} = \sigma_1\sigma_2\sigma_1^{-1}\sigma_4\sigma_5\sigma_4^{-1}
              \sigma_7\sigma_8^{-1}\sigma_7
$$

*(differing only at positions $5$ and $6$ by paired inversion).
Then*

$$
  S_{\mathrm{crystal}}(\tilde\beta_T) \;=\; S_{\mathrm{crystal}}(\tilde\beta_{{}^3\mathrm{He}}).
$$

**Caveat — this corollary is *not* a statement about physical
${}^3\mathrm{H}$ vs. ${}^3\mathrm{He}$.** Under the
$\bowtie_K$-coupled convention,
${}^3\mathrm{H}$ has interface types $(pn{=}\bowtie_K,\;nn{=}\sigma^{-1})$
while ${}^3\mathrm{He}$ has $(pp{=}\sigma,\;pn{=}\bowtie_K)$ — the
words differ in *interface type*, not just generator signs, so the
sign-flip statement does not apply directly.  The
disjoint-product words
erase this isospin asymmetry. $\square$
