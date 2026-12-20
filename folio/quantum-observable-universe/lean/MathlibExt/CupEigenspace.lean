import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.Algebra.RingQuot
import Mathlib.LinearAlgebra.TensorAlgebra.Basic
import Mathlib.RingTheory.TwoSidedIdeal.Operations
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.RingTheory.Noetherian.Basic

/-!
# The cup eigenspace of the snake braiding is the line `R·η`, at every rank

Owner 2026-12-18 19:52Z: "prove all assertions in lean". The coordinator's spectral reading of
condition 3(b) was: the cup relation fills one eigenspace of the quadratic braiding exactly when
`n = 2`. For the braiding the axioms give this is **false as stated**, and this file proves the
corrected statements.

Setting (ring-first, any commutative ring `R`, any `R`-module `M`, standing for `τ(V ⊗ V)`):
`η ∈ M` is the transcribed coevaluation, `ε : M → R` the evaluation, with `ε η = δ` the loop
value. The cup-cap operator is `e x = ε(x) • η`, so `e ∘ e = δ • e` (`eOp_comp_eOp`). We take a
crossing of the form `σ = a + b·e`; such a crossing satisfies the braid relation exactly when
`a² + abδ + b² = 0` (`SnakeBraidEveryRank.braid_of_tl`), which is not used here.

* `sigma_eta`, `sigma_of_ker`: `σ η = (a + bδ) η` and `σ x = a x` on `ker ε`.
* `mem_cupEigen_iff` (**the cup eigenspace is exactly `R·η`**, at every rank): if `δ` is a unit
  and `b` acts regularly on `M`, `σ x = (a + bδ) x ↔ x ∈ R ∙ η`. So the cup eigenvalue is
  **simple at every `n`** (a free line); simplicity does not single out `n = 2`.
* `mem_otherEigen_iff`: the other eigenspace is `ker ε`; `isCompl_span_ker`: `M = R·η ⊕ ker ε`;
  `smul_eta_injective`: `R·η` is free of rank one.
* `range_sigma_sub_eq_span` (**`Vac(V)` is the quantum symmetric algebra of `σ`**): when `δ` and `b`
  are units, the relation space `range (σ − a)` of the quantum symmetric algebra `T(V)/(im(σ − a))` is
  exactly the cup line `R·η`, the relation space of `Vac(V) = T(V)/(η)`. This holds at every `n`.
* `twoSidedIdeal_span_range_eq`: the two ideals agree in any algebra receiving `M`, so
  `T(V)/(im(σ − a)) = T(V)/(η)`.
* `multiplicity_three_one_iff`: `(n² − 1, 1) = (3, 1) ↔ n = 2`.
* `choose_two_eq_one_iff`, `one_lt_choose_two`: in the classical-count model (rank-naturality,
  a different braiding with antisymmetric eigenspace of rank `C(n,2)`), the cup line fills that
  eigenspace iff `n = 2`, and is strictly smaller for `n ≥ 3`.
* `isNoetherianRing_of_augmentation`: a ring with a surjective ring map onto `R` (the degree-zero
  part, the augmentation of `Vac(V)`) passes left Noetherianity to `R`. Applied to the augmentation
  `aug` of `Vac(V)` (`aug_surjective`), 3(b) makes `R = End(𝟙)` Noetherian (`isNoetherianRing_of_vac`).
* `finrank_ker_eq`: the rank count `(n² − 1, 1)`; `cup_eigenspace_vacuum_algebra` bundles items 1–5.
-/

namespace CupEigenspace

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

/-- The cup-cap operator `e x = ε(x) • η`. -/
def eOp (η : M) (ε : M →ₗ[R] R) : M →ₗ[R] M := ε.smulRight η

@[simp] theorem eOp_apply (η : M) (ε : M →ₗ[R] R) (x : M) : eOp η ε x = ε x • η := rfl

/-- The loop relation `e ∘ e = δ • e`. -/
theorem eOp_comp_eOp (η : M) (ε : M →ₗ[R] R) {δ : R} (hδ : ε η = δ) :
    eOp η ε ∘ₗ eOp η ε = δ • eOp η ε := by
  ext x; simp [hδ, smul_smul, mul_comm]

