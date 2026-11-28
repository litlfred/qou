A **:defterm[meson]{#categorical-meson}** is a valence-2 [hadron](#def:hadron): a quark--antiquark pair bound by a binding pair $\mathcal{B}$. One forms the meson from two independent [quark--antiquark productions](#def:quark-antiquark-production), pairing a quark from one with an antiquark from the other:

$$
  \mathfrak{M}
  = 
  T_{01} \cdot \mathcal{B} \cdot T_{10}
$$

where:

- $T_{01} = \sigma_0\sigma_1 = L_+$ is the up-type crossing pair ([knot notation](#sec:knot-notation-convention)); its closure in $B_3$ is the unknot.
- $T_{10} = \sigma_1\sigma_0 = L_-$ is the down-type crossing pair.
- $\mathcal{B} = \sigma_0\sigma_1$ is the binding pair. It is the same word as $L_+$, so its closure in $B_3$ is the unknot, not the Hopf link $\mathcal{L}_H$ ([knot notation](#sec:knot-notation-convention)).

The full braid word is $(\sigma_0\sigma_1)^2 \cdot \sigma_1\sigma_0$, containing 6 crossings on 3 strands. Its closure is the cinquefoil $T(2,5)$ (Alexander polynomial $t^4 - t^3 + t^2 - t + 1$, from the reduced Burau representation).

**The meson is a twisted photon vertex, and it is not confined.**
Let $\Delta^2 = (\sigma_0\sigma_1)^3$ be the full twist of $B_3$, which is central. By the braid relation,

$$
  \Delta^2 \cdot \sigma_0\sigma_1^{-1}
  = (\sigma_0\sigma_1)^2 \cdot \sigma_0\sigma_1\sigma_0 \cdot \sigma_1^{-1}
  = (\sigma_0\sigma_1)^2 \cdot \sigma_1\sigma_0\sigma_1 \cdot \sigma_1^{-1}
  = (\sigma_0\sigma_1)^2 \cdot \sigma_1\sigma_0,
$$

so the meson word is $\Delta^2$ times one neutral pair-production vertex $V = \sigma_0\sigma_1^{-1}$. On the blocks $(3)$, $(2,1)$ and $(1^3)$ of $H_3(q)$ the full twist acts by $q^6$, $1$ and $q^{-6}$. All three are positive, so the full twist does not change [confinement](#def:confined-particle). The meson is therefore confined exactly when $V$ is. It is not, since $\chi_{(2,1)}(V) = -(1 + h^2) < 0$. In $\gamma\gamma$ production the meson is the first interior point of the path $\mathbf{1} \to V \to V^2 \to V^3$ from the vacuum to the Borromean core, dressed by the full twist. By the endpoint rule of [confined particle](#def:confined-particle), no confined computation ends at it.

**Normal form (step-by-step Hecke reduction).**
One writes $h = h_{\mathrm{A}} = q - q^{-1}$ and applies the Hecke relation $\sigma_i^2 = h\sigma_i + \mathbf{1}$ and the braid relation $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$.

*Step 1.* For the bound pair $T_{01} \cdot \mathcal{B} = (\sigma_0\sigma_1)^2 = \sigma_0\sigma_1\sigma_0\sigma_1$, one applies the braid relation to the rightmost three generators to yield $\sigma_0 \cdot \sigma_0\sigma_1\sigma_0 = \sigma_0^2 \cdot L_-$. The Hecke relation reduces this to:

$$
  (\sigma_0\sigma_1)^2 = h \cdot e^- + L_-
$$

*Step 2.* One multiplies by $T_{10} = \sigma_1\sigma_0$:

| Factor | Product | Hecke reduction |
|:---|:---|:---|
| $L_- \cdot L_-$ | $\sigma_1\sigma_0\sigma_1\sigma_0$ | braid + Hecke: $h \cdot e^- + L_+$ |
| $e^- \cdot L_-$ | $\sigma_0\sigma_1\sigma_0 \cdot \sigma_1\sigma_0$ | two braid + Hecke steps: $h^2 e^- + hL_+ + hL_- + \sigma_1$ |

Collecting terms yields the exact normal form:

$$
  \mathfrak{M}_+ =
  \underbrace{h}_{\sigma_1}\sigma_1 + \underbrace{(h^2 + 1)}_{L_+}\sigma_0\sigma_1 + \underbrace{h^2}_{L_-}\sigma_1\sigma_0 + \underbrace{(h^3 + h)}_{e^-}\sigma_0\sigma_1\sigma_0
$$

At the CODATA root $q_0 \approx 1.1100$ ($h \approx 0.2091$):

$$
  \mathrm{NF}(\mathfrak{M}_+) \approx 0.209\,\sigma_1 + 1.044\,L_+ + 0.044\,L_- + 0.218\,e^-
$$

yielding $\mathrm{net}(\mathfrak{M}_+) \approx +1.515$.

The mirror meson $\mathfrak{M}_- = T_{10} \cdot \mathcal{B} \cdot T_{01}$ maintains identical net amplitude but exchanges $\sigma_1$ for $\sigma_0$:

$$
  \mathrm{NF}(\mathfrak{M}_-) \approx 0.209\,\sigma_0 + 1.044\,L_+ + 0.044\,L_- + 0.218\,e^-
$$

Both mesons carry identical $L_\pm$ ($L_+ + L_-$) and $e^-$ content, differing only in the single-generator excitation.

**Particle content.**
The dominant $L_+$ term (coefficient $\approx 1.044$) establishes the binding. The $e^-$ component ($\approx 0.218$) encodes the residual lepton channel. In contrast, the bare quark--antiquark pair ($T_{01} \cdot T_{10}$) yields $\mathrm{net} = +1.418$ and contains a :refterm[neutrino]{#neutrino-knot} $\nu$ component in place of the binding pair. The binding pair actively replaces the neutrino channel and increases the net amplitude by $\approx 0.097$.
