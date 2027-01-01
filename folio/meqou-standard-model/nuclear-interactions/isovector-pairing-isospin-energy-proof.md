Consider the element
$$
  X = 2\sum_a P_a^+P_a + \mathbf{T}^2 + K^2 - (2\Omega + 3)K .
$$

**$X$ commutes with $P_1^+$.** From the relations,
$$
  \Bigl[\sum_a P_a^+P_a,\; P_1^+\Bigr] = P_1^+(\Omega - K) + P_2^+L_3 - P_3^+L_2 ,
$$
because $[P_1, P_1^+] = \Omega - K$, $[P_2, P_1^+] = L_3$, $[P_3, P_1^+] = -L_2$. Next, $L_1$ commutes with $P_1^+$, and $[L_2, P_1^+] = -P_3^+$, $[L_3, P_1^+] = P_2^+$. With $[L_2, P_3^+] = P_1^+$ and $[L_3, P_2^+] = -P_1^+$ this gives
$$
  [L_2^2, P_1^+] = -2P_3^+L_2 - P_1^+, \qquad [L_3^2, P_1^+] = 2P_2^+L_3 - P_1^+ ,
$$
so $[\mathbf{T}^2, P_1^+] = 2P_3^+L_2 - 2P_2^+L_3 + 2P_1^+$. Finally $[K^2, P_1^+] = 2P_1^+K + P_1^+$. Add up:
$$
  [X, P_1^+] = 2P_1^+(\Omega - K) + 2P_1^+ + 2P_1^+K + P_1^+ - (2\Omega + 3)P_1^+ = 0 .
$$
The terms with $L_2$ and $L_3$ have cancelled.

**$X$ commutes with $\Phi$.** The relations and $X$ do not change under $1 \to 2 \to 3 \to 1$. So $X$ commutes with $P_2^+$ and $P_3^+$ too, and with every polynomial in the three.

**Conclusion.** Every term of $X$ ends in a factor that kills $v$, so $Xv = 0$ and $X\varphi = X\Phi v = \Phi Xv = 0$. On the other side, $X\varphi = 2\sum_a P_a^+P_a\varphi + \bigl(\tau + m^2 - (2\Omega + 3)m\bigr)\varphi$. This is the claim. $\square$
