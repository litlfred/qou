Assign five scalar weights $(y_Q, y_u, y_d, y_L, y_e)$ in a commutative ring $K$ to the five irreducible $(3, 2)$-split blocks of the non-trivial part of $\Lambda^{\mathrm{even}} K^5$ (of dimensions $6, 3, 3, 2, 1$), and suppose only the two linear block-trace conditions and the cubic balance condition vanish:
$$
  2 y_Q + y_u + y_d = 0,
  \qquad
  3 y_Q + y_L = 0,
  \qquad
  6 y_Q^3 + 3 y_u^3 + 3 y_d^3 + 2 y_L^3 + y_e^3 = 0.
$$

1. *(Polynomial reduction over any commutative ring $K$.)* Under the two linear conditions, the cubic condition is equivalent to the Fermat cubic
$$
  y_e^3 + (y_u - 2 y_Q)^3 = (y_u + 4 y_Q)^3.
$$
2. *(Classification over $\mathbb{Q}$.)* Over $\mathbb{Q}$, the three conditions hold if and only if the weights are chiral,
$$
  y_L = -3 y_Q, \qquad y_e = 6 y_Q, \qquad \{y_u, y_d\} = \{-4 y_Q, 2 y_Q\},
$$
or vector-like,
$$
  y_Q = y_L = y_e = 0, \qquad y_d = -y_u.
$$
3. *(Automatic total linear trace vanishing over $\mathbb{Q}$.)* Consequently, over $\mathbb{Q}$ the mixed linear (gravitational) trace $6 y_Q + 3 y_u + 3 y_d + 2 y_L + y_e$ vanishes automatically.

> **Scope.** This is the observation of Lohitsiri and Tong \cite{lohitsiri-tong2020-hypercharge-flt}. Without it, the linear trace condition $6 y_Q + 3 y_u + 3 y_d + 2 y_L + y_e = 0$ is needed as a separate hypothesis to single out the chiral weights \cite{geng-marshak1989, minahan-ramond-warner1990}. Rationality is essential: over $\mathbb{R}$ the Fermat cubic has many other solutions, and the linear trace condition is not implied.
