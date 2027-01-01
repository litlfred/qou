*Let $f$ be any fibre fold. Since $f$ is an additive map on the fibre coefficient ring, for any fibre quantities $x_{\mathfrak n}, x_{\mathfrak p}$:*

$$
  f\bigl(x_{\mathfrak n} - x_{\mathfrak p}\bigr)
  \;=\; f(x_{\mathfrak n}) - f(x_{\mathfrak p}).
$$

*By contrast, the archimedean realisation $\tau$ is a nonlinear $\mathrm{Li}_2^q$-tower. Thus, in general:*

$$
  \tau(x_{\mathfrak n}) - \tau(x_{\mathfrak p})
  \;\neq\; \tau\bigl(x_{\mathfrak n} - x_{\mathfrak p}\bigr).
$$

**Fibre algebra vs nonlinear functors**

This establishes two theorems:

1. **Fibre folds commute with subtraction.** A fold $f$ commutes with the categorical subtraction. It allows folding to be applied inside the difference $x_{\mathfrak n} - x_{\mathfrak p}$.
2. **Archimedean functors do not commute with subtraction.** A nonlinear functor does not commute with the difference.

The choice of which order to use is an expository convention dictated by physics:

- **Difference observables** are computed via **delta-then-archimedean**. Form $x_{\mathfrak n} - x_{\mathfrak p}$ in the fibre (for the nucleons, the element difference whose Markov trace is $\mathrm{tr}_M(\mathfrak n - \mathfrak p) = \sum_\lambda y_\lambda \chi_\lambda(\mathfrak n - \mathfrak p)$), then apply $\tau$.
- **Absolute observables** are computed via **archimedean-then-(no delta)**. Each is a full $\tau$-image of its own braid tower.

**Necessity of pre-archimedean differencing for binding**

Folding works for binding precisely because binding is a pre-archimedean delta. Computing the absolute masses first and then subtracting would interleave the nonlinear $\tau$ with the subtraction, breaking fold-invariance.
