**Normal form.** After Gröbner--Shirshov reduction, each nucleon reduces to exactly six terms, one for each basis element of $H_3(R, q)$:

$$
  \mathfrak{N}
  = 
  c_\gamma\mathbf{1}
  + c_{\sigma_0}\sigma_0
  + c_{\sigma_1}\sigma_1
  + c_{L_+}\sigma_0\sigma_1
  + c_{L_-}\sigma_1\sigma_0
  + c_{e^-}\sigma_0\sigma_1\sigma_0
$$

The coefficients $c_\bullet \in \mathbb{Z}[q, q^{-1}]$ encode the particle content of the nucleon: the :refterm[photon]{#photon} channel $\gamma$ ($\mathbf{1}$), virtual crossings $\sigma_0, \sigma_1$, $L_+, L_-$ ($\sigma_0\sigma_1, \sigma_1\sigma_0$, each closing in $B_3$ to the unknot), and the :refterm[electron]{#electron-knot} $e^-$ ($\sigma_0\sigma_1\sigma_0$, whose closure is the Hopf link).

The basis words are not conjugacy invariants, so the coefficients $c_w$ depend on how the element is written. What does not depend on that is the Markov trace, a class function:

$$
  \mathrm{tr}_M(\mathfrak{N})
  =
  \sum_{\text{basis } w} c_w\, \mathrm{tr}_M(T_w)
  =
  \sum_{\lambda \vdash 3} y_\lambda\, \chi_\lambda(\mathfrak{N}),
$$

with $\mathrm{tr}_M(T_w) = 1, z, z, z^2, z^2, h z^2 + z$ on the six basis words and, under convention D, $z = q^3/(q^2+1)$, $y_{(3)} = (q^4+1)/(q^2+1)^2$, $y_{(2,1)} = q^2/(q^2+1)^2$, $y_{(1,1,1)} = 0$. It is evaluated at the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0$.
