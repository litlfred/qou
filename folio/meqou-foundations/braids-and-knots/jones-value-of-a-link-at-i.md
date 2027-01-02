Let $L$ be a link with $p$ components and $V_L$ its [Jones polynomial](#prop:jones-polynomial-of-a-knot-near-one), a Laurent polynomial in $s$ with $t = s^2$. Let $s$ be a complex number with $s^4 = -1$, so $t = \pm i$.

*The square $V_L(s)^2$ is $0$ or $2^{\,p-1}$.*

*It is $2^{\,p-1}$ if every component $C$ of $L$ has an even linking number with $L - C$, the union of the other components. It is $0$ if some component has an odd one.*

For a knot this is $V_K(i) = \pm 1$, and the sign is given by the [Arf invariant](#prop:arf-invariant-from-the-jones-polynomial). The theorem is due to Murakami \cite{murakami1986}. Jones remarks in \cite{jones1985} that the value is zero or plus or minus a power of two. For even $p$ it is an odd power of $\sqrt2$.

*A second value.* Let $t$ be a primitive sixth root of unity in the complex numbers, so $t^2 - t + 1 = 0$. *If $p$ is odd, then*
$$
  V_L \in 1 + 2\,\mathbb{Z}[t] .
$$
In particular $V_L \ne 0$ there. This is a remark in \cite{jones1985}, which does not say that $p$ has to be odd.

*Examples.* The unlink of two components has $V = -(s + s^{-1})$, and $V^2 = 2$ at $s^4 = -1$. The closure of $\sigma_1^2$ has two components with linking number $1$. Its Jones polynomial is $-s - s^5$, which is $-s\,(1 + s^4) = 0$ at $s^4 = -1$. At $t^2 - t + 1 = 0$ it is $-s^3$. So the second value needs $p$ odd.
