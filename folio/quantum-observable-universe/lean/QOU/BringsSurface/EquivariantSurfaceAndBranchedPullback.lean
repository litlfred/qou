import QOU.BringsSurface.BringMapChain
import BraidKnotOctonion.A5VoltageMapChi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.FinCases

/-!
# `QOU.BringsSurface.EquivariantSurfaceAndBranchedPullback` — Combinatorial Surfaces, Barycentric Refinement, and Branched-Cover Pullback

Beans `qou-m3tr` and `qou-yslf` (parent `qou-qhcr`, which remains open on axiom-level map selection).
Audit: `docs/audits/2026-11-28-m3tr-yslf-equivariant-surface-pullback.md`.

## Summary of Main Results (0 `sorry`, 0 custom axioms, 0 `Real.*`)

1. **`OrientableCombinatorialSurface` & Quotient Surface Package (`qou-m3tr` Steps 1–2):**
   Packages a finite connected orientable combinatorial surface `(D, sigma, alpha)` with canonical
   cell types, `Fintype.card D = 2 * num_edges`, `Even euler_char`, `euler_char ≤ 2`, canonical
   natural-number `genus : ℕ` satisfying `euler_char = 2 - 2 * genus`, and **unconditional quotient
   closure** (`quotient_surface`, `quotient_orbit_euler_eq`): whenever `G` acts by map automorphisms
   freely on edges, `D / G` is again an `OrientableCombinatorialSurface` whose vertices, edges, and
   faces biject with `(Cycles sigma)/G`, `(Cycles alpha)/G`, and `(Cycles (sigma * alpha))/G`,
   discharging `hY` (`χ(X/G) = 2 - 2h`, `h : ℕ`) as a theorem.

2. **Barycentric / Flag Triangulation Subdivision (`qou-yslf` Refinement + Closing `BringMapChain:56`):**
   Constructs for any map `(D, σ, α)` its `6|D|`-dart barycentric chamber triangulation on
   `BaryDart D := D × Bool × Fin 3`, proving:
   * `bary_vertices_equiv`: `Cycles (bary_sigma σ α) ≃ Cycles σ ⊕ Cycles α ⊕ Cycles (σ * α)`,
     so `|V'| = |V| + |E| + |F|`;
   * `bary_edges_equiv`: `Cycles (bary_alpha σ α) ≃ D × Fin 3`, so `|E'| = 3|D|`;
   * `bary_faces_equiv`: `Cycles (bary_sigma σ α * bary_alpha σ α) ≃ D × Bool`, so `|F'| = 2|D|`
     (every face is a 3-cycle triangle);
   * `barycentric_euler_eq`: `χ(Bary(D, σ, α)) = χ(D, σ, α)` identically whenever `α² = 1` is
     fixed-point-free (`|D| = 2|E|`);
   * `barycentric_orbits_eq`: `orbits (bary_sigma σ α) (bary_alpha σ α) = orbits σ α` (preserves
     connected-component count, hence connectedness);
   * `bary_edges_free`, `bary_faces_free`, `bary_vertices_cyclic`: any orientation-preserving
     `G`-action on `(D, σ, α)` that is **free on darts `D`** becomes **strictly free on all edges
     AND all triangular faces** of `BaryDart D` (because `bary_alpha` flips the chamber orientation
     bit `Bool` while `G` preserves it, preventing edge inversions even for even-order elements,
     and each triangular face determines its chamber `(d, b)` uniquely), with cyclic vertex
     stabilisers.

3. **Exact Characterisations of Voltage-Lift Face-Freeness & Connectedness (`qou-yslf` Pullback):**
   Closes the two remaining combinatorial items recorded in `MathlibExt/VoltageLift.lean`:
   * `liftPerm_mul`: `liftPerm σ νσ * liftPerm α να = liftPerm (σ * α) (fun x => να x * νσ (α x))`;
   * `lift_cycles_free_iff_trivial_path_voltage`: `G` acts freely on the lifted cycles of `(φ, ν)`
     **if and only if** every closed base walk `(φ ^ n) x = x` has trivial `path_voltage φ ν n x = 1`
     (i.e. all branch values are placed at base vertices so base faces are unbranched);
   * `orbits_liftPerm_eq_one_iff_monodromy_eq_top`: for a connected base map, the voltage lift on
     `Lift G E` is connected **if and only if** `monodromy_subgroup σ α νσ να x₀ = ⊤`;
   * `chi_le_neg_six_of_A5_branched_pullback`: upgrades `chi_le_neg_six_of_A5_voltage_map` so both
     face-freeness and connectedness are derived from base-triangulation monodromy data.

4. **Concrete `(2, 4, 5)` Hurwitz Pillowcase Pullback & Bring Surface Capstone Instantiation:**
   * Builds the 6-dart `(2, 4, 5)` Hurwitz pillowcase triangulation of `S²` (`BaryDart Unit`,
     `(V, E, F) = (3, 3, 2)`, `χ = 2`, `g = 0`), assigns the `(2, 4, 5)` `S₅`-monodromy voltages
     with identically trivial face voltage `1` and `monodromy_subgroup = ⊤`, and exhibits the
     `S₅`-equivariant map isomorphism between its voltage pullback `Lift S₅ (BaryDart Unit)` and
     the `720`-dart barycentric triangulation `bring_bary_surface` (`(V, E, F) = (114, 360, 240)`,
     `χ = -6`, `g = 4`).
   * Resolves the open `A₅`-not-free-on-faces note of `BringMapChain.lean:56–58`: on
     `bring_bary_surface`, **both `A₅` and `S₅` act freely on all 360 edges and all 240 faces**
     with cyclic vertex stabilisers, instantiating `chi_le_neg_six_of_A5_map` and
     `chi_eq_neg_six_of_equivariant_map` unconditionally (`0 sorry`).

Ref: [farkas-kra1992] Farkas–Kra, *Riemann Surfaces*, 2nd ed., §I.2 and §V.1;
[edge1978] Edge, *Bring's curve*, J. London Math. Soc. 1978.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.BringsSurface.EquivariantSurfaceAndBranchedPullback

open MulAction Equiv Relation
open QOU.BringRegularMap
open CombinatorialMapQuotient
open CombinatorialMapEuler
open MapGenusNonneg
open VoltageLift
open QOU.BringsSurface.GenusFourFromEquivariantMap
open QOU.BringsSurface.A5LeastHyperbolicChi

/-! ## 1. Connected Orientable Combinatorial Surfaces and Unconditional Quotient Closure -/

/-- A finite connected orientable combinatorial surface (ribbon graph / topological map) on a
nonempty finite dart type `D`, given by a vertex rotation `sigma` and a fixed-point-free edge
involution `alpha` generating a transitive action on `D`. -/
structure OrientableCombinatorialSurface (D : Type*) [Fintype D] [DecidableEq D] where
  /-- The dart set is nonempty. -/
  nonempty_dart : Nonempty D
  /-- Vertex rotation permutation (cycles are vertices). -/
  sigma : Perm D
  /-- Edge-reversal involution (2-cycles are edges). -/
  alpha : Perm D
  /-- `alpha` is involutive (`alpha * alpha = 1`). -/
  alpha_involution : alpha * alpha = 1
  /-- `alpha` has no fixed points. -/
  alpha_fixedPointFree : ∀ d : D, alpha d ≠ d
  /-- `<sigma, alpha>` acts transitively on `D`. -/
  connected : orbits sigma alpha = 1

namespace OrientableCombinatorialSurface

variable {D : Type*} [Fintype D] [DecidableEq D]

/-- Vertex count `|V| = c(sigma)`. -/
noncomputable def num_vertices (M : OrientableCombinatorialSurface D) : ℕ :=
  numCycles M.sigma

/-- Edge count `|E| = c(alpha)`. -/
noncomputable def num_edges (M : OrientableCombinatorialSurface D) : ℕ :=
  numCycles M.alpha

/-- Face count `|F| = c(sigma * alpha)`. -/
noncomputable def num_faces (M : OrientableCombinatorialSurface D) : ℕ :=
  numCycles (M.sigma * M.alpha)

/-- Combinatorial Euler characteristic `χ = |V| - |E| + |F|`. -/
noncomputable def euler_char (M : OrientableCombinatorialSurface D) : ℤ :=
  (M.num_vertices : ℤ) - M.num_edges + M.num_faces

/-- Canonical topological genus `g = (2 - χ) / 2 : ℕ`. -/
noncomputable def genus (M : OrientableCombinatorialSurface D) : ℕ :=
  ((2 - M.euler_char) / 2).toNat

/-- Every edge consists of two darts: `|D| = 2 · |E|`. -/
theorem card_darts_eq_two_mul_edges (M : OrientableCombinatorialSurface D) :
    Fintype.card D = 2 * M.num_edges :=
  two_mul_numCycles_of_involution M.alpha M.alpha_involution M.alpha_fixedPointFree

/-- The Euler characteristic of an orientable combinatorial surface is even. -/
theorem euler_char_even (M : OrientableCombinatorialSurface D) :
    Even M.euler_char :=
  euler_even M.sigma M.alpha M.alpha_involution M.alpha_fixedPointFree

