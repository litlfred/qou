/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import BraidKnotOctonion.QuantumPlaneCovariantEnd

/-!
# Wess–Zumino derivatives on the quantum plane, and the Casimir

Follow-on to `QuantumPlaneCovariantEnd`. On the quantum plane `P = R⟨u, v⟩ / (u v = q v u)`
over a commutative ring `R` with `q qi = 1`, the Wess–Zumino covariant calculus has partial
derivatives `∂_u, ∂_v` fixed by `∂_u(1) = ∂_v(1) = 0` and the commutation rules

    `∂_u u = 1 + q² u ∂_u + (q² − 1) v ∂_v,   ∂_u v = q v ∂_u,`
    `∂_v u = q u ∂_v,                          ∂_v v = 1 + q² v ∂_v.`

This file builds them (`du`, `dv`) and proves:

* **The derivatives `q`-commute** (`dv_du`): `∂_v ∂_u = q ∂_u ∂_v`. Hence the second-order
  operator contracted with the `q`-antisymmetric form, `∂_u ∂_v − qi ∂_v ∂_u`, is zero
  (`epsLaplacian_eq_zero`): in two dimensions the Wess–Zumino second-order `q`-Laplacian
  `∂ᵀ ε_q ∂` vanishes identically, as the classical `ε^{ij} ∂_i ∂_j` does.
* **The dilatation** `Λ = 1 + (q² − 1)(u ∂_u + v ∂_v)` is the grading automorphism
  `u ↦ q² u, v ↦ q² v` (`dilat_eq`), so it acts as `q^{2k}` in degree `k`.
* **The Casimir is a function of the dilatation** (`casimir_sq`):

    `Δ_q² = q² Λ + qi² Λ⁻¹ + 2`,

  with `Δ_q` the cleared Casimir of `CovariantQLaplacian` acting through `planeRep`. So the
  first-order Wess–Zumino calculus already determines `Δ_q²`, through `Λ`.

The derivatives are built as one algebra map `P → End(P × P × P)`,
`x ↦ ((f, a, b) ↦ (x f, ∂_u(x f), ∂_v(x f)))` written on the generators, so only the one
relation `u v = q v u` is checked. Ring arithmetic only; no division, no measured value.

The last section builds the Wess–Zumino first-order calculus itself (forms `du f + dv g`, the
bimodule relations, the Leibniz rule) and shows that at `q² = −1` the two-form `du ∧ du` survives
in the maximal prolongation (`wedge_prolongation`, `wedge_du_du`).

-- Ref: [wess-zumino1991] Wess, Zumino, Nucl. Phys. B Proc. Suppl. 18 (1991) 302–312
-/

namespace QOU.QuantumGroup.QuantumPlaneWZ

open QOU.QuantumGroup.QuantumPlaneFrobenius QOU.QuantumGroup.CovariantQLaplacian
open QOU.QuantumGroup.QuantumPlaneCovariant

variable {R : Type*} [CommRing R] {q qi : R}

local notation "P" => QPlane R q

theorem uv_mul (x : P) : (u : P) * (v * x) = q • (v * (u * x)) := by
  rw [← mul_assoc, uv, smul_mul_assoc, mul_assoc]

/-! ### Left induction -/

/-- A property holding at `1`, closed under left multiplication by `u` and `v`, under `+` and
under scalars, holds everywhere. -/
theorem left_induction {C : P → Prop} (h1 : C 1) (hu : ∀ h, C h → C (u * h))
    (hv : ∀ h, C h → C (v * h)) (hadd : ∀ a b, C a → C b → C (a + b))
    (hsmul : ∀ (r : R) a, C a → C (r • a)) (x : P) : C x := by
  have key : ∀ h, C h → C (x * h) := by
    refine induction (C := fun x => ∀ h, C h → C (x * h)) x (fun r h hh => ?_) hu hv
      (fun a b ha hb h hh => ?_) (fun a b ha hb h hh => ?_)
    · rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]; exact hsmul r h hh
    · rw [add_mul]; exact hadd _ _ (ha h hh) (hb h hh)
    · rw [mul_assoc]; exact ha _ (hb h hh)
  simpa using key 1 h1

/-! ### The operators on `P × (P × P)` -/