/-- The snake braiding `σ = a + b·e`. -/
def sigma (η : M) (ε : M →ₗ[R] R) (a b : R) : M →ₗ[R] M := a • LinearMap.id + b • eOp η ε

@[simp] theorem sigma_apply (η : M) (ε : M →ₗ[R] R) (a b : R) (x : M) :
    sigma η ε a b x = a • x + b • (ε x • η) := rfl

theorem sigma_eta (η : M) (ε : M →ₗ[R] R) (a b : R) {δ : R} (hδ : ε η = δ) :
    sigma η ε a b η = (a + b * δ) • η := by
  simp [hδ, add_smul, smul_smul]

theorem sigma_of_ker (η : M) (ε : M →ₗ[R] R) (a b : R) {x : M} (hx : ε x = 0) :
    sigma η ε a b x = a • x := by
  simp [hx]

/-- **The cup eigenspace is exactly the line `R·η`, at every rank.** -/
theorem mem_cupEigen_iff (η : M) (ε : M →ₗ[R] R) (a b : R) {δ : R} (hδ : ε η = δ)
    (hu : IsUnit δ) (hb : IsSMulRegular M b) (x : M) :
    sigma η ε a b x = (a + b * δ) • x ↔ x ∈ R ∙ η := by
  obtain ⟨u, rfl⟩ := hu
  rw [Submodule.mem_span_singleton]
  constructor
  · intro h
    have h' : b • (ε x • η) = b • ((u : R) • x) := by
      simp only [sigma_apply, add_smul, smul_smul] at h ⊢
      have := add_left_cancel h
      rw [this, mul_comm]
    have h2 := hb h'
    refine ⟨(↑u⁻¹ : R) * ε x, ?_⟩
    rw [← smul_smul, h2, smul_smul, Units.inv_mul, one_smul]
  · rintro ⟨r, rfl⟩
    simp only [sigma_apply, map_smul, hδ, smul_smul, ← add_smul]
    congr 1; ring

/-- **The other eigenspace is `ker ε`.** -/
theorem mem_otherEigen_iff (η : M) (ε : M →ₗ[R] R) (a b : R) {δ : R} (hδ : ε η = δ)
    (hu : IsUnit δ) (hb : IsSMulRegular M b) (x : M) :
    sigma η ε a b x = a • x ↔ ε x = 0 := by
  constructor
  · intro h
    simp only [sigma_apply] at h
    have h1 : b • (ε x • η) = b • (0 : M) := by
      rw [smul_zero]; exact (add_eq_left.mp h)
    have h2 := hb h1
    have h3 := congrArg ε h2
    simp only [map_smul, hδ, smul_eq_mul, map_zero] at h3
    exact (hu.mul_left_eq_zero).mp h3
  · exact sigma_of_ker η ε a b

/-- `M = R·η ⊕ ker ε` when the loop value is a unit. -/
theorem isCompl_span_ker (η : M) (ε : M →ₗ[R] R) {δ : R} (hδ : ε η = δ) (hu : IsUnit δ) :
    IsCompl (R ∙ η) (LinearMap.ker ε) := by
  obtain ⟨u, rfl⟩ := hu
  constructor
  · rw [Submodule.disjoint_def]
    intro x hx hk
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hx
    rw [LinearMap.mem_ker, map_smul, hδ, smul_eq_mul] at hk
    have : r = 0 := by
      have := congrArg (· * (↑u⁻¹ : R)) hk
      simpa [mul_assoc] using this
    simp [this]
  · rw [codisjoint_iff, eq_top_iff]
    intro x _
    have hx : x = ((↑u⁻¹ : R) * ε x) • η + (x - ((↑u⁻¹ : R) * ε x) • η) := by abel
    rw [hx]
    refine Submodule.add_mem_sup (Submodule.mem_span_singleton.mpr ⟨_, rfl⟩) ?_
    rw [LinearMap.mem_ker, map_sub, map_smul, hδ, smul_eq_mul]
    rw [mul_assoc, mul_comm (ε x), ← mul_assoc, Units.inv_mul, one_mul, sub_self]

/-- The cup line is free of rank one: `r ↦ r • η` is injective. -/
theorem smul_eta_injective (η : M) (ε : M →ₗ[R] R) {δ : R} (hδ : ε η = δ) (hu : IsUnit δ) :
    Function.Injective (fun r : R => r • η) := by
  intro r s h
  have := congrArg ε h
  simp only [map_smul, hδ, smul_eq_mul] at this
  exact hu.mul_left_injective this

