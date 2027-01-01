> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:prop:chiral-qou-temperley-lieb-fullness](#meqou-geometry-and-mass:prop:chiral-qou-temperley-lieb-fullness); here we record its Standard Model reading.

Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#meqou-foundations:def:quantum-observable-universe) over a commutative ring $R$. Work in its transcribed category, with a faithful $R$-linear monoidal functor to the $R$-modules, and let $V$ be the :refterm[fundamental object]{#meqou-foundations:fundamental-object}, with volume form $\epsilon \colon V \otimes V \to \emptystrand$ and coform $\eta \colon \emptystrand \to V \otimes V$. Put $e = \eta \circ \epsilon$, and let $\delta \in R$ be the loop value, $\epsilon \circ \eta = \delta \cdot \mathrm{id}_{\emptystrand}$. Suppose that the two crossings $\beta_{V,V}$ and $\beta_{V,V}^{-1}$ differ, that the fibre of $V$ is free of finite rank, that $\delta^2 - 4$ is not a zero divisor, and that $\delta$ is a unit.

1. *(Temperley–Lieb fullness.) Every endomorphism of $V \otimes V$ is $x \cdot \mathrm{id} + y \cdot e$ for exactly one pair $(x, y) \in R^2$.*
2. *(The Hecke action.) There is a unit $a \in R$ with $\beta_{V,V} = a \cdot \mathrm{id} + a^{-1} e$, the twist of $V$ is $a^3$, and $\delta = -(a^2 + a^{-2})$. Put $q = a^2$. Then $g = a\,\beta_{V,V}$ satisfies $g^2 = (q - q^{-1})\, g + 1$. So $\sigma_i \mapsto g$ on the factors $i+1$ and $i+2$ gives algebra maps $\rho_n \colon H_{n+1}(R, q) \to \mathrm{End}(V^{\otimes (n+1)})$.*
3. *(The trace.) For $f \in \mathrm{End}(V^{\otimes (n+1)})$ let $\mathrm{cl}(f) \in R$ be the scalar obtained by closing the strands one after the other, from the last to the first, with $\eta$ and $\epsilon$. Then*
$$
  \mathrm{tr}_n(x) \;=\; \delta^{-(n+1)}\, \mathrm{cl}(\rho_n(x))
$$
*is a normalised Markov trace on the Hecke tower with parameter $z = q^3/(q^2+1)$, and it is the only one with this parameter.*

So the universe fixes the Markov trace, and this is the trace of the [Jimbo model](#prop:wenzl-bridge-jimbo-model) for $d = 2$. If every $1 - q^m$, $m \geq 1$, is a unit, it is Wenzl's trace at rank two.

**The condition on $\delta$ is needed.** In the [weight model](#meqou-foundations:prop:weight-model) for $R = \mathbb{Q}$ the two crossings differ, the loop value is the unit $-2$, and $\beta_{V,V}$ is not a combination of $\mathrm{id}$ and $e$. There $\delta^2 - 4 = 0$. So the axioms other than N1 do not give fullness. N1 excludes this model.

**Example.** For the universe of the [comodules of $\mathcal{O}_q(\mathrm{SU}(2))$](#meqou-foundations:thm:comodule-universe) the volume form has the values $1$ and $-q$ on $e_0 \otimes e_1$ and $e_1 \otimes e_0$, so $\delta = -(q + q^{-1})$ and $\delta^2 - 4 = (q - q^{-1})^2$. In item 2 of that theorem every $q^m - 1$, $m \geq 1$, is a unit. So $\delta = -q^{-1}(q^4 - 1)/(q^2 - 1)$ and $\delta^2 - 4$ are units, and all three items apply. The [universes with a given loop value](#meqou-foundations:thm:universe-with-given-loop-value) are further examples when $a^2 + a^{-2}$ is a unit and $a^4 - 1$ is not a zero divisor; their frame is chosen, which the proof allows.
