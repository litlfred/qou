The symmetry first forces a fixed point to take only two values, one on $O_A$ and one on $O_B$. The sixteen equations then collapse to three, and two of them already determine both values.

*Part 1.* Substituting $x \circ \sigma_k$ into a defining equation of $A$ replaces each $x_i$ by $x_{\sigma_k(i)}$. For each generator, the image of the index set of every tetrahedron equation is the index set of another tetrahedron equation, and likewise for the edge equations; for instance $\sigma_0$ maps $\{6, 7, 8\}$ to $\{11, 10, 9\}$ and the edge $\{2, 4, 13, 23\}$ to itself. Since the right-hand sides agree within each family ($1$ for tetrahedra, $2$ for edges), each equation for $x \circ \sigma_k$ is one of the equations for $x$. So $x \circ \sigma_k \in A$ whenever $x \in A$. In the Lean proof the equations are written out and each is closed by linear arithmetic.

*Part 2.* If $x$ is fixed, then $x_{\sigma_k(i)} = x_i$ for every index $i$ and generator $k$, so $x$ is constant along every step $i \mapsto \sigma_k(i)$. It suffices to reach every index of $O_A$ from $0$, and every index of $O_B$ from $2$, by such steps. For $O_A$:
$$
\begin{gathered}
  0 \xrightarrow{\sigma_0} 1,\quad 0 \xrightarrow{\sigma_1} 3,\quad 0 \xrightarrow{\sigma_2} 6,\quad
  1 \xrightarrow{\sigma_1} 5,\quad 1 \xrightarrow{\sigma_2} 8,\quad 6 \xrightarrow{\sigma_0} 11,\quad 6 \xrightarrow{\sigma_2} 14,\quad 3 \xrightarrow{\sigma_2} 15,\\
  8 \xrightarrow{\sigma_0} 9,\quad 8 \xrightarrow{\sigma_2} 12,\quad 5 \xrightarrow{\sigma_2} 16,\quad 15 \xrightarrow{\sigma_0} 19,\quad 15 \xrightarrow{\sigma_2} 22,\quad 16 \xrightarrow{\sigma_0} 18,\quad 16 \xrightarrow{\sigma_2} 21 .
\end{gathered}
$$
For $O_B$:
$$
  2 \xrightarrow{\sigma_1} 4,\quad 2 \xrightarrow{\sigma_2} 7,\quad 7 \xrightarrow{\sigma_0} 10,\quad 7 \xrightarrow{\sigma_2} 13,\quad 4 \xrightarrow{\sigma_2} 17,\quad 17 \xrightarrow{\sigma_0} 20,\quad 17 \xrightarrow{\sigma_2} 23 .
$$
Each arrow is read off the cycle decomposition, and following the arrows back to $0$ or $2$ gives the claim.

*Part 3.* Let $x \in A$ be fixed, and put $a = x_0$, $b = x_2$. By part 2 every coordinate indexed by $O_A$ equals $a$ and every coordinate indexed by $O_B$ equals $b$. Every index in the first edge equation lies in $O_A$, so that equation reads $8a = 2$ and $a = 1/4$. Every index in the second edge equation $x_2 + x_4 + x_{13} + x_{23} = 2$ lies in $O_B$, so it reads $4b = 2$ and $b = 1/2$. The other equations add nothing new: the remaining long edge equations also read $8a = 2$, the remaining short ones $4b = 2$, and each tetrahedron equation reads $2a + b = 1$, since each tetrahedron has two indices in $O_A$ and one in $O_B$. So the system is overdetermined, and the value $2 \cdot \tfrac14 + \tfrac12 = 1$ shows it is consistent at the fixed point.

*Part 4.* By the count just made, $P$ satisfies every tetrahedron equation, since $\tfrac14 + \tfrac14 + \tfrac12 = 1$, every long edge equation, since $8 \cdot \tfrac14 = 2$, and every short one, since $4 \cdot \tfrac12 = 2$. Each generator maps $O_A$ to $O_A$ and $O_B$ to $O_B$, as the cycle decompositions show: no cycle mixes the two sets. Since $P$ is constant on each set, $P_{\sigma_k(i)} = P_i$ for every $i$ and $k$. In the Lean proof this is checked index by index.
