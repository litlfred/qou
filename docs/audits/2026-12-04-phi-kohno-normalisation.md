# Φ (08a2, germ route): the Kohno form `dx/y` has the same `2π` period share as `dq/q`

Date: 2026-12-04. Bean `qou-l4t2`, epic 08a2. Exploration only: no instance of
`GermPeriodShare`, no term of it, no core definition, axiom or master parameter changed,
nothing wired into compute. Follows the open bullet **"Which form"** of
`docs/audits/2026-12-04-phi-germ-route-step.md` (branch `claude/phi-germ-route-2026-12-04`).

## Question

`PhiVanishingCyclePeriod.lean` shows the π of the Φ equation is the period `2πi` of `dq/q`
(Tate cusp, `G_m`). The germ route's own form is the Kohno/Legendre `α = ½` integrand
`f^{−1/2} dx = dx/y` on `y² = x(x−1)(x−λ)`. Does its vanishing-cycle period carry the same `2π`,
or a different factor (residue `1/√(−1)`, the double cover's `2`, the KZ `ħ = 1/(2πi)`)?

## Answer

**Same norm, different phase.** `∮ dx/y = ε⁻¹ · ∮ dq/q = 2πi/ε = ±2π`, with `ε² = −1` the branch
of `√(x−1)` at the node. So `‖∮ dx/y‖ = 2π = ‖∮ dq/q‖`; the two differ by the unit `1/√(−1)`
(Clemens' residue), which has norm `1`. Over `g` vanishing cycles the total has norm `π · 2g`,
exactly as for `dq/q`, so the `G_m` cancellation in the Φ equation (which uses norms) is
unchanged when `dx/y` replaces `dq/q`.

- **The double cover's `2`** does not appear in `dx/y`. The Legendre nodal fibre
  `y² = x²(x−1)` is the Tate cusp `y² + xy = x³` after the Weierstrass change
  `(x, y) ↦ (u²x, u³(y + x/2))` with `u = 2ε`, `|u| = 2`. That `|u|` cancels the `2` of
  `dx/(2y)`. The `2` does appear in the Legendre *invariant differential* `dx/(2y)`
  (Silverman's normalisation), whose period is `πi/ε`, norm **π**, half of `dq/q`. So "which
  form" matters by exactly a factor 2 between `dx/y` (Kohno's integrand: `2π`) and `dx/(2y)`
  (invariant differential of the Legendre model: `π`). The Tate invariant differential
  `dx/(2y + x)` is `dt/t` (`TateCurveCusp.cusp_invariant_differential`): `2π`.
- **The KZ `ħ = 1/(2πi)`** is a normalisation of the coupling, not of the form:
  `∮ ħ · dq/q = 1`. Under that convention the whole `2πi` moves into `ħ`; it does not change
  the `dx/y` vs `dq/q` comparison.

Nothing here chooses between readings by numerical agreement; each statement is an identity.

## Literature

- C. H. Clemens, *A Scrapbook of Complex Curve Theory* (1980), Ch. 2: the period of a form over
  the vanishing cycle of a node is `2πi` times its residue. Here the residue of
  `dx/(x√(x−1))` at `x = 0` is `1/√(−1)`.
- J. Silverman, *The Arithmetic of Elliptic Curves*, GTM 106, III.1: Legendre form; invariant
  differential `dx/(2y + a₁x + a₃)`; under `x = u²x′ + r`, `y = u³y′ + …`, `ω = u⁻¹ω′`.
- J. Silverman, *Advanced Topics in the Arithmetic of Elliptic Curves*, GTM 151, Ch. V: Tate
  curve; nodal fibre parametrised by `G_m`, `ω ↦ dt/t`.
- T. Kohno, *Monodromy representations of braid groups and Yang–Baxter equations*, Ann. Inst.
  Fourier 37 (1987) 139–160: Burau at `e^{2πiα}` is the monodromy of `∫ ∏(x − zᵢ)^{−α} dx`;
  `α = ½` gives `dx/y`.
- V. G. Drinfeld, *On quasitriangular quasi-Hopf algebras and a group closely connected with
  Gal(Q̄/Q)*, Leningrad Math. J. 2 (1991) 829–860: KZ connection with `ħ/(2πi)`, monodromy
  `exp(ħ t)`.
- Classical check: `∫_0^λ dx/√(x(x−1)(x−λ)) → π` as `λ → 0` (integrand real on `(0, λ)`), so
  the closed vanishing cycle gives `2π`, real; agrees with `2πi/ε` at `ε = i`.

Corpus grep (folio/, docs/, lean/QOU): no existing `dx/y` residue or period lemma. Reused:
`GmPeriod.gm_period`, `TateCurveCusp.cuspX/cuspY` (for the Weierstrass isomorphism).

## Result (Lean)

File: `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/PhiKohnoNormalisation.lean`
(namespace `QOU.Archimedean.PhiKohnoNormalisation`). Sorry-free; axioms `propext`,
`Classical.choice`, `Quot.sound` only (checked with `#print axioms` in a scratch copy, lean-direct).

Algebraic (any commutative ring with `ε² = −1`):
1. `legendreCusp_on_curve`: `x(t) = −4t/(1−t)²`, `y(t) = −4εt(1+t)/(1−t)³` satisfy
   `y² = x²(x−1)`.
2. `legendreCusp_dx_over_y`: `y = ε · t · x′`, i.e. `dx/y = ε⁻¹ dt/t`;
   `legendreXDeriv_quotient_rule`: `x′` is the quotient-rule derivative.
3. `legendreX_eq_tate`, `legendreY_eq_tate`: `x = (2ε)²x_T`, `2y = (2ε)³(2y_T + x_T)`.

Analytic (`ℂ`):
4. `hasDerivAt_legendreXC`: `x′` is the derivative of `x` for `t ≠ 1`.
5. `legendreForm_eq_on_circle`, `legendrePeriod_eq`: `∮_{|t|=½} x′/y dt = 2πi/ε`;
   `legendrePeriod_I = 2π`, `legendrePeriod_neg_I = −2π`.
6. `legendrePeriod_eq_gm`: `∮ dx/y = ε⁻¹ ∮_{|q|=1} dq/q`; `norm_factor`: `‖ε⁻¹‖ = 1`;
   `norm_legendrePeriod_eq_norm_gm`: equal norms `2π`; `legendrePeriod_ne_gm`: not equal as
   complex numbers.
7. `invariantPeriod_eq`, `norm_invariantPeriod`: `∮ dx/(2y) = πi/ε`, norm `π`.
8. `kohnoPeriodSum`, `norm_kohnoPeriodSum`, `norm_kohnoPeriodSum_eq_gm`: `g` cycles, norm
   `π · 2g`, same as `dq/q`.
9. `kz_normalised_period`: `∮ (1/(2πi)) dq/q = 1`.

## What is still open

- **Which differential Φ's `μ₁` reads.** If the germ's form is Kohno's `dx/y` (or the Tate
  `dx/(2y+x)`), the `2π` share is as in `PhiVanishingCyclePeriod`. If it is the Legendre
  invariant differential `dx/(2y)`, the share is `π` and the cycle count in
  `phi_equation_iff_four` would change (the `a₀` side keeps its `2π`). Which one is canonical is not decided here and must
  not be decided by which count matches.
- **Phase.** The Φ equation uses norms, so the phase `ε⁻¹` drops out. Whether the phase
  (real `±2π` vs imaginary `2πi`) carries meaning for the germ (e.g. orientation, sign of
  `Aut(G_m)`) is not examined.
- **Away from `λ = 0` / `α ≠ ½`.** Only the nodal fibre is treated. The full family period
  `2π·F(½,½;1;λ)` and the twisted `α ≠ ½` periods (Kohno) are not formalised.
- The identification of the degeneration with Bring's maximal degeneration (`g = 4`) stays
  open, as before.
