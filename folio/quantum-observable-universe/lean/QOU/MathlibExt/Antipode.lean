import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Coalgebra.TensorProduct
import MathlibExt.HopfGroupLikeAntipode

/-!
# The antipode reverses products and coproducts

For a Hopf algebra `A` over a commutative ring `K`:

* `antipode_mul_rev`: `S (a * b) = S b * S a`;
* `comul_antipode`: `Δ ∘ S = (S ⊗ S) ∘ τ ∘ Δ`.

Both are classical (Sweedler, *Hopf algebras*, Prop. 4.0.1; Kassel, *Quantum
groups*, Thm. III.3.4). The proofs follow the textbook one: both sides are
convolution inverses of the same map, so they agree. Mathlib at our pin has
neither statement, so we give the convolution product `cv f g = μ ∘ (f ⊗ g) ∘ Δ`
on linear maps from a coalgebra to an algebra, with its associativity and unit
laws.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace HopfAlgebra

open TensorProduct Coalgebra HopfAlgebra

section Conv

variable {K C B : Type*} [CommRing K] [AddCommGroup C] [Module K C] [Coalgebra K C]
  [Ring B] [Algebra K B]

/-- The convolution product `f ⋆ g = μ ∘ (f ⊗ g) ∘ Δ`. -/
noncomputable def cv (f g : C →ₗ[K] B) : C →ₗ[K] B :=
  LinearMap.mul' K B ∘ₗ TensorProduct.map f g ∘ₗ comul

/-- The convolution unit `η ∘ ε`. -/
noncomputable def cvOne : C →ₗ[K] B := Algebra.linearMap K B ∘ₗ counit

theorem cv_apply (f g : C →ₗ[K] B) (c : C) :
    cv f g c = LinearMap.mul' K B (TensorProduct.map f g (comul c)) := rfl

theorem cvOne_cv (f : C →ₗ[K] B) : cv cvOne f = f := by
  ext c
  rw [cv_apply, cvOne, ← LinearMap.map_comp_rTensor, LinearMap.comp_apply, rTensor_counit_comul]
  simp

theorem cv_cvOne (f : C →ₗ[K] B) : cv f cvOne = f := by
  ext c
  rw [cv_apply, cvOne, ← LinearMap.map_comp_lTensor, LinearMap.comp_apply, lTensor_counit_comul]
  simp

theorem cv_assoc (f g h : C →ₗ[K] B) : cv (cv f g) h = cv f (cv g h) := by
  ext c
  have hc := coassoc_apply (R := K) c
  set F : (C ⊗[K] C) ⊗[K] C →ₗ[K] B :=
    LinearMap.mul' K B ∘ₗ TensorProduct.map (LinearMap.mul' K B ∘ₗ TensorProduct.map f g) h
    with hF
  set G : C ⊗[K] (C ⊗[K] C) →ₗ[K] B :=
    LinearMap.mul' K B ∘ₗ TensorProduct.map f (LinearMap.mul' K B ∘ₗ TensorProduct.map g h)
    with hG
  have hFG : F = G ∘ₗ (TensorProduct.assoc K C C C).toLinearMap := by
    apply TensorProduct.ext_threefold
    intro a b d
    simp [hF, hG, _root_.mul_assoc]
  have e1 : cv (cv f g) h c = F (LinearMap.rTensor C comul (comul c)) := by
    rw [cv_apply, hF]
    induction comul (R := K) c using TensorProduct.induction_on with
    | zero => simp
    | add s t h₁ h₂ => simp only [map_add, h₁, h₂]
    | tmul a b => simp [cv_apply]
  have e2 : cv f (cv g h) c = G (LinearMap.lTensor C comul (comul c)) := by
    rw [cv_apply, hG]
    induction comul (R := K) c using TensorProduct.induction_on with
    | zero => simp
    | add s t h₁ h₂ => simp only [map_add, h₁, h₂]
    | tmul a b => simp [cv_apply]
  rw [e1, e2, hFG, LinearMap.comp_apply, LinearEquiv.coe_coe, hc]

/-- A left inverse equals a right inverse. -/
theorem cv_left_eq_right {l m r : C →ₗ[K] B} (hl : cv l m = cvOne) (hr : cv m r = cvOne) :
    l = r := by
  rw [← cv_cvOne l, ← hr, ← cv_assoc, hl, cvOne_cv]

