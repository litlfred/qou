Let $R$ be a commutative ring, $q \in R^{\times}$ a unit with skein parameter $h = q - q^{-1}$, and $A$ a (not necessarily commutative) $R$-algebra equipped with an $R$-linear trace $\tau \colon A \to R$ and pivotal weight $K \in A$.

1. **Division-free $R$-matrix decomposition.** On the rank-two free $R$-module carrier $V = R^2$ and its tensor square $V \otimes_R V \cong R^{4}$ in the ordered :refterm[categorical bra–ket]{#categorical-bra-ket} product basis $(|00\rangle, |01\rangle, |10\rangle, |11\rangle)$ ($\lvert ij\rangle \in \operatorname{Hom}_{\mathbf{Mod}_R}(R, V \otimes_R V) \cong V \otimes_R V$, paired $R$-bilinearly with dual coordinate bras), the Hecke braiding matrix decomposes as $\check{R}(q) = P_{\mathrm{swap}} + \Delta(q)$ with $\Delta(q) = \mathrm{diag}(q - 1, 0, h, q - 1)$, $\Delta(1) = 0$, $(\check{R}(q) - q \cdot 1)(\check{R}(q) + q^{-1} \cdot 1) = 0$, and cleared pivotal trace $\mathrm{Tr}(q^{2} K^{\otimes 2} \check{R}(q)) = q^{3}(1 + q^{2})$ \cite{jones1987,reshetikhin-turaev1990}. When $q = 1 + \varepsilon$,

$$
  \Delta(1 + \varepsilon) \;=\; \varepsilon\,\mathrm{diag}(1, 0, 2, 1) \;+\; \varepsilon^{2}\,\mathrm{diag}(0, 0, -1, 0) \;+\; \varepsilon^{3}\,\mathrm{diag}(0, 0, q^{-1}, 0) .
$$

2. **Ordered subset-deletion expansion and $\varepsilon$-adic truncation.** For any $L \in \mathbb{N}$ and factor pairs $(P_j, D_j) \in A \times A$ ($0 \le j < L$), define the subset-insertion word $W_S(P, D) = \prod_{j=0}^{L-1} F_{j,S}$ with $F_{j,S} = D_j$ if $j \in S$ and $F_{j,S} = P_j$ if $j \notin S$. Then

$$
  \tau\!\left(K \prod_{j=0}^{L-1} (P_j + D_j)\right) \;=\; \sum_{S \subseteq \{0,\dots,L-1\}} \tau\bigl(K\,W_S(P, D)\bigr) .
$$

When $D_j = \varepsilon \widetilde{D}_j$ for all $j$, every subset $S$ satisfies $W_S(P, \varepsilon\widetilde{D}) = \varepsilon^{|S|} W_S(P, \widetilde{D})$, and for every $k \in \mathbb{N}$ there exists $r_k \in R$ such that

$$
  \tau\!\left(K \prod_{j=0}^{L-1} (P_j + \varepsilon \widetilde{D}_j)\right) \;-\; \sum_{\substack{S \subseteq \{0,\dots,L-1\} \\ |S| \le k}} \varepsilon^{|S|}\,\tau\bigl(K\,W_S(P, \widetilde{D})\bigr) \;=\; \varepsilon^{k+1}\,r_k .
$$

3. **Coordinate conversions and live interleaved nuclear jet coefficients.** Whenever $(1 - \hbar_q)(1 + \varepsilon) = 1$ in $R$, the $\varepsilon$-jet $\Delta\mathrm{tr} = \sum_{j \ge 0} a_j \varepsilon^j$ of $\Delta\mathrm{tr} = \mathrm{tr}_M(W_{\mathrm{free}}) - \mathrm{tr}_M(W_{\mathrm{atom}})$ ([the categorical Markov trace](#rem:categorical-trace-is-the-markov-trace)) converts to the $\hbar_q$-jet $\sum_{k \ge 0} c_k^{(\hbar)} \hbar_q^k$ and quotient jet $(\Delta\mathrm{tr} - a_0)/\hbar_q = \sum_{k \ge 1} b_k \varepsilon^{k-1}$ via

$$
  c_k^{(\hbar)} \;=\; \sum_{j=1}^{k} \binom{k - 1}{j - 1} a_j , \qquad b_k \;=\; a_{k-1} + a_k \quad (k \ge 2), \qquad c_3^{(\hbar)} - b_3 \;=\; a_1 + a_2 \;=\; c_2 .
$$

On the canonical interleaved nucleon words through $A = 6$, the exact rational coefficients are dyadic for all $k \le 3$: for $(\mathrm{pp}, {}^{2}\mathrm{H}, \mathrm{nn}, {}^{3}\mathrm{H}, {}^{3}\mathrm{He}, {}^{4}\mathrm{He}, {}^{5}\mathrm{He}, {}^{5}\mathrm{Li}, {}^{6}\mathrm{He}, {}^{6}\mathrm{Li})$, one has $c_2 = (\tfrac{33}{32}, \tfrac{25}{32}, \tfrac{1}{16}, \tfrac{99}{128}, \tfrac{157}{128}, \tfrac{439}{512}, \tfrac{1001}{2048}, \tfrac{719}{1024}, \tfrac{2287}{8192}, \tfrac{1489}{4096})$ and $b_3 = (\tfrac{67}{16}, \tfrac{43}{8}, \tfrac{27}{4}, \tfrac{101}{16}, \tfrac{839}{128}, \tfrac{1329}{256}, \tfrac{6393}{2048}, \tfrac{17445}{4096}, \tfrac{3487}{2048}, \tfrac{38167}{16384})$, whereas at $k = 4$ the flavour-split shift $\delta(q) = (q - 1)^2(1 - q^{-4})/3$ introduces a factor of $3$ into denominators of mixed-species words ($b_4({}^{4}\mathrm{He}) = \tfrac{43079}{6144}$) \cite{kassel1995}.
