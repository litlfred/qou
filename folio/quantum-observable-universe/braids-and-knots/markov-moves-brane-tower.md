The two Markov moves that ensure link invariance correspond to the horizontal and vertical directions of the :refterm[brane]{#brane} tower's cosimplicial structure. 

Conjugation $\beta \mapsto \gamma\beta\gamma^{-1}$ is the horizontal direction. It represents gauge transformations within a single fibre at a fixed level $n$. The trace property $\mathrm{tr}_M(ab) = \mathrm{tr}_M(ba)$ guarantees invariance under these moves.

Stabilisation $\beta \mapsto \beta \cdot \sigma_n^{\pm 1}$ is the vertical direction. It represents movement between levels of the tower via jet prolongation $A_n \hookrightarrow A_{n+1}$. The Markov property — $\mathrm{tr}_M(x \sigma_n) = z\,\mathrm{tr}_M(x)$ for a positive crossing, $\mathrm{tr}_M(x \sigma_n^{-1}) = z_{-}\,\mathrm{tr}_M(x)$ with $z_{-} = z - (q - q^{-1})$ for a negative one ([Markov axioms](#rem:markov-axioms-primitive)) — correctly scales the trace across these inclusions.

Thus, the Iwahori--Hecke algebra tower shadows the brane tower. Markov's theorem dictates that horizontal and vertical moves exhaust the gauge freedom. The :refterm[direct limit algebra]{#direct-limit-algebra} $\mathcal{A}_\infty = \varinjlim\mathrm{End}_{\mathbf{C}}(A_n)$ provides the receptacle where the Markov trace stabilises to a well-defined link invariant.
