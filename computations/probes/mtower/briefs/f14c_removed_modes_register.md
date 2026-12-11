# F14c: binding from REMOVED modes (F15c's third escape): pre-registration (bean qou-5a9z)

Committed before any number is computed and before the Lean. Sibling F14, 2026-12-01. Owner rule
(#10604): *"formalize first.... only reduce fittings from here on out.. do not add"*.

## Object

This is F15c's set-up (`computations/probes/mtower/mx0b/f15c_result.md`, "What could escape", third bullet),
with the glue reading changed from added conductance to removed modes:
- Nucleon network: M = T_N, the colour ladder, with diagonal q + 1/q and off-diagonal −1, the same as F15c.
- Slots: production f per mode, F(X) = Σ_eigenvalues f(λ), with f(x) = h Σ_m ln(1 + x q^{−(2m+1)}).
  - So F(M) = h Σ_m ln det(1 + ε_m M), with ε_m = q^{−(2m+1)}: a sum of log-dets.
- Gluing removes modes. A glued pair (a, b) grounds (Dirichlet-clamps) one contact site in each nucleon:
  - site k_ab in a, and site k_ba in b;
  - grounding deletes that row and column.
  - A nucleus on K_A clamps, in nucleon a, the set D_a = {k_ab : b ≠ a}.
  - The clamped nucleus is block-diagonal: ⊕_a M restricted to the sites not in D_a.
- Removal energy:
  - E_rem(A) = Σ_a [F(M) − F(M with D_a deleted)].
  - Per level, by the Schur identity, F(M) − F(M_R) = h Σ_m [−ln det (Y_m)_{DD}], with Y_m = (1 + ε_m M)⁻¹.

## Orientation (both reported, neither chosen)

- Stretch / F15c orientation: B_str = F(nucleus) − Σ F(pieces) = −E_rem.
  - Under it, binding means added resistance, κ < 1.
- Vacuum (D) orientation: B_vac = +E_rem.

## Decisive inequalities (Lean first, then numerics)

- L1. Each level's removal term is ≥ 0 when 0 < Y ≤ 1 (since M ⪰ 0, Y = (1 + εM)⁻¹ ⪯ 1).
  - Proved in Lean for one and two clamped sites (|D| ≤ 2).
  - So E_rem ≥ 0 and B_str ≤ 0: removed modes can never give the stretch-rule binding (κ < 1).
  - For |D| = 3 (⁴He) the sign is checked numerically, not in Lean. It is reported as such.
- L2. Two clamps on one nucleon are super-additive: the excess is −ln(1 − r²) ≥ 0, with r = y_ij/√(y_ii y_jj).
- L3. Ratio algebra, with b the single-site removal energy and u the two-site excess:
  - Same contact site for every partner: E_rem(A) = A·b. That is sub-pairwise for A ≥ 3 (the pairwise sum is A(A−1)b).
  - Distinct sites: E_rem(3) = 3(2b + u) ≥ 3·E_rem(2), i.e. super-pairwise.

## Numerics (exact: mpmath 50 digits, no float64)

- Grid, as in F15c: N ∈ {2, 3, 4, 6}, and every assignment of contact sites per nucleon and partner, up to symmetry.
  - The assignment is a CHOICE. The whole grid is reported; no point is adopted.
- Reported per grid point:
  - E_rem(2), E_rem(3)/E_rem(2), E_rem(4)/E_rem(2);
  - u₃ = E(3) − 3E(2) and u₄ = E(4) − 6E(2) − 4u₃;
  - the grid's min and max of each ratio.
- Comparison only, not a target: AME ³H/²H 3.813, ⁴He/²H 12.72.
- Decision on "can removed modes give κ_k < 1 for ⁴He":
  - YES iff some grid point has B_str(⁴He) > 0;
  - NO iff B_str ≤ 0 on the whole grid.
  - L1 predicts NO, proved for |D| ≤ 2.
- Separately, in the vacuum orientation: reported whether the ⁴He/²H ratio reaches 12.72 anywhere on the grid.
  - A diagnostic only; reaching it selects nothing.
