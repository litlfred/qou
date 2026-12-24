import QOU.MathlibExt.RiemannRoch.ChartIdeal
import QOU.MathlibExt.RiemannRoch.PairDimension

/-!
# Riemann–Roch: the Euler characteristic of a divisor

A function field `F` over `k` is covered by two charts: Dedekind domains `R₁` (the affine
part) and `R₂` (the part at infinity), each with fraction field `F`. A divisor is a pair of
divisors on `Spec R₁` and `Spec R₂`. Its Riemann–Roch space is `L(D) = I₁(D) ∩ I₂(D)` and its
first cohomology `H¹(D) = F / (I₁(D) + I₂(D))`, where `Iᵢ(D)` are the fractional ideals of
`D`. If `L(0)` and `H¹(0)` are finite-dimensional, then so are all `L(D)` and `H¹(D)`, and
`dim L(D) - dim H¹(D) = deg D + χ(0)` (`euler_char`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

section restrict

variable {k R F : Type*} [Field k] [CommRing R] [Field F] [Algebra k R] [Algebra R F]
  [Algebra k F] [IsScalarTower k R F]

/-- An `R`-submodule, seen as a `k`-submodule, is the same `k`-module. -/
def restrictEquiv (I : Submodule R F) : (I.restrictScalars k) ≃ₗ[k] I where
  toFun x := ⟨x, x.2⟩
  invFun x := ⟨x, x.2⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

/-- The quotient of `R`-submodules, as a `k`-module. -/
noncomputable def restrictQuotEquiv (I I' : Submodule R F) :
    ((I'.restrictScalars k) ⧸ (I.restrictScalars k).comap (I'.restrictScalars k).subtype)
      ≃ₗ[k] (I' ⧸ I.comap I'.subtype) :=
  (Submodule.Quotient.equiv _ ((I.comap I'.subtype).restrictScalars k) (restrictEquiv I')
    (by ext x; simp [restrictEquiv])).trans
    (Submodule.Quotient.restrictScalarsEquiv k _)

end restrict

variable (k : Type*) [Field k]
variable (F : Type*) [Field F] [Algebra k F]
variable (R₁ : Type*) [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable (R₂ : Type*) [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]

/-- A divisor: a divisor on each chart. -/
abbrev Divisor := (HeightOneSpectrum R₁ →₀ ℤ) × (HeightOneSpectrum R₂ →₀ ℤ)

variable {k F R₁ R₂}

variable (k F) in
/-- The first chart's functions with poles bounded by `D`, as a `k`-subspace of `F`. -/
noncomputable def U₁ (D : Divisor R₁ R₂) : Submodule k F :=
  (chartIdeal (K := F) D.1 : Submodule R₁ F).restrictScalars k

variable (k F) in
/-- The second chart's functions with poles bounded by `D`, as a `k`-subspace of `F`. -/
noncomputable def U₂ (D : Divisor R₁ R₂) : Submodule k F :=
  (chartIdeal (K := F) D.2 : Submodule R₂ F).restrictScalars k

variable (k F) in
/-- The Riemann–Roch space `L(D)`. -/
noncomputable def L (D : Divisor R₁ R₂) : Submodule k F := U₁ k F D ⊓ U₂ k F D

variable (k F) in
/-- The first cohomology `H¹(D) = F / (I₁(D) + I₂(D))`. -/
noncomputable abbrev H1 (D : Divisor R₁ R₂) : Type _ := F ⧸ (U₁ k F D ⊔ U₂ k F D)

variable (k) in
/-- The degree of a divisor. -/
noncomputable def deg (D : Divisor R₁ R₂) : ℤ :=
  (D.1.sum fun v n => n * (primeDeg k v : ℤ)) + D.2.sum fun v n => n * (primeDeg k v : ℤ)

variable (k F) in
/-- The statement proved for every divisor: `L(D)` and `H¹(D)` are finite-dimensional and
`dim L(D) - dim H¹(D) = deg D + c`. -/
def EulerChar (c : ℤ) (D : Divisor R₁ R₂) : Prop :=
  ∃ (_ : FiniteDimensional k (L k F D)) (_ : FiniteDimensional k (H1 k F D)),
    (Module.finrank k (L k F D) : ℤ) - Module.finrank k (H1 k F D) = deg k D + c

variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

theorem U₁_le (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₁) :
    U₁ k F D ≤ U₁ k F (D + (Finsupp.single v 1, 0)) := by
  intro x hx
  exact chartIdeal_le (K := F) D.1 v hx

theorem U₂_le (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₂) :
    U₂ k F D ≤ U₂ k F (D + (0, Finsupp.single v 1)) := by
  intro x hx
  exact chartIdeal_le (K := F) D.2 v hx

/-- The step `U₁(D) → U₁(D + v)` adds a residue field. -/
noncomputable def quot₁Equiv (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₁) :
    (U₁ k F (D + (Finsupp.single v 1, 0)) ⧸
      (U₁ k F D).comap (U₁ k F (D + (Finsupp.single v 1, 0))).subtype) ≃ₗ[k]
      (R₁ ⧸ v.asIdeal) :=
  (restrictQuotEquiv _ _).trans
    (((chartQuotientEquiv (K := F) D.1 v).trans (residueEquiv v).symm).restrictScalars k)

/-- The step `U₂(D) → U₂(D + v)` adds a residue field. -/
noncomputable def quot₂Equiv (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₂) :
    (U₂ k F (D + (0, Finsupp.single v 1)) ⧸
      (U₂ k F D).comap (U₂ k F (D + (0, Finsupp.single v 1))).subtype) ≃ₗ[k]
      (R₂ ⧸ v.asIdeal) :=
  (restrictQuotEquiv _ _).trans
    (((chartQuotientEquiv (K := F) D.2 v).trans (residueEquiv v).symm).restrictScalars k)

theorem deg_add (D D' : Divisor R₁ R₂) : deg k (D + D') = deg k D + deg k D' := by
  unfold deg
  simp only [Prod.fst_add, Prod.snd_add]
  rw [Finsupp.sum_add_index' (by simp) (fun _ _ _ => add_mul _ _ _),
    Finsupp.sum_add_index' (by simp) (fun _ _ _ => add_mul _ _ _)]
  ring

theorem deg_single₁ (v : HeightOneSpectrum R₁) :
    deg k ((Finsupp.single v 1, 0) : Divisor R₁ R₂) = primeDeg k v := by
  simp [deg]

theorem deg_single₂ (v : HeightOneSpectrum R₂) :
    deg k ((0, Finsupp.single v 1) : Divisor R₁ R₂) = primeDeg k v := by
  simp [deg]

theorem U₂_add_single₁ (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₁) :
    U₂ k F (D + (Finsupp.single v 1, 0)) = U₂ k F D := by
  simp [U₂]

theorem U₁_add_single₂ (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₂) :
    U₁ k F (D + (0, Finsupp.single v 1)) = U₁ k F D := by
  simp [U₁]

/-- The general step: enlarging one of the two subspaces by a quotient of dimension `d`. -/
theorem eulerChar_step {U U' W : Submodule k F} (hU : U ≤ U')
    [FiniteDimensional k (U' ⧸ U.comap U'.subtype)] (c a b : ℤ)
    (hab : b = a + Module.finrank k (U' ⧸ U.comap U'.subtype)) :
    (∃ (_ : FiniteDimensional k (U ⊓ W : Submodule k F))
        (_ : FiniteDimensional k (F ⧸ (U ⊔ W))),
        (Module.finrank k (U ⊓ W : Submodule k F) : ℤ) - Module.finrank k (F ⧸ (U ⊔ W)) =
          a + c) ↔
      (∃ (_ : FiniteDimensional k (U' ⊓ W : Submodule k F))
        (_ : FiniteDimensional k (F ⧸ (U' ⊔ W))),
        (Module.finrank k (U' ⊓ W : Submodule k F) : ℤ) - Module.finrank k (F ⧸ (U' ⊔ W)) =
          b + c) := by
  have hiff := finite_pair_iff (W := W) hU
  constructor
  · rintro ⟨h1, h2, h⟩
    obtain ⟨h3, h4⟩ := hiff.1 ⟨h1, h2⟩
    refine ⟨h3, h4, ?_⟩
    have e := finrank_pair_eq (W := W) hU
    rw [hab]; omega
  · rintro ⟨h3, h4, h⟩
    obtain ⟨h1, h2⟩ := hiff.2 ⟨h3, h4⟩
    refine ⟨h1, h2, ?_⟩
    have e := finrank_pair_eq (W := W) hU
    rw [hab] at h; omega

theorem eulerChar_add_single₁ (c : ℤ) (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₁) :
    EulerChar k F c D ↔ EulerChar k F c (D + (Finsupp.single v 1, 0)) := by
  haveI := (quot₁Equiv (k := k) (F := F) D v).symm.finiteDimensional
  unfold EulerChar L H1
  rw [U₂_add_single₁]
  refine eulerChar_step (U₁_le D v) c _ _ ?_
  rw [deg_add, deg_single₁, (quot₁Equiv (k := k) (F := F) D v).finrank_eq]
  rfl

theorem eulerChar_add_single₂ (c : ℤ) (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₂) :
    EulerChar k F c D ↔ EulerChar k F c (D + (0, Finsupp.single v 1)) := by
  haveI := (quot₂Equiv (k := k) (F := F) D v).symm.finiteDimensional
  unfold EulerChar L H1
  rw [U₁_add_single₂, inf_comm, sup_comm, inf_comm (U₁ k F D), sup_comm (U₁ k F D)]
  refine eulerChar_step (U₂_le D v) c _ _ ?_
  rw [deg_add, deg_single₂, (quot₂Equiv (k := k) (F := F) D v).finrank_eq]
  rfl

theorem add_single₁_add (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₁) (a b : ℤ) :
    D + (Finsupp.single v a, 0) + (Finsupp.single v b, 0) =
      D + (Finsupp.single v (a + b), 0) := by
  ext <;> simp [Finsupp.single_add, add_assoc]

theorem add_single₂_add (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₂) (a b : ℤ) :
    D + (0, Finsupp.single v a) + (0, Finsupp.single v b) =
      D + (0, Finsupp.single v (a + b)) := by
  ext <;> simp [Finsupp.single_add, add_assoc]

theorem eulerChar_add_int₁ (c : ℤ) (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₁) (n : ℤ) :
    EulerChar k F c D ↔ EulerChar k F c (D + (Finsupp.single v n, 0)) := by
  induction n using Int.induction_on with
  | zero => rw [Finsupp.single_zero, Prod.mk_zero_zero, add_zero]
  | succ n ih => rw [ih, eulerChar_add_single₁ c _ v, add_single₁_add]
  | pred n ih =>
    rw [ih, eulerChar_add_single₁ c (D + (Finsupp.single v (-(n : ℤ) - 1), 0)) v,
      add_single₁_add, sub_add_cancel]

theorem eulerChar_add_int₂ (c : ℤ) (D : Divisor R₁ R₂) (v : HeightOneSpectrum R₂) (n : ℤ) :
    EulerChar k F c D ↔ EulerChar k F c (D + (0, Finsupp.single v n)) := by
  induction n using Int.induction_on with
  | zero => rw [Finsupp.single_zero, Prod.mk_zero_zero, add_zero]
  | succ n ih => rw [ih, eulerChar_add_single₂ c _ v, add_single₂_add]
  | pred n ih =>
    rw [ih, eulerChar_add_single₂ c (D + (0, Finsupp.single v (-(n : ℤ) - 1))) v,
      add_single₂_add, sub_add_cancel]

/-- **The Euler characteristic of a divisor.** If `L(0)` and `H¹(0)` are finite-dimensional,
then for every divisor `D` so are `L(D)` and `H¹(D)`, and
`dim L(D) - dim H¹(D) = deg D + (dim L(0) - dim H¹(0))`. -/
theorem eulerChar (c : ℤ) (h0 : EulerChar k F c (0 : Divisor R₁ R₂)) (D : Divisor R₁ R₂) :
    EulerChar k F c D := by
  obtain ⟨E₁, E₂⟩ := D
  have h1 : ∀ E₁ : HeightOneSpectrum R₁ →₀ ℤ, EulerChar k F c ((E₁, 0) : Divisor R₁ R₂) := by
    intro E₁
    induction E₁ using Finsupp.induction with
    | zero => exact h0
    | single_add v n E _ _ ih =>
      have := (eulerChar_add_int₁ c ((E, 0) : Divisor R₁ R₂) v n).1 ih
      rwa [Prod.mk_add_mk, add_zero, add_comm] at this
  induction E₂ using Finsupp.induction with
  | zero => exact h1 E₁
  | single_add v n E _ _ ih =>
    have := (eulerChar_add_int₂ c ((E₁, E) : Divisor R₁ R₂) v n).1 ih
    rwa [Prod.mk_add_mk, add_zero, add_comm E] at this

end RiemannRoch
