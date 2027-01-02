/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibContrib.QuantumAlgebra.QuantumGroup.QuantumPlaneFrobenius
import BraidKnotOctonion.QuantumSl2CovariantLaplacianEnd

/-!
# The quantum plane is a `U_q(sl₂)`-module algebra, and its `q`-Laplacian is graded

Brief 2 of the Noetherian vacuum-ring siblings (owner, 2026-12-18 18:59Z). The `n = 2` vacuum
ring is the quantum plane `QPlane R q = R⟨u, v⟩ / (u v = q v u)`. Over a commutative ring `R`
with `q qi = 1` this file builds the Wess–Zumino covariant action of `U_q(sl₂)` on it and proves:

* **Module algebra** (`planeRep`): the operators

    `K u = qi u, K v = q v,   E u = v, E v = 0,   F u = 0, F v = u`

  extend to the whole quantum plane with `K, K⁻¹` algebra automorphisms and the twisted Leibniz
  rules `E(xy) = x E(y) + E(x) K(y)`, `F(xy) = F(x) y + K⁻¹(x) F(y)` (`E_mul`, `F_mul`). These
  are the coproduct `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F` of `RepIn.tensor`, so the
  multiplication of the quantum plane is a `U_q(sl₂)`-map: this is Wess–Zumino covariance, in
  its dual (module-algebra) form. The four operators satisfy the `U_q(sl₂)` relations.
  The extension uses the algebra maps `x ↦ ((a, b) ↦ (x a + E(x) b, K(x) b))` and
  `x ↦ ((a, b) ↦ (K⁻¹(x) a + F(x) b, x b))` into `Module.End R (P × P)`, so it is checked on
  the one relation only.
* **The `q`-Laplacian is diagonal by degree** (`casimir_monomial`): on `vᵃ uᵇ`,

    `Δ_q (vᵃ uᵇ) = (q^{a+b+1} + qi^{a+b+1}) vᵃ uᵇ`,

  and the monomials span (`monomial_span`), so `Δ_q` acts on the degree-`k` part `Q k` by the
  scalar `q^{k+1} + qi^{k+1}` (`casimir_on_degree`), the same scalar as on `V_{k+1}`
  (`CovariantQLaplacian.casimir_irrep`).

Ring arithmetic only. No measured value enters.

-- Ref: [wess-zumino1991] Wess, Zumino, Nucl. Phys. B Proc. Suppl. 18B (1991) 302–312
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.QuantumPlaneCovariant

open QOU.QuantumGroup.QuantumPlaneFrobenius QOU.QuantumGroup.CovariantQLaplacian
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg

variable {R : Type*} [CommRing R] {q qi : R}

local notation "P" => QPlane R q

/-- `u`. -/
noncomputable abbrev u : QPlane R q := gen q 0
/-- `v`. -/
noncomputable abbrev v : QPlane R q := gen q 1

theorem uv : (u : QPlane R q) * v = q • (v * u) := gen_rel q

/-! ### Lifting along the one relation -/

/-- An algebra map out of the quantum plane, from images of `u, v` satisfying the relation. -/
noncomputable def liftP {B : Type*} [Ring B] [Algebra R B] (a b : B) (h : a * b = q • (b * a)) :
    P →ₐ[R] B :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (fun i : Fin 2 => if i = 0 then a else b),
    fun x y r => by
      cases r
      simp only [map_mul, map_smul, FreeAlgebra.lift_ι_apply]
      exact h⟩

@[simp] theorem liftP_u {B : Type*} [Ring B] [Algebra R B] (a b : B) (h : a * b = q • (b * a)) :
    liftP a b h (u : P) = a := by
  simp [liftP, gen, RingQuot.liftAlgHom_mkAlgHom_apply]

@[simp] theorem liftP_v {B : Type*} [Ring B] [Algebra R B] (a b : B) (h : a * b = q • (b * a)) :
    liftP a b h (v : P) = b := by
  simp [liftP, gen, RingQuot.liftAlgHom_mkAlgHom_apply]

