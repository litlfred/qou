# Large-A missing-bond stiffness of the FCC lattice (gap 1): closed form

2026-12-15. Preregistration: [PREREGISTRATION.md](PREREGISTRATION.md) (written before every run; amendment 1 before the finer grids).
Diagnostic and derivation only: no measured value, nothing fitted, nothing wired.

## Result

Deform the drop as PR 14459 does: r(x) = R(1 − α²/5 + α P₂(u·x)), u the deformation axis, α = α₂.
Let F be the offset-averaged FCC missing-bond count. Then, as A → ∞,

  **κ(u) = F''(0)/F(0) = 4/5 + (39/64)(u_x⁴ + u_y⁴ + u_z⁴ − 3/5)**

| axis | κ exact | decimal |
|---|---|---|
| ⟨100⟩ | 167/160 | 1.0438 |
| ⟨110⟩ | 473/640 | 0.7391 |
| ⟨111⟩ | 51/80 | 0.6375 |
| any degree-4 orientation average (Lebedev-26 included) | 4/5 | 0.8 |

⟨111⟩ is softer than ⟨100⟩ by 39 % (ratio 102/167). Δ = (κ⟨111⟩ − κ⟨100⟩)/κ_avg = −65/128 = −0.508.
For a volume-preserving spheroid instead of the Legendre shape: κ = 4/5 + (3/16)(Σu⁴ − 3/5), so the
anisotropy depends on the shape family at order α² (the first variation of an anisotropic F at the ball is not zero
on ℓ = 4, and the two families differ there).

## Proof outline (each step is either classical or a finite computation)

