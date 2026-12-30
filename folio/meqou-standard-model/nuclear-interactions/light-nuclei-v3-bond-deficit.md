Let $R$ be a commutative ring, let $z, h \in R$, and let $\mathrm{tr}_m \colon H_m(q) \to R$ denote the normalized Ocneanu--Markov trace on the $m$-strand Iwahori--Hecke algebra ($\sigma_i^2 = h\,\sigma_i + 1$, $\sigma_i^{-1} = \sigma_i - h$) in a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} ([Quantum Observable Universe](#meqou-foundations:def:quantum-observable-universe)), normalized by $\mathrm{tr}_m(1) = 1$ and top-strand stabilisation $\mathrm{tr}_{m+1}(w\,\sigma_{m-1}) = z\,\mathrm{tr}_m(w)$ ([Markov stabilisation](#prop:markov-stabilisation-needs-a-fresh-generator)) \cite{jones1987,wenzl1988}. For $k \in \{0, 1\}$, let $V_k^3 := (\sigma_k \sigma_{k+1}^{-1})^3$ be the three-strand Borromean core on strands $\{k, k+1, k+2\}$ entering the [categorical mass identity](#meqou-geometry-and-mass:def:mass-identity):

1. *Generic-$(z, h)$ permutation-basis Markov traces.* Over every commutative ring $R$, the three-strand core trace $t_3(z, h) := \mathrm{tr}_3(V_0^3)$ and the four-strand two-core bonded trace $t_4(z, h) := \mathrm{tr}_4(V_1^3 V_0^3)$ evaluate to
$$
t_3(z, h) = 1 + h^4 (z^2 - h z - 1), \qquad t_4(z, h) = 1 + h^4 (2 + h^2)(z^2 - h z - 1),
$$
with difference $t_3(z, h) - t_4(z, h) = -h^4(1 + h^2)(z^2 - h z - 1)$. In particular, both traces equal $1$ identically on the one-row Hecke quadratic locus $z^2 - h z - 1 = 0$.
2. *Two-row Markov rational closed form and $h^4, h^6$ expansion.* Whenever $q, q^{-1}, z, h \in R$ satisfy $q \cdot q^{-1} = 1$, $z(q^2 + 1) = q^3$, and $h = q - q^{-1}$, the $[2]_q^2 = h^2 + 4$-cleared Hecke quadratic defect equals $(h^2 + 4)(z^2 - h z - 1) = -(3 + h^2)$, whence
$$
(h^2 + 4)\,t_3(z, h) = 4 + h^2 - 3h^4 - h^6, \qquad (h^2 + 4)\,t_4(z, h) = 4 + h^2 - 6h^4 - 5h^6 - h^8,
$$
and $(h^2 + 4)\bigl(t_3(z, h) - t_4(z, h)\bigr) = h^4(1 + h^2)(3 + h^2)$. Over any field $F$ with $q \ne 0$, $q^2 + 1 \ne 0$, and $4 + h^2 - 3h^4 - h^6 \ne 0$, the two-core Markov ratio $r_2 := t_4(z, h) / t_3(z, h)$ at $z = q^3 / (q^2 + 1)$ satisfies
$$
1 - r_2 = \frac{h^4 (1 + h^2)(3 + h^2)}{4 + h^2 - 3h^4 - h^6} = \frac{3}{4} h^4 + \frac{h^6 (13 + 13h^2 + 3h^4)}{4(4 + h^2 - 3h^4 - h^6)}
$$
(the second equality when $4 \ne 0$ in $F$), with leading Taylor coefficients $\frac{3}{4} h^4 + \frac{13}{16} h^6$.

**Evaluation at the input $q_0$.** The :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0$ is an input, so the following values are an evaluation of the closed form in item 2, not part of the proposition. At $q = q_0$, the ratio $r_2$ at $h = q - q^{-1}$ and $z = q^3 / (q^2 + 1)$ satisfies $0 < r_2 < 1$ and
$$
\frac{1501}{1000000} < 1 - r_2 < \frac{1504}{1000000}, \qquad \frac{1503}{1000000} < \frac{1 - r_2}{r_2} < \frac{1507}{1000000} < \frac{21}{10000}.
$$
Consequently, for every positive energy scale $E > 0$ in $K$ and every binding readout $L \colon K \to K$ bounded above on $(0, 1]$ by the convex tangent envelope $L(1 / r_2) \le (1 - r_2) / r_2$ (including both the linear readout $1 - r_2$ and the extensive [logarithmic binding functional](#prop:binding-functional-is-the-log) $\ln(1 / r_2) = 0.0015039698\dots$), the single-bond energy $B_2 := E\,L(1 / r_2)$ obeys $B_2 < \frac{21}{10000}\,E = 0.0021\,E$: an unactivated single-channel $V^3$ Markov ratio alone yields keV-scale shifts ($6.30\,\mathrm{keV}$ at $E_0(q_0) = 4.186\,\mathrm{MeV}$) and cannot reach MeV-scale nuclear saturation without multi-channel loop-current activation and three-dimensional simplicial coordination.
