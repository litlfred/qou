import QOU.Confinement.RankGroupLieEnd
import QOU.Confinement.RankGroupLieCharTwo
import QOU.Confinement.LieRankEquiv
import MathlibExt.LieRankBaseChange

/-!
# `rank G = rank Lie G` for the compact special unitary groups

Let `L/K` be a quadratic extension, `L = K ⊕ K ω`, with Galois involution `σ` (`σ ω = −ω`), and
let `V` be an `L`-space with basis `b`. The hermitian adjoint `A†` of `A ∈ End_L(V)` in `b` has
coordinates `(A†)ᵢⱼ = σ(Aⱼᵢ)`. The compact special unitary Lie algebra
`𝔰𝔲(V) = {A : A† = −A, tr A = 0}` is a `K`-form of `𝔰𝔩(V)`:

* `baseChangeEquiv : L ⊗[K] 𝔰𝔲(V) ≃ₗ⁅L⁆ 𝔰𝔩(V)`, `a ⊗ x ↦ a x`, with inverse
  `A ↦ 1 ⊗ (A − A†)/2 + ω ⊗ (A + A†)/(2ω)`.
* `rank_su`: `rank 𝔰𝔲(V) = dim V − 1`, from `LieAlgebra.rank_baseChange`.
* `suToral`: the Lie algebra of the diagonal unitary torus, `diag(q₁ω, …, qₙω)` with
  `Σ qᵢ = 0`, of dimension `dim V − 1`.
* `rankGroupEqRankLie_su`: T4 for the compact `SU(V)`.

For `K = ℚ`, `L = ℚ(i)` and `dim V = 3` this is the rational compact `SU(3)`.

The adjoint is written with basis coordinates (`Basis.constr`), with no matrices.

Tier: proved.
-/

open Module LieAlgebra TensorProduct
open QOU.Atomicity.LieRankSlEnd QOU.Atomicity.RankGroupLieEnd

namespace QOU.Atomicity.RankGroupLieCompactSU

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

variable {K L : Type u} [Field K] [Field L] [Algebra K L] (σ : L ≃ₐ[K] L)
variable {V : Type u} [AddCommGroup V] [Module L V]
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι L V)

/-- The hermitian adjoint in the basis `b`: `(A†)ᵢⱼ = σ(Aⱼᵢ)`. -/
noncomputable def dagger (A : Module.End L V) : Module.End L V :=
  b.constr L fun j => ∑ i, σ (b.coord j (A (b i))) • b i

theorem coord_dagger (A : Module.End L V) (i j : ι) :
    b.coord i (dagger σ b A (b j)) = σ (b.coord j (A (b i))) := by
  simp only [dagger, Basis.constr_basis, map_sum, map_smul, Basis.coord_apply, Basis.repr_self,
    smul_eq_mul, Finsupp.single_apply]
  rw [Finset.sum_eq_single i (fun k _ hk => by simp [hk]) (by simp)]
  simp

omit [Fintype ι] [DecidableEq ι] in
theorem ext_coord {A B : Module.End L V} (h : ∀ i j, b.coord i (A (b j)) = b.coord i (B (b j))) :
    A = B :=
  b.ext fun j => b.ext_elem fun i => h i j

variable (hσ : ∀ z, σ (σ z) = z)
include hσ

theorem dagger_dagger (A : Module.End L V) : dagger σ b (dagger σ b A) = A :=
  ext_coord b fun i j => by rw [coord_dagger, coord_dagger, hσ]

omit hσ in
theorem dagger_add (A B : Module.End L V) :
    dagger σ b (A + B) = dagger σ b A + dagger σ b B :=
  ext_coord b fun i j => by
    simp only [LinearMap.add_apply, map_add, coord_dagger]

omit hσ in
theorem dagger_smul (c : L) (A : Module.End L V) :
    dagger σ b (c • A) = σ c • dagger σ b A :=
  ext_coord b fun i j => by
    simp only [LinearMap.smul_apply, map_smul, coord_dagger, smul_eq_mul, map_mul]

