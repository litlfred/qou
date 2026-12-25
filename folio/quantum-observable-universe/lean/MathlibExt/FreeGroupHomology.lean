import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.RepresentationTheory.Homological.GroupHomology.LongExactSequence

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The homology of a free group vanishes above degree 1

`groupHomology.isZero_freeGroup`: for a free group `F`, any commutative ring `k` and any
representation `A` of `F` over `k`, `H_n(F; A) = 0` for `n ≥ 2`.

The proof is the usual one. There is a short exact sequence of representations
`0 → A[X × F] → A[F] → A → 0`, where `F` acts by translation on the first two terms and `X` is the
set of generators; injectivity of the first map comes from the Fox derivative (`fox`), a crossed
homomorphism. The homology of the translation representations vanishes in positive degrees for
every group, by an explicit contracting homotopy (`isZero_translationRep`).
-/

open CategoryTheory Finsupp

universe u

namespace groupHomology

variable {k G : Type u} [CommRing k] [Group G]

section Induced

variable (Y : Type u) (A : Type u) [AddCommGroup A] [Module k A]

variable (k G) in
/-- The representation of `G` on finitely supported functions `Y × G → A`, by translation. -/
noncomputable def translationRep : Rep k G :=
  Rep.of (V := (Y × G) →₀ A)
    { toFun := fun h => Finsupp.lmapDomain A k fun p => (p.1, h * p.2)
      map_one' := by ext; simp
      map_mul' := fun g h => by ext; simp [mul_assoc] }

@[simp] theorem translationRep_ρ_single (h : G) (p : Y × G) (a : A) :
    (translationRep k G Y A).ρ h (single p a : (Y × G) →₀ A) =
      (single (p.1, h * p.2) a : (Y × G) →₀ A) :=
  Finsupp.mapDomain_single

/-- The contracting homotopy: it sends `(g₁, …, gₙ; a at (y, g))` to
`(g⁻¹, g₁, …, gₙ; a at (y, 1))`. -/
noncomputable def contraction (n : ℕ) :
    ((Fin n → G) →₀ ((Y × G) →₀ A)) →ₗ[k] ((Fin (n + 1) → G) →₀ ((Y × G) →₀ A)) :=
  Finsupp.lsum k fun gs => Finsupp.lsum k fun p =>
    Finsupp.lsingle (Fin.cons p.2⁻¹ gs : Fin (n + 1) → G) ∘ₗ Finsupp.lsingle (p.1, (1 : G))

@[simp] theorem contraction_single (n : ℕ) (gs : Fin n → G) (p : Y × G) (a : A) :
    contraction (k := k) (G := G) Y A n (single gs (single p a)) =
      single (Fin.cons p.2⁻¹ gs) (single (p.1, 1) a) := by
  simp [contraction]

/-- Multiplying the first two entries of `(u, g₀, g₁, …)`. -/
theorem contractNth_zero_cons {n : ℕ} (u : G) (gs : Fin (n + 1) → G) :
    Fin.contractNth 0 (· * ·) (Fin.cons u gs : Fin (n + 2) → G) =
      Fin.cons (u * gs 0) (fun i => gs i.succ) := by
  ext i
  refine Fin.cases ?_ (fun i => ?_) i
  · rw [Fin.contractNth_apply_of_eq _ _ _ _ rfl]; simp
  · rw [Fin.contractNth_apply_of_gt _ _ _ _ (by simp)]; simp

/-- Multiplying two later entries of `(u, g₀, g₁, …)` leaves `u` alone. -/
theorem contractNth_succ_cons {n : ℕ} (j : Fin (n + 1)) (u : G) (gs : Fin (n + 1) → G) :
    Fin.contractNth j.succ (· * ·) (Fin.cons u gs : Fin (n + 2) → G) =
      Fin.cons u (Fin.contractNth j (· * ·) gs) := by
  ext i
  refine Fin.cases ?_ (fun i => ?_) i
  · rw [Fin.contractNth_apply_of_lt _ _ _ _ (by simp)]; simp
  · simp only [Fin.contractNth, Fin.val_succ, Nat.succ_lt_succ_iff, Nat.add_right_cancel_iff,
      Fin.castSucc_succ, Fin.cons_succ]

/-- The differential of inhomogeneous chains, as a linear map. -/
noncomputable abbrev dLin (n : ℕ) :
    ((Fin (n + 1) → G) →₀ ((Y × G) →₀ A)) →ₗ[k] ((Fin n → G) →₀ ((Y × G) →₀ A)) :=
  (inhomogeneousChains.d (translationRep k G Y A) n).hom

theorem dLin_single (n : ℕ) (gs : Fin (n + 1) → G) (p : Y × G) (a : A) :
    dLin (k := k) (G := G) Y A n (single gs (single p a)) =
      single (fun i => gs i.succ) (single (p.1, (gs 0)⁻¹ * p.2) a) +
        ∑ j : Fin (n + 1), (-1 : k) ^ ((j : ℕ) + 1) •
          single (Fin.contractNth j (· * ·) gs) (single p a) := by
  refine (inhomogeneousChains.d_single (A := translationRep k G Y A) n gs _).trans ?_
  rw [translationRep_ρ_single]

/-- `d h + h d = 1` in positive degrees. -/
theorem d_contraction (n : ℕ) :
    dLin (k := k) (G := G) Y A (n + 1) ∘ₗ contraction (k := k) (G := G) Y A (n + 1) +
      contraction (k := k) (G := G) Y A n ∘ₗ dLin (k := k) (G := G) Y A n = LinearMap.id := by
  refine Finsupp.lhom_ext' fun gs => Finsupp.lhom_ext' fun p => LinearMap.ext fun a => ?_
  simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.id_apply,
    contraction_single, dLin_single, map_add, map_sum, map_smul]
  rw [Fin.sum_univ_succ, contractNth_zero_cons]
  simp only [contractNth_succ_cons, Fin.val_succ, Fin.cons_zero, Fin.cons_succ, inv_inv, mul_one,
    Fin.val_zero, zero_add, pow_one, mul_inv_rev, pow_succ _ (_ + 1), mul_neg, neg_smul, one_smul,
    Finset.sum_neg_distrib, mul_one]
  abel

