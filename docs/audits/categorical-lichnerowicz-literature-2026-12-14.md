# Categorical Lichnerowicz conjecture: literature check (2026-12-14)

Scope: `conj:categorical-lichnerowicz`, which states that on the categorical-instanton saddle
$\Delta^q_\nabla = \mathfrak{D}_\nabla^2 + \tfrac14\,\mathrm{Sc}_q$, with $\mathrm{Sc}_q$ a $q$-scalar
curvature defined independently of the identity. Its reduction is `rem:categorical-lichnerowicz-reduction`.
This note checks the conjecture against the two published $q$-deformed Lichnerowicz computations before any
derivation is attempted. It changes no content.

## Literature

| Source | Model | What is proved |
|---|---|---|
| B. Mesland, A. Rennie, *Curvature and Weitzenböck formula for the Podleś quantum sphere*, [arXiv:2406.18483](https://arxiv.org/abs/2406.18483) (2024) | Dąbrowski–Sitarz spectral triple on the standard Podleś sphere $S^2_q$, unique Levi-Civita connection | Thm 5.5: $\mathcal{D}^2 = \Delta^{\mathbb S} + c\circ\sigma(R^{\mathbb S})$. Prop 5.6: $c\circ\sigma(R^{\mathbb S}) = \frac{1}{q^2+q^{-2}}\,\mathrm{diag}(q^2, q^{-2})$. Prop 4.3: scalar curvature $r = [2]_q\bigl(1+(q^{-2}-q^2)^2\bigr)$, constant, $r\to 2$ as $q\to1$. Rem 5.8: spinor curvature equals $\tfrac14 r$ **only at $q=1$**. |
| S. Majid, *Noncommutative Riemannian and spin geometry of the standard $q$-sphere*, [arXiv:math/0307351](https://arxiv.org/abs/math/0307351) (2003) | Quantum frame bundle on $\mathbb C_q[S^2]$, $q$-monopole spin connection | Prop 5.5: $\nabla^2(f\,s) = q^{-1}[2]_q(\Box f)\,s + (\text{a spinor-dependent term})$ on a basis of spinors $s\in\{a,b,c,d\}$. The Laplacian carries the factor $q^{-1}[2]_q$, and the extra term is not a scalar multiple of the identity. |

Here $[2]_q = q+q^{-1}$.

## What this means for the conjecture

1. **The scalar form fails at first order in $q-1$ in the nearest published model.** On $S^2_q$ the curvature
   term of the Weitzenböck formula is the endomorphism $\frac{1}{q^2+q^{-2}}\mathrm{diag}(q^2,q^{-2})$, not a
   scalar. Comparing its first entry with $\tfrac14 r$ (exact rational functions of $q$, checked symbolically):
   $\tfrac14 r - \frac{q^2}{q^2+q^{-2}} = -(q-1) + O\bigl((q-1)^2\bigr)$. If $\mathrm{Sc}_q$ means the
   scalar curvature of the Levi-Civita connection, then $\mathcal{D}^2 = \Delta + \tfrac14\mathrm{Sc}_q$ is false
   on $S^2_q$ for $q\neq1$ (Mesland–Rennie, Rem 5.8).
2. **A trace survives.** The trace of the spinor curvature term is
   $\frac{q^2+q^{-2}}{q^2+q^{-2}} = 1$ for every $q$, which is the classical value $2\cdot\tfrac14 r|_{q=1}$.
   So a trace-level identity $\mathrm{tr}\,(\mathcal{D}^2-\Delta^{\mathbb S}) = \tfrac12\,\mathrm{Sc}^{\mathrm{cl}}$ holds
   on $S^2_q$ with the classical constant, while the pointwise scalar identity does not.
3. **Sign and normalisation of $\Delta^q_\nabla$.** Classically $D^2 = \nabla^*\nabla + \tfrac14 R$, so the
   rough Laplacian is $D^2 - \tfrac14 R$. The conjecture writes $\Delta^q_\nabla = \mathfrak{D}^2_\nabla + \tfrac14\mathrm{Sc}_q$,
   which matches only if $\Delta^q_\nabla$ is a Hodge-type Laplacian with the opposite sign convention. Majid's
   formula also shows a $q^{-1}[2]_q$ normalisation of the Laplacian. The conjecture should fix both before a
   proof is attempted.
4. **These models are not the categorical setting.** Both are spectral or frame-bundle geometries on $S^2_q$,
   with a Clifford action that squares to a scalar. In the categorical setting $\iota_\xi^2 = 0$, so the Clifford
   step is missing (as `rem:categorical-lichnerowicz-reduction` already says). The literature therefore
   tests the *form* of the statement, not its proof.

## Options this opens (for the owner)

- **Restate with a curvature endomorphism:** $\Delta^q_\nabla = \mathfrak{D}_\nabla^2 - c(R^q_\nabla)$, with
  $c(R^q_\nabla)$ the Clifford image of the spinor curvature, and $c(R)\to\tfrac14 R$ as $q\to1$. This is the form
  Mesland–Rennie prove on $S^2_q$, and it makes $\mathrm{Sc}_q$ unnecessary.
- **Restate at trace level:** keep a scalar, but only for $\mathrm{tr}\,c(R^q_\nabla)$, which is the quantity
  that stays classical on $S^2_q$.
- **Cite and formalise the model case:** record the $S^2_q$ formula as `provedIn` Mesland–Rennie Thm 5.5, and
  formalise the finite part (the $2\times2$ curvature matrix, its trace, and the $q\to1$ limit) ring-first in Lean.

No measured value enters any of this; all quantities are exact rational functions of $q$.