/-- Left multiplication by `u`, with the commutation rules of `∂_u, ∂_v` past `u`. -/
noncomputable def opU (q : R) : Module.End R (QPlane R q × (QPlane R q × QPlane R q)) where
  toFun z := (u * z.1, (z.1 + q ^ 2 • (u * z.2.1) + (q ^ 2 - 1) • (v * z.2.2), q • (u * z.2.2)))
  map_add' z w := by
    simp only [Prod.fst_add, Prod.snd_add, mul_add, smul_add, Prod.mk_add_mk]
    congr 1; congr 1; abel
  map_smul' r z := by
    simp only [Prod.smul_fst, Prod.smul_snd, mul_smul_comm, RingHom.id_apply, Prod.smul_mk,
      smul_add, smul_comm r]

/-- Left multiplication by `v`, with the commutation rules of `∂_u, ∂_v` past `v`. -/
noncomputable def opV (q : R) : Module.End R (QPlane R q × (QPlane R q × QPlane R q)) where
  toFun z := (v * z.1, (q • (v * z.2.1), z.1 + q ^ 2 • (v * z.2.2)))
  map_add' z w := by
    simp only [Prod.fst_add, Prod.snd_add, mul_add, smul_add, Prod.mk_add_mk]
    congr 1; congr 1; abel
  map_smul' r z := by
    simp only [Prod.smul_fst, Prod.smul_snd, mul_smul_comm, RingHom.id_apply, Prod.smul_mk,
      smul_add, smul_comm r]

theorem opU_opV : opU q * opV q = q • (opV q * opU q) := by
  refine LinearMap.ext fun z => ?_
  obtain ⟨f, a, b⟩ := z
  simp only [Module.End.mul_apply, LinearMap.smul_apply, opU, opV, LinearMap.coe_mk,
    AddHom.coe_mk, Prod.smul_mk]
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · exact uv_mul f
  · simp only [mul_add, mul_smul_comm, uv_mul]
    linear_combination (norm := module)
  · simp only [mul_add, mul_smul_comm, uv_mul]

/-- The algebra map `x ↦ (left multiplication by x, with its derivative rules)`. -/
noncomputable def derivRep (q : R) : QPlane R q →ₐ[R] Module.End R (QPlane R q × (QPlane R q × QPlane R q)) :=
  liftP (opU q) (opV q) opU_opV