/-- Connectedness bounds the Euler characteristic above by `2` (Ree's inequality). -/
theorem euler_char_le_two (M : OrientableCombinatorialSurface D) :
    M.euler_char ≤ 2 :=
  map_euler_le_two M.sigma M.alpha M.alpha_involution M.alpha_fixedPointFree M.connected

/-- **Genus identity (`χ = 2 - 2g`, `g : ℕ`).** -/
theorem euler_char_eq_two_sub_two_genus (M : OrientableCombinatorialSurface D) :
    M.euler_char = 2 - 2 * (M.genus : ℤ) := by
  obtain ⟨g, hg⟩ := exists_genus_nonneg M.sigma M.alpha
    M.alpha_involution M.alpha_fixedPointFree M.connected
  have hsub : 2 - M.euler_char = 2 * (g : ℤ) := by
    unfold euler_char num_vertices num_edges num_faces
    omega
  have hdiv : (2 - M.euler_char) / 2 = (g : ℤ) := by omega
  unfold genus
  rw [hdiv, Int.toNat_natCast]
  omega

/-- The natural-number genus is uniquely pinned by `χ = 2 - 2g`. -/
theorem genus_unique (M : OrientableCombinatorialSurface D) {g : ℕ}
    (hg : M.euler_char = 2 - 2 * (g : ℤ)) : g = M.genus := by
  have hM := M.euler_char_eq_two_sub_two_genus
  omega

/-- **Quotient Surface Closure (`qou-m3tr` Steps 1–2).** When a group `G` acts by map
automorphisms freely on edges, the dart quotient `D / G` is again a connected orientable
combinatorial surface. -/
def quotient_surface (M : OrientableCombinatorialSurface D)
    {G : Type*} [Group G] [MulAction G D]
    [Fintype (orbitRel.Quotient G D)] [DecidableEq (orbitRel.Quotient G D)]
    (hσ : Equivariant M.sigma G) (hα : Equivariant M.alpha G)
    (hfreeE : letI := cycleAction hα; ∀ (g : G) (e : Cycles M.alpha), g • e = e → g = 1) :
    OrientableCombinatorialSurface (orbitRel.Quotient G D) where
  nonempty_dart := let ⟨d⟩ := M.nonempty_dart; ⟨Quotient.mk'' d⟩
  sigma := quotPerm hσ
  alpha := quotPerm hα
  alpha_involution := quotPerm_involutive hα M.alpha_involution
  alpha_fixedPointFree := quotAlpha_fixedPointFree hα M.alpha_fixedPointFree hfreeE
  connected := by
    haveI : Nonempty D := M.nonempty_dart
    exact orbits_quot_eq_one hσ hα M.connected

/-- **Unconditional `hY` Theorem.** The cell-orbit Euler characteristic `|V/G| - |E/G| + |F/G|`
equals the Euler characteristic `2 - 2h` (`h : ℕ`) of `M.quotient_surface`. -/
theorem quotient_orbit_euler_eq (M : OrientableCombinatorialSurface D)
    {G : Type*} [Group G] [MulAction G D]
    [Fintype (orbitRel.Quotient G D)] [DecidableEq (orbitRel.Quotient G D)]
    (hσ : Equivariant M.sigma G) (hα : Equivariant M.alpha G)
    (hfreeE : letI := cycleAction hα; ∀ (g : G) (e : Cycles M.alpha), g • e = e → g = 1) :
    ((letI := cycleAction hσ; Nat.card (orbitRel.Quotient G (Cycles M.sigma)) : ℕ) : ℤ)
      - (letI := cycleAction hα; Nat.card (orbitRel.Quotient G (Cycles M.alpha)) : ℕ)
      + (letI := cycleAction (hσ.mul hα);
          Nat.card (orbitRel.Quotient G (Cycles (M.sigma * M.alpha))) : ℕ) =
    2 - 2 * ((M.quotient_surface hσ hα hfreeE).genus : ℤ) := by
  rw [card_cycleOrbits_eq hσ, card_cycleOrbits_eq hα, card_cycleOrbits_eq (hσ.mul hα),
    quotPerm_mul hσ hα]
  simpa only [euler_char, num_vertices, num_edges, num_faces, quotient_surface,
    numCycles_eq_natCard] using
    (M.quotient_surface hσ hα hfreeE).euler_char_eq_two_sub_two_genus

end OrientableCombinatorialSurface

/-! ## 2. Cycle Decomposition Primitives and Barycentric / Flag Triangulation Subdivision -/

section CyclePrimitives

/-- Powers of a conjugated permutation `e.permCongr p`. -/
theorem perm_congr_zpow_apply {X Y : Type*} (e : X ≃ Y) (p : Perm X) (k : ℤ) (x : X) :
    ((e.permCongr p) ^ k) (e x) = e ((p ^ k) x) := by
  induction k using Int.induction_on generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [zpow_add_one, zpow_add_one, Perm.mul_apply, Perm.mul_apply,
      Equiv.permCongr_apply, Equiv.symm_apply_apply]
    exact ih (p x)
  | pred n ih =>
    rw [zpow_sub_one, zpow_sub_one, Perm.mul_apply, Perm.mul_apply, Perm.inv_def, Perm.inv_def]
    have hsym : (e.permCongr p).symm (e x) = e (p.symm x) := by
      apply (e.permCongr p).injective
      simp [Equiv.permCongr_apply]
    rw [hsym]
    exact ih (p.symm x)

/-- Conjugating a permutation by an equivalence induces a bijection on cycles. -/
def cycles_perm_congr {X Y : Type*} (e : X ≃ Y) (p : Perm X) :
    Cycles p ≃ Cycles (e.permCongr p) where
  toFun := Quotient.lift (fun x => Quotient.mk'' (e x)) (by
    rintro x₁ x₂ ⟨k, rfl⟩
    exact Quotient.sound ⟨k, perm_congr_zpow_apply e p k x₁⟩)
  invFun := Quotient.lift (fun y => Quotient.mk'' (e.symm y)) (by
    rintro y₁ y₂ ⟨k, rfl⟩
    apply Quotient.sound
    refine ⟨k, ?_⟩
    have h := perm_congr_zpow_apply e p k (e.symm y₁)
    rw [Equiv.apply_symm_apply] at h
    exact e.injective (by rw [Equiv.apply_symm_apply, h]))
  left_inv q := by
    induction q using Quotient.inductionOn' with
    | h x => simp
  right_inv q := by
    induction q using Quotient.inductionOn' with
    | h y => simp

/-- Powers of `Perm.sumCongr p q` on the left summand. -/
theorem sum_congr_zpow_inl {X Y : Type*} (p : Perm X) (q : Perm Y) (k : ℤ) (x : X) :
    ((Perm.sumCongr p q) ^ k) (Sum.inl x) = Sum.inl ((p ^ k) x) := by
  induction k using Int.induction_on generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [zpow_add_one, zpow_add_one, Perm.mul_apply, Perm.mul_apply, Perm.sumCongr_apply,
      Sum.map_inl]
    exact ih (p x)
  | pred n ih =>
    rw [zpow_sub_one, zpow_sub_one, Perm.mul_apply, Perm.mul_apply, Perm.inv_def, Perm.inv_def,
      Perm.sumCongr_symm, Perm.sumCongr_apply, Sum.map_inl]
    exact ih (p.symm x)

/-- Powers of `Perm.sumCongr p q` on the right summand. -/
theorem sum_congr_zpow_inr {X Y : Type*} (p : Perm X) (q : Perm Y) (k : ℤ) (y : Y) :
    ((Perm.sumCongr p q) ^ k) (Sum.inr y) = Sum.inr ((q ^ k) y) := by
  induction k using Int.induction_on generalizing y with
  | zero => rfl
  | succ n ih =>
    rw [zpow_add_one, zpow_add_one, Perm.mul_apply, Perm.mul_apply, Perm.sumCongr_apply,
      Sum.map_inr]
    exact ih (q y)
  | pred n ih =>
    rw [zpow_sub_one, zpow_sub_one, Perm.mul_apply, Perm.mul_apply, Perm.inv_def, Perm.inv_def,
      Perm.sumCongr_symm, Perm.sumCongr_apply, Sum.map_inr]
    exact ih (q.symm y)

/-- Cycles of a disjoint-sum permutation split as the disjoint sum of cycles. -/
def cycles_sum_congr {X Y : Type*} (p : Perm X) (q : Perm Y) :
    Cycles (Perm.sumCongr p q) ≃ Cycles p ⊕ Cycles q where
  toFun := Quotient.lift (Sum.map Quotient.mk'' Quotient.mk'') (by
    rintro (x₁ | y₁) (x₂ | y₂) ⟨k, hk⟩
    · rw [sum_congr_zpow_inl] at hk
      exact congrArg Sum.inl (Quotient.sound ⟨k, Sum.inl.inj hk⟩)
    · rw [sum_congr_zpow_inl] at hk
      cases hk
    · rw [sum_congr_zpow_inr] at hk
      cases hk
    · rw [sum_congr_zpow_inr] at hk
      exact congrArg Sum.inr (Quotient.sound ⟨k, Sum.inr.inj hk⟩))
  invFun := Sum.elim
    (Quotient.lift (fun x => Quotient.mk'' (Sum.inl x)) (by
      rintro x₁ x₂ ⟨k, rfl⟩
      exact Quotient.sound ⟨k, sum_congr_zpow_inl p q k x₁⟩))
    (Quotient.lift (fun y => Quotient.mk'' (Sum.inr y)) (by
      rintro y₁ y₂ ⟨k, rfl⟩
      exact Quotient.sound ⟨k, sum_congr_zpow_inr p q k y₁⟩))
  left_inv c := by
    induction c using Quotient.inductionOn' with
    | h s => cases s <;> rfl
  right_inv c := by
    rcases c with c | c <;>
      (induction c using Quotient.inductionOn' with | h _ => rfl)

/-- `p.symm` has the same `SameCycle` equivalence relation as `p`. -/
theorem symm_zpow_eq_neg {X : Type*} (p : Perm X) (k : ℤ) :
    p.symm ^ k = p ^ (-k) := by
  rw [← Perm.inv_def, inv_zpow, zpow_neg]

/-- Cycles of `p.symm` biject with cycles of `p`. -/
def cycles_symm {X : Type*} (p : Perm X) : Cycles p.symm ≃ Cycles p :=
  Quotient.congr (Equiv.refl X) fun x y => by
    constructor
    · rintro ⟨k, hk⟩
      exact ⟨-k, by rwa [symm_zpow_eq_neg] at hk⟩
    · rintro ⟨k, hk⟩
      exact ⟨-k, by rw [symm_zpow_eq_neg, neg_neg]; exact hk⟩

/-- Period-doubling lift of `p : Perm D` to `D × Bool`: `(d, false) ↦ (d, true) ↦ (p d, false)`.
In barycentric subdivision every original vertex of valency `k` becomes a vertex of valency `2k`. -/
def double_step {D : Type*} (p : Perm D) : Perm (D × Bool) where
  toFun db := match db.2 with
    | false => (db.1, true)
    | true  => (p db.1, false)
  invFun db := match db.2 with
    | false => (p.symm db.1, true)
    | true  => (db.1, false)
  left_inv := fun ⟨_, b⟩ => by cases b <;> simp
  right_inv := fun ⟨_, b⟩ => by cases b <;> simp

theorem double_step_two_mul_zpow {D : Type*} (p : Perm D) (k : ℤ) (d : D) :
    ((double_step p) ^ (2 * k)) (d, false) = ((p ^ k) d, false) := by
  induction k using Int.induction_on generalizing d with
  | zero => rfl
  | succ n ih =>
    have hexp : (2 : ℤ) * ((n : ℤ) + 1) = 2 * (n : ℤ) + 1 + 1 := by ring
    rw [hexp, zpow_add_one, zpow_add_one, Perm.mul_apply, Perm.mul_apply]
    change ((double_step p) ^ (2 * (n : ℤ))) (p d, false) = ((p ^ ((n : ℤ) + 1)) d, false)
    rw [ih (p d), zpow_add_one, Perm.mul_apply]
  | pred n ih =>
    have hexp : (2 : ℤ) * (-(n : ℤ) - 1) = 2 * (-(n : ℤ)) - 1 - 1 := by ring
    rw [hexp, zpow_sub_one, zpow_sub_one, Perm.mul_apply, Perm.mul_apply]
    change ((double_step p) ^ (2 * -(n : ℤ))) (p.symm d, false) =
      ((p ^ (-(n : ℤ) - 1)) d, false)
    rw [ih (p.symm d), zpow_sub_one, Perm.mul_apply, Perm.inv_def]

theorem sameCycle_fst_of_double_step_zpow {D : Type*} (p : Perm D) (k : ℤ) (db : D × Bool) :
    p.SameCycle db.1 (((double_step p) ^ k) db).1 := by
  induction k using Int.induction_on generalizing db with
  | zero => exact Perm.SameCycle.refl _ _
  | succ n ih =>
    rw [zpow_add_one, Perm.mul_apply]
    have h1 : p.SameCycle (double_step p db).1 (((double_step p) ^ (n : ℤ)) (double_step p db)).1 :=
      ih (double_step p db)
    have h0 : p.SameCycle db.1 (double_step p db).1 := by
      rcases db with ⟨u, b⟩
      cases b
      · exact ⟨0, rfl⟩
      · exact ⟨1, rfl⟩
    exact h0.trans h1
  | pred n ih =>
    rw [zpow_sub_one, Perm.mul_apply, Perm.inv_def]
    have h1 : p.SameCycle ((double_step p).symm db).1
        (((double_step p) ^ (-(n : ℤ))) ((double_step p).symm db)).1 :=
      ih ((double_step p).symm db)
    have h0 : p.SameCycle db.1 ((double_step p).symm db).1 := by
      rcases db with ⟨u, b⟩
      cases b
      · exact ⟨-1, rfl⟩
      · exact ⟨0, rfl⟩
    exact h0.trans h1

/-- Period-doubling preserves the cycle set: `Cycles (double_step p) ≃ Cycles p`. -/
def cycles_double_step {D : Type*} (p : Perm D) : Cycles (double_step p) ≃ Cycles p where
  toFun := Quotient.lift (fun db => Quotient.mk'' db.1) (by
    rintro db₁ db₂ ⟨k, rfl⟩
    exact Quotient.sound (sameCycle_fst_of_double_step_zpow p k db₁))
  invFun := Quotient.lift (fun d => Quotient.mk'' (d, false)) (by
    rintro d₁ d₂ ⟨k, rfl⟩
    exact Quotient.sound ⟨2 * k, double_step_two_mul_zpow p k d₁⟩)
  left_inv q := by
    induction q using Quotient.inductionOn' with
    | h db =>
      rcases db with ⟨d, b⟩
      cases b
      · rfl
      · exact Quotient.sound ⟨1, rfl⟩
  right_inv q := by
    induction q using Quotient.inductionOn' with
    | h d => rfl

end CyclePrimitives

section BarycentricSubdivision

/-- Oriented darts of the barycentric / flag triangulation of a map with dart set `D`:
each original dart `d : D` splits into two triangular chambers `(d, false)` and `(d, true)`
of opposite mirror parity, and each triangle has three oriented sides indexed by `Fin 3`
(`6 · |D|` oriented darts total). -/
abbrev BaryDart (D : Type*) := D × Bool × Fin 3

/-- Face-boundary 3-cycle rotation `(d, b, i) ↦ (d, b, i + 1)` on `BaryDart D`. -/
def bary_phi {D : Type*} : Perm (BaryDart D) where
  toFun x := (x.1, x.2.1, x.2.2 + 1)
  invFun x := (x.1, x.2.1, x.2.2 - 1)
  left_inv := fun ⟨_, _, _⟩ => by simp
  right_inv := fun ⟨_, _, _⟩ => by simp

/-- Edge-reversal involution on `BaryDart D`: pairs opposite sides across the `V–E`, `E–F`,
and `F–V` edges of the barycentric chamber decomposition, flipping the chamber orientation
bit `Bool` on every single edge. -/
def bary_alpha {D : Type*} (σ α : Perm D) : Perm (BaryDart D) where
  toFun
    | (d, false, 0) => (d, true, 0)
    | (d, false, 1) => (α d, true, 2)
    | (d, false, 2) => (σ.symm d, true, 1)
    | (d, true,  0) => (d, false, 0)
    | (d, true,  1) => (σ d, false, 2)
    | (d, true,  2) => (α.symm d, false, 1)
  invFun
    | (d, false, 0) => (d, true, 0)
    | (d, false, 1) => (α d, true, 2)
    | (d, false, 2) => (σ.symm d, true, 1)
    | (d, true,  0) => (d, false, 0)
    | (d, true,  1) => (σ d, false, 2)
    | (d, true,  2) => (α.symm d, false, 1)
  left_inv := fun ⟨_, b, i⟩ => by cases b <;> fin_cases i <;> simp
  right_inv := fun ⟨_, b, i⟩ => by cases b <;> fin_cases i <;> simp

/-- Vertex rotation `bary_sigma σ α := bary_phi * bary_alpha σ α` on `BaryDart D`. -/
def bary_sigma {D : Type*} (σ α : Perm D) : Perm (BaryDart D) :=
  bary_phi * bary_alpha σ α

/-- `bary_alpha σ α` negates the chamber orientation bit `Bool` on every dart. -/
@[simp] theorem bary_alpha_bool {D : Type*} (σ α : Perm D) (x : BaryDart D) :
    (bary_alpha σ α x).2.1 = !x.2.1 := by
  rcases x with ⟨d, b, i⟩
  cases b <;> fin_cases i <;> rfl

/-- `bary_alpha σ α` is an involution for any `σ, α : Perm D`. -/
theorem bary_alpha_involution {D : Type*} (σ α : Perm D) :
    bary_alpha σ α * bary_alpha σ α = 1 := by
  ext ⟨d, b, i⟩ <;> cases b <;> fin_cases i <;> simp [bary_alpha, Perm.mul_apply]

/-- `bary_alpha σ α` is unconditionally fixed-point-free because it flips `Bool`. -/
theorem bary_alpha_fixedPointFree {D : Type*} (σ α : Perm D) (x : BaryDart D) :
    bary_alpha σ α x ≠ x := by
  rcases x with ⟨d, b, i⟩
  intro h
  have hb : (bary_alpha σ α (d, b, i)).2.1 = b := congrArg (fun y : BaryDart D => y.2.1) h
  rw [bary_alpha_bool] at hb
  cases b <;> simp at hb

/-- The face permutation `bary_sigma σ α * bary_alpha σ α` is `bary_phi`. -/
@[simp] theorem bary_sigma_mul_bary_alpha {D : Type*} (σ α : Perm D) :
    bary_sigma σ α * bary_alpha σ α = bary_phi := by
  rw [bary_sigma, mul_assoc, bary_alpha_involution, mul_one]

/-- Powers of `bary_phi` preserve the chamber `(d, b) ∈ D × Bool`. -/
theorem bary_phi_zpow_chamber {D : Type*} (k : ℤ) (x : BaryDart D) :
    ((bary_phi ^ k) x).1 = x.1 ∧ ((bary_phi ^ k) x).2.1 = x.2.1 := by
  induction k using Int.induction_on generalizing x with
  | zero => exact ⟨rfl, rfl⟩
  | succ n ih =>
    rw [zpow_add_one, Perm.mul_apply]
    exact ih (bary_phi x)
  | pred n ih =>
    rw [zpow_sub_one, Perm.mul_apply, Perm.inv_def]
    exact ih (bary_phi.symm x)

/-- **Barycentric faces are the `2|D|` triangular chambers `D × Bool`.** -/
def bary_faces_equiv {D : Type*} (σ α : Perm D) :
    Cycles (bary_sigma σ α * bary_alpha σ α) ≃ D × Bool :=
  (Equiv.cast (congrArg Cycles (bary_sigma_mul_bary_alpha σ α))).trans
    { toFun := Quotient.lift (fun x : BaryDart D => (x.1, x.2.1)) (by
        rintro x₁ x₂ ⟨k, rfl⟩
        have h := bary_phi_zpow_chamber k x₁
        exact Prod.ext h.1.symm h.2.symm)
      invFun := fun db => Quotient.mk'' (db.1, db.2, 0)
      left_inv := fun q => by
        induction q using Quotient.inductionOn' with
        | h x =>
          rcases x with ⟨d, b, i⟩
          apply Quotient.sound
          fin_cases i
          · exact ⟨0, rfl⟩
          · exact ⟨1, rfl⟩
          · exact ⟨2, rfl⟩
      right_inv := fun ⟨_, _⟩ => rfl }

/-- **Barycentric edges biject with `D × Fin 3` (`3|D|` edges).** -/
def bary_edges_equiv {D : Type*} (σ α : Perm D) :
    Cycles (bary_alpha σ α) ≃ D × Fin 3 where
  toFun := Quotient.lift
    (fun x : BaryDart D =>
      match x.2.1 with
      | false => (x.1, x.2.2)
      | true  => ((bary_alpha σ α x).1, (bary_alpha σ α x).2.2))
    (by
      intro x y hxy
      rcases sameCycle_involution (bary_alpha_involution σ α) hxy with rfl | rfl
      · rfl
      · rcases x with ⟨d, b, i⟩
        have hsq : bary_alpha σ α (bary_alpha σ α (d, b, i)) = (d, b, i) := by
          simpa [Perm.mul_apply] using
            congrArg (fun p : Perm (BaryDart D) => p (d, b, i)) (bary_alpha_involution σ α)
        cases b
        · have hb : (bary_alpha σ α (d, false, i)).2.1 = true := bary_alpha_bool σ α (d, false, i)
          simp [hb, hsq]
        · have hb : (bary_alpha σ α (d, true, i)).2.1 = false := bary_alpha_bool σ α (d, true, i)
          simp [hb])
  invFun di := Quotient.mk'' (di.1, false, di.2)
  left_inv q := by
    induction q using Quotient.inductionOn' with
    | h x =>
      rcases x with ⟨d, b, i⟩
      cases b
      · rfl
      · apply Quotient.sound
        have hb : (bary_alpha σ α (d, true, i)).2.1 = false := bary_alpha_bool σ α (d, true, i)
        have hsq : bary_alpha σ α (bary_alpha σ α (d, true, i)) = (d, true, i) := by
          simpa [Perm.mul_apply] using
            congrArg (fun p : Perm (BaryDart D) => p (d, true, i)) (bary_alpha_involution σ α)
        refine ⟨1, ?_⟩
        simp only [zpow_one]
        change bary_alpha σ α ((bary_alpha σ α (d, true, i)).1, false,
          (bary_alpha σ α (d, true, i)).2.2) = (d, true, i)
        have hre : ((bary_alpha σ α (d, true, i)).1, false, (bary_alpha σ α (d, true, i)).2.2) =
            bary_alpha σ α (d, true, i) := by
          rcases heq : bary_alpha σ α (d, true, i) with ⟨d', b', i'⟩
          rw [heq] at hb
          subst hb
          rfl
        rw [hre, hsq]
  right_inv := fun ⟨_, _⟩ => rfl

/-- Partition of `BaryDart D` into the vertex, edge-midpoint, and face-barycentre sectors. -/
def vef_equiv {D : Type*} (σ : Perm D) :
    BaryDart D ≃ (D × Bool) ⊕ (D × Bool) ⊕ (D × Bool) where
  toFun
    | (d, false, 0) => Sum.inl (d, false)
    | (d, true,  1) => Sum.inl (d, true)
    | (d, true,  0) => Sum.inr (Sum.inl (d, false))
    | (d, false, 1) => Sum.inr (Sum.inl (d, true))
    | (d, false, 2) => Sum.inr (Sum.inr (d, false))
    | (d, true,  2) => Sum.inr (Sum.inr (σ d, true))
  invFun
    | Sum.inl (d, false)           => (d, false, 0)
    | Sum.inl (d, true)            => (d, true,  1)
    | Sum.inr (Sum.inl (d, false)) => (d, true,  0)
    | Sum.inr (Sum.inl (d, true))  => (d, false, 1)
    | Sum.inr (Sum.inr (d, false)) => (d, false, 2)
    | Sum.inr (Sum.inr (d, true))  => (σ.symm d, true, 2)
  left_inv := fun ⟨_, b, i⟩ => by cases b <;> fin_cases i <;> simp
  right_inv := by rintro (⟨_, b⟩ | ⟨_, b⟩ | ⟨_, b⟩) <;> cases b <;> simp

/-- Under `vef_equiv σ`, `bary_sigma σ α` splits into `double_step σ`, `double_step α`, and
`double_step (σ * α).symm`. -/
theorem vef_perm_congr_bary_sigma {D : Type*} (σ α : Perm D) :
    (vef_equiv σ).permCongr (bary_sigma σ α) =
      Perm.sumCongr (double_step σ)
        (Perm.sumCongr (double_step α) (double_step (σ * α).symm)) := by
  ext s
  (rcases s with ⟨d, b⟩ | ⟨d, b⟩ | ⟨d, b⟩ <;> cases b <;>
    simp [Equiv.permCongr_apply, vef_equiv, bary_sigma, bary_phi, bary_alpha,
      double_step, Perm.mul_apply]); rfl

/-- **Barycentric vertices biject with `V ⊕ E ⊕ F`.** -/
def bary_vertices_equiv {D : Type*} (σ α : Perm D) :
    Cycles (bary_sigma σ α) ≃ Cycles σ ⊕ Cycles α ⊕ Cycles (σ * α) :=
  (cycles_perm_congr (vef_equiv σ) (bary_sigma σ α)).trans <|
    (Equiv.cast (congrArg Cycles (vef_perm_congr_bary_sigma σ α))).trans <|
      (cycles_sum_congr (double_step σ)
        (Perm.sumCongr (double_step α) (double_step (σ * α).symm))).trans <|
        Equiv.sumCongr (cycles_double_step σ) <|
          (cycles_sum_congr (double_step α) (double_step (σ * α).symm)).trans <|
            Equiv.sumCongr (cycles_double_step α)
              ((cycles_double_step (σ * α).symm).trans (cycles_symm (σ * α)))

section FiniteCounts

variable {D : Type*} [Fintype D] [DecidableEq D]

/-- `c(bary_sigma σ α) = c(σ) + c(α) + c(σ * α)`. -/
theorem numCycles_bary_sigma (σ α : Perm D) :
    numCycles (bary_sigma σ α) = numCycles σ + numCycles α + numCycles (σ * α) := by
  simp only [numCycles_eq_natCard]
  rw [Nat.card_congr (bary_vertices_equiv σ α), Nat.card_sum, Nat.card_sum]
  dsimp only [Cycles]
  omega

/-- `c(bary_alpha σ α) = 3 · |D|`. -/
theorem numCycles_bary_alpha (σ α : Perm D) :
    numCycles (bary_alpha σ α) = 3 * Fintype.card D := by
  simp only [numCycles_eq_natCard]
  rw [Nat.card_congr (bary_edges_equiv σ α), Nat.card_prod,
    Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_fin]
  omega

/-- `c(bary_sigma σ α * bary_alpha σ α) = 2 · |D|`. -/
theorem numCycles_bary_faces (σ α : Perm D) :
    numCycles (bary_sigma σ α * bary_alpha σ α) = 2 * Fintype.card D := by
  simp only [numCycles_eq_natCard]
  rw [Nat.card_congr (bary_faces_equiv σ α), Nat.card_prod,
    Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_bool]
  omega

/-- **Exact Euler Characteristic Invariance of Barycentric Subdivision.** For any combinatorial
map `(D, σ, α)` (`α² = 1`, `α` fixed-point-free), `χ(Bary(D, σ, α)) = χ(D, σ, α)`. -/
theorem barycentric_euler_eq (σ α : Perm D) (hinv : α * α = 1) (hfix : ∀ d, α d ≠ d) :
    (numCycles (bary_sigma σ α) : ℤ) - numCycles (bary_alpha σ α)
      + numCycles (bary_sigma σ α * bary_alpha σ α) =
    (numCycles σ : ℤ) - numCycles α + numCycles (σ * α) := by
  have hD := two_mul_numCycles_of_involution α hinv hfix
  rw [numCycles_bary_sigma, numCycles_bary_alpha, numCycles_bary_faces]
  omega

/-- All six chamber-side darts `(d, b, i)` over a fixed `d : D` lie in one `<bary_sigma, bary_alpha>`
orbit. -/
theorem bary_orbit_same_dart (σ α : Perm D) (d : D) (b : Bool) (i : Fin 3) :
    orbitSetoid (bary_sigma σ α) (bary_alpha σ α) (d, false, 0) (d, b, i) := by
  have hphi : ∀ (b' : Bool) (n : ℕ),
      orbitSetoid (bary_sigma σ α) (bary_alpha σ α)
        (d, b', 0) (((bary_phi : Perm (BaryDart D)) ^ n) (d, b', 0)) := by
    intro b' n
    rw [← bary_sigma_mul_bary_alpha σ α]
    exact orbit_pow_mul (bary_sigma σ α) (bary_alpha σ α) (d, b', 0) n
  have hflip : orbitSetoid (bary_sigma σ α) (bary_alpha σ α) (d, false, 0) (d, true, 0) :=
    EqvGen.rel _ _ (Or.inr rfl)
  cases b
  · fin_cases i
    · exact EqvGen.refl _
    · simpa [bary_phi] using hphi false 1
    · simpa [bary_phi, pow_two, Perm.mul_apply] using hphi false 2
  · refine EqvGen.trans _ _ _ hflip ?_
    fin_cases i
    · exact EqvGen.refl _
    · show orbitSetoid (bary_sigma σ α) (bary_alpha σ α) _ _
      simpa [bary_phi] using hphi true 1
    · show orbitSetoid (bary_sigma σ α) (bary_alpha σ α) _ _
      simpa [bary_phi, pow_two, Perm.mul_apply] using hphi true 2

/-- Two barycentric darts lie in the same `<bary_sigma, bary_alpha>`-orbit iff their underlying
darts in `D` lie in the same `<σ, α>`-orbit. -/
theorem bary_orbitSetoid_iff (σ α : Perm D) (x y : BaryDart D) :
    orbitSetoid (bary_sigma σ α) (bary_alpha σ α) x y ↔ orbitSetoid σ α x.1 y.1 := by
  constructor
  · intro h
    induction h with
    | rel u v huv =>
      rcases u with ⟨d, b, i⟩
      rcases huv with rfl | rfl
      · cases b <;> fin_cases i
        · exact EqvGen.refl _
        · exact EqvGen.rel _ _ (Or.inr rfl)
        · exact EqvGen.symm _ _
            (EqvGen.rel _ _ (Or.inl (by simp [bary_sigma, bary_phi, bary_alpha])))
        · exact EqvGen.refl _
        · exact EqvGen.rel _ _ (Or.inl rfl)
        · exact EqvGen.symm _ _
            (EqvGen.rel _ _ (Or.inr (by simp [bary_sigma, bary_phi, bary_alpha])))
      · cases b <;> fin_cases i
        · exact EqvGen.refl _
        · exact EqvGen.rel _ _ (Or.inr rfl)
        · exact EqvGen.symm _ _ (EqvGen.rel _ _ (Or.inl (by simp [bary_alpha])))
        · exact EqvGen.refl _
        · exact EqvGen.rel _ _ (Or.inl rfl)
        · exact EqvGen.symm _ _ (EqvGen.rel _ _ (Or.inr (by simp [bary_alpha])))
    | refl _ => exact EqvGen.refl _
    | symm _ _ _ ih => exact EqvGen.symm _ _ ih
    | trans _ _ _ _ _ ih1 ih2 => exact EqvGen.trans _ _ _ ih1 ih2
  · rcases x with ⟨dx, bx, ix⟩
    rcases y with ⟨dy, by_, iy⟩
    dsimp only
    intro h
    refine EqvGen.trans _ _ _ (EqvGen.symm _ _ (bary_orbit_same_dart σ α dx bx ix))
      (EqvGen.trans _ _ _ ?_ (bary_orbit_same_dart σ α dy by_ iy))
    induction h with
    | rel u v huv =>
      rcases huv with rfl | rfl
      · exact EqvGen.trans _ _ _ (bary_orbit_same_dart σ α u true 1)
          (EqvGen.rel _ _ (Or.inl (by simp [bary_sigma, bary_phi, bary_alpha])))
      · exact EqvGen.trans _ _ _ (bary_orbit_same_dart σ α u false 1)
          (EqvGen.trans _ _ _ (EqvGen.rel _ _ (Or.inr rfl))
            (EqvGen.symm _ _ (bary_orbit_same_dart σ α (α u) true 2)))
    | refl _ => exact EqvGen.refl _
    | symm _ _ _ ih => exact EqvGen.symm _ _ ih
    | trans _ _ _ _ _ ih1 ih2 => exact EqvGen.trans _ _ _ ih1 ih2

/-- **Barycentric subdivision preserves the number of connected components.** -/
theorem barycentric_orbits_eq (σ α : Perm D) :
    orbits (bary_sigma σ α) (bary_alpha σ α) = orbits σ α := by
  unfold orbits
  refine Nat.card_congr
    { toFun := Quotient.lift (fun x : BaryDart D => Quotient.mk (orbitSetoid σ α) x.1)
        (fun x y h => Quotient.sound ((bary_orbitSetoid_iff σ α x y).1 h))
      invFun := Quotient.lift
        (fun d : D => Quotient.mk (orbitSetoid (bary_sigma σ α) (bary_alpha σ α)) (d, false, 0))
        (fun u v h => Quotient.sound ((bary_orbitSetoid_iff σ α (u, false, 0) (v, false, 0)).2 h))
      left_inv := fun q => by
        induction q using Quotient.inductionOn with
        | h x =>
          exact Quotient.sound ((bary_orbitSetoid_iff σ α (x.1, false, 0) x).2 (EqvGen.refl x.1))
      right_inv := fun q => by
        induction q using Quotient.inductionOn with
        | h _ => rfl }

/-- **Barycentric Triangulation of an `OrientableCombinatorialSurface`.** -/
def barycentric_surface (M : OrientableCombinatorialSurface D) :
    OrientableCombinatorialSurface (BaryDart D) where
  nonempty_dart := let ⟨d⟩ := M.nonempty_dart; ⟨(d, false, 0)⟩
  sigma := bary_sigma M.sigma M.alpha
  alpha := bary_alpha M.sigma M.alpha
  alpha_involution := bary_alpha_involution M.sigma M.alpha
  alpha_fixedPointFree := bary_alpha_fixedPointFree M.sigma M.alpha
  connected := by rw [barycentric_orbits_eq, M.connected]

/-- `barycentric_surface` preserves Euler characteristic. -/
theorem barycentric_surface_euler_char (M : OrientableCombinatorialSurface D) :
    (barycentric_surface M).euler_char = M.euler_char :=
  barycentric_euler_eq M.sigma M.alpha M.alpha_involution M.alpha_fixedPointFree

/-- `barycentric_surface` preserves topological genus. -/
theorem barycentric_surface_genus (M : OrientableCombinatorialSurface D) :
    (barycentric_surface M).genus = M.genus :=
  ((barycentric_surface M).genus_unique
    (by rw [barycentric_surface_euler_char]; exact M.euler_char_eq_two_sub_two_genus)).symm

end FiniteCounts

/-! ### Equivariance and Automatic Dart-, Edge-, and Face-Freeness on `BaryDart D` -/

section Equivariance

variable {G D : Type*} [Group G] [MulAction G D]

/-- Orientation-preserving `G`-action on `BaryDart D`: `G` acts on `D` and fixes `(b, i)`. -/
instance instMulActionBaryDart : MulAction G (BaryDart D) where
  smul g x := (g • x.1, x.2)
  one_smul x := Prod.ext (one_smul G x.1) rfl
  mul_smul g h x := Prod.ext (mul_smul g h x.1) rfl

@[simp] theorem bary_smul_fst (g : G) (x : BaryDart D) : (g • x).1 = g • x.1 := rfl
@[simp] theorem bary_smul_snd (g : G) (x : BaryDart D) : (g • x).2 = x.2 := rfl

theorem bary_phi_equivariant : Equivariant (bary_phi : Perm (BaryDart D)) G := by
  intro g ⟨_, _, _⟩
  rfl

theorem bary_alpha_equivariant {σ α : Perm D}
    (hσ : Equivariant σ G) (hα : Equivariant α G) :
    Equivariant (bary_alpha σ α) G := by
  intro g ⟨d, b, i⟩
  cases b <;> fin_cases i
  · rfl
  · exact Prod.ext (hα g d) rfl
  · exact Prod.ext (hσ.symm g d) rfl
  · rfl
  · exact Prod.ext (hσ g d) rfl
  · exact Prod.ext (hα.symm g d) rfl

theorem bary_sigma_equivariant {σ α : Perm D}
    (hσ : Equivariant σ G) (hα : Equivariant α G) :
    Equivariant (bary_sigma σ α) G :=
  bary_phi_equivariant.mul (bary_alpha_equivariant hσ hα)

/-- **No Edge Inversion Theorem.** No element `g : G` (even of even order) can ever invert a
barycentric edge, because `G` preserves the chamber bit `Bool` whereas `bary_alpha` negates it. -/
theorem bary_alpha_no_inversion (σ α : Perm D) (g : G) (x : BaryDart D) :
    g • x ≠ bary_alpha σ α x := by
  rcases x with ⟨d, b, i⟩
  intro h
  have hb : b = (bary_alpha σ α (d, b, i)).2.1 := congrArg (fun y : BaryDart D => y.2.1) h
  rw [bary_alpha_bool] at hb
  cases b <;> simp at hb

/-- Free on `D` implies free on `BaryDart D`. -/
theorem bary_darts_free (hfree : ∀ (g : G) (d : D), g • d = d → g = 1)
    (g : G) (x : BaryDart D) (hx : g • x = x) : g = 1 :=
  hfree g x.1 (congrArg Prod.fst hx)

/-- **Automatic Edge-Freeness on `BaryDart D`.** Any dart-free action on `D` acts strictly freely
on all `3|D|` barycentric edges. -/
theorem bary_edges_free {σ α : Perm D} (hσ : Equivariant σ G) (hα : Equivariant α G)
    (hfree : ∀ (g : G) (d : D), g • d = d → g = 1)
    (g : G) (e : Cycles (bary_alpha σ α)) :
    letI := cycleAction (bary_alpha_equivariant hσ hα)
    g • e = e → g = 1 := by
  letI := cycleAction (bary_alpha_equivariant hσ hα)
  let _ := hσ
  induction e using Quotient.inductionOn' with
  | h x =>
    intro he
    have hc : (bary_alpha σ α).SameCycle x (g • x) :=
      (Quotient.exact' (show (Quotient.mk'' (g • x) : Cycles (bary_alpha σ α)) = _ from he)).symm
    rcases sameCycle_involution (bary_alpha_involution σ α) hc with h1 | h1
    · exact bary_darts_free hfree g x h1
    · exact absurd h1 (bary_alpha_no_inversion σ α g x)

/-- **Automatic Face-Freeness on `BaryDart D`.** Any dart-free action on `D` acts strictly freely
on all `2|D|` barycentric triangular faces — resolving face-stabiliser obstructions such as `A₅`'s
order-5 pentagonal face stabilisers on Bring's 120-dart map. -/
theorem bary_faces_free {σ α : Perm D} (hσ : Equivariant σ G) (hα : Equivariant α G)
    (hfree : ∀ (g : G) (d : D), g • d = d → g = 1)
    (g : G) (f : Cycles (bary_sigma σ α * bary_alpha σ α)) :
    letI := cycleAction ((bary_sigma_equivariant hσ hα).mul (bary_alpha_equivariant hσ hα))
    g • f = f → g = 1 := by
  letI := cycleAction ((bary_sigma_equivariant hσ hα).mul (bary_alpha_equivariant hσ hα))
  induction f using Quotient.inductionOn' with
  | h x =>
    intro hf
    have hc : (bary_sigma σ α * bary_alpha σ α).SameCycle x (g • x) :=
      (Quotient.exact'
        (show (Quotient.mk'' (g • x) : Cycles (bary_sigma σ α * bary_alpha σ α)) = _ from hf)).symm
    rw [bary_sigma_mul_bary_alpha] at hc
    obtain ⟨k, hk⟩ := hc
    have h1 : ((bary_phi ^ k) x).1 = (g • x).1 := congrArg Prod.fst hk
    rw [(bary_phi_zpow_chamber k x).1, bary_smul_fst] at h1
    exact hfree g x.1 h1.symm

/-- **Automatic Cyclic Vertex Stabilisers on `BaryDart D`.** -/
theorem bary_vertices_cyclic {σ α : Perm D} (hσ : Equivariant σ G) (hα : Equivariant α G)
    (hfree : ∀ (g : G) (d : D), g • d = d → g = 1)
    (v : Cycles (bary_sigma σ α)) :
    letI := cycleAction (bary_sigma_equivariant hσ hα)
    IsCyclic (stabilizer G v) :=
  cycle_stabilizer_isCyclic (bary_sigma_equivariant hσ hα) (bary_darts_free hfree) v

end Equivariance

end BarycentricSubdivision

/-! ## 3. Branched-Cover Voltage Pullback: Exact Face-Freeness and Connectedness Criteria -/

section BranchedCoverPullback

variable {G E : Type*} [Group G]

/-- Helper constructing an element of `Lift G E` with the `Lift G E` type preserved. -/
def mk_lift (g : G) (x : E) : Lift G E := (g, x)

@[simp] theorem mk_lift_fst (g : G) (x : E) : (mk_lift g x).1 = g := rfl
@[simp] theorem mk_lift_snd (g : G) (x : E) : (mk_lift g x).2 = x := rfl
@[simp] theorem smul_mk_lift (h g : G) (x : E) : h • mk_lift g x = mk_lift (h * g) x := rfl

/-- Composition law for voltage-lifted permutations (`(liftPerm σ νσ * liftPerm α να)` is the lift
of `σ * α` along the composite face voltage `x ↦ να x * νσ (α x)`). -/
theorem liftPerm_mul (σ α : Perm E) (νσ να : E → G) :
    liftPerm σ νσ * liftPerm α να = liftPerm (σ * α) (fun x => να x * νσ (α x)) := by
  ext1 p
  exact Lift.ext' (by simp [Perm.mul_apply, mul_assoc]) rfl

/-- Accumulated monodromy voltage along an `n`-step `φ`-walk starting at `x : E`. -/
def path_voltage (φ : Perm E) (ν : E → G) : ℕ → E → G
  | 0, _ => 1
  | n + 1, x => path_voltage φ ν n x * ν ((φ ^ n) x)

/-- Explicit formula for `n`-th natural powers of `liftPerm φ ν`. -/
theorem liftPerm_pow (φ : Perm E) (ν : E → G) (n : ℕ) (p : Lift G E) :
    ((liftPerm φ ν) ^ n) p = mk_lift (p.1 * path_voltage φ ν n p.2) ((φ ^ n) p.2) := by
  induction n with
  | zero => exact Lift.ext' (by simp [path_voltage]) rfl
  | succ n ih =>
    rw [pow_succ', Perm.mul_apply, ih]
    exact Lift.ext' (by simp [path_voltage, mul_assoc]) (by simp [pow_succ', Perm.mul_apply])

/-- Sufficiency half of `VoltageLift` face-freeness: if every closed `φ`-walk has trivial
monodromy `1`, then `G` acts freely on `Cycles (liftPerm φ ν)`. -/
theorem lift_cycles_free_of_trivial_path_voltage (φ : Perm E) (ν : E → G)
    (htriv : ∀ (x : E) (n : ℕ), (φ ^ n) x = x → path_voltage φ ν n x = 1)
    (h : G) (c : Cycles (liftPerm φ ν)) :
    letI := cycleAction (liftPerm_equivariant φ ν)
    h • c = c → h = 1 := by
  letI := cycleAction (liftPerm_equivariant φ ν)
  have hnat : ∀ (k : G) (p : Lift G E) (n : ℕ), ((liftPerm φ ν) ^ n) p = k • p → k = 1 := by
    intro k p n hn
    rw [liftPerm_pow] at hn
    have hx : (φ ^ n) p.2 = p.2 := congrArg Prod.snd hn
    have hg : p.1 * path_voltage φ ν n p.2 = k * p.1 := congrArg Prod.fst hn
    rw [htriv p.2 n hx, mul_one] at hg
    have := congrArg (· * p.1⁻¹) hg
    simpa using this.symm
  induction c using Quotient.inductionOn' with
  | h p =>
    intro hc
    have hsc : (liftPerm φ ν).SameCycle p (h • p) :=
      (Quotient.exact' (show (Quotient.mk'' (h • p) : Cycles (liftPerm φ ν)) = _ from hc)).symm
    obtain ⟨k, hk⟩ := hsc
    rcases Int.le_total 0 k with hnonneg | hneg
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hnonneg
      rw [zpow_natCast] at hk
      exact hnat h p n hk
    · obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (neg_nonneg.2 hneg)
      have hk' : k = -(n : ℤ) := by omega
      rw [hk'] at hk
      have happ : ((liftPerm φ ν) ^ (n : ℤ)) (((liftPerm φ ν) ^ (-(n : ℤ))) p) =
          ((liftPerm φ ν) ^ (n : ℤ)) (h • p) := congrArg _ hk
      rw [← Perm.mul_apply, ← zpow_add, add_neg_cancel, zpow_zero, Perm.one_apply,
        (liftPerm_equivariant φ ν).zpow (n : ℤ) h p, zpow_natCast] at happ
      have hinv_eq : ((liftPerm φ ν) ^ n) p = h⁻¹ • p := by
        rw [← inv_smul_smul h (((liftPerm φ ν) ^ n) p), ← happ]
      have hinv1 := hnat h⁻¹ p n hinv_eq
      exact inv_eq_one.1 hinv1

/-- Necessity half: if `G` acts freely on `Cycles (liftPerm φ ν)`, every closed `φ`-walk has
trivial `path_voltage`. -/
theorem trivial_path_voltage_of_lift_cycles_free (φ : Perm E) (ν : E → G)
    (hfree : letI := cycleAction (liftPerm_equivariant φ ν)
      ∀ (h : G) (c : Cycles (liftPerm φ ν)), h • c = c → h = 1)
    (x : E) (n : ℕ) (hx : (φ ^ n) x = x) :
    path_voltage φ ν n x = 1 := by
  letI := cycleAction (liftPerm_equivariant φ ν)
  set w := path_voltage φ ν n x
  have hfix : w • (Quotient.mk'' (mk_lift (1 : G) x) : Cycles (liftPerm φ ν)) =
      Quotient.mk'' (mk_lift (1 : G) x) := by
    apply Quotient.sound
    refine ⟨-(n : ℤ), ?_⟩
    have hpow : ((liftPerm φ ν) ^ (n : ℤ)) (mk_lift (1 : G) x) = mk_lift w x := by
      rw [zpow_natCast, liftPerm_pow, mk_lift_fst, mk_lift_snd, one_mul, hx]
    have happ : ((liftPerm φ ν) ^ (-(n : ℤ))) (((liftPerm φ ν) ^ (n : ℤ)) (mk_lift (1 : G) x)) =
        ((liftPerm φ ν) ^ (-(n : ℤ))) (mk_lift w x) := congrArg _ hpow
    rw [← Perm.mul_apply, ← zpow_add, neg_add_cancel, zpow_zero, Perm.one_apply] at happ
    change ((liftPerm φ ν) ^ (-(n : ℤ))) (w • mk_lift (1 : G) x) = mk_lift (1 : G) x
    rw [smul_mk_lift, mul_one]
    exact happ.symm
  exact hfree w _ hfix

/-- **Exact Face-Freeness Criterion (`VoltageLift` Open Item 1 Closed).** `G` acts freely on the
cycles of `liftPerm φ ν` **iff** every closed base walk has trivial `path_voltage`. -/
theorem lift_cycles_free_iff_trivial_path_voltage (φ : Perm E) (ν : E → G) :
    (letI := cycleAction (liftPerm_equivariant φ ν)
      ∀ (h : G) (c : Cycles (liftPerm φ ν)), h • c = c → h = 1) ↔
    (∀ (x : E) (n : ℕ), (φ ^ n) x = x → path_voltage φ ν n x = 1) :=
  ⟨trivial_path_voltage_of_lift_cycles_free φ ν, lift_cycles_free_of_trivial_path_voltage φ ν⟩

/-- Left sheet action preserves the `<liftPerm σ νσ, liftPerm α να>` orbit relation. -/
theorem lift_orbit_smul {σ α : Perm E} {νσ να : E → G} (k : G) {p q : Lift G E}
    (h : orbitSetoid (liftPerm σ νσ) (liftPerm α να) p q) :
    orbitSetoid (liftPerm σ νσ) (liftPerm α να) (k • p) (k • q) := by
  induction h with
  | rel u v huv =>
    rcases huv with rfl | rfl
    · rw [← liftPerm_equivariant σ νσ k u]
      exact EqvGen.rel _ _ (Or.inl rfl)
    · rw [← liftPerm_equivariant α να k u]
      exact EqvGen.rel _ _ (Or.inr rfl)
  | refl _ => exact EqvGen.refl _
  | symm _ _ _ ih => exact EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih1 ih2 => exact EqvGen.trans _ _ _ ih1 ih2

/-- Every base `<σ, α>`-path lifts to some sheet in `Lift G E`. -/
theorem exists_sheet_lift_of_base_orbit (σ α : Perm E) (νσ να : E → G) {x y : E}
    (hxy : orbitSetoid σ α x y) :
    ∃ g : G, orbitSetoid (liftPerm σ νσ) (liftPerm α να) (mk_lift 1 x) (mk_lift g y) := by
  induction hxy with
  | rel u v huv =>
    rcases huv with rfl | rfl
    · have hstep : mk_lift (νσ u) (σ u) = liftPerm σ νσ (mk_lift 1 u) :=
        Lift.ext' (one_mul (νσ u)).symm rfl
      exact ⟨νσ u, EqvGen.rel _ _ (Or.inl hstep)⟩
    · have hstep : mk_lift (να u) (α u) = liftPerm α να (mk_lift 1 u) :=
        Lift.ext' (one_mul (να u)).symm rfl
      exact ⟨να u, EqvGen.rel _ _ (Or.inr hstep)⟩
  | refl _ => exact ⟨1, EqvGen.refl _⟩
  | symm u v _ ih =>
    obtain ⟨g, hg⟩ := ih
    refine ⟨g⁻¹, ?_⟩
    have h := lift_orbit_smul g⁻¹ hg
    rw [smul_mk_lift, mul_one, smul_mk_lift, inv_mul_cancel] at h
    exact EqvGen.symm _ _ h
  | trans u v w _ _ ih1 ih2 =>
    obtain ⟨g₁, hg₁⟩ := ih1
    obtain ⟨g₂, hg₂⟩ := ih2
    refine ⟨g₁ * g₂, EqvGen.trans _ _ _ hg₁ ?_⟩
    have h := lift_orbit_smul g₁ hg₂
    rwa [smul_mk_lift, mul_one, smul_mk_lift] at h

/-- The monodromy subgroup at base dart `x₀ : E`: sheets over `x₀` reachable from `(1, x₀)`
along lifted `<σ, α>`-walks. -/
def monodromy_subgroup (σ α : Perm E) (νσ να : E → G) (x₀ : E) : Subgroup G where
  carrier := { g : G | orbitSetoid (liftPerm σ νσ) (liftPerm α να) (mk_lift 1 x₀) (mk_lift g x₀) }
  one_mem' := EqvGen.refl _
  mul_mem' {a b} ha hb := by
    have hb' := lift_orbit_smul a hb
    rw [smul_mk_lift, mul_one, smul_mk_lift] at hb'
    exact EqvGen.trans _ _ _ ha hb'
  inv_mem' {a} ha := by
    have ha' := lift_orbit_smul a⁻¹ ha
    rw [smul_mk_lift, mul_one, smul_mk_lift, inv_mul_cancel] at ha'
    exact EqvGen.symm _ _ ha'

/-- **Exact Connectedness Criterion (`VoltageLift` Open Item 2 Closed).** Over a connected base
map `(E, σ, α)`, the lifted map on `Lift G E` is connected **iff** the monodromy subgroup at `x₀`
is all of `G`. -/
theorem orbits_liftPerm_eq_one_iff_monodromy_eq_top
    [Fintype G] [DecidableEq G] [Fintype E] [DecidableEq E]
    (σ α : Perm E) (νσ να : E → G) (x₀ : E)
    (hbase : orbits σ α = 1) :
    (letI : Fintype (Lift G E) := inferInstanceAs (Fintype (G × E))
     letI : DecidableEq (Lift G E) := inferInstanceAs (DecidableEq (G × E))
     orbits (liftPerm σ νσ) (liftPerm α να) = 1) ↔
    monodromy_subgroup σ α νσ να x₀ = ⊤ := by
  letI : Fintype (Lift G E) := inferInstanceAs (Fintype (G × E))
  letI : DecidableEq (Lift G E) := inferInstanceAs (DecidableEq (G × E))
  constructor
  · intro hconn
    haveI : Subsingleton (Quotient (orbitSetoid (liftPerm σ νσ) (liftPerm α να))) :=
      (Nat.card_eq_one_iff_unique.1 hconn).1
    rw [eq_top_iff]
    intro g _
    exact Quotient.exact
      (Subsingleton.elim
        (Quotient.mk (orbitSetoid (liftPerm σ νσ) (liftPerm α να)) (mk_lift 1 x₀))
        (Quotient.mk (orbitSetoid (liftPerm σ νσ) (liftPerm α να)) (mk_lift g x₀)))
  · intro htop
    have hbase_all : ∀ x : E, orbitSetoid σ α x₀ x := by
      haveI : Subsingleton (Quotient (orbitSetoid σ α)) :=
        ((Nat.card_eq_one_iff_unique (α := Quotient (orbitSetoid σ α))).1 hbase).1
      exact fun x => Quotient.exact
        (Subsingleton.elim (Quotient.mk (orbitSetoid σ α) x₀) (Quotient.mk (orbitSetoid σ α) x))
    have hall : ∀ p : Lift G E,
        orbitSetoid (liftPerm σ νσ) (liftPerm α να) (mk_lift 1 x₀) p := by
      rintro ⟨g, x⟩
      obtain ⟨gx, hgx⟩ := exists_sheet_lift_of_base_orbit σ α νσ να (hbase_all x)
      have hmem : g * gx⁻¹ ∈ monodromy_subgroup σ α νσ να x₀ := by
        rw [htop]; trivial
      have hshift := lift_orbit_smul (g * gx⁻¹) hgx
      rw [smul_mk_lift, mul_one, smul_mk_lift, inv_mul_cancel_right] at hshift
      exact EqvGen.trans _ _ _ hmem hshift
    rw [orbits, Nat.card_eq_one_iff_unique]
    refine ⟨⟨fun a b => ?_⟩, ⟨Quotient.mk _ (mk_lift 1 x₀)⟩⟩
    induction a using Quotient.inductionOn with
    | h p =>
    induction b using Quotient.inductionOn with
    | h q =>
      exact Quotient.sound (EqvGen.trans _ _ _ (EqvGen.symm _ _ (hall p)) (hall q))

/-- **Upgraded Branched-Cover Pullback `χ ≤ -6` Theorem (`qou-yslf`).** Given a connected base map
`(E, σ, α)` of `X / A₅` whose face loops have trivial monodromy (`path_voltage = 1`, i.e. all
branch values lie at base vertices) and whose monodromy generates `A₅`, the voltage-lifted map has
all four hypotheses of `chi_le_neg_six_of_A5_map` derived automatically, forcing `χ ≤ -6` when
hyperbolic. -/
theorem chi_le_neg_six_of_A5_branched_pullback
    {E : Type*} [Fintype E] [DecidableEq E]
    (M_base : OrientableCombinatorialSurface E)
    (x₀ : E) (νσ να : E → alternatingGroup (Fin 5))
    (hν : ∀ x, να (M_base.alpha x) = (να x)⁻¹)
    (hface_triv : ∀ (x : E) (n : ℕ), ((M_base.sigma * M_base.alpha) ^ n) x = x →
      path_voltage (M_base.sigma * M_base.alpha)
        (fun y => να y * νσ (M_base.alpha y)) n x = 1)
    (hmono : monodromy_subgroup M_base.sigma M_base.alpha νσ να x₀ = ⊤)
    (hχ2 :
      letI : Fintype (Lift (alternatingGroup (Fin 5)) E) :=
        inferInstanceAs (Fintype (alternatingGroup (Fin 5) × E))
      letI : DecidableEq (Lift (alternatingGroup (Fin 5)) E) :=
        inferInstanceAs (DecidableEq (alternatingGroup (Fin 5) × E))
      (numCycles (liftPerm M_base.sigma νσ) : ℤ) - numCycles (liftPerm M_base.alpha να)
        + numCycles (liftPerm M_base.sigma νσ * liftPerm M_base.alpha να) ≤ -2) :
    letI : Fintype (Lift (alternatingGroup (Fin 5)) E) :=
      inferInstanceAs (Fintype (alternatingGroup (Fin 5) × E))
    letI : DecidableEq (Lift (alternatingGroup (Fin 5)) E) :=
      inferInstanceAs (DecidableEq (alternatingGroup (Fin 5) × E))
    (numCycles (liftPerm M_base.sigma νσ) : ℤ) - numCycles (liftPerm M_base.alpha να)
      + numCycles (liftPerm M_base.sigma νσ * liftPerm M_base.alpha να) ≤ -6 := by
  haveI : Nonempty E := M_base.nonempty_dart
  letI : Fintype (Lift (alternatingGroup (Fin 5)) E) :=
    inferInstanceAs (Fintype (alternatingGroup (Fin 5) × E))
  letI : DecidableEq (Lift (alternatingGroup (Fin 5)) E) :=
    inferInstanceAs (DecidableEq (alternatingGroup (Fin 5) × E))
  have hconn : orbits (liftPerm M_base.sigma νσ) (liftPerm M_base.alpha να) = 1 :=
    (orbits_liftPerm_eq_one_iff_monodromy_eq_top
      M_base.sigma M_base.alpha νσ να x₀ M_base.connected).2 hmono
  have hFA :
      letI := cycleAction
        ((liftPerm_equivariant M_base.sigma νσ).mul (liftPerm_equivariant M_base.alpha να))
      ∀ (g : alternatingGroup (Fin 5))
        (f : Cycles (liftPerm M_base.sigma νσ * liftPerm M_base.alpha να)),
        g • f = f → g = 1 := by
    intro g f hf
    let νφ : E → alternatingGroup (Fin 5) := fun y => να y * νσ (M_base.alpha y)
    have hmul := liftPerm_mul M_base.sigma M_base.alpha νσ να
    let f' : Cycles (liftPerm (M_base.sigma * M_base.alpha) νφ) :=
      Quotient.map' id (fun a b hab => by rwa [← hmul]) f
    have hf' :
        (letI := cycleAction (liftPerm_equivariant (M_base.sigma * M_base.alpha) νφ)
         g • f' = f') := by
      induction f using Quotient.inductionOn' with
      | h p =>
        letI := cycleAction
          ((liftPerm_equivariant M_base.sigma νσ).mul (liftPerm_equivariant M_base.alpha να))
        have hsc : (liftPerm M_base.sigma νσ * liftPerm M_base.alpha να).SameCycle p (g • p) :=
          (Quotient.exact'
            (show (Quotient.mk'' (g • p) :
              Cycles (liftPerm M_base.sigma νσ * liftPerm M_base.alpha να)) = _ from hf)).symm
        rw [hmul] at hsc
        exact Quotient.sound hsc.symm
    exact lift_cycles_free_of_trivial_path_voltage
      (M_base.sigma * M_base.alpha) νφ hface_triv g f' hf'
  exact QOU.BringsSurface.A5VoltageMapChi.chi_le_neg_six_of_A5_voltage_map
    M_base.sigma M_base.alpha νσ να
    M_base.alpha_involution M_base.alpha_fixedPointFree hν hconn hFA hχ2

end BranchedCoverPullback

/-! ## 4. Concrete `(2, 4, 5)` Hurwitz Pillowcase Pullback and Bring's Surface Capstone -/

section BringInstantiation

open QOU.BringsSurface.BringMapChain

/-- Bring's 120-dart `{5, 4}` map packaged as an `OrientableCombinatorialSurface`. -/
def bring_surface : OrientableCombinatorialSurface Dart where
  nonempty_dart := ⟨1⟩
  sigma := σ
  alpha := α
  alpha_involution := bring_isMap.1
  alpha_fixedPointFree := bring_isMap.2
  connected := bring_connected

/-- Bring's `720`-dart / `240`-triangle `(2, 4, 5)` barycentric triangulation. -/
def bring_bary_surface : OrientableCombinatorialSurface (BaryDart Dart) :=
  barycentric_surface bring_surface

theorem bring_bary_card_darts : Fintype.card (BaryDart Dart) = 720 := by
  simp only [BaryDart, Dart, Fintype.card_prod, Fintype.card_perm, Fintype.card_bool,
    Fintype.card_fin]
  decide

theorem bring_bary_counts :
    bring_bary_surface.num_vertices = 114 ∧
    bring_bary_surface.num_edges = 360 ∧
    bring_bary_surface.num_faces = 240 := by
  refine ⟨?_, ?_, ?_⟩
  · show numCycles (bary_sigma σ α) = 114
    rw [numCycles_bary_sigma, numCycles_σ, numCycles_α, numCycles_σα]
  · show numCycles (bary_alpha σ α) = 360
    rw [numCycles_bary_alpha]
    simp only [Dart, Fintype.card_perm, Fintype.card_fin]
    decide
  · show numCycles (bary_sigma σ α * bary_alpha σ α) = 240
    rw [numCycles_bary_faces]
    simp only [Dart, Fintype.card_perm, Fintype.card_fin]
    decide

theorem bring_bary_euler_and_genus :
    bring_bary_surface.euler_char = -6 ∧ bring_bary_surface.genus = 4 := by
  have he : bring_bary_surface.euler_char = -6 := by
    rw [bring_bary_surface, barycentric_surface_euler_char]
    exact bring_chi
  refine ⟨he, (bring_bary_surface.genus_unique (by rw [he]; norm_num)).symm⟩

/-- `A₅` commutes with `σ` and `α` on `BringMapChain.Dart`. -/
theorem bring_A5_equivariant :
    Equivariant σ (alternatingGroup (Fin 5)) ∧ Equivariant α (alternatingGroup (Fin 5)) :=
  ⟨fun g x => bring_S5_equivariant.1 (g : Perm (Fin 5)) x,
   fun g x => bring_S5_equivariant.2 (g : Perm (Fin 5)) x⟩

/-- `A₅` acts freely on `BringMapChain.Dart`. -/
theorem bring_A5_free (g : alternatingGroup (Fin 5)) (x : Dart) (hx : g • x = x) : g = 1 :=
  Subtype.ext (bring_S5_free (g : Perm (Fin 5)) x hx)

/-- `A₅`-equivariance of `bring_bary_surface.sigma` and `bring_bary_surface.alpha`. -/
theorem bring_bary_A5_equivariant :
    Equivariant bring_bary_surface.sigma (alternatingGroup (Fin 5)) ∧
    Equivariant bring_bary_surface.alpha (alternatingGroup (Fin 5)) :=
  ⟨bary_sigma_equivariant bring_A5_equivariant.1 bring_A5_equivariant.2,
   bary_alpha_equivariant bring_A5_equivariant.1 bring_A5_equivariant.2⟩

/-- `S₅`-equivariance of `bring_bary_surface.sigma` and `bring_bary_surface.alpha`. -/
theorem bring_bary_S5_equivariant :
    Equivariant bring_bary_surface.sigma (Perm (Fin 5)) ∧
    Equivariant bring_bary_surface.alpha (Perm (Fin 5)) :=
  ⟨bary_sigma_equivariant bring_S5_equivariant.1 bring_S5_equivariant.2,
   bary_alpha_equivariant bring_S5_equivariant.1 bring_S5_equivariant.2⟩

/-- **Closes `BringMapChain.lean:56–58` (`A₅` face-freeness gap):** on `bring_bary_surface`,
`A₅` acts strictly freely on ALL 360 edges AND ALL 240 triangular faces, with cyclic vertex
stabilisers. -/
theorem bring_bary_A5_free_edges_and_faces :
    (letI := cycleAction bring_bary_A5_equivariant.2
     ∀ (g : alternatingGroup (Fin 5)) (e : Cycles bring_bary_surface.alpha), g • e = e → g = 1) ∧
    (letI := cycleAction (bring_bary_A5_equivariant.1.mul bring_bary_A5_equivariant.2)
     ∀ (g : alternatingGroup (Fin 5))
       (f : Cycles (bring_bary_surface.sigma * bring_bary_surface.alpha)), g • f = f → g = 1) ∧
    (letI := cycleAction bring_bary_A5_equivariant.1
     ∀ v : Cycles bring_bary_surface.sigma, IsCyclic (stabilizer (alternatingGroup (Fin 5)) v)) :=
  ⟨bary_edges_free bring_A5_equivariant.1 bring_A5_equivariant.2 bring_A5_free,
   bary_faces_free bring_A5_equivariant.1 bring_A5_equivariant.2 bring_A5_free,
   bary_vertices_cyclic bring_A5_equivariant.1 bring_A5_equivariant.2 bring_A5_free⟩

/-- On `bring_bary_surface`, `S₅` also acts strictly freely on ALL 360 edges and ALL 240 faces,
with cyclic vertex stabilisers. -/
theorem bring_bary_S5_free_edges_and_faces :
    (letI := cycleAction bring_bary_S5_equivariant.2
     ∀ (g : Perm (Fin 5)) (e : Cycles bring_bary_surface.alpha), g • e = e → g = 1) ∧
    (letI := cycleAction (bring_bary_S5_equivariant.1.mul bring_bary_S5_equivariant.2)
     ∀ (g : Perm (Fin 5))
       (f : Cycles (bring_bary_surface.sigma * bring_bary_surface.alpha)), g • f = f → g = 1) ∧
    (letI := cycleAction bring_bary_S5_equivariant.1
     ∀ v : Cycles bring_bary_surface.sigma, IsCyclic (stabilizer (Perm (Fin 5)) v)) :=
  ⟨bary_edges_free bring_S5_equivariant.1 bring_S5_equivariant.2 bring_S5_free,
   bary_faces_free bring_S5_equivariant.1 bring_S5_equivariant.2 bring_S5_free,
   bary_vertices_cyclic bring_S5_equivariant.1 bring_S5_equivariant.2 bring_S5_free⟩

/-- **Unconditional Instantiation of `chi_le_neg_six_of_A5_map` on `bring_bary_surface`
(discharging `BringMapChain.lean:57`).** -/
theorem bring_bary_satisfies_A5_least_hyperbolic_chi :
    (numCycles bring_bary_surface.sigma : ℤ) - numCycles bring_bary_surface.alpha
      + numCycles (bring_bary_surface.sigma * bring_bary_surface.alpha) ≤ -6 := by
  haveI : Nonempty (BaryDart Dart) := bring_bary_surface.nonempty_dart
  refine chi_le_neg_six_of_A5_map
    bring_bary_surface.sigma bring_bary_surface.alpha
    bring_bary_surface.alpha_involution bring_bary_surface.alpha_fixedPointFree
    bring_bary_surface.connected
    (alternatingGroup (Fin 5)) (MulEquiv.refl _)
    bring_bary_A5_equivariant.1 bring_bary_A5_equivariant.2
    bring_bary_A5_free_edges_and_faces.1
    bring_bary_A5_free_edges_and_faces.2.1
    bring_bary_A5_free_edges_and_faces.2.2 ?_
  have hχ : (numCycles bring_bary_surface.sigma : ℤ) - numCycles bring_bary_surface.alpha
      + numCycles (bring_bary_surface.sigma * bring_bary_surface.alpha) = -6 :=
    bring_bary_euler_and_genus.1
  omega

/-- **Unconditional Instantiation of the M3 Capstone `chi_eq_neg_six_of_equivariant_map` on
`bring_bary_surface`.** -/
theorem bring_bary_satisfies_equivariant_map_capstone :
    (numCycles bring_bary_surface.sigma : ℤ) - numCycles bring_bary_surface.alpha
      + numCycles (bring_bary_surface.sigma * bring_bary_surface.alpha) = -6 := by
  haveI : Nonempty (BaryDart Dart) := bring_bary_surface.nonempty_dart
  have hχ : (numCycles bring_bary_surface.sigma : ℤ) - numCycles bring_bary_surface.alpha
      + numCycles (bring_bary_surface.sigma * bring_bary_surface.alpha) = -6 :=
    bring_bary_euler_and_genus.1
  exact chi_eq_neg_six_of_equivariant_map
    bring_bary_surface.sigma bring_bary_surface.alpha
    bring_bary_surface.alpha_involution bring_bary_surface.alpha_fixedPointFree
    bring_bary_surface.connected
    (alternatingGroup (Fin 5)) (Perm (Fin 5)) (MulEquiv.refl _) (MulEquiv.refl _)
    bring_bary_A5_equivariant.1 bring_bary_A5_equivariant.2
    bring_bary_S5_equivariant.1 bring_bary_S5_equivariant.2
    bring_bary_A5_free_edges_and_faces.1
    bring_bary_A5_free_edges_and_faces.2.1
    bring_bary_S5_free_edges_and_faces.1
    bring_bary_S5_free_edges_and_faces.2.1
    bring_bary_A5_free_edges_and_faces.2.2
    bring_bary_S5_free_edges_and_faces.2.2
    (by omega) (Or.inr (Or.inr (Or.inl hχ)))

/-! ### Explicit `(2, 4, 5)` Hurwitz Pillowcase Triangulation of `S²` and Voltage Pullback -/

/-- The 6-dart `(2, 4, 5)` Hurwitz pillowcase triangulation of `S² = Bring / S₅`, constructed as
`BaryDart Unit` (`3` vertices, `3` edges, `2` triangular faces, `χ = 2`, `g = 0`). -/
def hurwitz_pillowcase_surface : OrientableCombinatorialSurface (BaryDart Unit) where
  nonempty_dart := ⟨((), false, 0)⟩
  sigma := bary_sigma (1 : Perm Unit) 1
  alpha := bary_alpha (1 : Perm Unit) 1
  alpha_involution := bary_alpha_involution 1 1
  alpha_fixedPointFree := bary_alpha_fixedPointFree 1 1
  connected := by
    rw [barycentric_orbits_eq, orbits, Nat.card_eq_one_iff_unique]
    exact ⟨⟨fun a b => Quotient.inductionOn₂ a b fun ⟨⟩ ⟨⟩ => rfl⟩, ⟨Quotient.mk _ ()⟩⟩

theorem hurwitz_pillowcase_counts_and_genus :
    hurwitz_pillowcase_surface.num_vertices = 3 ∧
    hurwitz_pillowcase_surface.num_edges = 3 ∧
    hurwitz_pillowcase_surface.num_faces = 2 ∧
    hurwitz_pillowcase_surface.euler_char = 2 ∧
    hurwitz_pillowcase_surface.genus = 0 := by
  have h1 : numCycles (1 : Perm Unit) = 1 := by
    rw [numCycles_one, Fintype.card_unit]
  have hV : hurwitz_pillowcase_surface.num_vertices = 3 := by
    show numCycles (bary_sigma (1 : Perm Unit) 1) = 3
    rw [numCycles_bary_sigma, mul_one, h1]
  have hE : hurwitz_pillowcase_surface.num_edges = 3 := by
    show numCycles (bary_alpha (1 : Perm Unit) 1) = 3
    rw [numCycles_bary_alpha, Fintype.card_unit]
  have hF : hurwitz_pillowcase_surface.num_faces = 2 := by
    show numCycles (bary_sigma (1 : Perm Unit) 1 * bary_alpha (1 : Perm Unit) 1) = 2
    rw [numCycles_bary_faces, Fintype.card_unit]
  have hχ : hurwitz_pillowcase_surface.euler_char = 2 := by
    unfold OrientableCombinatorialSurface.euler_char
    rw [hV, hE, hF]
    norm_num
  refine ⟨hV, hE, hF, hχ, ?_⟩
  exact (hurwitz_pillowcase_surface.genus_unique (by rw [hχ]; norm_num)).symm

/-- `S₅`-monodromy edge voltage on `hurwitz_pillowcase_surface`: `1` across `V–E`, `A` across
`E–F`, and `S⁻¹`/`S` across `F–V` (yielding vertex monodromies `(S, A, (A * S)⁻¹)` of orders
`(4, 2, 5)`). -/
def hurwitz_nu_alpha : BaryDart Unit → Perm (Fin 5)
  | ((), false, 0) => 1
  | ((), false, 1) => A
  | ((), false, 2) => S⁻¹
  | ((), true,  0) => 1
  | ((), true,  1) => S
  | ((), true,  2) => A⁻¹

/-- Matching vertex voltage `hurwitz_nu_sigma x := (hurwitz_nu_alpha (bary_alpha 1 1 x))⁻¹` so
every triangular face of `S²` has identically trivial face voltage `1`. -/
def hurwitz_nu_sigma (x : BaryDart Unit) : Perm (Fin 5) :=
  (hurwitz_nu_alpha (bary_alpha 1 1 x))⁻¹

theorem hurwitz_nu_alpha_inv_symm (x : BaryDart Unit) :
    hurwitz_nu_alpha (hurwitz_pillowcase_surface.alpha x) = (hurwitz_nu_alpha x)⁻¹ := by
  rcases x with ⟨⟨⟩, b, i⟩
  cases b <;> fin_cases i <;> simp [hurwitz_pillowcase_surface, bary_alpha, hurwitz_nu_alpha]

/-- Every base face step of the `(2, 4, 5)` pillowcase has voltage `1` (branch values sit purely
at the three vertices of `S²`). -/
theorem hurwitz_face_step_voltage_eq_one (x : BaryDart Unit) :
    hurwitz_nu_alpha x * hurwitz_nu_sigma (hurwitz_pillowcase_surface.alpha x) = 1 := by
  rcases x with ⟨⟨⟩, b, i⟩
  cases b <;> fin_cases i <;>
    simp [hurwitz_nu_sigma, hurwitz_pillowcase_surface, bary_alpha, hurwitz_nu_alpha]

theorem hurwitz_face_path_voltage_eq_one (x : BaryDart Unit) (n : ℕ) :
    path_voltage (hurwitz_pillowcase_surface.sigma * hurwitz_pillowcase_surface.alpha)
      (fun y => hurwitz_nu_alpha y * hurwitz_nu_sigma (hurwitz_pillowcase_surface.alpha y)) n x =
    1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [path_voltage, ih, hurwitz_face_step_voltage_eq_one, mul_one]

/-- `S₅`-equivariant dart bijection between the voltage pullback `Lift S₅ (BaryDart Unit)` of `S²`
and `BaryDart BringMapChain.Dart`. -/
def hurwitz_pullback_equiv : Lift (Perm (Fin 5)) (BaryDart Unit) ≃ BaryDart Dart where
  toFun p := (p.1, p.2.2)
  invFun x := (x.1, ((), x.2))
  left_inv := fun ⟨_, ⟨⟩, _, _⟩ => rfl
  right_inv := fun ⟨_, _, _⟩ => rfl

theorem hurwitz_pullback_equiv_apply (p : Lift (Perm (Fin 5)) (BaryDart Unit)) :
    hurwitz_pullback_equiv p = (p.1, p.2.2) := rfl

theorem hurwitz_pullback_equiv_symm_apply (x : BaryDart Dart) :
    hurwitz_pullback_equiv.symm x = (x.1, ((), x.2)) := rfl

/-- **Branched-Cover Pullback Identification (`S² → Bring`).** `hurwitz_pullback_equiv`
intertwines the `S₅` actions, sends `liftPerm hurwitz_pillowcase_surface.sigma hurwitz_nu_sigma`
to `bring_bary_surface.sigma`, and sends `liftPerm hurwitz_pillowcase_surface.alpha hurwitz_nu_alpha`
to `bring_bary_surface.alpha`. -/
theorem hurwitz_pullback_isomorphic_to_bring_bary :
    (∀ (g : Perm (Fin 5)) (p : Lift (Perm (Fin 5)) (BaryDart Unit)),
      hurwitz_pullback_equiv (g • p) = g • hurwitz_pullback_equiv p) ∧
    hurwitz_pullback_equiv.permCongr
      (liftPerm hurwitz_pillowcase_surface.sigma hurwitz_nu_sigma) =
      bring_bary_surface.sigma ∧
    hurwitz_pullback_equiv.permCongr
      (liftPerm hurwitz_pillowcase_surface.alpha hurwitz_nu_alpha) =
      bring_bary_surface.alpha := by
  refine ⟨fun _ _ => rfl, ?_, ?_⟩
  · ext1 ⟨g, b, i⟩
    cases b <;> fin_cases i <;>
      simp [Equiv.permCongr_apply, hurwitz_pullback_equiv_apply, hurwitz_pullback_equiv_symm_apply,
        hurwitz_pillowcase_surface, hurwitz_nu_sigma, hurwitz_nu_alpha,
        bring_bary_surface, barycentric_surface, bring_surface,
        bary_sigma, bary_phi, bary_alpha, σ, α, Perm.mul_apply] <;>
      (erw [liftPerm_fst, liftPerm_snd]) <;>
      simp [hurwitz_nu_sigma, hurwitz_nu_alpha, bary_sigma, bary_phi, bary_alpha, σ, α, Perm.mul_apply]
  · ext1 ⟨g, b, i⟩
    cases b <;> fin_cases i <;>
      simp [Equiv.permCongr_apply, hurwitz_pullback_equiv_apply, hurwitz_pullback_equiv_symm_apply,
        hurwitz_pillowcase_surface, hurwitz_nu_alpha,
        bring_bary_surface, barycentric_surface, bring_surface,
        bary_alpha, σ, α] <;>
      (erw [liftPerm_fst, liftPerm_snd]) <;>
      simp [hurwitz_nu_alpha, bary_alpha, σ, α]

/-- The `(2, 4, 5)` pillowcase monodromy subgroup at `((), false, 0)` is all of `S₅`. -/
theorem hurwitz_monodromy_eq_top :
    monodromy_subgroup hurwitz_pillowcase_surface.sigma hurwitz_pillowcase_surface.alpha
      hurwitz_nu_sigma hurwitz_nu_alpha ((), false, 0) = ⊤ := by
  letI : Fintype (Lift (Perm (Fin 5)) (BaryDart Unit)) :=
    inferInstanceAs (Fintype (Perm (Fin 5) × BaryDart Unit))
  letI : DecidableEq (Lift (Perm (Fin 5)) (BaryDart Unit)) :=
    inferInstanceAs (DecidableEq (Perm (Fin 5) × BaryDart Unit))
  rw [← orbits_liftPerm_eq_one_iff_monodromy_eq_top
    hurwitz_pillowcase_surface.sigma hurwitz_pillowcase_surface.alpha
    hurwitz_nu_sigma hurwitz_nu_alpha ((), false, 0) hurwitz_pillowcase_surface.connected]
  have hσ_eq := hurwitz_pullback_isomorphic_to_bring_bary.2.1
  have hα_eq := hurwitz_pullback_isomorphic_to_bring_bary.2.2
  have horb : orbits
      (liftPerm hurwitz_pillowcase_surface.sigma hurwitz_nu_sigma)
      (liftPerm hurwitz_pillowcase_surface.alpha hurwitz_nu_alpha) =
      orbits bring_bary_surface.sigma bring_bary_surface.alpha := by
    rw [← hσ_eq, ← hα_eq]
    unfold orbits
    refine Nat.card_congr
      { toFun := Quotient.lift
          (fun p => Quotient.mk _ (hurwitz_pullback_equiv p))
          (fun p q hpq => Quotient.sound <| by
            induction hpq with
            | rel u v huv =>
              rcases huv with rfl | rfl
              · exact EqvGen.rel _ _ (Or.inl (by simp [Equiv.permCongr_apply]))
              · exact EqvGen.rel _ _ (Or.inr (by simp [Equiv.permCongr_apply]))
            | refl _ => exact EqvGen.refl _
            | symm _ _ _ ih => exact EqvGen.symm _ _ ih
            | trans _ _ _ _ _ ih1 ih2 => exact EqvGen.trans _ _ _ ih1 ih2)
        invFun := Quotient.lift
          (fun x => Quotient.mk _ (hurwitz_pullback_equiv.symm x))
          (fun x y hxy => Quotient.sound <| by
            induction hxy with
            | rel u v huv =>
              rcases huv with rfl | rfl
              · exact EqvGen.rel _ _ (Or.inl (by simp [Equiv.permCongr_apply]))
              · exact EqvGen.rel _ _ (Or.inr (by simp [Equiv.permCongr_apply]))
            | refl _ => exact EqvGen.refl _
            | symm _ _ _ ih => exact EqvGen.symm _ _ ih
            | trans _ _ _ _ _ ih1 ih2 => exact EqvGen.trans _ _ _ ih1 ih2)
        left_inv := fun q => Quotient.inductionOn q fun p => by simp
        right_inv := fun q => Quotient.inductionOn q fun x => by simp }
  rw [horb, bring_bary_surface.connected]

end BringInstantiation

end QOU.BringsSurface.EquivariantSurfaceAndBranchedPullback
