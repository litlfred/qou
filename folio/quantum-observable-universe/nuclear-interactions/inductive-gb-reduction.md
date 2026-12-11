Compute the nuclear normal form inductively by reducing intermediate words after each multiplication.

*Let the product lie in the Hecke algebra $H_n(q)$, with standard basis $\{T_w\}_{w \in S_n}$. Start from the first nucleon normal form $\mathcal{N}_{\le 1} = \mathfrak{N}_1$ on three strands, and at each step set $\mathcal{N}_{\le k+1} = r(\mathcal{N}_{\le k} \cdot C \cdot \mathfrak{N}_{k+1}, G)$, where $\mathfrak{N}_{k+1}$ is the normal form of the new nucleon on its own three strands, $C$ is a typed crossing on the joining generator $\sigma_g$, and $r(\cdot, G)$ is the Gröbner–Shirshov reduction. Assume the* image hypothesis *at every step $k \ge 1$: the crossing $C$ is supported on at most $2$ basis words and $\mathfrak{N}_{k+1}$ on at most $6$, and every basis word in the support of $\mathcal{N}_{\le k+1}$ is the product $T_{u c v}$ of a support word $T_u$ of $\mathcal{N}_{\le k}$, a support word $T_c$ of $C$ and a support word $T_v$ of $\mathfrak{N}_{k+1}$. Then after the $k$-th inductive step the reduced normal form $\mathcal{N}_{\leq k}$ is a linear combination of at most*

$$
  \min\bigl(6 \cdot 12^{\,k-1},\; n!\bigr)
$$

*basis words. The sharper bound $\binom{A-1}{\lfloor(A-1)/2\rfloor}$ on the number of terms of the reduced nuclear normal form is not asserted.*
