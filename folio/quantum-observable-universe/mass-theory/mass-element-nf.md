The Hecke mass element
$\Phi_{\mathrm{mass}}(\beta) \in H_3(R, q)$
([Hecke mass element](#def:hecke-mass-element)) has a
specific normal form structure determined by the **word
length filtration** on the NF basis.

**Statement**

**Proposition (conditional on [Mass endomorphism conjecture](#conj:mass-endomorphism)).**
*Let $\beta$ be the braid representative of a particle in $H_3(R, q)$, with normal-form basis $\{\gamma = \mathbf{1},\ \sigma_0,\ \sigma_1,\ L_+ = \sigma_0\sigma_1,\ L_- = \sigma_1\sigma_0,\ e^- = \sigma_0\sigma_1\sigma_0\}$, and write $\Phi_{\mathrm{mass}}(\beta) = \Phi^{\mathrm{desc}}(\beta) + \Phi^{\mathrm{trans}}(\beta)$ for its descended and transient parts. Assume:*

1. *(Level-$0$ filtration.) The fibre functor carries the descended summand $\mathrm{im}\,\hat\tau_0$ into $H_1(q) = \mathrm{span}\{\gamma\}$ and the transient summand $\ker\hat\tau_0$ into $\mathrm{span}\{\sigma_0, \sigma_1, L_+, L_-, e^-\}$.*
2. *(Swap symmetry.) $\Phi_{\mathrm{mass}}(\beta)$ is fixed by the swap automorphism $s$ of $H_3(R, q)$ with $s(\sigma_0) = \sigma_1$, $s(\sigma_1) = \sigma_0$.*

*Then there are $a_0, a_1, a_3, a_5 \in R$ with $\Phi^{\mathrm{desc}}(\beta) = a_0\,\gamma$ and*

$$
  \Phi^{\mathrm{trans}}(\beta)
  =
  a_1(\beta)\,(\sigma_0 + \sigma_1)
  +
  a_3(\beta)\,(L_+ + L_-)
  +
  a_5(\beta)\, e^- ,
$$

*so the transient part has zero $\gamma$ coefficient, and $\Phi_{\mathrm{mass}}(\beta) = a_0\,\gamma + \Phi^{\mathrm{trans}}(\beta)$.*

The signs of $a_1, a_3, a_5$ are not determined here. The numerical reading below groups a whole series, so its three group sums are positive but are not the transient coefficients; it is not part of the proposition.

**Vanishing of $\gamma$ in the transient part**

Hypothesis 1 says that the :refterm[descent projection]{#descent-involution} $\hat\tau_0$ at the first brane level
projects onto the $H_1(q)$ content of $H_3(R, q)$.  Since
$H_1(q) = \mathrm{span}\{\gamma\}$ (the identity is the
only degree-0 element), the descended component at level
0 is $\gamma$.  The **transient** component at level 0
therefore has zero $\gamma$ coefficient — it lives in
the image of $\ker(\hat\tau_0)$, which hypothesis 1 places inside $\mathrm{span}\{\sigma_0, \sigma_1, L_+, L_-, e^-\}$.

The descended part is not zero: it is the multiple $a_0\,\gamma$
of the identity. The vanishing is a statement about the transient
part, the genuinely new content of $\Phi_{\mathrm{mass}}$ at the
first level.

In words, the transient part of the mass endomorphism has zero projection
onto $\gamma$.

**Degree filtration and cycling**

The NF basis has word lengths (degrees):

| Degree |    Basis elements    |      Tower levels     |
| :----: | :------------------: | :-------------------: |
|   $0$  |       $\gamma$       |   Descended           |
|   $1$  | $\sigma_0, \sigma_1$ | $n = 1, 4, 7, \ldots$ |
|   $2$  |      $L_+, L_-$      | $n = 2, 5, 8, \ldots$ |
|   $3$  |         $e^-$        | $n = 3, 6, 9, \ldots$ |

In the brane-tower reading, which is pending and not made precise here, the transient contribution at level $n$ is read as landing in the degree listed in the table, degree $1$, $2$ or $3$ as $n \equiv 1, 2, 0 \pmod 3$.  The tower cycles
through degrees $1 \to 2 \to 3 \to 1 \to 2 \to 3 \to \cdots$,
accumulating contributions to $\sigma_i$, then $L_\pm$, then
$e^-$, repeating.

**Explicit NF for the electron**

The following evaluation is a numerical reading of the degree-cycling picture, not part of the proposition. It groups the whole series, descended and transient parts together, so its coefficients are not those of $\Phi^{\mathrm{trans}}$ alone.

For the natural-units electron unit $\mathrm{Li}_2(q^{-2})/\hbar_q^2$ (the calibration $\mathrm{Cal}_e$, not a trefoil volume prediction; see [topological mass of the trefoil](#ex:topological-mass-trefoil)), grouping the $\mathrm{Li}_2$ series by
$n \bmod 3$:

$$
  S_k = \sum_{\substack{n \geq 1 \\ n \equiv k \pmod{3}}}
  \frac{q^{-2n}}{n^2},
  \qquad k \in \{1, 2, 0\}
$$

gives:

|             Group             |    Contributes to    | Fraction of $\mathrm{Li}_2$ |   Group sum $/\hbar_q^2$   |
| :---------------------------: | :------------------: | :-------------------------: | :----------------: |
| $S_1$ ($n = 1, 4, 7, \ldots$) | $\sigma_0, \sigma_1$ |           $77.0\%$          | $\approx 86.1$ |
| $S_2$ ($n = 2, 5, 8, \ldots$) |      $L_+, L_-$      |           $16.7\%$          | $\approx 18.6$ |
| $S_0$ ($n = 3, 6, 9, \ldots$) |         $e^-$        |           $6.4\%$           | $\approx 7.1$ |

In this grouping of the whole series, most of the weight falls
in the group paired with the crossing channels ($\sigma_0, \sigma_1$);
the grouping is not the split of $\Phi^{\mathrm{trans}}$ itself.  The $e^-$ group ($\approx 7.1$) is about $6.4\%$ of the total
$\mathrm{Li}_2(q^{-2})/\hbar_q^2 \approx 111.9$.

**Witness**: computed from $\mathrm{Li}_2(q^{-2})$ grouping
at $q_0 = 1.109978582751381\ldots$ (proton pin); the values shown are the same at the muon pin to the digits given.
