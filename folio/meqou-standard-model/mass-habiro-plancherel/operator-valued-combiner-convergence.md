Let $\mathcal{B}_K \in \mathbf{H}_{3A}(q)$ be the electron-free nuclear core of the :refterm[atomic braid]{#atomic-braid} of $A$ nucleons, three strands per nucleon. Nucleon $k$ is a word $B_k$ in the generators on strands $3k, 3k+1, 3k+2$, the proton word or the neutron word, and nucleons $k$ and $k+1$ are joined by the single interface letter $s_k = \sigma_{3k+2} + d_k$, one crossing plus a scalar:
$$
  \mathcal{B}_K = B_0\, s_0\, B_1\, s_1 \cdots s_{A-2}\, B_{A-1}.
$$
Write $\mathrm{cv}(A) := \mathrm{tr}_M(\mathcal{B}_K)$ for its :refterm[Markov trace]{#meqou-annexes:markov-trace} with parameter $z$, and $P_\nu(z) := \mathrm{tr}_M(B_\nu)$ for the trace of the proton or neutron word on three strands. Then adding nucleon $A$, of type $\nu$, joined by $s_{A-1}$, gives
$$
  \mathrm{cv}(A + 1) = w(A)\cdot\mathrm{cv}(A), \qquad w(A) = (z + d_{A-1})\, P_{\nu}(z), \qquad A \ge 2.
$$

The weight depends only on the new nucleon and the letter that joins it. It does not depend on $A$, on the nucleons already present, or on the Littlewood–Richardson data of the restriction $\mathbf{H}_{3A+3}(q) \supseteq \mathbf{H}_{3A}(q) \otimes \mathbf{H}_3(q)$. So the atomic Markov trace need not be recomputed at $3A$ strands for each isotope: it peels one nucleon at a time, bottoms out at the deuteron, computed directly in $\mathbf{H}_6$, and
$$
  \mathrm{cv}(A) = \mathrm{cv}(2)\prod_{k=2}^{A-1} w(k).
$$

The statement holds for every Markov trace on the Iwahori–Hecke tower, at any parameter $z$, and in particular at $z = q^3/(q^2+1)$. The bond scalars $d_k$ and the nucleon words are inputs.
