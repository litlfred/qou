*Let $S^\lambda$ be the seminormal module of the Hecke algebra $H_n$ for a partition $\lambda \vdash n$, with basis the standard Young tableaux of shape $\lambda$ and $h = q - q^{-1}$. For each adjacent pair $i, i+1$ let $r_\lambda$ and $k_\lambda$ count the tableaux holding $i$ and $i+1$ in one row and in one column, and let $N_\lambda$ count those in which the axial distance from $i$ to $i+1$ is at least $2$. Then*

$$
  \chi_\lambda(\sigma_i) \;=\; (N_\lambda + r_\lambda)\,q \;-\; (N_\lambda + k_\lambda)\,q^{-1},
  \qquad
  \#\mathrm{SYT}(\lambda) \;=\; r_\lambda + k_\lambda + 2N_\lambda .
$$

*So $\chi_\lambda(\sigma) = c_\lambda h$ with $c_\lambda = \bigl((N_\lambda + r_\lambda)q^2 - (N_\lambda + k_\lambda)\bigr)/(q^2 - 1) \in \mathbb{Q}(q^2)$ for every $\lambda$, in particular for $n \le 7$.*

*For a self-conjugate partition $r_\lambda = k_\lambda$, so $c_\lambda = N_\lambda + r_\lambda = \#\mathrm{SYT}(\lambda)/2$ is an integer:*

| Partition | $\chi(\sigma)/h$ | Note |
|:---------:|:----------------:|:----:|
| $[2,1]$ | $1$ | standard rep |
| $[3,1,1]$ | $3$ | H$_{5}$ Wigner |
| $[3,2,1]$ | $8$ | H$_{6}$ dominant (36% Plancherel) |
| $[4,1,1,1]$ | $10$ | H$_{7}$ self-conjugate |

*Pair and triple characters on $[3,1,1]$ (exact in $q$):*

$$\chi_{[3,1,1]}(\sigma_i \sigma_{i+1}) = h^2 = (q-q^{-1})^2$$
$$\chi_{[3,1,1]}(\sigma_i \sigma_j)_{|i-j|\geq 2} = h^2 - 2$$
$$\chi_{[3,1,1]}(\sigma_i \sigma_{i+1} \sigma_{i+2}) = -h$$
