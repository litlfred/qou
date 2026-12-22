*Let $\mathcal{K}(Z, N)$ denote the complement of a :refterm[branch link]{#branch-link} of the atom word of an isotope with $Z$ protons and $N$ neutrons ([atom word](#def:atom-word)). The inter-nucleon braids form essential tori, the complement decomposes under the Jaco--Shalen--Johannson (JSJ) decomposition into $Z$ proton-block pieces and $N$ neutron-block pieces with isotope-independent volume quanta $\mathrm{Vol}_p$ and $\mathrm{Vol}_n$, and consequently*

$$
  \mathrm{Vol}\bigl(\mathcal{K}(Z, N)\bigr) \;=\; Z \cdot \mathrm{Vol}_p \;+\; N \cdot \mathrm{Vol}_n .
$$

Additivity of hyperbolic volume over the pieces of the geometric decomposition along essential tori is a theorem of $3$-manifold topology (Thurston). The conjectural content therefore lies entirely in the decomposition hypothesis: that the branch-link complement JSJ-decomposes along the inter-nucleon tori into exactly $Z$ :refterm[proton]{#categorical-proton} and $N$ :refterm[neutron]{#categorical-neutron} hyperbolic pieces, each carrying an isotope-independent volume quantum.

If the decomposition hypothesis holds, the linearity persists in the macroscopic topological limit: as the crossing number of a heavy-isotope branch link grows large (crossing numbers well beyond $10^3$), the total volume tracks the linear JSJ sum rather than exhibiting nonlinear growth. This scaling consequence would provide a structural backstop for extrapolating nucleon volumes to heavy :refterm[isotopes]{#isotope-word}; it is heuristic exactly to the extent that the decomposition hypothesis is open.

**What is proved, on the trace.** The Markov trace of the atom word is a product over its pieces,

$$
  \mathrm{tr}_M W(Z, N) \;=\; \prod_{\text{bonds}} (z + d_k)\cdot P_p^{\,Z}\, P_n^{\,N},
$$

with one factor for each nucleon and one for each bond, so every order of vanishing of the trace is exactly affine in $(Z, N)$ ([per-nucleon additivity of the pole order](#prop:per-nucleon-shift-additive-linearity)). This is the algebraic shadow of the connected-sum splitting: for genuine braids on separate strand windows joined by one crossing, the HOMFLY value is multiplicative in the same way. The volume statement above does not follow from it. In the production word every nucleon block contains two averaged letters $(\sigma + \sigma^{-1})/2$, which are Hecke elements and not braids, so the atom word has no single closure. This is why $\mathcal{K}(Z, N)$ is the complement of a branch link and not of the atom word; which branch, or which mean over branches, carries the linear law is part of the conjecture.

