import MathlibExt.RigidDual.ExtVanishing
import Mathlib.RingTheory.TensorProduct.Free
import Mathlib.Algebra.Polynomial.Basis

/-!
# Modules over a line have projective dimension at most one

`M` is a module over `R[t]`, projective over the commutative ring `R`. The sequence
`0 → R[t] ⊗ M → R[t] ⊗ M → M → 0` with first map `t ⊗ 1 - 1 ⊗ t` is exact, and it is split over `R` by the divided
difference `t ^ n ⊗ m ↦ ∑ t ^ i ⊗ t ^ (n - 1 - i) m`. It follows that the kernel of a surjection from a projective
`R[t]`-module to `M` is projective (`ker_projective_line`), and that `Extⁱ (M, Omega R[t] L) = 0` for `i ≥ 2`, for every
algebra `L` over `R[t]` that is projective as a module and every left `L`-module `M` that is projective over `R`
(`ext_omega_eq_zero_line`).
-/

set_option autoImplicit false

open TensorProduct Polynomial CategoryTheory Abelian

noncomputable section

namespace MathlibExt.RigidDual

universe u w

section Line

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Module R[X] M] [IsScalarTower R R[X] M]

variable (R M) in
/-- The action of `t` as a map over `R`. -/
def lineAct : M →ₗ[R] M := Algebra.lsmul R R M (X : R[X])

variable (R M) in
/-- `t ⊗ 1 - 1 ⊗ t`. -/
def lineDiff : R[X] ⊗[R] M →ₗ[R[X]] R[X] ⊗[R] M :=
  LinearMap.lsmul R[X] _ (X : R[X]) - (lineAct R M).baseChange R[X]

variable (R M) in
/-- `p ⊗ m ↦ p m`. -/
def lineEval : R[X] ⊗[R] M →ₗ[R[X]] M :=
  AlgebraTensorModule.lift (LinearMap.toSpanSingleton R[X] (M →ₗ[R] M) LinearMap.id)

variable (R M) in
/-- The divided difference. -/
def lineDiv : R[X] ⊗[R] M →ₗ[R] R[X] ⊗[R] M :=
  TensorProduct.lift ((basisMonomials R).constr R fun n =>
    ∑ i ∈ Finset.range n, TensorProduct.mk R R[X] M (X ^ i) ∘ₗ lineAct R M ^ (n - 1 - i))

theorem lineAct_pow (n : ℕ) (m : M) : (lineAct R M ^ n) m = (X ^ n : R[X]) • m := by
  induction n with
  | zero => rw [pow_zero, pow_zero, one_smul]; rfl
  | succ n ih => rw [pow_succ', pow_succ', Module.End.mul_apply, ih, mul_smul]; rfl

theorem lineDiv_X_pow (n : ℕ) (m : M) :
    lineDiv R M ((X ^ n : R[X]) ⊗ₜ m) = ∑ i ∈ Finset.range n, (X ^ i : R[X]) ⊗ₜ[R] ((X ^ (n - 1 - i) : R[X]) • m) := by
  have h : (basisMonomials R).constr R (fun n => ∑ i ∈ Finset.range n, TensorProduct.mk R R[X] M (X ^ i) ∘ₗ
      lineAct R M ^ (n - 1 - i)) (X ^ n : R[X]) =
      ∑ i ∈ Finset.range n, TensorProduct.mk R R[X] M (X ^ i) ∘ₗ lineAct R M ^ (n - 1 - i) := by
    rw [← monomial_one_right_eq_X_pow, ← congrFun (coe_basisMonomials (R := R)) n]
    exact (basisMonomials R).constr_basis R _ n
  rw [lineDiv, TensorProduct.lift.tmul, h, LinearMap.sum_apply]
  exact Finset.sum_congr rfl fun i _ => by rw [LinearMap.comp_apply, lineAct_pow]; rfl

theorem lineDiff_X_pow (n : ℕ) (m : M) : lineDiff R M ((X ^ n : R[X]) ⊗ₜ m) =
    (X ^ (n + 1) : R[X]) ⊗ₜ m - (X ^ n : R[X]) ⊗ₜ ((X : R[X]) • m) := by
  rw [lineDiff, LinearMap.sub_apply, LinearMap.lsmul_apply, smul_tmul', smul_eq_mul, ← pow_succ']; rfl