/-- The homology of a translation representation vanishes in positive degrees. -/
theorem isZero_translationRep (n : ℕ) :
    Limits.IsZero (groupHomology (translationRep k G Y A) (n + 1)) := by
  refine (HomologicalComplex.exactAt_iff_isZero_homology _ _).1 ?_
  rw [HomologicalComplex.exactAt_iff' _ (n + 2) (n + 1) n (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff]
  intro x hx
  have hx' : dLin (k := k) (G := G) Y A n x = 0 := by
    have := inhomogeneousChains.d_def (translationRep k G Y A) n
    exact (congrArg (fun φ => φ.hom x) this).symm.trans hx
  refine ⟨contraction (k := k) (G := G) Y A (n + 1) x, ?_⟩
  have e := inhomogeneousChains.d_def (translationRep k G Y A) (n + 1)
  refine (congrArg (fun φ => φ.hom (contraction (k := k) (G := G) Y A (n + 1) x)) e).trans ?_
  have h := LinearMap.congr_fun (d_contraction (k := k) (G := G) Y A n) x
  simp only [LinearMap.add_apply, LinearMap.comp_apply, hx', map_zero, add_zero] at h
  exact h

end Induced

section FreeGroup

variable {X : Type u} (A : Rep k (FreeGroup X))

open FreeGroup (of)

/-- The translation action, on functions rather than on the representation. -/
noncomputable abbrev tr (Y : Type u) (g : FreeGroup X) :
    ((Y × FreeGroup X) →₀ A) →ₗ[k] ((Y × FreeGroup X) →₀ A) :=
  (translationRep k (FreeGroup X) Y A).ρ g

theorem tr_single (Y : Type u) (g : FreeGroup X) (p : Y × FreeGroup X) (a : A) :
    tr A Y g (single p a) = single (p.1, g * p.2) a :=
  translationRep_ρ_single Y A g p a

theorem tr_mul (Y : Type u) (g h : FreeGroup X) (v : (Y × FreeGroup X) →₀ A) :
    tr A Y (g * h) v = tr A Y g (tr A Y h v) :=
  LinearMap.congr_fun (map_mul (translationRep k (FreeGroup X) Y A).ρ g h) v

theorem tr_one (Y : Type u) (v : (Y × FreeGroup X) →₀ A) : tr A Y 1 v = v :=
  LinearMap.congr_fun (map_one (translationRep k (FreeGroup X) Y A).ρ) v

/-- The map `a at (x, g) ↦ x⁻¹ a at g x, minus a at g`. -/
noncomputable def foxD : ((X × FreeGroup X) →₀ A) →ₗ[k] ((PUnit.{u + 1} × FreeGroup X) →₀ A) :=
  Finsupp.lsum k fun p =>
    Finsupp.lsingle (PUnit.unit, p.2 * of p.1) ∘ₗ A.ρ (of p.1)⁻¹ - Finsupp.lsingle (PUnit.unit, p.2)

theorem foxD_single (p : X × FreeGroup X) (a : A) :
    foxD A (single p a) = single (PUnit.unit, p.2 * of p.1) (A.ρ (of p.1)⁻¹ a) -
      single (PUnit.unit, p.2) a := by
  simp [foxD]

/-- The map `a at g ↦ g a`. -/
noncomputable def foxE : ((PUnit.{u + 1} × FreeGroup X) →₀ A) →ₗ[k] A :=
  Finsupp.lsum k fun p => A.ρ p.2

theorem foxE_single (p : PUnit × FreeGroup X) (a : A) : foxE A (single p a) = A.ρ p.2 a := by
  simp [foxE]

/-- The block-triangular automorphism `(κ, a) ↦ (x κ + (x a at (x, 1)), x a)`. -/
noncomputable def foxAut (x : X) :
    (((X × FreeGroup X) →₀ A) × A) ≃ₗ[k] (((X × FreeGroup X) →₀ A) × A) :=
  LinearEquiv.ofLinear
    (LinearMap.prod (tr A X (of x) ∘ₗ LinearMap.fst _ _ _ +
        (Finsupp.lsingle (x, 1) ∘ₗ A.ρ (of x)) ∘ₗ LinearMap.snd _ _ _)
      (A.ρ (of x) ∘ₗ LinearMap.snd _ _ _))
    (LinearMap.prod (tr A X (of x)⁻¹ ∘ₗ (LinearMap.fst _ _ _ -
        Finsupp.lsingle (x, 1) ∘ₗ LinearMap.snd _ _ _))
      (A.ρ (of x)⁻¹ ∘ₗ LinearMap.snd _ _ _))
    (by refine LinearMap.ext fun p => ?_; simp [← tr_mul])
    (by refine LinearMap.ext fun p => ?_; simp [← tr_mul])

/-- The Fox derivative with values in the endomorphisms of `K × A`. -/
noncomputable def foxHom :
    FreeGroup X →* ((((X × FreeGroup X) →₀ A) × A) ≃ₗ[k] (((X × FreeGroup X) →₀ A) × A)) :=
  FreeGroup.lift (foxAut A)

theorem foxHom_of (x : X) : foxHom A (of x) = foxAut A x := FreeGroup.lift_apply_of

theorem foxHom_inl (g : FreeGroup X) (v : (X × FreeGroup X) →₀ A) :
    foxHom A g (v, 0) = (tr A X g v, 0) := by
  induction g using FreeGroup.induction_on generalizing v with
  | one => rw [map_one, tr_one]; rfl
  | of x => rw [foxHom_of]; simp [foxAut]
  | inv_of x _ =>
    rw [map_inv, foxHom_of]
    change (foxAut A x).symm (v, 0) = _
    simp [foxAut]
  | mul g h hg hh => rw [map_mul, LinearEquiv.mul_apply, hh, hg, tr_mul]

theorem foxHom_snd (g : FreeGroup X) (p : ((X × FreeGroup X) →₀ A) × A) :
    (foxHom A g p).2 = A.ρ g p.2 := by
  induction g using FreeGroup.induction_on generalizing p with
  | one => simp
  | of x => rw [foxHom_of]; simp [foxAut]
  | inv_of x _ =>
    rw [map_inv, foxHom_of]
    change ((foxAut A x).symm p).2 = _
    simp [foxAut]
  | mul g h hg hh => rw [map_mul, LinearEquiv.mul_apply, hg, hh]; simp

/-- The Fox derivative, a crossed homomorphism. -/
noncomputable def fox (g : FreeGroup X) : A →ₗ[k] ((X × FreeGroup X) →₀ A) :=
  LinearMap.fst _ _ _ ∘ₗ (foxHom A g).toLinearMap ∘ₗ LinearMap.inr _ _ _

theorem fox_mul_of (g : FreeGroup X) (x : X) (a : A) :
    fox A (g * of x) a = fox A g (A.ρ (of x) a) + single (x, g) (A.ρ (of x) a) := by
  have h : foxHom A (of x) (0, a) = (single (x, 1) (A.ρ (of x) a), 0) + (0, A.ρ (of x) a) := by
    rw [foxHom_of]; simp [foxAut]
  change (foxHom A (g * of x) (0, a)).1 = (foxHom A g (0, A.ρ (of x) a)).1 + _
  rw [map_mul, LinearEquiv.mul_apply, h, map_add, foxHom_inl, tr_single, mul_one, add_comm]
  rfl

/-- The Fox derivative is a left inverse of `foxD`, so `foxD` is injective. -/
theorem fox_comp_foxD (v : (X × FreeGroup X) →₀ A) :
    (Finsupp.lsum k fun p : PUnit.{u + 1} × FreeGroup X => fox A p.2) (foxD A v) = v := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add v w hv hw => rw [map_add, map_add, hv, hw]
  | single p a =>
    rw [foxD_single, map_sub, Finsupp.lsum_single, Finsupp.lsum_single, fox_mul_of]
    simp

theorem foxE_foxD (v : (X × FreeGroup X) →₀ A) : foxE A (foxD A v) = 0 := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add v w hv hw => rw [map_add, map_add, hv, hw, add_zero]
  | single p a => rw [foxD_single, map_sub, foxE_single, foxE_single]; simp

theorem single_sub_mem (g h : FreeGroup X) (a : A) :
    single (PUnit.unit, h * g) a - single (PUnit.unit, h) (A.ρ g a) ∈ LinearMap.range (foxD A) := by
  induction g using FreeGroup.induction_on generalizing h a with
  | one => simp
  | of x => exact ⟨single (x, h) (A.ρ (of x) a), by rw [foxD_single]; simp⟩
  | inv_of x _ =>
    refine ⟨-single (x, h * (of x)⁻¹) a, ?_⟩
    rw [map_neg, foxD_single]; simp
  | mul g g' hg hg' =>
    have := add_mem (hg' (h * g) a) (hg h (A.ρ g' a))
    rw [sub_add_sub_cancel, mul_assoc] at this
    simpa using this

/-- Exactness in the middle. -/
theorem mem_range_foxD (v : (PUnit.{u + 1} × FreeGroup X) →₀ A) (hv : foxE A v = 0) :
    v ∈ LinearMap.range (foxD A) := by
  have : ∀ v, v - single (PUnit.unit, 1) (foxE A v) ∈ LinearMap.range (foxD A) := by
    intro v
    induction v using Finsupp.induction_linear with
    | zero => simp
    | add v w hv hw =>
      have := add_mem hv hw
      rwa [sub_add_sub_comm, ← single_add, ← map_add] at this
    | single p a =>
      rw [foxE_single]
      simpa using single_sub_mem A p.2 1 a
  simpa [hv] using this v

/-- The short exact sequence `0 → K → A[G] → A → 0` for a free group `G`. -/
noncomputable def foxComplex : ShortComplex (Rep k (FreeGroup X)) where
  X₁ := translationRep k (FreeGroup X) X A
  X₂ := translationRep k (FreeGroup X) PUnit.{u + 1} A
  X₃ := A
  f := ⟨ModuleCat.ofHom (foxD A), fun g => by
    refine ModuleCat.hom_ext (Finsupp.lhom_ext fun p a => ?_)
    change foxD A (tr A X g (single p a)) = tr A PUnit g (foxD A (single p a))
    rw [tr_single, foxD_single, foxD_single, map_sub, tr_single, tr_single, mul_assoc]⟩
  g := ⟨ModuleCat.ofHom (foxE A), fun g => by
    refine ModuleCat.hom_ext (Finsupp.lhom_ext fun p a => ?_)
    change foxE A (tr A PUnit g (single p a)) = A.ρ g (foxE A (single p a))
    rw [tr_single, foxE_single, foxE_single, map_mul]; rfl⟩
  zero := by
    ext v
    exact foxE_foxD A v

theorem foxComplex_shortExact : (foxComplex A).ShortExact where
  exact := by
    refine (forget₂ (Rep k (FreeGroup X)) (ModuleCat k)).reflects_exact_of_faithful _ ?_
    exact (ShortComplex.moduleCat_exact_iff _).2 fun v hv => mem_range_foxD A v hv
  mono_f := (Rep.mono_iff_injective _).2 (Function.LeftInverse.injective (fox_comp_foxD A))
  epi_g := (Rep.epi_iff_surjective _).2 fun a => ⟨single (PUnit.unit, 1) a, by
    change foxE A _ = a
    rw [foxE_single]; simp⟩

/-- The homology of a free group vanishes above degree 1, for all coefficients. -/
theorem isZero_freeGroup (n : ℕ) : Limits.IsZero (groupHomology A (n + 2)) := by
  have := mono_δ_of_isZero (foxComplex_shortExact A) (n + 1)
    (isZero_translationRep PUnit.{u + 1} A (n + 1))
  exact Limits.IsZero.of_mono (δ (foxComplex_shortExact A) (n + 2) (n + 1) rfl)
    (isZero_translationRep X A n)

end FreeGroup
end groupHomology