end Conv

variable {K A : Type*} [CommRing K] [Ring A] [HopfAlgebra K A]

/-- The multiplication of a bialgebra is a coalgebra map. -/
theorem comul_comp_mul' :
    comul (R := K) ∘ₗ LinearMap.mul' K A =
      TensorProduct.map (LinearMap.mul' K A) (LinearMap.mul' K A) ∘ₗ
        (comul (R := K) (A := A ⊗[K] A)) := by
  apply TensorProduct.ext'
  intro a b
  simp only [LinearMap.comp_apply, LinearMap.mul'_apply, Bialgebra.comul_mul,
    TensorProduct.comul_tmul]
  induction comul (R := K) a using TensorProduct.induction_on with
  | zero => simp
  | add s t h₁ h₂ => simp only [add_mul, TensorProduct.add_tmul, map_add, h₁, h₂]
  | tmul a₁ a₂ =>
    induction comul (R := K) b using TensorProduct.induction_on with
    | zero => simp
    | add s t h₁ h₂ => simp only [mul_add, TensorProduct.tmul_add, map_add, h₁, h₂]
    | tmul b₁ b₂ => simp

/-- The helper sum `Σ a₁ b₁ S(b₂) S(a₂)` collapses on the `b` side. -/
theorem mul_rev_aux (a₁ a₂ : A) (s : A ⊗[K] A) :
    LinearMap.mul' K A (TensorProduct.map (LinearMap.mul' K A)
      (LinearMap.mul' K A ∘ₗ TensorProduct.map (antipode K) (antipode K) ∘ₗ
        (TensorProduct.comm K A A).toLinearMap)
      (TensorProduct.tensorTensorTensorComm K A A A A ((a₁ ⊗ₜ a₂) ⊗ₜ s))) =
      a₁ * LinearMap.mul' K A (LinearMap.lTensor A (antipode K) s) * antipode K a₂ := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | add s t h₁ h₂ => simp only [TensorProduct.tmul_add, map_add, h₁, h₂, mul_add, add_mul]
  | tmul b₁ b₂ => simp [_root_.mul_assoc]

/-- **The antipode reverses products:** `S (a * b) = S b * S a`. -/
theorem antipode_mul_rev (a b : A) : antipode K (a * b) = antipode K b * antipode K a := by
  have key : antipode K ∘ₗ LinearMap.mul' K A =
      LinearMap.mul' K A ∘ₗ TensorProduct.map (antipode K) (antipode K) ∘ₗ
        (TensorProduct.comm K A A).toLinearMap := by
    apply cv_left_eq_right (m := LinearMap.mul' K A)
    · -- left inverse
      ext x y
      simp only [cv_apply, cvOne, LinearMap.comp_apply, TensorProduct.AlgebraTensorModule.curry_apply,
        TensorProduct.curry_apply, LinearMap.coe_restrictScalars]
      have h := LinearMap.congr_fun (comul_comp_mul' (K := K) (A := A)) (x ⊗ₜ y)
      simp only [LinearMap.comp_apply] at h
      rw [show TensorProduct.map (antipode K ∘ₗ LinearMap.mul' K A) (LinearMap.mul' K A) =
          LinearMap.rTensor A (antipode K) ∘ₗ
            TensorProduct.map (LinearMap.mul' K A) (LinearMap.mul' K A) by
        rw [LinearMap.rTensor, ← TensorProduct.map_comp, LinearMap.id_comp],
        LinearMap.comp_apply, ← h, mul_antipode_rTensor_comul_apply]
      simp [Bialgebra.counit_mul, mul_comm]
    · -- right inverse
      ext x y
      simp only [cv_apply, cvOne, LinearMap.comp_apply, TensorProduct.AlgebraTensorModule.curry_apply,
        TensorProduct.curry_apply, LinearMap.coe_restrictScalars, TensorProduct.comul_tmul]
      have hgen : ∀ t : A ⊗[K] A,
          LinearMap.mul' K A (TensorProduct.map (LinearMap.mul' K A)
            (LinearMap.mul' K A ∘ₗ TensorProduct.map (antipode K) (antipode K) ∘ₗ
              (TensorProduct.comm K A A).toLinearMap)
            (TensorProduct.tensorTensorTensorComm K A A A A (t ⊗ₜ comul y))) =
          counit (R := K) y • LinearMap.mul' K A (LinearMap.lTensor A (antipode K) t) := by
        intro t
        induction t using TensorProduct.induction_on with
        | zero => simp
        | add s t h₁ h₂ => simp only [TensorProduct.add_tmul, map_add, h₁, h₂, smul_add]
        | tmul a₁ a₂ =>
          rw [mul_rev_aux, mul_antipode_lTensor_comul_apply]
          simp [Algebra.smul_def, Algebra.commutes, _root_.mul_assoc]
      have := hgen (comul x)
      simp only [AlgebraTensorModule.tensorTensorTensorComm_eq] at *
      rw [this, mul_antipode_lTensor_comul_apply]
      simp [Algebra.smul_def, ← map_mul, mul_comm]
  simpa using LinearMap.congr_fun key (a ⊗ₜ b)

