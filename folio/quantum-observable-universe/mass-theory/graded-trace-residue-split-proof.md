**Scope.** The proof below establishes the split for any finite descending filtration of a module, any linear trace, and any choice of lifts of the symbol maps. It holds at generic $q$, so in particular at $q_0$. Two parts of the statement are not proved here. The first is the identification of the residue term with the root-of-unity residues of the Habiro expansion, $\mathrm{Res}_{\mathrm{GB}}$. The second is the choice of the confinement filtration on $H_n(q)$. What is proved is that a trace splits as a leading graded part plus a remainder that lives in the deeper filtration stratum, and that this split is unique once the lifts are fixed.

**Idea.** A filtration $J^0 \supseteq J^1 \supseteq \cdots$ says which elements count as leading and which count as corrections. The symbol $\sigma_\ell : J^\ell \to J^\ell/J^{\ell+1}$ keeps the leading part and forgets the rest. If we choose a way $s_\ell$ to lift a leading part back into the algebra, every element becomes its lifted leading part plus something one level deeper. A linear trace respects this sum. Repeating down the filtration gives the smooth part as a sum of graded contributions, and what is left over is the residue.

**Step 1: one filtration step.** Let $J^{\ell+1} \subseteq J^\ell$ be submodules over a commutative ring $R$. Let $\sigma = \sigma_\ell$ be the quotient map $J^\ell \to J^\ell/J^{\ell+1}$, and let $s$ be a linear section, so that $\sigma(s(y)) = y$. For $x \in J^\ell$ put $r = x - s(\sigma x)$. Then $\sigma(r) = \sigma x - \sigma x = 0$, so $r \in J^{\ell+1}$, and
$$
x = s(\sigma x) + r, \qquad r \in J^{\ell+1}.
$$
The decomposition is unique. Suppose $x = s(y) + r'$ with $r' \in J^{\ell+1}$. Applying $\sigma$ kills $r'$ and gives $\sigma x = y$, so $r' = r$. For any $R$-linear $\tau$, applying $\tau$ gives
$$
\tau(x) = \tau\bigl(s(\sigma x)\bigr) + \tau(r).
$$
The first term depends on $x$ only through its symbol $\sigma x$. It is the trace evaluated on the associated graded piece, transported back by $s$. The second term is the trace of an element of the next stratum. If $\tau$ vanishes on $J^{\ell+1}$, the second term is zero and the trace is purely graded. This is the level-zero, pure-descended case.

**Step 2: the whole filtration.** Now let $J^0 \supseteq J^1 \supseteq \cdots \supseteq J^N = 0$. At each level, combine the section and the symbol into one linear map $e_\ell = s_\ell \circ \sigma_\ell$ that lifts the symbol, so that $m - e_\ell(m) \in J^{\ell+1}$ for $m \in J^\ell$. Starting from $x \in J^0$, define the successive residues
$$
r_0 = x, \qquad r_{\ell+1} = r_\ell - e_\ell(r_\ell).
$$
By Step 1 and induction, $r_\ell \in J^\ell$ for every $\ell$. The definition telescopes:
$$
x = \sum_{\ell < k} e_\ell(r_\ell) + r_k \qquad \text{for every } k,
$$
and so
$$
\tau(x) = \sum_{\ell < k} \tau\bigl(e_\ell(r_\ell)\bigr) + \tau(r_k), \qquad r_k \in J^k.
$$
This is the split of the statement, cut at depth $k$. The sum is the graded trace $\mathrm{tr}_{\mathrm{gr}}$ of the first $k$ levels. The last term is the residue, the part of the trace carried by the stratum $J^k$ that the truncation does not see. At $k = N$ we have $r_N \in J^N = 0$, so the residue vanishes and the trace is the sum of its graded parts alone.

**What the split depends on.** The graded term $\tau(s_\ell(\sigma_\ell x))$ uses the chosen sections. A different lift changes it by $\tau$ of an element of $J^{\ell+1}$, and changes the residue by the opposite amount. So the split is canonical once the lifts are fixed, for example by taking standard-basis words of minimal filtration degree. The total $\tau(x)$ never depends on the choice. With $\tau = \mathrm{tr}_M$ and $x = T_w$, this gives $\mathrm{tr}_M(T_w) = \mathrm{tr}_{\mathrm{gr}}(T_w) + \mathrm{Res}(T_w)$, where the residue is the trace of the deeper strata. Its identification with the Habiro residue sum $\mathrm{Res}_{\mathrm{GB}}$ is the part that this proof does not supply. ∎
