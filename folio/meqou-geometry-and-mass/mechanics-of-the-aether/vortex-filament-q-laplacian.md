Let $\varrho$ be a closed vortex filament in the :refterm[brane]{#meqou-annexes:brane} fluid, with Laurent parameter $z$ along it, so that its modes are the monomials $z^k$, $k \in \mathbb{Z}$, of the Laurent polynomial ring $R[z, z^{-1}]$ over a commutative ring $R$ in which the [aether deformation parameter](#meqou-foundations:def:aether-parameter) $q$ is a unit. Let $D_q f(z) = f(qz)$ denote the dilation by $q$. A **$q$-Euler operator** is an $R$-linear operator $E_q$ on $R[z, z^{-1}]$ with

$$
  (q - q^{-1})\, E_q = D_q - D_{q^{-1}},
$$

that is, $E_q = (D_q - D_{q^{-1}})/(q - q^{-1})$ with the denominator cleared. The **$q$-Laplacian on the filament** is its square, scaled by $\hbar_q / L_q^2$ (a single element of $R$, with $L_q$ the $q$-deformed filament length):

$$
  \Delta_q = \frac{\hbar_q}{L_q^2}\, E_q^2 .
$$

Then:

1. A $q$-Euler operator exists over every commutative ring $R$.

2. If $q - q^{-1}$ is not a zero divisor in $R$, every $q$-Euler operator acts on the modes by $E_q z^{\pm k} = \pm [k]_q\, z^{\pm k}$ ($k \geq 0$), where

   $$
     [k]_q = q^{k-1} + q^{k-3} + \cdots + q^{-(k-1)}
   $$

   is the $q$-integer, the sum of $k$ powers of $q$ (equal to $(q^k - q^{-k})/(q - q^{-1})$ wherever $q - q^{-1}$ is invertible). Hence every mode is an eigenvector of $\Delta_q$,

   $$
     \Delta_q\, z^{\pm k} = \lambda_k^{(q)}\, z^{\pm k},
     \qquad
     \lambda_k^{(q)} = [k]_q^2 \cdot \frac{\hbar_q}{L_q^2} .
   $$

3. If $R$ is an ordered ring and $q > 1$, the map $k \mapsto [k]_q^2$ is injective on $k \geq 0$: modes with different $|k|$ carry different values of $[k]_q^2$, each value shared only by the pair $z^{k}, z^{-k}$, so the spectrum $\{\lambda_k^{(q)}\}_{k \geq 0}$ is indexed discretely by $k$.
