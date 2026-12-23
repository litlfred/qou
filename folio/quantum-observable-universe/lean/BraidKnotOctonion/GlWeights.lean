import BraidKnotOctonion.MatrixQuantumModule
import MathlibExt.WeightProjections
import Mathlib.LinearAlgebra.Dual.Lemmas
import MathlibExt.Sl2WeightDecomposition

/-!
# Every finite-dimensional module of `𝔤𝔩_{m+1}` is a weight module of `𝔰𝔩_{m+1}`

`exists_qwt`: let operators `x_{ab}` on a finite-dimensional vector space `V` satisfy the relations of `𝔤𝔩_{m+1}`. Then `V` is a weight module with `E_i = x_{i,i+1}`, `F_i = x_{i+1,i}`,
and the space of weight `μ` is the joint eigenspace of the operators `x_{ii} − x_{i+1,i+1}` for the eigenvalues `μ_i`.

*Proof.* These operators commute, and each is diagonalisable with integer eigenvalues, because `V` is a module of `𝔰𝔩₂` (`iSup_weight_eq_top`). Use `exists_weights`. ∎

Base ring: a field of characteristic `0`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness Polynomial

variable {K V : Type*} [Field K] [CharZero K] [AddCommGroup V] [Module K V] [FiniteDimensional K V] {m : ℕ}

/-- `H_i = x_{ii} − x_{i+1,i+1}`. -/
def cartanH {A : Type*} [Ring A] (x : Fin (m + 1) → Fin (m + 1) → A) (i : Fin m) : A := x i.castSucc i.castSucc - x i.succ i.succ

/-- The joint eigenspace of the operators `H_i`. -/
def weightSpace {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V] (x : Fin (m + 1) → Fin (m + 1) → Module.End K V) (μ : Fin m → ℤ) : Submodule K V :=
  ⨅ i, LinearMap.ker (cartanH x i - (μ i : K) • 1)

theorem mem_weightSpace {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V] {x : Fin (m + 1) → Fin (m + 1) → Module.End K V} {μ : Fin m → ℤ} {v : V} :
    v ∈ weightSpace x μ ↔ ∀ i, cartanH x i v = (μ i : K) • v := by
  rw [weightSpace, Submodule.mem_iInf]
  refine forall_congr' fun i => ?_
  rw [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero]; rfl

