**Scope.** This proof establishes the second display: each per-crossing factor $1 + \mathrm{sign}(c)\,h$ is one plus the signed difference of the symmetric-channel values of $\sigma$ and $\sigma^{-1}$. It also establishes the structural properties of the product over $\mathrm{pn}$ crossings. It does not derive the first display from the definition of the chirality factor as the normalised Frobenius self-pairing $\tau(\beta\beta^\ast)/\tau(1)$ ([chirality factor](#def:frobenius-self-pairing-chirality)). Here the product over crossings is taken as the per-crossing form of $a_K$, and that identification with the self-pairing remains unproved.

**Idea.** A crossing and its inverse differ in the Hecke algebra by a scalar, and that scalar is $h$. So a positive crossing pushes the identity channel up by exactly $h$ and a negative crossing pushes it down by $h$. Once each crossing contributes an independent factor, the factors multiply along the braid, and the special cases are short computations.

**Step 1: a crossing minus its inverse is $h$.** Work over $R = \mathbb{Z}[q^{\pm 1}]$ at generic $q$. The Hecke relation $(\sigma - q)(\sigma + q^{-1}) = 0$ expands to $\sigma^2 = h\,\sigma + 1$ with $h = q - q^{-1}$. Multiplying by $\sigma^{-1}$ gives $\sigma = h + \sigma^{-1}$, that is
$$
\sigma - \sigma^{-1} = h \cdot \mathbf{1}
$$
as an identity in the algebra, not just in a representation. In the one-dimensional symmetric channel $V_{(3)}$, $\sigma$ acts by $q$, and so $\sigma^{-1}$ acts by $q^{-1}$. Hence
$$
\tau_{\mathrm{sym}}(\sigma) - \tau_{\mathrm{sym}}(\sigma^{-1}) = q - q^{-1} = h,
$$
and swapping the roles of $\sigma$ and $\sigma^{-1}$ gives $-h$. A crossing of sign $s = \pm 1$ therefore contributes $1 + s\,[\tau_{\mathrm{sym}}(\sigma) - \tau_{\mathrm{sym}}(\sigma^{-1})] = 1 + s\,h$. This proves the second display.

The identity $\sigma - \sigma^{-1} = h$ explains why the deviation does not depend on the channel. In the alternating channel the same difference is $-q^{-1} - (-q) = h$. In the two-dimensional standard channel the trace difference is $h - (-h) = 2h$, which is $h$ times the dimension (see the channel table). The value $h$ is therefore forced by the algebra. The choice of the symmetric channel is a normalisation: it is the channel that restricts to the trivial character at $q = 1$. The identity itself does not single it out.

**Step 2: the factors multiply along the braid.** Let $a(\beta) = \prod_c (1 + \mathrm{sign}(c)\,h)$, taken over the $\mathrm{pn}$ crossings of $\beta$. A product over a list is multiplicative under concatenation, so $a(\beta\beta') = a(\beta)\,a(\beta')$ when the crossing lists are joined. The empty braid has $a = 1$.

**Step 3: the closed forms.** A single positive crossing gives $1 + h$. A positive and a negative crossing give $(1+h)(1-h) = 1 - h^2$, and by Step 2 the order does not matter. Then $k$ positive and $k$ negative crossings give $(1+h)^k(1-h)^k = (1-h^2)^k$. These are the values in the isotope table: $1+h$ for one positive $\mathrm{pn}$ crossing, $1-h^2$ for an amphichiral pair, and $(1-h^2)^2$ for two pairs. They follow once the $\mathrm{pn}$ crossing patterns in that table are given. The patterns themselves are inputs here.

**Step 4: the two limits.** At $q = 1$ we have $h = 0$, every factor is $1$, and $a = 1$: in the classical limit there is no chirality. Expanding the product to first order,
$$
a(\beta) = 1 + \Bigl(\sum_{c\ \mathrm{pn}} \mathrm{sign}(c)\Bigr) h + O(h^2),
$$
and the coefficient of $h$ is the writhe of $\beta$ counted over its $\mathrm{pn}$ crossings. This agrees at first order with the [ribbon-twist form](#prop:chirality-writhe-ribbon-derivation) $1 + w\,h + O(h^2)$, with $w$ read as the $\mathrm{pn}$ writhe. The two forms differ only at order $h^2$ and above. ∎
