Let $H_n(q)$ be the Hecke algebra over the Laurent ring $\mathbb{Z}[q, q^{-1}]$ (generic $q$) with generators $T_0, \dots, T_{n-2}$, braid relations and $T_i^2 = (q - q^{-1})\,T_i + 1$. A braid $\beta \in B_n$ lies in the *Hecke kernel* when its image $\sigma_i \mapsto T_i$ in $H_n(q)$ is $1$. A *balanced-writhe neutral state* on $n \ge 2$ strands is a conjugacy class of $B_n$ that lies in the Hecke kernel, consists of pure braids with writhe $0$, and has a non-split closure.

1. *The kernel forces the writhe.* Every braid in the Hecke kernel has writhe $0$.
2. *Two strands.* No balanced-writhe neutral state exists on two strands.
3. *The N26 class on three strands.* The vertex cube $V^3 = (\sigma_0\sigma_1^{-1})^3$, the class N26 selects among non-split pure three-strand braids with zero pairwise linking, is not in the Hecke kernel; its image already differs from $1$ over any domain in which $q^2 \ne 1$.

More is true on three strands at generic $q$: [the Hecke representation of $B_3$ is faithful](#meqou-foundations:prop:hecke-braid-three-faithful), so only the trivial braid is in the Hecke kernel, and no balanced-writhe neutral state exists on three strands.

*Conjectural reading.* A balanced-writhe neutral state is the reading of row 36 of the [comparison tables](#prose:sm-operator-comparison-tables): a pure-braid class in the sense of named choice N26 with trivial image under the Standard Model gauge representation, the gauge action being realised through $H_n(q)$ ([Hecke realization](#meqou-foundations:conj:groupoid-hecke-realization)). [A conjecture](#conj:physics-sm-completeness-against-qou) says that there is none on four or more strands. The reading depends on the Hecke realization; the proposition does not.
