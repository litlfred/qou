Let $G$ be a (not necessarily abelian) group and let $R$ be a commutative ring with unit group $R^\times$ carrying [the deformation parameter](#meqou-foundations:def:aether-parameter) and [the braid group](#meqou-foundations:def:braid-group).

1. (Simplicial non-abelian $2$-Stokes and Bianchi boundary law on $\Delta^3$.) *For any edge parallel transports $g_{01}, g_{02}, g_{03}, g_{12}, g_{13}, g_{23} \in G$ on $\Delta^3 = [v_0, v_1, v_2, v_3]$, the four $v_0$-basepointed triangular facet holonomies $f_{012} = g_{01} g_{12} g_{02}^{-1}$, $f_{013} = g_{01} g_{13} g_{03}^{-1}$, $f_{023} = g_{02} g_{23} g_{03}^{-1}$, and $f_{123}^{(0)} = g_{01}(g_{12} g_{23} g_{13}^{-1})g_{01}^{-1}$ satisfy*

$$
f_{012} f_{023} = f_{123}^{(0)} f_{013}, \qquad \bigl(f_{123}^{(0)}\bigr)^{-1} f_{012} f_{023} f_{013}^{-1} = 1.
$$

*For arbitrary $v_0$-basepointed surface holonomies $\Sigma_{012}, \Sigma_{023}, \Sigma_{123}^{(0)}, \Sigma_{013} \in G$, the $3$-curvature defect $\Omega(\Delta^3) = (\Sigma_{123}^{(0)})^{-1}\Sigma_{012}\Sigma_{023}\Sigma_{013}^{-1}$ satisfies $\Omega(\Delta^3) = 1$ if and only if $\Sigma_{012}\Sigma_{023} = \Sigma_{123}^{(0)}\Sigma_{013}$ \cite{baez-schreiber2007,yekutieli2015}.*

2. (Unipotent $U_3(R)$ Steinberg--Stokes $2 \leftrightarrow 3$ pentagon, shaped Regge cocycle, and class-$3$ $U_4(R)$ commutator.) *In the coordinate unipotent group $U_3(R)$ on $R^3$ with multiplication $(x_1, y_1, w_1)(x_2, y_2, w_2) = (x_1 + x_2,\, y_1 + y_2,\, w_1 + w_2 + x_1 y_2)$ and elementary Stokes walls $E_{12}(x) = (x, 0, 0)$, $E_{23}(y) = (0, y, 0)$, $E_{13}(w) = (0, 0, w)$, every $x, y, \delta \in R$ satisfy \cite{kashaev-luo-vartanov2016} (cf. the Stokes pentagon of \cite{gaiotto-moore-neitzke2013})*

$$
E_{12}(x) E_{23}(y) = E_{23}(y) E_{13}(x y) E_{12}(x), \qquad \bigl(E_{23}(y) E_{13}(x y + \delta) E_{12}(x)\bigr)^{-1} \bigl(E_{12}(x) E_{23}(y)\bigr) = E_{13}(-\delta),
$$

*with $E_{13}(-\delta) = 1$ if and only if $\delta = 0$. In the $6$-coordinate class-$3$ unipotent group $U_4(R)$ on $R^6$ with multiplication $(e_{12}, e_{23}, e_{34}, e_{13}, e_{24}, e_{14}) \cdot (e'_{12}, e'_{23}, e'_{34}, e'_{13}, e'_{24}, e'_{14}) = (e_{12} + e'_{12},\, e_{23} + e'_{23},\, e_{34} + e'_{34},\, e_{13} + e'_{13} + e_{12} e'_{23},\, e_{24} + e'_{24} + e_{23} e'_{34},\, e_{14} + e'_{14} + e_{12} e'_{24} + e_{13} e'_{34})$, the elementary Stokes generators satisfy the central triple commutator $[E_{12}^{(4)}(x),\, [E_{23}^{(4)}(y),\, E_{34}^{(4)}(z)]] = E_{14}^{(4)}(x y z)$.*

3. (Cleared Thurston shape cycle and division-free Newton--Hensel square-zero smoothness.) *Every cleared Thurston cross-ratio shape triple $(z, z', z'') \in (R^\times)^3$ satisfying $(1 - z) z' = 1$ and $z z'' = z - 1$ obeys $z z' z'' = -1$, $(1 - z') z'' = 1$, $z' z = z' - 1$, and $z + (z')^{-1} = z' + (z'')^{-1} = z'' + z^{-1} = 1$ \cite{thurston1978}. Moreover, for any $a, u_0 \in R$ satisfying $(1 - a u_0)^2 = 0$, the division-free Newton--Hensel update $u = u_0(2 - a u_0)$ satisfies $a u = 1$ without inverting $2$, so every Thurston shape triple lifts uniquely across any surjective ring homomorphism with square-zero kernel once the lift of $z$ is chosen \cite{lichtenbaum-schlessinger1967,schlessinger1968}.*

4. (Cleared Jackson $q$-Schwarz--Christoffel cusp $q$-difference transport and facet holonomy.) *For cusp $q$-exponents $q_a, q_b, q_c, q \in R^\times$ satisfying $q_a q_b q_c = q$, one has $q_c = q (q_a q_b)^{-1}$, and the cleared first-order $q$-Schwarz--Christoffel transport equation $(1 - q t) W_{q t} = q_a (1 - q_a q_b t) W_t$ is equivalent to the symmetric third-cusp equation (cf. \cite{jackson1905,faddeev_kashaev1994})*

$$
q_c (1 - q t) W_{q t} = q_a (q_c - q t) W_t,
$$

*specializing at $t = 0$ to $(W_{q t} = q_a W_t)$, where $W_{q t}$ and $W_t$ are the two independent slots of the cleared relation (for a single function $W$ both slots are $W(0)$, and the relation says $(1 - q_a) W(0) = 0$), at projective $\infty$ ($(u, v) = (1, 0)$ in $(v - q u) W_\infty = q_a (v - q_a q_b u) W_t$) to $(W_\infty = q_a q_c^{-1} W_t)$, and inducing flat simplicial cusp-facet holonomy $q_a q_b (q q_c^{-1})^{-1} = 1$ in $R^\times$.*
