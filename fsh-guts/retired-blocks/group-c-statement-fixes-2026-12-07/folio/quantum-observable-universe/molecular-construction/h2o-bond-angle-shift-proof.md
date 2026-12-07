A harmonic well has its lowest point at its centre. Adding a linear term tilts the well without changing its curvature, and a tilted parabola is the same parabola slid sideways. Completing the square tells us how far it slides.

**Completing the square.** Let $a > 0$ and write the linear coefficient as $b = 2as$, that is $s = b/(2a)$, which is defined because $a \neq 0$. Expanding
$$
  a\bigl(\theta - (\theta_0 - s)\bigr)^2 \;=\; a(\theta-\theta_0)^2 + 2as(\theta - \theta_0) + as^2
$$
and using $2as = b$ gives, for every $\theta$,
$$
  a(\theta-\theta_0)^2 + b\,\theta \;=\; a\bigl(\theta - (\theta_0 - s)\bigr)^2 \;+\; \bigl(b\,\theta_0 - a s^2\bigr).
$$
The bracket on the right does not depend on $\theta$. The square is nonnegative and vanishes exactly at $\theta = \theta_0 - s$, and $a > 0$ keeps its sign. So the energy attains its least value at $\theta_{\min} = \theta_0 - b/(2a)$, and at no other angle.

**Linear response.** The minimiser moves linearly with the perturbation, with slope $-1/(2a)$: a stiffer well (larger $a$) responds less to the same lone-pair term. Because $a > 0$, the shift $\theta_{\min} - \theta_0 = -b/(2a)$ has the sign opposite to $b$. Hence $b > 0$ gives $\theta_{\min} < \theta_0$, $b < 0$ gives $\theta_{\min} > \theta_0$, and $b = 0$ leaves the symmetric angle in place.

**Application to water.** The reference angle $\theta_0$ is the tetrahedral angle of [the four hydrogen-bond directions](#prop:tetrahedral-hbond-directions), $\cos\theta_0 = -\tfrac13$. The model's input for [water](#def:h2o-molecular-braid) is the sign of the lone-pair term: the two lone pairs penalise the wider angle, which is $b > 0$. Given that sign, the previous paragraph closes the H–O–H angle below $\theta_0$. This argument fixes the direction of the shift. Its size $b/(2a)$, and hence the value of the bent angle, depends on the two coefficients $a$ and $b$, which the proposition does not compute; the closed angle quoted in the statement is the observed value of water, used as a comparison and not derived here. $\qquad\blacksquare$
