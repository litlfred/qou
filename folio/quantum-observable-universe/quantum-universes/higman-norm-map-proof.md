For a fixed $x \in A$, the map $u \otimes v \mapsto u\,x\,v$ is well defined on $A \otimes_R A$, because $(u, v) \mapsto u x v$ is $R$-bilinear. Call it $\mathrm{sw}_x$. By definition $N(x) = \mathrm{sw}_x\bigl(\sum_i e_i \otimes f_i\bigr)$, and the proof applies $\mathrm{sw}_x$ to each hypothesis.

*Part 1.* Applying $\mathrm{sw}_x$ to $\sum_i a e_i \otimes f_i = \sum_i e_i \otimes f_i a$ gives $\sum_i a e_i x f_i = \sum_i e_i x f_i a$, that is, $a\,N(x) = N(x)\,a$.

*Part 2.* Applying $\mathrm{sw}_x$ to the hypothesis with $a = y$, that is to $\sum_i e_i \otimes y f_i = \sum_i e_i y \otimes f_i$, gives $\sum_i e_i\,x\,y\,f_i = \sum_i e_i\,y\,x\,f_i$, that is, $N(xy) = N(yx)$. In particular $N(xy - yx) = 0$, and since $N$ is $R$-linear it vanishes on the span $[A, A]$ of the commutators.
