*Let $R$ be a commutative ring in which $210$ is a unit. Then the equations of degree three of the trefoil, drawn as the closure of $\sigma_0^3$, have a solution in which the product of the three states of every strand is $-1$. The regions are the one on the left of the braid, the one on its right, and the three between the strands, $0$, $1$ and $2$. The charges of a region are $\Delta_1$, $\Delta_2/\Delta_1$ and $\Delta_3/\Delta_2$, with*

| Region | left | right | $0$ | $1$ | $2$ |
|---|---|---|---|---|---|
| $\Delta_1$ | $1$ | $-5$ | $-3$ | $-2$ | $7$ |
| $\Delta_2$ | $1$ | $4$ | $4$ | $1$ | $-5$ |
| $\Delta_3$ | $1$ | $1$ | $-1$ | $-1$ | $-1$ |

The trefoil has a colouring with three colours. So its group has a homomorphism onto the permutations of three things that sends the meridians to the three transpositions. As a matrix of size three a transposition is a reflection: it is $1 + x\,\xi$ with $x = e_i - e_j$ and $\xi = -(e_i - e_j)^{\mathsf T}$, and $1 + \xi x = -1$. The three arcs on the left are the transpositions $(1\,2)$, $(2\,3)$ and $(1\,3)$, next to the regions $0$, $1$ and $2$. The matrices of the regions are $g_u = h\,\rho(\gamma_u)\,h'$ with
$$
  h = \begin{pmatrix} -2 & 2 & 1 \\ 2 & -1 & -1 \\ -9 & 5 & 4 \end{pmatrix}, \qquad
  h' = \begin{pmatrix} 1 & 1 & 2 \\ 2 & 3 & 7 \\ -1 & -3 & -7 \end{pmatrix} ,
$$
both of determinant $1$.

So a colouring by transpositions, which has a finite group as image and no hyperbolic structure behind it, can also give a solution. [Over an infinite field every such colouring of every link gives one](#thm:general-position-can-be-reached). [Transvections give other solutions](#prop:figure-eight-in-degree-three), where the product of the states is $1$. [These two are cases of one theorem](#thm:all-solutions-come-from-representations), which has all solutions.
