import BraidKnotOctonion.QuantumTensorWeightModule
import BraidKnotOctonion.QuantumGLHWDimEq
import MathlibExt.QuantumWeightCounting

/-!
# Tensor space of `U_q(𝔰𝔩_{r+1})` when `q` is not a root of unity

`K` is any field and `q ≠ 0` is not a root of unity. `tens r q n` is the tensor space
`(K^{r+1})^{⊗n}` as a weight module (`QuantumTensorWeightModule`).

* `tens_reducible`: every submodule has a complement. This is `isSemisimpleModule_uq_notRoot`,
  the semisimplicity that quantum Schur–Weyl duality gives, in the language of weight modules.
* `finrank_tens_P`, `finrank_tens_prim`: the dimension of each weight space, and of each space of
  highest-weight vectors, does not depend on `K` or `q`. The second is the number of standard Young
  tableaux.
* `prim_tens_pos`: every dominant weight of `𝔰𝔩_{r+1}` is the weight of a nonzero highest-weight
  vector in some tensor power.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

namespace QuantumWeight

namespace QWt

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGL QOU.SchurWeyl.QuantumGLRing

variable {K : Type*} [Field K] {r : ℕ} (q : Kˣ)

/-- `P ν` is the weight projector of the weight of `𝔤𝔩_{r+1}` with total `n` above `ν`, or `0`. -/
lemma tens_P_eq (n : ℕ) (ν : Fin r → ℤ) :
    (∃ μ : Fin (r + 1) → ℕ, slWt μ = ν ∧ (tens r q n).P ν = weightEnd μ) ∨
      (tens r q n).P ν = 0 := by
  by_cases h : ∃ a : Fin n → Fin (r + 1), slWt (content a) = ν
  · obtain ⟨a, ha⟩ := h
    refine Or.inl ⟨content a, ha, LinearMap.ext fun v => funext fun b => ?_⟩
    rw [tens_P, weightEnd_apply]
    refine if_congr ⟨fun h => slWt_injective ?_ (h.trans ha.symm), fun h => by rw [h, ha]⟩ rfl rfl
    rw [sum_content, sum_content]
  · refine Or.inr (LinearMap.ext fun v => funext fun b => ?_)
    rw [tens_P, if_neg fun h' => h ⟨b, h'⟩]; rfl

lemma weightEnd_eq (n : ℕ) (μ : Fin (r + 1) → ℕ) (h : ∑ x, μ x = n) :
    (weightEnd μ : Module.End K (Tensor K (r + 1) n)) = (tens r q n).P (slWt μ) := by
  refine LinearMap.ext fun v => funext fun b => ?_
  rw [tens_P, weightEnd_apply]
  refine if_congr ⟨fun h => by rw [h], fun h' => slWt_injective ?_ h'⟩ rfl rfl
  rw [sum_content, h]

lemma weightEnd_eq_zero (n : ℕ) (μ : Fin (r + 1) → ℕ) (h : ∑ x, μ x ≠ n) :
    (weightEnd μ : Module.End K (Tensor K (r + 1) n)) = 0 := by
  refine LinearMap.ext fun v => funext fun b => ?_
  rw [weightEnd_apply, if_neg]
  · rfl
  · rintro rfl
    exact h (sum_content b)

