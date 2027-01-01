An endomorphism of one strand slides through a crossing. In the chiral braiding $c_q$ the two basis vectors are treated differently, and only a scalar passes.

**Step 1: the equation.** The braiding is natural, so $\beta_{V_{\mathrm f},V_{\mathrm f}} \circ (f \otimes \mathrm{id}) = (\mathrm{id} \otimes f) \circ \beta_{V_{\mathrm f},V_{\mathrm f}}$. Apply $\tau$, which is monoidal, and cancel the unit $r$. With $\varphi = \tau(f)$ this gives
$$
  c_q\,(\varphi \otimes \mathrm{id}) = (\mathrm{id} \otimes \varphi)\,c_q . \tag{1}
$$

**Step 2: the solutions are scalars.** Write $\varphi(e_j) = \varphi_{0j}\, e_0 + \varphi_{1j}\, e_1$ and $h = q - q^{-1}$. Since $h = q^{-1}(q^2 - 1)$, it is not a zero divisor. Compare coefficients in (1).

- On $e_0 \otimes e_0$, at $e_1 \otimes e_0$: the left side gives $h\,\varphi_{10}$ and the right side $0$. So $\varphi_{10} = 0$.
- On $e_1 \otimes e_0$, at $e_1 \otimes e_0$: $h\,\varphi_{11} = h\,\varphi_{00}$. So $\varphi_{11} = \varphi_{00}$.
- On $e_1 \otimes e_0$, at $e_0 \otimes e_0$: $q\,\varphi_{01} = \varphi_{01}$. So $(q - 1)\,\varphi_{01} = 0$. Since $q - 1$ divides $q^2 - 1$, it is not a zero divisor, and $\varphi_{01} = 0$.

So $\varphi = \varphi_{00} \cdot \mathrm{id}_V$. The scalar is unique because $V$ is free of positive rank. This proves item 1.

**Step 3: from $V$ to $V_{\mathrm f}$.** Let $\tau(f) = s \cdot \mathrm{id}_V$. If $\tau$ is $R$-linear, then $\tau(s \cdot \mathrm{id}_{V_{\mathrm f}}) = s \cdot \mathrm{id}_V = \tau(f)$, and injectivity gives $f = s \cdot \mathrm{id}_{V_{\mathrm f}}$. If also $f = t \cdot \mathrm{id}_{V_{\mathrm f}}$, then $\tau(f) = t \cdot \mathrm{id}_V$, and $t = s$ by item 1. This proves item 2.
