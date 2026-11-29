# Audit: `qou-m3tr` & `qou-yslf` — Combinatorial Surfaces, Barycentric Refinement, and Branched-Cover Pullback

- **Date:** 2026-11-28
- **Beans:** `qou-m3tr`, `qou-yslf` (parent `qou-qhcr`, which remains open on axiom-level map selection; split-out backup beans `qou-0nr6` and `qou-gu23`)
- **Authoritative Lean Module:** `folio/quantum-observable-universe/lean/QOU/BringsSurface/EquivariantSurfaceAndBranchedPullback.lean` (wired into `folio/quantum-observable-universe/lean/QOU.lean`)
- **Verification Status:** `0 sorry`, standard 3 axioms (`[propext, Classical.choice, Quot.sound]`), `0` custom axioms, `0` `native_decide`, `0` `Real.*` / analytic imports (`transcendental-boundary-audit.py --check` clean).

---

## 1. Executive Summary

Prior to this tranche, the combinatorial Riemann–Hurwitz / Bring-surface M3 stack (`MathlibExt/CombinatorialMapQuotient.lean`, `CombinatorialMapEuler.lean`, `MapGenusNonneg.lean`, `VoltageLift.lean`, `BraidKnotOctonion/GenusFourFromEquivariantMap.lean`, `A5LeastHyperbolicChi.lean`, `A5VoltageMapChi.lean`, and `QOU/BringsSurface/BringMapChain.lean`) left four concrete combinatorial items open across `qou-m3tr` and `qou-yslf`:

1. **Packaged Surface & Unconditional `hY` Quotient Closure (`qou-m3tr` Steps 1–2):** The map primitives lived as scattered lemmas on bare `Perm D` pairs rather than a closed `OrientableCombinatorialSurface` structure closed under edge-free group quotients.
2. **Barycentric / Flag Triangulation Subdivision & `BringMapChain.lean:56–58`'s `A₅`-Face-Stabiliser Obstruction (`qou-yslf` + `qou-m3tr` 2026-11-27 note):** On Bring's 120-dart `{5, 4}` map (`BringMapChain.Dart = Perm (Fin 5)`), pentagonal face stabilisers have order `5` inside `A₅ ≤ S₅`, so neither `A₅` nor `S₅` acts freely on the 24 pentagonal faces, preventing `chi_le_neg_six_of_A5_map` and `chi_eq_neg_six_of_equivariant_map` from instantiating on `BringMapChain`.
3. **Voltage-Lift Face-Freeness Criterion (`VoltageLift.lean:43`):** Proving that `G` acts freely on lifted faces if and only if the voltage product around every base face loop is `1` (the combinatorial meaning of placing every branch value at a base vertex).
4. **Voltage-Lift Connectedness Criterion (`VoltageLift.lean:45`) & Concrete `(2, 4, 5)` Base-Sphere Pullback:** Proving that a voltage lift over a connected base map is connected if and only if its monodromy subgroup equals `G`, and exhibiting Bring's `240`-triangle `(2, 4, 5)` tessellation explicitly as the voltage pullback of the 2-triangle pillowcase triangulation of `S²`.

All four items are now **100% formally proved (`0 sorry`)** in `QOU.BringsSurface.EquivariantSurfaceAndBranchedPullback`.

---

## 2. Proved Theorems in `EquivariantSurfaceAndBranchedPullback.lean`

### 2.1 `OrientableCombinatorialSurface` and Quotient Closure (`qou-m3tr`)
- `OrientableCombinatorialSurface D`: packages `(nonempty_dart, sigma, alpha, alpha_involution, alpha_fixedPointFree, connected)` with `num_vertices`, `num_edges`, `num_faces`, `euler_char`, and arithmetic `genus : ℕ := ((2 - euler_char) / 2).toNat` (no `Classical.choose`).
- `card_darts_eq_two_mul_edges`, `euler_char_even`, `euler_char_le_two`, `euler_char_eq_two_sub_two_genus` (`χ = 2 - 2g`), and `genus_unique`.
- `quotient_surface`: whenever `G` acts equivariantly and freely on edges (`Cycles M.alpha`), `D / G` is again an `OrientableCombinatorialSurface (orbitRel.Quotient G D)`.
- `quotient_orbit_euler_eq`: proves `|V/G| - |E/G| + |F/G| = 2 - 2 * (M.quotient_surface ...).genus`, discharging `hY` unconditionally.

