import BraidKnotOctonion.SL2ContactForm
import MathlibExt.KaehlerSemilinear

/-!
# The Maurer–Cartan form of `SL₂` as a flat connection

`O R` is the coordinate algebra of `SL₂` over a commutative ring `R`, `g = (x₀, x₁; x₂, x₃)`, and `θ = g⁻¹ dg` has the entries `th 0`,
`th 1`; `th 2`, `th 3`.

* `form_items`: the entries; `θ` is left invariant and traceless, and `d(g⁻¹) = -θ g⁻¹`.
* `star_items`: for an involution of `R`, the involution `g* = g⁻¹` of `O R` and the one induced on the differentials. `θ` is
skew-Hermitian.
* `flat_items`: `dθ + θ ∧ θ = 0`.
* `transport_items`: along any path the parallel sections of `d + θ` are the `s` with `g s` constant: `g⁻¹` is a global flat frame. The
  transport from `x` to `y` is `y⁻¹ x` for every path, so a loop has trivial transport.
-/

set_option autoImplicit false

open scoped KaehlerDifferential TensorProduct

namespace QOU.BraidKnot.SL2Flat

open SL2Coordinate MathlibExt.GradedDifferentialForms MathlibExt.AlgebraicDeRham MathlibExt.KaehlerSemilinear

variable {R : Type*} [CommRing R]

variable (R) in
/-- The universal derivation. -/
noncomputable abbrev dK : Derivation R (O R) (Ω[O R⁄R]) := KaehlerDifferential.D R (O R)

/-- The entries of `g⁻¹ dg`. -/
noncomputable def th : Fin 4 → Ω[O R⁄R] :=
  ![(x 3 : O R) • dK R (x 0) + (-x 1 : O R) • dK R (x 2), (x 3 : O R) • dK R (x 1) + (-x 1 : O R) • dK R (x 3), (-x 2 :
      O R) • dK R (x 0) + (x 0 : O R) • dK R (x 2),
    (-x 2 : O R) • dK R (x 1) + (x 0 : O R) • dK R (x 3)]

theorem d_det : (x 0 : O R) • dK R (x 3) + (x 3 : O R) • dK R (x 0) - ((x 1 : O R) • dK R (x 2) + (x 2 : O R) • dK R (x 1)) = 0 := by
  have h := congrArg (dK R) (det (R := R))
  rwa [map_sub, Derivation.leibniz, Derivation.leibniz, Derivation.map_one_eq_zero] at h

theorem th_eq : (th 0 : Ω[O R⁄R]) = w 0 ∧ (th 1 : Ω[O R⁄R]) = w 1 ∧ (th 2 : Ω[O R⁄R]) = w 2 ∧ (th 3 : Ω[O R⁄R]) = -w 0 := by
  have h := d_det (R := R)
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [th, w, Matrix.cons_val]
  · module
  · module
  · module
  · linear_combination (norm := module) h

/-- `d(g⁻¹) = -g⁻¹ dg g⁻¹`, from the differential of `det g = 1`. -/
theorem inv_lin {A M : Type*} [CommRing A] [AddCommGroup M] [Module A M] {a b c d : A} {p q r s : M} (g : a * d - b * c = 1)
    (h : a • s + d • p - (b • r + c • q) = 0) :
    s = -(d • (d • p + (-b) • r) + (-c) • (d • q + (-b) • s)) ∧ -q = -((-b) • (d • p + (-b) • r) + a • (d • q + (-b) • s)) ∧
      -r = -(d • ((-c) • p + a • r) + (-c) • ((-c) • q + a • s)) ∧ p = -((-b) • ((-c) • p + a • r) + a • ((-c) • q + a • s)) := by
  have k : ∀ z : M, z = (a * d - b * c) • z := fun z => by rw [g, one_smul]
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (norm := module) k s + d • h
  · linear_combination (norm := module) -k q - b • h
  · linear_combination (norm := module) -k r - c • h
  · linear_combination (norm := module) k p + a • h

