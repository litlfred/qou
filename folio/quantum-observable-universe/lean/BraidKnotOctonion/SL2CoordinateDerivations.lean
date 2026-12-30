import MathlibExt.SL2BinaryForms
import MathlibExt.TangentDerivations
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# The coordinate Hopf algebra of `SL₂` and its left-invariant derivations

`O R = R[a, b, c, d]/(ad − bc − 1)` over a commutative ring `R`, with its Hopf algebra structure. Over `ℂ` this is the
coordinate algebra of `SU(2)`.

* `lift`, `hom_ext`: an algebra map out of `O R` is a quadruple with `xw − yz = 1`.
* `along P v`: the derivation along an algebra map `P : O R → C` attached to `v = (x, y, z) ∈ C³`, that is to the
  trace-zero array with rows `(x, y)`, `(z, −x)`: it sends the generic array `g` to `P(g) v`.
* `L v`: the left-invariant derivation of `O R` in the direction `v ∈ R³`. `exists_eq_L`: every left-invariant
  derivation is `L v` for one `v`, and `L_bracket`: the bracket is the commutator `br`.
* `conj g`: the automorphism `f ↦ f(g⁻¹ x g)`, and `L_conj`: it turns `L v` into `L (Ad g v)`.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace QOU.BraidKnot.SL2Coordinate

open MathlibExt.TangentDerivations

variable (R : Type*) [CommRing R]

/-- The relation `ad − bc = 1`. -/
noncomputable def rel : MvPolynomial (Fin 4) R :=
  MvPolynomial.X 0 * MvPolynomial.X 3 - MvPolynomial.X 1 * MvPolynomial.X 2 - 1

/-- **The coordinate algebra of `SL₂`.** -/
abbrev O := MvPolynomial (Fin 4) R ⧸ Ideal.span {rel R}

variable {R}

/-- Mathlib 4.35 no longer finds the distributivity classes of `O R ⊗[R] O R` through the quotient; restate them. -/
instance : RightDistribClass (O R ⊗[R] O R) := Distrib.rightDistribClass (O R ⊗[R] O R)

instance : LeftDistribClass (O R ⊗[R] O R) := Distrib.leftDistribClass (O R ⊗[R] O R)

theorem smul_O (c : R) (y : O R) : c • y = algebraMap R (O R) c * y := Algebra.smul_def c y

/-- The four generators. -/
noncomputable def x (i : Fin 4) : O R := Ideal.Quotient.mk _ (MvPolynomial.X i)

theorem det : (x 0 : O R) * x 3 - x 1 * x 2 = 1 := by
  have h : Ideal.Quotient.mk (Ideal.span {rel R}) (rel R) = 0 :=
    Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span rfl)
  rw [rel, map_sub, map_sub, map_mul, map_mul, map_one, sub_eq_zero] at h
  exact h

variable {C : Type*} [CommRing C] [Algebra R C]

/-- The algebra map given by four elements with `v₀ v₃ − v₁ v₂ = 1`. -/
noncomputable def lift (v : Fin 4 → C) (h : v 0 * v 3 - v 1 * v 2 = 1) : O R →ₐ[R] C :=
  Ideal.Quotient.liftₐ _ (MvPolynomial.aeval v) fun a ha => by
    have : Ideal.span {rel R} ≤ RingHom.ker (MvPolynomial.aeval (R := R) v) := by
      rw [Ideal.span_le, Set.singleton_subset_iff]
      simp [RingHom.mem_ker, rel, h]
    exact this ha

@[simp] theorem lift_x (v : Fin 4 → C) (h : v 0 * v 3 - v 1 * v 2 = 1) (i : Fin 4) : lift (R := R) v h (x i) = v i :=
  (Ideal.Quotient.liftₐ_apply _ _ _ _).trans (MvPolynomial.aeval_X v i)

