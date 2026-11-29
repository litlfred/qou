**Proof.** Steps 1 and 2 prove the proposition. Step 3 records how far the argument reaches toward the non-vanishing modulo $\mathcal{P}_{n-1}$, which is not claimed.

*Step 1 (Borel).* Let $F = \mathbb{Q}(z_K)$ with $r_1$ real and $r_2$ complex places. Since $z_K$ is non-real, $r_2 \geq 1$. By [Borel's theorem partially discharges the depth correspondence's sharpness target — explicit dimensions](#prop:borel-partial-resolution),
$\dim_\mathbb{Q} K_{2n-1}^{\mathrm{ind}}(F) \otimes \mathbb{Q}$ equals $r_2$ for $n$ even and $r_1 + r_2$ for $n \geq 3$ odd, hence is at least $1$ for every $n \geq 2$. The Borel regulator

$$
  K_{2n-1}^{\mathrm{ind}}(F) \otimes \mathbb{R}
  \;\xrightarrow{\;\sim\;}\;
  \mathbb{R}^{d_n},
  \qquad
  d_n = \dim_\mathbb{Q} K_{2n-1}^{\mathrm{ind}}(F) \otimes \mathbb{Q},
$$

whose coordinates are the single-valued polylogarithm $D_n$ evaluated at the embeddings of $F$ (one per complex place, and one per real place when $n$ is odd), is an isomorphism (Borel 1977, Theorem 12.3).

*Step 2 (non-vanishing at $n = 2$).* The Bloch–Wigner dilogarithm $D = D_2$ satisfies $D(z) = \mathrm{Vol}(\Delta(z)) > 0$ for $\mathrm{Im}\, z > 0$, where $\Delta(z)$ is the ideal hyperbolic tetrahedron of shape $z$, and $D(\bar z) = -D(z)$. Hence $D(z_K) \neq 0$ for non-real $z_K$. The function $D$ vanishes identically on $\mathbb{R} \setminus \{0, 1\}$, so for real $z_K$ the statement at $n = 2$ is not reached by this argument. For $n \geq 3$ no general non-vanishing of $D_n$ on algebraic arguments is available; the non-vanishing of $D_n(z_K)$ is not established.

*Step 3 (composition).* By [Uniqueness of the categorical Laplace transform](#prop:categorical-laplace-unique),

$$
  \tau_{\mathrm{arch}}(\mathrm{Li}_n^q(z_K))
  \;\equiv\;
  \mathrm{Li}_n(z_K) \pmod{\mathcal{P}_{n-1}},
$$

and $D_n(z_K)$ is the real or imaginary part of $\mathrm{Li}_n(z_K)$ corrected by products of $\log|z_K|$ with lower polylogarithms of $z_K$. Step 2 gives $D_n(z_K) \neq 0$ for $n = 2$. Concluding $\tau_{\mathrm{arch}}(\mathrm{Li}_n^q(z_K)) \not\equiv 0 \pmod{\mathcal{P}_{n-1}}$ from a non-zero real value would further require that $D_n(z_K)$ is not a period of depth at most $n-1$, and for $n \geq 3$ that $D_n(z_K) \neq 0$; neither is established here. $\square$
