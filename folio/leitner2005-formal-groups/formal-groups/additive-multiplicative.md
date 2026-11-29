**4.1.9.1.** We give two important commutative examples: the (formal) additive group $\mathbb{G}_a$ is the one dimensional formal group with

$$
m\colon x\mapsto x\otimes 1 + 1\otimes x, \qquad \mathrm{inv}\colon x\mapsto -x,
$$

and the multiplicative group $\mathbb{G}_m$

$$
m\colon x\mapsto x\otimes 1 + 1\otimes x + x\otimes x, \qquad \mathrm{inv}\colon x\mapsto -x + x^2 - x^3\cdots
$$

In both cases, we have $\mathrm{ev}(x) = 0$. We note that the slightly mysterious form for $m$ and $\mathrm{inv}$ for $\mathbb{G}_m$ comes from the perhaps expected $u\mapsto u\otimes u$ and $u\mapsto u^{-1}$ where we let $u = x + 1$ and expand in Taylor series about $x = 0$. If $k$ is a $\mathbb{Q}$-algebra, then we have an isomorphism between $\mathbb{G}_m$ and $\mathbb{G}_a$ given by the exponential map $x\mapsto x + \frac{1}{2!}x^2 + \frac{1}{3!}x^3 + \cdots$. Of course the exponential map makes no sense in positive characteristic, and one knows that not only are $\mathbb{G}_a$ and $\mathbb{G}_m$ not (formally) isomorphic, but that there are no non-trivial maps in between them.

**4.1.9.2.** The phenomenon of (Ex. 1) is a general phenomenon when working over a field for one-dimensional formal groups (which are necessarily commutative). We shall now briefly describe this phenomenon in the case where $k$ is an algebraically closed field of positive characteristic. Here we may attach to a formal group a number, the *height*, in $\mathbb{Z}_{\ge 1}\cup\{\infty\}$. There are many ways to do so; perhaps the clearest way in this setting is to define it as the height of the map $[p]_G$. Here we define maps $[n]_G$ for $n\in\mathbb{Z}$ by the following recursive procedure: $[1]_G := \mathrm{id}$, $[-n]_G := \mathrm{inv}\circ[n]_G$ and, assuming $[n]_G$ has been defined, we define $[n+1]_G$ as the composition

$$
k[[G]]\xrightarrow{\ m\ } k[[G]]\,\hat\otimes\, k[[G]]\xrightarrow{\ [n]_G\otimes[1]_G\ } k[[G]]\,\hat\otimes\, k[[G]]\xrightarrow{\ \mu\ } k[[G]]
$$

where $\mu$ is the algebra structure (multiplication of power series) of $k[[G]]$. We note that because we have assumed that $G$ is commutative, we would have the same result if we had chosen to use $[1]_G\otimes[n]_G$ to define $[n+1]_G$. Under the coordinate choice above, we note that $[p]_{\mathbb{G}_a} = 0$ while $[p]_{\mathbb{G}_m} = x^p$.

Suppose that $F$ and $G$ are (one-dimensional commutative) formal groups, and $\varphi$ a homomorphism between them. If under a choice of coordinates we obtain formal group laws $F$ and $G$, then we may identify $\varphi\in k[[x]]$. We define the *height* $h$ of $\varphi$ to be the maximal $h$ such that $\varphi\in k[[x^{p^h}]]$. This is independent of the particular coordinate system chosen. We see thus that $\mathbb{G}_m$ has height $1$ while $\mathbb{G}_a$ has infinite height as there is no maximal $h$. It is a fact that there are (one-dimensional) formal groups of all intermediary heights and that two formal groups of the same height are isomorphic. We give one (partial) description of them now in terms of formal group laws (c.f. \cite{frohlich1968}, \cite{lazard1975}). If $G$ has finite height $h$, then we may choose a coordinate system so that the formal group law (co-multiplication map) can be written as

$$
x\mapsto x\otimes 1 + 1\otimes x + \frac{(x\otimes 1 + 1\otimes x)^{p^h} - x^{p^h}\otimes 1 - 1\otimes x^{p^h}}{p} \pmod{\deg p^h + 1}.
$$

Finally, we remark that if two (one-dimensional) formal groups have distinct heights, then there are no non-trivial homomorphisms between them.

> **Erratum E4.8.** "(Ex. 1)" refers to 4.1.9.1. The quotient by $p$ in the last display is to be computed in $\mathbb{Z}[x\otimes 1, 1\otimes x]$ (the coefficients $\binom{p^h}{i}$, $0<i<p^h$, are divisible by $p$) and then reduced mod $p$. "Under the coordinate choice above, $[p]_{\mathbb{G}_m} = x^p$": indeed $(1+x)^p - 1 = x^p$ in characteristic $p$ (checked). "One-dimensional formal groups (which are necessarily commutative)" holds over a reduced ring, in particular over a field, which is the case here.
