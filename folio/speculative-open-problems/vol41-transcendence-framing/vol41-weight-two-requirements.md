**Polylogarithm form.** With $\zeta_6 = e^{i\pi/3}$,
$$
  \mathrm{Li}_2(\zeta_6) = \sum_{n\ge1}\frac{\zeta_6^n}{n^2} = \frac{\pi^2}{36} + \frac{i}{2}\,\mathrm{Vol}(4_1).
$$
The motivic coaction of $\mathrm{Li}_2^{\mathfrak m}(\zeta_6)$ has the single mixed term $\mathrm{Li}_1^{\mathfrak m}(\zeta_6)\otimes\log^{\mathfrak m}(\zeta_6)$. Because $1-\zeta_6 = \zeta_6^{-1}$, this term is $(i\pi/3)\otimes(i\pi/3)$, the divided-power square of a logarithm, which lies in the span of $\pi^2$. In Brown's $f$-alphabet \cite{brown2012-mtm-over-z} one writes $\mathrm{Li}_2^{\mathfrak m}(\zeta_6) = c\,f_2 + r\,(2\pi i)^2$ with rational $c$, $r$.

**(R1) The class is a genuine weight-two primitive, $c \neq 0$.** On the Bloch-group side \cite{suslin1991, zagier-dilogarithm} this says the class $2[\zeta_6]$ has zero symbol, $\zeta_6\wedge(1-\zeta_6) = \zeta_6\wedge\zeta_6^{-1} = 0$, and infinite order. The zero symbol is proved over any field containing a primitive sixth root of unity, with no analysis (`fig8Class_mem_blochGroup`). Infinite order is proved from the Bloch--Wigner regulator, which is additive and takes the value $2\,\mathrm{Cl}_2(\pi/3) > 0$ on the class (`fig8Class_not_isOfFinAddOrder`). That the $f_2$-coefficient is detected by the Bloch class is the Suslin--Borel identification $B(F)\otimes\mathbb{Q}\cong K_3^{\mathrm{ind}}(F)\otimes\mathbb{Q}$, cited and not formalised.

**(R2) The period conjecture for this one mixed Tate motive.** The periods of $(2\pi i)^2$ and of $f_2$ are algebraically independent over $\mathbb{Q}$. This is open, and nothing in the tower bears on it.

**Conditional conclusion.** If $x$ and $y$ are algebraically independent over $\mathbb{Q}$, then $c\,y + r\,x$ is transcendental for every rational $c \neq 0$ (`transcendental_linear_shift`, a statement about polynomial rings). So (R1) and (R2) together give $\mathrm{Vol}(4_1)$ transcendental (`vol41_transcendental_of_R2`, with target the named open proposition `FigureEightVolumeTranscendental`). The hypothesis is placed on the motive, not on $\mathrm{Vol}(4_1)$.

**What a $p$-adic computation would and would not add.** A nonzero Coleman dilogarithm at $\zeta_6$ in $\mathbb{Q}_7$ would give a pre-Archimedean proof of (R1). It is only a $p$-adic analogue: it implies nothing about real irrationality, and it is not evidence for (R2).
