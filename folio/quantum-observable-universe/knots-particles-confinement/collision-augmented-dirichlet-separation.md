*Let $S$ be a finite state space over an ordered field $K$, with crossing cost $c : S \to K$, block-character vector $\chi : S \to K^m$, dual multipliers $\mu \in K_{\ge 0}^m$, linear [Lagrangian height](#rem:collision-lagrangian-height) $L_\mu(s) = c(s) - \mu \cdot \chi(s)$, and dual value $g(\mu) = \min_{s \in S} L_\mu(s)$.*

1. *Complementary-slackness tie flatness.* For every primal mixture $w : S \to K_{\ge 0}$ satisfying $\sum_{s \in S} w(s) = 1$ and $\sum_{s \in S} w(s)\chi_j(s) \ge 0$ for all $j$, weak duality $g(\mu) \le \sum_{s \in S} w(s)c(s)$ holds. Whenever strong duality $\sum_{s \in S} w(s)c(s) = g(\mu)$ holds, every state $s_0 \in S$ with $w(s_0) > 0$ satisfies $L_\mu(s_0) = g(\mu)$, whether $s_0$ is [confined](#def:confined-particle) ($\chi(s_0) \ge 0$) or unconfined.

2. *Quadratic Dirichlet separation.* Define the squared character-violation norm $\|\operatorname{viol}(s)\|_2^2 = \sum_{j=1}^m \max(0, -\chi_j(s))^2$ and the augmented height
   $$
   H_{\mu,\rho}(s) \;=\; L_\mu(s) + \frac{\rho}{2}\,\|\operatorname{viol}(s)\|_2^2.
   $$
   Then:
   - for every confined state $s$ ($\chi_j(s) \ge 0$ for all $j$), $H_{\mu,\rho}(s) = L_\mu(s)$ for all $\rho \in K$, and $H_{\mu,\rho}(s) = c(s)$ whenever $\chi(s) = 0$;
   - for every unconfined state $u$ ($\chi_j(u) < 0$ for some $j$) and every $\rho > 0$, $H_{\mu,\rho}(u) > g(\mu)$, breaking every complementary-slackness tie at $g(\mu)$;
   - for any confined state $s_{\mathrm{conf}}$ and any finite set $U \subseteq S$ of unconfined states, $H_{\mu,\rho}(s_{\mathrm{conf}}) < H_{\mu,\rho}(u)$ for all $u \in U$ whenever
     $$
     \rho \;>\; \rho_{\min}(s_{\mathrm{conf}}, U) \;:=\; \max_{u \in U} \max\!\left(0,\, \frac{2\bigl(L_\mu(s_{\mathrm{conf}}) - L_\mu(u)\bigr)}{\|\operatorname{viol}(u)\|_2^2}\right).
     $$

3. *Minimax path barriers versus step-averaging and parallel cuts.* Along sequential [collision transitions](#def:collision-transition), sublevel ceilings compose by $\max$ ([gap threshold](#prop:collision-gap-threshold)), never by arithmetic averaging or additive step sums: on the two-step barrier $(0, 10, 0)$ the [collision gap](#def:collision-transition) is $10$ while the mean step rise is $5 < 10$, and on the two-peak ripple $(0, 6, 2, 6, 0)$ the minimax barrier $6$ lies strictly between the mean positive rise $5/2 < 6$ and the sum of positive rises $10 > 6$. By contrast, simultaneously driving or severing a parallel bond cut $C$ across a shared potential drop $\varphi_1 - \varphi_0$ composes additively, $\sum_{e \in C} c_e(\varphi_1 - \varphi_0)^2 = \bigl(\sum_{e \in C} c_e\bigr)(\varphi_1 - \varphi_0)^2$, solving the flat-tunnelling obstruction of [no metastability under free tunnelling](#prop:collision-no-metastability).

*On the two-particle six-strand system ($108$ states), $(3,3;1)$ already attains $L_{\mu^\ast} = g(\mu^\ast) \approx 11.088$, so $\rho_{\min} = 0$ and every $\rho > 0$ lifts all unconfined states strictly above $(3,3;1)$. On the three-particle nine-strand open chain ($1{,}944$ states), where $(3,3,3;1,2)$ and $(3,3,3;2,1)$ sit at $L_{\mu^\ast} \approx 19.297 > g(\mu^\ast) \approx 18.525$ and fail to be metastable at $\rho = 0$, the exact threshold $\rho_{\min} \approx 192.875$ (set by the single-bond bottleneck $(3,3,3;1,1)$) lifts all $1{,}926$ unconfined states strictly above the cost-$30$ confined optima and restores their metastability.*
