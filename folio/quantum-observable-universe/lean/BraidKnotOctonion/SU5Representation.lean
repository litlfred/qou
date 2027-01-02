import MathlibExt.ExteriorTop
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.RepresentationTheory.Basic

/-!
# The exterior algebra of `V ⊕ W` for `GL₁ × SL(V) × SL(W)`, with `dim V = 2` and `dim W = 3`

Baez and Huerta, Theorem 1: the square

  `U(1) × SU(2) × SU(3) → SU(5)`, `(α, g, h) ↦ φ(α, g, h) = α³ g ⊕ α⁻² h`,
  `U(1) × SU(2) × SU(3) → U(F ⊕ F*)`, `SU(5) → U(Λ ℂ⁵)`, `U(F ⊕ F*) ≅ U(Λ ℂ⁵)`

commutes, where `F` is the sum of the six representations `ℂ_y ⊗ ℂ^a ⊗ ℂ^b` of their Table 1 and `α` acts on
`ℂ_y` by `α^{3y}`. The isomorphism is conjugation with a unitary map `f : F ⊕ F* → Λ ℂ⁵`.

`exterior_five` is the statement with `f`, over every commutative ring `R` with an involution, for modules
`V` and `W` with bases of 2 and 3 elements:

* `f` commutes with the action of `R^× × SL(V) × SL(W)`, so with that of the unitary subgroup;
* `f` preserves the Hermitian forms for which the standard bases are orthonormal;
* `φ(α, g, h)` has determinant 1, and it is unitary when `α`, `g` and `h` are.

With `Ω_V = v_0 ∧ v_1` and `Ω_W = w_0 ∧ w_1 ∧ w_2`, the map `f` is

  `V ∋ x ↦ x ∧ Ω_W`, `V ⊗ W ∋ x ⊗ y ↦ x ∧ y`, `1 ↦ Ω_V ∧ Ω_W`, `1 ↦ Ω_W`, `W ∋ y ↦ Ω_V ∧ y`, `W ∋ y ↦ y`

on `F`. On `F*` it is given by the contractions `ξ ↦ ξ ⌟ Ω_V` and `η ↦ η ⌟ Ω_W`, which are maps of
representations because the determinants are 1 (`MathlibExt.ExteriorWedge.map_ctr_top`). It sends the 32 basis
vectors to the 32 wedge products, up to sign (`modelEquiv_basis`).

-- Ref: [baez-huerta2010] Theorem 1 and Table 1.
-/

set_option autoImplicit false

open ExteriorAlgebra MathlibExt.Electrical.Contraction MathlibExt.ExteriorWedge QExterior
open scoped TensorProduct

namespace QOU.BraidKnot.SU5Representation

variable (R V W : Type*) [CommRing R] [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]

/-- The special linear group of a module. -/
noncomputable abbrev SL : Subgroup (V ≃ₗ[R] V) := (LinearEquiv.det : (V ≃ₗ[R] V) →* Rˣ).ker

/-- `GL₁ × SL(V) × SL(W)`. -/
abbrev Gauge : Type _ := Rˣ × SL R V × SL R W

variable {R V W}

/-- The representation twisted by the `k`-th power of the first factor: `ℂ_y ⊗ ρ` with `k = 3 y`. -/
def twist {M : Type*} [AddCommGroup M] [Module R M] (k : ℤ) (ρ : Representation R (Gauge R V W) M) :
    Representation R (Gauge R V W) M where
  toFun x := ((x.1 ^ k : Rˣ) : R) • ρ x
  map_one' := by simp
  map_mul' x y := by
    rw [Prod.fst_mul, mul_zpow, Units.val_mul, map_mul, smul_mul_smul_comm]

variable (R V W)

/-- `V` as a representation. -/
def repV : Representation R (Gauge R V W) V where
  toFun x := ((x.2.1 : V ≃ₗ[R] V) : V →ₗ[R] V)
  map_one' := rfl
  map_mul' _ _ := rfl

/-- `W` as a representation. -/
def repW : Representation R (Gauge R V W) W where
  toFun x := ((x.2.2 : W ≃ₗ[R] W) : W →ₗ[R] W)
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The trivial representation. -/
noncomputable abbrev triv : Representation R (Gauge R V W) R := 1

/-- The map `φ`: `(α, g, h) ↦ α³ g ⊕ α⁻² h`. -/
noncomputable def phi : Representation R (Gauge R V W) (V × W) :=
  (twist 3 (repV R V W)).prod (twist (-2) (repW R V W))

/-- The module of the fermion representation `F`. -/
abbrev Fermion : Type _ := V × (V ⊗[R] W) × R × R × W × W

/-- The fermion representation: left-handed leptons, left-handed quarks, right-handed neutrino,
right-handed electron, right-handed up quarks, right-handed down quarks. -/
noncomputable def fermion : Representation R (Gauge R V W) (Fermion R V W) :=
  (twist (-3) (repV R V W)).prod <| (twist 1 ((repV R V W).tprod (repW R V W))).prod <|
    (twist 0 (triv R V W)).prod <| (twist (-6) (triv R V W)).prod <|
      (twist 4 (repW R V W)).prod (twist (-2) (repW R V W))

/-- `F ⊕ F*`. -/
noncomputable def model :
    Representation R (Gauge R V W) (Fermion R V W × Module.Dual R (Fermion R V W)) :=
  (fermion R V W).prod (fermion R V W).dual

/-- The exterior algebra of `V ⊕ W`, on which `x` acts by `Λ(φ x)`. -/
noncomputable def ext : Representation R (Gauge R V W) (ExteriorAlgebra R (V × W)) where
  toFun x := (map (phi R V W x)).toLinearMap
  map_one' := by rw [map_one]; exact congrArg AlgHom.toLinearMap map_id
  map_mul' x y := by
    rw [map_mul]
    exact congrArg AlgHom.toLinearMap (map_comp_map (phi R V W y) (phi R V W x)).symm

section Top

variable {R V W} (v : Module.Basis (Fin 2) R V) (w : Module.Basis (Fin 3) R W)

/-- `Λ V → Λ (V ⊕ W)`. -/
noncomputable abbrev jV : ExteriorAlgebra R V →ₐ[R] ExteriorAlgebra R (V × W) :=
  map (LinearMap.inl R V W)

/-- `Λ W → Λ (V ⊕ W)`. -/
noncomputable abbrev jW : ExteriorAlgebra R W →ₐ[R] ExteriorAlgebra R (V × W) :=
  map (LinearMap.inr R V W)

theorem ext_jV (x : Gauge R V W) (a : ExteriorAlgebra R V) :
    ext R V W x (jV a) = jV (map (twist 3 (repV R V W) x) a) := by
  show (map (phi R V W x)) (map _ a) = _
  rw [← AlgHom.comp_apply, map_comp_map, ← AlgHom.comp_apply, map_comp_map]
  congr 2
  ext <;> simp [phi]