theorem lineEval_tmul (p : R[X]) (m : M) : lineEval R M (p ⊗ₜ m) = p • m := rfl

omit [Module R[X] M] [IsScalarTower R R[X] M] in
theorem line_induction {P : R[X] ⊗[R] M → Prop} (h : ∀ n m, P ((X ^ n : R[X]) ⊗ₜ m)) (h0 : P 0)
    (hadd : ∀ z z', P z → P z' → P (z + z')) (z : R[X] ⊗[R] M) : P z := by
  induction z with
  | add z z' hz hz' => exact hadd z z' hz hz'
  | tmul p m =>
    induction p using Polynomial.induction_on' with
    | add p q hp hq => rw [add_tmul]; exact hadd _ _ hp hq
    | monomial n r => rw [← C_mul_X_pow_eq_monomial, ← smul_eq_C_mul, smul_tmul]; exact h n (r • m)

/-- The divided difference inverts the first map. -/
theorem lineDiv_lineDiff (z : R[X] ⊗[R] M) : lineDiv R M (lineDiff R M z) = z := by
  induction z using line_induction with
  | h0 => rw [map_zero, map_zero]
  | hadd z z' hz hz' => rw [map_add, map_add, hz, hz']
  | h n m =>
    rw [lineDiff_X_pow, map_sub, lineDiv_X_pow, lineDiv_X_pow, Finset.sum_range_succ, add_sub_right_comm]
    have : ∑ i ∈ Finset.range n, (X ^ i : R[X]) ⊗ₜ[R] ((X ^ (n + 1 - 1 - i) : R[X]) • m) =
        ∑ i ∈ Finset.range n, (X ^ i : R[X]) ⊗ₜ[R] ((X ^ (n - 1 - i) : R[X]) • (X : R[X]) • m) :=
      Finset.sum_congr rfl fun i hi => by
        have := Finset.mem_range.1 hi
        rw [smul_smul, ← pow_succ, show n - 1 - i + 1 = n + 1 - 1 - i by omega]
    rw [this, sub_self, zero_add, show n + 1 - 1 - n = 0 by omega, pow_zero, one_smul]

/-- The first map inverts the divided difference on the kernel of the second. -/
theorem lineDiff_lineDiv (z : R[X] ⊗[R] M) : lineDiff R M (lineDiv R M z) = z - 1 ⊗ₜ lineEval R M z := by
  induction z using line_induction with
  | h0 => rw [map_zero, map_zero, map_zero, tmul_zero, sub_zero]
  | hadd z z' hz hz' => rw [map_add, map_add, hz, hz', map_add, tmul_add]; abel
  | h n m =>
    rw [lineDiv_X_pow, map_sum, lineEval_tmul]
    have h := Finset.sum_range_sub (fun i => (X ^ i : R[X]) ⊗ₜ[R] ((X ^ (n - i) : R[X]) • m)) n
    rw [Nat.sub_self, Nat.sub_zero, pow_zero, one_smul] at h
    rw [← h]
    refine Finset.sum_congr rfl fun i hi => ?_
    have := Finset.mem_range.1 hi
    rw [lineDiff_X_pow, smul_smul, ← pow_succ', show n - 1 - i + 1 = n - i by omega,
      show n - (i + 1) = n - 1 - i by omega]

theorem lineEval_lineDiff (z : R[X] ⊗[R] M) : lineEval R M (lineDiff R M z) = 0 := by
  induction z using line_induction with
  | h0 => rw [map_zero, map_zero]
  | hadd z z' hz hz' => rw [map_add, map_add, hz, hz', add_zero]
  | h n m => rw [lineDiff_X_pow, map_sub, lineEval_tmul, lineEval_tmul, smul_smul, ← pow_succ, sub_self]

/-- **The kernel of a surjection from a projective module over `R[t]`** to a module that is projective over `R` is
projective. -/
theorem ker_projective_line {F : Type*} [AddCommGroup F] [Module R[X] F] [Module.Projective R[X] F]
    [Module.Projective R M] (π : F →ₗ[R[X]] M) (hπ : Function.Surjective π) :
    Module.Projective R[X] (LinearMap.ker π) := by
  have hε : Function.Surjective (lineEval R M) := fun m => ⟨1 ⊗ₜ m, one_smul _ m⟩
  obtain ⟨θ, hθ⟩ := Module.projective_lifting_property (lineEval R M) π hε
  obtain ⟨l, hl⟩ := Module.projective_lifting_property π (lineEval R M) hπ
  have h1 : ∀ x, lineEval R M (θ x) = π x := LinearMap.congr_fun hθ
  have h2 : ∀ z, π (l z) = lineEval R M z := LinearMap.congr_fun hl
  have h3 : ∀ x : LinearMap.ker π, lineDiff R M (lineDiv R M (θ x)) = θ x := fun x => by
    rw [lineDiff_lineDiv, h1, LinearMap.mem_ker.1 x.2, tmul_zero, sub_zero]
  have inj : Function.Injective (lineDiff R M) := Function.LeftInverse.injective lineDiv_lineDiff
  let g : LinearMap.ker π →ₗ[R[X]] R[X] ⊗[R] M :=
    { toFun := fun x => lineDiv R M (θ x)
      map_add' := fun x y => by rw [Submodule.coe_add, map_add, map_add]
      map_smul' := fun p x => inj (by
        rw [RingHom.id_apply, map_smul, h3, h3, Submodule.coe_smul, map_smul]) }
  let a : F →ₗ[R[X]] LinearMap.ker π := LinearMap.codRestrict _ (LinearMap.id - l ∘ₗ θ) fun x => by
    rw [LinearMap.mem_ker, LinearMap.sub_apply, map_sub, LinearMap.id_apply, LinearMap.comp_apply, h2, h1, sub_self]
  let b : R[X] ⊗[R] M →ₗ[R[X]] LinearMap.ker π := LinearMap.codRestrict _ (l ∘ₗ lineDiff R M) fun z => by
    rw [LinearMap.mem_ker, LinearMap.comp_apply, h2, lineEval_lineDiff]
  refine Module.Projective.of_split ((LinearMap.ker π).subtype.prod g) (a.coprod b)
    (LinearMap.ext fun x => Subtype.ext ?_)
  change ((x : F) - l (θ x)) + l (lineDiff R M (lineDiv R M (θ x))) = x
  rw [h3, sub_add_cancel]

end Line

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R[X] L] [HasExt.{w} (ModuleCat.{u} L)]

/-- **Ext into the dual over a line vanishes from degree two on**, on every module that is projective over `R`. -/
theorem ext_omega_eq_zero_line [Module.Projective R[X] L] (M : Type u) [AddCommGroup M] [Module R M]
    [Module R[X] M] [IsScalarTower R R[X] M] [Module L M] [IsScalarTower R[X] L M] [Module.Projective R M] (i : ℕ)
    (x : Ext (ModuleCat.of L M) (ModuleCat.of L (Omega R[X] L)) (i + 2)) : x = 0 := by
  let π : (M →₀ L) →ₗ[L] M := Finsupp.linearCombination L id
  have hπ : Function.Surjective π := Finsupp.linearCombination_id_surjective L M
  let S : ShortComplex (ModuleCat.{u} L) := ShortComplex.mk (X₁ := ModuleCat.of L (LinearMap.ker π))
    (X₂ := ModuleCat.of L (M →₀ L)) (X₃ := ModuleCat.of L M) (ModuleCat.ofHom (LinearMap.ker π).subtype)
    (ModuleCat.ofHom π) (ModuleCat.hom_ext (LinearMap.ext fun y : LinearMap.ker π => y.2))
  have hS : S.ShortExact :=
    { exact := (ShortComplex.moduleCat_exact_iff S).2 fun y hy => ⟨⟨y, hy⟩, rfl⟩
      mono_f := (ModuleCat.mono_iff_injective _).2 Subtype.val_injective
      epi_g := (ModuleCat.epi_iff_surjective _).2 hπ }
  haveI : Projective S.X₂ := ModuleCat.projective_of_free (Finsupp.basisSingleOne (R := L) (ι := M))
  haveI : Module.Projective R[X] (M →₀ L) := finsupp_projective M
  haveI : Module.Projective R[X] (LinearMap.ker π) := ker_projective_line (π.restrictScalars R[X]) hπ
  obtain ⟨x₁, rfl⟩ := Ext.contravariant_sequence_exact₃ hS _ x (Ext.eq_zero_of_projective _) (n₀ := i + 1) (by omega)
  rw [ext_omega_eq_zero (R := R[X]) i (LinearMap.ker π) x₁, Ext.comp_zero]

end MathlibExt.RigidDual