/-! ### The antipode reverses the coproduct -/

/-- `μ ∘ (S ⊗ S) ∘ τ`-free helper: `μ_{A⊗A} ∘ ((S ⊗ S) ∘ τ ⊗ id)`. -/
noncomputable def coRevPhi : (A ⊗[K] A) ⊗[K] (A ⊗[K] A) →ₗ[K] A ⊗[K] A :=
  LinearMap.mul' K (A ⊗[K] A) ∘ₗ TensorProduct.map
    (TensorProduct.map (antipode K) (antipode K) ∘ₗ (TensorProduct.comm K A A).toLinearMap)
    LinearMap.id

/-- `x ⊗ (y₁ ⊗ y₂) ↦ S x y₁ ⊗ S b y₂`. -/
noncomputable def coRevPsi (b : A) : A ⊗[K] (A ⊗[K] A) →ₗ[K] A ⊗[K] A :=
  TensorProduct.map (LinearMap.mul' K A ∘ₗ LinearMap.rTensor A (antipode K))
    (LinearMap.mulLeft K (antipode K b)) ∘ₗ (TensorProduct.assoc K A A A).symm.toLinearMap

theorem coRev_stepC (b : A) (u : A ⊗[K] A) :
    coRevPhi (LinearMap.lTensor (A ⊗[K] A) comul
      ((TensorProduct.assoc K A A A).symm (b ⊗ₜ u))) =
      coRevPsi b (LinearMap.lTensor A comul u) := by
  induction u using TensorProduct.induction_on with
  | zero => simp
  | add s t h₁ h₂ => simp only [TensorProduct.tmul_add, map_add, h₁, h₂]
  | tmul x y =>
    simp only [TensorProduct.assoc_symm_tmul, LinearMap.lTensor_tmul]
    induction comul (R := K) y using TensorProduct.induction_on with
    | zero => simp
    | add s t h₁ h₂ => simp only [TensorProduct.tmul_add, map_add, h₁, h₂]
    | tmul y₁ y₂ => simp [coRevPhi, coRevPsi]

theorem coRev_stepD (b c : A) :
    coRevPsi (K := K) b (LinearMap.lTensor A comul (comul c)) = 1 ⊗ₜ (antipode K b * c) := by
  have hA : LinearMap.mul' K A ∘ₗ LinearMap.rTensor A (antipode K) ∘ₗ comul =
      Algebra.linearMap K A ∘ₗ counit := HopfAlgebra.mul_antipode_rTensor_comul
  rw [← coassoc_apply, coRevPsi, LinearMap.comp_apply, LinearEquiv.coe_coe,
    LinearEquiv.symm_apply_apply, ← LinearMap.comp_apply (TensorProduct.map _ _),
    LinearMap.map_comp_rTensor, LinearMap.comp_assoc, hA,
    ← LinearMap.map_comp_rTensor, LinearMap.comp_apply, rTensor_counit_comul]
  simp

theorem coRev_stepE (t : A ⊗[K] A) :
    coRevPhi (LinearMap.lTensor (A ⊗[K] A) comul
      ((TensorProduct.assoc K A A A).symm (LinearMap.lTensor A comul t))) =
      1 ⊗ₜ LinearMap.mul' K A (LinearMap.rTensor A (antipode K) t) := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add s t h₁ h₂ => simp only [map_add, h₁, h₂, TensorProduct.tmul_add]
  | tmul b c =>
    rw [LinearMap.lTensor_tmul, coRev_stepC, coRev_stepD]
    simp

/-- The coproduct of a bialgebra is multiplicative, as a statement on `A ⊗ A`. -/
theorem mul'_comp_map_comul :
    LinearMap.mul' K (A ⊗[K] A) ∘ₗ TensorProduct.map (comul (R := K)) (comul (R := K)) =
      comul (R := K) ∘ₗ LinearMap.mul' K A := by
  apply TensorProduct.ext'; intro a b; simp

/-- **The antipode reverses the coproduct:** `Δ ∘ S = (S ⊗ S) ∘ τ ∘ Δ`. -/
theorem comul_antipode :
    comul (R := K) ∘ₗ antipode K (A := A) =
      TensorProduct.map (antipode K) (antipode K) ∘ₗ (TensorProduct.comm K A A).toLinearMap ∘ₗ
        comul := by
  symm
  apply cv_left_eq_right (m := comul (R := K) (A := A))
  · ext a
    rw [cv_apply, cvOne, LinearMap.comp_apply, Algebra.linearMap_apply]
    rw [show TensorProduct.map (TensorProduct.map (antipode K) (antipode K) ∘ₗ
          (TensorProduct.comm K A A).toLinearMap ∘ₗ comul) (comul (R := K) (A := A)) =
        TensorProduct.map (TensorProduct.map (antipode K) (antipode K) ∘ₗ
          (TensorProduct.comm K A A).toLinearMap) LinearMap.id ∘ₗ
          (LinearMap.lTensor (A ⊗[K] A) comul ∘ₗ LinearMap.rTensor A comul) by
      rw [LinearMap.lTensor_comp_rTensor, ← TensorProduct.map_comp, LinearMap.id_comp]
      rfl]
    rw [LinearMap.comp_apply, LinearMap.comp_apply, ← coassoc_symm_apply]
    have := coRev_stepE (K := K) (comul a)
    rw [mul_antipode_rTensor_comul_apply] at this
    rw [← LinearMap.comp_apply (LinearMap.mul' K (A ⊗[K] A)), ← coRevPhi]
    rw [this]
    simp [Algebra.algebraMap_eq_smul_one,
      Algebra.TensorProduct.one_def]
  · ext a
    rw [cv_apply, cvOne, LinearMap.comp_apply, Algebra.linearMap_apply]
    rw [show TensorProduct.map (comul (R := K) (A := A)) (comul (R := K) ∘ₗ antipode K) =
        TensorProduct.map comul comul ∘ₗ LinearMap.lTensor A (antipode K) by
      rw [LinearMap.lTensor, ← TensorProduct.map_comp, LinearMap.comp_id]]
    rw [← LinearMap.comp_apply (LinearMap.mul' K (A ⊗[K] A)), ← LinearMap.comp_assoc,
      mul'_comp_map_comul, LinearMap.comp_apply, LinearMap.comp_apply,
      mul_antipode_lTensor_comul_apply]
    simp [Algebra.algebraMap_eq_smul_one, Algebra.TensorProduct.one_def]

end HopfAlgebra

/-!
## Hopf pairings, the two translation actions, and the antipode

A Hopf pairing `⟨·,·⟩ : U × A → K` between Hopf algebras `U` and `A` (Klimyk–Schmüdgen,
*Quantum Groups and Their Representations*, §1.2.5; Majid, *Foundations of Quantum Group
Theory*, §1.4) turns `U` into operators on `A` in two ways:

* the left action `g ▷ x = Σ x₍₁₎ ⟨g, x₍₂₎⟩` (`HopfPairing.lact`);
* the right action `x ◁ g = Σ ⟨g, x₍₁₎⟩ x₍₂₎` (`HopfPairing.ract`).

The antipode exchanges them: `S (S h ▷ x) = S x ◁ h` (`HopfPairing.antipode_lact`).  The proof
uses only `⟨S h, x⟩ = ⟨h, S x⟩` and `Δ ∘ S = (S ⊗ S) ∘ τ ∘ Δ` (`HopfAlgebra.comul_antipode`).
For a group-like `k` (`Δ k = k ⊗ k`, `ε k = 1`), `S (S k) = k`, so `S (k ▷ x) = S x ◁ S k`
(`HopfPairing.antipode_lact_groupLike`): the antipode turns the left action of `k` into the
right action of `k⁻¹ = S k`.

The right action is an anti-action, `x ◁ (g h) = (x ◁ g) ◁ h` (`HopfPairing.ract_mul`), with
`x ◁ 1 = x` (`HopfPairing.ract_one`).

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace HopfAlgebra

open TensorProduct Coalgebra

variable {K U A : Type*} [CommRing K] [Ring U] [HopfAlgebra K U] [Ring A] [HopfAlgebra K A]

variable (K U A) in
/-- A **Hopf pairing** between `U` and `A`: a bilinear form with
`⟨g h, x⟩ = Σ ⟨g, x₍₁₎⟩ ⟨h, x₍₂₎⟩`, `⟨1, x⟩ = ε x`, `⟨g, x y⟩ = Σ ⟨g₍₁₎, x⟩ ⟨g₍₂₎, y⟩`,
`⟨g, 1⟩ = ε g` and `⟨S g, x⟩ = ⟨g, S x⟩`. -/
structure HopfPairing where
  /-- The pairing. -/
  pair : U →ₗ[K] A →ₗ[K] K
  pair_mul : ∀ (g h : U) (x : A),
    pair (g * h) x = LinearMap.mul' K K (TensorProduct.map (pair g) (pair h) (comul x))
  pair_one : ∀ x : A, pair 1 x = counit x
  pair_mul_right : ∀ (g : U) (x y : A),
    pair g (x * y) = LinearMap.mul' K K (TensorProduct.map (pair.flip x) (pair.flip y) (comul g))
  pair_one_right : ∀ g : U, pair g 1 = counit g
  pair_antipode : ∀ (g : U) (x : A), pair (antipode K g) x = pair g (antipode K x)

namespace HopfPairing

variable (P : HopfPairing K U A)

/-- The left action `g ▷ x = Σ x₍₁₎ ⟨g, x₍₂₎⟩`. -/
noncomputable def lact (g : U) : A →ₗ[K] A :=
  (TensorProduct.rid K A).toLinearMap ∘ₗ LinearMap.lTensor A (P.pair g) ∘ₗ comul

/-- The right action `x ◁ g = Σ ⟨g, x₍₁₎⟩ x₍₂₎`. -/
noncomputable def ract (g : U) : A →ₗ[K] A :=
  (TensorProduct.lid K A).toLinearMap ∘ₗ LinearMap.rTensor A (P.pair g) ∘ₗ comul

theorem lact_apply (g : U) (x : A) :
    P.lact g x = TensorProduct.rid K A (LinearMap.lTensor A (P.pair g) (comul x)) := rfl

theorem ract_apply (g : U) (x : A) :
    P.ract g x = TensorProduct.lid K A (LinearMap.rTensor A (P.pair g) (comul x)) := rfl

/-- `x ◁ 1 = x`. -/
theorem ract_one (x : A) : P.ract 1 x = x := by
  have : P.pair 1 = counit := LinearMap.ext P.pair_one
  rw [ract_apply, this, rTensor_counit_comul]
  simp

/-- `g ▷` with `g = 1` is the identity. -/
theorem lact_one (x : A) : P.lact 1 x = x := by
  have : P.pair 1 = counit := LinearMap.ext P.pair_one
  rw [lact_apply, this, lTensor_counit_comul]
  simp

/-- **The right action is an anti-action:** `x ◁ (g h) = (x ◁ g) ◁ h`. -/
theorem ract_mul (g h : U) (x : A) : P.ract (g * h) x = P.ract h (P.ract g x) := by
  -- both sides are a map applied to `(Δ ⊗ id) (Δ x)`
  set Φ : (A ⊗[K] A) ⊗[K] A →ₗ[K] A :=
    (TensorProduct.lid K A).toLinearMap ∘ₗ
      LinearMap.rTensor A (LinearMap.mul' K K ∘ₗ TensorProduct.map (P.pair g) (P.pair h)) with hΦ
  have e1 : P.ract (g * h) x = Φ (LinearMap.rTensor A comul (comul x)) := by
    rw [ract_apply, hΦ]
    induction comul (R := K) x using TensorProduct.induction_on with
    | zero => simp
    | add s t h₁ h₂ => simp only [map_add, h₁, h₂]
    | tmul a b => simp [P.pair_mul]
  set Ψ : A ⊗[K] (A ⊗[K] A) →ₗ[K] A :=
    (TensorProduct.lid K A).toLinearMap ∘ₗ LinearMap.rTensor A (P.pair g) ∘ₗ
      LinearMap.lTensor A ((TensorProduct.lid K A).toLinearMap ∘ₗ
        LinearMap.rTensor A (P.pair h)) with hΨ
  have e2 : P.ract h (P.ract g x) = Ψ (LinearMap.lTensor A comul (comul x)) := by
    rw [P.ract_apply g, hΨ]
    induction comul (R := K) x using TensorProduct.induction_on with
    | zero => simp
    | add s t h₁ h₂ => simp only [map_add, h₁, h₂]
    | tmul a b => simp [ract_apply]
  have hΦΨ : Φ = Ψ ∘ₗ (TensorProduct.assoc K A A A).toLinearMap := by
    apply TensorProduct.ext_threefold
    intro a b c
    simp [hΦ, hΨ, mul_smul, smul_comm (P.pair g a)]
  rw [e1, e2, hΦΨ, LinearMap.comp_apply, LinearEquiv.coe_coe, coassoc_apply]

/-- **The antipode exchanges the two actions:** `S (S h ▷ x) = S x ◁ h`. -/
theorem antipode_lact (h : U) (x : A) :
    antipode K (P.lact (antipode K h) x) = P.ract h (antipode K x) := by
  have hΔ := LinearMap.congr_fun (comul_antipode (K := K) (A := A)) x
  simp only [LinearMap.comp_apply] at hΔ
  rw [lact_apply, ract_apply, hΔ]
  induction comul (R := K) x using TensorProduct.induction_on with
  | zero => simp
  | add s t h₁ h₂ => simp only [map_add, h₁, h₂]
  | tmul a b => simp [P.pair_antipode]

/-- The antipode of a group-like element is group-like. -/
theorem groupLike_antipode {k : U} (hΔ : comul (R := K) k = k ⊗ₜ[K] k)
    (hε : counit (R := K) k = 1) :
    comul (R := K) (antipode K k) = antipode K k ⊗ₜ[K] antipode K k ∧
      counit (R := K) (antipode K k) = 1 := by
  refine ⟨?_, by rw [counit_antipode, hε]⟩
  have := LinearMap.congr_fun (comul_antipode (K := K) (A := U)) k
  simpa [hΔ] using this

/-- For a group-like `k`, `S (S k) = k`. -/
theorem antipode_antipode_groupLike {k : U} (hΔ : comul (R := K) k = k ⊗ₜ[K] k)
    (hε : counit (R := K) k = 1) : antipode K (antipode K k) = k := by
  obtain ⟨hΔ', hε'⟩ := groupLike_antipode (K := K) hΔ hε
  have h1 := (antipode_groupLike (R := K) (antipode K k) hΔ' hε').1
  have h2 := (antipode_groupLike (R := K) k hΔ hε).1
  calc antipode K (antipode K k)
      = antipode K (antipode K k) * (antipode K k * k) := by rw [h2, mul_one]
    _ = k := by rw [← mul_assoc, h1, one_mul]

/-- **For a group-like `k`, the antipode turns `k ▷` into `◁ k⁻¹`:**
`S (k ▷ x) = S x ◁ S k`, with `S k = k⁻¹`. -/
theorem antipode_lact_groupLike {k : U} (hΔ : comul (R := K) k = k ⊗ₜ[K] k)
    (hε : counit (R := K) k = 1) (x : A) :
    antipode K (P.lact k x) = P.ract (antipode K k) (antipode K x) := by
  rw [← P.antipode_lact, antipode_antipode_groupLike hΔ hε]

end HopfPairing

end HopfAlgebra
