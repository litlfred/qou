**Proof (this edition).** Let $H$ act on $P$ from the right, and write $\sigma_h(p)=\sigma_p(h)=ph$. The action is multiplicative ([Definition 5.2](#def:fl-mult-act)):

$$
\xi(ph)=\sigma_{h*}\xi(p)+\sigma_{p*}\mu(h).
$$

The Lie derivative compares $\xi(ph)$ with $\xi(p)$ after moving it back to $p$, so push the identity forward by $\sigma_{h^{-1}}$. The first term becomes $\xi(p)$. For the second, $(ph')h^{-1}=p(h'h^{-1})$, so $\sigma_{h^{-1}}\circ\sigma_p=\sigma_p\circ R_{h^{-1}}$, where $R_{h^{-1}}$ is right translation on $H$. It sends $h$ to $e$, and the derivative of $\sigma_p$ at $e$ is $X\mapsto\gamma(X)(p)$. Hence

$$
\sigma_{h^{-1}*}\,\xi(ph)=\xi(p)+\textstyle\bigwedge^4\gamma\bigl(R_{h^{-1}*}\mu(h)\bigr)(p).
$$

The value $\xi(p)$ does not depend on $h$, and $\bigwedge^4\gamma$ is linear. Put $h=\exp(tX)$ and differentiate at $t=0$. The left side gives $\mathcal{L}_{\gamma(X)}\xi$ at $p$. On the right, the derivative of $R_{h^{-1}*}\mu(h)$ in the direction $X$ is the intrinsic derivative $(d_e\mu)(X)$. This is the first formula.

For the second, evaluate both sides on $\omega_1\wedge\omega_2\wedge\omega_3\wedge\omega_4$. Pulling the forms back along $\gamma$ turns $\omega_i$ into $\zeta_i$, so the value is that of $\zeta_1\wedge\zeta_2\wedge\zeta_3\wedge\zeta_4$ on $(d_e\mu)(X)$. The bracket on $\mathfrak{h}^*$ is the dual of $d_e\mu$, so this is $\langle[\zeta_1,\zeta_2,\zeta_3,\zeta_4],X\rangle$. $\square$

Lean: `FothLeitner2003.QuatrissonAction.theorem_6_1` and `theorem_6_1_bracket` prove both formulas for a multivector field $\mu$ over a commutative ring. They start from the chain rules used above and from a derivative at $e$, given as a linear functional that vanishes on constants. That these hold for a smooth action of a Lie group is standard and is not in Lean.