1. **Offset average = covariogram.** For a fixed body Ω and the lattice shifted by a uniform offset,
   E[#{x ∈ Ω : x + e ∉ Ω}] = n·vol(Ω ∖ (Ω − e)) exactly (n = site density).
2. **Covariogram slope = shadow area** (Matheron): vol(Ω ∖ (Ω − e)) = |e|·P(Ω, ê) + O(|e|³/R) for smooth convex Ω.
   So F = n Σ_{12 e} |e| P(Ω, ê) (1 + O(A^{−2/3})), and the ±e pairs give F ∝ Σ over the 6 NN axes d of P(Ω, d).
   (Equivalently F = ∫_∂Ω h(ν) dA with h(ν) = ½Σ_e |e·ν|, the broken-bond surface energy, Cauchy's formula.)
3. **Shadow area to second order.** The support function of the drop is h = R(1 + φ + ½|∇φ|²) + O(α³),
   φ = a₀ + αP₂(u·ν). The shadow on d⊥ has area ½∮(h² − h_θ²)dθ over the great circle ⊥ d, giving
   P(d)/πR² = 1 − (3/160)(195c⁴ − 190c² + 3)α² + (first-order term −P₂(c)α), with c = u·d.
4. **Sum over the 6 FCC axes.** Σ_d P₂(u·d) = 0 (the axes form a 2-design), so the linear term vanishes for every u.
   Σ_d c⁴ = 6/5 − ½(Σu_i⁴ − 3/5), and the quadratic term gives the boxed formula. This is a polynomial identity in u
   (checked with sympy: [symbolic_check.py](symbolic_check.py)).
5. **Orientation average.** κ is linear in h and the normalisation F(0) is rotation invariant, so averaging the axis
   over SO(3) gives the isotropic value 4/5 (Bohr–Wheeler) for any surface energy h.

## Checks (preregistered)

- **C1, continuum, independent route** ([continuum_check.py](continuum_check.py)): direct surface integral ∫Σ_d|d·N| on the deformed surface,
  Richardson second difference. |κ_num − κ_pred| ≤ 2·10⁻⁵ on all three axes, both shape families. **Pass.**
- **C2, lattice, fixed shape** ([lattice_check.py](lattice_check.py), [lattice-k8.out.txt](lattice-k8.out.txt), [lattice-k12.out.txt](lattice-k12.out.txt)), against the continuum κ at
  the same α = 0.1 (1.0028 / 0.7283 / 0.6261):

| R (A) | grid | ⟨100⟩ | ⟨110⟩ | ⟨111⟩ |
|---|---|---|---|---|
| 24 (≈29 000) | 4³ | 0.977 | 0.801 | 0.518 |
| 24 | 8³ | 1.023 | 0.709 | 0.680 |
| 24 | 12³ | 1.002 | 0.722 | 0.650 |
| 32 (≈69 000) | 8³ | 1.011 | 0.730 | 0.634 |

  Errors at R = 24, 12³: ≤ 0.024; at R = 32, 8³: ≤ 0.008. Ordering ⟨100⟩ > ⟨110⟩ > ⟨111⟩ holds. **Pass.**
  The residual falls with the grid, so it is cubature noise, as PR 14459's addendum 2 found.

## Against PR 14459 (raw count, 8³, rank-selected A = 150, 166, 238)

Read the continuum curve with the probe's own fit (quadratic + cubic over β ∈ [−0.25, 0.30], [probe_window_fit.py](probe_window_fit.py)):
κ⟨100⟩ 0.960, ⟨110⟩ 0.715, ⟨111⟩ 0.609, Lebedev-26 0.757, Δ = −0.46 (the fit window pulls each κ down by
≈ 0.03–0.08 from the α → 0 value). The probe has ⟨100⟩ 1.02 / 1.04 / 1.10, ⟨111⟩ 0.86 / 0.64 / 0.91,
average 0.87 / 0.89 / 1.04, Δ −0.19 / −0.45 / −0.17. Sign and ordering agree at every A; A = 166 matches the limit;
A = 150 and 238 sit 0.1–0.3 high, which the C2 grid study attributes to the 512-point cubature and the rank
selection at A ≈ 200, not to the limit.

## The smooth C₂(A) this gives

d²E/dα₂² = κ(u)·E_s(A) − (2/5)·E_C(A), with E_s(A) the undeformed surface energy. Orientation-averaged this is
exactly Bohr–Wheeler, (4/5)E_s − (2/5)E_C. For a drop locked to one lattice axis, the cheapest axis is ⟨111⟩:
C₂ = (51/80)E_s − (2/5)E_C. The Coulomb half matches the site sum (κ_C −0.41 to −0.42 against −0.40).
Which reading arm_4 should use (orientation average, or locked to ⟨111⟩) is a model choice for the owner; nothing is wired.

## Literature

Matheron (covariogram derivative = projection area; Random Sets and Integral Geometry, 1975); Bianchi's covariogram
survey; the broken-bond surface energy γ(ν) ∝ Σ|e·ν| of Mackenzie–Moore–Nicholas (1962) and Herring (1951);
lattice-to-continuum surface energy, e.g. arXiv:1201.0712; Bohr–Wheeler 1939 for the isotropic 4/5. A search did not
find the closed-form anisotropic quadrupole stiffness 4/5 + (39/64)K₄(u) stated; treat that as unconfirmed novelty.

## Derivations added after the first report (2026-12-15, owner: "formalize first")

**Shape family.** About the ball the first variation of F at fixed volume has a P₄ part, so a second-order
P₄ content e₄ of the shape (r ⊃ R e₄ α² P₄(u·x)) enters F at order α²:
κ(u) = 4/5 + ((39 − 35 e₄)/64) K₄(u). Bohr–Wheeler is e₄ = 0; the spheroid is e₄ = 27/35 (from
P₂² = (18/35)P₄ + (2/7)P₂ + 1/5), giving 3/16; the stiffness is isotropic only at e₄ = 39/35. A second-order P₂
content drops out for every axis (the six axes are a 2-design). So the anisotropy about the ball is not forced
by the lattice alone: it is a property of the lattice together with the chosen shape family.

**Wulff shape.** The Wulff shape of h(ν) = Σ_d |d·ν| is the zonotope W = Σ_d [−d, d], the truncated octahedron.
For det T = 1, P(TW, d) ∝ Σ_{i<j} |det(g_i, g_j, T⁻¹ g_d)|. Under the stretch e^{α} along u, e^{−α/2} across,
the smooth part of the first variation vanishes (stationarity of W) and 42 of the 90 triples are tangent, leaving a
cusp: F(T_α W)/F(W) = 1 + s(u)|α| + O(α²), s = 3/8, 1/4, 1/4 (⟨100⟩, ⟨110⟩, ⟨111⟩; ⟨123⟩ gives 9/28).
Exact integer check [wulff_exact.py](wulff_exact.py), float cross-check [wulff_float_check.py](wulff_float_check.py).
So about its true large-A equilibrium the missing-bond functional has no quadratic stiffness: small stretches cost
at first order.

## Lean (ring-first)

`QOU/Nuclear/FCCMissingBondStiffness.lean`: `shadow_jet`; for any `CircleMean` `shadow_b0/b1/b2`,
`shadow_P2_content`, `shadow_P4_content`; `six_axis_linear/quadratic/P4`; `stiffness_closed_form`;
`spheroid_P4_content`, `spheroid_coefficient`, `stiffness_axes`, `lebedev26_average`; `wulff_sphere_value`,
`wulff_smooth_part`, `wulff_cusp` (integer sums by `decide`). Archimedean step (T3):
`QOU/Transcendental/Nuclear/FCCMissingBondStiffness.lean`, `circle_quartic_integral`. Lean-direct: 0 sorry,
axioms propext, Classical.choice, Quot.sound. Cited, not formalised: Matheron's covariogram identity, Cauchy's planar
area with the second-order support function, the zonotope projection formula, and the one-sided derivative of |·|.