/-- Left invariance of a differential. -/
def LI (z : Ω[O R⁄R]) : Prop := Algebra.TensorProduct.map (TangentAlgebra.retr R) (AlgHom.id R _)
  (Coalgebra.comul (R := R) (SymmetricAlgebra.ι (O R) (Ω[O R⁄R]) z : TangentAlgebra R (O R))) = 1 ⊗ₜ SymmetricAlgebra.ι (O R) (Ω[O R⁄R]) z

theorem LI_w (j : Fin 3) : LI (w j : Ω[O R⁄R]) := by
  unfold LI
  rw [ι_w]; exact om_invariant j

theorem LI_neg {z : Ω[O R⁄R]} (h : LI z) : LI (-z) := by
  unfold LI at h ⊢
  rw [map_neg, map_neg, map_neg, h, TensorProduct.tmul_neg]

/-- **The Maurer–Cartan form.** -/
theorem form_items (R : Type*) [CommRing R] :
    ((th 0 : Ω[O R⁄R]) = (x 3 : O R) • dK R (x 0) + (-x 1 : O R) • dK R (x 2) ∧
      (th 1 : Ω[O R⁄R]) = (x 3 : O R) • dK R (x 1) + (-x 1 : O R) • dK R (x 3) ∧
      (th 2 : Ω[O R⁄R]) = (-x 2 : O R) • dK R (x 0) + (x 0 : O R) • dK R (x 2) ∧
      (th 3 : Ω[O R⁄R]) = (-x 2 : O R) • dK R (x 1) + (x 0 : O R) • dK R (x 3)) ∧
    (th 0 : Ω[O R⁄R]) + th 3 = 0 ∧
    (∀ i : Fin 4, Algebra.TensorProduct.map (TangentAlgebra.retr R) (AlgHom.id R _)
      (Coalgebra.comul (R := R) (SymmetricAlgebra.ι (O R) (Ω[O R⁄R]) (th i) : TangentAlgebra R (O R))) =
        1 ⊗ₜ SymmetricAlgebra.ι (O R) (Ω[O R⁄R]) (th i)) ∧
    (dK R (x 3) = -((x 3 : O R) • th 0 + (-x 2 : O R) • th 1) ∧ dK R (-x 1 : O R) = -((-x 1 : O R) • th 0 + (x 0 : O R) • th 1) ∧
      dK R (-x 2 : O R) = -((x 3 : O R) • th 2 + (-x 2 : O R) • th 3) ∧ dK R (x 0) = -((-x 1 : O R) • th 2 + (x 0 : O R) • th 3)) := by
  obtain ⟨t0, t1, t2, t3⟩ := th_eq (R := R)
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, by rw [t0, t3, add_neg_cancel], fun i => ?_, ?_⟩
  · change LI (th i)
    fin_cases i
    · exact t0.symm ▸ LI_w 0
    · exact t1.symm ▸ LI_w 1
    · exact t2.symm ▸ LI_w 2
    · exact t3.symm ▸ LI_neg (LI_w 0)
  · obtain ⟨a, b, c, d⟩ := inv_lin (det (R := R)) (d_det (R := R))
    exact ⟨a, (map_neg _ _).trans b, (map_neg _ _).trans c, d⟩

/-- **The Maurer–Cartan equation.** -/
theorem flat_items (R : Type*) [CommRing R] :
    let T : Fin 4 → Forms R (O R) := fun i => ExteriorAlgebra.ι (O R) (th i)
    dd (T 0) + (T 0 * T 0 + T 1 * T 2) = 0 ∧ dd (T 1) + (T 0 * T 1 + T 1 * T 3) = 0 ∧ dd (T 2) + (T 2 * T 0 + T 3 * T 2) = 0 ∧
      dd (T 3) + (T 2 * T 1 + T 3 * T 3) = 0 := by
  obtain ⟨t0, t1, t2, t3⟩ := th_eq (R := R)
  obtain ⟨s0, s1, s2⟩ := structure_equations (R := R)
  intro T
  have e0 : T 0 = W R 0 := congrArg (ExteriorAlgebra.ι (O R)) t0
  have e1 : T 1 = W R 1 := congrArg (ExteriorAlgebra.ι (O R)) t1
  have e2 : T 2 = W R 2 := congrArg (ExteriorAlgebra.ι (O R)) t2
  have e3 : T 3 = -W R 0 := (congrArg (ExteriorAlgebra.ι (O R)) t3).trans (map_neg _ _)
  rw [e0, e1, e2, e3, dd_neg, s0, s1, s2, neg_mul_neg, W_sq, mul_neg, neg_mul, W_swap 1 0, W_swap 2 0, W_swap 2 1, two_nsmul, two_nsmul]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> abel