/-- Induction over the quantum plane: a property of scalars and generators, closed under `+`
and `*`, holds everywhere. -/
theorem induction {C : P → Prop} (x : P) (h0 : ∀ r : R, C (algebraMap R P r))
    (hu : C u) (hv : C v) (hadd : ∀ a b, C a → C b → C (a + b))
    (hmul : ∀ a b, C a → C b → C (a * b)) : C x := by
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (QRel R q) x
  induction f using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact h0 r
  | grade1 i =>
    fin_cases i
    · exact hu
    · exact hv
  | mul a b ha hb => rw [map_mul]; exact hmul _ _ ha hb
  | add a b ha hb => rw [map_add]; exact hadd _ _ ha hb

/-- Algebra maps out of the quantum plane agreeing on `u, v` are equal. -/
theorem algHom_ext {B : Type*} [Ring B] [Algebra R B] {f g : P →ₐ[R] B} (hu : f u = g u)
    (hv : f v = g v) : f = g :=
  AlgHom.ext fun x => induction (C := fun x => f x = g x) x (fun r => by simp only [AlgHom.commutes]) hu hv
    (fun a b ha hb => by (try dsimp only at ha hb ⊢); rw [map_add, map_add, ha, hb])
    (fun a b ha hb => by (try dsimp only at ha hb ⊢); rw [map_mul, map_mul, ha, hb])

/-- **Uniqueness of twisted derivations**: if `D(xy) = D(x) σ(y) + τ(x) D(y)` and `D` kills
`u` and `v`, then `D = 0`. -/
theorem twisted_eq_zero (D : P →ₗ[R] P) (σ τ : P →ₐ[R] P)
    (hD : ∀ x y, D (x * y) = D x * σ y + τ x * D y) (hu : D u = 0) (hv : D v = 0) : D = 0 := by
  have h1 : D 1 = 0 := by
    have := hD 1 1
    rw [mul_one, map_one σ, map_one τ, mul_one, one_mul, left_eq_add] at this
    exact this
  refine LinearMap.ext fun x => ?_
  refine induction (C := fun x => D x = (0 : P →ₗ[R] P) x) x (fun r => ?_) hu hv
    (fun a b ha hb => ?_) (fun a b ha hb => ?_)
  · try dsimp only
    rw [Algebra.algebraMap_eq_smul_one, LinearMap.map_smul, h1, smul_zero, LinearMap.zero_apply]
  · try dsimp only at ha hb ⊢
    rw [LinearMap.zero_apply] at ha hb ⊢; rw [LinearMap.map_add, ha, hb, add_zero]
  · try dsimp only at ha hb ⊢
    rw [LinearMap.zero_apply] at ha hb ⊢; rw [hD, ha, hb, zero_mul, mul_zero, add_zero]

variable (hqi : q * qi = 1)

/-! ### `K` and `K⁻¹` -/

/-- `K : u ↦ qi u, v ↦ q v`. -/
noncomputable def Kp (_h : q * qi = 1) : P →ₐ[R] P :=
  liftP (qi • u) (q • v) (by
    rw [smul_mul_smul_comm, smul_mul_smul_comm, uv]
    simp only [smul_smul]
    congr 1; ring)

/-- `K⁻¹ : u ↦ q u, v ↦ qi v`. -/
noncomputable def Km (_h : q * qi = 1) : P →ₐ[R] P :=
  liftP (q • u) (qi • v) (by
    rw [smul_mul_smul_comm, smul_mul_smul_comm, uv]
    simp only [smul_smul]
    congr 1; ring)

@[simp] theorem Kp_u : Kp hqi (u : P) = qi • u := liftP_u _ _ _
@[simp] theorem Kp_v : Kp hqi (v : P) = q • v := liftP_v _ _ _
@[simp] theorem Km_u : Km hqi (u : P) = q • u := liftP_u _ _ _
@[simp] theorem Km_v : Km hqi (v : P) = qi • v := liftP_v _ _ _

theorem Kp_Km : (Kp hqi).comp (Km hqi) = AlgHom.id R P := by
  refine algHom_ext ?_ ?_ <;> simp [smul_smul, mul_comm qi q, hqi]

theorem Km_Kp : (Km hqi).comp (Kp hqi) = AlgHom.id R P := by
  refine algHom_ext ?_ ?_ <;> simp [smul_smul, mul_comm qi q, hqi]

