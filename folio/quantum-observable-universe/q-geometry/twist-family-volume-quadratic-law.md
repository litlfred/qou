**A quadratic law for the volume along the Whitehead deformation curve**

Neumann and Zagier show that hyperbolic Dehn filling lowers the volume by an amount that, to leading order, is quadratic in the deformation of the cusp \cite[Theorem 1A]{neumann-zagier1985}. The proposition below is an effective form of that statement for one curve of shapes, with an explicit radius and an explicit error constant.

*Setting.* Let $D$ be the Bloch–Wigner dilogarithm. For $x \in \mathbb{C}$ put $w = i e^{x}$ and
$$
  V(x) \;=\; 2\,D(1 + w) + 2\,D(w) \;=\; 2\,D\bigl(1 + i e^{x}\bigr) + 2\,D\bigl(i e^{x}\bigr).
$$

*For every $x \in \mathbb{C}$ with $\lvert x \rvert \le 1/4$,*
$$
  \bigl\lvert\, V(x) - V(0) + \lvert x \rvert^2 \,\bigr\rvert \;\le\; 16\, \lvert x \rvert^4 .
$$

So $V(x) = V(0) - \lvert x \rvert^2 + O(\lvert x \rvert^4)$ on the disc $\lvert x \rvert \le 1/4$, with the constant in the error term given explicitly. At $x = 0$, $V(0) = 2D(1 + i) + 2D(i) = 4\,\mathrm{Cl}_2(\pi/2)$, and this evaluation is proved in the same Lean chain (`Vx_zero`).

Where the curve comes from. Take the four-tetrahedron triangulation of the Whitehead link complement, keep one cusp complete and deform the other. The shapes then lie on a rational curve, $z$, $1/(2 - z)$, $1 - 1/z$ and $(z - 2)/(z - 1)$. By the symmetries of $D$ their total Bloch–Wigner volume is $2D(z) + 2D(z - 1)$, which is $V$ at $z - 1 = w = i e^x$. The point $x = 0$ is the complete structure. For an integer $n$, the $(1, n)$ filling of the deformed cusp gives the twist knot $K_n$ (classical, by the Rolfsen twist \cite{rolfsen}). Its equation on this curve has, with $k = 4n + 1$ and $k^2 + 1 \ge 800$, a root $x_k$ with $\lvert x_k \rvert \le 1/4$, found as the fixed point of a contraction (proved in the same Lean chain, `exists_filling_root`; it is not part of the statement). Reading $V(x_k)$ as the hyperbolic volume of the complement of $K_n$ needs Thurston's hyperbolic Dehn filling theorem \cite{thurston1978}, which is cited and not formalised. That reading is not part of the proposition.
