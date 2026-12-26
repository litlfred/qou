import BraidKnotOctonion.MatrixQuantumModule
import MathlibExt.WeightProjections
import MathlibExt.Sl2WeightDecomposition

/-!
# Every finitely generated module of `𝔤𝔩_{m+1}` is a weight module of `𝔰𝔩_{m+1}`

`exists_qwt`: let `K` be a commutative ring that contains `ℚ`, and let operators `x_{ab}` on a finitely generated `K`-module `V` satisfy the relations of
`𝔤𝔩_{m+1}`. Then `V` is a weight module with `E_i = x_{i,i+1}`, `F_i = x_{i+1,i}`, and the space of weight `μ` is the joint eigenspace of the operators
`x_{ii} − x_{i+1,i+1}` for the eigenvalues `μ_i`.

*Proof.* These operators commute, and each is a root of a product of factors `X − w` with distinct integers `w`, because `V` is a module of `𝔰𝔩₂`
(`Sl2Mod.Rep.exists_aeval_nod`). Use `exists_weights`. ∎

`ℚ ⊆ K` is needed: over `𝔽_p` the eigenvalues of the operators do not determine integer weights.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness Polynomial

variable {K V : Type*} [CommRing K] [Algebra ℚ K] [AddCommGroup V] [Module K V] {m : ℕ}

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

theorem cartanH_comm {A : Type*} [Ring A] {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x) (i j : Fin m) : cartanH x i * cartanH x j = cartanH x j * cartanH x i := by
  have h : ∀ c a, x c c * x a a = x a a * x c c := fun c a => by
    rw [diag_bracket hx]
    by_cases h : c = a
    · simp [h]
    · simp [h, Ne.symm h]
  rw [cartanH, cartanH, sub_mul, sub_mul, mul_sub, mul_sub, mul_sub, mul_sub, h i.castSucc, h i.castSucc, h i.succ, h i.succ]; abel

omit [Algebra ℚ K] in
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

theorem exists_annihilator [Module.Finite K V] {x : Fin (m + 1) → Fin (m + 1) → Module.End K V} (hx : GLRelations x) :
    ∃ Z : Finset ℤ, Z.Nonempty ∧ ∀ i, aeval (cartanH x i) (WeightProjections.nod K Z) = 0 := by
  choose N hN using fun i => (sl2At hx i).exists_aeval_nod
  refine ⟨insert 0 (Finset.univ.biUnion fun i => Finset.Icc (-(N i : ℤ)) (N i)), Finset.insert_nonempty _ _, fun i => ?_⟩
  obtain ⟨F, hF⟩ := WeightProjections.nod_dvd (K := K) (show Finset.Icc (-(N i : ℤ)) (N i) ⊆ insert 0 (Finset.univ.biUnion fun i => Finset.Icc (-(N i : ℤ)) (N i)) from
    fun _ hz => Finset.mem_insert_of_mem (Finset.mem_biUnion.2 ⟨i, Finset.mem_univ i, hz⟩))
  rw [hF, map_mul]
  exact (congrArg (· * _) (hN i)).trans (zero_mul _)

theorem exists_qwt [Module.Finite K V] {x : Fin (m + 1) → Fin (m + 1) → Module.End K V} (hx : GLRelations x) :
    ∃ ρ : QWt (1 : Kˣ) (cartanA m) (fun _ => 1) (Module.End K V), (∀ j, ρ.E j = x j.castSucc j.succ) ∧ (∀ j, ρ.F j = x j.succ j.castSucc) ∧
      ∀ μ, LinearMap.range (ρ.P μ) = weightSpace x μ := by
  obtain ⟨Z, hne, hZ⟩ := exists_annihilator hx
  obtain ⟨S, P, h0, hsum, hH, hH'⟩ := WeightProjections.exists_weights (cartanH x) (cartanH_comm hx) Z hne hZ
  refine ⟨{ E := fun j => x j.castSucc j.succ
            F := fun j => x j.succ j.castSucc
            S := S
            P := P
            P_mul := WeightProjections.proj_mul hsum hH hH'
            P_sum := hsum
            E_P := fun i μ => WeightProjections.mul_shift h0 hsum hH hH' (fun j => (cartanH_bracket hx i j).1) μ
            F_P := fun i μ => by
              rw [sub_eq_add_neg]
              exact WeightProjections.mul_shift h0 hsum hH hH' (fun j => (cartanH_bracket hx i j).2.trans (by rw [Pi.neg_apply, neg_smul, sub_eq_add_neg]; rfl)) μ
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
  · exact ⟨v, (WeightProjections.smul_eq (M := V) hsum hH' (mem_weightSpace.1 hv) μ).trans (if_pos rfl)⟩

end QOU.SchurWeyl.MatrixFock