/-- `[x_cc, x_ab] = (δ_ca − δ_cb) x_ab`. -/
theorem diag_bracket {A : Type*} [Ring A] {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x) (c a b : Fin (m + 1)) :
    x c c * x a b = x a b * x c c + ((if c = a then 1 else 0) - (if b = c then 1 else 0) : ℤ) • x a b := by
  have h := hx c c a b
  rw [sub_eq_iff_eq_add'] at h
  rw [h]
  rcases eq_or_ne c a with rfl | h1 <;> rcases eq_or_ne b c with rfl | h2
  · simp
  · simp [h2]
  · simp [h1]
  · simp [h1, h2]

omit [CharZero K] [FiniteDimensional K V] in
theorem cartanH_bracket {A : Type*} [Ring A] {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x) (i j : Fin m) :
    cartanH x j * x i.castSucc i.succ = x i.castSucc i.succ * cartanH x j + cartanA m j i • x i.castSucc i.succ ∧
      cartanH x j * x i.succ i.castSucc = x i.succ i.castSucc * cartanH x j - cartanA m j i • x i.succ i.castSucc := by
  have key : ∀ a b, cartanH x j * x a b = x a b * cartanH x j + (((if j.castSucc = a then 1 else 0) - (if b = j.castSucc then 1 else 0)) -
      ((if j.succ = a then 1 else 0) - (if b = j.succ then 1 else 0)) : ℤ) • x a b := fun a b => by
    have e : ∀ (u w z : A) (c d : ℤ), u + c • z - (w + d • z) = u - w + (c - d) • z := fun u w z c d => by rw [sub_smul]; abel
    rw [cartanH, sub_mul, diag_bracket hx, diag_bracket hx, e, mul_sub]
  constructor
  · rw [key]; congr 2
    simp only [cartanA, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
    split_ifs <;> omega
  · refine (key _ _).trans ?_
    rw [sub_eq_add_neg (_ * _) (_ • _), ← neg_smul]; congr 2
    simp only [cartanA, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
    split_ifs <;> omega

omit [CharZero K] [FiniteDimensional K V] in
theorem cartanH_comm {A : Type*} [Ring A] {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x) (i j : Fin m) : cartanH x i * cartanH x j = cartanH x j * cartanH x i := by
  have h : ∀ c a, x c c * x a a = x a a * x c c := fun c a => by
    rw [diag_bracket hx]
    by_cases h : c = a
    · simp [h]
    · simp [h, Ne.symm h]
  rw [cartanH, cartanH, sub_mul, sub_mul, mul_sub, mul_sub, mul_sub, mul_sub, h i.castSucc, h i.castSucc, h i.succ, h i.succ]; abel

/-- The `𝔰𝔩₂` of the index `i`. -/
def sl2At {x : Fin (m + 1) → Fin (m + 1) → Module.End K V} (hx : GLRelations x) (i : Fin m) : Sl2Mod.Rep K V :=
  have hjj : cartanA m i i = 2 := if_pos rfl
  { e := x i.castSucc i.succ
    f := x i.succ i.castSucc
    h := cartanH x i
    ef := by
      refine (hx _ _ _ _).trans ?_
      rw [if_pos rfl, if_pos rfl]; rfl
    he := by
      refine sub_eq_iff_eq_add'.2 ((cartanH_bracket hx i i).1.trans ?_)
      rw [hjj, ← Int.cast_smul_eq_zsmul K]; push_cast; rfl
    hf := by
      refine sub_eq_iff_eq_add'.2 ((cartanH_bracket hx i i).2.trans ?_)
      rw [hjj, ← Int.cast_smul_eq_zsmul K, sub_eq_add_neg]; push_cast; rfl }

theorem exists_annihilator {x : Fin (m + 1) → Fin (m + 1) → Module.End K V} (hx : GLRelations x) :
    ∃ Z : Finset ℤ, Z.Nonempty ∧ ∀ i, aeval (cartanH x i) (WeightProjections.nod K Z) = 0 := by
  have hf : ∀ i : Fin m, Set.Finite {z : ℤ | (cartanH x i).HasEigenvalue (z : K)} := fun i =>
    (Module.End.finite_hasEigenvalue (cartanH x i)).preimage fun a _ b _ e => Int.cast_injective e
  refine ⟨insert 0 (Finset.univ.biUnion fun i => (hf i).toFinset), Finset.insert_nonempty _ _, fun i => LinearMap.ext fun v => ?_⟩
  have hv : v ∈ ⨆ μ : ℤ, Module.End.eigenspace (cartanH x i) (μ : K) := by
    rw [show ⨆ μ : ℤ, Module.End.eigenspace (cartanH x i) (μ : K) = ⊤ from (sl2At hx i).iSup_weight_eq_top]; trivial
  refine Submodule.iSup_induction (fun μ : ℤ => Module.End.eigenspace (cartanH x i) (μ : K))
    (motive := fun v => aeval (cartanH x i) (WeightProjections.nod K _) v = 0) hv (fun z y hy => ?_) (map_zero _) fun y y' h h' => by beta_reduce at h h' ⊢; rw [map_add, h, h', add_zero]
  beta_reduce
  by_cases h0 : y = 0
  · rw [h0, map_zero]
  · have hy' := Module.End.mem_eigenspace_iff.1 hy
    rw [Module.End.aeval_apply_of_hasEigenvector ⟨hy, h0⟩, WeightProjections.nod, eval_prod, Finset.prod_eq_zero (i := z) (Finset.mem_insert_of_mem
      (Finset.mem_biUnion.2 ⟨i, Finset.mem_univ i, (hf i).mem_toFinset.2 (Module.End.hasEigenvalue_of_hasEigenvector ⟨hy, h0⟩)⟩)) (by simp), zero_smul]

theorem exists_qwt {x : Fin (m + 1) → Fin (m + 1) → Module.End K V} (hx : GLRelations x) :
    ∃ ρ : QWt (1 : Kˣ) (cartanA m) (fun _ => 1) (Module.End K V), (∀ j, ρ.E j = x j.castSucc j.succ) ∧ (∀ j, ρ.F j = x j.succ j.castSucc) ∧
      ∀ μ, LinearMap.range (ρ.P μ) = weightSpace x μ := by
  obtain ⟨Z, hne, hZ⟩ := exists_annihilator hx
  obtain ⟨S, P, hsum, hH, hP⟩ := WeightProjections.exists_weights (cartanH x) (cartanH_comm hx) Z hne hZ
  have h0 : ∀ κ ∉ S, P κ = 0 := fun κ hκ => by
    rw [← mul_one (P κ), ← hsum, Finset.mul_sum]
    exact Finset.sum_eq_zero fun μ hμ => (hP μ _ (hH · μ) κ).trans (if_neg fun e => hκ (by rw [e]; exact hμ))
  have shift : ∀ (y : Module.End K V) (β : Fin m → ℤ), (∀ j, cartanH x j * y = y * cartanH x j + β j • y) → ∀ μ, y * P μ = P (μ + β) * y := fun y β h μ => by
    have h1 : ∀ κ ν, P ν * (y * P κ) = if ν = κ + β then y * P κ else 0 := fun κ => hP (κ + β) _ fun j => by
      rw [← mul_assoc, h, add_mul, mul_assoc, hH, mul_smul_comm, smul_mul_assoc, ← Int.cast_smul_eq_zsmul K, ← add_smul, Pi.add_apply, Int.cast_add]
    conv_rhs => rw [← mul_one y, ← hsum, Finset.mul_sum, Finset.mul_sum]
    simp only [h1]
    by_cases hμ : μ ∈ S
    · rw [Finset.sum_eq_single_of_mem μ hμ fun κ _ hκ => if_neg fun e => hκ (add_right_cancel e).symm, if_pos rfl]
    · rw [h0 μ hμ, mul_zero]
      exact (Finset.sum_eq_zero fun κ hκ => if_neg fun e => hμ (by rwa [add_right_cancel e])).symm
  refine ⟨{ E := fun j => x j.castSucc j.succ
            F := fun j => x j.succ j.castSucc
            S := S
            P := P
            P_mul := fun μ ν => by
              rw [hP ν _ (hH · ν)]; by_cases h : μ = ν
              · rw [if_pos h, if_pos h, h]
              · rw [if_neg h, if_neg h]
            P_sum := hsum
            E_P := fun i μ => shift _ _ (fun j => (cartanH_bracket hx i j).1) μ
            F_P := fun i μ => by
              rw [sub_eq_add_neg]
              exact shift _ _ (fun j => (cartanH_bracket hx i j).2.trans (by rw [Pi.neg_apply, neg_smul, sub_eq_add_neg]; rfl)) μ
            EF := fun i j μ => by
              rw [hx]
              by_cases h : i = j
              · subst h
                rw [if_pos rfl, if_pos rfl, if_pos rfl, one_pow, qIntZ_one]; exact hH i μ
              · rw [if_neg fun e => h (Fin.succ_injective _ e), if_neg fun e => h (Fin.castSucc_injective _ e).symm, if_neg h, sub_zero, zero_mul]
            serre_E := fun _ _ h => (gl_serre hx h).1
            serre_F := fun _ _ h => (gl_serre hx h).2 }, fun _ => rfl, fun _ => rfl, fun μ => le_antisymm ?_ fun v hv => ?_⟩
  · rintro _ ⟨v, rfl⟩
    exact mem_weightSpace.2 fun i => LinearMap.congr_fun (hH i μ) v
  · by_cases hv0 : v = 0
    · rw [hv0]; exact Submodule.zero_mem _
    · obtain ⟨φ, hφ⟩ : ∃ φ : Module.Dual K V, φ v ≠ 0 := not_forall.1 fun h => hv0 ((Module.forall_dual_apply_eq_zero_iff K v).1 h)
      have h1 := (hP μ (φ.smulRight v) (fun i => LinearMap.ext fun w => by
        change cartanH x i (φ w • v) = (μ i : K) • φ w • v
        rw [map_smul, mem_weightSpace.1 hv i, smul_comm]) μ).trans (if_pos rfl)
      have h2 := LinearMap.congr_fun h1 v
      change P μ (φ v • v) = φ v • v at h2
      rw [map_smul] at h2
      exact ⟨v, smul_right_injective V hφ h2⟩

end QOU.SchurWeyl.MatrixFock
