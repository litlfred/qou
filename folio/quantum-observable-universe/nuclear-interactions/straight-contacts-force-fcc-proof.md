The four points force half of $\Lambda$ into $S$. That half leaves no room for a contact in any other direction.

*Step 1: the forced points.* Reversing the tetrahedron through each of its corners gives four new tetrahedra, and reversing those again moves the first one by twice each of its edges at the origin: by $(2,2,0)$, $(2,0,2)$, $(0,2,2)$ and their negatives. So $S$ contains the four corners moved by every sum of these vectors. Call this set $E$. It consists of the points of $\mathbb{Z}^3$ with all coordinates even and sum divisible by $4$, and those with an odd coordinate and sum $\equiv 2 \pmod 4$. It is half of $\Lambda$. The symmetries of the tetrahedron, and those that exchange its corners, carry $E$ to itself.

*Step 2: a contact at a point of $E$.* By symmetry take the point to be the origin. Let $d = (x, y, z) \in S$ touch it, so $|d|^2 = 2$, and suppose $d \notin \Lambda$. The contact runs on, so $2d \in S$. We may also take $x$ to be the largest coordinate in size and positive. Since $d$ keeps its distance from $(1,1,0)$, $(1,0,1)$ and $(0,-1,-1)$,
$$x + y \le 1, \qquad x + z \le 1, \qquad y + z \ge -1,$$
and since $2d$ keeps its distance from $(2,-2,0)$, $(2,0,-2)$, $(3,-1,0)$ and $(3,0,-1)$,
$$x - y \le \tfrac74, \qquad x - z \le \tfrac74, \qquad 3x - y \le 4, \qquad 3x - z \le 4.$$
These leave no room for $|d|^2 = 2$. First, $x \ge \tfrac45$, because $|d|^2 \le 3x^2$. If $y < -\tfrac12$, then $|z| \le \tfrac12$, $|y| \le \tfrac74 - x$ and $x \le \tfrac76$, so $|d|^2 \le x^2 + (\tfrac74 - x)^2 + \tfrac14 < 2$. The case $z < -\tfrac12$ is the same. If both are at least $-\tfrac12$, then $y^2, z^2 \le \tfrac14$ gives $x \ge \tfrac65$, hence $|y|, |z| \le \tfrac25$, and $x \le \tfrac54$ gives $|d|^2 \le \tfrac{25}{16} + \tfrac{8}{25} < 2$.

*Step 3: a contact at any other point $u$ of $\Lambda$.* By symmetry take the coordinates of $u$ to be even. Then $E$ contains $u \pm (1,-1,0)$, $u \pm (1,1,2)$ and the points obtained by permuting coordinates. Let $u + d$ be in $S$, with $|d|^2 = 2$ and $d \notin \Lambda$. Keeping its distance from these points gives
$$|x - y|, |x - z|, |y - z| \le 1, \qquad |x + y + z + t| \le 3 \text{ for } t = x, y, z.$$
We may take $x \ge y \ge z$ and $s = x + y + z \ge 0$. Put $D = x - z \le 1$. Then $3x \ge s + D$, so $s \le \tfrac14(9 - D)$, and
$$3|d|^2 = s^2 + (x-y)^2 + (y-z)^2 + D^2 \le \tfrac1{16}(9 - D)^2 + 2D^2 \le 6.$$
Equality needs $D = 1$ and $x = y$, which is $d = (1,1,0)$, a point of $\Lambda$ after all.

*Step 4.* So a contact at a point of $\Lambda$ leads to a point of $\Lambda$. Every point of $S$ is reached from the origin by contacts, hence $S \subseteq \Lambda$.

*The converse.* In $\Lambda$ a squared distance is an even integer, so it is at least $2$ between different points. If $u, v \in \Lambda$ then $2u - v \in \Lambda$. The vectors $(1,1,0)$, $(1,0,1)$ and $(0,1,1)$ generate $\Lambda$, and each is a contact, so any two points are joined. $\square$