theorem ext_jW (x : Gauge R V W) (a : ExteriorAlgebra R W) :
    ext R V W x (jW a) = jW (map (twist (-2) (repW R V W) x) a) := by
  show (map (phi R V W x)) (map _ a) = _
  rw [← AlgHom.comp_apply, map_comp_map, ← AlgHom.comp_apply, map_comp_map]
  congr 2
  ext <;> simp [phi]

theorem ext_mul (x : Gauge R V W) (a b : ExteriorAlgebra R (V × W)) :
    ext R V W x (a * b) = ext R V W x a * ext R V W x b := map_mul (map (phi R V W x)) a b

theorem det_twist {M : Type*} [AddCommGroup M] [Module R M] {n : ℕ} (b : Module.Basis (Fin n) R M)
    (u : Rˣ) (g : M ≃ₗ[R] M) (hg : g ∈ SL R M) :
    LinearMap.det ((u : R) • (g : M →ₗ[R] M)) = (u : R) ^ n := by
  haveI := Module.Free.of_basis b
  have h : LinearMap.det (g : M →ₗ[R] M) = 1 := by
    have := congrArg Units.val (MonoidHom.mem_ker.1 hg)
    rwa [LinearEquiv.coe_det] at this
  rw [LinearMap.det_smul, h, mul_one]
  rcases subsingleton_or_nontrivial R with h' | h'
  · exact Subsingleton.elim _ _
  · rw [Module.finrank_eq_card_basis b, Fintype.card_fin]

/-- Contraction with the top product, for `u g` with `det g = 1`. -/
theorem map_ctr_smul {M : Type*} [AddCommGroup M] [Module R M] {n : ℕ}
    (b : Module.Basis (Fin n) R M) (u : Rˣ) (g : M ≃ₗ[R] M) (hg : g ∈ SL R M)
    (ξ : Module.Dual R M) :
    map ((u : R) • (g : M →ₗ[R] M)) (ctr ξ (ιMulti R n b)) =
      ((u : R) ^ n * ((u⁻¹ : Rˣ) : R)) •
        ctr (ξ ∘ₗ ((g⁻¹ : M ≃ₗ[R] M) : M →ₗ[R] M)) (ιMulti R n b) := by
  let e : M ≃ₗ[R] M := g.trans (LinearEquiv.smulOfUnit u)
  have he : (e : M →ₗ[R] M) = (u : R) • (g : M →ₗ[R] M) := rfl
  have h := map_ctr_top b e ξ
  rw [he, det_twist b u g hg] at h
  have h1 : ξ ∘ₗ (e.symm : M →ₗ[R] M) =
      ((u⁻¹ : Rˣ) : R) • ξ ∘ₗ ((g⁻¹ : M ≃ₗ[R] M) : M →ₗ[R] M) := by
    ext y
    show ξ (g.symm (u⁻¹ • y)) = ((u⁻¹ : Rˣ) : R) • ξ (g.symm y)
    rw [Units.smul_def, map_smul, map_smul]
  rw [h, h1, ctr_smul, LinearMap.smul_apply, mul_smul]

/-- `Ω_V = v_0 ∧ v_1`. -/
noncomputable abbrev topV : ExteriorAlgebra R V := ιMulti R 2 v

/-- `Ω_W = w_0 ∧ w_1 ∧ w_2`. -/
noncomputable abbrev topW : ExteriorAlgebra R W := ιMulti R 3 w

/-- `ξ ↦ ξ ⌟ Ω`, for a basis. -/
noncomputable def hodge {M : Type*} [AddCommGroup M] [Module R M] {n : ℕ}
    (b : Module.Basis (Fin n) R M) : Module.Dual R M →ₗ[R] ExteriorAlgebra R M where
  toFun ξ := ctr ξ (ιMulti R n b)
  map_add' ξ η := by rw [ctr_add, LinearMap.add_apply]
  map_smul' r ξ := by rw [ctr_smul, LinearMap.smul_apply, RingHom.id_apply]

/-- `m ⊗ n ↦ a(m) ∧ b(n)`. -/
noncomputable def tens {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (a : M →ₗ[R] ExteriorAlgebra R V) (b : N →ₗ[R] ExteriorAlgebra R W) :
    M ⊗[R] N →ₗ[R] ExteriorAlgebra R (V × W) :=
  TensorProduct.lift ((LinearMap.mul R (ExteriorAlgebra R (V × W))).compl₁₂
    ((jV (R := R) (V := V) (W := W)).toLinearMap ∘ₗ a)
    ((jW (R := R) (V := V) (W := W)).toLinearMap ∘ₗ b))

theorem tens_tmul {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (a : M →ₗ[R] ExteriorAlgebra R V) (b : N →ₗ[R] ExteriorAlgebra R W) (m : M) (n : N) :
    tens a b (m ⊗ₜ n) = jV (a m) * jW (b n) := rfl

/-- The map on the fermions. -/
noncomputable def onF : Fermion R V W →ₗ[R] ExteriorAlgebra R (V × W) :=
  (LinearMap.mulRight R (jW (topW w)) ∘ₗ (jV (R := R) (V := V) (W := W)).toLinearMap ∘ₗ ι R).coprod <|
    (tens (ι R) (ι R)).coprod <|
      (LinearMap.toSpanSingleton R _ (jV (topV v) * jW (topW w))).coprod <|
        (LinearMap.toSpanSingleton R _ (jW (topW w))).coprod <|
          (LinearMap.mulLeft R (jV (topV v)) ∘ₗ (jW (R := R) (V := V) (W := W)).toLinearMap ∘ₗ ι R).coprod
            ((jW (R := R) (V := V) (W := W)).toLinearMap ∘ₗ ι R)

/-- The map on the antifermions. -/
noncomputable def onDual : Module.Dual R (Fermion R V W) →ₗ[R] ExteriorAlgebra R (V × W) where
  toFun ζ :=
    jV (hodge v (ζ ∘ₗ LinearMap.inl R _ _)) +
    tens (hodge v) (hodge w) ((TensorProduct.dualDistribEquivOfBasis v w).symm
      (ζ ∘ₗ LinearMap.inr R _ _ ∘ₗ LinearMap.inl R _ _)) +
    ζ (0, 0, 1, 0, 0, 0) • 1 +
    ζ (0, 0, 0, 1, 0, 0) • jV (topV v) +
    jW (hodge w (ζ ∘ₗ LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ
      LinearMap.inr R _ _ ∘ₗ LinearMap.inl R _ _)) +
    jV (topV v) * jW (hodge w (ζ ∘ₗ LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ
      LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _))
  map_add' ζ ζ' := by
    simp only [LinearMap.add_comp, map_add, LinearMap.add_apply, add_smul, mul_add]
    abel
  map_smul' r ζ := by
    simp only [LinearMap.smul_comp, map_smul, LinearMap.smul_apply, smul_add, smul_eq_mul, mul_smul,
      mul_smul_comm, RingHom.id_apply]

theorem ext_topV (x : Gauge R V W) :
    ext R V W x (jV (topV v)) = ((x.1 ^ (6 : ℤ) : Rˣ) : R) • jV (topV v) := by
  rw [ext_jV, MathlibExt.ExteriorWedge.map_top, map_smul]
  congr 1
  refine (det_twist v (x.1 ^ (3 : ℤ)) x.2.1 x.2.1.2).trans ?_
  rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul]; rfl

theorem ext_topW (x : Gauge R V W) :
    ext R V W x (jW (topW w)) = ((x.1 ^ (-6 : ℤ) : Rˣ) : R) • jW (topW w) := by
  rw [ext_jW, MathlibExt.ExteriorWedge.map_top, map_smul]
  congr 1
  refine (det_twist w (x.1 ^ (-2 : ℤ)) x.2.2 x.2.2.2).trans ?_
  rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul]; rfl

