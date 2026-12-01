Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with $q$ not a root of unity. Because $\mathbf{C} \simeq \mathrm{Rep}(G_q)$ with $G_q = \mathrm{SU}_q(2)$ (at the symmetric point $q = 1$, $G = \mathrm{Aut}^{\otimes}(\tau) \cong \mathrm{SU}(2)$), the simple objects of $\mathbf{C}$ are indexed by a spin label $j \in \{0, \tfrac12, 1, \tfrac32, \ldots\}$, with $V_j$ denoting the simple object of fibre dimension $\dim \tau(V_j) = 2j + 1$ (its quantum dimension is $[2j+1]_q$). The :refterm[fundamental object]{#fundamental-object} is $V = V_{1/2}$, the unique simple object of fibre dimension 2. The adjoint object is $V_1 \cong \mathrm{Ad}(A)$, of fibre dimension 3. The fibre dimensions $\dim \tau(V_j) = 2j + 1$ rest on [rank two from unitarity](#prop:transcription-fibre-rank-two), under the dagger hypothesis of the [SU(2) emergence lemma](#lem:su2-emergence-dagger-unitarity).

```tex
\begin{equation}\label{eq:spin-labels-diagram}
\begin{tikzcd}[column sep=2em]
  V_0 = \mathbf{1} & V_{1/2} = V & V_1 = \mathrm{Ad}(A) & V_{3/2} & \cdots
\end{tikzcd}
\qquad (\dim \tau(V_j) = 2j+1)
\end{equation}
```
