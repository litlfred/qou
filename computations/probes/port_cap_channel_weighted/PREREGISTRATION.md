# Preregistration: channel-weighted port-cap occupancy (bean qou-6ldx)

Committed before the probe exists or runs. Date 2026-12-13. Owner ask (thread "Derive weak-mixing
running period"): *"explore: on the port cap, the equal-bond-energy premise is false … min(1, 3/d) is an
average, not a derived occupancy."* Scope (a). Nothing is wired; a Conditional row needs the owner.

## Literature

- Fractional b-matching: the LP `max Σ w_e x_e, Σ_{e∋v} x_e ≤ b_v, 0 ≤ x_e ≤ 1` has a half-integral
  optimal vertex (Schrijver 2003, *Combinatorial Optimization*, Thm 31.1 and ch. 30–31). The optimal
  VALUE is unique even when the optimal face is not.
- Prior corpus work: `docs/audits/2026-12-07-port-cap-spectral-measure.md` (P1, P2, P3; `min(1, 3/d)` is the
  occupancy only under P3, the geometric-mean edge rule is not a joint occupancy);
  `docs/audits/2026-12-13-charge-symmetry-bridge-and-port-cap-p3.md` (P3 fails when bond energies differ).

## Model (derived, P3 dropped)

Keep P1 (one strand pair per bond, three pairs per nucleon) and P2 (energy minimisation, owner ruling
2026-11-22). Drop P3. A placement is a set of bonds with at most 3 per nucleon. Its energy is
`−Σ_e w_e`. The ground-state energy is the max-weight b-matching value with `b_v = 3`.

Bond weights are production's own, so nothing new is chosen: on the production FCC cluster with the
mirror placement (`min(Z, N)` protons on the preferred sites), an unlike bond weighs `b_pair`, a like
bond `b_pair · w_like_ratio` (`TetrahedralSimplicialEvaluator`).

Arms (edge term only; face, tetrahedron and hinge cells keep production caps):

- **G** production: `Σ_e w_e √(c_u c_v)`, `c = min(1, 3/deg)`.
- **LP** fractional ground state: optimal value of the LP above.
- **ILP** integral ground state (an actual placement): the integer optimum. `ILP ≤ LP`.
- **M** min rule `Σ_e w_e min(c_u, c_v)` (largest uniform-occupancy edge rule; reference only).

Secondary arm **C** (a reading, labelled): Dec 3 isospin channel weights for the ruled letter V(2)³ with
like = `w₁`, unlike = `(w₀ + w₁)/2` (unpolarised T_z = 0 pair). Reported, never preferred.

## Nuclides (fixed now)

⁴He, ¹²C, ¹⁶O, ⁴⁰Ca, ⁵⁶Fe, ¹²⁰Sn, ²⁰⁸Pb, ²³⁸U, plus the mirror pair ¹³C / ¹³N (checks the arm is
charge symmetric).

## Expectations (stated before running)

- E1 ⁴He: LP = ILP = G = M (K₄, every cap 1).
- E2 LP ≥ ILP for every nuclide; equality expected for most (half-integral vertices can exceed).
- E3 Direction: `w_like_ratio < 1` would make LP prefer unlike bonds; LP vs G sign is not predicted.
- E4 Mirror pair: every arm gives the same edge term for ¹³C and ¹³N.

## Outputs and precision

Edge sums in MeV and the change in `b_pred_belt_occ_MeV` relative to production. AME2020 binding appears
only as a comparison column; no arm is selected by its error. The LP is solved in HiGHS (float) only to
find a candidate primal and dual; the reported values are certified exactly: the primal is rounded to
half-integers and checked feasible in exact arithmetic, the objective is evaluated in mpmath at 50 dps,
and the duality gap is checked with the duals recovered in exact form. If certification fails for a
nuclide, that row is reported as uncertified, not as a value. LP duals (vertex prices `y_v`, edge prices
`z_e`, active sets) are emitted in the witness.
