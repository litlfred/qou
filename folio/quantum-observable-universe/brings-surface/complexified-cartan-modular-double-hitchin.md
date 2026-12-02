*Let $R$ be a commutative ring, let $q_{1/2}, \tilde q_{1/2} \in R^{\times}$ be invertible half-twist parameters with $q = q_{1/2}^2$ and $\tilde q = \tilde q_{1/2}^2$, and let $B = \Sigma_4$ denote [Bring's surface](#def:brings-surface) of genus $g = 4$ and topological [Euler characteristic](#lem:brings-euler-characteristic) $\chi_{\mathrm{eu}}(B) = -6$ \cite{edge1978,riera-rodriguez-1992}.*

1. *(Complexified Cartan root scaling and polar split.) For every unit $z \in R^{\times}$, the diagonal matrix*

$$
D(z) \;=\; \begin{pmatrix} z & 0 \\ 0 & z^{-1} \end{pmatrix} \in \mathrm{SL}_2(R)
$$

*satisfies $\det D(z) = 1$, $D(z)D(w) = D(zw)$, and $\mathrm{tr}\,D(z) = z + z^{-1}$. On the standard Chevalley basis $E = [[0,1],[0,0]]$, $F = [[0,0],[1,0]]$, $H = [[1,0],[0,-1]]$ of $\mathfrak{sl}_2(R)$, adjoint conjugation $\mathrm{Ad}(D(z))(X) = D(z) X D(z)^{-1}$ acts with eigenvalues $(z^2, z^{-2}, 1)$. Given an involutive group automorphism $\bar{\cdot} : R^{\times} \to R^{\times}$ and a polar factorization $z = r u$ into a radial dilation $\bar r = r$ and a unitary twist $\bar u = u^{-1}$, the factors commute, $D(z) = D(r) D(u) = D(u) D(r)$, and recover $z \bar z = r^2$ and $z (\bar z)^{-1} = u^2$.*

2. *(Unit tangent bundle, Gysin torsion, and triangle-group obstruction.) Under uniformisation by the orientation-preserving $(2,4,5)$ von Dyck triangle group $\Delta^+(2,4,5) = \langle a, b, c \mid a^2 = b^4 = c^5 = abc = 1 \rangle$, the surface subgroup $\Gamma = \ker(\Delta^+(2,4,5) \twoheadrightarrow S_5)$ has index $[\Delta^+(2,4,5) : \Gamma] = |S_5| = 120$ on oriented flags of the unit tangent bundle $T^1 B = \Gamma \backslash \mathrm{PSL}(2,\mathbb{R})$. The Gysin sequence of $S^1 \to T^1 B \to B$ splits at $g = 4$ to give*

$$
H_1(T^1 B; \mathbb{Z}) \;\cong\; \mathbb{Z}^8 \oplus \mathbb{Z}/6\mathbb{Z},
$$

*with free Betti rank $b_1(B) = 2g = 8$ and fibre Euler torsion order $2g - 2 = -\chi_{\mathrm{eu}}(B) = 6$. Moreover, $\Delta^+(2,4,5)$ admits no surjective homomorphism onto the alternating group $A_5$: every homomorphism $\varphi : \Delta^+(2,4,5) \to A_5$ satisfies $\varphi(b)^2 = 1$ and has image of order at most $10 < 60 = |A_5|$.*

3. *(Modular-double tetrahedral $q$-Weyl algebra.) Let $\mathcal{W}_q(\Delta) \otimes_R \mathcal{W}_{\tilde q}(\Delta)$ be the Faddeev modular double \cite{kashaev1998,chekhov-fock1999,faddeev-kashaev-volkov2000,dimofte-gaiotto-gukov2013} generated in an $R$-algebra $A$ by opposite-edge units $(z, z', z'')$ at $q_{1/2}$ and $(\tilde z, \tilde z', \tilde z'')$ at $\tilde q_{1/2}$ satisfying $z z' = q z' z$, $z z' z'' = -q_{1/2}$, $\tilde z \tilde z' = \tilde q \tilde z' \tilde z$, $\tilde z \tilde z' \tilde z'' = -\tilde q_{1/2}$, and pairwise commutativity of $\{z, z'\}$ with $\{\tilde z, \tilde z'\}$. Then the third edge operators $z''$ and $\tilde z''$ commute with the entire opposite sector, the boundary Lagrangian operators $\hat A_{\Delta} = z'' + z^{-1} - 1$ and $\tilde{\hat A}_{\Delta} = \tilde z'' + \tilde z^{-1} - 1$ commute, an involutive modular swap exchanges the $q_{1/2}$ and $\tilde q_{1/2}$ sectors, and the cleared quadratic Casimirs $C_q = (q - q^{-1})^2 F E + q K + q^{-1} K^{-1}$ and $C_{\tilde q} = (\tilde q - \tilde q^{-1})^2 \tilde F \tilde E + \tilde q \tilde K + \tilde q^{-1} \tilde K^{-1}$ of $U_q(\mathfrak{sl}_2) \otimes_R U_{\tilde q}(\mathfrak{sl}_2)$ satisfy $[C_q, C_{\tilde q}] = 0$.*

4. *(Fuchsian saturation, Goldman strata, Verlinde spin count, and zero-mode density.) Every semistable split $\mathrm{SL}(2,\mathbb{C})$ Higgs bundle $E = L \oplus L^{-1}$ with off-diagonal Higgs field $\Phi = [[0,\beta],[\gamma,0]]$ on a smooth curve of genus $g \ge 2$ satisfies the algebraic Milnor--Wood bound $|2 \deg L| \le 2g - 2$. At $g = 4$, the $4g - 3 = 13$ flat $\mathrm{PSL}(2,\mathbb{R})$ Euler strata $e \in \{-6,\dots,6\}$ partition into $7$ even strata with vanishing second Stiefel--Whitney obstruction $w_2 = 0$ and $6$ odd obstructed strata with $w_2 = 1$; the Teichmüller Hitchin locus $E = K_B^{1/2} \oplus K_B^{-1/2}$ saturates $|e_{\mathrm{Fuch}}| = 6$ via the Harder--Narasimhan splitting jump $(0,0) \to (3,-3)$ across the $2^{g-1}(2^g + 1) = 136$ even theta characteristics $K_B^{1/2}$ (matching the level-$2$ $\mathrm{SU}(2)$ Verlinde dimension in the genus-$4$ sequence $(16, 136, 800, 3611)$ for $k = 1,2,3,4$ \cite{verlinde1988}), paired with $2^{g-1}(2^g - 1) = 120$ odd theta characteristics. On this extremal Fuchsian stratum, the Chern--Weil curvature integral $2\pi |e_{\mathrm{Fuch}}| = 12\pi$ equals the hyperbolic Gauss--Bonnet area of $B$, so the harmonic Betti density per unit Fuchsian curvature is*

$$
\frac{b_1(B)}{2\pi |e_{\mathrm{Fuch}}|} \;=\; \frac{8}{12\pi} \;=\; \frac{2}{3\pi}.
$$
