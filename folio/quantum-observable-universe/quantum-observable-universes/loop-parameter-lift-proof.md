Everything comes from the quadratic $f(t) = t^2 + d\,t + 1$ and its derivative $f'(t) = 2t + d$ at the root $q$.

*Unit.* The equation says $q(q + d) = -1$, so $-(q + d)$ is an inverse of $q$. Hence $d = -q - q^{-1}$.

*Derivative and discriminant.* Expanding, $(2q + d)^2 = 4(q^2 + dq) + d^2 = -4 + d^2$. The derivative at the root squares to the discriminant, so it is a unit exactly when $d^2 - 4$ is.

*First-order lift.* In the dual numbers $\varepsilon^2 = 0$, so $(q + \eta\varepsilon)^2 + (d + \delta\varepsilon)(q + \eta\varepsilon) + 1$ has constant term $f(q) = 0$ and $\varepsilon$-coefficient $(2q + d)\eta + q\delta$. This is Newton's method in one step: $q + \eta\varepsilon$ is a root exactly when $(2q + d)\eta = -q\delta$. If $2q + d$ is a unit, this linear equation has the single solution $\eta = -q\delta\,(2q + d)^{-1}$.

*Branch point.* If $2q + d = 0$ the equation becomes $q\delta = 0$, and $q$ is a unit, so $\delta = 0$. No ring division is used anywhere; the only inverse taken is that of the unit $2q + d$, given as a hypothesis.
