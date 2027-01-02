Let $H = H_n(q, f)$ be the [Ariki–Koike algebra](#prop:ariki-koike-algebra-basis) over a commutative ring $R$ with $f = \prod_{p=1}^{r} (X - u_p)$, where $q$ and the $u_p$ are units. Suppose that
$$
  q^{2d} - 1 \ \ (1 \le d \le n) \qquad \text{and} \qquad u_p\,q^{2d} - u_{p'} \ \ (p \ne p',\ \lvert d\rvert < n)
$$
are units of $R$.

An *$r$-partition* $\lambda$ of $n$ is a sequence of $r$ Young diagrams with $n$ boxes in total. The box in row $i$ and column $j$ of the diagram number $p$ has the *content* $u_p\,q^{2(j-i)}$. A standard tableau $L$ of shape $\lambda$ adds the boxes $L(1), \dots, L(n)$ one after the other, so that after each step we have an $r$-partition. Let $V_\lambda$ be the free $R$-module with the basis $v_L$, for all standard tableaux $L$ of shape $\lambda$, with
$$
  \tau\,v_L = c_1\,v_L , \qquad g_i\,v_L = \alpha\,v_L + (q^{-1} + \alpha)\,v_{L'} , \qquad \alpha = \frac{(q - q^{-1})\,c_{i+1}}{c_{i+1} - c_i} ,
$$
where $c_k$ is the content of $L(k)$, $L'$ is $L$ with $L(i)$ and $L(i+1)$ exchanged, and $v_{L'} = 0$ if $L'$ is not standard.

1. *The $V_\lambda$ are $H$-modules, $x_k$ acts on $v_L$ by $c_k$, and the map $H \to \prod_\lambda \mathrm{End}_R(V_\lambda)$ is an isomorphism of algebras. The product is over all $r$-partitions of $n$.*
2. *If $R$ is a field, the $V_\lambda$ are simple and pairwise not isomorphic, and every simple $H$-module is isomorphic to one of them.*

So every simple module has a basis of common eigenvectors of the $x_k$. The eigenvalues are the contents, and they determine the tableau.

For $r = 1$ and $u_1 = 1$ this is the Hecke algebra of the symmetric group, in the seminormal form of Young and Hoefsmit. In that case [the algebra is separable](#prop:hecke-separable-quantum-integers) as soon as $[2], \dots, [n]$ are units. This is weaker than the condition here, which excludes $q^2 = 1$.

The modules are due to Young for the symmetric group, to Hoefsmit \cite{hoefsmit1974} for $r \le 2$, and to Ariki and Koike \cite{ariki-koike1994} for all $r$. The formulas above are those of Halverson and Ram \cite[(2.3), Thm. 2.4]{halverson_ram_1998}, over the field of rational functions. Ariki \cite{ariki1994-semisimplicity} proved that over a field the algebra is semisimple exactly if the product of the elements $1 + q^2 + \dots + q^{2(d-1)}$, $d \le n$, and of the elements $u_p\,q^{2d} - u_{p'}$ above is not zero.