/-! ### `E` and `F` through triangular operators on `P × P` -/

omit hqi in
/-- The triangular operator `(a, b) ↦ (x a + e b, k b)` on `P × P`. -/
noncomputable def tri (x e k : P) : Module.End R (P × P) :=
  (LinearMap.mulLeft R x ∘ₗ LinearMap.fst R P P + LinearMap.mulLeft R e ∘ₗ LinearMap.snd R P P).prod
    (LinearMap.mulLeft R k ∘ₗ LinearMap.snd R P P)

omit hqi in
@[simp] theorem tri_apply (x e k : P) (p : P × P) :
    tri x e k p = (x * p.1 + e * p.2, k * p.2) := rfl

omit hqi in
theorem tri_mul (x e k y f l : P) :
    tri x e k * tri y f l = tri (x * y) (x * f + e * l) (k * l) :=
  LinearMap.ext fun p => by
    simp only [Module.End.mul_apply, tri_apply, Prod.mk.injEq, mul_add, add_mul, mul_assoc]
    exact ⟨by abel_nf, trivial⟩

omit hqi in
theorem tri_add (x e k y f l : P) :
    tri x e k + tri y f l = tri (x + y) (e + f) (k + l) :=
  LinearMap.ext fun p => by
    simp only [LinearMap.add_apply, tri_apply, Prod.mk_add_mk, add_mul]
    exact Prod.ext (by abel_nf) rfl

omit hqi in
theorem tri_smul (r : R) (x e k : P) : r • tri x e k = tri (r • x) (r • e) (r • k) :=
  LinearMap.ext fun p => Prod.ext (by simp [smul_add]) (by simp)

omit hqi in
theorem tri_algebraMap (r : R) : algebraMap R (Module.End R (P × P)) r
    = tri (algebraMap R P r) 0 (algebraMap R P r) :=
  LinearMap.ext fun p => by
    simp [Algebra.algebraMap_eq_smul_one]; rfl

omit hqi in
/-- `x ↦ (a, b) ↦ (x a + E(x) b, K(x) b)`. -/
noncomputable def triE (qi : R) : P →ₐ[R] Module.End R (P × P) :=
  liftP (tri u v (qi • u)) (tri v 0 (q • v)) (by
    rw [tri_mul, tri_mul, tri_smul]
    congr 1 <;>
      simp only [mul_zero, zero_mul, add_zero, zero_add, smul_zero, mul_smul_comm,
        smul_mul_assoc, uv, smul_smul])

omit hqi in
/-- `x ↦ (a, b) ↦ (K⁻¹(x) a + F(x) b, x b)`. -/
noncomputable def triF (qi : R) : P →ₐ[R] Module.End R (P × P) :=
  liftP (tri (q • u) 0 u) (tri (qi • v) u v) (by
    rw [tri_mul, tri_mul, tri_smul]
    congr 1 <;>
      simp only [mul_zero, zero_mul, add_zero, zero_add, mul_smul_comm,
        smul_mul_assoc, uv, smul_smul]
    all_goals (congr 1; ring))

theorem triE_eq (x : P) : ∃ e, triE (q := q) qi x = tri x e (Kp hqi x) := by
  refine induction (C := fun x => ∃ e, triE (q := q) qi x = tri x e (Kp hqi x)) x
    (fun r => ⟨0, by rw [AlgHom.commutes, AlgHom.commutes, tri_algebraMap]⟩)
    ⟨v, by simp [triE]⟩ ⟨0, by simp [triE]⟩ (fun a b ⟨e, he⟩ ⟨f, hf⟩ => ⟨e + f, ?_⟩)
    (fun a b ⟨e, he⟩ ⟨f, hf⟩ => ⟨a * f + e * Kp hqi b, ?_⟩)
  · rw [map_add, he, hf, tri_add, map_add]
  · rw [map_mul, he, hf, tri_mul, map_mul]

