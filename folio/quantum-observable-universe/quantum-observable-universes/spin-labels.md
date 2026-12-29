Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with $q$ not a root of unity or $q = 1$, and suppose $\mathbf{C} \simeq \mathrm{Rep}(G_q)$, the category of finite-dimensional type-$1$ modules of $U_q(\mathfrak{sl}_2)$, with $G_q = \mathrm{SU}_q(2)$ (at $q = 1$, $G = \mathrm{Aut}^{\otimes}(\tau) \cong \mathrm{SU}(2)$ and $\mathbf{C} \simeq \mathrm{Rep}(\mathrm{SU}(2))$; compare [$\mathrm{SU}(2)$ emergence](#thm:su2-emergence), which gives $G \subseteq \mathrm{SU}(2)$). Then the simple objects of $\mathbf{C}$, the simple type-$1$ modules, are indexed by a spin label $j \in \{0, \tfrac12, 1, \tfrac32, \ldots\}$, with $V_j$ denoting the simple object of fibre dimension $\dim \tau(V_j) = 2j + 1$ (its quantum dimension is $[2j+1]_q$). The :refterm[fundamental object]{#fundamental-object} is $V = V_{1/2}$, the unique simple object of fibre dimension 2. The adjoint object is $V_1 \cong \mathrm{Ad}(A)$, of fibre dimension 3.

```tex
\begin{equation}\label{eq:spin-labels-diagram}
\begin{tikzcd}[column sep=2em]
  V_0 = \varnothing & V_{1/2} = V & V_1 = \mathrm{Ad}(A) & V_{3/2} & \cdots
\end{tikzcd}
\qquad (\dim \tau(V_j) = 2j+1)
\end{equation}
```
