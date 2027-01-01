*Let $L$ be the Rogers dilogarithm on $(0,1)$ of the [reflection lemma](#lem:rogers-dilogarithm-reflection). Extend it to every real $x \neq 0, 1$ by*

$$
L(x) = -L\Bigl(\frac{x}{x-1}\Bigr) \quad (x < 0),
\qquad
L(x) = \frac{\pi^2}{3} - L\Bigl(\frac1x\Bigr) \quad (x > 1).
$$

*Then for every real $x \neq 0, 1$*

$$
L(x) = \mathrm{Re}\Bigl(\mathrm{Li}_2(x) + \tfrac12 \log x\,\log(1-x)\Bigr),
\qquad
\mathrm{Li}_2(x) = -\int_0^1 \log(1 - xs)\,\frac{ds}{s},
$$

*where $\log$ is the principal logarithm.*

The first rule is Landen's identity and the second is the inversion identity, each imposed as a definition \cite{rogers1907,lewin1981}. The proposition shows that both agree with a single formula: the real part of $\mathrm{Li}_2(z) + \tfrac12 \log z\,\log(1-z)$ at $z = x$. Abel's five-term relation is not asserted for the extended function.