theorem triF_eq (x : P) : ∃ e, triF (q := q) qi x = tri (Km hqi x) e x := by
  refine induction (C := fun x => ∃ e, triF (q := q) qi x = tri (Km hqi x) e x) x
    (fun r => ⟨0, by rw [AlgHom.commutes, AlgHom.commutes, tri_algebraMap]⟩)
    ⟨0, by simp [triF]⟩ ⟨u, by simp [triF]⟩ (fun a b ⟨e, he⟩ ⟨f, hf⟩ => ⟨e + f, ?_⟩)
    (fun a b ⟨e, he⟩ ⟨f, hf⟩ => ⟨Km hqi a * f + e * b, ?_⟩)
  · rw [map_add, he, hf, tri_add, map_add]
  · rw [map_mul, he, hf, tri_mul, map_mul]

/-- `E`: the off-diagonal entry of `triE`. -/
noncomputable def E (_h : q * qi = 1) : P →ₗ[R] P where
  toFun x := (triE (q := q) qi x (0, 1)).1
  map_add' x y := by rw [map_add, LinearMap.add_apply, Prod.fst_add]
  map_smul' r x := by rw [map_smul, LinearMap.smul_apply, Prod.smul_fst, RingHom.id_apply]

/-- `F`: the off-diagonal entry of `triF`. -/
noncomputable def F (_h : q * qi = 1) : P →ₗ[R] P where
  toFun x := (triF (q := q) qi x (0, 1)).1
  map_add' x y := by rw [map_add, LinearMap.add_apply, Prod.fst_add]
  map_smul' r x := by rw [map_smul, LinearMap.smul_apply, Prod.smul_fst, RingHom.id_apply]

theorem triE_eq' (x : P) : triE (q := q) qi x = tri x (E hqi x) (Kp hqi x) := by
  obtain ⟨e, he⟩ := triE_eq hqi x
  have : E hqi x = e := by
    show (triE (q := q) qi x (0, 1)).1 = e
    rw [he]; simp
  rw [this, he]

theorem triF_eq' (x : P) : triF (q := q) qi x = tri (Km hqi x) (F hqi x) x := by
  obtain ⟨e, he⟩ := triF_eq hqi x
  have : F hqi x = e := by
    show (triF (q := q) qi x (0, 1)).1 = e
    rw [he]; simp
  rw [this, he]

@[simp] theorem E_u : E hqi (u : P) = v := by simp [E, triE]
@[simp] theorem E_v : E hqi (v : P) = 0 := by simp [E, triE]
@[simp] theorem F_u : F hqi (u : P) = 0 := by simp [F, triF]
@[simp] theorem F_v : F hqi (v : P) = u := by simp [F, triF]

/-- **Twisted Leibniz rule for `E`**: `E(xy) = x E(y) + E(x) K(y)` (`Δ(E) = E ⊗ K + 1 ⊗ E`). -/
theorem E_mul (x y : P) : E hqi (x * y) = x * E hqi y + E hqi x * Kp hqi y := by
  show (triE (q := q) qi (x * y) (0, 1)).1 = _
  rw [map_mul, triE_eq' hqi x, triE_eq' hqi y, tri_mul]
  simp

/-- **Twisted Leibniz rule for `F`**: `F(xy) = F(x) y + K⁻¹(x) F(y)` (`Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`). -/
theorem F_mul (x y : P) : F hqi (x * y) = Km hqi x * F hqi y + F hqi x * y := by
  show (triF (q := q) qi (x * y) (0, 1)).1 = _
  rw [map_mul, triF_eq' hqi x, triF_eq' hqi y, tri_mul]
  simp

/-! ### The `U_q(sl₂)` relations -/

theorem KEK : (Kp hqi).toLinearMap ∘ₗ E hqi ∘ₗ (Km hqi).toLinearMap = q ^ 2 • E hqi := by
  rw [← sub_eq_zero]
  refine twisted_eq_zero _ (Kp hqi) (AlgHom.id R P) (fun x y => ?_) ?_ ?_
  · simp only [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.smul_apply,
      AlgHom.toLinearMap_apply, map_mul, E_mul, AlgHom.id_apply]
    have hy : Kp hqi (Km hqi y) = y := by
      rw [← AlgHom.comp_apply, Kp_Km, AlgHom.id_apply]
    have hx : Kp hqi (Km hqi x) = x := by
      rw [← AlgHom.comp_apply, Kp_Km, AlgHom.id_apply]
    rw [map_add, map_mul, map_mul, hx, hy, smul_add, sub_mul, mul_sub, smul_mul_assoc,
      mul_smul_comm]
    abel
  · simp [smul_smul, pow_two]
  · simp