theorem hom_ext {B : Type*} [Semiring B] [Algebra R B] {f g : O R →ₐ[R] B} (h : ∀ i, f (x i) = g (x i)) : f = g :=
  Ideal.Quotient.algHom_ext _ (MvPolynomial.algHom_ext h)

theorem map_det (P : O R →ₐ[R] C) : P (x 0) * P (x 3) - P (x 1) * P (x 2) = 1 := by
  rw [← map_mul, ← map_mul, ← map_sub, det, map_one]

/-- Two derivations along `P` that agree on the generators agree. -/
theorem along_ext (P : O R →ₐ[R] C) (E F : O R →ₗ[R] C) (hE : ∀ x y, E (x * y) = P x * E y + P y * E x)
    (hF : ∀ x y, F (x * y) = P x * F y + P y * F x) (h : ∀ i, E (x i) = F (x i)) : E = F := by
  let Q : (F : O R →ₗ[R] C) → (∀ x y, F (x * y) = P x * F y + P y * F x) → (O R →ₐ[R] DualNumber C) :=
    fun F hF => AlgHom.ofLinearMap
      { toFun := fun x => TrivSqZeroExt.inl (P x) + TrivSqZeroExt.inr (F x)
        map_add' := fun x y => by ext <;> simp
        map_smul' := fun r x => by ext <;> simp }
      (by
        have h1 : F 1 = 0 := by simpa using hF 1 1
        ext <;> simp [h1])
      (fun x y => by ext <;> simp [hF, mul_comm])
  have hsnd : ∀ F hF x, (Q F hF x).snd = F x := fun F hF x => by simp [Q]
  have h : Q E hE = Q F hF := hom_ext fun i => by simp [Q, h]
  exact LinearMap.ext fun x => by rw [← hsnd E hE, h, hsnd F hF]

/-- The product of the array `(p₀, p₁; p₂, p₃)` with the trace-zero array `(v₀, v₁; v₂, −v₀)`. -/
def act (p : Fin 4 → C) (v : Fin 3 → C) : Fin 4 → C :=
  ![p 0 * v 0 + p 1 * v 2, p 0 * v 1 - p 1 * v 0, p 2 * v 0 + p 3 * v 2, p 2 * v 1 - p 3 * v 0]

/-- The infinitesimal point `P (1 + ε v)`. -/
noncomputable def flow (P : O R →ₐ[R] C) (v : Fin 3 → C) : O R →ₐ[R] DualNumber C :=
  lift (fun i => TrivSqZeroExt.inl (P (x i)) + TrivSqZeroExt.inr (act (fun i => P (x i)) v i)) (by
    have h := map_det P
    ext
    · simpa using h
    · simp [act]; ring)

theorem flow_fst (P : O R →ₐ[R] C) (v : Fin 3 → C) (y : O R) : (flow P v y).fst = P y := by
  have h : (TrivSqZeroExt.fstHom R _ _).comp (flow P v) = P := hom_ext fun i => by simp [flow]
  exact DFunLike.congr_fun h y

/-- **The derivation along `P` in the direction `v`.** -/
noncomputable def along (P : O R →ₐ[R] C) (v : Fin 3 → C) : O R →ₗ[R] C where
  toFun y := (flow P v y).snd
  map_add' y z := by simp
  map_smul' r y := by simp

theorem along_mul (P : O R →ₐ[R] C) (v : Fin 3 → C) (y z : O R) :
    along P v (y * z) = P y * along P v z + P z * along P v y := by
  simp [along, flow_fst, mul_comm]

@[simp] theorem along_x (P : O R →ₐ[R] C) (v : Fin 3 → C) (i : Fin 4) :
    along P v (x i) = act (fun i => P (x i)) v i := by simp [along, flow]

/-! ### The Hopf algebra -/

/-- The entries of the product of two generic arrays. -/
noncomputable def comulV : Fin 4 → O R ⊗[R] O R :=
  ![x 0 ⊗ₜ x 0 + x 1 ⊗ₜ x 2, x 0 ⊗ₜ x 1 + x 1 ⊗ₜ x 3, x 2 ⊗ₜ x 0 + x 3 ⊗ₜ x 2, x 2 ⊗ₜ x 1 + x 3 ⊗ₜ x 3]

theorem comulV_det : comulV (R := R) 0 * comulV 3 - comulV 1 * comulV 2 = 1 := by
  have h : ((x 0 : O R) * x 3 - x 1 * x 2) ⊗ₜ[R] ((x 0 : O R) * x 3 - x 1 * x 2) = 1 := by
    rw [det]; rfl
  refine Eq.trans ?_ h
  simp only [comulV, Matrix.cons_val, add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, sub_tmul, tmul_sub]
  simp only [mul_comm (x 3 : O R), mul_comm (x 2 : O R) (x 1), mul_comm (x 1 : O R) (x 0)]
  abel

/-- The comultiplication: the product of two generic arrays. -/
noncomputable def comulO : O R →ₐ[R] O R ⊗[R] O R :=
  lift (R := R) (C := O R ⊗[R] O R) (comulV (R := R)) (comulV_det (R := R))

/-- The counit: the identity array. -/
noncomputable def counitO : O R →ₐ[R] R := lift ![1, 0, 0, 1] (by simp)

/-- The antipode: the inverse array. -/
noncomputable def antipodeO : O R →ₐ[R] O R := lift ![x 3, -x 1, -x 2, x 0] (by
  simp only [Matrix.cons_val]; linear_combination det (R := R))

noncomputable instance : Bialgebra R (O R) :=
  Bialgebra.ofAlgHom comulO counitO
    (hom_ext fun i => by fin_cases i <;> simp [comulO, comulV, add_tmul, tmul_add] <;> abel)
    (hom_ext fun i => by fin_cases i <;> simp [comulO, comulV, counitO])
    (hom_ext fun i => by fin_cases i <;> simp [comulO, comulV, counitO])

theorem comul_x (i : Fin 4) : comul (R := R) (x i : O R) =
    comulV i :=
  lift_x (C := O R ⊗[R] O R) comulV comulV_det i

theorem counit_x (i : Fin 4) : counit (R := R) (x i : O R) = ![1, 0, 0, 1] i :=
  lift_x _ (by simp) i

noncomputable instance : HopfAlgebra R (O R) :=
  HopfAlgebra.ofAlgHom antipodeO
    (hom_ext fun i => by
      have h := det (R := R)
      change Algebra.TensorProduct.lift antipodeO (.id R _) (fun a b => Commute.all (antipodeO (R := R) a) b) (comul (R := R) (x i)) =
        algebraMap R _ (counit (R := R) (x i : O R))
      rw [comul_x, counit_x]
      fin_cases i <;> simp [antipodeO, comulV] <;> first | linear_combination h | ring)
    (hom_ext fun i => by
      have h := det (R := R)
      change Algebra.TensorProduct.lift (.id R _) antipodeO (fun _ _ => .all _ _) (comul (R := R) (x i)) =
        algebraMap R _ (counit (R := R) (x i : O R))
      rw [comul_x, counit_x]
      fin_cases i <;> simp [antipodeO, comulV] <;> first | linear_combination h | ring)

/-! ### Left-invariant derivations -/

/-- **The left-invariant derivation in the direction `v`.** -/
noncomputable def L (v : Fin 3 → R) : Derivation R (O R) (O R) :=
  Derivation.mk' (along (AlgHom.id R _) fun i => algebraMap R _ (v i)) (along_mul _ _)

theorem L_x (v : Fin 3 → R) (i : Fin 4) : L v (x i) = act x (fun i => algebraMap R (O R) (v i)) i := along_x _ _ i

theorem der_ext {E F : Derivation R (O R) (O R)} (h : ∀ i, E (x i) = F (x i)) : E = F :=
  Derivation.ext fun y => LinearMap.congr_fun (along_ext (AlgHom.id R _) E.toLinearMap F.toLinearMap E.leibniz F.leibniz h) y

/-- The commutator of two trace-zero arrays. -/
def br (v w : Fin 3 → C) : Fin 3 → C :=
  ![v 1 * w 2 - v 2 * w 1, 2 * (v 0 * w 1 - v 1 * w 0), 2 * (v 2 * w 0 - v 0 * w 2)]

theorem L_bracket (v w : Fin 3 → R) : ⁅L v, L w⁆ = L (br v w) := der_ext fun i => by
  rw [Derivation.commutator_apply, L_x, L_x, L_x]
  fin_cases i <;> simp [act, br, L_x, map_ofNat] <;> ring

theorem L_add_smul (c : R) (v w : Fin 3 → R) : L (c • v + w) = c • L v + L w := der_ext fun i => by
  rw [Derivation.add_apply, Derivation.smul_apply, L_x, L_x, L_x]
  fin_cases i <;> simp [act, smul_O] <;> ring

theorem counit_L (v : Fin 3 → R) : counit (R := R) (L v (x 0)) = v 0 ∧ counit (R := R) (L v (x 1)) = v 1 ∧
    counit (R := R) (L v (x 2)) = v 2 := by
  have e : ∀ r : R, counit (R := R) (algebraMap R (O R) r) = r := fun r => Bialgebra.counit_algebraMap r
  refine ⟨?_, ?_, ?_⟩ <;> simp [L_x, act, counit_x, e]

theorem L_injective : Function.Injective (L (R := R)) := fun v w h => by
  obtain ⟨h0, h1, h2⟩ := counit_L v
  obtain ⟨k0, k1, k2⟩ := counit_L w
  rw [h] at h0 h1 h2
  funext i; fin_cases i
  · exact h0.symm.trans k0
  · exact h1.symm.trans k1
  · exact h2.symm.trans k2

theorem L_leftInvariant (v : Fin 3 → R) : LeftInvariant (R := R) (L v).toLinearMap := by
  refine along_ext (C := O R ⊗[R] O R) (Bialgebra.comulAlgHom R (O R)) _ _ (fun y z => ?_) (fun y z => ?_) (fun i => ?_)
  · change comul (R := R) (L v (y * z)) = comul (R := R) y * comul (R := R) (L v z) + comul (R := R) z * comul (R := R) (L v y)
    rw [Derivation.leibniz, map_add, smul_eq_mul, smul_eq_mul, Bialgebra.comul_mul, Bialgebra.comul_mul]
  · change (L v).toLinearMap.lTensor _ (comul (R := R) (y * z)) = _
    rw [Bialgebra.comul_mul, lTensor_mul]; rfl
  · have e : ∀ i, (L v).toLinearMap (x i) = act x (fun i => algebraMap R (O R) (v i)) i := L_x v
    have k : ∀ (r : R) (y : O R), comul (R := R) (y * algebraMap R (O R) r) = r • comul (R := R) y := fun r y => by
      rw [mul_comm, ← Algebra.smul_def, map_smul]
    have k' : ∀ (r : R) (y z : O R), z ⊗ₜ[R] (y * algebraMap R (O R) r) = r • (z ⊗ₜ[R] y) := fun r y z => by
      rw [mul_comm, ← Algebra.smul_def, tmul_smul]
    simp only [LinearMap.comp_apply]
    rw [e, comul_x]
    fin_cases i <;>
      simp only [act, comulV, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, map_add, map_sub, k, comul_x,
        LinearMap.lTensor_tmul, e, tmul_add, tmul_sub, k', smul_add] <;> abel

/-- **Every left-invariant derivation of `O R` is `L v`.** -/
theorem exists_eq_L (E : Derivation R (O R) (O R)) (h : LeftInvariant (R := R) E.toLinearMap) : ∃ v, E = L v := by
  let φ : O R →ₗ[R] R := counit (R := R) ∘ₗ E.toLinearMap
  have hE : ∀ y, E y = TensorProduct.rid R _ (φ.lTensor _ (comul (R := R) y)) := h.eq
  have h3 : φ (x 3) = -φ (x 0) := by
    have h1 := congrArg (fun y => counit (R := R) (E y)) (det (R := R))
    simp only [map_sub, Derivation.leibniz, Derivation.map_one_eq_zero, map_add, smul_eq_mul, Bialgebra.counit_mul,
      counit_x, map_zero] at h1
    simp at h1
    exact eq_neg_of_add_eq_zero_left h1
  refine ⟨![φ (x 0), φ (x 1), φ (x 2)], der_ext fun i => ?_⟩
  rw [hE, comul_x, L_x]
  fin_cases i <;> simp [act, comulV, h3, smul_O, mul_comm, sub_eq_add_neg]

/-! ### Conjugation -/

/-- `g v g⁻¹` for a trace-zero array `v`. -/
def Ad (g : SL2 R) (v : Fin 3 → R) : Fin 3 → R :=
  ![(g.a * g.d + g.b * g.c) * v 0 - g.a * g.c * v 1 + g.b * g.d * v 2,
    -(2 * g.a * g.b) * v 0 + g.a ^ 2 * v 1 - g.b ^ 2 * v 2,
    2 * g.c * g.d * v 0 - g.c ^ 2 * v 1 + g.d ^ 2 * v 2]

/-- The entries of `g⁻¹ x g`. -/
noncomputable def conjV (g : SL2 R) : Fin 4 → O R :=
  let s := algebraMap R (O R)
  ![s g.d * (x 0 * s g.a + x 1 * s g.c) - s g.b * (x 2 * s g.a + x 3 * s g.c),
    s g.d * (x 0 * s g.b + x 1 * s g.d) - s g.b * (x 2 * s g.b + x 3 * s g.d),
    s g.a * (x 2 * s g.a + x 3 * s g.c) - s g.c * (x 0 * s g.a + x 1 * s g.c),
    s g.a * (x 2 * s g.b + x 3 * s g.d) - s g.c * (x 0 * s g.b + x 1 * s g.d)]

theorem det_g (g : SL2 R) : algebraMap R (O R) g.a * algebraMap R (O R) g.d -
    algebraMap R (O R) g.b * algebraMap R (O R) g.c = 1 := by
  rw [← map_mul, ← map_mul, ← map_sub, g.det, map_one]

/-- `f ↦ f(g⁻¹ x g)`, as an algebra map. -/
noncomputable def conjHom (g : SL2 R) : O R →ₐ[R] O R := lift (conjV g) (by
  have h := det (R := R)
  have k := det_g g
  simp only [conjV, Matrix.cons_val]
  linear_combination (algebraMap R (O R) g.a * algebraMap R (O R) g.d -
    algebraMap R (O R) g.b * algebraMap R (O R) g.c) ^ 2 * h +
    (algebraMap R (O R) g.a * algebraMap R (O R) g.d - algebraMap R (O R) g.b * algebraMap R (O R) g.c + 1) * k)

theorem conjHom_x (g : SL2 R) (i : Fin 4) : conjHom g (x i) = conjV g i := lift_x _ _ i

theorem conjHom_inv (g : SL2 R) : (conjHom g).comp (conjHom g⁻¹) = AlgHom.id R _ := hom_ext fun i => by
  have k := det_g g
  rw [AlgHom.comp_apply, conjHom_x]
  fin_cases i <;> simp [conjV, conjHom_x]
  · linear_combination x 0 * (algebraMap R (O R) g.a * algebraMap R (O R) g.d - algebraMap R (O R) g.b * algebraMap R (O R) g.c + 1) * k
  · linear_combination x 1 * (algebraMap R (O R) g.a * algebraMap R (O R) g.d - algebraMap R (O R) g.b * algebraMap R (O R) g.c + 1) * k
  · linear_combination x 2 * (algebraMap R (O R) g.a * algebraMap R (O R) g.d - algebraMap R (O R) g.b * algebraMap R (O R) g.c + 1) * k
  · linear_combination x 3 * (algebraMap R (O R) g.a * algebraMap R (O R) g.d - algebraMap R (O R) g.b * algebraMap R (O R) g.c + 1) * k

/-- **Conjugation by `g`** on `O R`. -/
noncomputable def conj (g : SL2 R) : O R ≃ₐ[R] O R :=
  AlgEquiv.ofAlgHom (conjHom g) (conjHom g⁻¹) (conjHom_inv g) (by
    have h := conjHom_inv g⁻¹
    rwa [show (g⁻¹)⁻¹ = g from SL2.ext rfl (neg_neg _) (neg_neg _) rfl] at h)

/-- **Conjugation turns `L v` into `L (Ad g v)`.** -/
theorem L_conj (g : SL2 R) (v : Fin 3 → R) (y : O R) : L (Ad g v) (conj g y) = conj g (L v y) := by
  have k := det_g g
  refine LinearMap.congr_fun (along_ext (conjHom g) ((L (Ad g v)).toLinearMap ∘ₗ (conjHom g).toLinearMap)
    ((conjHom g).toLinearMap ∘ₗ (L v).toLinearMap) (fun y z => ?_) (fun y z => ?_) (fun i => ?_)) y
  · change L (Ad g v) (conjHom g (y * z)) = _
    rw [map_mul, Derivation.leibniz]; rfl
  · change conjHom g (L v (y * z)) = _
    rw [Derivation.leibniz, map_add, smul_eq_mul, smul_eq_mul, map_mul, map_mul]; rfl
  · change L (Ad g v) (conjHom g (x i)) = conjHom g (L v (x i))
    have e : ∀ r : R, L (Ad g v) (algebraMap R (O R) r) = 0 := fun r => Derivation.map_algebraMap _ r
    let t := algebraMap R (O R)
    have h0 : t (Ad g v 0) = (t g.a * t g.d + t g.b * t g.c) * t (v 0) - t g.a * t g.c * t (v 1) + t g.b * t g.d * t (v 2) := by
      simp [Ad]
    have h1 : t (Ad g v 1) = -(2 * t g.a * t g.b) * t (v 0) + t g.a ^ 2 * t (v 1) - t g.b ^ 2 * t (v 2) := by
      simp [Ad, map_ofNat]; ring
    have h2 : t (Ad g v 2) = 2 * t g.c * t g.d * t (v 0) - t g.c ^ 2 * t (v 1) + t g.d ^ 2 * t (v 2) := by
      simp [Ad, map_ofNat]
    simp only [t] at h0 h1 h2
    have key : L (Ad g v) (conjV g i) = act (conjV g) (fun j => algebraMap R (O R) (v j)) i := by
      fin_cases i <;> simp only [conjV, act, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, map_add, map_sub,
        Derivation.leibniz, e, L_x, smul_eq_mul, h0, h1, h2]
      · linear_combination (norm := skip) (conjV g 0 * algebraMap R (O R) (v 0) + conjV g 1 * algebraMap R (O R) (v 2)) * k
        simp only [conjV, Matrix.cons_val]; ring
      · linear_combination (norm := skip) (conjV g 0 * algebraMap R (O R) (v 1) - conjV g 1 * algebraMap R (O R) (v 0)) * k
        simp only [conjV, Matrix.cons_val]; ring
      · linear_combination (norm := skip) (conjV g 2 * algebraMap R (O R) (v 0) + conjV g 3 * algebraMap R (O R) (v 2)) * k
        simp only [conjV, Matrix.cons_val]; ring
      · linear_combination (norm := skip) (conjV g 2 * algebraMap R (O R) (v 1) - conjV g 3 * algebraMap R (O R) (v 0)) * k
        simp only [conjV, Matrix.cons_val]; ring
    rw [conjHom_x, L_x, key]
    fin_cases i <;> simp [act, conjHom_x]

end QOU.BraidKnot.SL2Coordinate
