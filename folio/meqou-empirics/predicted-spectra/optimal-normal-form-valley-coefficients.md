For every :refterm[nucleus]{#meqou-standard-model:stable-nucleus} $\mathcal{N}(Z, N)$ in the valley of stability, $N \geq Z - 1$, with $A = Z + N \geq 2$:

1. the Gröbner--Shirshov normal form of the sequentially built nucleus ([shell closure normal form](#meqou-standard-model:prop:shell-closure-normal-form)) has a prefix-closed support that contains the empty word and every generator $\sigma_0, \ldots, \sigma_{A-2}$, so that [the optimal normal form theorem](#thm:optimal-normal-form-valley) applies and leaves exactly $A$ terms;
2. the surviving coefficient of $\sigma_i$ is the Markov-traced volume $c_i = \hat{V}_i(q)$ of the :refterm[transfer matrix]{#meqou-standard-model:transfer-matrix-operator} chain at that generator.

**Status.** Part 1 is supported by a partial argument: multiplying a prefix-closed support by a crossing factor $c\,\sigma_k + d$ with $d \neq 0$ keeps it prefix-closed, because every new word $w\,\sigma_k$ has its prefix $w$ still present. The argument does not control the Hecke reductions and cancellations that follow each multiplication, and it does not use the valley condition, whose role is open. Part 2 has no proof.