theorem ext_hodgeV (x : Gauge R V W) (ξ : Module.Dual R V) :
    ext R V W x (jV (hodge v ξ)) =
      ((x.1 ^ (3 : ℤ) : Rˣ) : R) • jV (hodge v (ξ ∘ₗ repV R V W x⁻¹)) := by
  rw [ext_jV]
  refine (congrArg jV (map_ctr_smul v (x.1 ^ (3 : ℤ)) x.2.1 x.2.1.2 ξ)).trans ?_
  rw [map_smul]
  congr 1
  rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_mul, ← zpow_neg, ← zpow_add]
  rfl

theorem ext_hodgeW (x : Gauge R V W) (η : Module.Dual R W) :
    ext R V W x (jW (hodge w η)) =
      ((x.1 ^ (-4 : ℤ) : Rˣ) : R) • jW (hodge w (η ∘ₗ repW R V W x⁻¹)) := by
  rw [ext_jW]
  refine (congrArg jW (map_ctr_smul w (x.1 ^ (-2 : ℤ)) x.2.2 x.2.2.2 η)).trans ?_
  rw [map_smul]
  congr 1
  rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_mul, ← zpow_neg, ← zpow_add]
  rfl

theorem ext_ιV (x : Gauge R V W) (m : V) :
    ext R V W x (jV (ι R m)) = ((x.1 ^ (3 : ℤ) : Rˣ) : R) • jV (ι R (repV R V W x m)) := by
  rw [ext_jV, map_apply_ι, ← map_smul, ← map_smul]; rfl

theorem ext_ιW (x : Gauge R V W) (m : W) :
    ext R V W x (jW (ι R m)) = ((x.1 ^ (-2 : ℤ) : Rˣ) : R) • jW (ι R (repW R V W x m)) := by
  rw [ext_jW, map_apply_ι, ← map_smul, ← map_smul]; rfl

theorem mul_zpow_smul {M : Type*} [AddCommGroup M] [Module R M] (a : Rˣ) (i j : ℤ) (m : M) :
    ((a ^ i : Rˣ) : R) • ((a ^ j : Rˣ) : R) • m = ((a ^ (i + j) : Rˣ) : R) • m := by
  rw [smul_smul, ← Units.val_mul, zpow_add]

theorem ext_pair {x : Gauge R V W} {a b a' b' : ExteriorAlgebra R (V × W)} {i j : ℤ}
    (ha : ext R V W x a = ((x.1 ^ i : Rˣ) : R) • a') (hb : ext R V W x b = ((x.1 ^ j : Rˣ) : R) • b')
    (k : ℤ) (hk : i + j = k) : ext R V W x (a * b) = ((x.1 ^ k : Rˣ) : R) • (a' * b') := by
  rw [ext_mul, ha, hb, smul_mul_smul_comm, ← Units.val_mul, ← zpow_add, hk]

