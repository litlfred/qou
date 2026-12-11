*Let $H_n$ be the Hecke algebra with $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ over a commutative
ring in which $q$ is a unit and $1 - q^m$ is a unit for every integer $m \neq 0$ (over a field:
$q$ is not a root of unity), let $h = q - q^{-1}$, and let $\chi_\lambda$ be the character
of the seminormal module $S^\lambda$, free with basis the standard Young tableaux of shape
$\lambda$. For every partition $\lambda$ (in particular every $\lambda \vdash n \leq 7$),*

$$\chi_\lambda(\sigma_1) = r_\lambda\, q - k_\lambda\, q^{-1} = c_\lambda\, h, \qquad c_\lambda = \frac{r_\lambda q^2 - k_\lambda}{q^2 - 1},$$

*where $r_\lambda$ and $k_\lambda$ count the standard tableaux in which $1$ and $2$ share a row
and a column, respectively; $q^2 - 1$ is a unit, so $c_\lambda$ is a rational function of $q^2$
with integer coefficients.*

*Self-conjugate partitions have integer coefficients $c_\lambda = f^\lambda/2$:*

| Partition | $\chi(\sigma)/h$ | Note |
|:---------:|:----------------:|:----:|
| $[2,1]$ | $1$ | standard rep |
| $[3,1,1]$ | $3$ | H$_{5}$ Wigner |
| $[3,2,1]$ | $8$ | H$_{6}$ dominant (36% Plancherel) |
| $[4,1,1,1]$ | $10$ | H$_{7}$ self-conjugate |

*Pair and triple characters on $[3,1,1]$ (exact in $q$):*

$$\chi_{[3,1,1]}(\sigma_i \sigma_{i+1}) = h^2 = (q-q^{-1})^2 \quad (i = 1, 2, 3)$$
$$\chi_{[3,1,1]}(\sigma_i \sigma_j) = h^2 - 2 \quad ((i,j) = (1,3), (1,4), (2,4))$$
$$\chi_{[3,1,1]}(\sigma_i \sigma_{i+1} \sigma_{i+2}) = -h \quad (i = 1, 2)$$

*All values come from the seminormal form, with diagonal entries
$a_\rho = h/(1-q^{-2\rho})$ at axial distance $\rho$, summed over standard Young tableaux.*
