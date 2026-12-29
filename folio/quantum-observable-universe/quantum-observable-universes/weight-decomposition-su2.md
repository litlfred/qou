For $\mathrm{SU}(2)$, the :refterm[weight decomposition]{#weight-decomposition} is constructed explicitly by torus averaging. The :refterm[maximal torus]{#maximal-torus} $T = \mathrm{U}(1)$ of the matrices $t_\theta = \mathrm{diag}(e^{i\theta}, e^{-i\theta})$ acts on the coordinate ring $A = \mathcal{O}(\mathrm{SU}(2))$ by right translation, $(t_\theta \cdot f)(g) = f(g\, t_\theta)$. On the matrix entries of $g = \bigl(\begin{smallmatrix} \alpha & \beta \\ -\bar\beta & \bar\alpha \end{smallmatrix}\bigr)$ the action is diagonal: $\alpha$ and $\bar\beta$ have weight $1$, and $\beta$ and $\bar\alpha$ have weight $-1$.

For any integer weight $m \in \mathbb{Z}$, the isotypic projector is the Fourier integral:

$$
  e_m(f) = \frac{1}{2\pi}\int_0^{2\pi}
    e^{-im\theta}\,(t_{\theta} \cdot f)\,d\theta.
$$

Every $f \in A$ is a finite sum of its parts $e_m(f)$, and $e_m e_n = \delta_{mn}\, e_m$, because the integral of $e^{i(k-m)\theta}$ over a period is $2\pi$ for $k = m$ and $0$ otherwise. The weight-zero projector is $\mathrm{wt}_0 = e_0$, while the non-zero-weight projector is $\mathrm{wt}_{\neq 0} = \sum_{m \neq 0} e_m$, and $\mathrm{wt}_0 + \mathrm{wt}_{\neq 0} = \mathrm{id}$.

The decomposition extends in exactly one way to an algebra grading of the differential forms $\Omega^\bullet(A)$ in which $da$ has the weight of $a$. This is a general fact: a grading of a commutative algebra, over any commutative ring and by any commutative monoid, extends uniquely to its algebra of Kähler differential forms.