/-- **The connection is skew-Hermitian on the compact form**: `g* = g⁻¹`. -/
theorem star_items (R : Type*) [CommRing R] [StarRing R] :
    ∃ σ : O R →+* O R, (∀ r, σ (algebraMap R _ r) = algebraMap R _ (star r)) ∧
      (σ (x 0) = x 3 ∧ σ (x 1) = -x 2 ∧ σ (x 2) = -x 1 ∧ σ (x 3) = x 0) ∧ (∀ a, σ (σ a) = a) ∧
      ∃ S : Ω[O R⁄R] →+ Ω[O R⁄R], (∀ a b, S (a • dK R b) = σ a • dK R (σ b)) ∧ (∀ z, S (S z) = z) ∧
        S (th 0) = -th 0 ∧ S (th 1) = -th 2 ∧ S (th 2) = -th 1 ∧ S (th 3) = -th 3 := by
  let σ' : MvPolynomial (Fin 4) R →+* O R := MvPolynomial.eval₂Hom ((algebraMap R (O R)).comp (starRingEnd R)) ![x 3, -x 2, -x 1, x 0]
  have hσ : ∀ a ∈ Ideal.span {rel R}, σ' a = 0 := fun a ha => by
    obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton'.1 ha
    have k : σ' (rel R) = 0 := by
      have h := det (R := R)
      simp only [rel, map_sub, map_mul, map_one, σ', MvPolynomial.eval₂Hom_X', Matrix.cons_val]
      linear_combination h
    rw [map_mul, k, mul_zero]
  let σ : O R →+* O R := Ideal.Quotient.lift _ σ' hσ
  have c : ∀ r, σ (algebraMap R _ r) = algebraMap R _ (star r) := fun r => MvPolynomial.eval₂Hom_C _ _ r
  have y : ∀ i, σ (x i) = ![x 3, -x 2, -x 1, x 0] i := fun i => MvPolynomial.eval₂Hom_X' _ _ i
  have y0 : σ (x 0) = x 3 := y 0
  have y1 : σ (x 1) = -x 2 := y 1
  have y2 : σ (x 2) = -x 1 := y 2
  have y3 : σ (x 3) = x 0 := y 3
  have inv : ∀ a, σ (σ a) = a := by
    have cc : ∀ r, (σ.comp σ) (algebraMap R _ r) = algebraMap R _ r := fun r => by
      change σ (σ (algebraMap R _ r)) = _
      rw [c, c, star_star]
    let τ : O R →ₐ[R] O R := { σ.comp σ with commutes' := cc }
    have e : τ = AlgHom.id R _ := SL2Coordinate.hom_ext fun i => by
      change σ (σ (x i)) = x i
      fin_cases i
      · exact (congrArg σ y0).trans y3
      · exact (congrArg σ y1).trans (by rw [map_neg, y2, neg_neg]; rfl)
      · exact (congrArg σ y2).trans (by rw [map_neg, y1, neg_neg]; rfl)
      · exact (congrArg σ y3).trans y0
    exact fun a => DFunLike.congr_fun e a
  obtain ⟨S, hS, -⟩ := exists_semilinear σ (starRingEnd R) c
  have hSD : ∀ a b, S (a • dK R b) = σ a • dK R (σ b) := hS
  refine ⟨σ, c, ⟨y0, y1, y2, y3⟩, inv, S, hS, fun z => ?_, ?_, ?_, ?_, ?_⟩
  · have e : S.comp S = AddMonoidHom.id _ := add_ext fun a b => by
      change S (S (a • dK R b)) = a • dK R b
      rw [hSD, hSD, inv, inv]
    exact DFunLike.congr_fun e z
  all_goals simp only [th, Matrix.cons_val, map_add, hSD, y0, y1, y2, y3, map_neg, neg_neg]
  · linear_combination (norm := module) d_det (R := R)
  · module
  · module
  · linear_combination (norm := module) d_det (R := R)

/-- **Parallel transport.** `B` is an algebra with a derivation `t`, the functions on the interval with `d/dt`, and `φ` is a path. -/
theorem transport_items (R : Type*) [CommRing R] {B : Type*} [CommRing B] [Algebra R B] (t : Derivation R B B) (φ : O R →ₐ[R] B) :
    ∃ P : Ω[O R⁄R] →+ B, (∀ a b, P (a • dK R b) = φ a * t (φ b)) ∧
      -- the parallel sections
      (∀ s₀ s₁ : B, (t s₀ + (P (th 0) * s₀ + P (th 1) * s₁) = 0 ∧ t s₁ + (P (th 2) * s₀ + P (th 3) * s₁) = 0) ↔
        t (φ (x 0) * s₀ + φ (x 1) * s₁) = 0 ∧ t (φ (x 2) * s₀ + φ (x 3) * s₁) = 0) ∧
      -- `p`, `q` are the ends of the interval
      ∀ p q : B →ₐ[R] R, (∀ b, t b = 0 → p b = q b) →
        -- one parallel section for every start vector
        (∀ v₀ v₁ : R, ∃ s₀ s₁ : B, p s₀ = v₀ ∧ p s₁ = v₁ ∧
          t s₀ + (P (th 0) * s₀ + P (th 1) * s₁) = 0 ∧ t s₁ + (P (th 2) * s₀ + P (th 3) * s₁) = 0) ∧
        ∀ s₀ s₁ : B, t s₀ + (P (th 0) * s₀ + P (th 1) * s₁) = 0 → t s₁ + (P (th 2) * s₀ + P (th 3) * s₁) = 0 →
          -- the transport is `y⁻¹ x`
          (q (φ (x 0)) * q s₀ + q (φ (x 1)) * q s₁ = p (φ (x 0)) * p s₀ + p (φ (x 1)) * p s₁ ∧
            q (φ (x 2)) * q s₀ + q (φ (x 3)) * q s₁ = p (φ (x 2)) * p s₀ + p (φ (x 3)) * p s₁) ∧
          -- a loop has trivial transport
          ((∀ i, q (φ (x i)) = p (φ (x i))) → q s₀ = p s₀ ∧ q s₁ = p s₁) := by
  letI : Module (O R) B := Module.compHom B (φ : O R →+* B)
  haveI : IsScalarTower R (O R) B := ⟨fun r a b => by
    change φ (r • a) * b = r • (φ a * b)
    rw [map_smul, smul_mul_assoc]⟩
  let D' : Derivation R (O R) B := Derivation.mk' (t.toLinearMap ∘ₗ φ.toLinearMap) fun a b => by
    change t (φ (a * b)) = φ a * t (φ b) + φ b * t (φ a)
    rw [map_mul, Derivation.leibniz]; rfl
  have hP : ∀ a b, D'.liftKaehlerDifferential (a • dK R b) = φ a * t (φ b) := fun a b => by
    rw [map_smul, Derivation.liftKaehlerDifferential_comp_D]; rfl
  have dt : φ (x 0) * φ (x 3) - φ (x 1) * φ (x 2) = 1 := map_det φ
  have ddt : φ (x 0) * t (φ (x 3)) + φ (x 3) * t (φ (x 0)) - (φ (x 1) * t (φ (x 2)) + φ (x 2) * t (φ (x 1))) = 0 := by
    have h := congrArg t dt
    rwa [map_sub, Derivation.leibniz, Derivation.leibniz, Derivation.map_one_eq_zero, smul_eq_mul, smul_eq_mul, smul_eq_mul,
      smul_eq_mul] at h
  have T0 : D'.liftKaehlerDifferential (th 0) = φ (x 3) * t (φ (x 0)) - φ (x 1) * t (φ (x 2)) := by
    simp only [th, Matrix.cons_val, map_add, hP, map_neg]; ring
  have T1 : D'.liftKaehlerDifferential (th 1) = φ (x 3) * t (φ (x 1)) - φ (x 1) * t (φ (x 3)) := by
    simp only [th, Matrix.cons_val, map_add, hP, map_neg]; ring
  have T2 : D'.liftKaehlerDifferential (th 2) = φ (x 0) * t (φ (x 2)) - φ (x 2) * t (φ (x 0)) := by
    simp only [th, Matrix.cons_val, map_add, hP, map_neg]; ring
  have T3 : D'.liftKaehlerDifferential (th 3) = φ (x 0) * t (φ (x 3)) - φ (x 2) * t (φ (x 1)) := by
    simp only [th, Matrix.cons_val, map_add, hP, map_neg]; ring
  have key : ∀ s₀ s₁ : B, (t s₀ + (D'.liftKaehlerDifferential (th 0) * s₀ + D'.liftKaehlerDifferential (th 1) * s₁) = 0 ∧
      t s₁ + (D'.liftKaehlerDifferential (th 2) * s₀ + D'.liftKaehlerDifferential (th 3) * s₁) = 0) ↔
        t (φ (x 0) * s₀ + φ (x 1) * s₁) = 0 ∧ t (φ (x 2) * s₀ + φ (x 3) * s₁) = 0 := fun s₀ s₁ => by
    rw [T0, T1, T2, T3]
    simp only [map_add, Derivation.leibniz, smul_eq_mul]
    constructor
    · rintro ⟨h0, h1⟩
      constructor
      · linear_combination φ (x 0) * h0 + φ (x 1) * h1 - (t (φ (x 0)) * s₀ + t (φ (x 1)) * s₁) * dt
      · linear_combination φ (x 2) * h0 + φ (x 3) * h1 - (t (φ (x 2)) * s₀ + t (φ (x 3)) * s₁) * dt
    · rintro ⟨h0, h1⟩
      constructor
      · linear_combination φ (x 3) * h0 - φ (x 1) * h1 - t s₀ * dt
      · linear_combination φ (x 0) * h1 - φ (x 2) * h0 - t s₁ * dt
  refine ⟨D'.liftKaehlerDifferential.toAddMonoidHom, hP, key, fun p q hpq => ⟨fun v₀ v₁ => ?_, fun s₀ s₁ h0 h1 => ?_⟩⟩
  · let u₀ : R := p (φ (x 0)) * v₀ + p (φ (x 1)) * v₁
    let u₁ : R := p (φ (x 2)) * v₀ + p (φ (x 3)) * v₁
    have dp : p (φ (x 0)) * p (φ (x 3)) - p (φ (x 1)) * p (φ (x 2)) = 1 := map_det (p.comp φ)
    refine ⟨φ (x 3) * algebraMap R B u₀ - φ (x 1) * algebraMap R B u₁, φ (x 0) * algebraMap R B u₁ - φ (x 2) * algebraMap R B u₀, ?_, ?_,
      (key _ _).2 ⟨?_, ?_⟩⟩
    · simp only [map_sub, map_mul, AlgHom.commutes, Algebra.algebraMap_self_apply, u₀, u₁]; linear_combination v₀ * dp
    · simp only [map_sub, map_mul, AlgHom.commutes, Algebra.algebraMap_self_apply, u₀, u₁]; linear_combination v₁ * dp
    · refine (congrArg t ?_).trans (t.map_algebraMap u₀)
      linear_combination algebraMap R B u₀ * dt
    · refine (congrArg t ?_).trans (t.map_algebraMap u₁)
      linear_combination algebraMap R B u₁ * dt
  · obtain ⟨k0, k1⟩ := (key s₀ s₁).1 ⟨h0, h1⟩
    have m0 := (hpq _ k0).symm
    have m1 := (hpq _ k1).symm
    simp only [map_add, map_mul] at m0 m1
    refine ⟨⟨m0, m1⟩, fun hl => ?_⟩
    have dp : p (φ (x 0)) * p (φ (x 3)) - p (φ (x 1)) * p (φ (x 2)) = 1 := map_det (p.comp φ)
    rw [hl, hl] at m0 m1
    constructor
    · linear_combination p (φ (x 3)) * m0 - p (φ (x 1)) * m1 - (q s₀ - p s₀) * dp
    · linear_combination p (φ (x 0)) * m1 - p (φ (x 2)) * m0 - (q s₁ - p s₁) * dp

end QOU.BraidKnot.SL2Flat
