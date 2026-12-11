Since $P_L + P_R = 1$, every element $x$ satisfies $x = x P_L + x P_R$. By definition $W P_L = \sigma^{-1} P_L$ and $W P_R = \sigma P_R$. Hence

$$
W - \sigma \;=\; (\sigma^{-1} - \sigma)\, P_L \;=\; -(q - q^{-1})\, P_L ,
$$

using $\sigma^{-1} = \sigma - h$, which follows from the Hecke relation. For consequence 1, use $P_L P_R = 0$ and $P_L^2 = P_L$: the first kills the right line, the second makes the action on the left line the scalar $-(q - q^{-1})$. If $q - q^{-1} = 0$ the difference is zero; conversely, if $-(q - q^{-1})P_L = 0$ with $q - q^{-1} \neq 0$, multiplying by $(q - q^{-1})^{-1}$ gives $P_L = 0$, which the hypothesis $P_L \neq 0$ excludes. For consequence 2, write $x = a + b\,\sigma$. If $x P_R = 0$, then $x = x P_L = (a + b\mu)\, P_L$, where $\mu$ is the eigenvalue of $\sigma$ on the left line. The converse is $P_L P_R = 0$. For consequence 3, expand $t\,\sigma - t^{-1}\sigma^{-1}$ with $\sigma^{-1} = \sigma - h$. This gives $(t - t^{-1})(\sigma + t^{-1})$, which equals $(t - t^{-1})(t + t^{-1})$ times the projector onto the eigenvalue-$t$ line, and that line is $P_L$ by the choice of $t$. $\square$
