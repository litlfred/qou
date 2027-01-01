*Under angular-momentum projection of the coupled core--valence Koszul short :refterm[exact sequence]{#meqou-annexes:exact-sequence} and four-hybrid trace conservation on [water](#def:h2o-molecular-braid) and main-block hydrides, the following four assertions hold over every :refterm[commutative ring]{#meqou-annexes:commutative-ring} and strict linearly ordered commutative :refterm[ring]{#meqou-annexes:ring}:*

1. (*Coupled core--valence Koszul rank decomposition, spin-$1$ excess square, and Kutzelnigg switch.*) *Let $R$ be a commutative ring, and let the core, valence, and total Poincaré elements $P_{\mathrm{core}}, P_{\mathrm{val}}, P_{\mathrm{tot}} \in R$, the closed core subshell multiplicities $n_s, n_p, n_d \in R$, the spin-$0, 1, 2$ subshell dimensions $d_1, d_3, d_5 \in R$, the total core rank $r_{\mathrm{core}} \in R$, the inner-$p$ barrier $\kappa_p \in R$, and the invertible deformation pair $q, q^{-1} \in R$ satisfy the multiplicative Koszul Poincaré relation $P_{\mathrm{tot}} = P_{\mathrm{core}} P_{\mathrm{val}}$, the [angular-subshell](#prop:shell-capacity-self-square) core rank decomposition $r_{\mathrm{core}} = n_s d_1 + n_p d_3 + n_d d_5$, the spin-$1$ Schur projection $\kappa_p = n_p d_3$ [@kutzelnigg1984], $q q^{-1} = 1$, and $d_3 = q^2 + 1 + q^{-2}$. Then*

   $$
     P_{\mathrm{tot}} - P_{\mathrm{core}} P_{\mathrm{val}} \;=\; 0,
     \qquad
     r_{\mathrm{core}} - \kappa_p \;=\; n_s d_1 + n_d d_5,
     \qquad
     d_3 - 3 \;=\; (q - q^{-1})^2,
   $$

   *with $n_p = 0 \implies \kappa_p = 0$ and $n_p = 1 \implies \kappa_p = d_3$. Moreover, if $R$ is a strict linearly ordered commutative ring and $0 < q$, $q \neq 1$, $q q^{-1} = 1$, $d_3 = q^2 + 1 + q^{-2}$, and $0 < d_5$, then $3 < d_3$,*

   $$
     0 \;<\; 1 \;<\; d_3 \;<\; 2 d_3 \;<\; 3 d_3,
     \qquad\text{and}\qquad
     2 d_3 \;<\; 2 d_3 + d_5.
   $$

2. (*Four-hybrid $s$-character trace conservation, homopair orthogonality factorization, and $3 : 4$ heteroleptic simplex lock.*) *Let $R$ be a commutative ring, and let the tetrahedral $s$-character and interhybrid cosine $s_{T_d}, c_{T_d} \in R$, the pnictogen and chalcogen bonding and lone-pair $s$-characters $s_{B,15}, s_{L,15}, s_{B,16}, s_{L,16} \in R$, the heteroleptic $K_4$ edge fractions $f_{\mathrm{NH_3}}, f_{\mathrm{H_2O}} \in R$, and any homopair $s$-character and interhybrid cosine $s, c \in R$ satisfy four-hybrid trace conservation $s_{T_d} + s_{T_d} + s_{T_d} + s_{T_d} = 1$, cleared tetrahedral interhybrid orthogonality $(1 - s_{T_d}) c_{T_d} = -s_{T_d}$ [@bent1961], pnictogen and chalcogen [valence-shell](#thm:row2-coulson-bent-and-bcs-alpha-preformation) conservation $3 s_{B,15} + s_{L,15} = 1$ and $2 s_{B,16} + 2 s_{L,16} = 1$, and the heteroleptic $K_4$ edge relations $6 f_{\mathrm{NH_3}} = 3$ and $6 f_{\mathrm{H_2O}} = 4$. Then $4 s_{T_d} = 1$, $3 c_{T_d} = -1$, $(1 - s_{T_d})^2 c_{T_d}^2 = s_{T_d}^2$, $s_{L,15} = 1 - 3 s_{B,15}$, $2 s_{L,16} = 1 - 2 s_{B,16}$, $6(4 f_{\mathrm{NH_3}} - 3 f_{\mathrm{H_2O}}) = 0$, and*

   $$
     (1 - s)^2 c^2 - s^2 \;=\; \bigl((1 - s) c + s\bigr)\bigl((1 - s) c - s\bigr).
   $$

3. (*Ordered heteroleptic cancellation and strict Pauling--Coulson barrier monotonicity.*) *Let $R$ be a strict linearly ordered commutative ring, and let the heteroleptic edge fractions $f_{\mathrm{NH_3}}, f_{\mathrm{H_2O}} \in R$, the ordered core barriers $u_1, u_2 \in R$, the stationary bonding $s$-characters $s_1, s_2 \in R$, and the interbond cosines $c_1, c_2 \in R$ satisfy $6 f_{\mathrm{NH_3}} = 3$, $6 f_{\mathrm{H_2O}} = 4$, $0 < u_1 < u_2$, $0 < s_1$, $0 < s_2$, $2 s_1 < 1$, $2 s_2 < 1$, the cleared [Pauling--Coulson stationarity](#prop:kutzelnigg-hybridization-and-zero-fit-lvap) equations [@pauling1931]*

   $$
     4\bigl((u_1 + 1)^2 + 3\bigr) s_1(1 - s_1) \;=\; 3,
     \qquad
     4\bigl((u_2 + 1)^2 + 3\bigr) s_2(1 - s_2) \;=\; 3,
   $$

   *and the cleared cosine relations $(1 - s_1) c_1 = -s_1$ and $(1 - s_2) c_2 = -s_2$. Then $4 f_{\mathrm{NH_3}} = 3 f_{\mathrm{H_2O}}$, $s_2 < s_1$, and $c_1 < c_2$.*

4. (*Tetrahedral hydrogen-bond Koszul cooperativity excess and strict enhancement.*) *Let $R$ be a commutative ring, and let the invertible deformation pair $q, q^{-1} \in R$, the two-state [domain weight](#prop:symmetric-block-domain-weight) $d_2 \in R$, and the donor--acceptor cooperativity factor $c_{\mathrm{coop}} \in R$ satisfy $q q^{-1} = 1$, $d_2 = q + q^{-1}$, and $c_{\mathrm{coop}} = d_2 - 1$ [@pauling1932]. Then*

   $$
     q(c_{\mathrm{coop}} - 1) \;=\; (q - 1)^2.
   $$

   *Moreover, if $R$ is a strict linearly ordered commutative ring with $0 < q$, $q \neq 1$, and the bare and cooperative latent-heat scales $L_{\mathrm{bare}}, L_{\mathrm{coop}} \in R$ satisfy $0 < L_{\mathrm{bare}}$ and $L_{\mathrm{coop}} = c_{\mathrm{coop}} L_{\mathrm{bare}}$, then $1 < c_{\mathrm{coop}}$ and $L_{\mathrm{bare}} < L_{\mathrm{coop}}$.*
