Let $R$ be a commutative ring. For an orbital angular momentum quantum number $l \in R$ and spin--orbit partner occupancies $(n_>, n_<) \in R^2$ on the aligned subshell $j_> = l + \tfrac{1}{2}$ (cleared degeneracy $\Omega_>(l) := 2l + 2$) and antialigned subshell $j_< = l - \tfrac{1}{2}$ (cleared degeneracy $\Omega_<(l) := 2l$), define the cleared Otsuka spin-unsaturated polarization functional [@otsuka2005]
$$
  \mathcal{P}_{\mathrm{Ots}}(l, n_>, n_<)
  \;:=\;
  (2l)\,n_> \;-\; (2l + 2)\,n_<,
$$
and for nucleon count $A \in R$ and cleared ground-state isospin excess $I_{\mathrm{abs}} = 2T \in R$ define the cleared Wigner isospin Casimir $\mathcal{C}_4(I_{\mathrm{abs}}) := I_{\mathrm{abs}}^2 + 2 I_{\mathrm{abs}}$ together with the cleared isoscalar ($T = 0$ quasideuteron) and isovector ($T = 1$) pair counts $N_8^{(T=0)}(A, I_{\mathrm{abs}}) := A(A + 2) - \mathcal{C}_4(I_{\mathrm{abs}})$ and $N_8^{(T=1)}(A, I_{\mathrm{abs}}) := 3A(A - 2) + \mathcal{C}_4(I_{\mathrm{abs}})$ ([Wigner supermultiplet symmetry](#conj:wigner-su4-from-spin-isospin); [four-row Jucys--Murphy Wigner cusp](#prop:jucys-murphy-four-row-wigner-cusp)):

1. (Empty-shell, $s$-wave, and $LS$-spin-saturation vanishing versus $jj$-magic peaking.) *For every $l, n_s, h_>, h_< \in R$,*
   $$
     \mathcal{P}_{\mathrm{Ots}}(l, 0, 0) = 0, \qquad
     \mathcal{P}_{\mathrm{Ots}}(0, n_s, 0) = 0, \qquad
     \mathcal{P}_{\mathrm{Ots}}(l, 2l + 2, 2l) = 0, \qquad
     \mathcal{P}_{\mathrm{Ots}}(l, 2l + 2, 0) = 2l(2l + 2),
   $$
   *and particle--hole conjugation across the $(4l + 2)$-state $LS$ multiplet obeys $\mathcal{P}_{\mathrm{Ots}}(l, (2l + 2) - h_>, 2l - h_<) = -\mathcal{P}_{\mathrm{Ots}}(l, h_>, h_<)$. In particular, $\mathcal{P}_{\mathrm{Ots}}$ vanishes identically on every spin-saturated $LS$-closed shell (${}^4\mathrm{He}$ at $l = 0$, ${}^{16}\mathrm{O}$ at $l = 1$, ${}^{40}\mathrm{Ca}$ at $l = 2$, and the full $pf$ closure at $N, Z = 40$), while peaking at $+8$ ($1p_{3/2}$), $+24$ ($1d_{5/2}$, ${}^{28}\mathrm{Si}$), $+36$ at $n_> = 6$ in $1f_{7/2}$ (${}^{56}\mathrm{Fe}$ protons), and $+48$ on $1f_{7/2}$ closure (${}^{48}\mathrm{Ca}$ and ${}^{56}\mathrm{Ni}$).*

2. (Degeneracy-weighted monopole sum rule, $2 \times 2$ doublet operator factorisation, and $LS$-closed partner vanishing.) *Setting $V_>(l, w) := -(2l)w$ and $V_<(l, w) := +(2l + 2)w$ for $w \in R$, the $(2j + 1)$-degeneracy-weighted sum vanishes identically, $\Omega_>(l)\,V_>(l, w) + \Omega_<(l)\,V_<(l, w) = 0$ [@otsuka2005], and for any pair $(V_>, V_<) \in R^2$ satisfying $(2l + 2)V_> + (2l)V_< = 0$ one has $(2l)(n_> V_> + n_< V_<) = V_>\,\mathcal{P}_{\mathrm{Ots}}(l, n_>, n_<)$. Between a proton doublet $l_p$ and a neutron doublet $l_n$, summing the attractive antiparallel pairing elements $V_{>,<} = +(2l_p)(2l_n + 2)w$, $V_{<,>} = +(2l_p + 2)(2l_n)w$ and repulsive parallel pairing elements $V_{>,>} = -(2l_p)(2l_n)w$, $V_{<,<} = -(2l_p + 2)(2l_n + 2)w$ yields*
   $$
     n_{>,p} n_{<,n} V_{>,<} + n_{<,p} n_{>,n} V_{<,>} + n_{>,p} n_{>,n} V_{>,>} + n_{<,p} n_{<,n} V_{<,<}
     \;=\;
     -\,w\,\mathcal{P}_{\mathrm{Ots}}(l_p, n_{>,p}, n_{<,p})\,\mathcal{P}_{\mathrm{Ots}}(l_n, n_{>,n}, n_{<,n}),
   $$
   *which vanishes identically whenever either protons or neutrons form an $LS$-saturated core (${}^{16}\mathrm{O}$, ${}^{40}\mathrm{Ca}$, ${}^{48}\mathrm{Ca}$, ${}^{24}\mathrm{O}$). Moreover, over any strict ordered commutative ring $R$ and for all spin-unsaturated totals $U_p, U_n \in R$, combining second-order Pauli-unblocked spin-flip attraction $U_p^2 + U_n^2$ with first-order $j_>^p$--$j_>^n$ monopole repulsion $-2 U_p U_n$ gives $(U_p^2 + U_n^2) - 2 U_p U_n = (U_p - U_n)^2 = (U_n - U_p)^2 \ge 0$.*

3. (Cleared Wigner $T = 0$ versus $T = 1$ quasideuteron pair decomposition and strict $N = Z$ maximality.) *For all $A, I_{\mathrm{abs}}, Z, N \in R$, one has $I_{\mathrm{abs}}(I_{\mathrm{abs}} + 2) = \mathcal{C}_4(I_{\mathrm{abs}})$, $(Z + N)^2 - (N - Z)^2 = 4 Z N$,*
   $$
     N_8^{(T=0)}(A, I_{\mathrm{abs}}) + N_8^{(T=1)}(A, I_{\mathrm{abs}}) = 4A(A - 1), \qquad
     N_8^{(T=1)}(A, I_{\mathrm{abs}}) - 3 N_8^{(T=0)}(A, I_{\mathrm{abs}}) = 4\bigl(\mathcal{C}_4(I_{\mathrm{abs}}) - 3A\bigr),
   $$
   *and $N_8^{(T=0)}(Z + N, N - Z) = 4 Z(N + 1)$ (giving $n_{T=0} = 1, n_{T=1} = 0$ on the ${}^2\mathrm{H}$ deuteron, $n_{T=0} = n_{T=1} = 3$ on the ${}^4\mathrm{He}$ $\alpha$-quartet [@teichmann-wigner1952], and $n_{T=0} = 0$ on pure-neutron $Z = 0$ shells). Over any strict ordered commutative ring $R$, $I_{\mathrm{abs}} > 0$ implies $N_8^{(T=0)}(A, I_{\mathrm{abs}}) < N_8^{(T=0)}(A, 0)$. With $I_{\mathrm{abs}} = |N - Z|$, which is positive exactly when $N \neq Z$, this says that $N = Z$ strictly maximises $T = 0$ quasideuteron pair overlap at fixed mass number $A$.*

4. (Decidable subshell-catalogue verification up to $N, Z = 40$.) *Take as input the spin--orbit filling order $1s_{1/2}, 1p_{3/2}, 1p_{1/2}, 1d_{5/2}, 2s_{1/2}, 1d_{3/2}, 1f_{7/2}, 2p_{3/2}, 1f_{5/2}, 2p_{1/2}$ ([Kashiwara crystal and Watson FCC Coulomb](#prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb)); this order is an input of the item, not derived in it. Along it the cumulative cleared Otsuka polarization $\Sigma_{\mathrm{Ots}}(M)$ satisfies $\Sigma_{\mathrm{Ots}}(0) = \Sigma_{\mathrm{Ots}}(2) = \Sigma_{\mathrm{Ots}}(8) = \Sigma_{\mathrm{Ots}}(20) = \Sigma_{\mathrm{Ots}}(40) = 0$, $\Sigma_{\mathrm{Ots}}(14) = \Sigma_{\mathrm{Ots}}(16) = 24$, $\Sigma_{\mathrm{Ots}}(26) = 36$, $\Sigma_{\mathrm{Ots}}(28) = 48$, and $\Sigma_{\mathrm{Ots}}(30) = 52$.*
