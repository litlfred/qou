We now give an example of $\pi_<$ for the case where $G$ is the formal completion of the special linear group, $SL_2$. As noted above (Rmk. 6), there are many choices of generating family of one parameter subgroups. For example, we have $\{\mathbb{G}_m, \mathbb{G}_a, \mathbb{G}_a\}$ given (in coordinates) by

```tex
\[
\begin{pmatrix} x+1 & y\\ z & 1+w\end{pmatrix}\quad\text{with}\quad 1 + w = \frac{1+yz}{1+x},
\]
```

and $\{\mathbb{G}_a, \mathbb{G}_a, \mathbb{G}_a\}$ given by

```tex
\[
\begin{pmatrix} 1 & 0\\ z & 1\end{pmatrix}\begin{pmatrix} 1+x & -x\\ x & 1-x\end{pmatrix}\begin{pmatrix} 1 & y\\ 0 & 1\end{pmatrix}.
\]
```

We will content ourselves with a description of the first case as the second, at least for this choice of coordinates, is highly combinatorial and unenlightening. For the first, the co-multiplication map $k[[x,y,z]]\to k[[x,y,z]]^{\hat\otimes 2}$ is given by

$$
m(x) = x\otimes 1 + 1\otimes x + y\otimes z,\qquad
m(y) = (1+x)\otimes y + y\otimes\frac{1+yz}{1+x},\qquad
m(z) = z\otimes(1+x) + \frac{1+yz}{1+x}\otimes z.
$$

> **Erratum E6.30.** $m(x)$ is missing the term $x\otimes x$: the $(1,1)$ entry of a product is $(1+x)(1+x') + yz'$, so $m(x) = x\otimes 1 + 1\otimes x + x\otimes x + y\otimes z$. The editor checked that the omitted term cannot contribute to any of the pairings used in [the computation that follows](#ex:sl2-commutators) (in each, one tensor factor must be a pure power of a variable other than $x$), so the commutators listed there are unaffected. "(Rmk. 6)" is [Remark 6.1.2](#rem:one-geometric-remarks), 6.1.2.5. Typographical: "For the first we the co-multiplication".
