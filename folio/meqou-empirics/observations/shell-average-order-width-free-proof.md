The sum is a repeated difference in disguise. Write $\Delta_w f(x) = f(x+w) - f(x)$. Expanding $\Delta_w^d$ by the binomial theorem gives $\Delta_w^d f(x) = \sum_{j=0}^{d} (-1)^{d-j}\binom dj f(x+jw)$, and the term $j = 0$ is $(-1)^d f(x)$. Hence
$$A_{d,w} f \;=\; f - (-1)^d \Delta_w^d f, \qquad L - A_{d,w}L \;=\; (-1)^d \Delta_w^d L .$$
The shell energy is the $d$-th difference of $L$, up to sign: what is left after everything that looks like a polynomial of low degree has been taken out.

(a) The premises fix the range and the coupling, and they say that the binding is the placement binding minus the shell energies of protons and neutrons. They put no condition on the shell energy. So any shell energy can be put in, with the binding it gives.

(b) Each difference lowers the degree of a polynomial by at least one, whatever the step is. After $d$ differences a polynomial of degree below $d$ is zero, so the average returns it unchanged.

(c) Take $L(n) = n^d$. One difference turns a leading term $c\,x^k$ into $k\,w\,c\,x^{k-1}$, so after $d$ differences only a constant is left, $\Delta_w^d\, x^d = d!\, w^d$. The shell energy is then the same constant $(-1)^d d!\, w^d$ for every number of nucleons, and the shell part of the binding is minus twice it. In an ordered ring $2\,d!$ is not zero and can be cancelled. Two nonnegative widths with the same $d$-th power are equal, so different widths give different bindings. For two orders $d < d'$ use the same $L$. By (b) the order $d'$ gives shell energy zero, while the order $d$ gives $(-1)^d d!\, w^d$, which is not zero for $w > 0$.
