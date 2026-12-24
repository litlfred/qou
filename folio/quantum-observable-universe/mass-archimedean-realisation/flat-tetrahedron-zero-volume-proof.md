**Idea.** The volume of an ideal tetrahedron is the sum of the Lobachevsky function over its three dihedral angles, and each dihedral angle is the argument of one of the three edge parameters. A real shape has real edge parameters, a real number has argument $0$ or $\pi$, and the Lobachevsky function vanishes at both. Nothing in this chain looks at the size or sign of $x$.

**Setting.** For a shape parameter $z$ the three edge parameters are

$$
z, \qquad \frac{1}{1 - z}, \qquad 1 - \frac{1}{z},
$$

the cross-ratios seen from the three pairs of opposite edges. Write $\theta_1, \theta_2, \theta_3$ for their arguments, taken in $(-\pi, \pi]$. The Bloch–Wigner dilogarithm in Lobachevsky form is

$$
D(z) = \Lambda(\theta_1) + \Lambda(\theta_2) + \Lambda(\theta_3),
\qquad
\Lambda(\theta) = \tfrac12 \operatorname{Cl}_2(2\theta) = \tfrac12 \sum_{k \ge 1} \frac{\sin(2k\theta)}{k^2}.
$$

For $\operatorname{Im} z > 0$ the $\theta_i$ are the dihedral angles of the tetrahedron and $D(z)$ is its hyperbolic volume \cite{milnor1982}; this identification with the analytic Bloch–Wigner function is the classical input, cited and not reproved here \cite{zagier1986}. The proof below uses only the displayed formula.

**Step 1: the edge parameters of a real shape are real.** Let $x \in \mathbb{R}$. If $x \ne 0, 1$ then $1/(1 - x)$ and $1 - 1/x$ are quotients and differences of nonzero reals, hence real. At the two excluded points the formula is read with the convention $1/0 = 0$: at $x = 1$ the second parameter is $0$, and at $x = 0$ the third is $1 - 0 = 1$. In every case all three edge parameters are real numbers.

**Step 2: a real number has argument $0$ or $\pi$.** A real $r \ge 0$ lies on the non-negative real axis, so $\arg r = 0$ (including $r = 0$, where the argument is $0$ by convention); a real $r < 0$ lies on the negative real axis, so $\arg r = \pi$. By Step 1, each of $\theta_1, \theta_2, \theta_3$ is $0$ or $\pi$.

**Step 3: $\Lambda$ vanishes at $0$ and $\pi$.** At $\theta = 0$ and $\theta = \pi$ the argument $2\theta$ is $0$ or $2\pi$, so every term $\sin(2k\theta)/k^2$ of the Clausen series is $\sin(0) = 0$ or $\sin(2\pi k) = 0$. Hence $\Lambda(0) = \Lambda(\pi) = 0$. Geometrically, dihedral angles of $0$ and $\pi$ are those of a tetrahedron squashed into a plane, so there is no volume to measure.

**Conclusion.** Each of the three terms of $D(x)$ is $\Lambda(0)$ or $\Lambda(\pi)$, so $D(x) = 0$. All eight combinations of $0$ and $\pi$ give the same answer, which is why the proof needs no case analysis on whether $x < 0$, $0 < x < 1$ or $x > 1$: the trefoil's shapes $-1$ and $2$ are covered exactly as a shape in $(0, 1)$ is. ∎