/-- **`Vac(V)` is the quantum symmetric algebra of the snake braiding, at every rank.** The
relation space `range (σ − a)` of `T(V)/(im(σ − a))` is the cup line `R·η`. -/
theorem range_sigma_sub_eq_span (η : M) (ε : M →ₗ[R] R) (a b : R) {δ : R} (hδ : ε η = δ)
    (hu : IsUnit δ) (hbu : IsUnit b) :
    LinearMap.range (sigma η ε a b - a • LinearMap.id) = R ∙ η := by
  obtain ⟨u, rfl⟩ := hu
  obtain ⟨v, rfl⟩ := hbu
  apply le_antisymm
  · rintro _ ⟨x, rfl⟩
    rw [Submodule.mem_span_singleton]
    exact ⟨(v : R) * ε x, by simp [smul_smul]⟩
  · rw [Submodule.span_singleton_le_iff_mem]
    refine ⟨((↑v⁻¹ : R) * ↑u⁻¹) • η, ?_⟩
    simp only [LinearMap.sub_apply, sigma_apply, LinearMap.smul_apply, LinearMap.id_apply,
      add_sub_cancel_left, map_smul, hδ, smul_smul]
    have : (↑v⁻¹ : R) * ↑u⁻¹ * (↑v * ↑u) = 1 := by
      calc (↑v⁻¹ : R) * ↑u⁻¹ * (↑v * ↑u) = ((↑v⁻¹ : R) * ↑v) * ((↑u⁻¹ : R) * ↑u) := by ring
        _ = 1 := by rw [Units.inv_mul, Units.inv_mul, one_mul]
    rw [this, one_smul]

/-- **Equal relation spaces give equal ideals.** In any `R`-algebra `A` receiving `M`
(the degree-two part of `T(V)`), the two-sided ideal generated by the relation space
`range (σ − a)` equals the one generated by `η`. So `T(V)/(im(σ − a)) = T(V)/(η)`: the vacuum
algebra is the quantum symmetric algebra of `σ`. -/
theorem twoSidedIdeal_span_range_eq (η : M) (ε : M →ₗ[R] R) (a b : R) {δ : R} (hδ : ε η = δ)
    (hu : IsUnit δ) (hbu : IsUnit b) {A : Type*} [Ring A] [Algebra R A] (ι : M →ₗ[R] A) :
    TwoSidedIdeal.span (ι '' (LinearMap.range (sigma η ε a b - a • LinearMap.id) : Set M)) =
      TwoSidedIdeal.span {ι η} := by
  rw [range_sigma_sub_eq_span η ε a b hδ hu hbu]
  apply le_antisymm
  · rw [TwoSidedIdeal.span_le]
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 hx
    rw [map_smul, Algebra.smul_def]
    exact TwoSidedIdeal.mul_mem_left _ _ _ (TwoSidedIdeal.subset_span rfl)
  · apply TwoSidedIdeal.span_mono
    rintro _ rfl
    exact ⟨η, Submodule.mem_span_singleton_self η, rfl⟩

/-- `(n² − 1, 1) = (3, 1)` exactly at `n = 2`. -/
theorem multiplicity_three_one_iff (n : ℕ) : n ^ 2 - 1 = 3 ↔ n = 2 := by
  constructor
  · intro h
    have h4 : n ^ 2 = 4 := by omega
    have : n ≤ 2 := by nlinarith
    interval_cases n <;> simp_all
  · rintro rfl; rfl

/-- Classical count: the antisymmetric rank `C(n,2)` is one iff `n = 2`. -/
theorem choose_two_eq_one_iff (n : ℕ) : n.choose 2 = 1 ↔ n = 2 := by
  constructor
  · intro h
    rcases Nat.lt_or_ge n 3 with h3 | h3
    · interval_cases n <;> simp_all
    · have : 3 ≤ n.choose 2 := by
        calc 3 = (3 : ℕ).choose 2 := rfl
          _ ≤ n.choose 2 := Nat.choose_le_choose 2 h3
      omega
  · rintro rfl; rfl

