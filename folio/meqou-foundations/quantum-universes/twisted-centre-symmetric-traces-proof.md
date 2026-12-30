Write $g_z(a) = (\lambda \otimes \mathrm{id})((a \otimes 1) z)$ and $z_g = \sum_i e_i \otimes g(f_i)$. Both assignments are $R$-linear, and $g_z$ is $R$-linear in $a$.

*$g_z$ is a trace map.* For $a, b \in A$, $g_z(ab) = (\lambda \otimes \mathrm{id})((a \otimes 1)(b \otimes 1) z) = (\lambda \otimes \mathrm{id})((a \otimes 1)\,z\,(\nu(b) \otimes 1))$, by the defining property of $z$. On a pure tensor $y \otimes n$ the right side is $\lambda(a y\,\nu(b))\,n$, and the twist relation applied to $b$ and $ay$ turns it into $\lambda(b a y)\,n$. By additivity, $g_z(ab) = (\lambda \otimes \mathrm{id})((ba \otimes 1)\,z) = g_z(ba)$.

*$z_g$ lies in $Z_\nu(N)$.* Two rearrangements, each a dual-basis expansion followed by a collapse. First, expanding $b e_i = \sum_j \lambda(f_j b e_i)\,e_j$ and collapsing $\sum_i \lambda(f_j b e_i)\,f_i = f_j b$ by $R$-linearity of $g$ and the first identity gives
$$
  (b \otimes 1)\,z_g = \sum_i b e_i \otimes g(f_i) = \sum_j e_j \otimes g(f_j b).
$$
Second, expanding $e_j\,\nu(b) = \sum_i \lambda(f_i e_j \nu(b))\,e_i$, rewriting $\lambda(f_i e_j \nu(b)) = \lambda(b f_i e_j)$ by the twist relation, and collapsing $\sum_j \lambda(b f_i e_j)\,f_j = b f_i$ gives
$$
  z_g\,(\nu(b) \otimes 1) = \sum_j e_j \nu(b) \otimes g(f_j) = \sum_i e_i \otimes g(b f_i).
$$
Since $g(f_i b) = g(b f_i)$, the two agree.

*The composites are identities.* From $g$: $g_{z_g}(a) = \sum_i \lambda(a e_i)\,g(f_i) = g\bigl(\sum_i \lambda(a e_i)\,f_i\bigr) = g(a)$. From $z$: by additivity it is enough to take $z = y \otimes n$ when computing $\sum_i e_i \otimes (\lambda \otimes \mathrm{id})((f_i \otimes 1) z)$, which is then $\sum_i \lambda(f_i y)\,e_i \otimes n = y \otimes n$ by the second identity. This identity holds for every $z \in A \otimes_R N$, in particular for $z \in Z_\nu(N)$.
