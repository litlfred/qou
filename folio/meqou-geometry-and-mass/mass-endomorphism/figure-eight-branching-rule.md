*For any partition $\lambda \vdash k$ and :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q > 1$,
the Frobenius character of the figure-eight braid
$4_1 = (\sigma_0\sigma_1^{-1})^2$ in the irreducible
representation $\rho_\lambda$ of $H_k(R, q)$ is determined by three
branching multiplicities in Young's lattice:*

$$
  \chi(4_1, \lambda)
  = \bigl(f^{\lambda/[3]} + f^{\lambda/[1^3]} - f^{\lambda/[2{,}1]}\bigr)
  \;+\; f^{\lambda/[2{,}1]} \cdot \bigl(2h^2 + h^4\bigr)
$$

*where $f^{\lambda/\mu} = |\mathrm{SYT}(\lambda/\mu)|$ is the number of
standard Young tableaux of skew shape $\lambda/\mu$
(equivalently, the number of saturated chains from $\mu$ to $\lambda$
in Young's lattice), and $h = q - q^{-1}$.*

*The two components are:*

- *$a_\lambda = f^{\lambda/[3]} + f^{\lambda/[1^3]} - f^{\lambda/[2{,}1]}$:
  the classical part (the $S_k$ character of a 3-cycle
  embedded in $S_k$).*
- *$b_\lambda = f^{\lambda/[2{,}1]}$:
  the multiplicity of the $q$-deformation correction $2h^2 + h^4$,
  always $\geq 0$.*

*Verified to machine precision ($< 10^{-12}$) against explicit Hoefsmit
seminormal representation computation for all 191 partitions at $k = 3$ through
$k = 11$.*
