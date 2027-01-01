(a) Let $a$ and $a'$ be the numbers of corners bonded to $u$ and to $v$, and let $e$ be $1$ if $u$ and $v$ are bonded and $0$ if not. Then $a + a' + e = 3$, while $a + e \ge 2$ and $a' + e \ge 2$. Adding the last two gives $3 + e \ge 4$, so $e = 1$ and $a = a' = 1$. It remains to see that the two corners are the same. Here the lattice is needed, because a square would satisfy the counts. A site bonded to a corner differs from it by at most $1$ in each coordinate, so $u$ and $v$ lie among $64$ integer points. Going through them shows that two bonded sites with one corner each always share it: a site that closes a square on an edge of $T$ also touches a third corner.

(b) In the shape of (a) one corner has five bonds and the factor $3/5$, and all other factors are $1$. In the glued shape the two ends of the shared bond have five bonds each. Write $s$, $c$, $r$ for the positive square, cube and fourth roots of $3/5$. Counting terms by how many five-bonded sites they contain gives
$$
\begin{aligned}
B_{\text{halo}} &= b\,(5s + 4) + f\,(4c + 1) + t\,r, \\
B_{\text{glued}} &= b\,(s^2 + 8s + 2) + f\,(4c^2 + 4c) + 2t\,r^2 + h\,s^2 .
\end{aligned}
$$
The glued shape has two more bonds, three more triangles and one more tetrahedron. The caps take some of this back, but not all. The difference is
$$
b\,(s^2 + 3s - 2) + f\,(4c^2 - 1) + t\,r\,(2r - 1) + h\,s^2 .
$$
Each root of $3/5$ is larger than $1/2$, since a number in $(0, 1/2]$ has powers at most $1/2 < 3/5$. So $s^2 + 3s - 2 > \tfrac35 + \tfrac32 - 2 > 0$, $4c^2 > 1$ and $2r > 1$. The first term is positive and the others are not negative.
