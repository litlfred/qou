**Proof (this edition).** We take a left action first and write $\beta_h(p)=\beta_p(h)=h\cdot p$. The action is multiplicative ([Definition 5.2](#def:fl-mult-act)):

$$
\xi(h\cdot p)=\beta_{h*}\xi(p)+\beta_{p*}\mu(h).
$$

*The flow.* Let $v$ be the left-invariant vector field on $H$ with value $X$ at $e$. An integral curve of $v$ through $e$ exists on some interval $(-\varepsilon,\varepsilon)$. Left translation by $g$ carries $v$ to itself, so it carries this curve to an integral curve through $g$ on the same interval. A vector field whose integral curves through all points exist on a common interval is complete, so there is an integral curve $c\colon\mathbb{R}\to H$ with $c(0)=e$. For fixed $s$ the curves $t\mapsto c(s+t)$ and $t\mapsto c(s)\,c(t)$ are integral curves with the same value at $t=0$. They are equal, so $c(s+t)=c(s)\,c(t)$, and $c(t)=\exp(tX)$. Let $\varphi_t(p)=c(t)\cdot p$. At $t=0$ the velocity of $t\mapsto\varphi_t(p)$ is the derivative of $\beta_p$ at $e$ applied to $X$, which is $\gamma(X)(p)$. Since $\varphi_{t+s}(p)=\varphi_s(\varphi_t(p))$, the velocity at time $t$ is $\gamma(X)(\varphi_t(p))$. So $\varphi$ is the flow of $\gamma(X)$, and

$$
\mathcal{L}_{\gamma(X)}\xi(p)=\frac{d}{dt}\Big|_{t=0}\,(\varphi_{-t})_*\,\xi(\varphi_t(p)).
$$

*Moving back to $p$.* Put $h=c(t)$, so that $\varphi_{-t}=\beta_{h^{-1}}$. This map sends $h\cdot p$ to $p$, and the first term of $\xi(h\cdot p)$ becomes $\xi(p)$, because $\beta_{h^{-1}}\circ\beta_h=\mathrm{id}$. For the second term, $h^{-1}\cdot(h'\cdot p)=(h^{-1}h')\cdot p$, so $\beta_{h^{-1}}\circ\beta_p=\beta_p\circ\tau_h$, where $\tau_h(h')=h^{-1}h'$. The map $\tau_h$ sends $h$ to $e$, and the derivative of $\beta_p$ at $e$ is $Y\mapsto\gamma(Y)(p)$. Hence

$$
\beta_{h^{-1}*}\,\xi(h\cdot p)=\xi(p)+\textstyle\bigwedge^4\gamma\bigl(\tau_{h*}\,\mu(h)\bigr)(p).
$$

*Differentiating.* The value $\xi(p)$ does not depend on $h$, and $\bigwedge^4\gamma$ at $p$ is a fixed linear map. By the chain rule along $h=c(t)$, the derivative at $t=0$ of the right side is $\bigwedge^4\gamma\bigl((d_e\mu)(X)\bigr)(p)$. The derivative of the left side is $\mathcal{L}_{\gamma(X)}\xi(p)$. This is the first formula.

*The second formula.* Evaluate both sides on $\omega_1\wedge\omega_2\wedge\omega_3\wedge\omega_4$. Pulling the forms back along $\gamma$ turns $\omega_i$ into $\zeta_i$, so the value is that of $\zeta_1\wedge\zeta_2\wedge\zeta_3\wedge\zeta_4$ on $(d_e\mu)(X)$. The bracket on $\mathfrak{h}^*$ is the dual of $d_e\mu$, so this is $\langle[\zeta_1,\zeta_2,\zeta_3,\zeta_4],X\rangle$.

*Right actions.* For a right action write $\beta_h(p)=\beta_p(h)=p\cdot h$. The proof is the same with $\tau_h(h')=h'h^{-1}$, because $(p\cdot h')\cdot h^{-1}=p\cdot(h'h^{-1})$. $\square$
