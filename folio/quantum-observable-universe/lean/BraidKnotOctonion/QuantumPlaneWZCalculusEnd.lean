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

-- Ref: [wesszumino1991] Wess, Zumino, Nucl. Phys. B Proc. Suppl. 18 (1991) 302–312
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
  dsimp only
  rw [dilat_eq, casimir_monomial, LinearMap.map_smul, casimir_monomial, smul_smul, grade_mono,
    grade_mono, smul_smul, smul_smul, ← add_smul, ← add_smul]
  congr 1
  have h1 : (q * qi) ^ (a + b + 1) = 1 := by rw [hqi, one_pow]
  rw [mul_pow] at h1
  linear_combination (2 : R) * h1

end QOU.QuantumGroup.QuantumPlaneWZ