omit hσ in
theorem dagger_neg (A : Module.End L V) : dagger σ b (-A) = -dagger σ b A := by
  rw [← neg_one_smul L A, dagger_smul, map_neg, map_one, neg_one_smul]

omit hσ in
theorem dagger_sub (A B : Module.End L V) :
    dagger σ b (A - B) = dagger σ b A - dagger σ b B := by
  rw [sub_eq_add_neg, dagger_add, dagger_neg, ← sub_eq_add_neg]

omit hσ in
theorem dagger_mul (A B : Module.End L V) :
    dagger σ b (A * B) = dagger σ b B * dagger σ b A :=
  ext_coord b fun i j => by
    rw [coord_dagger, RankGroupLieCharTwo.coord_mul_basis, RankGroupLieCharTwo.coord_mul_basis,
      map_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [coord_dagger, coord_dagger, map_mul, mul_comm]

omit hσ in
theorem trace_dagger (A : Module.End L V) :
    LinearMap.trace L V (dagger σ b A) = σ (LinearMap.trace L V A) := by
  rw [RankGroupLieCharTwo.trace_eq_sum_coord b, RankGroupLieCharTwo.trace_eq_sum_coord b,
    map_sum]
  exact Finset.sum_congr rfl fun i _ => coord_dagger σ b A i i

variable [Module K V] [IsScalarTower K L V]

omit hσ in
theorem smul_eq_algebraMap_smul (c : K) (A : Module.End L V) :
    c • A = algebraMap K L c • A :=
  LinearMap.ext fun v => by
    simp only [LinearMap.smul_apply, algebraMap_smul]

omit hσ in
/-- **The compact special unitary Lie algebra** `𝔰𝔲(V) = {A : A† = −A, tr A = 0}`, a Lie algebra
over `K`. -/
def su : LieSubalgebra K (Module.End L V) where
  carrier := {A | dagger σ b A = -A ∧ LinearMap.trace L V A = 0}
  add_mem' := by
    rintro A B ⟨hA, tA⟩ ⟨hB, tB⟩
    exact ⟨by rw [dagger_add, hA, hB, neg_add], by rw [map_add, tA, tB, add_zero]⟩
  zero_mem' := ⟨by rw [← zero_smul L (0 : Module.End L V), dagger_smul, map_zero, zero_smul,
    zero_smul, neg_zero], map_zero _⟩
  smul_mem' := by
    rintro c A ⟨hA, tA⟩
    refine ⟨?_, ?_⟩
    · rw [smul_eq_algebraMap_smul, dagger_smul, AlgEquiv.commutes, hA, smul_neg]
    · rw [smul_eq_algebraMap_smul, map_smul, tA, smul_zero]
  lie_mem' := by
    rintro A B ⟨hA, tA⟩ ⟨hB, tB⟩
    refine ⟨?_, ?_⟩
    · rw [Ring.lie_def, dagger_sub, dagger_mul, dagger_mul, hA, hB]
      noncomm_ring
    · rw [Ring.lie_def, map_sub, LinearMap.trace_mul_comm, sub_self]

omit hσ in
instance instFiniteSu [Module.Finite K L] [Module.Finite L V] : Module.Finite K (su σ b) := by
  haveI : Module.Finite K (Module.End L V) := Module.Finite.trans L _
  exact Module.Finite.of_injective (su σ b).toSubmodule.subtype Subtype.val_injective

omit hσ in
theorem mem_su {A : Module.End L V} :
    A ∈ su σ b ↔ dagger σ b A = -A ∧ LinearMap.trace L V A = 0 := Iff.rfl


omit hσ in
/-- `a ⊗ x ↦ a x`, as an `L`-linear map. -/
noncomputable def phiLin : L ⊗[K] su σ b →ₗ[L] Module.End L V :=
  (su σ b).toSubmodule.subtype.liftBaseChange L

