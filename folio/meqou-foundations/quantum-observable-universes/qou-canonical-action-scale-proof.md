The Frobenius form enters the action in two places, the coupling of the state and the curvature $R_{\int}$. The coupling is linear in the form, and $\mathcal{D}_\nabla$ does not involve the form at all. This is why one scalar cannot in general be pulled out of the whole action.

By the expansion of the [canonical action](#prop:qou-canonical-action), the action at the state $\psi$ is $V(R_{\int}) + c(\psi)$, where $c(\psi) = \int_A S(\psi)\cdot\mathcal{D}_\nabla\psi$ and $V(R_{\int})$ does not depend on $\psi$. After the replacement it is $V(R') + \lambda\,c(\psi)$. So the question is when

$$
  V(R') + \lambda\, c(\psi) = \mu\, V(R_{\int}) + \mu\, c(\psi) \qquad \text{for all } \psi .
$$

At $\psi = 0$ the coupling vanishes, and the equation says $V(R') = \mu\, V(R_{\int})$. Subtracting this leaves $(\mu - \lambda)\,c(\psi) = 0$ for every $\psi$. At a state where $c(\psi)$ is not a zero divisor this forces $\mu = \lambda$, and then $V(R') = \lambda\, V(R_{\int})$. Conversely, if both hold, the equation is $\lambda V(R_{\int}) + \lambda c(\psi)$ on both sides.

If $R' = R_{\int}$, the condition reads $(\lambda - 1)\,V(R_{\int}) = 0$, so a multiple exists only if this product vanishes. In the example over $\mathbb{Z}$ one has $V = \mathrm{tr}(\mathrm{id}) = 1$ and $c(\psi) = \psi^2$, and $(\lambda - 1)V = 1 \neq 0$. $\square$
