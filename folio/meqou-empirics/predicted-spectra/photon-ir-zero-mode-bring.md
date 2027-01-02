*This remark is a reading, not a result.* What is proved is the arithmetic: on a closed orientable hyperbolic surface of genus $g$, the first Betti number is $b_1 = 2g$, the Gauss–Bonnet area is $4\pi(g-1)$, and their ratio at $g = 4$ is $2/(3\pi)$ ([the area-ratio proposition](#meqou-geometry-and-mass:prop:hyperbolic-surface-harmonic-area-ratio)). The paper defines no quantity $\delta(1/\alpha_{EM})_{\mathrm{IR}}$, so the identification below is a name given to that ratio, not a statement that can be proved.

**Reading (:refterm[photon]{#meqou-standard-model:photon} infrared zero-mode on :refterm[Bring's surface]{#meqou-foundations:brings-surface}).** *Let $M_g$ be a closed orientable genus-$g$ hyperbolic surface of constant curvature $-1$. The photon infrared zero-mode contribution to $1/\alpha_{EM}$ at zero external momentum is read as the harmonic $1$-form sector $H^1(M_g)$ normalized by the surface area:*

$$
  \delta\!\left(\tfrac{1}{\alpha_{EM}}\right)_{\mathrm{IR}}
  \;=\; \frac{\dim H^1(M_g)}{\mathrm{Area}(M_g)}
  \;=\; \frac{b_1(M_g)}{4\pi(g-1)}
  \;=\; \frac{2g}{4\pi(g-1)}.
$$

*At the Bring genus $g=4$ this is $\tfrac{8}{12\pi} = \tfrac{2}{3\pi}$, the additive term of the [leading order of Form B](#def:em-coupling-bring-zero-mode).*

**Why it is a choice.** A closed surface offers six zero-mode counts, each one canonical: none at all ($0$, the tree coupling alone), harmonic functions ($b_0 = 1$), harmonic $1$-forms ($b_1 = 2g$), holomorphic differentials ($g$), all harmonic forms ($2g + 2$) and the Euler characteristic ($2 - 2g$). For $g \ge 2$ these six numbers are different, so the six densities over the area are different, and so are the six couplings they give. The reading picks the harmonic $1$-forms, the kernel of the Maxwell operator on the surface. Nothing in the paper forces that pick: the Euler density, for example, is $-1/(2\pi)$ for every genus, so the genus $4$ of Bring's surface enters $2/(3\pi)$ only through the choice of the $1$-form sector. The $1$-form reading on $M_4 \times S^1$ would give $9/(24\pi^2)$ instead, and the two agree only if $16\pi = 9$. The $1$-form reading on the surface was adopted after the reading on $M_4 \times S^1$ had been compared with the value it needed and found too small. Lean: `zero_mode_reading_free`, `densities_differ`, `count_injective`, `euler_density_iff` and `surface_product_agree` in `QOU.Electromagnetism.ZeroModeReadingFree`.

**What the reading rests on.** The two invariants are classical. $b_1 = 2g$ counts the harmonic $1$-forms by Hodge's theorem, and the heat trace $\mathrm{Tr}\,e^{-t\Delta_1}$ tends to $b_1$ as $t \to \infty$, because every other eigenvalue is positive. The area comes from Gauss–Bonnet. Calling $b_1/\mathrm{Area}$ the infrared shift of $1/\alpha_{EM}$ is the reading. It also uses the conditional uniqueness of the archimedean functor $\tau_{\mathrm{arch}}$ ([archimedean functor uniqueness](#meqou-standard-model:prop:archimedean-functor-uniqueness)) to place the aether state sum on this Hodge datum.