/-- Classical count: for `n ≥ 3` the cup line is strictly smaller than the antisymmetric part. -/
theorem one_lt_choose_two {n : ℕ} (hn : 3 ≤ n) : 1 < n.choose 2 :=
  lt_of_lt_of_le (by decide : 1 < (3 : ℕ).choose 2) (Nat.choose_le_choose 2 hn)

/-- **Degree zero.** A ring with a surjective ring map onto `R` (for `Vac(V)`, the augmentation
onto its degree-zero part) passes left Noetherianity to `R`. The augmentation itself is `aug` below. -/
theorem isNoetherianRing_of_augmentation {A : Type*} [Ring A] [IsNoetherianRing A]
    (f : A →+* R) (hf : Function.Surjective f) : IsNoetherianRing R :=
  isNoetherianRing_of_surjective A R f hf


/-! ### The rank count and the augmentation -/

/-- **Rank count.** Over a nonzero commutative ring, if `M` is free of rank `n²` and `ker ε` is
free, then `ker ε` has rank `n² − 1` (and `R·η` rank one): the multiplicities are `(n² − 1, 1)`. -/
theorem finrank_ker_eq [Nontrivial R] (η : M) (ε : M →ₗ[R] R) {δ : R} (hδ : ε η = δ)
    (hu : IsUnit δ) {n : ℕ} (e : M ≃ₗ[R] (Fin (n ^ 2) → R))
    [Module.Free R (LinearMap.ker ε)] :
    Module.finrank R (LinearMap.ker ε) = n ^ 2 - 1 := by
  have hc := isCompl_span_ker η ε hδ hu
  -- `R ≃ R·η`
  have hinj : Function.Injective (LinearMap.toSpanSingleton R M η) :=
    smul_eta_injective η ε hδ hu
  let eη : R ≃ₗ[R] (R ∙ η) :=
    (LinearEquiv.ofInjective _ hinj).trans
      (LinearEquiv.ofEq _ _ (LinearMap.span_singleton_eq_range R M η).symm)
  haveI : Module.Free R (R ∙ η) := Module.Free.of_equiv eη
  haveI : Module.Finite R (R ∙ η) := Module.Finite.equiv eη
  haveI : Module.Finite R M := Module.Finite.equiv e.symm
  haveI : Module.Finite R (LinearMap.ker ε) :=
    Module.Finite.of_surjective (Submodule.linearProjOfIsCompl _ _ hc.symm)
      (Submodule.linearProjOfIsCompl_surjective _)
  have h1 : Module.finrank R (R ∙ η) = 1 := by
    rw [← eη.finrank_eq, Module.finrank_self]
  have hM : Module.finrank R M = n ^ 2 := by
    rw [e.finrank_eq, Module.finrank_fin_fun]
  have hsum : Module.finrank R ((R ∙ η) × LinearMap.ker ε) = Module.finrank R M :=
    (Submodule.prodEquivOfIsCompl _ _ hc).finrank_eq
  rw [Module.finrank_prod, h1, hM] at hsum
  omega

section Vac

open TensorProduct

variable {V : Type*} [AddCommGroup V] [Module R V]

/-- The image in `T(V)` of a degree-two tensor: `a ⊗ b ↦ ι a * ι b`. -/
noncomputable def cupMap : V ⊗[R] V →ₗ[R] TensorAlgebra R V :=
  TensorProduct.lift ((LinearMap.mul R (TensorAlgebra R V)).compl₁₂
    (TensorAlgebra.ι R) (TensorAlgebra.ι R))

/-- The vacuum algebra `Vac(V) = T(V)/(η)`. -/
abbrev VacAlg (η : V ⊗[R] V) : Type _ :=
  RingQuot (fun x y : TensorAlgebra R V => x = cupMap η ∧ y = 0)

theorem algebraMapInv_cupMap (η : V ⊗[R] V) :
    TensorAlgebra.algebraMapInv (cupMap η) = (0 : R) := by
  induction η using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [cupMap, TensorAlgebra.algebraMapInv]
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]

/-- **The augmentation** `Vac(V) → R` onto degree zero, a ring map. -/
noncomputable def aug (η : V ⊗[R] V) : VacAlg η →ₐ[R] R :=
  RingQuot.liftAlgHom R ⟨TensorAlgebra.algebraMapInv, by
    rintro _ _ ⟨rfl, rfl⟩; rw [algebraMapInv_cupMap, map_zero]⟩

