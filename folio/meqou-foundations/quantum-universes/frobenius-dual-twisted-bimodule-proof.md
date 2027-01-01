*Part 1.* Each $\lambda_a$ is $R$-linear, and $a \mapsto \lambda_a$ is $R$-linear because $\lambda$ is and multiplication is bilinear. Write $\psi(\phi) = \sum_i \phi(f_i)\,e_i$. Starting from $a$, one gets $\psi(\lambda_a) = \sum_i \lambda(f_i a)\,e_i = a$ by the second dual-basis identity. Starting from $\phi$, for every $x$,
$$
  \lambda_{\psi(\phi)}(x) = \sum_i \phi(f_i)\,\lambda(x e_i)
  = \phi\Bigl(\sum_i \lambda(x e_i)\,f_i\Bigr) = \phi(x),
$$
by the $R$-linearity of $\phi$ and the first dual-basis identity. So the two maps are inverse to each other. The twist $\nu$ plays no part here.

*Part 2.* The first identity is associativity: $\lambda(x\,(ba)) = \lambda((xb)\,a)$. For the second, apply the twist relation to the pair $b$ and $xa$:
$$
  \lambda_{a\,\nu(b)}(x) = \lambda\bigl((xa)\,\nu(b)\bigr) = \lambda\bigl(b\,(xa)\bigr) = \lambda\bigl((bx)\,a\bigr) = \lambda_a(bx).
$$
This is where $\nu$ enters: moving $b$ from the right of $a$ to the left of $x$ costs one application of $\nu$.
