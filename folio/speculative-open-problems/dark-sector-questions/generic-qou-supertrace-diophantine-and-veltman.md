Let $R$ be a strictly ordered :refterm[commutative ring]{#meqou-annexes:commutative-ring}. Enter as counting definitions for elements $r_V, N_g, N_H, r_D, n_f^{\mathrm{dark}}, n_{\nu_R}, n_{\mathrm{grav}} \in R$ (or in $\mathbb{Z}$) the on-shell visible bosonic formula $\mathrm{visibleBosonDof}(r_V, N_H) := 2(r_V^2 - 1) + 2 + 9 + (4 N_H - 3)$, the visible fermionic formulas $\mathrm{visibleFermionDofNoNuR}(r_V, N_g) := 2 N_g(4 r_V + 3)$ and $\mathrm{visibleFermionDofWithNuR}(r_V, N_g) := 2 N_g(4 r_V + 4)$, the dark bosonic and fermionic formulas $\mathrm{darkBosonDof}(r_D) := 2(r_D^2 - 1)$ and $\mathrm{darkFermionDof}(r_D, n_f^{\mathrm{dark}}) := 4 r_D n_f^{\mathrm{dark}}$, and the total vacuum-energy supertrace

$$
\mathrm{totalSupertrace1}(r_V, N_g, N_H, r_D, n_f^{\mathrm{dark}}, n_{\nu_R}, n_{\mathrm{grav}})
:= \bigl(\mathrm{visibleBosonDof}(r_V, N_H) + \mathrm{darkBosonDof}(r_D) + n_{\mathrm{grav}}\bigr)
- \bigl(\mathrm{visibleFermionDofNoNuR}(r_V, N_g) + 2 N_g n_{\nu_R} + \mathrm{darkFermionDof}(r_D, n_f^{\mathrm{dark}})\bigr).
$$

Enter also the generic-$r_V$ one-loop Veltman mass sum $\mathrm{veltmanMassSum}(r_V, m_H^2, m_W^2, m_Z^2, m_t^2) := 3 m_H^2 + 6 m_W^2 + 3 m_Z^2 - 4 r_V m_t^2$ and cleared coupling sum $\mathrm{veltmanCouplingSum4}(r_V, \lambda, g_2^2, g_1^2, y_t^2) := 24 \lambda + 9 g_2^2 + 3 g_1^2 - 8 r_V y_t^2$ \cite{veltman1977,coleman-weinberg1973,weinberg1972}. Then the following algebraic, Diophantine, and sum-rule identities hold over $R$ and $\mathbb{Z}$:

1. *Visible degree-of-freedom identities and :refterm[Standard Model]{#meqou-standard-model:standard-model} non-cancellation.*
   - For all $r_V, N_g, N_H \in R$, $\mathrm{visibleBosonDof}(r_V, N_H) = 2 r_V^2 + 4 N_H + 6$ and $\mathrm{visibleFermionDofWithNuR}(r_V, N_g) - \mathrm{visibleFermionDofNoNuR}(r_V, N_g) = 2 N_g$.
   - Over $\mathbb{Z}$ at $(r_V, N_g, N_H) = (3, 3, 1)$ with trivial dark sector $(r_D = 1, n_f^{\mathrm{dark}} = 0)$, $\mathrm{visibleBosonDof}(3, 1) = 28$, $\mathrm{visibleFermionDofNoNuR}(3, 3) = 90$, $\mathrm{visibleFermionDofWithNuR}(3, 3) = 96$, and the supertraces at $(n_{\nu_R}, n_{\mathrm{grav}}) = (1, 0), (0, 0), (1, 2), (0, 2)$ equal $-68$, $-62$, $-66$, and $-60$, respectively.

2. *Diophantine factorization, $\mathrm{SU}(7)_{\mathrm{dark}}$ / $\mathrm{SU}(35)_{\mathrm{dark}}$ integer solutions, parity-mod-$4$ graviton obstruction, and odd-rank exclusions.*
   - For all $r_D, n_f^{\mathrm{dark}} \in R$,

     $$
     \mathrm{totalSupertrace1}(3, 3, 1, r_D, n_f^{\mathrm{dark}}, 1, 0) = 2\bigl(r_D(r_D - 2 n_f^{\mathrm{dark}}) - 35\bigr),
     \qquad
     \mathrm{totalSupertrace1}(3, 3, 1, r_D, n_f^{\mathrm{dark}}, 1, 2) = 2\bigl(r_D(r_D - 2 n_f^{\mathrm{dark}}) - 34\bigr),
     $$

     with exact cross-sector swap $\mathrm{darkBosonDof}(7) = \mathrm{visibleFermionDofWithNuR}(3, 3)$, $\mathrm{darkFermionDof}(7, 1) = \mathrm{visibleBosonDof}(3, 1)$, $\mathrm{totalSupertrace1}(3, 3, 1, 7, 1, 1, 0) = 0$, and $\mathrm{totalSupertrace1}(3, 3, 1, 7, 1, 1, 2) = 2$.
   - For every $(r_D, n_f^{\mathrm{dark}}) \in \mathbb{Z} \times \mathbb{Z}$, $\mathrm{totalSupertrace1}(3, 3, 1, r_D, n_f^{\mathrm{dark}}, 1, 2) \ne 0$.
   - For all integers $r_D \ge 2$ and $n_f^{\mathrm{dark}} \ge 0$,

     $$
     \mathrm{totalSupertrace1}(3, 3, 1, r_D, n_f^{\mathrm{dark}}, 1, 0) = 0
     \iff (r_D = 7 \land n_f^{\mathrm{dark}} = 1) \lor (r_D = 35 \land n_f^{\mathrm{dark}} = 17).
     $$

   - For every integer $n_f^{\mathrm{dark}} \ge 0$, $\mathrm{totalSupertrace1}(3, 3, 1, 3, n_f^{\mathrm{dark}}, 1, 0) < 0$, $\mathrm{totalSupertrace1}(3, 3, 1, 5, n_f^{\mathrm{dark}}, 1, 0) < 0$, and $\mathrm{totalSupertrace1}(3, 3, 1, 9, n_f^{\mathrm{dark}}, 1, 0) \ne 0$.

3. *Generic-$r_V$ Veltman mass-to-coupling equivalence and top-dominance inequalities.*
   - For all $r_V, m_H^2, m_W^2, m_Z^2, m_t^2, \lambda, g_2^2, g_1^2, y_t^2, v^2 \in R$ satisfying the tree-level mass-coupling hypotheses $m_H^2 = 2\lambda v^2$, $4 m_W^2 = g_2^2 v^2$, $4 m_Z^2 = (g_2^2 + g_1^2) v^2$, and $2 m_t^2 = y_t^2 v^2$,

     $$
     4\,\mathrm{veltmanMassSum}(r_V, m_H^2, m_W^2, m_Z^2, m_t^2) = \mathrm{veltmanCouplingSum4}(r_V, \lambda, g_2^2, g_1^2, y_t^2)\,v^2.
     $$

   - For all $r_V, r_V', m_H^2, m_W^2, m_Z^2, m_t^2 \in R$: if $3 m_H^2 + 6 m_W^2 + 3 m_Z^2 < 4 r_V m_t^2$, then $\mathrm{veltmanMassSum}(r_V, m_H^2, m_W^2, m_Z^2, m_t^2) < 0$; $\mathrm{veltmanMassSum}(r_V, m_H^2, m_W^2, m_Z^2, m_t^2) = 0 \iff 3 m_H^2 = 4 r_V m_t^2 - 6 m_W^2 - 3 m_Z^2$; and whenever $r_V < r_V'$ and $0 < m_t^2$, $\mathrm{veltmanMassSum}(r_V', m_H^2, m_W^2, m_Z^2, m_t^2) < \mathrm{veltmanMassSum}(r_V, m_H^2, m_W^2, m_Z^2, m_t^2)$.

*Scope.* The degree-of-freedom and Veltman formulas above are entered counting definitions; one-loop vanishing $\mathrm{Str}(1) = 0$ or $\mathrm{Str}(M^2) = 0$ leaves quartic $\mathrm{Str}(M^4)$ and higher-loop terms untouched, so the cosmological constant ($a_0$) and quadratic Higgs hierarchy ($a_2$) remain open.