theorem Kp_Km_apply (x : P) : Kp hqi (Km hqi x) = x := by
  rw [← AlgHom.comp_apply, Kp_Km, AlgHom.id_apply]

theorem Km_Kp_apply (x : P) : Km hqi (Kp hqi x) = x := by
  rw [← AlgHom.comp_apply, Km_Kp, AlgHom.id_apply]

theorem KFK : (Kp hqi).toLinearMap ∘ₗ F hqi ∘ₗ (Km hqi).toLinearMap = qi ^ 2 • F hqi := by
  rw [← sub_eq_zero]
  refine twisted_eq_zero _ (AlgHom.id R P) (Km hqi) (fun x y => ?_) ?_ ?_
  · simp only [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.smul_apply,
      AlgHom.toLinearMap_apply, map_mul, F_mul, AlgHom.id_apply]
    rw [map_add, map_mul, map_mul]
    simp only [Kp_Km_apply]
    rw [smul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm]
    abel
  · simp
  · simp [smul_smul, pow_two]

/-- `E K⁻¹ = q² K⁻¹ E`, pointwise. -/
theorem E_Km_apply (x : P) : E hqi (Km hqi x) = q ^ 2 • Km hqi (E hqi x) := by
  have h := congrArg (fun f : P →ₗ[R] P => Km hqi (f x)) (KEK hqi)
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.smul_apply,
    Km_Kp_apply, map_smul] at h
  exact h

/-- `K F = qi² F K`, pointwise. -/
theorem Kp_F_apply (y : P) : Kp hqi (F hqi y) = qi ^ 2 • F hqi (Kp hqi y) := by
  have h := congrArg (fun f : P →ₗ[R] P => f (Kp hqi y)) (KFK hqi)
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.smul_apply,
    Km_Kp_apply] at h
  exact h

theorem EF_rel : (q - qi) • (E hqi ∘ₗ F hqi - F hqi ∘ₗ E hqi)
    = (Kp hqi).toLinearMap - (Km hqi).toLinearMap := by
  rw [← sub_eq_zero]
  refine twisted_eq_zero _ (Kp hqi) (Km hqi) (fun x y => ?_) ?_ ?_
  · simp only [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.smul_apply,
      AlgHom.toLinearMap_apply, map_mul, F_mul, E_mul, map_add, E_Km_apply, Kp_F_apply]
    rw [smul_mul_smul_comm]
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm]
    linear_combination (norm := module) ((q - qi) * (q * qi + 1) * hqi) •
      (Km hqi (E hqi x) * F hqi (Kp hqi y))
  · simp [sub_smul]
  · simp [sub_smul]

/-- **The quantum plane as a `U_q(sl₂)`-module** (its multiplication is covariant by `E_mul`,
`F_mul` and the algebra maps `K^{±1}`). -/
noncomputable def planeRep : RepIn q qi (Module.End R P) where
  E := E hqi
  F := F hqi
  Kp := (Kp hqi).toLinearMap
  Km := (Km hqi).toLinearMap
  Kp_Km := LinearMap.ext fun x => Kp_Km_apply hqi x
  Km_Kp := LinearMap.ext fun x => Km_Kp_apply hqi x
  KE := LinearMap.ext fun x => by
    have := congrArg (fun f : P →ₗ[R] P => f x) (KEK hqi)
    simpa only [LinearMap.comp_apply, Module.End.mul_apply] using this
  KF := LinearMap.ext fun x => by
    have := congrArg (fun f : P →ₗ[R] P => f x) (KFK hqi)
    simpa only [LinearMap.comp_apply, Module.End.mul_apply] using this
  EF := LinearMap.ext fun x => by
    have := congrArg (fun f : P →ₗ[R] P => f x) (EF_rel hqi)
    simpa only [LinearMap.comp_apply, Module.End.mul_apply, LinearMap.sub_apply,
      LinearMap.smul_apply] using this

/-! ### The action on the monomials `vᵃ uᵇ` -/

