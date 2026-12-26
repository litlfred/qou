The idea is to restrict $\mathcal{V}$ to the segment from $P$ to $x$. On that segment $\mathcal{V}$ is concave, and strictly concave when some tetrahedron moves. Its derivative at $P$ is zero, because the gradient of $\mathcal{V}$ at $P$ is a combination of the defining equations of $A$. A strictly concave function on $[0, 1]$ with zero slope at $0$ has a smaller value at $1$ than at $0$.

**Step 1: the segment stays in the open polytope.** For $0 \le s \le 1$ let $x(s) = P + s(x - P)$. Each coordinate $P_i + s(x_i - P_i) = (1 - s) P_i + s x_i$ is a convex combination of two positive numbers, so it is positive (`pos_on_segment`, over any ordered ring). The defining equations of $A$ are affine and hold at both ends, so they hold along the segment. In each tetrahedron the direction $u = \pi(x - P)$ satisfies $u_{3k} + u_{3k+1} + u_{3k+2} = 0$, since both tetrahedron sums equal $1$.

**Step 2: concavity along the segment.** Write $g(s) = \mathcal{V}(x(s))$ as the sum over $k$ of
$$
  g_k(s) = \Lambda(\pi P_{3k} + s u_{3k}) + \Lambda(\pi P_{3k+1} + s u_{3k+1}) + \Lambda(\pi P_{3k+2} + s u_{3k+2}) .
$$
By Step 1, $[0, 1]$ lies in the interval on which the three angles of tetrahedron $k$ are positive. If $(u_{3k}, u_{3k+1})$ is not zero, the direction is nonzero, and Theorem \ref{thm:rivin-concavity-one-tetrahedron} makes $g_k$ strictly concave on $[0, 1]$. If $u_{3k} = u_{3k+1} = 0$, then $u_{3k+2} = 0$ too and $g_k$ is constant. So every $g_k$ is concave. The tetrahedron $k$ of the hypothesis has $x_{3k} \ne P_{3k}$ or $x_{3k+1} \ne P_{3k+1}$, so its $g_k$ is strictly concave. A sum of concave functions with one strictly concave term is strictly concave, so $g$ is strictly concave on $[0, 1]$.

**Step 3: the first derivative at $P$ vanishes.** Each angle at $P$ lies in $(0, \pi)$, where $\Lambda'(\theta) = -\log(2\sin\theta)$. So
$$
  g'(0) = -\sum_{i=0}^{23} \log\bigl(2 \sin(\pi P_i)\bigr)\, \pi (x_i - P_i) .
$$
At $P$, $\log(2\sin(\pi/4)) = \tfrac12 \log 2$ on $O_A$, and $\log(2 \sin(\pi/2)) = \log 2$ on $O_B$. Put $\delta = x - P$ and $S_A = \sum_{i \in O_A} \delta_i$, $S_B = \sum_{i \in O_B} \delta_i$. Then
$$
  g'(0) = -\tfrac{\pi \log 2}{2}\, S_A - \pi \log 2 \, S_B .
$$
This is a combination of the homogeneous equations satisfied by $\delta$, which lies in the direction space of $A$. Each tetrahedron has two indices in $O_A$ and one in $O_B$. So the sum over all eight tetrahedron equations is $S_A + S_B = 0$. The four edge equations of length four, on $\{2, 4, 13, 23\}$, $\{2, 7, 10, 13\}$, $\{4, 17, 20, 23\}$ and $\{7, 10, 17, 20\}$, use only indices of $O_B$, and each index of $O_B$ occurs in exactly two of them. So their sum is $2 S_B = 0$. Hence
$$
  g'(0) = -\tfrac{\pi \log 2}{2}\,(S_A + S_B) - \tfrac{\pi \log 2}{4}\,(2 S_B) = 0 .
$$
This is the only place where the edge equations enter, and it is why the maximiser is not the one-tetrahedron maximum.

**Step 4: comparison.** For a strictly concave differentiable function on $[0, 1]$, the slope of the chord from $0$ to $1$ is strictly less than the derivative at $0$. So $g(1) - g(0) < g'(0) = 0$. Since $g(0) = \mathcal{V}(P)$ and $g(1) = \mathcal{V}(x)$, this gives $\mathcal{V}(x) < \mathcal{V}(P)$. ∎