lemma Stable.Kz {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
    {A : Type*} [CommRing A] {q : Aˣ} {M : Type*} [AddCommGroup M] [Module A M]
    {ρ : QWt q a d (Module.End A M)} {N : Submodule A M} (hN : ∀ μ, ∀ x ∈ N, ρ.P μ x ∈ N) (i : I)
    (z : ℤ) {x : M} (hx : x ∈ N) : ρ.Kz i z x ∈ N := by
  rw [QWt.Kz, LinearMap.sum_apply]
  exact N.sum_mem fun μ _ => N.smul_mem _ (hN μ x hx)

lemma Kz_Kz (n : ℕ) (i : Fin r) (v : Tensor K (r + 1) n) :
    (tens r q n).Kz i (-1) ((tens r q n).Kz i 1 v) = v := by
  funext a
  rw [tens_Kz, tens_Kz, ← mul_assoc, ← Units.val_mul, ← zpow_add]
  simp

/-- Stable submodules are those invariant under the generators of `QuantumGLCommutantEnd`. -/
lemma stable_iff_invariant (m : ℕ) (N : Submodule K (Tensor K (r + 1) (m + 1))) :
    (tens r q (m + 1)).Stable N ↔ Invariant (uqGens (q : K) (q : K)⁻¹ m) N := by
  constructor
  · intro h
    have hW : ∀ μ : Fin (r + 1) → ℕ, ∀ v ∈ N, weightEnd μ v ∈ N := fun μ v hv => by
      by_cases hμ : ∑ x, μ x = m + 1
      · rw [weightEnd_eq q _ μ hμ]; exact h.P _ v hv
      · rw [weightEnd_eq_zero _ μ hμ]; exact N.zero_mem
    rintro X (⟨i, j, hij, hX⟩ | ⟨c, rfl⟩ | ⟨μ, rfl⟩) v hv
    · obtain ⟨k, rfl, rfl⟩ : ∃ k : Fin r, i = k.castSucc ∧ j = k.succ := by
        have := j.isLt
        exact ⟨⟨i, by omega⟩, Fin.ext rfl, Fin.ext (by simpa using hij)⟩
      rw [← Units.val_inv_eq_inv_val] at hX
      rcases hX with rfl | rfl
      · rw [← tens_E]; exact h.E k v hv
      · have h1 := LinearMap.congr_fun (tens_F q (m + 1) k) ((tens r q (m + 1)).Kz k 1 v)
        rw [LinearMap.smul_apply, Module.End.mul_apply, Kz_Kz] at h1
        have h2 : lowerEnd (q : K) ((q⁻¹ : Kˣ) : K) (m + 1) k.castSucc k.succ v
            = (q : K)⁻¹ • (tens r q (m + 1)).F k ((tens r q (m + 1)).Kz k 1 v) := by
          rw [h1, smul_smul, inv_mul_cancel₀ q.ne_zero, one_smul]
        rw [h2]
        exact N.smul_mem _ (h.F k _ (Stable.Kz h.P k 1 hv))
    · have h1 := LinearMap.congr_fun (sum_weightEnd_eq_one (R := K) (d := r + 1) (n := m + 1)) v
      rw [Module.End.one_apply, LinearMap.sum_apply] at h1
      rw [← h1, map_sum]
      refine N.sum_mem fun μ _ => ?_
      rw [← Module.End.mul_apply, cartanEnd_mul_weightEnd]
      exact N.smul_mem _ (hW μ v hv)
    · exact hW μ v hv
  · intro h
    have hP : ∀ ν, ∀ v ∈ N, (tens r q (m + 1)).P ν v ∈ N := fun ν v hv => by
      rcases tens_P_eq q (m + 1) ν with ⟨μ, -, h1⟩ | h1
      · rw [h1]; exact h _ (weightEnd_mem_uqGens _ _ m μ) v hv
      · rw [h1]; exact N.zero_mem
    refine ⟨fun i v hv => ?_, fun i v hv => ?_, hP⟩
    · rw [tens_E, Units.val_inv_eq_inv_val]
      exact h _ (raiseEnd_mem_uqGens _ _ m (by simp)) v hv
    · rw [tens_F, Units.val_inv_eq_inv_val]
      exact N.smul_mem _ (h _ (lowerEnd_mem_uqGens _ _ m (by simp)) _ (Stable.Kz hP i (-1) hv))

variable (hq : GenericParameter.NotRootOfUnity (q : K))
include hq

/-- **Semisimplicity of tensor space.** -/
theorem tens_reducible (m : ℕ) : (tens r q (m + 1)).Reducible := by
  intro N hN
  set B := Algebra.adjoin K (uqGens (d := r + 1) (q : K) (q : K)⁻¹ m)
  have hinv := (stable_iff_invariant q m N).mp hN
  have hB : ∀ X ∈ B, ∀ v ∈ N, X v ∈ N := by
    intro X hX
    induction hX using Algebra.adjoin_induction with
    | mem X hX => exact hinv X hX
    | algebraMap c => exact fun v hv => N.smul_mem c hv
    | add X Y _ _ hX hY => exact fun v hv => N.add_mem (hX v hv) (hY v hv)
    | mul X Y _ _ hX hY => exact fun v hv => hX _ (hY v hv)
  let N' : Submodule B (Tensor K (r + 1) (m + 1)) :=
    { carrier := N
      add_mem' := N.add_mem
      zero_mem' := N.zero_mem
      smul_mem' := fun X v hv => hB X.1 X.2 v hv }
  have hs : IsSemisimpleModule B (TensorSpace K (r + 1) m) :=
    isSemisimpleModule_uq_notRoot (d := r + 1) (q : K) q.ne_zero hq m
  obtain ⟨C', hC'⟩ := hs.toComplementedLattice.exists_isCompl N'
  refine ⟨C'.restrictScalars K, (stable_iff_invariant q m _).mpr fun X hX v hv =>
    C'.smul_mem (⟨X, Algebra.subset_adjoin hX⟩ : B) hv, ?_, ?_⟩
  · rw [disjoint_iff, eq_bot_iff]
    intro x hx
    have : x ∈ N' ⊓ C' := hx
    rw [hC'.inf_eq_bot] at this
    exact this
  · rw [codisjoint_iff, eq_top_iff]
    intro x _
    obtain ⟨y, hy, z, hz, h⟩ := Submodule.mem_sup.mp
      (hC'.sup_eq_top ▸ Submodule.mem_top (x := x))
    exact Submodule.mem_sup.mpr ⟨y, hy, z, hz, h⟩

omit hq in
/-- The weight spaces have the same dimension over every field and for every `q`. -/
theorem finrank_tens_P (n : ℕ) (ν : Fin r → ℤ) :
    Module.finrank K (LinearMap.range ((tens r q n).P ν))
      = Fintype.card {a : Fin n → Fin (r + 1) // slWt (content a) = ν} := by
  let e : LinearMap.range ((tens r q n).P ν) ≃ₗ[K]
      ({a : Fin n → Fin (r + 1) // slWt (content a) = ν} → K) :=
    { toFun := fun v a => (v : Tensor K (r + 1) n) a.1
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      invFun := fun f => ⟨fun a => if h : slWt (content a) = ν then f ⟨a, h⟩ else 0,
        (mem_range_P _).mpr (funext fun a => by rw [tens_P]; split_ifs <;> rfl)⟩
      left_inv := fun v => Subtype.ext (funext fun a => by
        have h := congrFun ((mem_range_P _).mp v.2) a
        rw [tens_P] at h
        by_cases h' : slWt (content a) = ν
        · simp only [dif_pos h']
        · rw [if_neg h'] at h
          simp only [dif_neg h']; exact h)
      right_inv := fun f => funext fun a => by simp only [dif_pos a.2] }
  rw [e.finrank_eq, Module.finrank_fintype_fun_eq_card]

omit hq in
/-- Vectors killed by all `E_i`, in the notation of `QuantumGLWeightsRing`. -/
lemma prim_tens_eq (m : ℕ) (μ : Fin (r + 1) → ℕ) (h : ∑ x, μ x = m + 1) :
    (tens r q (m + 1)).prim (slWt μ) = hwSpaceOf (q : K) (q : K)⁻¹ m μ := by
  ext v
  rw [mem_prim, ← weightEnd_eq q _ μ h]
  refine and_congr Iff.rfl ⟨fun h1 i j hij => ?_, fun h1 i => ?_⟩
  · obtain ⟨k, rfl, rfl⟩ : ∃ k : Fin r, i = k.castSucc ∧ j = k.succ := by
      have := j.isLt
      exact ⟨⟨i, by omega⟩, Fin.ext rfl, Fin.ext (by simpa using hij)⟩
    rw [← Units.val_inv_eq_inv_val, ← tens_E]; exact h1 k
  · rw [tens_E, Units.val_inv_eq_inv_val]; exact h1 _ _ (by simp)

lemma finrank_prim_tens_dom (m : ℕ) (μ : Fin (r + 1) → ℕ) (hμ : IsDom μ)
    (h : ∑ x, μ x = m + 1) : Module.finrank K ((tens r q (m + 1)).prim (slWt μ))
      = QOU.Mathlib.numStandardYoungTableaux (rowDiagram μ hμ) := by
  rw [prim_tens_eq q m μ h]
  exact finrank_hwSpace_eq_numSYT (q : K) q.ne_zero hq m μ hμ h

/-- The spaces of highest-weight vectors have the same dimension over every field, for every `q` that
is not a root of unity. -/
theorem finrank_tens_prim {K' : Type*} [Field K'] (q' : K'ˣ)
    (hq' : GenericParameter.NotRootOfUnity (q' : K')) (m : ℕ) (ν : Fin r → ℤ) :
    Module.finrank K ((tens r q (m + 1)).prim ν)
      = Module.finrank K' ((tens r q' (m + 1)).prim ν) := by
  by_cases h : ∃ a : Fin (m + 1) → Fin (r + 1), slWt (content a) = ν
  · obtain ⟨a, rfl⟩ := h
    have hs : ∑ x, content a x = m + 1 := sum_content a
    by_cases hd : IsDom (content a)
    · rw [finrank_prim_tens_dom q hq m _ hd hs, finrank_prim_tens_dom q' hq' m _ hd hs]
    · unfold IsDom at hd
      push_neg at hd
      obtain ⟨i, j, hij, hlt⟩ := hd
      rw [prim_tens_eq q m _ hs, prim_tens_eq q' m _ hs,
        hwSpaceOf_eq_bot_of_not_dominant (q : K) q.ne_zero
          (sub_inv_ne_zero_of_notRootOfUnity q.ne_zero hq) hq m _ hij hlt,
        hwSpaceOf_eq_bot_of_not_dominant (q' : K') q'.ne_zero
          (sub_inv_ne_zero_of_notRootOfUnity q'.ne_zero hq') hq' m _ hij hlt, finrank_bot,
        finrank_bot]
  · have h0 : ∀ {F : Type _} [Field F] (p : Fˣ), (tens r p (m + 1)).prim ν = ⊥ := by
      intro F _ p
      refine eq_bot_iff.mpr fun v hv => (Submodule.mem_bot F).mpr (funext fun a => ?_)
      have h1 := congrFun ((mem_prim _).mp hv).1 a
      rw [tens_P, if_neg fun h' => h ⟨a, h'⟩] at h1
      exact h1.symm
    have h1 : ∀ {F : Type _} [Field F] (p : Fˣ), (tens r p (m + 1)).prim ν = ⊥ := by
      intro F _ p
      refine eq_bot_iff.mpr fun v hv => (Submodule.mem_bot F).mpr (funext fun a => ?_)
      have h1 := congrFun ((mem_prim _).mp hv).1 a
      rw [tens_P, if_neg fun h' => h ⟨a, h'⟩] at h1
      exact h1.symm
    rw [h0 q, h1 q', finrank_bot, finrank_bot]

omit hq in
/-- A dominant weight of `𝔰𝔩_{r+1}` comes from a dominant weight of `𝔤𝔩_{r+1}` with positive
total. -/
lemma exists_isDom (lam : Fin r → ℕ) : ∃ (m : ℕ) (μ : Fin (r + 1) → ℕ), IsDom μ ∧
    ∑ x, μ x = m + 1 ∧ slWt μ = fun i => (lam i : ℤ) := by
  let μ : Fin (r + 1) → ℕ := fun x => 1 + ∑ i ∈ Finset.univ.filter (fun i : Fin r => (i : ℕ) < x),
    lam i
  have hstep : ∀ i : Fin r, μ i.succ = μ i.castSucc + lam i := fun i => by
    have h1 : (Finset.univ.filter fun k : Fin r => (k : ℕ) < (i.succ : Fin (r + 1)))
        = insert i (Finset.univ.filter fun k : Fin r => (k : ℕ) < (i.castSucc : Fin (r + 1))) := by
      ext k
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Fin.val_succ,
        Fin.coe_castSucc, Fin.ext_iff]
      omega
    simp only [μ]
    rw [h1, Finset.sum_insert (by simp)]
    ring
  have hpos : 1 ≤ ∑ x, μ x :=
    le_trans (Nat.le_add_right 1 _) (Finset.single_le_sum (f := μ) (fun _ _ => Nat.zero_le _)
      (Finset.mem_univ 0))
  refine ⟨∑ x, μ x - 1, μ, fun i j hij => ?_, by omega, funext fun i => ?_⟩
  · obtain ⟨k, rfl, rfl⟩ : ∃ k : Fin r, i = k.castSucc ∧ j = k.succ := by
      have := j.isLt
      exact ⟨⟨i, by omega⟩, Fin.ext rfl, Fin.ext (by simpa using hij)⟩
    rw [hstep]; exact Nat.le_add_right _ _
  · rw [slWt, hstep]; push_cast; ring

/-- Every dominant weight is a highest weight in some tensor power. -/
theorem prim_tens_pos (lam : Fin r → ℕ) :
    ∃ m, 0 < Module.finrank K ((tens r q (m + 1)).prim fun i => (lam i : ℤ)) := by
  obtain ⟨m, μ, hd, hs, h⟩ := exists_isDom lam
  refine ⟨m, ?_⟩
  rw [← h, finrank_prim_tens_dom q hq m μ hd hs]
  exact QOU.Mathlib.numStandardYoungTableaux_pos _

end QWt

end QuantumWeight
