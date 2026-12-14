*For $0 < x < 1$ let $\mathrm{Li}_2(x) = \sum_{k \ge 1} x^k / k^2$ and define the Rogers
dilogarithm*

$$
L(x) \;=\; \mathrm{Li}_2(x) + \tfrac12 \log x \,\log(1-x).
$$

*Then $L(x) + L(1-x) = \pi^2/6$ for every $x \in (0,1)$; equivalently $L(1-x) = \pi^2/6 - L(x)$.*

*Proof.* Euler's reflection formula states
$\mathrm{Li}_2(x) + \mathrm{Li}_2(1-x) = \pi^2/6 - \log x \,\log(1-x)$ on $(0,1)$. Adding the two
correction terms of $L$,
$$
\tfrac12 \log x\,\log(1-x) + \tfrac12 \log(1-x)\,\log x = \log x \,\log(1-x),
$$
which cancels the correction in Euler's formula exactly. $\square$

The point of the normalisation is this cancellation. Euler's formula carries a $\log\cdot\log$
term and $L$ does not, so reflection for $L$ is $\pi^2/6$ with nothing added. Rogers' form is
the one used in Abel's five-term relation and in the sum rule for the
$5_2$ saddle values \cite{rogers1907,lewin1981}.

The formalisation proves the reflection from the corpus's own series $\mathrm{Li}_2$ and its
Euler reflection, on the open interval only. Extending $L$ to the complex plane is a separate
construction and is not used here.