omit hσ in
@[simp] theorem phiLin_tmul (a : L) (x : su σ b) : phiLin σ b (a ⊗ₜ x) = a • (x : Module.End L V) :=
  rfl

omit hσ in
theorem phiLin_lie (s t : L ⊗[K] su σ b) :
    phiLin σ b ⁅s, t⁆ = ⁅phiLin σ b s, phiLin σ b t⁆ := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | add s s' hs hs' => rw [add_lie, map_add, hs, hs', map_add, add_lie]
  | tmul a x =>
    induction t using TensorProduct.induction_on with
    | zero => erw [lie_zero, map_zero]
    | add t t' ht ht' =>
      have := lie_add (a ⊗ₜ[K] x) t t'
      erw [this, map_add, ht, ht', map_add, lie_add]
    | tmul c y =>
      rw [LieAlgebra.ExtendScalars.bracket_tmul, phiLin_tmul, phiLin_tmul, phiLin_tmul,
        LieSubalgebra.coe_bracket, smul_lie, lie_smul, smul_smul]

omit hσ in
theorem phiLin_mem_sl (t : L ⊗[K] su σ b) : phiLin σ b t ∈ slEnd L V := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | add s t hs ht => rw [map_add]; exact add_mem hs ht
  | tmul a x =>
    rw [phiLin_tmul]
    exact (slEnd L V).smul_mem a (mem_slEnd.mpr x.2.2)

omit hσ in
/-- `a ⊗ x ↦ a x`, as a Lie algebra map `L ⊗[K] 𝔰𝔲(V) → 𝔰𝔩(V)`. -/
noncomputable def phi : L ⊗[K] su σ b →ₗ⁅L⁆ slEnd L V where
  toFun t := ⟨phiLin σ b t, phiLin_mem_sl σ b t⟩
  map_add' s t := Subtype.ext (map_add _ s t)
  map_smul' c t := Subtype.ext (map_smul _ c t)
  map_lie' {s t} := Subtype.ext (phiLin_lie σ b s t)


section Form

variable (ω : L) (hω : σ ω = -ω)

omit hσ in
include hω in
theorem sigma_inv_two_mul (c : L) (hc : σ c = c) : σ ((2 * ω)⁻¹ * c) = -((2 * ω)⁻¹ * c) := by
  rw [map_mul, map_inv₀, map_mul, hω, hc, map_ofNat, mul_neg, inv_neg, neg_mul]

omit hσ in
theorem sigma_inv_two : σ (2⁻¹ : L) = 2⁻¹ := by rw [map_inv₀, map_ofNat]

variable (hspan : ∀ z : L, ∃ p q : K, z = algebraMap K L p + algebraMap K L q * ω)

omit hσ in
include hspan in
/-- Every element of `L ⊗[K] 𝔰𝔲(V)` is `1 ⊗ x + ω ⊗ y`. -/
theorem exists_decomp (t : L ⊗[K] su σ b) : ∃ x y : su σ b, t = 1 ⊗ₜ x + ω ⊗ₜ y := by
  induction t using TensorProduct.induction_on with
  | zero => exact ⟨0, 0, by simp⟩
  | add s t hs ht =>
    obtain ⟨x, y, rfl⟩ := hs
    obtain ⟨x', y', rfl⟩ := ht
    exact ⟨x + x', y + y', by simp only [TensorProduct.tmul_add]; abel⟩
  | tmul a z =>
    obtain ⟨p, q, rfl⟩ := hspan a
    refine ⟨p • z, q • z, ?_⟩
    have e1 : (algebraMap K L p) ⊗ₜ[K] z = (1 : L) ⊗ₜ (p • z) := by
      rw [Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul]
    have e2 : (algebraMap K L q * ω) ⊗ₜ[K] z = ω ⊗ₜ (q • z) := by
      rw [← Algebra.smul_def, TensorProduct.smul_tmul]
    rw [TensorProduct.add_tmul, e1, e2]

omit hσ in
include hω hspan in
theorem phi_injective (hω0 : ω ≠ 0) (h2 : (2 : L) ≠ 0) : Function.Injective (phi σ b) := by
  suffices Function.Injective ((phi σ b : L ⊗[K] su σ b →ₗ[L] slEnd L V)) from this
  refine (injective_iff_map_eq_zero _).mpr fun t ht => ?_
  obtain ⟨x, y, rfl⟩ := exists_decomp σ b ω hspan t
  have h0 : (x : Module.End L V) + ω • (y : Module.End L V) = 0 := by
    have := congrArg Subtype.val ht
    simpa [phi] using this
  have hd := congrArg (dagger σ b) h0
  rw [dagger_add, dagger_smul, x.2.1, y.2.1, hω, neg_smul, smul_neg, neg_neg] at hd
  have hd0 : dagger σ b 0 = 0 := by
    rw [← zero_smul L (0 : Module.End L V), dagger_smul, map_zero, zero_smul, zero_smul]
  rw [hd0] at hd
  have hy : (2 * ω) • (y : Module.End L V) = 0 := by
    rw [mul_smul, two_smul]
    calc ω • (y : Module.End L V) + ω • (y : Module.End L V)
        = ((x : Module.End L V) + ω • y) + (-(x : Module.End L V) + ω • y) := by abel
      _ = 0 := by rw [h0, hd, add_zero]
  have hy0 : y = 0 := Subtype.ext ((smul_eq_zero.mp hy).resolve_left (mul_ne_zero h2 hω0))
  have hx0 : x = 0 := by
    apply Subtype.ext
    simpa [hy0] using h0
  simp [hx0, hy0]

include hω in
theorem phi_surjective (hω0 : ω ≠ 0) (h2 : (2 : L) ≠ 0) : Function.Surjective (phi σ b) := by
  rintro ⟨A, hA⟩
  have tA : LinearMap.trace L V A = 0 := mem_slEnd.mp hA
  have tD : LinearMap.trace L V (dagger σ b A) = 0 := by rw [trace_dagger, tA, map_zero]
  let x : su σ b := ⟨(2⁻¹ : L) • (A - dagger σ b A), by
    refine ⟨?_, ?_⟩
    · rw [dagger_smul, dagger_sub, dagger_dagger σ b hσ, sigma_inv_two, ← smul_neg, neg_sub]
    · rw [map_smul, map_sub, tA, tD, sub_zero, smul_zero]⟩
  let y : su σ b := ⟨(2 * ω)⁻¹ • (A + dagger σ b A), by
    refine ⟨?_, ?_⟩
    · rw [dagger_smul, dagger_add, dagger_dagger σ b hσ, add_comm (dagger σ b A),
        show σ (2 * ω)⁻¹ = -(2 * ω)⁻¹ by
          simpa using sigma_inv_two_mul σ ω hω 1 (map_one σ), neg_smul]
    · rw [map_smul, map_add, tA, tD, add_zero, smul_zero]⟩
  refine ⟨1 ⊗ₜ x + ω ⊗ₜ y, Subtype.ext ?_⟩
  change phiLin σ b (1 ⊗ₜ x + ω ⊗ₜ y) = A
  rw [map_add, phiLin_tmul, phiLin_tmul, one_smul]
  change (2⁻¹ : L) • (A - dagger σ b A) + ω • (2 * ω)⁻¹ • (A + dagger σ b A) = A
  rw [smul_smul, mul_inv_rev, ← mul_assoc, mul_inv_cancel₀ hω0, one_mul, ← smul_add,
    show A - dagger σ b A + (A + dagger σ b A) = (2 : L) • A by rw [two_smul]; abel,
    smul_smul, inv_mul_cancel₀ h2, one_smul]

/-- **`L ⊗[K] 𝔰𝔲(V) ≅ 𝔰𝔩(V)`**: `𝔰𝔲(V)` is a `K`-form of `𝔰𝔩(V)`. -/
noncomputable def baseChangeEquiv (hω0 : ω ≠ 0) (h2 : (2 : L) ≠ 0) :
    L ⊗[K] su σ b ≃ₗ⁅L⁆ slEnd L V :=
  LieEquiv.ofBijective (phi σ b)
    ⟨phi_injective σ b ω hω hspan hω0 h2, phi_surjective σ b hσ ω hω hω0 h2⟩

omit hσ in
include hspan in
theorem finite_of_span : Module.Finite K L := by
  let f : (Fin 2 → K) →ₗ[K] L :=
    (LinearMap.proj 0).smulRight (1 : L) + (LinearMap.proj 1).smulRight ω
  refine Module.Finite.of_surjective f fun z => ?_
  obtain ⟨p, q, rfl⟩ := hspan z
  refine ⟨fun i => if i = 0 then p else q, ?_⟩
  change p • (1 : L) + q • ω = _
  rw [Algebra.smul_def, Algebra.smul_def, mul_one]

include hω hspan in
/-- **`rank 𝔰𝔲(V) = dim V − 1`** over an infinite field `K` with `2 ≠ 0`. -/
theorem rank_su [Infinite K] [Module.Finite K L] [Module.Finite L V] [Nontrivial V]
    (hω0 : ω ≠ 0) (h2 : (2 : L) ≠ 0) :
    rank K (su σ b) = finrank L V - 1 := by
  haveI : Infinite L := Infinite.of_injective _ (algebraMap K L).injective
  rw [← rank_baseChange K L (su σ b) (algebraMap K L).injective,
    LieRank.rank_eq_of_equiv (baseChangeEquiv σ b hσ ω hω hspan hω0 h2),
    rank_slEnd_of_infinite h2]


omit hσ in
variable (K) in
/-- `q ↦ (qᵢ ω)ᵢ`. -/
noncomputable def omegaLin : (ι → K) →ₗ[K] (ι → L) where
  toFun q i := algebraMap K L (q i) * ω
  map_add' q r := by funext i; simp [add_mul]
  map_smul' c q := by funext i; simp [Algebra.smul_def, mul_assoc]

omit hσ [Fintype ι] [DecidableEq ι] in
theorem omegaLin_injective (hω0 : ω ≠ 0) : Function.Injective (omegaLin K (ι := ι) ω) := by
  intro q r h
  funext i
  have := congrFun h i
  simp only [omegaLin, LinearMap.coe_mk, AddHom.coe_mk] at this
  exact (algebraMap K L).injective (mul_right_cancel₀ hω0 this)

omit hσ in
variable (K) in
/-- `q ↦ diag(q₁ ω, …, qₙ ω)`, a `K`-linear map into `End_L(V)`. -/
noncomputable def toralLin : (ι → K) →ₗ[K] Module.End L V :=
  (diagLin b).restrictScalars K ∘ₗ omegaLin K ω

omit hσ in
variable (K) in
/-- **The Lie algebra of the diagonal unitary torus**: `diag(q₁ω, …, qₙω)` with `Σ qᵢ = 0`. -/
noncomputable def suToral : Submodule K (Module.End L V) :=
  (LinearMap.ker (sumMap ι K)).map (toralLin K b ω)

omit hσ in
include hω in
theorem suToral_le_su [Module.Finite L V] : suToral K b ω ≤ (su σ b).toSubmodule := by
  rintro _ ⟨q, hq, rfl⟩
  have hq' : ∑ i, q i = 0 := by simpa [sumMap] using hq
  refine ⟨?_, ?_⟩
  · refine ext_coord b fun i j => ?_
    simp only [toralLin, LinearMap.coe_comp, LinearMap.coe_restrictScalars, Function.comp_apply,
      coord_dagger, LinearMap.neg_apply, map_neg]
    change σ (b.coord j (diagEnd b _ (b i))) = -b.coord i (diagEnd b _ (b j))
    simp only [diagEnd_basis, LinearMap.map_smul, Basis.coord_apply, Basis.repr_self, smul_eq_mul,
      Finsupp.single_apply]
    by_cases hij : i = j
    · subst hij
      simp [omegaLin, map_mul, hω]
    · simp [hij, Ne.symm hij]
  · change LinearMap.trace L V (diagEnd b _) = 0
    rw [trace_diagEnd]
    simp only [omegaLin, LinearMap.coe_mk, AddHom.coe_mk, ← Finset.sum_mul, ← map_sum, hq',
      map_zero, zero_mul]

omit hσ in
theorem finrank_suToral [Nonempty ι] (hω0 : ω ≠ 0) :
    finrank K (suToral K b ω) = Fintype.card ι - 1 := by
  have hinj : Function.Injective (toralLin K b ω) :=
    (diagLin_injective b).comp (omegaLin_injective (K := K) ω hω0)
  rw [suToral, ← (Submodule.equivMapOfInjective _ hinj _).finrank_eq, finrank_ker_sumMap]

/-- **The compact special unitary group** `SU(V) = {u : u† u = 1, det u = 1}`. -/
def SU : Subgroup (Module.End L V)ˣ where
  carrier := {u | dagger σ b (u : Module.End L V) * u = 1 ∧ LinearMap.det (u : Module.End L V) = 1}
  one_mem' := by
    refine ⟨?_, by simp⟩
    have h1 : dagger σ b (1 : Module.End L V) = 1 :=
      ext_coord b fun i j => by
        rw [coord_dagger]
        simp only [Module.End.one_apply, Basis.coord_apply, Basis.repr_self,
          Finsupp.single_apply]
        by_cases hij : i = j
        · subst hij; simp
        · simp [hij, Ne.symm hij]
    simp [h1]
  mul_mem' := by
    rintro u v ⟨hu, du⟩ ⟨hv, dv⟩
    refine ⟨?_, by simp [du, dv]⟩
    simp only [Units.val_mul, dagger_mul]
    rw [mul_assoc, ← mul_assoc (dagger σ b (u : Module.End L V)), hu, one_mul, hv]
  inv_mem' := by
    rintro u ⟨hu, du⟩
    have hinv : ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) = dagger σ b u :=
      Units.inv_eq_of_mul_eq_one_left hu
    refine ⟨?_, ?_⟩
    · rw [hinv, dagger_dagger σ b hσ]
      calc (u : Module.End L V) * dagger σ b u
          = (u : Module.End L V) * ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V) := by rw [hinv]
        _ = 1 := Units.mul_inv u
    · have := map_mul LinearMap.det (u : Module.End L V)
        ((u⁻¹ : (Module.End L V)ˣ) : Module.End L V)
      rw [Units.mul_inv, map_one, du, one_mul] at this
      exact this.symm

/-- Rank datum of `SU(V)`: the dimension of the Lie algebra of the diagonal unitary torus. -/
noncomputable def suGroupRank : AlgebraicGroupRank (SU σ b hσ) :=
  ⟨finrank K (suToral K b ω)⟩

include hω hspan in
/-- **T4 for the compact `SU(V)`** (infinite `K`, `2 ≠ 0`). -/
theorem rankGroupEqRankLie_su [Infinite K] [Module.Finite K L] [Module.Finite L V] [Nonempty ι]
    [Nontrivial V] (hω0 : ω ≠ 0) (h2 : (2 : L) ≠ 0) :
    @RankGroupEqRankLie K (su σ b) (SU σ b hσ) _ _ _ _ _ _ (suGroupRank σ b hσ ω) := by
  refine @RankGroupEqRankLie.mk K (su σ b) (SU σ b hσ) _ _ _ _ _ _ (suGroupRank σ b hσ ω) ?_
  change finrank K (suToral K b ω) = _
  rw [finrank_suToral (K := K) (b := b) (hω0 := hω0), rank_su σ b hσ ω hω hspan hω0 h2, Module.finrank_eq_card_basis b]


end Form


end QOU.Atomicity.RankGroupLieCompactSU
