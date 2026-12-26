# What the Z/5 single-step charge rule leaves free in F10's charged-lepton generator

Conditional on the per-generation Z/5 premise (generation n carries charge n·u, u a unit of Z/5;
awaiting Carl's decision). No data is used anywhere below.

## Setting (main, 2026-12-25)
F10: U_PMNS = U_e^† U_TBM, U_e = (I+K_e)(I−K_e)^{-1}, K_e skew-Hermitian with entries
d_1,d_2,d_3 (diagonal), z_12, z_13, z_23 in R[i].

## 1. What the rule fixes
Charges u, 2u, 3u. Differences: q_2−q_1 = q_3−q_2 = u, q_3−q_1 = 2u, q_i−q_i = 0.
A single non-zero step s ∈ {±u} allows exactly the edges 12 and 23 (2u ≠ ±u and 0 ≠ ±u in Z/5).
So the rule forces d_1 = d_2 = d_3 = 0 and z_13 = 0, and nothing else.
(Lean for this already exists on claude/strong-cp-flux-premise-2026-12-25:
`linking_number_charges_are_three_plus_one`, `selection_supported_im_det_zero`; not duplicated.)

## 2. What stays free: four real parameters
The supported set is {(z_12, z_23) : z_12, z_23 ∈ R[i]}, i.e. |z_12|, arg z_12, |z_23|, arg z_23.
The rule is a support condition, so it is invariant under every rescaling (z_12, z_23) ↦ (λ z_12, μ z_23),
λ, μ ≠ 0, in particular under every diagonal rephasing K ↦ D K D^†, D = diag(e^{iα_1}, e^{iα_2}, e^{iα_3}),
which sends z_12 ↦ e^{i(α_1−α_2)} z_12, z_23 ↦ e^{i(α_2−α_3)} z_23. It cannot fix any modulus or phase.

None of the four is unphysical. Cayley commutes with conjugation: U_e(DKD^†) = D U_e D^†, so
U_PMNS ↦ D U_e^† D^† U_TBM. The left D is a charged-lepton rephasing and drops out. The right D^†
would drop out only if D^† U_TBM = U_TBM D' with D' diagonal. Comparing entries, d_i U_ij = U_ij d'_j
for every non-zero entry U_ij. The non-zero pattern of U_TBM (only the (e,3) entry vanishes) is a
connected bipartite graph on rows and columns, so all d_i and d'_j agree: D is scalar. So both phases
of K_e are physical for the PMNS matrix, and the count of free real parameters under the rule is 4.

## 3. What main uses to fix them (all assignments, none from the charge rule)
From the F10 row and `F9F10BringDiscreteBitsAndOrientationLock` / `F9F10SkewCayleyAndOctantSymmetryBridge`:
- |z_12| = a_e = h/[2]_q (the "[2]_q-normalised step", shared with F3/F9);
- arg z_12 = −2π/5, written Re z_12 = a_e c_5 with 4c_5² + 2c_5 = 1 and Im z_12 < 0 (Bring C_5 phase);
- z_23 real, so arg z_23 ∈ {0, π}: the sign ε_23;
- |z_23| = c_e = h/(2[2]_q[3]_q) or h/([2]_q[3]_q), tied to the ribbon framing k_e ∈ {0, +1}.
The pair (k_e, ε_23) is reduced on main to the two anti-correlated branches by matching the reactor
angle (`f9_f10_reactor_coupling_ribbon_vs_octant_dichotomy`), which is a choice by the miss; see
docs/audits/2026-12-25-f9-f10-discrete-bits-miss-audit.md.

## 4. Two exact remarks the rule does give
(a) One spurion, one coupling. Both allowed edges carry the same Z/5 charge u, so a single spurion of
charge u serves both: z_12 = y_12 φ, z_23 = y_23 φ. The ratio z_23/z_12 = y_23/y_12 is therefore a pure
coupling ratio, untouched by the charge rule. A universal coupling (y_12 = y_23) would force z_12 = z_23,
which main's assignment violates in both modulus (ratio 1/(2[3]_q) or 1/[3]_q) and phase.
(b) Main's relative phase is exactly one Z/5 step: arg(z_23/z_12) = +2π/5 (mod the sign ε_23, which adds π).
The Z/5 rephasing D_u = diag(ζ^u, ζ^{2u}, ζ^{3u}), ζ = e^{2πi/5}, multiplies both entries by the same ζ^{−u},
so it preserves the relative phase but, by §2, moves the point physically. So the rule is compatible with
a relative phase of 2π/5 but does not select it: any relative phase is allowed.

## Verdict
Under the Z/5 premise, F10's charged-lepton generator has 4 real parameters free (two moduli, two phases),
all physical. Nothing on main derives any of them: the moduli and the C_5 phase are named assignments,
and the binary (k_e, ε_23) is chosen by the reactor angle. The charge rule explains the tridiagonal shape
only.

## 5. Relative phase: no symmetry on main can fix it (Lean: QOU/StandardModel/F10ChargeRuleFreedom.lean)
Let w = z_23 · conj(z_12), the relative-phase invariant.
- Every common rephasing by a unit u (|u|² = 1), including the Z/5 charge rephasing, fixes w
  (`relInv_unit_rephase`).
- Generation reversal 1 ↔ 3 preserves the single-step support (it is charge conjugation n·u ↦ −n·u up
  to a shift) and fixes w (`relInv_reverse`).
- Complex conjugation (the CP / N32 deck involution) sends w to conj w (`relInv_conj`), and its fixed
  values are the real w, i.e. relative phase 0 or π (`gconj_fixed_iff`).
So the only relative phases any combination of these can single out are 0 and π. Main's point has
Im w = −c_1 a_2 ≠ 0 (`main_point_relInv_not_real`), so no such symmetry selects it. C_5 cannot act on the
three generations by permutations, so it enters only through the common rephasing, which fixes w.
Remark (checked numerically, not in Lean): relative phase 0 or π still allows CP violation, because the
common phase is physical through U_TBM. One spurion with real couplings gives exactly that family
(z_12 = y_12 φ, z_23 = y_23 φ), which excludes main's assignment (z_12 complex, z_23 real).
