*Let $q > 1$ be the :refterm[aether deformation parameter]{#aether-parameter}, $\hbar_q = (q-1)/q$, and $V_B = 7.32772$ the Borromean volume. The two topological phases of dense quark matter have distinct equations of state.*

*1. Borromean phase*
*This is confined hadronic matter ($\rho < \rho_c$). The baryon mass is $M_B = V_B / \hbar_q^2$. For a cold, degenerate Fermi gas of baryons at number density $n_B$, the energy density and pressure are:*
$$
  \varepsilon_B(n_B)
  = 
  M_B  n_B
  + 
  \frac{3}{5}
  \frac{\hbar_q^2(3\pi^2)^{2/3}}{2M_B}
   n_B^{5/3},
$$
$$
  P_B(n_B)
  = 
  \frac{\hbar_q^2(3\pi^2)^{2/3}}{5M_B}
   n_B^{5/3}.
$$

*The speed of sound in the Borromean phase is*
$$
  c_{s,B}^2
  = 
  \frac{dP_B}{d\varepsilon_B}
  = 
  \frac{2}{3}
  \frac{E_F}{M_B + E_F}
$$
*where $E_F = \hbar_q^2(3\pi^2 n_B)^{2/3} / (2M_B)$ is the Fermi energy. Since $M_B \gg E_F$ at nuclear densities, $c_{s,B}^2 \ll 1$ (non-relativistic regime).*

*2. CFL phase*
*This is color superconducting matter ($\rho > \rho_c$). The effective quark mass is $M_D = \frac{1}{3}(q + q^{-1})$. This represents :refterm[crossing energy]{#crossing-energy} per quark, with no volume contribution since $\mathrm{Vol}(\mathcal{L}_H) = 0$. For a degenerate quark Fermi gas at quark number density $n_q = 3 n_B$, the energy density includes the CFL gap contribution:*
$$
  \varepsilon_D(n_B)
  = 
  3M_D n_B
  + 
  \frac{3}{5}
  \frac{\hbar_q^2(3\pi^2)^{2/3}}{2M_D}
   (3 n_B)^{5/3}
  - 
  \frac{3\Delta_{\mathrm{CFL}}^2 \mu_q^2}{\pi^2},
$$
$$
  P_D(n_B)
  = 
  \frac{\hbar_q^2(3\pi^2)^{2/3}}{5M_D}
   (3 n_B)^{5/3}
  + 
  \frac{3\Delta_{\mathrm{CFL}}^2 \mu_q^2}{\pi^2}.
$$
*Here $\mu_q = \hbar_q(3\pi^2 n_q)^{1/3}/(2M_D)^{1/2}$ is the quark chemical potential, and $\Delta_{\mathrm{CFL}} = q + q^{-1}$ is the gap ([Hopf diquark](#def:hopf-diquark)).*

*3. Stiffness ratio*
*The ratio of pressures at equal baryon density is:*
$$
  \frac{P_D}{P_B}
  = 
  \frac{M_B}{M_D} \cdot 3^{5/3}
  + 
  \frac{3\Delta_{\mathrm{CFL}}^2 \mu_q^2}{\pi^2 P_B}.
$$
*The first term is independent of density; the gap term falls off as $n_B^{-1}$ relative to it.*

*4. Speed of sound at high density*
*Both equations of state are non-relativistic in form: in each phase the energy density is a constant mass term plus a kinetic term $\tfrac{3}{2}P$. Hence, in the Borromean phase, and in the CFL phase up to the gap term,*
$$
  c_s^2 \,=\, \frac{dP/dn_B}{d\varepsilon/dn_B} \,=\, \frac{2}{3}\,\frac{E_F}{M + E_F}
  \;\longrightarrow\; \frac{2}{3}
  \qquad (\text{as } n_B \to \infty),
$$
*with $M = M_B$ or $M_D$ and $E_F$ the Fermi energy of that phase. The gap term contributes a correction of relative order $n_B^{-1}$ to $dP/dn_B$ and to $d\varepsilon/dn_B$, so it does not change the limit. The limit $2/3$ lies outside the range in which a non-relativistic equation of state applies; the conformal value $c_s^2 = 1/3$ is the ultra-relativistic limit of a Fermi gas, $\varepsilon = 3P$, which these formulas do not describe. Since $M_D < M_B$, the CFL phase reaches a given ratio $E_F/M$ at a lower density than the Borromean phase.*

**Summary.**
See [Table](#tbl:eos-borromean-cfl-table-data).