/-- The first component of `derivRep x` is left multiplication by `x`. -/
theorem derivRep_fst (x : P) (z : P × (P × P)) : (derivRep q x z).1 = x * z.1 := by
  refine induction (C := fun x => ∀ z : P × (P × P), (derivRep q x z).1 = x * z.1) x
    (fun r z => ?_) (fun z => ?_) (fun z => ?_) (fun a b ha hb z => ?_) (fun a b ha hb z => ?_) z
  · rw [AlgHom.commutes, Module.algebraMap_end_apply, Prod.smul_fst,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  · simp [derivRep, opU]
  · simp [derivRep, opV]
  · rw [map_add, LinearMap.add_apply, Prod.fst_add, ha, hb, add_mul]
  · rw [map_mul, Module.End.mul_apply, ha, hb, mul_assoc]

/-- The Wess–Zumino derivative `∂_u`. -/
noncomputable def du (q : R) : QPlane R q →ₗ[R] QPlane R q where
  toFun x := (derivRep q x (1, (0, 0))).2.1
  map_add' x y := by rw [map_add, LinearMap.add_apply, Prod.snd_add, Prod.fst_add]
  map_smul' r x := by rw [map_smul, LinearMap.smul_apply]; rfl

/-- The Wess–Zumino derivative `∂_v`. -/
noncomputable def dv (q : R) : QPlane R q →ₗ[R] QPlane R q where
  toFun x := (derivRep q x (1, (0, 0))).2.2
  map_add' x y := by rw [map_add, LinearMap.add_apply, Prod.snd_add, Prod.snd_add]
  map_smul' r x := by rw [map_smul, LinearMap.smul_apply]; rfl

theorem derivRep_one (x : P) : derivRep q x (1, (0, 0)) = (x, (du q x, dv q x)) := by
  refine Prod.ext ?_ rfl
  rw [derivRep_fst, mul_one]

theorem du_one : du q (1 : P) = 0 := by
  show (derivRep q 1 (1, (0, 0))).2.1 = 0
  rw [map_one]; rfl

theorem dv_one : dv q (1 : P) = 0 := by
  show (derivRep q 1 (1, (0, 0))).2.2 = 0
  rw [map_one]; rfl

theorem derivRep_u_mul (x : P) :
    derivRep q (u * x) (1, (0, 0)) = opU q (x, (du q x, dv q x)) := by
  rw [map_mul, Module.End.mul_apply, derivRep_one]; simp [derivRep]

theorem derivRep_v_mul (x : P) :
    derivRep q (v * x) (1, (0, 0)) = opV q (x, (du q x, dv q x)) := by
  rw [map_mul, Module.End.mul_apply, derivRep_one]; simp [derivRep]

/-- `∂_u u = 1 + q² u ∂_u + (q² − 1) v ∂_v`. -/
theorem du_u_mul (x : P) :
    du q (u * x) = x + q ^ 2 • (u * du q x) + (q ^ 2 - 1) • (v * dv q x) := by
  show (derivRep q (u * x) (1, (0, 0))).2.1 = _
  rw [derivRep_u_mul]; rfl

/-- `∂_v u = q u ∂_v`. -/
theorem dv_u_mul (x : P) : dv q (u * x) = q • (u * dv q x) := by
  show (derivRep q (u * x) (1, (0, 0))).2.2 = _
  rw [derivRep_u_mul]; rfl

/-- `∂_u v = q v ∂_u`. -/
theorem du_v_mul (x : P) : du q (v * x) = q • (v * du q x) := by
  show (derivRep q (v * x) (1, (0, 0))).2.1 = _
  rw [derivRep_v_mul]; rfl

/-- `∂_v v = 1 + q² v ∂_v`. -/
theorem dv_v_mul (x : P) : dv q (v * x) = x + q ^ 2 • (v * dv q x) := by
  show (derivRep q (v * x) (1, (0, 0))).2.2 = _
  rw [derivRep_v_mul]; rfl

@[simp] theorem du_u : du q (u : P) = 1 := by
  simpa [du_one, dv_one] using du_u_mul (q := q) (1 : P)

@[simp] theorem du_v : du q (v : P) = 0 := by
  simpa [du_one] using du_v_mul (q := q) (1 : P)

@[simp] theorem dv_u : dv q (u : P) = 0 := by
  simpa [dv_one] using dv_u_mul (q := q) (1 : P)

@[simp] theorem dv_v : dv q (v : P) = 1 := by
  simpa [dv_one] using dv_v_mul (q := q) (1 : P)

/-! ### The derivatives `q`-commute; the ε-Laplacian vanishes -/

/-- **`∂_v ∂_u = q ∂_u ∂_v`.** -/
theorem dv_du (x : P) : dv q (du q x) = q • du q (dv q x) := by
  refine left_induction (C := fun x => dv q (du q x) = q • du q (dv q x))
    (by (try dsimp only); rw [du_one, dv_one, map_zero, map_zero, smul_zero]) (fun h ih => ?_) (fun h ih => ?_)
    (fun a b ha hb => ?_) (fun r a ha => ?_) x
  · try dsimp only at ih ⊢
    rw [du_u_mul, dv_u_mul, map_add, map_add, LinearMap.map_smul, LinearMap.map_smul, dv_u_mul,
      dv_v_mul, LinearMap.map_smul, du_u_mul, ih]
    simp only [smul_add, mul_smul_comm, smul_smul]
    linear_combination (norm := module)
  · try dsimp only at ih ⊢
    rw [du_v_mul, dv_v_mul, LinearMap.map_smul, dv_v_mul, map_add, LinearMap.map_smul, du_v_mul,
      ih]
    simp only [smul_add, mul_smul_comm, smul_smul]
  · try dsimp only at ha hb ⊢
    rw [map_add, map_add, map_add, map_add, ha, hb, smul_add]
  · try dsimp only at ha ⊢
    rw [LinearMap.map_smul, LinearMap.map_smul, ha, LinearMap.map_smul, LinearMap.map_smul,
      smul_comm]

/-- The second-order operator contracted with the `q`-antisymmetric form `ε_q`. -/
noncomputable def epsLaplacian (q qi : R) : QPlane R q →ₗ[R] QPlane R q :=
  du q ∘ₗ dv q - qi • (dv q ∘ₗ du q)

/-- **The Wess–Zumino `ε`-Laplacian vanishes on the quantum plane.** -/
theorem epsLaplacian_eq_zero (hqi : q * qi = 1) : epsLaplacian q qi = 0 := by
  refine LinearMap.ext fun x => ?_
  simp only [epsLaplacian, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.comp_apply,
    dv_du, smul_smul, LinearMap.zero_apply]
  rw [mul_comm qi q, hqi, one_smul, sub_self]

/-! ### The dilatation is the grading automorphism -/

/-- The grading automorphism `u ↦ t u, v ↦ t v`. -/
noncomputable def grade (t : R) : QPlane R q →ₐ[R] QPlane R q :=
  liftP (t • u) (t • v) (by
    rw [smul_mul_smul_comm, smul_mul_smul_comm, uv, smul_comm])

theorem grade_mono (t : R) (a b : ℕ) :
    grade (q := q) t ((v : P) ^ a * u ^ b) = t ^ (a + b) • ((v : P) ^ a * u ^ b) := by
  simp only [grade, map_mul, map_pow, liftP_u, liftP_v, smul_pow, smul_mul_smul_comm, pow_add]

/-- The Wess–Zumino dilatation `Λ = 1 + (q² − 1)(u ∂_u + v ∂_v)`. -/
noncomputable def dilat (q : R) : QPlane R q →ₗ[R] QPlane R q :=
  LinearMap.id + (q ^ 2 - 1) • (LinearMap.mulLeft R u ∘ₗ du q + LinearMap.mulLeft R v ∘ₗ dv q)

theorem dilat_apply (x : P) :
    dilat q x = x + (q ^ 2 - 1) • (u * du q x + v * dv q x) := rfl

/-- **The dilatation is the grading automorphism** `u ↦ q² u, v ↦ q² v`. -/
theorem dilat_eq (x : P) : dilat q x = grade (q ^ 2) x := by
  refine left_induction (C := fun x => dilat q x = grade (q ^ 2) x)
    (by (try dsimp only); rw [dilat_apply, du_one, dv_one, map_one]; simp) (fun h ih => ?_) (fun h ih => ?_)
    (fun a b ha hb => ?_) (fun r a ha => ?_) x
  · try dsimp only at ih ⊢
    rw [map_mul (grade (q := q) (q ^ 2)), ← ih, grade, liftP_u, dilat_apply, dilat_apply, du_u_mul, dv_u_mul]
    simp only [smul_add, mul_add, mul_smul_comm, smul_mul_assoc, smul_smul, ← mul_assoc]
    rw [uv]
    simp only [smul_mul_assoc, smul_smul, mul_assoc]
    linear_combination (norm := module)
  · try dsimp only at ih ⊢
    rw [map_mul (grade (q := q) (q ^ 2)), ← ih, grade, liftP_v, dilat_apply, dilat_apply, du_v_mul, dv_v_mul]
    simp only [smul_add, mul_add, mul_smul_comm, smul_mul_assoc, smul_smul, ← mul_assoc]
    rw [uv]
    simp only [smul_mul_assoc, smul_smul, mul_assoc]
    linear_combination (norm := module)
  · (try dsimp only at ha hb ⊢); rw [map_add, map_add, ha, hb]
  · (try dsimp only at ha ⊢); rw [LinearMap.map_smul, ha, map_smul]

/-! ### The Casimir is a function of the dilatation -/

/-- **`Δ_q² = q² Λ + qi² Λ⁻¹ + 2`** on the quantum plane, with `Λ⁻¹` the grading by `qi²`. -/
theorem casimir_sq (hqi : q * qi = 1) (x : P) :
    casimir (planeRep hqi) (casimir (planeRep hqi) x)
      = q ^ 2 • dilat q x + qi ^ 2 • grade (q := q) (qi ^ 2) x + (2 : R) • x := by
  have hx : x ∈ monos (q := q) := by rw [monomial_span]; trivial
  refine Submodule.span_induction (fun z hz => ?_) (by simp)
    (fun z w _ _ hz hw => by
      simp only [map_add, hz, hw, smul_add]; abel)
    (fun r z _ hz => by
      simp only [map_smul, hz, smul_add, smul_comm r]) hx
  obtain ⟨⟨a, b⟩, rfl⟩ := hz
  (try dsimp only)
  rw [dilat_eq, casimir_monomial, LinearMap.map_smul, casimir_monomial, smul_smul, grade_mono,
    grade_mono, smul_smul, smul_smul, ← add_smul, ← add_smul]
  congr 1
  have h1 : (q * qi) ^ (a + b + 1) = 1 := by rw [hqi, one_pow]
  rw [mul_pow] at h1
  linear_combination (2 : R) * h1

/-! ## Second-order forms at `q² = −1`: `du ∧ du` survives in the maximal prolongation

The forms `du f + dv g` are pairs `(f, g)` (coefficients on the right, matching
`df = du ∂_u f + dv ∂_v f`). The right action multiplies both coefficients on the right; the
left action of `x` (`lact`) is the derivative part of `derivRep x`, so it is an action for free
and gives the Wess–Zumino relations `u du = q² du u`, `u dv = q dv u + (q² − 1) du v`,
`v du = q du v`, `v dv = q² dv v` (`lact_u_du`, …). The differential `dd x = (∂_u x, ∂_v x)`
satisfies the Leibniz rule (`dd_mul`).

In the maximal prolongation, `Ω²` is `Ω¹ ⊗_A Ω¹` modulo the relations `Σ daᵢ ⊗ dbᵢ` with
`Σ aᵢ dbᵢ = 0`. These relations already form a sub-bimodule (Leibniz gives
`Σ daᵢ bᵢ = d(Σ aᵢ bᵢ) − Σ aᵢ dbᵢ`), so to see that `du ⊗ du` survives it is enough to give one
biadditive, balanced map out of `Ω¹ × Ω¹` that kills those relations and not `du ⊗ du`. The
map `wedge` sends `ω ⊗ η` to `A³`, read as the coordinates on `du∧du, du∧dv, dv∧dv`, with
`dv ∧ du = −q du∧dv`. It is biadditive (`wedge_add_left`, `wedge_add_right`) and balanced by
construction (`wedge_balanced`). At `q² = −1` the second derivatives `∂_u²` and `∂_v²` vanish
(`du_du`, `dv_dv`), and with `∂_v ∂_u = q ∂_u ∂_v` this gives `da ∧ db = D(a db)` for one
additive map `D` (`wedge_dd`). So the relations are killed (`wedge_prolongation`), while
`du ∧ du = (1, 0, 0)` is nonzero over any nontrivial ring (`wedge_du_du`). The forms are
spanned by `A · dA` (`form_decomp`, `dd_rmul`), so this is a first-order calculus.

For a general `q` the relation `d(u²) = (1 + q²) du u` forces `(1 + q²) du∧du = 0`, so
`du ∧ du` dies whenever `1 + q²` is a unit. Over a field, `q² = −1` is exactly the case where
it can live, and it does.
-/

/-! ### The first-order calculus in right coordinates

A one-form `du f + dv g` is the pair `(f, g)`. The right action is right multiplication of both
coefficients; the left action of `x` is the derivative part of `derivRep x`. -/

/-- Right multiplication of all three coordinates by `y`. -/
def rmul3 (z : P × (P × P)) (y : P) : P × (P × P) := (z.1 * y, (z.2.1 * y, z.2.2 * y))

theorem derivRep_rmul3 (x : P) (z : P × (P × P)) (y : P) :
    derivRep q x (rmul3 z y) = rmul3 (derivRep q x z) y := by
  refine induction (C := fun x => ∀ z : P × (P × P), derivRep q x (rmul3 z y) = rmul3 (derivRep q x z) y) x
    (fun r z => ?_) (fun z => ?_) (fun z => ?_) (fun a b ha hb z => ?_) (fun a b ha hb z => ?_) z
  · simp only [AlgHom.commutes, Module.algebraMap_end_apply, rmul3, Prod.smul_mk, Prod.smul_fst,
      Prod.smul_snd, smul_mul_assoc]
  · simp only [derivRep, liftP_u, opU, LinearMap.coe_mk, AddHom.coe_mk, rmul3, mul_assoc,
      add_mul, smul_mul_assoc]
  · simp only [derivRep, liftP_v, opV, LinearMap.coe_mk, AddHom.coe_mk, rmul3, mul_assoc,
      add_mul, smul_mul_assoc]
  · rw [map_add, LinearMap.add_apply, LinearMap.add_apply, ha, hb]
    simp only [rmul3, Prod.fst_add, Prod.snd_add, add_mul, Prod.mk_add_mk]
  · rw [map_mul, Module.End.mul_apply, Module.End.mul_apply, hb, ha]

/-- The left action of `x` on one-forms `(f, g) = du f + dv g`. -/
noncomputable def lact (x : P) (η : P × P) : P × P := (derivRep q x (0, η)).2

theorem derivRep_zero_fst (x : P) (η : P × P) : derivRep q x (0, η) = (0, lact x η) := by
  refine Prod.ext ?_ rfl
  rw [derivRep_fst, mul_zero]

theorem lact_mul (x y : P) (η : P × P) : lact (x * y) η = lact x (lact y η) := by
  show (derivRep q (x * y) (0, η)).2 = (derivRep q x (0, lact y η)).2
  rw [map_mul, Module.End.mul_apply, derivRep_zero_fst]

theorem lact_one (η : P × P) : lact (1 : P) η = η := by
  simp only [lact, map_one, Module.End.one_apply]

theorem lact_add_left (x y : P) (η : P × P) : lact (x + y) η = lact x η + lact y η := by
  simp only [lact, map_add, LinearMap.add_apply, Prod.snd_add]

theorem lact_add (x : P) (η θ : P × P) : lact x (η + θ) = lact x η + lact x θ := by
  have : ((0 : P), η + θ) = (0, η) + (0, θ) := by simp
  simp only [lact, this, map_add, Prod.snd_add]

theorem lact_zero (x : P) : lact x (0 : P × P) = 0 := by
  simp only [lact, Prod.mk_zero_zero, map_zero, Prod.snd_zero]

theorem lact_zero_left (η : P × P) : lact (0 : P) η = 0 := by
  simp only [lact, map_zero, LinearMap.zero_apply, Prod.snd_zero]

theorem lact_smul (r : R) (x : P) (η : P × P) : lact (r • x) η = r • lact x η := by
  simp only [lact, map_smul, LinearMap.smul_apply, Prod.smul_snd]

/-- The left action commutes with the right action. -/
theorem lact_rmul (x : P) (η : P × P) (y : P) :
    lact x (η.1 * y, η.2 * y) = ((lact x η).1 * y, (lact x η).2 * y) := by
  have h := derivRep_rmul3 (q := q) x (0, η) y
  simp only [rmul3, zero_mul] at h
  show (derivRep q x (0, (η.1 * y, η.2 * y))).2 = _
  rw [h, derivRep_zero_fst]

/-- The differential `d x = du ∂_u x + dv ∂_v x`. -/
noncomputable def dd (x : P) : P × P := (du q x, dv q x)

/-- `derivRep x (y, η) = (x y, (∂_u x) y + (x·η)₁, (∂_v x) y + (x·η)₂)`. -/
theorem derivRep_pair (x y : P) (η : P × P) :
    derivRep q x (y, η) = (x * y, (du q x * y + (lact x η).1, dv q x * y + (lact x η).2)) := by
  have hsplit : (y, η) = rmul3 (1, (0, 0)) y + (0, η) := by
    simp [rmul3]
  rw [hsplit, map_add, derivRep_rmul3, derivRep_one, derivRep_zero_fst]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp [rmul3]

/-- **Leibniz rule**: `d(x y) = (d x) y + x · d y`. -/
theorem dd_mul (x y : P) :
    dd (x * y) = (du q x * y + (lact x (dd y)).1, dv q x * y + (lact x (dd y)).2) := by
  have h1 : derivRep q x (derivRep q y (1, (0, 0))) = derivRep q (x * y) (1, (0, 0)) := by
    rw [map_mul, Module.End.mul_apply]
  rw [derivRep_one, derivRep_one, derivRep_pair] at h1
  have h2 := congrArg (fun z => z.2) h1
  simp only at h2
  exact h2.symm

/-- `(d x) y = d(x y) − x · d y`. -/
theorem dd_rmul (x y : P) : ((dd x).1 * y, (dd x).2 * y) = dd (x * y) - lact x (dd y) := by
  rw [dd_mul]
  refine Prod.ext ?_ ?_ <;> simp [dd]

/-- Every form is `du f + dv g`, and `du f = d(u f) − u · d f`, so the forms are spanned by
`A · dA`: this is a first-order calculus. -/
theorem form_decomp (ω : P × P) :
    ω = ((dd (u : P)).1 * ω.1, (dd (u : P)).2 * ω.1) + ((dd (v : P)).1 * ω.2, (dd (v : P)).2 * ω.2) := by
  simp [dd]

/-! ### Second derivatives at `q² = −1` -/

theorem du_du (hq : q ^ 2 = -1) (x : P) : du q (du q x) = 0 := by
  refine left_induction (C := fun x => du q (du q x) = 0)
    (by (try dsimp only); rw [du_one, map_zero]) (fun h ih => ?_) (fun h ih => ?_)
    (fun a b ha hb => ?_) (fun r a ha => ?_) x
  · (try dsimp only at ih ⊢)
    rw [du_u_mul, map_add, map_add, LinearMap.map_smul, LinearMap.map_smul, du_u_mul, du_v_mul,
      ih, dv_du, hq]
    simp only [mul_zero, smul_zero, add_zero, smul_add, mul_smul_comm, smul_smul]
    linear_combination (norm := module)
  · (try dsimp only at ih ⊢)
    rw [du_v_mul, LinearMap.map_smul, du_v_mul, ih, mul_zero, smul_zero, smul_zero]
  · (try dsimp only at ha hb ⊢)
    rw [map_add, map_add, ha, hb, add_zero]
  · (try dsimp only at ha ⊢)
    rw [LinearMap.map_smul, LinearMap.map_smul, ha, smul_zero]

theorem dv_dv (hq : q ^ 2 = -1) (x : P) : dv q (dv q x) = 0 := by
  refine left_induction (C := fun x => dv q (dv q x) = 0)
    (by (try dsimp only); rw [dv_one, map_zero]) (fun h ih => ?_) (fun h ih => ?_)
    (fun a b ha hb => ?_) (fun r a ha => ?_) x
  · (try dsimp only at ih ⊢)
    rw [dv_u_mul, LinearMap.map_smul, dv_u_mul, ih, mul_zero, smul_zero, smul_zero]
  · (try dsimp only at ih ⊢)
    rw [dv_v_mul, map_add, LinearMap.map_smul, dv_v_mul, ih, hq]
    simp only [mul_zero, smul_zero, add_zero]
    linear_combination (norm := module)
  · (try dsimp only at ha hb ⊢)
    rw [map_add, map_add, ha, hb, add_zero]
  · (try dsimp only at ha ⊢)
    rw [LinearMap.map_smul, LinearMap.map_smul, ha, smul_zero]

/-! ### The bimodule relations of the Wess–Zumino calculus -/

theorem lact_u_du : lact (u : P) (1, 0) = (q ^ 2 • u, 0) := by
  simp [lact, derivRep, opU]

theorem lact_u_dv : lact (u : P) (0, 1) = ((q ^ 2 - 1) • v, q • u) := by
  simp [lact, derivRep, opU]

theorem lact_v_du : lact (v : P) (1, 0) = (q • v, 0) := by
  simp [lact, derivRep, opV]

theorem lact_v_dv : lact (v : P) (0, 1) = (0, q ^ 2 • v) := by
  simp [lact, derivRep, opV]

/-! ### The wedge product into `Ω² = du∧du A ⊕ du∧dv A ⊕ dv∧dv A`, with `dv∧du = −q du∧dv` -/

/-- `(du f + dv g) ∧ η = du ∧ (f·η) + dv ∧ (g·η)`, written in the coordinates
`(du∧du, du∧dv, dv∧dv)`, with `dv ∧ du = −q du∧dv`. -/
noncomputable def wedge (ω η : P × P) : P × (P × P) :=
  ((lact ω.1 η).1, ((lact ω.1 η).2 - q • (lact ω.2 η).1, (lact ω.2 η).2))

theorem wedge_add_left (ω θ η : P × P) : wedge (ω + θ) η = wedge ω η + wedge θ η := by
  simp only [wedge, Prod.fst_add, Prod.snd_add, lact_add_left, smul_add, Prod.mk_add_mk]
  congr 2; abel

theorem wedge_add_right (ω η θ : P × P) : wedge ω (η + θ) = wedge ω η + wedge ω θ := by
  simp only [wedge, lact_add, Prod.fst_add, Prod.snd_add, smul_add, Prod.mk_add_mk]
  congr 2; abel

/-- The wedge is balanced: `(ω·a) ∧ η = ω ∧ (a·η)`. -/
theorem wedge_balanced (ω : P × P) (a : P) (η : P × P) :
    wedge (ω.1 * a, ω.2 * a) η = wedge ω (lact a η) := by
  simp only [wedge, lact_mul]

/-- The candidate second differential `D(du f + dv g) = −du∧df − dv∧dg`. -/
noncomputable def D2 (ω : P × P) : P × (P × P) :=
  (-du q ω.1, (-(dv q ω.1) + q • du q ω.2, -dv q ω.2))

theorem D2_add (ω θ : P × P) : D2 (ω + θ) = D2 ω + D2 θ := by
  simp only [D2, Prod.fst_add, Prod.snd_add, map_add, neg_add, smul_add, Prod.mk_add_mk]
  congr 2; abel

theorem D2_zero : D2 (0 : P × P) = 0 := by
  simp [D2]

/-- **`da ∧ db = D(a db)`** at `q² = −1`. -/
theorem wedge_dd (hq : q ^ 2 = -1) (a b : P) : wedge (dd a) (dd b) = D2 (lact a (dd b)) := by
  have hL : ∀ x : P, lact x (du q b, dv q b) =
      (du q (x * b) - du q x * b, dv q (x * b) - dv q x * b) := by
    intro x
    have h := dd_mul (q := q) x b
    simp only [dd, Prod.mk.injEq] at h
    ext <;> simp only [h.1, h.2] <;> abel
  simp only [wedge, D2, dd, hL, map_sub, du_du hq, dv_dv hq, dv_du]
  refine Prod.ext (by simp) (Prod.ext ?_ (by simp))
  simp only [smul_sub, smul_mul_assoc]
  abel

/-- **The prolongation relations are killed**: `Σ aᵢ dbᵢ = 0 ⇒ Σ daᵢ ∧ dbᵢ = 0`. -/
theorem wedge_prolongation (hq : q ^ 2 = -1) {ι : Type*} (s : Finset ι) (a b : ι → P)
    (h : ∑ i ∈ s, lact (a i) (dd (b i)) = 0) : ∑ i ∈ s, wedge (dd (a i)) (dd (b i)) = 0 := by
  have hD : ∀ t : Finset ι, D2 (∑ i ∈ t, lact (a i) (dd (b i))) = ∑ i ∈ t, D2 (lact (a i) (dd (b i))) := by
    intro t
    induction t using Finset.cons_induction with
    | empty => simp [D2_zero]
    | cons j t hj ih => rw [Finset.sum_cons, Finset.sum_cons, D2_add, ih]
  simp only [wedge_dd hq]
  rw [← hD, h, D2_zero]

theorem qplane_one_ne_zero [Nontrivial R] : (1 : P) ≠ 0 := by
  intro h
  have := congrArg (liftP (q := q) (0 : R) 0 (by simp)) h
  simp at this

/-- **`du ∧ du ≠ 0`**. -/
theorem wedge_du_du [Nontrivial R] : wedge (dd (u : P)) (dd u) ≠ 0 := by
  simp only [dd, du_u, dv_u, wedge, lact_one, lact_zero_left]
  intro h
  exact qplane_one_ne_zero (congrArg Prod.fst h)

end QOU.QuantumGroup.QuantumPlaneWZ
