> *General Volume 1 foundation:* Milnor's theorem equating infimal total curvature to $2\pi$ times the bridge number is proved in Volume 1 ([Milnor's total-curvature bridge theorem](#meqou-geometry-and-mass:prop:milnor-total-curvature-bridge-number)).

*Let $L \subset \mathbb{R}^3$ be a tame knot or link, with total curvature $\int \kappa\, ds$ summed over its components. The infimum of the total curvature over smooth representatives of the isotopy class of $L$ equals $2\pi\, b(L)$, where $b(L)$ is the bridge number.*

**Proof.** The theorem is due to Milnor \cite{milnor1950}. The idea is that a direction $u$ sees the curve as a height function, that the total curvature is $2\pi$ times the average number of maxima of these heights, and that a curve squeezed onto one line has little curvature apart from its turning points on that line.

A link is tame here when it is ambient isotopic to a smooth link, and the isotopy class is the ambient one. Let a smooth representative have components $\gamma_1, \dots, \gamma_m$, each of period $1$ with velocity $v = \gamma_i' \ne 0$, and unit tangent $T = v/|v|$. Then $\int \kappa\, ds = \int_0^1 |T'|\, dt$, the length of the closed curve $T$ on the unit sphere. A time $t$ is critical for the height $\langle u, \gamma_i\rangle$ when $\langle u, v(t)\rangle = 0$, and nondegenerate when also $\langle u, v'(t)\rangle \ne 0$. The bridge number $b(L)$ is the least number of maxima of a height function with nondegenerate critical points, over all representatives and directions.

*Almost every direction is nondegenerate.* The velocity $v$ is periodic, continuous and nowhere zero, so $|v| \ge c$ for some $c > 0$. Cut $[0,1]$ into $n$ intervals. If $u$, with $|u| \le R$, has a degenerate critical point in the $i$-th interval, then both $\langle u, v\rangle$ and its derivative vanish there. As $v'$ is uniformly continuous, $|\langle u, v(i/n)\rangle| \le \delta_n$ with $n \delta_n \to 0$. These $u$ fill a slab of width at most $2\delta_n/c$ in the ball of radius $R$, and the $n$ slabs together have volume $O(n\delta_n)$, which tends to $0$.

*Lower bound.* Sample the tangents $T(0), T(1/n), \dots, T(1)$. The vectors $u$ of the unit ball with $\langle u, x\rangle > 0 > \langle u, y\rangle$ form a lune, which fills the fraction $\angle(x,y)/2\pi$ of the ball. Take $x$ and $y$ to be consecutive samples: at such $u$ the height rises at the first and falls at the second. A direction with nondegenerate critical points that is not orthogonal to any sample sees each of its maxima in this way once $n$ is large, and different maxima in different intervals. So by Fatou's lemma the average over $u$ of the number of maxima is at most
$$
  \liminf_{n \to \infty} \frac{1}{2\pi} \sum_{i} \angle\bigl(T(\tfrac{i}{n}), T(\tfrac{i+1}{n})\bigr) \;\le\; \frac{1}{2\pi} \int_0^1 |T'|\, dt .
$$
The last step holds because the angle of two unit vectors is their distance up to a cubic error, and the distance is at most the integral of $|T'|$ between the two times. Sum over the components. For almost every $u$ the total number of maxima is at least $b(L)$, so the total curvature is at least $2\pi\, b(L)$.

*Upper bound.* Choose a representative and a unit vector $u$ with exactly $b(L)$ maxima and nondegenerate critical points. For $0 < \varepsilon \le 1$ let $A_\varepsilon$ be the linear map that fixes $u$ and multiplies the plane orthogonal to $u$ by $\varepsilon$. The maps $A_s$ with $\varepsilon \le s \le 1$ join the identity to $A_\varepsilon$, so the image of the link under $A_\varepsilon$ is again a representative of $L$. Write $v = f u + w$ with $f = \langle u, v\rangle$ and $w \perp u$. The velocity of the image is $f u + \varepsilon w$.

Choose a short interval about each critical point, before $\varepsilon$ is chosen. Outside these intervals $|f|$ is bounded below, and the unit tangent of the image turns with speed $O(\varepsilon)$. At a critical point $f = 0$, so $w \ne 0$. Near it put $h = f/|w|$ and $e = w/|w|$. The unit tangent of the image is that of $(h/\varepsilon)\, u + e$, and since $u$ and $e$ are orthogonal unit vectors, its speed is at most
$$
  \frac{|(h/\varepsilon)'|}{1 + (h/\varepsilon)^2} + |e'| .
$$
The derivative of $h$ at the critical point is $f'/|w| \ne 0$, so $h$ is monotone nearby, and the first term is the absolute value of the derivative of $\arctan(h/\varepsilon)$. Its integral is at most $\pi$ for every $\varepsilon$. The integral of $|e'|$ is as small as wished on a short interval. So as $\varepsilon \to 0$ the total curvature of the image is at most $\pi$ times the number of critical points, plus an arbitrarily small number.

On a closed curve there are at most as many minima as maxima: after a minimum the height rises up to the next critical point, which is therefore a maximum, and two minima have different next critical points. So there are at most $2\, b(L)$ critical points, and the infimum is at most $2\pi\, b(L)$. $\square$
