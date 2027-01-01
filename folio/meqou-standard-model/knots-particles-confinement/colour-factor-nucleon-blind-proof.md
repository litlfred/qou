**Part 1.** Without colour, $P A_i = B_i P$ for each letter. The colour factor is untouched by $1 \otimes P$, so

$$
  (1 \otimes P)(C_i \otimes A_i) = C_i \otimes P A_i = C_i \otimes B_i P = (C_i \otimes B_i)(1 \otimes P).
$$

The set of $x$ with $(1 \otimes P)\rho_{\mathfrak p}(x) = \rho_{\mathfrak n}(x)(1 \otimes P)$ contains the scalars and the four letters, and it is closed under sums and products. It is therefore the whole free algebra.

**Part 2.** The determinant of $P$ is a unit when $q \neq 0$ and $q^2 + 1 \neq 0$, so $1 \otimes P$ is invertible with inverse $1 \otimes P^{-1}$. By Part 1, $\rho_{\mathfrak n}(x) = (1 \otimes P)\,\rho_{\mathfrak p}(x)\,(1 \otimes P^{-1})$. A colour matrix $M \otimes 1$ commutes with $1 \otimes P$. Cyclicity of the trace then gives

$$
  \operatorname{tr}\bigl((M \otimes 1)\rho_{\mathfrak n}(x)\bigr)
  = \operatorname{tr}\bigl((1 \otimes P^{-1})(1 \otimes P)(M \otimes 1)\rho_{\mathfrak p}(x)\bigr)
  = \operatorname{tr}\bigl((M \otimes 1)\rho_{\mathfrak p}(x)\bigr).
$$

**Part 3.** The flavour weights are scalars on the weight spaces, so $K_c \otimes K_{\mathfrak p} = q^{-1}(K_c \otimes 1)$ and $K_c \otimes K_{\mathfrak n} = q\,(K_c \otimes 1)$. Part 2 with $M = K_c$ gives $\tau_{\mathfrak p}(x) = q^{-1} T$ and $\tau_{\mathfrak n}(x) = q\,T$ for the same $T$, hence $\tau_{\mathfrak n}(x) = q^2\,\tau_{\mathfrak p}(x)$. $\square$
