# F15c result: one slot per mode on Kron-glued colour ladders

Owner directive (relayed by the M_tower lead): *"One slot per mode: Tr f over the eigenvalues
of an A-body operator … Start w/ what aligned to polylog/corpus/electrical networks"*.

- Pre-registration: `f15c_preregistration.md` (commit f4ff241fe, before any computation).
- Lean: `QOU/MassTheory/MTower/GluedModes.lean`. No `sorry`; standard axioms only.
- Probe: `f15c_glued_modes_probe.py` (mpmath, 50 digits); output `f15c_glued_modes_probe.out.txt`.

## Set-up

- **Nucleon network.** Each nucleon is the colour ladder `T_N`. By the square-strip theorem this
  is `tan θ` times the Dirichlet operator of the nucleon's own critical strip.
- **Gluing.** The `A` nucleons are glued pairwise on `K_A` by a coupler of conductance `c`, from
  site `k` of one nucleon to site `l` of the other. Where the coupler attaches (`k`, `l`) and its
  conductance `c` are CHOICES.
- **Slots and binding.** The slots are the eigenmodes of the glued operator `L_A`, with the
  production `f` applied per mode. The binding is `B(A) = Tr f(L_A) − A Tr f(T_N)`.

## Verdicts

| Hypothesis | Verdict | Evidence |
|---|---|---|
| G1, same-site glue (`k = l`, or any coupler `C` in the form `I ⊗ M + Lap(K_A) ⊗ C`) | **No escape, for every nucleon network, coupler and scale.** | Lean `det_blockDiag_sub_J`, `det_glued_level`: `det(1 + εL_A) = det(1 + εM) · det(1 + ε(M + A C))^{A−1}`. Lean `det_rank_one` handles a single-site coupler. |
| G2, cross-site glue (`k ≠ l`, strands crossing) | **No escape on the whole pre-registered grid.** | Exact probe; every cross-site `u₃ < 0`; maximum ratios on the next lines. |
| G3, new low modes from closed loops (⁴He) | **None.** | Gluing adds a positive semidefinite term, so every eigenvalue weakly rises (Weyl/Loewner). A loop can only raise modes. |

**G1 in detail.** For a single-site coupler, each level contributes
`B(A) = (A − 1) ln(1 + A c w)`, with `w = ε((1 + εM)⁻¹)ₖₖ > 0`. This is exactly Construction B's
form, so `B(3) < 3 B(2)` and `B(4) < 6 B(2)` (`ContactSpectralFunctional.lean`,
`tsum_triangle_sub_pairwise`, `tsum_tetra_sub_pairwise`). For a general PSD coupler `C`, each
level contributes `(A − 1) Σ_j ln(1 + A μ_j)`, which is again concave in `A`.

**G2 in detail.** The grid is `N ∈ {2,3,4,6}`, all pairs `k ≤ l`, and
`c ∈ {10⁻³, …, 10²}`; that is 240 configurations. Over the WHOLE grid the largest
`B(3)/B(2)` is **2.99968** and the largest `B(4)/B(2)` is **5.99872**. Both maxima come from the
smallest coupling, `c = 10⁻³`, where the ratios approach the pairwise values 3 and 6 from below.
The four-body part `u₄` changes sign at large `c`. Measured (AME): `³H/²H = 3.813`,
`⁴He/²H = 12.72`.

## Why: log det is submodular

Argued, not in Lean. Each slot level is `S ↦ ln det(X + Σ_{e∈S} G_e)`, where each pair's glue
`G_e` is positive semidefinite. This function is submodular in the set `S` of glued pairs: the
gain from adding `G_e` is `ln det(1 + Y^{−1/2} G_e Y^{−1/2})`, and it shrinks as `Y` grows.
Therefore `B(K_A) ≤ Σ_{pairs} B(pair)` for ANY positive semidefinite pairwise glue, wherever it
attaches and even if it differs from pair to pair.

So "one slot per mode" with a log-det (polylog) slot function on a glued electrical network is
sub-pairwise in general. The data need super-pairwise binding.

## What could escape (for the lead; nothing pursued)

- A glue that is **not positive semidefinite**: negative or gauge shunts, or a signed coupler such
  as the TL sign `e′ = −e`. Submodularity then fails, and so does the Loewner argument.
- A slot function that is **not a log-det**, i.e. convex in the spectrum.
- Binding read from **removed modes**, not added ones: for example Dirichlet conditions created
  by the glue (a Schur complement onto the unglued sites), which lowers rather than raises.

## Under the owner rule of 2026-12-01 (#10604)

The rule, verbatim: *"formalize first.... only reduce fittings from here on out.. do not add"*.

- **Formalisation.** The gluing and its spectrum split are in Lean (`det_blockDiag_sub_J`,
  `det_glued_level`, `det_rank_one`). The block Sylvester identity is the Schur-complement form
  of the shift. In this front the exact probe ran before the Lean was written; the
  pre-registration came before both. The cross-site sub-pairwise bound (submodularity of
  log det) is argued, not in Lean.
- **Attachment points.** They are NOT derived from the coupler word. They are reported as a
  CHOICE and swept as a grid, and no point is adopted. The verdict is a negative over the whole
  grid, so no fitted or selected quantity is added.
