The whole proof rests on splitting along the two eigenlines of $\sigma$. On the right line $W$ does exactly what $\sigma$ does, so $W - \sigma$ only sees the left line, where it is the difference $\sigma^{-1} - \sigma$, a scalar. Concretely, since $P_L + P_R = 1$, every element $x$ satisfies $x = x P_L + x P_R$. By definition $W P_L = \sigma^{-1} P_L$ and $W P_R = \sigma P_R$. Hence

$$
W - \sigma \;=\; (\sigma^{-1} - \sigma)\, P_L \;=\; -(q - q^{-1})\, P_L ,
$$

using $\sigma^{-1} = \sigma - h$, which follows from the Hecke relation. For consequence 1, use $P_L P_R = 0$ and $P_L^2 = P_L$; the scalar $-(q - q^{-1})$ then kills $W - \sigma$ exactly when it is zero, provided the line it multiplies, $P_L$, is not itself zero. For consequence 2, write $x = a + b\,\sigma$. If $x P_R = 0$, then $x = x P_L = (a + b\mu)\, P_L$, where $\mu$ is the eigenvalue of $\sigma$ on the left line. The converse is $P_L P_R = 0$. For consequence 3, expand $t\,\sigma - t^{-1}\sigma^{-1}$ with $\sigma^{-1} = \sigma - h$. This gives $(t - t^{-1})(\sigma + t^{-1})$, which equals $(t - t^{-1})(t + t^{-1})$ times the projector onto the eigenvalue-$t$ line, and that line is $P_L$ by the choice of $t$. $\square$

All parts hold over any ordered field and are checked together in `QOU.QuarkState.WeakVertexLeftProjector.weak_vertex_left_projector`.
