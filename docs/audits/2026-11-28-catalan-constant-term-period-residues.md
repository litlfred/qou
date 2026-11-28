# Algebraic Constant-Term (`CT_z`) Catalan Period Residues & Exponential `4^{-N}` `StagedCut` Tightening

**Date:** 2026-11-28
**Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/Core/CatalanConstantTermPeriodResidues.lean` (`0 sorry`, `0 Real.*`, `0 Coev`, `0 field_simp`, standard axioms `[propext, Classical.choice, Quot.sound]`)
**Benchmark Probe & Witness:** `computations/probes/catalan_residue_period_compute_probe.py`, `computations/probes/catalan_residue_period_compute_probe.witness.json` (`q0Anchor = "none"`)

---

## 1. Summary Question & Answer

**Question:** Does formulating $\pi$ and $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ via algebraic constant-term (`CT_z`) / residue calculus and Temperley–Lieb Catalan numbers $C_n = \dim \mathrm{TL}_n$ improve constructive error bounds (`LawvereCut` / `StagedCut`) and arbitrary-precision compute?

**Answer:** **Yes — by more than 80 orders of magnitude at stage $N = 133$ (`114 μs`)**, provided both periods are evaluated on the **shared sixth-root Eisenstein chord $x = 1/2$** rather than $x = 1$:

1. **Honest Exclusion on $x = 1$ ($4^{-n}$ Denominator):**
   In Newton's $x = 1$ Catalan series $2\sum_{n=0}^\infty \frac{(n+1)C_n}{4^n(2n+1)}$, the central binomial recurrence implies $(2n+1)\binom{2n}{n} \ge 4^n$ (`four_pow_le_odd_mul_centralBinom`), so every summand satisfies
   $$\frac{2(n+1)C_n}{4^n(2n+1)} \ge \frac{2}{(2n+1)^2}$$
   (`piNewtonX1Term_ge_two_div_odd_sq`). Thus the $x = 1$ series decays **only algebraically** (tail $\Theta(N^{-1/2})$; at $N = 133$, error is $0.0975$), never exponentially at $4^{-N}$.

2. **Exact Weight-1 / Weight-2 Unification on the Shared Eisenstein Chord $x = 1/2$ ($16^{-n}$ Denominator):**
   Because $2\sin(\pi/6) = 1 \implies \ln(2\sin(\pi/6)) = 0$, integrating $\int_0^{1/2} \frac{\arcsin x}{x}\,dx = \frac{1}{2}\mathrm{Cl}_2(\pi/3)$ annihilates the logarithmic boundary term while $\arcsin(1/2) = \pi/6$ evaluates $\pi$ at the **identical chord $x = 1/2$**. Both periods share the **exact same $16^{-n}(n+1)C_n$ Catalan constant-term kernel** at polylogarithmic weights $1$ and $2$:
   $$\pi = 3\sum_{n=0}^\infty \frac{(n+1)\,C_n}{16^n\,(2n+1)^1}, \qquad \mathrm{Vol}(4_1) = 2\sum_{n=0}^\infty \frac{(n+1)\,C_n}{16^n\,(2n+1)^2}.$$

---

## 2. Formalized `[CommRing R]` Residue & Creative-Telescoping Identities

In `QOU.Core.CatalanConstantTermPeriodResidues` (importing `QOU.Core.StagedSurrealLawvereCut` and `MathlibExt.FormalLaurentResidue`):

- **Residue & Euler Calculus (`§1`):** Defines `constantTermLM`, `algebraicResidueLM : LaurentPolynomial R →ₗ[R] R`, formal derivative `laurentDeriv`, and Euler derivation `eulerTheta` (`\vartheta_z = z\,d/dz`), proving `constantTerm_eulerTheta_eq_zero` ($\mathrm{CT}_z(\vartheta_z f) = 0$), `algebraicResidue_laurentDeriv_eq_zero` ($\mathrm{Res}_{z=0}(df) = 0$), and the Leibniz law `eulerTheta_mul`.
- **Combinatorial Walk Constant Terms (`§2`):**
  - `constantTerm_balancedWalk`: $\mathrm{CT}_z\bigl(z^{-n}(1+z)^{2n}\bigr) = \binom{2n}{n}$.
  - `succ_mul_constantTerm_catalanWalk` & `constantTerm_catalanWalk`: proves $(n+1)\,\mathrm{CT}_z(K_n) = \mathrm{CT}_z(F_n)$ and $(n+1) \mid \binom{2n}{n}$ purely from $\mathrm{CT}_z\bigl(\vartheta_z(z^{-n}(1+z)^{2n+1})\bigr) = 0$, identifying $\mathrm{CT}_z\bigl(z^{-n}(1-z)(1+z)^{2n}\bigr) = C_n = \mathrm{catalan}\;n$.
- **Division-Free Zeilberger Creative-Telescoping Certificate (`§2`):**
  - `zeilberger_centralBinom_coboundary` & `zeilberger_centralBinom_laurentDeriv`: proves over any `[CommRing R]`
    $$(n+1)\,F_{n+1}(z) - 2(2n+1)\,F_n(z) = \vartheta_z\!\Bigl(z^{-(n+1)}(z-1)(1+z)^{2n+1}\Bigr),$$
    deriving $(n+1)\binom{2n+2}{n+1} = 2(2n+1)\binom{2n}{n}$ (`centralBinom_recurrence_via_algebraicResidue`) directly from $\mathrm{Res}_{z=0}(d G_n) = 0$.

---

## 3. Constructive `StagedCut` Bounds & Binary-Splitting Compute Table

In `§3`, `piCatalanStagedCut : StagedCut` and `vol41CatalanStagedCut : StagedCut` (`algDegree N = 1`, `0 Real.*`, `0 Coev`) certify monotone lower sums and antitone geometric-tail upper brackets:
$$S_N^{(\pi)} \le S_M^{(\pi)} \le S_N^{(\pi)} + \frac{4}{4^{N+1}(2N+3)}, \qquad S_N^{(4_1)} \le S_M^{(4_1)} \le S_N^{(4_1)} + \frac{8}{3 \cdot 4^{N+1}(2N+3)^2} \qquad (M \ge N),$$
with `vol41CatalanStagedCut_isW2` preserving `StagedCut.IsW2HyperbolicClass` (`no_hom_w0_to_w2`) and `catalan_staged_cut_certified_precision` certifying $< 10^{-80}$ rational width at $N = 133$.

Using the Zeilberger step ratio $\frac{u_{n+1}}{u_n} = \frac{2n+1}{8(n+1)}$ in pure-integer binary splitting (`catalan_residue_period_compute_probe.py`):

| Stage $N$ | Terms | $\pi$ (`x=1/2`) Abs Err | $\pi$ `StagedCut` Width | $\pi$ Time | $\mathrm{Vol}(4_1)$ Abs Err | $\mathrm{Vol}(4_1)$ `StagedCut` Width | $\mathrm{Vol}(4_1)$ Time | Slow $\pi$ (`x=1`) Err | Kashaev $J_N(4_1)$ Err |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `10` | `11` | `6.714e-9` | `4.146e-8` | `21 μs` | `1.904e-10` | `1.202e-9` | `14 μs` | `0.3414` | `2.0416` |
| `30` | `31` | `1.369e-21` | `1.377e-20` | `28 μs` | `1.435e-23` | `1.457e-22` | `27 μs` | `0.2029` | `1.0151` |
| `67` | `68` | `2.273e-44` | `3.352e-43` | `56 μs` | `1.101e-46` | `1.631e-45` | `55 μs` | `0.1369` | `0.5665` |
| `133` | `134` | `1.521e-84` | `3.135e-83` | `102 μs` | `3.761e-87` | `7.770e-86` | `114 μs` | `0.0975` | `0.3338` |
| `415` | `416` | `4.631e-255` | `1.677e-253` | `388 μs` | `3.699e-258` | `1.342e-256` | `488 μs` | — | — |
