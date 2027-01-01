For a fixed $x \in A$, the map $u \otimes v \mapsto u\,x\,v$ is well defined on $A \otimes_R A$, because $(u, v) \mapsto u x v$ is $R$-bilinear. Call it $\mathrm{sw}_x$. By definition $N(x) = \mathrm{sw}_x\bigl(\sum_i e_i \otimes f_i\bigr)$, and the proof applies $\mathrm{sw}_x$ to each hypothesis.

*Part 1.* Applying $\mathrm{sw}_x$ to $\sum_i a e_i \otimes f_i = \sum_i e_i \otimes f_i a$ gives $\sum_i a e_i x f_i = \sum_i e_i x f_i a$, that is, $a\,N(x) = N(x)\,a$.

*Part 2.* Applying $\mathrm{sw}_x$ to the hypothesis with $a = y$, that is to $\sum_i e_i \otimes y f_i = \sum_i e_i y \otimes f_i$, gives $\sum_i e_i\,x\,y\,f_i = \sum_i e_i\,y\,x\,f_i$, that is, $N(xy) = N(yx)$. In particular $N(xy - yx) = 0$, and since $N$ is $R$-linear it vanishes on the span $[A, A]$ of the commutators.

*Part 3.* Expand each factor in the dual bases. For $a \in A$ the second identity gives $a\,e_i = \sum_j \lambda(f_j\,a\,e_i)\,e_j$, so
$$
  \sum_i a\,e_i \otimes f_i = \sum_j e_j \otimes \sum_i \lambda(f_j\,a\,e_i)\,f_i = \sum_j e_j \otimes f_j\,a ,
$$
where the last step is the first identity for the element $f_j\,a$. This is the condition of part 1. In the same way $a\,f_i = \sum_j \lambda(a\,f_i\,e_j)\,f_j$, and the twist relation gives $\lambda(a\,f_i\,e_j) = \lambda(f_i\,e_j\,\nu(a))$, so
$$
  \sum_i e_i \otimes a\,f_i = \sum_j \Bigl(\sum_i \lambda(f_i\,e_j\,\nu(a))\,e_i\Bigr) \otimes f_j = \sum_j e_j\,\nu(a) \otimes f_j .
$$
Applying $\mathrm{sw}_x$ gives $N(xa) = N(\nu(a)\,x)$. If $\lambda$ is symmetric, $\nu = \mathrm{id}$ satisfies the twist relation, and this is the condition of part 2.
