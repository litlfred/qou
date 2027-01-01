> *General Volume 0 foundation:* The ring-first Wedderburn--Artin decomposition $H_3(K, q) \cong K \times \mathrm{End}_K(K^2) \times K$ is proved in Volume 0 ([three-strand Hecke Wedderburn decomposition](#meqou-foundations:prop:hecke-three-strand-wedderburn)); this Volume 2 entry applies it to the three-sector Standard Model reading.

*Let $k$ be an algebraically closed field containing the fraction field of $R$, and let $q$ be generic, in the sense that $(q^2+1)(q^4+q^2+1)$ is invertible in $k$. Then the Iwahori--Hecke algebra $H_3(R, q) \otimes_R k$ is semisimple, its irreducible representations are labelled by the three partitions of $3$, and*

$$
  H_3(R, q) \otimes_R k
  \;\cong\;
  \underbrace{M_1(k)}_{\lambda = (3)}
  \;\oplus\;
  \underbrace{M_2(k)}_{\lambda = (2,1)}
  \;\oplus\;
  \underbrace{M_1(k)}_{\lambda = (1{,}1{,}1)}
$$

*with dimensions $1^2 + 2^2 + 1^2 = 1 + 4 + 1 = 6 = \dim H_3(R, q)$. On the representations labelled $(3)$, $(2,1)$, $(1,1,1)$ each generator $\sigma_i$ acts with eigenvalue $q$, with the two eigenvalues $q$ and $-q^{-1}$, and with eigenvalue $-q^{-1}$, respectively.*

The number of calibration inputs
([calibration inputs](#rem:calibration-inputs))
is read as this number of **irreducible representations** of
$H_3(R, q)$, the number of partitions of $3$. This identification,
the physical sectors in the table below, and the on-shell reduction
that follows are a physical reading of the decomposition, not
consequences of it.

Each simple component corresponds to an irreducible
representation labelled by a partition $\lambda \vdash 3$:

| Partition | Irrep | $\dim V_\lambda$ | Eigenvalue of $\sigma_i$ | Physical sector |
|:---:|:---:|:---:|:---:|:---|
| $(3)$ | Symmetric | $1$ | $+q$ | Shape (deformation) |
| $(2,1)$ | Standard | $2$ | $+q$ and $-q^{-1}$ mixed | Scale (mass ruler) |
| $(1{,}1{,}1)$ | Alternating | $1$ | $-q^{-1}$ | Interaction (hadronic) |

**On-shell projection**

The Lagrangian endomorphism $\Phi \in \mathrm{End}_{\mathbf{C}}(A)$
([categorical action](#meqou-foundations:def:categorical-action)) decomposes
over the three irreps via the central idempotents $e_\lambda$:

$$
  \Phi
  =
  \alpha_1 \cdot e_{(3)}
  +
  \alpha_2 \cdot e_{(2,1)}
  +
  \alpha_3 \cdot e_{(1{,}1{,}1)}
$$

The on-shell condition $\star_q F = F$, observability
$\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) = 0$, and gauge
invariance reduce each component to one real scalar:

| Component | Raw dim | $-$ Ad | $-$ $\star$ | $-$ gauge | Surviving |
|:---:|:---:|:---:|:---:|:---:|:---:|
| $M_1$ (symmetric) | $1$ | $0$ | $0$ | $0$ | **$1$** |
| $M_2$ (standard) | $4$ | $1$ | $1$ | $1$ | **$1$** |
| $M_1$ (alternating) | $1$ | $0$ | $0$ | $0$ | **$1$** |
| **Total** | $6$ | | | | **$3$** |

Three irreps, three surviving parameters, three calibration
inputs.

The physical identification of the three parameters, the sufficiency
argument for all $A$, and the leptonic-sector cross-check are collected in
[the three-parameter context](#rem:three-parameters-wedderburn-context).
