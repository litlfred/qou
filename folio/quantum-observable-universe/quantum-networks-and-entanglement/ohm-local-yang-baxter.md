Let $R$ be a commutative ring. For $r \in R$ let
$$
\varphi(r) = \begin{pmatrix} r & 1 + r \\ 1 - r & -r \end{pmatrix},
$$
and let $\varphi_{ij}(r)$ be the $3 \times 3$ matrix that acts as $\varphi(r)$ on coordinates $i, j$ and as the identity on the third. If $x_1, x_2, x_3 \in R$ and $x_2' = x_1 + x_3 - x_1 x_2 x_3$ is a unit, then with $x_1' = x_1 x_2 / x_2'$ and $x_3' = x_3 x_2 / x_2'$ the *local Yang–Baxter equation* holds \cite{gorbounov-talalaev2019}:
$$
\varphi_{12}(x_1)\,\varphi_{13}(x_2)\,\varphi_{23}(x_3) = \varphi_{23}(x_3')\,\varphi_{13}(x_2')\,\varphi_{12}(x_1') .
$$

The operator $\varphi(r)$ is Ohm's law on one edge \cite{gorbounov-talalaev2019}. Suppose the edge has resistance $r$, the edge carries the two potentials and the two currents at its ends, and we write $x, y$ and $x', y'$ for the incoming and outgoing combinations. Then Ohm's law and current conservation $x + y = x' + y'$ give exactly $(x', y') = \varphi(r)(x, y)$. The equation says that three such edges can be passed through each other. The price is the change of parameters $(x_1, x_2, x_3) \mapsto (x_1', x_2', x_3')$, which is the parameter map of the electrical braid family at $t = -1$. Unlike the scalar Yang–Baxter equation, the local form lets the parameters change. This is what feeds Zamolodchikov's tetrahedron equation on the medial graph of a network \cite{gorbounov-talalaev2019}.
