Let $Q(A_3) = \{v \in \mathbb{Z}^4 \mid v_0 + v_1 + v_2 + v_3 = 0\}$ denote the root lattice of Wigner's spin--isospin Lie algebra $\mathfrak{sl}_4$ [@wigner1937; @cook-dallacasa1987], and let $D_3 = \{(x, y, z) \in \mathbb{Z}^3 \mid 2 \mid x + y + z\}$ denote the even-coordinate-sum face-centered cubic ($\mathrm{FCC}$) lattice with $12$-element nearest-neighbour shell $\mathcal{N}_{12} = \{(\pm 1, \pm 1, 0), (\pm 1, 0, \pm 1), (0, \pm 1, \pm 1)\}$.

1. ($Q(A_3) \simeq_{\mathbb{Z}} D_3$ root-lattice isometry and root--weight separation.) *The $\mathbb{Z}$-linear map $\Phi : Q(A_3) \to D_3$ defined by*
   $$
     \Phi(v_0, v_1, v_2, v_3) = (v_0 + v_1,\, v_0 + v_2,\, v_0 + v_3)
   $$
   *is a $\mathbb{Z}$-module isomorphism with inverse $\Phi^{-1}(x, y, z) = (s,\, x - s,\, y - s,\, z - s)$ where $x + y + z = 2s$, preserves the bilinear root inner product*
   $$
     \sum_{j=0}^{2} \Phi(u)_j\,\Phi(w)_j = \sum_{i=0}^{3} u_i\,w_i \qquad \forall\, u, w \in Q(A_3),
   $$
   *and maps the $12$ roots $e_i - e_j$ ($0 \le i \neq j \le 3$) of $\mathfrak{sl}_4$ bijectively onto $\mathcal{N}_{12}$. While $4\omega_1 = (3, -1, -1, -1)$ maps to $(2, 2, 2) \in 2\mathbb{Z}^3 \subset D_3$, the odd-sum body-center vector $(1, 1, 1)$ lies outside $D_3$: $Q(A_3) \cong D_3$ is the $\mathrm{FCC}$ root lattice, whereas the dual weight lattice $P(A_3) \cong D_3^*$ is body-centered cubic ($\mathrm{BCC}$).*

2. (Categorified Kashiwara crystal confinement and quartet closure.) *On a finite crystal graph $(B, e_i, f_i)$ with string-depth functionals $\varepsilon_i, \varphi_i$ [@kashiwara1990], equip $B_1 \times B_2$ with Kashiwara's tensor-product rule*
   $$
     f_i(b_1, b_2) = \begin{cases} (f_i b_1, b_2) & \text{if } \varphi_i(b_1) > \varepsilon_i(b_2), \\ (b_1, f_i b_2) & \text{otherwise}, \end{cases}
     \qquad
     e_i(b_1, b_2) = \begin{cases} (e_i b_1, b_2) & \text{if } \varphi_i(b_1) \ge \varepsilon_i(b_2), \\ (b_1, e_i b_2) & \text{otherwise}. \end{cases}
   $$
   *For the fundamental $\mathfrak{sl}_3$ colour crystal $\{0, 1, 2\}$, both the $1$-quark crystal and $2$-quark tensor crystal have zero crystal singlets ($\forall i,\, e_i b = \mathrm{none} \wedge f_i b = \mathrm{none}$), while the $3$-quark tensor crystal has a unique colour singlet $((0, 1), 2)$. For Wigner's fundamental $\mathfrak{sl}_4$ spin--isospin crystal $\{0, 1, 2, 3\}$, strictly antisymmetric $A$-fermion words have zero singlets for $A \in \{1, 2, 3\}$, a unique singlet $(((0, 1), 2), 3)$ at $A = 4$, and an empty antisymmetric single-shell state space for every $A \ge 5$.*

3. (Watson--Cserti $12$-neighbour harmonic identity.) *Over any commutative ring $R$, let $G_{\mathrm{comb}}, I_{\mathrm{FCC}} : \mathbb{Z}^3 \to R$ satisfy $I_{\mathrm{FCC}}(v) = 4\,G_{\mathrm{comb}}(v)$, constant value $G_{\mathrm{comb}}(e) = G_{\mathrm{comb}}(1, 1, 0)$ for all $e \in \mathcal{N}_{12}$ (in particular under octahedral signed-permutation invariance $O_h$), and the $12$-neighbour discrete Poisson equation $12\,G_{\mathrm{comb}}(\mathbf{0}) - \sum_{e \in \mathcal{N}_{12}} G_{\mathrm{comb}}(e) = 1$ [@watson1939-triple; @cserti2000]. Then*
   $$
     12\bigl(G_{\mathrm{comb}}(\mathbf{0}) - G_{\mathrm{comb}}(1, 1, 0)\bigr) = 1, \qquad
     6 \cdot 2\bigl(G_{\mathrm{comb}}(\mathbf{0}) - G_{\mathrm{comb}}(1, 1, 0)\bigr) = 1, \qquad
     3\bigl(I_{\mathrm{FCC}}(\mathbf{0}) - I_{\mathrm{FCC}}(1, 1, 0)\bigr) = 1.
   $$
