Write $\Phi_g(m) = \sum_i f_i \otimes g(e_i m)$ and $g_\Phi = (\lambda \otimes \mathrm{id}_N) \circ \Phi$. Both assignments are $R$-linear. Three things need checking: $\Phi_g$ is twisted equivariant, and the two composites are identities.

*$\Phi_g$ is twisted equivariant.* Fix $a$ and $m$. Expanding $e_i a$ by the second dual-basis identity gives $e_i a = \sum_j \lambda(f_j e_i a)\,e_j$, so
$$
  \Phi_g(a m) = \sum_i f_i \otimes g(e_i a m) = \sum_j \Bigl(\sum_i \lambda(f_j e_i a)\,f_i\Bigr) \otimes g(e_j m).
$$
The twist relation, applied to $\nu^{-1}(a)$ and $f_j e_i$, gives $\lambda(f_j e_i a) = \lambda(\nu^{-1}(a) f_j e_i)$, and then the first dual-basis identity collapses the inner sum to $\nu^{-1}(a) f_j$. What remains is $\sum_j \nu^{-1}(a) f_j \otimes g(e_j m) = (\nu^{-1}(a) \otimes 1)\,\Phi_g(m)$.

*From $g$ and back.* $g_{\Phi_g}(m) = \sum_i \lambda(f_i)\,g(e_i m) = g\bigl(\bigl(\sum_i \lambda(f_i)\,e_i\bigr) m\bigr) = g(m)$, because the second dual-basis identity at $a = 1$ gives $\sum_i \lambda(f_i)\,e_i = 1$.

*From $\Phi$ and back.* By twisted equivariance, $\Phi(e_i m) = (\nu^{-1}(e_i) \otimes 1)\,\Phi(m)$, so $\Phi_{g_\Phi}(m) = \sum_i f_i \otimes (\lambda \otimes \mathrm{id})\bigl((\nu^{-1}(e_i) \otimes 1)\,\Phi(m)\bigr)$. It suffices to show that $\sum_i f_i \otimes (\lambda \otimes \mathrm{id})((\nu^{-1}(e_i) \otimes 1) z) = z$ for every $z \in A \otimes_R N$, and by additivity for $z = y \otimes n$. There the left side is $\sum_i \lambda(\nu^{-1}(e_i)\,y)\,f_i \otimes n$. The twist relation turns $\lambda(\nu^{-1}(e_i)\,y)$ into $\lambda(y\,e_i)$, and the first dual-basis identity gives $\sum_i \lambda(y e_i)\,f_i = y$.

*Part 2.* If $\lambda$ is symmetric, the identity automorphism satisfies the twist relation, and twisted equivariance with $\nu = \mathrm{id}$ is $A$-linearity.

*Naturality.* Let $u \colon M' \to M$ be $A$-linear and $w \colon N \to N'$ be $R$-linear. If $\Phi$ is twisted equivariant, so is $(\mathrm{id}_A \otimes w) \circ \Phi \circ u$, because $u$ commutes with the action on $M$ and $\mathrm{id}_A \otimes w$ commutes with left multiplication on the first factor. Since $(\lambda \otimes \mathrm{id}) \circ (\mathrm{id}_A \otimes w) = w \circ (\lambda \otimes \mathrm{id})$, it corresponds to $w \circ g_\Phi \circ u$.

*Part 3.* The map is $\nu \otimes \mathrm{id}_N$, with inverse $\nu^{-1} \otimes \mathrm{id}_N$. It sends $\nu^{-1}(a)\,y \otimes n$ to $\nu(\nu^{-1}(a)\,y) \otimes n = a\,\nu(y) \otimes n$, because $\nu$ is multiplicative.