### 2.2 Barycentric / Flag Chamber Triangulation (`qou-yslf`)
On `BaryDart D := D × Bool × Fin 3` (`6|D|` oriented darts = `2|D|` triangular chambers of opposite mirror parity `Bool`, each with 3 sides `Fin 3`):
- `bary_vertices_equiv` & `numCycles_bary_sigma`: `Cycles (bary_sigma σ α) ≃ Cycles σ ⊕ Cycles α ⊕ Cycles (σ * α)` (`|V'| = |V| + |E| + |F|`), proved cleanly by conjugating `bary_sigma σ α` via `vef_equiv` into `Perm.sumCongr (double_step σ) (Perm.sumCongr (double_step α) (double_step (σ * α).symm))`.
- `bary_edges_equiv` & `numCycles_bary_alpha`: `Cycles (bary_alpha σ α) ≃ D × Fin 3` (`|E'| = 3|D|`).
- `bary_faces_equiv` & `numCycles_bary_faces`: `Cycles (bary_sigma σ α * bary_alpha σ α) ≃ D × Bool` (`|F'| = 2|D|`, every face a triangle).
- `barycentric_euler_eq` & `barycentric_surface_euler_char`: `χ(Bary(D, σ, α)) = (|V| + |E| + |F|) - 3|D| + 2|D| = |V| - |E| + |F| = χ(D, σ, α)`.
- `barycentric_orbits_eq`: `orbits (bary_sigma σ α) (bary_alpha σ α) = orbits σ α` (exact component-count invariance).
- `bary_alpha_no_inversion`, `bary_edges_free`, `bary_faces_free`, `bary_vertices_cyclic`: because `bary_alpha` negates the chamber bit `Bool` on every edge while orientation-preserving `G` fixes `Bool`, no `g : G` can ever invert an edge; consequently any dart-free action on `D` becomes **strictly free on all `3|D|` edges and all `2|D|` faces** of `BaryDart D`, with cyclic vertex stabilisers.

### 2.3 Branched-Cover Voltage Pullback Criteria (`qou-yslf` / `VoltageLift`)
- `liftPerm_mul`: `liftPerm σ νσ * liftPerm α να = liftPerm (σ * α) (fun x => να x * νσ (α x))`.
- `lift_cycles_free_iff_trivial_path_voltage`: exact `↔` equivalence between free `G`-action on lifted cycles and trivial `path_voltage` around closed base walks.
- `orbits_liftPerm_eq_one_iff_monodromy_eq_top`: exact `↔` equivalence between connectedness of the lifted map and `monodromy_subgroup σ α νσ να x₀ = ⊤`.
- `chi_le_neg_six_of_A5_branched_pullback`: derives both `hconn` and `hFA` in `chi_le_neg_six_of_A5_voltage_map` from base-triangulation monodromy data.

### 2.4 Bring's Surface `(2, 4, 5)` Triangulation & Base-Sphere Pillowcase Pullback
- `bring_bary_surface`: `720` darts, `114` vertices (`30 + 60 + 24`), `360` edges, `240` `(2, 4, 5)` triangles, `χ = -6`, `genus = 4`.
- `bring_bary_A5_free_edges_and_faces` & `bring_bary_S5_free_edges_and_faces`: discharges the open `A₅`-not-free-on-faces gap of `BringMapChain.lean:56–58`.
- `bring_bary_satisfies_A5_least_hyperbolic_chi` & `bring_bary_satisfies_equivariant_map_capstone`: unconditional instantiations of `chi_le_neg_six_of_A5_map` and `chi_eq_neg_six_of_equivariant_map`.
- `hurwitz_pillowcase_surface` (`BaryDart Unit`, `(V, E, F) = (3, 3, 2)`, `χ = 2`, `g = 0`), `hurwitz_face_path_voltage_eq_one`, `hurwitz_monodromy_eq_top`, and `hurwitz_pullback_isomorphic_to_bring_bary`: constructs the explicit `(2, 4, 5)` pillowcase triangulation of `S²` and proves its `S₅` voltage pullback is equivariantly isomorphic to `bring_bary_surface`.

---

## 3. Honest Scope Boundary: What Remains Outside This Module

Per owner ruling (`2026-11-27`, map-first `χ = -6` chain) and `lean-vacuity-axiom-audit`:
- **Combinatorial & voltage-pullback half (`qou-m3tr` + combinatorial `qou-yslf`):** **CLOSED (`0 sorry`)**, including the previously open `A₅` face-freeness item on Bring's map and the two open voltage-lift items (`face-freeness ↔ trivial loop voltage`, `connectedness ↔ surjective monodromy`).
- **Analytic backup route (`qou-0nr6` & `qou-gu23`):** Remains open in Mathlib (analytic Radó triangulability of an abstract compact `ComplexManifold` + identification of analytic/singular genus with combinatorial genus `qou-0nr6`, and topological covering-space monodromy extraction from a punctured Riemann surface `qou-gu23`). No axiom or fake typeclass stands in for either.
- **Parent bean `qou-qhcr`:** Remains **OPEN** (deriving from the five QOU axioms *why* QOU selects Bring's extremal `(2, 4, 5)` map among admissible `A₅`/`S₅` surfaces).