/-- The augmentation is surjective (split by the scalars). -/
theorem aug_surjective (η : V ⊗[R] V) : Function.Surjective (aug η) :=
  fun r => ⟨algebraMap R _ r, (aug η).commutes r⟩

/-- **3(b) makes the scalar ring Noetherian.** -/
theorem isNoetherianRing_of_vac (η : V ⊗[R] V) [IsNoetherianRing (VacAlg η)] :
    IsNoetherianRing R :=
  isNoetherianRing_of_augmentation (aug η).toRingHom (aug_surjective η)

/-- **The proposition, items 1–5 together.** Only items 2 and 3 assume `δ` is a unit; items 1, 4
and 5 hold without it. Item 5 states the general fact (a left-Noetherian ring surjecting onto `R`)
and its instance at the augmentation of `Vac(V)`. -/
theorem cup_eigenspace_vacuum_algebra (η : V ⊗[R] V) (ε : V ⊗[R] V →ₗ[R] R) (a b : R) {δ : R}
    (hδ : ε η = δ) :
    -- item 1
    (eOp η ε ∘ₗ eOp η ε = δ • eOp η ε ∧ sigma η ε a b η = (a + b * δ) • η ∧
      ∀ x, ε x = 0 → sigma η ε a b x = a • x) ∧
    -- item 2 (needs `δ` a unit)
    (IsUnit δ →
      (IsSMulRegular (V ⊗[R] V) b →
        (∀ x, sigma η ε a b x = (a + b * δ) • x ↔ x ∈ (R ∙ η)) ∧
        (∀ x, sigma η ε a b x = a • x ↔ ε x = 0)) ∧
      IsCompl (R ∙ η) (LinearMap.ker ε) ∧ Function.Injective (fun r : R => r • η) ∧
      (∀ (n : ℕ) (_ : (V ⊗[R] V) ≃ₗ[R] (Fin (n ^ 2) → R)) (_ : Nontrivial R)
        (_ : Module.Free R (LinearMap.ker ε)), Module.finrank R (LinearMap.ker ε) = n ^ 2 - 1)) ∧
    (∀ n : ℕ, n ^ 2 - 1 = 3 ↔ n = 2) ∧
    -- item 3 (needs `δ` a unit)
    (IsUnit δ → IsUnit b → LinearMap.range (sigma η ε a b - a • LinearMap.id) = (R ∙ η) ∧
      TwoSidedIdeal.span (cupMap '' (LinearMap.range (sigma η ε a b - a • LinearMap.id) :
        Set (V ⊗[R] V))) = TwoSidedIdeal.span {cupMap η}) ∧
    -- item 4
    (∀ n : ℕ, n.choose 2 = 1 ↔ n = 2) ∧ (∀ n : ℕ, 3 ≤ n → 1 < n.choose 2) ∧
    -- item 5
    (∀ (A : Type*) [Ring A] [IsNoetherianRing A] (f : A →+* R), Function.Surjective f →
      IsNoetherianRing R) ∧
    (IsNoetherianRing (VacAlg η) → IsNoetherianRing R) := by
  refine ⟨⟨eOp_comp_eOp η ε hδ, sigma_eta η ε a b hδ, fun x hx => sigma_of_ker η ε a b hx⟩,
    fun hu => ⟨fun hb => ⟨mem_cupEigen_iff η ε a b hδ hu hb, mem_otherEigen_iff η ε a b hδ hu hb⟩,
      isCompl_span_ker η ε hδ hu, smul_eta_injective η ε hδ hu,
      fun n e _ _ => finrank_ker_eq η ε hδ hu e⟩,
    multiplicity_three_one_iff,
    fun hu hb => ⟨range_sigma_sub_eq_span η ε a b hδ hu hb,
      twoSidedIdeal_span_range_eq η ε a b hδ hu hb cupMap⟩,
    choose_two_eq_one_iff, fun n hn => one_lt_choose_two hn,
    fun A _ _ f hf => isNoetherianRing_of_augmentation f hf,
    fun h => isNoetherianRing_of_vac η⟩

end Vac

end CupEigenspace