theorem Kp_mono (a b : ℕ) : Kp hqi ((v : P) ^ a * u ^ b) = (q ^ a * qi ^ b) • (v ^ a * u ^ b) := by
  rw [map_mul, map_pow, map_pow, Kp_u, Kp_v, smul_pow, smul_pow, smul_mul_smul_comm]

theorem Km_mono (a b : ℕ) : Km hqi ((v : P) ^ a * u ^ b) = (qi ^ a * q ^ b) • (v ^ a * u ^ b) := by
  rw [map_mul, map_pow, map_pow, Km_u, Km_v, smul_pow, smul_pow, smul_mul_smul_comm]

theorem E_vpow (a : ℕ) : E hqi ((v : P) ^ a) = 0 := by
  induction a with
  | zero =>
    show (triE (q := q) qi (v ^ 0) (0, 1)).1 = 0
    rw [pow_zero, map_one]; rfl
  | succ a ih => rw [pow_succ, E_mul, ih, E_v, mul_zero, zero_mul, add_zero]

theorem F_upow (b : ℕ) : F hqi ((u : P) ^ b) = 0 := by
  induction b with
  | zero =>
    show (triF (q := q) qi (u ^ 0) (0, 1)).1 = 0
    rw [pow_zero, map_one]; rfl
  | succ b ih => rw [pow_succ, F_mul, ih, F_u, mul_zero, zero_mul, add_zero]

theorem u_pow_v (b : ℕ) : (u : P) ^ b * v = q ^ b • (v * u ^ b) := by
  have := pow_comm (uv (q := q) (R := R)) b 1
  rwa [pow_one, mul_one] at this

theorem E_upow (b : ℕ) : E hqi ((u : P) ^ (b + 1)) = qintOf q qi (b + 1) • (v * u ^ b) := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [pow_succ, E_mul, ih, E_u, Kp_u, u_pow_v, smul_mul_assoc, mul_smul_comm, mul_assoc,
      ← pow_succ, smul_smul, ← add_smul, qintOf_succ q qi (b + 1)]
    congr 1; ring

