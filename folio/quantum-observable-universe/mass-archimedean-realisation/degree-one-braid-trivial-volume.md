**Statement.**
*Let $w$ be a braid word on $n \ge 1$ strands that uses each generator $\sigma_1, \dots, \sigma_{n-1}$ at most once, with any signs and in any order. Then the complement of the closure $\overline{w}$ in $S^3$ has no complete hyperbolic structure of finite volume, so $\mathrm{Vol}(\overline{w}) = 0$. More precisely:*

1. *If a braid word, of any length, does not use some generator, then its closure is split, and the complement has no complete hyperbolic structure at all.*
2. *If $w$ uses each generator exactly once, then $\overline{w}$ is the unknot.*

*This covers every word in the support of a degree-one element $\gamma = c_0\,\mathbf{1} + \sum_{i=1}^{n-1} \phi_i\, \sigma_i^{\epsilon_i}$ of $H_n(q)$, with $\epsilon_i \in \{\pm 1\}$. Write $U_m$ for the closure of the trivial braid on $m$ strands, which is the unlink with $m$ components. Then $\overline{\mathbf{1}} = U_n$ and $\overline{\sigma_i^{\pm 1}} = U_{n-1}$, and*

$$
  \mathrm{Vol}\bigl(\overline{w}\bigr) \;=\; 0
  \qquad \text{for every word } w \in \{\mathbf{1}, \sigma_1^{\pm 1}, \dots, \sigma_{n-1}^{\pm 1}\}.
$$

*It also covers a [photon](#def:photon) $\gamma(\varphi) = \mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1} \in H_3(q)$. Its support words are $\mathbf{1}, \sigma_0, \sigma_1, \sigma_0\sigma_1^{-1}$. They close to the three-component unlink, the two-component unlink (twice) and the unknot, so every support word of a photon has volume $0$. The degree-one element above is not a photon, because it has no vertex term. On one strand pair with all $\epsilon_i = +1$ and $c_0 = 1$ it is the photon's specialisation $\varphi_{01} = 0$.*

*The volume is a function on braid words. It [does not extend to a linear map](#lem:hyperbolic-volume-not-linear) on $H_n(q)$ for $n \ge 3$, so the statement does not give a volume of the element $\gamma$ itself.*
