## The shared smaller-scope open math, now scaffolded

The α_shift universal derivation chain identified the pole-order origin
of the q-integer indices in several "empirical" fits.  What remained shared across the α_EM, p-n averaging,
and meson m_K/m_π treatments was
the residue/resolvent step: deriving the closed form
$F_n(q) = 1 / (1 - h_q \cdot q^n)$ from the contour-integral
evaluation on Bring's surface.

The [Bring-residue conjecture](#conj:bring-residue-resolvent) isolates that derivation as a single hypothesis
together with the resolvent algebra, then specialises to the three concrete pole
orders used downstream.

## Structure of the reduction

- **Hypothesis (pole non-vanishing at order $n$).** Over a field, the
  contour-integral / Schwarz-integral input is axiomatised by the single
  condition $1 - h_q \cdot q^n \neq 0$ — the **pole non-vanishing**, the
  substantive output any concrete contour route must establish.
- **Resolvent equation.** Given the hypothesis, the canonical resolvent
  $F_n(q) = (1 - h_q \cdot q^n)^{-1}$ satisfies
  $(1 - h_q \cdot q^n) \cdot F_n(q) = 1$.
- Two specialisations:
  - pole order 10, used by p-n averaging
    ([p-n averaging uniqueness](#prop:pn-averaging-uniqueness));
  - pole orders 3 and 4, used by
    $m_K^2/m_\pi^2$
    ([meson color-tube uniqueness](#rem:meson-color-tube-uniqueness)).

## Establishing the hypothesis

Establishing the pole non-vanishing hypothesis at order $n$ requires either:

1. **Analytic route:** residue calculus (removable singularities and
   circle integrals) applied to the
   $\sigma$-action on Hecke representations at the torus-knot
   surface.
2. **Algebraic route:** via the aether's Bloch-Suslin framework,
   identifying the contour integral with a specific Bloch-group
   class on Bring's surface.
3. **Pre-Archimedean Cauchy--Clark jet route:** before passing to a field, Item 2 of [the cleared Cauchy--Clark spectral duality theorem](#thm:spectral-duality-and-cleared-clark-saddles) defines the depth-$M$ Cauchy--Clark moment pairing $\mathcal{C}_{\le M}[\delta_a](w) = \sum_{m=0}^M a^m w^m$ \cite{cima-matheson-ross2006} over any commutative ring $R$ and proves $(1 - h_q q^n)\,\mathcal{C}_{\le M}[\delta_{q^n}](h_q) = 1 - (h_q q^n)^{M+1}$ without assuming invertibility of $1 - h_q q^n$. Consequently, in the $(h_q)$-adic projective tower $\varprojlim_M R/(h_q^{M+1})$, evaluating the formal Cauchy--Clark operator on the $n$-th spiral atom $\delta_{q^n}$ constructively produces $(1 - h_q q^n)^{-1}$ with no tautological inverse hypothesis.

Both routes converge on the same closed form
$F_n(q) = 1 / (1 - h_q \cdot q^n)$.  Until the hypothesis is
established, the statement is the
**conditional uniqueness** of the resolvent form.

## Downstream consequence

Each specialisation collapses a separate residue-normalisation gap
into a **single shared open hypothesis**:

| where used | downstream form | pole order $n$ |
|---|---|---|
| [p-n averaging uniqueness](#prop:pn-averaging-uniqueness) | $\sigma_{pn}(q)$ Bring color-tube weight $1/(1 - h_q \cdot q^{10})$ | $10$ |
| [meson color-tube uniqueness](#rem:meson-color-tube-uniqueness) | $m_K^2 / m_\pi^2 = [3]_q \cdot [4]_q$ | $3$ and $4$ (meson pair) |

Establishing the hypothesis once therefore discharges the residue open
math in all three cases.

## Status

This proposition is **proved conditional on the pole non-vanishing
hypothesis at the relevant pole orders**. The specialisations above are
conditional on the same hypothesis, which remains open.
