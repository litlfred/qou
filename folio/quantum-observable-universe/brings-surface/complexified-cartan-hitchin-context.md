This remark collects the readings of [the complexified Cartan, modular double and Hitchin proposition](#prop:complexified-cartan-modular-double-hitchin) that the proposition itself does not prove.

*The unit tangent bundle.* Under uniformisation by the orientation-preserving $(2,4,5)$ von Dyck triangle group $\Delta^+(2,4,5) = \langle a, b, c \mid a^2 = b^4 = c^5 = abc = 1 \rangle$, the surface subgroup $\Gamma = \ker(\Delta^+(2,4,5) \twoheadrightarrow S_5)$ has index $[\Delta^+(2,4,5) : \Gamma] = |S_5| = 120$ on oriented flags of the unit tangent bundle $T^1 B = \Gamma \backslash \mathrm{PSL}(2,\mathbb{R})$. The Gysin sequence of $S^1 \to T^1 B \to B$ splits at $g = 4$ to give

$$
H_1(T^1 B; \mathbb{Z}) \;\cong\; \mathbb{Z}^8 \oplus \mathbb{Z}/6\mathbb{Z},
$$

with free Betti rank $b_1(B) = 2g = 8$ and fibre Euler torsion order $2g - 2 = -\chi_{\mathrm{eu}}(B) = 6$. This description of the homology is an input; $H_1(T^1 B)$ is not computed.

*Flat bundles and theta characteristics.* By Goldman's theorem the integers $e$ with $|e| \le 6$ label the $13$ components of the $\mathrm{PSL}(2,\mathbb{R})$ character variety of $B$, the $7$ even ones lifting to $\mathrm{SL}(2,\mathbb{R})$ ($w_2 = 0$) and the $6$ odd ones obstructed ($w_2 = 1$). The Teichmüller--Hitchin locus $E = K_B^{1/2} \oplus K_B^{-1/2}$ has Harder--Narasimhan splitting jump $(0,0) \to (3,-3)$ across the $136$ even theta characteristics $K_B^{1/2}$, paired with $120$ odd ones; $136$ is also the level-$2$ $\mathrm{SU}(2)$ Verlinde dimension at genus $4$, in the sequence $(16, 136, 800, 3611)$ for $k = 1,2,3,4$ \cite{verlinde1988}. These four numbers are proved in [the Verlinde proposition](#prop:observable-mtc-verlinde), with $N = k + 2$. At level $2$ and genus $g$ it gives $2^{g-1}(2^g + 1)$, which is the number of even theta characteristics for every $g$. On the extremal Fuchsian stratum the Chern--Weil curvature integral $2\pi |e_{\mathrm{Fuch}}| = 12\pi$ equals the hyperbolic Gauss--Bonnet area of $B$, and the harmonic Betti density per unit Fuchsian curvature is $b_1(B)/(2\pi|e_{\mathrm{Fuch}}|) = 8/(12\pi) = 2/(3\pi)$.
