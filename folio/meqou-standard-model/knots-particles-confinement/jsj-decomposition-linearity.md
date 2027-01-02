*Let the nucleon blocks of the [atom word](#def:atom-word) of an isotope with $Z$ protons and $N$ neutrons each have the same finite set $\beta$ of branches, $|\beta| = m \ge 1$, and let the blocks be joined by single crossings $\sigma^{\pm 1}$ of any signs. For a choice $b$ of a branch in every block, write $\|L_b\|$ for the simplicial volume of the closure of the resulting :refterm[branch link]{#branch-link}. Write $\bar v_{\mathfrak{p}} = \frac{1}{m}\sum_{c \in \beta} \|P_c\|$ and $\bar v_{\mathfrak{n}} = \frac{1}{m}\sum_{c \in \beta} \|N_c\|$ for the mean simplicial volumes of the closed proton and neutron blocks over their branches. Then the mean over all $m^{Z+N}$ branch links is*

$$
  \frac{1}{m^{Z+N}} \sum_{b} \|L_b\| \;=\; Z\,\bar v_{\mathfrak{p}} \;+\; N\,\bar v_{\mathfrak{n}} .
$$

**Proof.** The argument has two steps: the volume of each single branch link is a sum over its blocks, and averaging a sum over independent choices gives the sum of the averages.

For the first step, fix a branch $b$. The braid $L_b$ is a chain of $Z + N$ blocks on disjoint windows of strands, each joined to the next by one crossing. Joining two closed braids by one crossing $\sigma_n^{\pm 1}$ adds their simplicial volumes, and the closed trivial strand has volume $0$ ([simplicial volume of closed braids](#meqou-geometry-and-mass:thm:closed-braid-simplicial-volume), part 3). Applying this once per joining crossing gives

$$
  \|L_b\| \;=\; \sum_{i=1}^{Z} \|P_{b(i)}\| \;+\; \sum_{j=1}^{N} \|N_{b(j)}\| ,
$$

whatever the signs of the joining crossings. This is where the decomposition happens, and it needs no hypothesis on tori. Geometrically, the closure of a chain joined by single crossings is a connected sum of the closed blocks; the proof uses only the additivity above.

For the second step, sum this identity over all $m^{Z+N}$ choices of $b$. A fixed proton slot $i$ takes each branch $c \in \beta$ in exactly $m^{Z+N-1}$ of the choices, so its term contributes $m^{Z+N-1}\sum_{c}\|P_c\| = m^{Z+N}\,\bar v_{\mathfrak{p}}$, and likewise for each neutron slot. There are $Z$ proton slots and $N$ neutron slots; dividing by $m^{Z+N}$ gives the formula. $\blacksquare$

The weighting is the one the atom word itself carries: each averaged letter $\tfrac{1}{2}(\sigma + \sigma^{-1})$ gives its two signs equal weight, so the weighted mean over its branch links is uniform. If a joining crossing is itself an averaged letter, its two signs double the number of branch links but do not change the mean, since the volume does not depend on those signs. The volume is not linear in the word, which is why the statement is about the mean of the volumes over branches and not about a volume of the atom word.

The quantity proved linear is the simplicial (Gromov) volume. For a hyperbolic link it is the hyperbolic volume divided by the volume of the regular ideal tetrahedron \cite[Ch.~6]{thurston1978} (for the ideal simplicial volume see \cite{frigerio-moraschini2021}); that identification is not used in the proof.

**On the trace.** The Markov trace of the atom word is a product over its pieces,

$$
  \mathrm{tr}_M W(Z, N) \;=\; \prod_{\text{bonds}} (z + d_k)\cdot P_p^{\,Z}\, P_n^{\,N},
$$

with one factor for each nucleon and one for each bond, so every order of vanishing of the trace is exactly affine in $(Z, N)$ ([per-nucleon additivity of the pole order](#prop:per-nucleon-shift-additive-linearity)). The volume statement and the trace statement are the same splitting seen by two invariants: one additive on the connected sum, the other multiplicative.
