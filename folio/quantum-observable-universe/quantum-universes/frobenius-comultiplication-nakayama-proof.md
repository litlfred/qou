*Part 1.* $(\mathrm{id} \otimes \lambda)\,\Delta_\lambda(a) = \sum_i \lambda(e_i)\,a f_i = a \sum_i \lambda(1 \cdot e_i)\,f_i = a$, by the first dual-basis identity at $1$. For the other side, the twist relation gives $\lambda(a f_i) = \lambda(f_i\,\nu(a))$, so $(\lambda \otimes \mathrm{id})\,\Delta_\lambda(a) = \sum_i \lambda(f_i\,\nu(a))\,e_i = \nu(a)$ by the second identity. At $a = 1$, and when $\nu$ is the identity, both sides are untwisted.

*Part 2.* Start from the right side and expand each $e_i\,\nu(a)$ by the second dual-basis identity: $e_i\,\nu(a) = \sum_k \lambda(f_k e_i\,\nu(a))\,e_k$. The twist relation, applied to $a$ and $f_k e_i$, gives $\lambda(f_k e_i\,\nu(a)) = \lambda(a f_k e_i)$. Moving the scalars to the first factor,
$$
  \sum_i f_i \otimes e_i\,\nu(a) = \sum_k \Bigl(\sum_i \lambda(a f_k e_i)\,f_i\Bigr) \otimes e_k = \sum_k a f_k \otimes e_k ,
$$
where the inner sum collapses to $a f_k$ by the first identity.

*Part 3.* The first equality is associativity: $\Delta_\lambda(ab) = \sum_i a\,(b f_i) \otimes e_i = (a \otimes 1)\,\Delta_\lambda(b)$. For the second, rewrite $\Delta_\lambda(b)$ by part 2 as $\sum_i f_i \otimes e_i\,\nu(b)$; then $(a \otimes 1)\,\Delta_\lambda(b) = \sum_i a f_i \otimes e_i\,\nu(b) = \Delta_\lambda(a)\,(1 \otimes \nu(b))$.

*Part 4.* Write elements as $x + y\varepsilon$. The form is symmetric because the algebra is commutative, so $\nu = \mathrm{id}$ is a Nakayama twist. The dual-basis identities hold: $\lambda(a\varepsilon)\cdot 1 + \lambda(a)\,\varepsilon = x + y\varepsilon$ and $\lambda(a)\,\varepsilon + \lambda(\varepsilon a)\cdot 1 = y\varepsilon + x$ for $a = x + y\varepsilon$. Hence $\Delta_\lambda(1) = \sum_i f_i \otimes e_i = 1 \otimes \varepsilon + \varepsilon \otimes 1$. To separate elements of $A \otimes_R A$, use the $R$-bilinear functionals $(x + y\varepsilon,\, x' + y'\varepsilon) \mapsto x x'$ and $\mapsto x y'$, which induce $R$-linear maps $A \otimes_R A \to R$. The first sends $1 \otimes 1$ to $1$ and $\Delta_\lambda(1)$ to $0$, so they differ because $1 \neq 0$ in $R$. For multiplicativity, $\Delta_\lambda(1)^2 = 1 \otimes \varepsilon^2 + 2\,\varepsilon \otimes \varepsilon + \varepsilon^2 \otimes 1 = 2\,\varepsilon \otimes \varepsilon$, which the second functional sends to $0$, while it sends $\Delta_\lambda(1 \cdot 1) = \Delta_\lambda(1)$ to $1$. No assumption on the characteristic of $R$ is needed.

*Part 5.* The counit laws are the two dual-basis identities: $(\mathrm{id} \otimes \lambda)\,\Delta(a) = a \sum_i \lambda(f_i)\,e_i = a$, by the second one at $1$, and $(\lambda \otimes \mathrm{id})\,\Delta(a) = \sum_i \lambda(a e_i)\,f_i = a$, by the first. The first module law is associativity. For the second, expand $f_i\,a = \sum_k \lambda(f_i\,a\,e_k)\,f_k$ by the first identity and move the scalars to the first factor:
$$
  \sum_i e_i \otimes f_i\,a = \sum_k \Bigl(\sum_i \lambda(f_i\,a e_k)\,e_i\Bigr) \otimes f_k = \sum_k a e_k \otimes f_k = \Delta(a) .
$$
Here the inner sum is $a e_k$ by the second identity. The twist relation is not used, and this is why $\nu$ does not appear. Applying this at $b$ and multiplying by $a \otimes 1$ gives $\Delta(ab) = \Delta(a)\,(1 \otimes b)$.
