*Let $\beta \in H_3(R, q)$ be a confined nuclear braid built from crossing operators at generators $\sigma_{i_k}$. With the Wedderburn weights $W_\lambda = w_\lambda = d_q(\lambda)^2/[3]_q!$, the Wedderburn-Artin decomposition separates each crossing's contribution into three channels:*

$$
  \hat{V}(c, d)
  = W_{\mathrm{sym}} \cdot \chi_{\mathrm{sym}}(c, d)
  + W_{\mathrm{std}} \cdot \chi_{\mathrm{std}}(c, d)
  + W_{\mathrm{alt}} \cdot \chi_{\mathrm{alt}}(c, d).
$$

*Under this equal-weight convention ($W_{\mathrm{sym}} = W_{\mathrm{alt}}$), the symmetric and alternating characters have opposite signs on the proton-neutron crossing and cancel in the weighted sum, leaving only the standard-representation contribution:*

$$
  \hat{V}_{\mathrm{pn}}
  = W_{\mathrm{std}} \cdot \Bigl(z - \frac{h_{\mathrm{A}}}{2}\Bigr).
$$

*The cancellation uses $W_{\mathrm{sym}} = W_{\mathrm{alt}}$ and fails for the Markov weights $y_\lambda$ at $z = q^3/(q^2+1)$, where $y_{(1,1,1)} = 0 \neq y_{(3)}$.*

Two further statements are not part of the proposition. First, the 2-dimensional standard representation produces non-commuting cross-channel terms between adjacent generators, which are expected to give the Markov-weighted pair interaction term $\delta_{\times}$; this is pending. Second, for an $A$-nucleon system built through quark, nucleon and nuclear jet levels, one would like the total knot factor to be the product of the character ratios across all levels; the next paragraphs show that this product is not defined as written.

**The three levels are not in one convention**

The product "across all levels" needs the three character ratios to be ratios of
the *same* functional. They are not. The quark and nucleon levels use Markov
traces with weights $y_\lambda$ at $z = q^3/(q^2+1)$ (Wenzl level $r = 2$), which admit only
$\le 2$-row shapes. The nuclear-jet level uses the conjectural classical-limit jet weight
$w_\lambda = \dim_q(\lambda)^2/[n]_q!$
summed over **all** partitions, and those two weight systems form
[distinct families on every stratum](#prop:wedderburn-weight-canonical). On $H_3$:

| $\lambda$ | $y_\lambda$ (D) | $w_\lambda$ |
|---|---:|---:|
| $(3)$ | $0.505404226503931$ | $0.163383228056257$ |
| $(2,1)$ | $0.247297886748035$ | $0.660673773661173$ |
| $(1,1,1)$ | $0$ | $0.163383228056257$ |

$\sum_\lambda \dim(\lambda)\,y_\lambda = 1$ exactly, as a normalised trace must;
$\sum_\lambda w_\lambda = 0.98744$ at $q_0$. The $(1,1,1)$ row is
structural: $z = q^3/(q^2+1)$ is the $\mathfrak{sl}_2$ point of the Ocneanu family,
so $y_\lambda = 0$ once $\lambda$ has more than two rows, while $w$ is a
ratio of positive quantum integers. **The jet measure charges a block the Markov
trace annihilates.**

The two disagree about the $pn$ bond in particular, and not by a rescale: the
single interface letter traces to $z + d_{pn} = 0.508229789376739$ under
$y$, and to $0.000071511999729$ under $w$ (a factor of $7107$), because
$w$ weights the two blocks equally and $d_{pn}$ is their midpoint up to
$\delta$, making $pn$ its near-null vector.

The three-level product is therefore not evaluable as written.
