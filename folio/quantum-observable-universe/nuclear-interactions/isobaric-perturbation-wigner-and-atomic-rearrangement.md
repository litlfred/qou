Let $R$ be a strict linearly ordered commutative ring, let $V_{\mathrm{vol}}, V_{\mathrm{surf}}, V_{\mathrm{str}} : \mathbb{N} \to R$ and $B_{\mathrm{iso}} : \mathbb{N} \to \mathbb{N} \to \mathbb{N} \to R$ be arbitrary maps, let $Z, N \in \mathbb{N}$ satisfy $1 \le Z$ and $1 \le N$, let $Z_z, N_z \in \mathbb{Z}$ satisfy $2 \le N_z - Z_z$, let $a_{\mathrm{sym}}, w_{\mathrm{tet}}, s, \theta_{\mathrm{eff}}^2 \in R$ satisfy $0 < w_{\mathrm{tet}}$, $0 < s$, and $0 \le \theta_{\mathrm{eff}}^2 < 1$, and let $m_{\mathfrak{p}}, m_{\mathfrak{n}}, m_e, \Delta m_{np}, Q_n, B_{\mathrm{par}}, B_{\mathrm{dau}}, E_h, c_{\mathrm{num}}, c_{\mathrm{den}}, r_0, r_1 \in R$ together with $B_e : \mathbb{N} \to R$ satisfy $\Delta m_{np} = m_{\mathfrak{n}} - m_{\mathfrak{p}}$, $Q_n = \Delta m_{np} - m_e$, $0 < E_h$, $0 < c_{\mathrm{den}} \le 2 c_{\mathrm{num}}$, $0 < r_0$, $0 < r_1$, $r_0^3 = Z$, and $r_1^3 = Z + 1$ ([Quantum Observable Universe](#def:quantum-observable-universe), [categorical Lagrangian](#def:categorical-lagrangian), [aether deformation parameter](#def:aether-parameter)):

1. *:refterm[Pre-Archimedean shared-mass-number isobaric core cancellation]{#shared-core-isobaric-cancellation}.* Define the macroscopic mass-number core $B_{\mathrm{core}}(A) := V_{\mathrm{vol}}(A) - V_{\mathrm{surf}}(A) + V_{\mathrm{str}}(A)$ \cite{strutinsky1967,moller1995} and total binding $B(Z', N') := B_{\mathrm{core}}(Z' + N') + B_{\mathrm{iso}}(Z' + N', Z', N')$. Along every isobaric $\beta^-$ step $(Z, N) \to (Z + 1, N - 1)$ with $1 \le N$, the bulk volume, surface, and smooth Strutinsky mass-number terms cancel identically in $R$ prior to Archimedean evaluation:
$$
B(Z + 1, N - 1) - B(Z, N) = B_{\mathrm{iso}}(Z + N, Z + 1, N - 1) - B_{\mathrm{iso}}(Z + N, Z, N).
$$

2. *:refterm[Wigner supermultiplet $\alpha$-step invariance and isobaric $\beta^-$ linear kink]{#wigner-su4-isobaric-step}.* Define the pure quadratic isospin Casimir $C_{\mathrm{par}}(Z', N') := (N' - Z')^2 \in R$ and the linear-kink form $C_{\mathrm{kink}}(Z', N') := |N' - Z'|\bigl(|N' - Z'| + 4\bigr) \in R$, which is $4T(T+2)$ for $T = |N' - Z'|/2$ and is not the $\mathrm{SU}(4)$ Casimir $T(T+4)$ of the supermultiplet $(T, 0, 0)$ \cite{wigner1937} ([demand stability](#prop:demand-stability)). Along every $\alpha$-decay step $(Z_z, N_z) \to (Z_z - 2, N_z - 2)$, the linear-kink form is preserved and contributes zero fixed-scale $Q_\alpha$ shift, whereas along the neutron-rich isobaric $\beta^-$ step $(Z_z, N_z) \to (Z_z + 1, N_z - 1)$ with $2 \le N_z - Z_z$, the linear-kink jump exceeds the pure parabolic jump by the constant positive offset $8$:
$$
C_{\mathrm{kink}}(Z_z - 2, N_z - 2) = C_{\mathrm{kink}}(Z_z, N_z),
\qquad
\bigl(-a_{\mathrm{sym}}\,C_{\mathrm{kink}}(Z_z - 2, N_z - 2)\bigr) + \bigl(-a_{\mathrm{sym}}\,C_{\mathrm{kink}}(2, 2)\bigr) - \bigl(-a_{\mathrm{sym}}\,C_{\mathrm{kink}}(Z_z, N_z)\bigr) = 0,
$$
$$
C_{\mathrm{par}}(Z_z, N_z) - C_{\mathrm{par}}(Z_z + 1, N_z - 1) = 4\bigl(|N_z - Z_z| - 1\bigr),
\qquad
C_{\mathrm{kink}}(Z_z, N_z) - C_{\mathrm{kink}}(Z_z + 1, N_z - 1) = 4\bigl(|N_z - Z_z| - 1\bigr) + 8.
$$

3. *:refterm[Racah--Lipkin--Nogami projected seniority gap and deformed Nilsson bounds]{#lipkin-nogami-deformed-gap}.* Define the four-times-cleared Racah seniority pairing energy $E_{\mathrm{sen},4}(G; \Omega, N_p, \nu) := -G\,(N_p - \nu)(2\Omega + 2 - N_p - \nu) \in R$ \cite{bohr-mottelson-pines1958,gallagher-moszkowski1958} and the twice-cleared deformed Lipkin--Nogami pairing gap $\Delta_{\mathrm{LN},2}(w_{\mathrm{tet}}, s, \theta_{\mathrm{eff}}^2) := (7 - \theta_{\mathrm{eff}}^2)\,w_{\mathrm{tet}}\,s \in R$ \cite{nilsson1955} ([Nilsson quadrupole trace-zero law](#thm:nilsson-deformed-shell-and-oddodd-pairing), [Jones--Wenzl ribbon spin--orbit shape](#prop:framing-spin-orbit-belt-scale)). At twelve-neighbour Kramers degeneracy $\Omega = 6$, the centered three-point seniority gap around half-filling $N_p = 6$ equals $28\,w_{\mathrm{tet}}$ (lifting mean-field $3\,w_{\mathrm{tet}}$ to $\tfrac{7}{2} w_{\mathrm{tet}}$), and every bounded quadrupole attenuation $0 \le \theta_{\mathrm{eff}}^2 < 1$ interpolates strictly between the bare mean-field and spherical seniority limits:
$$
\bigl(E_{\mathrm{sen},4}(w_{\mathrm{tet}}; 6, 7, 1) + E_{\mathrm{sen},4}(w_{\mathrm{tet}}; 6, 5, 1)\bigr) - 2\,E_{\mathrm{sen},4}(w_{\mathrm{tet}}; 6, 6, 0) = 28\,w_{\mathrm{tet}},
\qquad
6\,w_{\mathrm{tet}}\,s < \Delta_{\mathrm{LN},2}(w_{\mathrm{tet}}, s, \theta_{\mathrm{eff}}^2) \le 7\,w_{\mathrm{tet}}\,s.
$$

4. *:refterm[Neutral-atom versus bare-nuclear $Q_{\beta^-}$ boundary identity and Thomas--Fermi--Scott positivity]{#neutral-atomic-tfs-qbeta-lift}.* Define the neutral-atom mass $M_{\mathrm{atom}}(Z', N', B_{\mathrm{nuc}}, B_{\mathrm{el}}) := Z'\,m_{\mathfrak{p}} + N'\,m_{\mathfrak{n}} - B_{\mathrm{nuc}} + Z'\,m_e - B_{\mathrm{el}} \in R$ and the twice-cleared Thomas--Fermi--Scott atomic electron binding $B_{e,2}^{\mathrm{TFS}}(E_h, c_{\mathrm{num}}, c_{\mathrm{den}}; r) := E_h\,(2 c_{\mathrm{num}} r^7 - c_{\mathrm{den}} r^6) \in R$ \cite{thomas1927,bohr-wheeler1939}. Across every $\beta^-$ step $(Z, N) \to (Z + 1, N - 1)$ with $1 \le Z$ and $1 \le N$, the neutral-atom mass difference equals the bare-nuclear release $Q_n + (B_{\mathrm{dau}} - B_{\mathrm{par}})$ plus the atomic electron-shell rearrangement gain $B_e(Z + 1) - B_e(Z)$, and the cleared Thomas--Fermi--Scott rearrangement step is strictly positive:
$$
M_{\mathrm{atom}}\bigl(Z, N, B_{\mathrm{par}}, B_e(Z)\bigr) - M_{\mathrm{atom}}\bigl(Z + 1, N - 1, B_{\mathrm{dau}}, B_e(Z + 1)\bigr) = \bigl(Q_n + (B_{\mathrm{dau}} - B_{\mathrm{par}})\bigr) + \bigl(B_e(Z + 1) - B_e(Z)\bigr),
$$
$$
0 < B_{e,2}^{\mathrm{TFS}}(E_h, c_{\mathrm{num}}, c_{\mathrm{den}}; r_1) - B_{e,2}^{\mathrm{TFS}}(E_h, c_{\mathrm{num}}, c_{\mathrm{den}}; r_0).
$$
