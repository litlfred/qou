*Let a trivalent graph have $V$ vertices, $E$ edges and faces $f$ of sizes $d_f$, with $3V = 2E$ and $\sum_f d_f = 2E$. Let $F$ be the number of faces.*

1. *$\sum_f (6 - d_f) = 6(V - E + F)$ (`web_curvature_sum`).*
2. *If $E + 2 \leq V + F$, some face has $d_f < 6$ (`closed_planar_web_has_elliptic_face`). If moreover every $d_f$ is even, some face has $d_f \leq 4$ (`closed_planar_bipartite_web_has_reducible_face`).*
3. *If $V + F = E$ and every $d_f \geq 6$, then every $d_f = 6$ (`torus_nonelliptic_web_all_hexagons`).*
4. *For a web in a disk with $V$ interior vertices, $E$ edges, $b$ boundary points, internal faces of sizes $d_i$ and $b$ boundary faces meeting $e_k$ edges, assume $3V + b = 2E$, $\sum_i d_i + \sum_k e_k = 2E$ and $V + F_{\mathrm{int}} + b = E + 1$. Then $\sum_i (6 - d_i) + \sum_k (4 - e_k) = 6$ (`disk_web_curvature_sum`). If every $d_i \geq 6$, some $e_k \leq 3$ (`nonelliptic_disk_web_has_short_boundary_face`).*

Read for Kuperberg's $A_2$ spider \cite{kuperberg1996}, item 2 says that a closed bipartite planar web has a circle, bigon or square face, which are the faces the three spider relations remove. Item 3 says that on a torus a web with no such face is all hexagons. Item 4 is the boundary-face bound used in the basis arguments for disk webs.

> **Scope.** Euler's formula for the sphere ($E + 2 \leq V + F$), the torus ($V + F = E$) and the disk is a hypothesis of each statement, not proved. No embedding is formalised; the statements are arithmetic in the counts. The reading as statements about spider relations is cited, not proved.
