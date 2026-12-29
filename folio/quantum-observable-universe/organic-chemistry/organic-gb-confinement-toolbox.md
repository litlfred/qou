Let $R$ be a strict linearly ordered commutative ring equipped with invertible elements $q, q_{\mathrm{inv}} \in R$ satisfying $q \cdot q_{\mathrm{inv}} = 1$, $1 < q$, $0 < q_{\mathrm{inv}}$, and $10\hbar_q \le 1$, where $\hbar_q := 1 - q_{\mathrm{inv}}$, $h_q := q - q_{\mathrm{inv}}$, $d := q + q_{\mathrm{inv}}$, and $[3]_q := d^2 - 1$ ([the molecular Hopf chain definition](#def:molecular-hopf-chain), [the molecular Hopf ring definition](#def:molecular-hopf-ring), [the carbon valence remark](#rem:carbon-valence), [the organic chain taxonomy remark](#rem:organic-chain-taxonomy)). Let $E_\sigma, E_\pi, w_{\mathrm{gem}}, w_{\mathrm{gauche}}, t_\pi \in R$ satisfy $0 < E_\sigma$, $\hbar_q^2 E_\sigma < E_\pi < E_\sigma$, $0 < w_{\mathrm{gauche}} < w_{\mathrm{gem}}$, and $t_\pi \neq 0$, and let $(\delta_n)_{n \in \mathbb{N}}$ be a sequence in $R$ satisfying $\delta_{n+1} = \hbar_q \cdot 1 \cdot \delta_n$ for every $n \in \mathbb{N}$:

1. *Four-strand Catalan Temperley--Lieb valence basis and bond-multiplicity concavity.* The planar four-strand non-crossing pairing basis $\mathcal{B}_4$ has exact Catalan cardinality $|\mathcal{B}_4| = 14 = C_4$, the balanced quantum integer $[3]_q$ expands as $[3]_q = q^2 + 1 + q_{\mathrm{inv}}^2$, and each generator $E_i$ ($i \in \{1, 2, 3\}$) acting on the free module $R^{\mathcal{B}_4}$ by loop evaluation $d$ satisfies the Temperley--Lieb relation $E_i^2 = d\,E_i$ \cite{temperley-lieb1971}, in its diagrammatic presentation \cite{goodman-delaharpe-jones1989}. Furthermore, the cumulative single-, double-, and triple-bond energies $E_{\mathrm{bond}}(1) := E_\sigma$, $E_{\mathrm{bond}}(2) := E_\sigma + E_\pi$, and $E_{\mathrm{bond}}(3) := E_\sigma + E_\pi + \hbar_q^2 E_\sigma$ satisfy strict alkene addition-polymerization exothermicity and strict bond-order concavity (cf. the single-bond energies of \cite{pauling1932}):
$$
0 < 2\,E_{\mathrm{bond}}(1) - E_{\mathrm{bond}}(2),
\qquad
E_{\mathrm{bond}}(3) - E_{\mathrm{bond}}(2) < E_{\mathrm{bond}}(2) - E_{\mathrm{bond}}(1).
$$

2. *Inductive jet attenuation along saturated $\sigma$-chains.* For every graph-distance order $r \in \mathbb{N}$, the perturbation sequence $(\delta_n)_{n \in \mathbb{N}}$ obeys the geometric and decimal-digit decay bounds
$$
|\delta_r| \le \hbar_q^r\,|\delta_0|,
\qquad
10^r\,|\delta_r| \le |\delta_0|.
$$

3. *Edge-gauche branched-alkane stability ordering and $\mathbb{Z}^3$ chair cyclohexane zero tetrahedral defect.* For a saturated carbon skeleton with vertex carbon-carbon degrees $(k_v)$ and internal carbon-carbon edges $(u, v)$, define the geminal pair count $P_{\mathrm{gem}} := \sum_v \binom{k_v}{2}$, the staggered bond-edge gauche clash floor $g_{\min}(k_u, k_v) := (k_u - 1)(k_v - 1) - \min(k_u - 1, k_v - 1)$, and the core-cancelled branching stabilization functional $\mathcal{S}_{\mathrm{branch}} := w_{\mathrm{gem}} P_{\mathrm{gem}} - w_{\mathrm{gauche}} \sum_{(u,v)} g_{\min}(k_u, k_v)$. Across the three constitutional isomers of $\mathrm{C_5H_{12}}$ --- $n$-pentane $(P_{\mathrm{gem}}, G) = (3, 0)$, isopentane $(4, 1)$, and neopentane $(6, 0)$ --- $\mathcal{S}_{\mathrm{branch}}$ strictly orders stability as
$$
\mathcal{S}_{\mathrm{branch}}(n\text{-pentane}) < \mathcal{S}_{\mathrm{branch}}(\text{isopentane}) < \mathcal{S}_{\mathrm{branch}}(\text{neopentane}),
$$
while on the integer lattice $\mathbb{Z}^3$ the cyclic six-vector chair cyclohexane family $u_0 = (1, 1, 1)$, $u_1 = (1, -1, 1)$, $u_2 = (1, -1, -1)$, $u_3 = (-1, -1, -1)$, $u_4 = (-1, 1, -1)$, $u_5 = (-1, 1, 1)$ satisfies zero tetrahedral Gram angle defect at every vertex $i \in \{0, \ldots, 5\}$, the strain-free chair of \cite{sachse1890} (contrast Baeyer's planar strain theory \cite{baeyer1885}):
$$
3 + 3\,\langle -u_i,\,u_{(i+1) \bmod 6}\rangle = 0.
$$

4. *Uniform polyene Peierls transfer gap and algebraic H\"uckel $4m + 2$ versus $4m$ cyclic parity dichotomy.* Because $1 < q$ implies $h_q > 0$, the squared step gap satisfies $0 < h_q^2 E_\sigma$. Under single-site cyclic translation of $N$ fermions per spin sector, the Jordan--Wigner cyclic permutation parity $\varepsilon_{\mathrm{JW}}(N) := (-1)^{N - 1}$ satisfies $\varepsilon_{\mathrm{JW}}(2m + 1) = +1$ ($2N = 4m + 2$) and $\varepsilon_{\mathrm{JW}}(2(m + 1)) = -1$ ($2N = 4(m + 1)$). For every $m \in \mathbb{N}$ and $X \in R$, defining $Q_{4m}(X, m) := \sum_{j=0}^{2m+1}(-1)^{2m + 1 - j} X^{2j}$ and $Q_{4m+2}(X, m) := \sum_{j=0}^{2m}(-1)^{2m - j} X^{2j}$, the cyclic transfer polynomials factor identically in $R$ as \cite{huckel1931}
$$
X^{4(m+1)} - 1 = (X^2 + 1)\,Q_{4m}(X, m),
\qquad
X^{4m+2} - 1 = (X^2 + 1)\,Q_{4m+2}(X, m) - 2.
$$

5. *Carbonyl polarization discriminant widening and Woodward--Hoffmann cycloaddition parity.* For the two-port $\pi$-secular quadratic $X^2 - 2\delta X - t_\pi^2$ with cleared discriminant $\Delta_\pi(\delta, t_\pi) := 4\delta^2 + 4 t_\pi^2$, the oxygen Jucys--Murphy heteroatom shift $\delta_8 := (8 - 6) h_q = 2 h_q > 0$ strictly widens the bonding--antibonding discriminant $\Delta_\pi(0, t_\pi) < \Delta_\pi(\delta_8, t_\pi)$. For concerted suprafacial thermal cycloaddition of conjugated polyenes carrying $p, q \in \mathbb{N}$ double bonds across a bisecting mirror plane, reactant and product symmetric occupied orbital counts agree if and only if $p + q$ is odd \cite{woodward-hoffmann1969}:
$$
\left\lfloor \frac{p + 1}{2} \right\rfloor + \left\lfloor \frac{q + 1}{2} \right\rfloor
=
1 + \left\lfloor \frac{p}{2} \right\rfloor + \left\lfloor \frac{q}{2} \right\rfloor
\;\Longleftrightarrow\;
(p + q) \bmod 2 = 1.
$$

**Historical note.** For the orbital symmetry rule in item 5, Fukui reached the same kind of explanation independently, through the frontier orbitals introduced in 1952 with Yonezawa and Shingu \cite{fukui1952}.