theorem onF_apply (l : V) (q : V ⊗[R] W) (n e : R) (m m' : W) :
    onF v w (l, q, n, e, m, m') = jV (ι R l) * jW (topW w) + (tens (ι R) (ι R) q +
      (n • (jV (topV v) * jW (topW w)) + (e • jW (topW w) +
        (jV (topV v) * jW (ι R m) + jW (ι R m'))))) := rfl

theorem ext_tens_ι (x : Gauge R V W) (q : V ⊗[R] W) :
    ext R V W x (tens (ι R) (ι R) q) =
      ((x.1 ^ (1 : ℤ) : Rˣ) : R) • tens (ι R) (ι R) (((repV R V W).tprod (repW R V W)) x q) := by
  induction q using TensorProduct.induction_on with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb, smul_add]
  | tmul m m' =>
    rw [tens_tmul, ext_mul, ext_ιV, ext_ιW, smul_mul_smul_comm, ← Units.val_mul, ← zpow_add]; rfl

/-- The map on the fermions commutes with the action. -/
theorem onF_comm (x : Gauge R V W) (m : Fermion R V W) :
    ext R V W x (onF v w m) = onF v w (fermion R V W x m) := by
  obtain ⟨l, q, n, e, m, m'⟩ := m
  have h : fermion R V W x (l, q, n, e, m, m') =
      (((x.1 ^ (-3 : ℤ) : Rˣ) : R) • repV R V W x l,
        ((x.1 ^ (1 : ℤ) : Rˣ) : R) • ((repV R V W).tprod (repW R V W)) x q,
        ((x.1 ^ (0 : ℤ) : Rˣ) : R) • n, ((x.1 ^ (-6 : ℤ) : Rˣ) : R) • e,
        ((x.1 ^ (4 : ℤ) : Rˣ) : R) • repW R V W x m,
        ((x.1 ^ (-2 : ℤ) : Rˣ) : R) • repW R V W x m') := rfl
  rw [h, onF_apply, onF_apply]
  simp only [map_add, map_smul, smul_mul_assoc, mul_smul_comm, smul_assoc]
  rw [ext_pair (ext_ιV x l) (ext_topW w x) (-3) rfl, ext_tens_ι,
    ext_pair (ext_topV v x) (ext_topW w x) 0 rfl, ext_topW,
    ext_pair (ext_topV v x) (ext_ιW x m) 4 rfl, ext_ιW, smul_comm n, smul_comm e]

/-- The dual of the action, on one summand. -/
theorem ext_tens_hodge (x : Gauge R V W) (ζ : Module.Dual R (V ⊗[R] W)) :
    ext R V W x (tens (hodge v) (hodge w) ((TensorProduct.dualDistribEquivOfBasis v w).symm ζ)) =
      ((x.1 ^ (-1 : ℤ) : Rˣ) : R) • tens (hodge v) (hodge w)
        ((TensorProduct.dualDistribEquivOfBasis v w).symm
          (ζ ∘ₗ ((repV R V W).tprod (repW R V W)) x⁻¹)) := by
  obtain ⟨t, rfl⟩ := (TensorProduct.dualDistribEquivOfBasis v w).surjective ζ
  rw [LinearEquiv.symm_apply_apply]
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb, LinearMap.add_comp, smul_add]
  | tmul ξ η =>
    have h : (TensorProduct.dualDistribEquivOfBasis v w (ξ ⊗ₜ η)) ∘ₗ
        ((repV R V W).tprod (repW R V W)) x⁻¹ = TensorProduct.dualDistribEquivOfBasis v w
          ((ξ ∘ₗ repV R V W x⁻¹) ⊗ₜ (η ∘ₗ repW R V W x⁻¹)) := by
      refine TensorProduct.ext' fun m m' => ?_
      simp [TensorProduct.dualDistribEquivOfBasis_apply_apply]
    rw [h, LinearEquiv.symm_apply_apply, tens_tmul, tens_tmul, ext_mul, ext_hodgeV, ext_hodgeW,
      smul_mul_smul_comm, ← Units.val_mul, ← zpow_add]; rfl

/-- The dual action in terms of the restriction to one summand `i : M → F` on which the fermion
representation is `ρ` twisted by `k`. -/
theorem dual_comp {M : Type*} [AddCommGroup M] [Module R M] (i : M →ₗ[R] Fermion R V W) (k : ℤ)
    (ρ : Representation R (Gauge R V W) M)
    (h : ∀ x, fermion R V W x ∘ₗ i = i ∘ₗ twist k ρ x) (x : Gauge R V W)
    (ζ : Module.Dual R (Fermion R V W)) (k' : ℤ) (hk : -k = k') :
    (fermion R V W).dual x ζ ∘ₗ i = ((x.1 ^ k' : Rˣ) : R) • (ζ ∘ₗ i) ∘ₗ ρ x⁻¹ := by
  subst hk
  have h1 : (fermion R V W).dual x ζ ∘ₗ i = (ζ ∘ₗ i) ∘ₗ twist k ρ x⁻¹ := by
    rw [LinearMap.comp_assoc, ← h]; rfl
  rw [h1]
  ext m
  show (ζ ∘ₗ i) ((((x.1⁻¹) ^ k : Rˣ) : R) • ρ x⁻¹ m) = _
  rw [map_smul, inv_zpow, zpow_neg]; rfl

theorem jV_smul (r : R) {ξ ξ' : Module.Dual R V} (h : ξ' = r • ξ) :
    r • jV (W := W) (hodge v ξ) = jV (hodge v ξ') := by rw [h, map_smul, map_smul]

theorem jW_smul (r : R) {η η' : Module.Dual R W} (h : η' = r • η) :
    r • jW (V := V) (hodge w η) = jW (hodge w η') := by rw [h, map_smul, map_smul]

theorem topV_jW_smul (r : R) {η η' : Module.Dual R W} (h : η' = r • η) :
    r • (jV (topV v) * jW (hodge w η)) = jV (topV v) * jW (hodge w η') := by
  rw [h, map_smul, map_smul, mul_smul_comm]

theorem tens_smul (r : R) {ζ ζ' : Module.Dual R (V ⊗[R] W)} (h : ζ' = r • ζ) :
    r • tens (hodge v) (hodge w) ((TensorProduct.dualDistribEquivOfBasis v w).symm ζ) =
      tens (hodge v) (hodge w) ((TensorProduct.dualDistribEquivOfBasis v w).symm ζ') := by
  rw [h, map_smul, map_smul]

/-- The map on the antifermions commutes with the action. -/
theorem onDual_comm (x : Gauge R V W) (ζ : Module.Dual R (Fermion R V W)) :
    ext R V W x (onDual v w ζ) = onDual v w ((fermion R V W).dual x ζ) := by
  have h1 := dual_comp (LinearMap.inl R _ _) (-3) (repV R V W) (fun x => by
    ext m <;> simp [fermion]) x ζ 3 rfl
  have h2 := dual_comp (LinearMap.inr R _ _ ∘ₗ LinearMap.inl R _ _) 1 ((repV R V W).tprod (repW R V W))
    (fun x => by ext m <;> simp [fermion]) x ζ (-1) rfl
  have h5 := dual_comp (LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ
    LinearMap.inr R _ _ ∘ₗ LinearMap.inl R _ _) 4 (repW R V W)
    (fun x => by ext m <;> simp [fermion]) x ζ (-4) rfl
  have h6 := dual_comp (LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ
    LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _) (-2) (repW R V W)
    (fun x => by ext m <;> simp [fermion]) x ζ 2 rfl
  have h3 : (fermion R V W).dual x ζ (0, 0, 1, 0, 0, 0) = ζ (0, 0, 1, 0, 0, 0) := by
    show ζ (fermion R V W x⁻¹ _) = _
    simp [fermion, twist]
  have h4 : (fermion R V W).dual x ζ (0, 0, 0, 1, 0, 0) =
      ((x.1 ^ (6 : ℤ) : Rˣ) : R) • ζ (0, 0, 0, 1, 0, 0) := by
    show ζ (fermion R V W x⁻¹ _) = _
    rw [← map_smul]
    simp [fermion, twist]
  have t1 := (ext_hodgeV v x _).trans (jV_smul v _ h1)
  have t2 := (ext_tens_hodge v w x _).trans (tens_smul v w _ h2)
  have t5 := (ext_hodgeW w x _).trans (jW_smul w _ h5)
  have t6 := (ext_pair (ext_topV v x) (ext_hodgeW w x _) 2 rfl).trans (topV_jW_smul v w _ h6)
  have t3 : ext R V W x (ζ (0, 0, 1, 0, 0, 0) • 1) =
      (fermion R V W).dual x ζ (0, 0, 1, 0, 0, 0) • 1 := by
    rw [h3, map_smul]; exact congrArg _ (map_one (map (phi R V W x)))
  have t4 : ext R V W x (ζ (0, 0, 0, 1, 0, 0) • jV (topV v)) =
      (fermion R V W).dual x ζ (0, 0, 0, 1, 0, 0) • jV (topV v) := by
    rw [h4, map_smul, ext_topV, smul_comm, smul_assoc]
  refine (map_add _ _ _).trans (congrArg₂ _ ((map_add _ _ _).trans (congrArg₂ _ ((map_add _ _ _).trans
    (congrArg₂ _ ((map_add _ _ _).trans (congrArg₂ _ ((map_add _ _ _).trans
      (congrArg₂ _ t1 t2)) t3)) t4)) t5)) t6)

/-! ## The images of the basis vectors -/

/-- The labels of the basis of `F`: isospin and colour. -/
abbrev Label : Type := Fin 2 ⊕ (Fin 2 × Fin 3) ⊕ Unit ⊕ Unit ⊕ Fin 3 ⊕ Fin 3

/-- The basis of `F` made of the bases of `V`, `W` and `V ⊗ W`. -/
noncomputable def fermionBasis : Module.Basis Label R (Fermion R V W) :=
  v.prod ((v.tensorProduct w).prod ((Module.Basis.singleton Unit R).prod
    ((Module.Basis.singleton Unit R).prod (w.prod w))))

/-- The basis of `F ⊕ F*`: the basis of `F` and its dual basis. -/
noncomputable def modelBasis :
    Module.Basis (Label ⊕ Label) R (Fermion R V W × Module.Dual R (Fermion R V W)) :=
  (fermionBasis v w).prod (fermionBasis v w).dualBasis

/-- The wedge product for each label: the subset of `{0, 1}` and the subset of `{0, 1, 2}`. -/
def code : Label ⊕ Label → Finset (Fin 2) × Finset (Fin 3)
  | .inl (.inl i) => ({i}, Finset.univ)
  | .inl (.inr (.inl p)) => ({p.1}, {p.2})
  | .inl (.inr (.inr (.inl _))) => (Finset.univ, Finset.univ)
  | .inl (.inr (.inr (.inr (.inl _)))) => (∅, Finset.univ)
  | .inl (.inr (.inr (.inr (.inr (.inl j))))) => (Finset.univ, {j})
  | .inl (.inr (.inr (.inr (.inr (.inr j))))) => (∅, {j})
  | .inr (.inl i) => ({i}ᶜ, ∅)
  | .inr (.inr (.inl p)) => ({p.1}ᶜ, {p.2}ᶜ)
  | .inr (.inr (.inr (.inl _))) => (∅, ∅)
  | .inr (.inr (.inr (.inr (.inl _)))) => (Finset.univ, ∅)
  | .inr (.inr (.inr (.inr (.inr (.inl j))))) => (∅, {j}ᶜ)
  | .inr (.inr (.inr (.inr (.inr (.inr j))))) => (Finset.univ, {j}ᶜ)

/-- The sign of `e_i^* ⌟ Ω`. -/
def sgn {n : ℕ} (i : Fin n) : ℤˣ := (-1) ^ (i : ℕ)

/-- The sign for each label. -/
def sign : Label ⊕ Label → ℤˣ
  | .inl _ => 1
  | .inr (.inl i) => sgn i
  | .inr (.inr (.inl p)) => sgn p.1 * sgn p.2
  | .inr (.inr (.inr (.inl _))) => 1
  | .inr (.inr (.inr (.inr (.inl _)))) => 1
  | .inr (.inr (.inr (.inr (.inr (.inl j))))) => sgn j
  | .inr (.inr (.inr (.inr (.inr (.inr j))))) => sgn j

theorem code_bijective : Function.Bijective code := by
  rw [Fintype.bijective_iff_injective_and_card]
  exact ⟨by decide, by decide⟩

theorem topV_eq : topV v = mon (fun i => ι R (v i)) Finset.univ := by
  rw [show (Finset.univ : Finset (Fin 2)) = insert 0 {1} by decide, mon_insert _ (by decide),
    mon_singleton]
  exact (ιMulti_apply _).trans (by simp [List.ofFn_succ])

theorem topW_eq : topW w = mon (fun i => ι R (w i)) Finset.univ := by
  rw [show (Finset.univ : Finset (Fin 3)) = insert 0 (insert 1 {2}) by decide,
    mon_insert _ (by decide), mon_insert _ (by decide), mon_singleton]
  exact (ιMulti_apply _).trans (by simp [List.ofFn_succ])

theorem hodgeV_eq (i : Fin 2) :
    hodge v (v.dualBasis i) = (sgn i : ℤˣ) • mon (fun i => ι R (v i)) {i}ᶜ := by
  show ctr _ (topV v) = _
  rw [topV_eq, show (Finset.univ : Finset (Fin 2)) = insert 0 {1} by decide,
    mon_insert _ (by decide), mon_singleton, ctr_ι_mul, ← mul_one (ι R (v 1)), ctr_ι_mul, ctr_one]
  fin_cases i
  · rw [show ({(⟨0, by decide⟩ : Fin 2)}ᶜ : Finset (Fin 2)) = {1} by decide]
    simp [sgn]
  · rw [show ({(⟨1, by decide⟩ : Fin 2)}ᶜ : Finset (Fin 2)) = {0} by decide]
    simp [sgn]

theorem hodgeW_eq (i : Fin 3) :
    hodge w (w.dualBasis i) = (sgn i : ℤˣ) • mon (fun i => ι R (w i)) {i}ᶜ := by
  show ctr _ (topW w) = _
  rw [topW_eq, show (Finset.univ : Finset (Fin 3)) = insert 0 (insert 1 {2}) by decide,
    mon_insert _ (by decide), mon_insert _ (by decide), mon_singleton, ctr_ι_mul, ctr_ι_mul,
    ← mul_one (ι R (w 2)), ctr_ι_mul, ctr_one]
  fin_cases i
  · rw [show ({(⟨0, by decide⟩ : Fin 3)}ᶜ : Finset (Fin 3)) = insert 1 {2} by decide,
      mon_insert _ (by decide)]
    simp [sgn]
  · rw [show ({(⟨1, by decide⟩ : Fin 3)}ᶜ : Finset (Fin 3)) = insert 0 {2} by decide,
      mon_insert _ (by decide)]
    simp [sgn]
  · rw [show ({(⟨2, by decide⟩ : Fin 3)}ᶜ : Finset (Fin 3)) = insert 0 {1} by decide,
      mon_insert _ (by decide)]
    simp [sgn]

theorem wedge_eq (p : Finset (Fin 2) × Finset (Fin 3)) : wedgeBasisProd v w p =
    jV (mon (fun i => ι R (v i)) p.1) * jW (mon (fun i => ι R (w i)) p.2) := by
  rw [wedgeBasisProd_apply, map_mon, map_mon]
  congr 2 <;> funext i <;> simp

/-- The map `F ⊕ F* → Λ (V ⊕ W)`. -/
noncomputable def onModel :
    Fermion R V W × Module.Dual R (Fermion R V W) →ₗ[R] ExteriorAlgebra R (V × W) :=
  (onF v w).coprod (onDual v w)

theorem basis_lepton (i : Fin 2) : fermionBasis v w (.inl i) = (v i, 0, 0, 0, 0, 0) := by
  simp [fermionBasis]; rfl

theorem basis_quark (p : Fin 2 × Fin 3) :
    fermionBasis v w (.inr (.inl p)) = (0, v p.1 ⊗ₜ w p.2, 0, 0, 0, 0) := by
  simp [fermionBasis, Module.Basis.tensorProduct_apply']; rfl

theorem basis_nu (a : Unit) : fermionBasis v w (.inr (.inr (.inl a))) = (0, 0, 1, 0, 0, 0) := by
  simp [fermionBasis]; rfl

theorem basis_e (a : Unit) :
    fermionBasis v w (.inr (.inr (.inr (.inl a)))) = (0, 0, 0, 1, 0, 0) := by
  simp [fermionBasis]; rfl

theorem basis_up (j : Fin 3) :
    fermionBasis v w (.inr (.inr (.inr (.inr (.inl j))))) = (0, 0, 0, 0, w j, 0) := by
  simp [fermionBasis]

theorem basis_down (j : Fin 3) :
    fermionBasis v w (.inr (.inr (.inr (.inr (.inr j))))) = (0, 0, 0, 0, 0, w j) := by
  simp [fermionBasis]

theorem onF_basis (i : Label) :
    onF v w (fermionBasis v w i) = wedgeBasisProd v w (code (.inl i)) := by
  rw [wedge_eq]
  rcases i with i | p | a | a | j | j
  · rw [basis_lepton, onF_apply, topW_eq]; simp [code]
  · rw [basis_quark, onF_apply, tens_tmul]; simp [code]
  · rw [basis_nu, onF_apply, topW_eq, topV_eq]; simp [code]
  · rw [basis_e, onF_apply, topW_eq]; simp [code]
  · rw [basis_up, onF_apply, topV_eq]; simp [code]
  · rw [basis_down, onF_apply]; simp [code]

/-- The dual basis restricted to one summand. -/
theorem dual_restrict {M κ : Type*} [AddCommGroup M] [Module R M] (b : Module.Basis κ R M)
    (i : M →ₗ[R] Fermion R V W) (l : κ → Label) (h : ∀ k, i (b k) = fermionBasis v w (l k))
    (a : Label) (ζ : Module.Dual R M) (hζ : ∀ k, ζ (b k) = if l k = a then 1 else 0) :
    (fermionBasis v w).dualBasis a ∘ₗ i = ζ :=
  b.ext fun k => by
    rw [LinearMap.comp_apply, h, Module.Basis.dualBasis_apply_self, hζ]

theorem onDual_restrict (a : Label) (ζ₁ : Module.Dual R V) (ζ₂ : Module.Dual R (V ⊗[R] W))
    (ζ₅ ζ₆ : Module.Dual R W) (h₁ : ∀ k, ζ₁ (v k) = if (.inl k : Label) = a then 1 else 0)
    (h₂ : ∀ p, ζ₂ (v.tensorProduct w p) = if (.inr (.inl p) : Label) = a then 1 else 0)
    (h₅ : ∀ k, ζ₅ (w k) = if (.inr (.inr (.inr (.inr (.inl k)))) : Label) = a then 1 else 0)
    (h₆ : ∀ k, ζ₆ (w k) = if (.inr (.inr (.inr (.inr (.inr k)))) : Label) = a then 1 else 0) :
    onDual v w ((fermionBasis v w).dualBasis a) =
      jV (hodge v ζ₁) +
      tens (hodge v) (hodge w) ((TensorProduct.dualDistribEquivOfBasis v w).symm ζ₂) +
      (if (.inr (.inr (.inl ())) : Label) = a then (1 : R) else 0) • 1 +
      (if (.inr (.inr (.inr (.inl ()))) : Label) = a then (1 : R) else 0) • jV (topV v) +
      jW (hodge w ζ₅) + jV (topV v) * jW (hodge w ζ₆) := by
  have r1 := dual_restrict v w v (LinearMap.inl R _ _) (fun i => .inl i)
    (fun k => (basis_lepton v w k).symm) a ζ₁ h₁
  have r2 := dual_restrict v w (v.tensorProduct w) (LinearMap.inr R _ _ ∘ₗ LinearMap.inl R _ _)
    (fun p => .inr (.inl p)) (fun k => by
      rw [basis_quark, Module.Basis.tensorProduct_apply']; rfl) a ζ₂ h₂
  have r5 := dual_restrict v w w (LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ
    LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ LinearMap.inl R _ _)
    (fun j => .inr (.inr (.inr (.inr (.inl j))))) (fun k => (basis_up v w k).symm) a ζ₅ h₅
  have r6 := dual_restrict v w w (LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ
    LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _)
    (fun j => .inr (.inr (.inr (.inr (.inr j))))) (fun k => (basis_down v w k).symm) a ζ₆ h₆
  have r3 : (fermionBasis v w).dualBasis a (0, 0, 1, 0, 0, 0) =
      if (.inr (.inr (.inl ())) : Label) = a then 1 else 0 := by
    rw [← basis_nu v w (), Module.Basis.dualBasis_apply_self]
  have r4 : (fermionBasis v w).dualBasis a (0, 0, 0, 1, 0, 0) =
      if (.inr (.inr (.inr (.inl ()))) : Label) = a then 1 else 0 := by
    rw [← basis_e v w (), Module.Basis.dualBasis_apply_self]
  have ev : onDual v w ((fermionBasis v w).dualBasis a) = _ + _ + _ + _ + _ + _ := rfl
  rw [ev, r1, r2, r3, r4, r5, r6]

theorem dualDistrib_basis (p k : Fin 2 × Fin 3) :
    TensorProduct.dualDistribEquivOfBasis v w (v.dualBasis p.1 ⊗ₜ w.dualBasis p.2)
      (v.tensorProduct w k) = if k = p then 1 else 0 := by
  rw [Module.Basis.tensorProduct_apply']
  show v.dualBasis p.1 (v k.1) * w.dualBasis p.2 (w k.2) = _
  rw [Module.Basis.dualBasis_apply_self, Module.Basis.dualBasis_apply_self]
  by_cases h1 : k.1 = p.1 <;> by_cases h2 : k.2 = p.2 <;> simp [Prod.ext_iff, h1, h2]

theorem smul_pair (a b : ℤˣ) (p : ExteriorAlgebra R V) (q : ExteriorAlgebra R W) :
    jV (a • p) * jW (b • q) = (a * b) • (jV p * jW q) := by
  rw [Units.smul_def, Units.smul_def, Units.smul_def, map_zsmul, map_zsmul, smul_mul_smul_comm,
    Units.val_mul]

theorem onDual_lepton (i : Fin 2) :
    onDual v w ((fermionBasis v w).dualBasis (.inl i)) =
    sign (.inr (.inl i)) • wedgeBasisProd v w (code (.inr (.inl i))) := by
  rw [wedge_eq]
  rw [onDual_restrict v w _ (v.dualBasis i) 0 0 0 (fun k => by
    rw [Module.Basis.dualBasis_apply_self]; simp only [Sum.inl.injEq]) (by simp) (by simp)
    (by simp), hodgeV_eq]
  simp [code, sign]

theorem onDual_quark (p : Fin 2 × Fin 3) :
    onDual v w ((fermionBasis v w).dualBasis (.inr (.inl p))) =
    sign (.inr (.inr (.inl p))) • wedgeBasisProd v w (code (.inr (.inr (.inl p)))) := by
  rw [wedge_eq]
  rw [onDual_restrict v w _ 0 (TensorProduct.dualDistribEquivOfBasis v w
      (v.dualBasis p.1 ⊗ₜ w.dualBasis p.2)) 0 0 (by simp) (fun k => by
    rw [dualDistrib_basis]; simp only [Sum.inl.injEq, Sum.inr.injEq]) (by simp) (by simp),
    LinearEquiv.symm_apply_apply, tens_tmul, hodgeV_eq, hodgeW_eq]
  have z1 : jV (R := R) (V := V) (W := W) (hodge v 0) = 0 := by rw [map_zero, map_zero]
  have z2 : jW (R := R) (V := V) (W := W) (hodge w 0) = 0 := by rw [map_zero, map_zero]
  rw [z1, z2, mul_zero, if_neg nofun, if_neg nofun, zero_smul, zero_smul, zero_add, add_zero,
    add_zero, add_zero, add_zero]
  exact smul_pair _ _ _ _

theorem onDual_nu (a : Unit) :
    onDual v w ((fermionBasis v w).dualBasis (.inr (.inr (.inl a)))) =
    sign (.inr (.inr (.inr (.inl a)))) • wedgeBasisProd v w (code (.inr (.inr (.inr (.inl a))))) := by
  rw [wedge_eq]
  rw [onDual_restrict v w _ 0 0 0 0 (by simp) (by simp) (by simp) (by simp)]
  simp [code, sign]

theorem onDual_e (a : Unit) :
    onDual v w ((fermionBasis v w).dualBasis (.inr (.inr (.inr (.inl a))))) =
    sign (.inr (.inr (.inr (.inr (.inl a))))) • wedgeBasisProd v w (code (.inr (.inr (.inr (.inr (.inl a)))))) := by
  rw [wedge_eq]
  rw [onDual_restrict v w _ 0 0 0 0 (by simp) (by simp) (by simp) (by simp), topV_eq]
  simp [code, sign]

theorem onDual_up (j : Fin 3) :
    onDual v w ((fermionBasis v w).dualBasis (.inr (.inr (.inr (.inr (.inl j)))))) =
    sign (.inr (.inr (.inr (.inr (.inr (.inl j)))))) • wedgeBasisProd v w (code (.inr (.inr (.inr (.inr (.inr (.inl j))))))) := by
  rw [wedge_eq]
  rw [onDual_restrict v w _ 0 0 (w.dualBasis j) 0 (by simp) (by simp) (fun k => by
    rw [Module.Basis.dualBasis_apply_self]; simp only [Sum.inl.injEq, Sum.inr.injEq]) (by simp),
    hodgeW_eq]
  simp [code, sign]

theorem onDual_down (j : Fin 3) :
    onDual v w ((fermionBasis v w).dualBasis (.inr (.inr (.inr (.inr (.inr j)))))) =
    sign (.inr (.inr (.inr (.inr (.inr (.inr j)))))) • wedgeBasisProd v w (code (.inr (.inr (.inr (.inr (.inr (.inr j))))))) := by
  rw [wedge_eq]
  rw [onDual_restrict v w _ 0 0 0 (w.dualBasis j) (by simp) (by simp) (by simp) (fun k => by
    rw [Module.Basis.dualBasis_apply_self]; simp only [Sum.inr.injEq]),
    hodgeW_eq, topV_eq]
  simp [code, sign]
  rw [Units.smul_def, Units.smul_def, mul_smul_comm]

theorem onDual_basis (a : Label) :
    onDual v w ((fermionBasis v w).dualBasis a) =
      sign (.inr a) • wedgeBasisProd v w (code (.inr a)) := by
  rcases a with i | p | a | a | j | j
  · exact onDual_lepton v w _
  · exact onDual_quark v w _
  · exact onDual_nu v w _
  · exact onDual_e v w _
  · exact onDual_up v w _
  · exact onDual_down v w _

/-- The basis of the exterior algebra that is the image of the basis of `F ⊕ F*`. -/
noncomputable def imageBasis : Module.Basis (Label ⊕ Label) R (ExteriorAlgebra R (V × W)) :=
  ((wedgeBasisProd v w).reindex (Equiv.ofBijective code code_bijective).symm).unitsSMul
    fun i => Units.map (Int.castRingHom R).toMonoidHom (sign i)

/-- `F ⊕ F* ≃ Λ (V ⊕ W)`. -/
noncomputable def modelEquiv : (Fermion R V W × Module.Dual R (Fermion R V W)) ≃ₗ[R]
    ExteriorAlgebra R (V × W) := (modelBasis v w).equiv (imageBasis v w) (Equiv.refl _)

theorem imageBasis_apply (i : Label ⊕ Label) :
    imageBasis v w i = sign i • wedgeBasisProd v w (code i) := by
  rw [imageBasis, Module.Basis.unitsSMul_apply, Module.Basis.reindex_apply, Units.smul_def,
    Units.smul_def]
  show (((sign i : ℤˣ) : ℤ) : R) • _ = _
  rw [Int.cast_smul_eq_zsmul]; rfl

theorem modelEquiv_basis (i : Label ⊕ Label) :
    modelEquiv v w (modelBasis v w i) = sign i • wedgeBasisProd v w (code i) := by
  rw [modelEquiv, Module.Basis.equiv_apply, Equiv.refl_apply, imageBasis_apply]

theorem modelEquiv_apply (m : Fermion R V W × Module.Dual R (Fermion R V W)) :
    modelEquiv v w m = onF v w m.1 + onDual v w m.2 := by
  have h : (modelEquiv v w).toLinearMap = (onF v w).coprod (onDual v w) :=
    (modelBasis v w).ext fun i => by
      refine (modelEquiv_basis v w i).trans ?_
      rcases i with i | i
      · rw [modelBasis, Module.Basis.prod_apply, Sum.elim_inl]
        simp [onF_basis, sign]
      · rw [modelBasis, Module.Basis.prod_apply, Sum.elim_inr]
        rw [Function.comp_apply, LinearMap.inr_apply, LinearMap.coprod_apply, map_zero, zero_add,
          onDual_basis]
  exact LinearMap.congr_fun h m

/-- The map commutes with the action. -/
theorem modelEquiv_comm (x : Gauge R V W) (m : Fermion R V W × Module.Dual R (Fermion R V W)) :
    ext R V W x (modelEquiv v w m) = modelEquiv v w (model R V W x m) := by
  rw [modelEquiv_apply, modelEquiv_apply, map_add, onF_comm, onDual_comm]; rfl

include v w in
/-- `det φ(α, g, h) = 1`. -/
theorem det_phi (x : Gauge R V W) : LinearMap.det (phi R V W x) = 1 := by
  haveI := Module.Free.of_basis v
  haveI := Module.Free.of_basis w
  haveI := Module.Finite.of_basis v
  haveI := Module.Finite.of_basis w
  have h : phi R V W x = (twist 3 (repV R V W) x).prodMap (twist (-2) (repW R V W) x) := rfl
  rw [h, LinearMap.det_prodMap]
  refine (congrArg₂ (· * ·) (det_twist v (x.1 ^ (3 : ℤ)) x.2.1 x.2.1.2)
    (det_twist w (x.1 ^ (-2 : ℤ)) x.2.2 x.2.2.2)).trans ?_
  rw [← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast,
    ← zpow_natCast, ← zpow_mul, ← zpow_mul, ← zpow_add]
  simp

end Top

/-! ## The Hermitian forms -/

section Hermitian

variable {R V W} [StarRing R] (v : Module.Basis (Fin 2) R V) (w : Module.Basis (Fin 3) R W)

/-- The Hermitian form for which `b` is orthonormal: `Σ x_i* y_i`. -/
noncomputable def herm {M κ : Type*} [AddCommGroup M] [Module R M] [Fintype κ]
    (b : Module.Basis κ R M) (x y : M) : R := ∑ i, star (b.repr x i) * b.repr y i

theorem herm_modelEquiv (m m' : Fermion R V W × Module.Dual R (Fermion R V W)) :
    herm (wedgeBasisProd v w) (modelEquiv v w m) (modelEquiv v w m') = herm (modelBasis v w) m m' := by
  have h : ∀ m i, (wedgeBasisProd v w).repr (modelEquiv v w m) (code i) =
      (((sign i : ℤˣ) : ℤ) : R) * (modelBasis v w).repr m i := by
    intro m i
    have : (Finsupp.lapply (code i)) ∘ₗ (wedgeBasisProd v w).repr.toLinearMap ∘ₗ
        (modelEquiv v w).toLinearMap =
        (((sign i : ℤˣ) : ℤ) : R) • (Finsupp.lapply i) ∘ₗ (modelBasis v w).repr.toLinearMap := by
      refine (modelBasis v w).ext fun k => ?_
      show (wedgeBasisProd v w).repr (modelEquiv v w (modelBasis v w k)) (code i) =
        (((sign i : ℤˣ) : ℤ) : R) * (modelBasis v w).repr (modelBasis v w k) i
      rw [modelEquiv_basis, Units.smul_def, map_zsmul, Finsupp.smul_apply, Module.Basis.repr_self,
        Module.Basis.repr_self, zsmul_eq_mul]
      by_cases hk : k = i
      · subst hk; rw [Finsupp.single_eq_same, Finsupp.single_eq_same]
      · rw [Finsupp.single_eq_of_ne fun h => hk (code_bijective.1 h).symm,
          Finsupp.single_eq_of_ne (Ne.symm hk), mul_zero, mul_zero]
    exact LinearMap.congr_fun this m
  rw [herm, ← (Equiv.ofBijective code code_bijective).sum_comp]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Equiv.ofBijective_apply, h, h, star_mul', star_intCast, mul_mul_mul_comm, ← Int.cast_mul,
    ← Units.val_mul, Int.units_mul_self, Units.val_one, Int.cast_one, one_mul]

theorem herm_phi (x : Gauge R V W) (h1 : star (x.1 : R) * x.1 = 1)
    (h2 : ∀ a b, herm v (repV R V W x a) (repV R V W x b) = herm v a b)
    (h3 : ∀ a b, herm w (repW R V W x a) (repW R V W x b) = herm w a b) (a b : V × W) :
    herm (v.prod w) (phi R V W x a) (phi R V W x b) = herm (v.prod w) a b := by
  have hp : ∀ a b : V × W, herm (v.prod w) a b = herm v a.1 b.1 + herm w a.2 b.2 := fun a b => by
    simp [herm, Fintype.sum_sum_type]
  have hu : star x.1 * x.1 = 1 := Units.ext (by rw [Units.val_mul, Units.coe_star, h1]; rfl)
  have hk : ∀ k : ℤ, star ((x.1 ^ k : Rˣ) : R) * ((x.1 ^ k : Rˣ) : R) = 1 := fun k => by
    rw [← Units.coe_star, star_zpow, ← Units.val_mul, ← mul_zpow, hu, one_zpow, Units.val_one]
  have hV : ∀ (k : ℤ) (p q : V), herm v (((x.1 ^ k : Rˣ) : R) • p) (((x.1 ^ k : Rˣ) : R) • q) =
      herm v p q := fun k p q => Finset.sum_congr rfl fun i _ => by
    rw [map_smul, map_smul, Finsupp.smul_apply, Finsupp.smul_apply, smul_eq_mul, smul_eq_mul,
      star_mul', mul_mul_mul_comm, hk, one_mul]
  have hW : ∀ (k : ℤ) (p q : W), herm w (((x.1 ^ k : Rˣ) : R) • p) (((x.1 ^ k : Rˣ) : R) • q) =
      herm w p q := fun k p q => Finset.sum_congr rfl fun i _ => by
    rw [map_smul, map_smul, Finsupp.smul_apply, Finsupp.smul_apply, smul_eq_mul, smul_eq_mul,
      star_mul', mul_mul_mul_comm, hk, one_mul]
  rw [hp, hp]
  exact congrArg₂ (· + ·) ((hV 3 _ _).trans (h2 _ _)) ((hW (-2) _ _).trans (h3 _ _))

/-- **Baez–Huerta, Theorem 1.** There is a linear isomorphism `F ⊕ F* → Λ (V ⊕ W)` that preserves the Hermitian
forms and commutes with the action of `(α, g, h)`, which on the right is `Λ(φ(α, g, h))`. The map `φ` goes to
the special unitary group.

Cited result: arxiv-0904.1556v2#theorem:1 -/
theorem exterior_five :
    ∃ f : (Fermion R V W × Module.Dual R (Fermion R V W)) ≃ₗ[R] ExteriorAlgebra R (V × W),
      (∀ x m, ext R V W x (f m) = f (model R V W x m)) ∧
      (∀ m m', herm (wedgeBasisProd v w) (f m) (f m') = herm (modelBasis v w) m m') ∧
      ∀ x : Gauge R V W, LinearMap.det (phi R V W x) = 1 ∧
        (star (x.1 : R) * x.1 = 1 →
          (∀ a b, herm v (repV R V W x a) (repV R V W x b) = herm v a b) →
          (∀ a b, herm w (repW R V W x a) (repW R V W x b) = herm w a b) →
          ∀ a b, herm (v.prod w) (phi R V W x a) (phi R V W x b) = herm (v.prod w) a b) :=
  ⟨modelEquiv v w, modelEquiv_comm v w, herm_modelEquiv v w,
    fun x => ⟨det_phi v w x, herm_phi v w x⟩⟩

end Hermitian

end QOU.BraidKnot.SU5Representation
