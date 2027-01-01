Let $x = (x_0, \ldots, x_{23}) \in \mathbb{R}^{24}$ be the dihedral angles, in units of $\pi$, of the ideal tetrahedra of SnapPy's eight-tetrahedron triangulation of the complement of the Borromean rings (the link $L6a4$), whose gluing equations are given below, tetrahedron $k$ carrying $x_{3k}, x_{3k+1}, x_{3k+2}$. Let $A \subset \mathbb{R}^{24}$ be the affine set cut out by the eight tetrahedron equations $x_{3k} + x_{3k+1} + x_{3k+2} = 1$ $(0 \le k \le 7)$ and the eight edge equations
$$
\begin{aligned}
  x_0 + x_1 + x_3 + x_5 + x_6 + x_{11} + x_{15} + x_{19} &= 2, &\qquad x_2 + x_4 + x_{13} + x_{23} &= 2,\\
  x_1 + x_5 + x_6 + x_8 + x_{14} + x_{15} + x_{16} + x_{22} &= 2, & x_2 + x_7 + x_{10} + x_{13} &= 2,\\
  x_0 + x_3 + x_9 + x_{11} + x_{12} + x_{18} + x_{19} + x_{21} &= 2, & x_4 + x_{17} + x_{20} + x_{23} &= 2,\\
  x_8 + x_9 + x_{12} + x_{14} + x_{16} + x_{18} + x_{21} + x_{22} &= 2, & x_7 + x_{10} + x_{17} + x_{20} &= 2 .
\end{aligned}
$$
Let $\sigma_0, \sigma_1, \sigma_2$ be the permutations of $\{0, \ldots, 23\}$
$$
\begin{aligned}
  \sigma_0 &= (0\,1)(3\,5)(6\,11)(7\,10)(8\,9)(12\,14)(15\,19)(16\,18)(17\,20)(21\,22),\\
  \sigma_1 &= (0\,3)(1\,5)(2\,4)(6\,15)(7\,17)(8\,16)(9\,18)(10\,20)(11\,19)(12\,21)(13\,23)(14\,22),\\
  \sigma_2 &= (0\,6\,14\,9)(1\,8\,12\,11)(2\,7\,13\,10)(3\,15\,22\,18)(4\,17\,23\,20)(5\,16\,21\,19),
\end{aligned}
$$
acting on points by $(x \circ \sigma_k)_i = x_{\sigma_k(i)}$. Call $x$ *fixed* if $x \circ \sigma_k = x$ for $k = 0, 1, 2$. Let
$$
  O_A = \{0, 1, 3, 5, 6, 8, 9, 11, 12, 14, 15, 16, 18, 19, 21, 22\}, \qquad
  O_B = \{2, 4, 7, 10, 13, 17, 20, 23\},
$$
and let $P \in \mathbb{R}^{24}$ have $P_i = 1/2$ for $i \in O_B$ and $P_i = 1/4$ for $i \in O_A$.

1. *(Symmetry.)* If $x \in A$, then $x \circ \sigma_k \in A$ for $k = 0, 1, 2$.
2. *(Orbit constancy.)* If $x$ is fixed, then $x_i = x_0$ for every $i \in O_A$ and $x_i = x_2$ for every $i \in O_B$.
3. *(Uniqueness.)* If $x \in A$ is fixed, then $x_0 = 1/4$ and $x_2 = 1/2$.
4. *(Existence.)* $P \in A$, and $P$ is fixed.

By parts 2 and 3, a fixed point of $A$ equals $P$; with part 4, $P$ is the unique fixed point of $A$. Its coordinates are positive, so it lies in the angle-structure polytope $A \cap (0,\infty)^{24}$ \cite{rivin1994, futer-gueritaud-angled, garoufalidis2012}. Each tetrahedron carries two coordinates from $O_A$ and one from $O_B$, so at $P$ every tetrahedron has angles $(\pi/4, \pi/4, \pi/2)$, the shape of the four tetrahedra into which a regular ideal octahedron is cut around one of its diagonals \cite{thurston1978}. A separate finite computation shows that $\sigma_0, \sigma_1, \sigma_2$ generate a group of order $16$ whose orbits on $\{0, \ldots, 23\}$ are exactly $O_A$ and $O_B$; this is not used in the proof. Nothing is claimed here about the other points of the polytope or about the volume functional.
