Let $k$ be a commutative ring in which $10$ is invertible. Let $\mathcal{B} \subset \mathbb{P}^4_k$ be Bring's curve, given by $e_1 = e_2 = e_3 = 0$, let $\omega$ be its sheaf of differentials over $k$, and let
$$
R \;=\; k[x_0, x_1, x_2, x_3, x_4] / (e_1, e_2, e_3).
$$
Write $V(a,b,c) = (a-b)(a-c)(b-c)$.

**Proposition.**

1. *(Differentials.)* On the principal open locus $D_+(x_4)$ ($x_4 = 1$) the sheaf $\omega$ is free of rank one. It has a generator $\eta$ with
$$
dx_0 = V(x_1,x_2,x_3)\,\eta, \quad dx_1 = -V(x_0,x_2,x_3)\,\eta, \quad dx_2 = V(x_0,x_1,x_3)\,\eta, \quad dx_3 = -V(x_0,x_1,x_2)\,\eta .
$$
2. *(Canonical ring.)* The rule $x_i \mapsto x_i\,\eta$ defines an isomorphism of graded rings
$$
R \;\xrightarrow{\ \sim\ }\; \bigoplus_{m \ge 0} H^0(\mathcal{B}, \omega^{\otimes m}).
$$
3. *(Serre duality.)* The residue is an isomorphism $H^1(\mathcal{B}, \omega) \cong k$, and for every integer $n$ the product followed by the residue identifies
$$
H^1(\mathcal{B}, \omega^{\otimes (1-n)}) \;\cong\; \mathrm{Hom}_k\big(H^0(\mathcal{B}, \omega^{\otimes n}),\, k\big).
$$
In particular $H^1(\mathcal{B}, \mathcal{O})$ is free of rank four, dual to $H^0(\mathcal{B}, \omega) = \langle x_0, x_1, x_3, x_4 \rangle\, \eta$, and $H^1(\mathcal{B}, \omega^{\otimes m}) = 0$ for $m \ge 2$.