theorem F_vpow (a : ℕ) : F hqi ((v : P) ^ (a + 1)) = qintOf q qi (a + 1) • (v ^ a * u) := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [pow_succ, F_mul, ih, F_v, map_pow, Km_v, smul_pow, smul_mul_assoc, smul_mul_assoc,
      mul_assoc, uv, mul_smul_comm, ← mul_assoc, ← pow_succ, smul_smul, ← add_smul,
      qintOf_succ' q qi (a + 1)]
    congr 1; ring

theorem E_mono (a b : ℕ) :
    E hqi ((v : P) ^ a * u ^ (b + 1)) = qintOf q qi (b + 1) • (v ^ (a + 1) * u ^ b) := by
  rw [E_mul, E_vpow, zero_mul, add_zero, E_upow, mul_smul_comm, ← mul_assoc, ← pow_succ]

theorem F_mono (a b : ℕ) :
    F hqi ((v : P) ^ (a + 1) * u ^ b) = qintOf q qi (a + 1) • (v ^ a * u ^ (b + 1)) := by
  rw [F_mul, F_upow, mul_zero, zero_add, F_vpow, smul_mul_assoc, mul_assoc, ← pow_succ']

/-- **The `q`-Laplacian on a monomial**: `Δ_q (vᵃ uᵇ) = (q^{a+b+1} + qi^{a+b+1}) vᵃ uᵇ`. -/
theorem casimir_monomial (a b : ℕ) :
    casimir (planeRep hqi) ((v : P) ^ a * u ^ b)
      = (q ^ (a + b + 1) + qi ^ (a + b + 1)) • ((v : P) ^ a * u ^ b) := by
  have hFE : (planeRep hqi).F ((planeRep hqi).E ((v : P) ^ a * u ^ b))
      = (qintOf q qi (a + 1) * qintOf q qi b) • ((v : P) ^ a * u ^ b) := by
    cases b with
    | zero =>
      show F hqi (E hqi _) = _
      rw [pow_zero, mul_one, E_vpow, map_zero, qintOf_zero, mul_zero, zero_smul]
    | succ b =>
      show F hqi (E hqi _) = _
      rw [E_mono, LinearMap.map_smul, F_mono, smul_smul, mul_comm]
  simp only [casimir, LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, hFE]
  show _ + q • Kp hqi _ + qi • Km hqi _ = _
  rw [Kp_mono, Km_mono, smul_smul, smul_smul, smul_smul, ← add_smul, ← add_smul,
    ← casimir_scalar a b]

/-! ### The monomials span, and the Laplacian is diagonal by degree -/

/-- The span of the monomials `vᵃ uᵇ`. -/
noncomputable def monos : Submodule R P :=
  Submodule.span R (Set.range fun p : ℕ × ℕ => (v : P) ^ p.1 * u ^ p.2)

theorem mono_mem (a b : ℕ) : (v : P) ^ a * u ^ b ∈ monos (q := q) :=
  Submodule.subset_span ⟨(a, b), rfl⟩

theorem mul_mem_monos (x : P) : ∀ y ∈ monos (q := q), x * y ∈ monos (q := q) := by
  refine induction (C := fun x => ∀ y ∈ monos (q := q), x * y ∈ monos (q := q)) x
    (fun r y hy => ?_) ?_ ?_ (fun a b ha hb y hy => ?_) (fun a b ha hb y hy => ?_)
  · rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
    exact Submodule.smul_mem _ _ hy
  · intro y hy
    refine Submodule.span_induction (fun z hz => ?_) (by rw [mul_zero]; exact Submodule.zero_mem _)
      (fun z w _ _ hz hw => by rw [mul_add]; exact Submodule.add_mem _ hz hw)
      (fun r z _ hz => by rw [mul_smul_comm]; exact Submodule.smul_mem _ _ hz) hy
    obtain ⟨⟨a, b⟩, rfl⟩ := hz
    dsimp only
    rw [← mul_assoc, mul_pow_comm (uv (q := q) (R := R)) a, smul_mul_assoc, mul_assoc,
      ← pow_succ']
    exact Submodule.smul_mem _ _ (mono_mem a (b + 1))
  · intro y hy
    refine Submodule.span_induction (fun z hz => ?_) (by rw [mul_zero]; exact Submodule.zero_mem _)
      (fun z w _ _ hz hw => by rw [mul_add]; exact Submodule.add_mem _ hz hw)
      (fun r z _ hz => by rw [mul_smul_comm]; exact Submodule.smul_mem _ _ hz) hy
    obtain ⟨⟨a, b⟩, rfl⟩ := hz
    dsimp only
    rw [← mul_assoc, ← pow_succ']
    exact mono_mem (a + 1) b
  · rw [add_mul]; exact Submodule.add_mem _ (ha y hy) (hb y hy)
  · rw [mul_assoc]; exact ha _ (hb y hy)

/-- **The monomials `vᵃ uᵇ` span the quantum plane.** -/
theorem monomial_span : monos (q := q) = (⊤ : Submodule R P) := by
  refine eq_top_iff.2 fun x _ => ?_
  have := mul_mem_monos x 1 (by simpa using mono_mem (q := q) 0 0)
  rwa [mul_one] at this

/-- The degree-`k` part: the span of the `vᵃ uᵇ` with `a + b = k`. -/
noncomputable def Q (k : ℕ) : Submodule R P :=
  Submodule.span R {x | ∃ a b, a + b = k ∧ x = (v : P) ^ a * u ^ b}

/-- **The `q`-Laplacian is diagonal by degree**: on `Q k` it is the scalar
`q^{k+1} + qi^{k+1}`. -/
theorem casimir_on_degree (k : ℕ) (x : P) (hx : x ∈ Q (q := q) k) :
    casimir (planeRep hqi) x = (q ^ (k + 1) + qi ^ (k + 1)) • x := by
  refine Submodule.span_induction (fun z hz => ?_) (by rw [map_zero, smul_zero])
    (fun z w _ _ hz hw => by rw [map_add, hz, hw, smul_add])
    (fun r z _ hz => by rw [LinearMap.map_smul, hz, smul_comm]) hx
  obtain ⟨a, b, rfl, rfl⟩ := hz
  exact casimir_monomial hqi a b

/-- The degree parts exhaust the quantum plane. -/
theorem iSup_Q : ⨆ k, Q (q := q) k = (⊤ : Submodule R P) := by
  rw [← monomial_span (q := q), monos]
  exact le_antisymm (iSup_le fun k => Submodule.span_le.2 fun x ⟨a, b, _, hx⟩ =>
      hx ▸ Submodule.subset_span ⟨(a, b), rfl⟩) (Submodule.span_le.2 fun x ⟨⟨a, b⟩, hx⟩ =>
      hx ▸ Submodule.mem_iSup_of_mem (a + b) (Submodule.subset_span ⟨a, b, rfl, rfl⟩))

/-- **The quantum plane is a `U_q(sl₂)`-module algebra.** The covariant operators satisfy the
relations of `U_q(sl₂)` (`planeRep`), `K^{±1}` act by algebra automorphisms, and `E`, `F` obey
the twisted Leibniz rules, so multiplication is a map of `U_q(sl₂)`-modules. -/
theorem planeRep_moduleAlgebra :
    (planeRep hqi).Kp * (planeRep hqi).Km = 1 ∧ (planeRep hqi).Km * (planeRep hqi).Kp = 1 ∧
    (planeRep hqi).Kp * (planeRep hqi).E * (planeRep hqi).Km = q ^ 2 • (planeRep hqi).E ∧
    (planeRep hqi).Kp * (planeRep hqi).F * (planeRep hqi).Km = qi ^ 2 • (planeRep hqi).F ∧
    (q - qi) • ((planeRep hqi).E * (planeRep hqi).F - (planeRep hqi).F * (planeRep hqi).E)
      = (planeRep hqi).Kp - (planeRep hqi).Km ∧
    (∀ x y : P, Kp hqi (x * y) = Kp hqi x * Kp hqi y) ∧
    (∀ x y : P, Km hqi (x * y) = Km hqi x * Km hqi y) ∧
    (∀ x y : P, E hqi (x * y) = x * E hqi y + E hqi x * Kp hqi y) ∧
    (∀ x y : P, F hqi (x * y) = Km hqi x * F hqi y + F hqi x * y) :=
  ⟨(planeRep hqi).Kp_Km, (planeRep hqi).Km_Kp, (planeRep hqi).KE, (planeRep hqi).KF,
    (planeRep hqi).EF, fun x y => map_mul _ x y, fun x y => map_mul _ x y,
    E_mul hqi, F_mul hqi⟩

/-- **Bundled degree-diagonal `q`-Laplacian theorem (`prop:q-laplacian-diagonal-by-degree`).**
Combines all five claims:
1. Monomial action `Δ_q (vᵃ uᵇ) = (q^{a+b+1} + qi^{a+b+1}) vᵃ uᵇ`;
2. The monomials `vᵃ uᵇ` span the quantum plane `O_q`;
3. `Δ_q` acts on the homogeneous degree-`k` subspace `Q k` as `q^{k+1} + qi^{k+1}`;
4. The homogeneous degree-`k` subspaces exhaust `O_q` (`⨆ k, Q k = ⊤`);
5. `Δ_q` acts by the same scalar `q^{k+1} + qi^{k+1}` on the `(k + 1)`-dimensional irreducible
   representation `V R k`. -/
theorem q_laplacian_diagonal_by_degree (hqi : q * qi = 1) :
    (∀ a b : ℕ,
      casimir (planeRep hqi) ((v : P) ^ a * u ^ b)
        = (q ^ (a + b + 1) + qi ^ (a + b + 1)) • ((v : P) ^ a * u ^ b)) ∧
    monos (q := q) = (⊤ : Submodule R P) ∧
    (∀ (k : ℕ) (x : P), x ∈ Q (q := q) k →
      casimir (planeRep hqi) x = (q ^ (k + 1) + qi ^ (k + 1)) • x) ∧
    (⨆ k, Q (q := q) k) = (⊤ : Submodule R P) ∧
    (∀ k : ℕ,
      casimir (irrepEnd hqi k) = (q ^ (k + 1) + qi ^ (k + 1)) • (1 : Module.End R (V R k))) :=
  ⟨casimir_monomial hqi, monomial_span, casimir_on_degree hqi, iSup_Q, casimir_irrep hqi⟩

end QOU.QuantumGroup.QuantumPlaneCovariant
