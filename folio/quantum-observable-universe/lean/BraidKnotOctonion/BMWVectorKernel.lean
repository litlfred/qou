import BraidKnotOctonion.BMWTensorPositivity
import Mathlib.LinearAlgebra.Dual.Basis

/-!
# The kernel of the vector representation of the BMW algebra of `so(N)` and `sp(N)`

Over a linearly ordered commutative ring `K`, with `s` a unit, the operators `Ř` and `Ω ∘ β` of
`so(N)` and `sp(N)` are self-adjoint for the standard form on `K^N ⊗ K^N` (`adj_rMat`,
`adj_capCup`). Therefore (`so_ker_le`, `sp_ker_le`) every representation of the same BMW algebra in
which `e_0 e_2 ⋯ e_{2k}` is torsion-free has its kernel, on the first `k + 1` strands, inside the
kernel of the `R`-matrix representation. This holds for every `N`, also where the BMW algebra is
not semisimple.
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid
open LinearMap (BilinForm)

universe u

/-! ### The vector representations of `so(N)` and `sp(N)` -/

section Vector

variable {K : Type u} [CommRing K] {N : ℕ}

variable (K N) in
/-- The standard form on `K^N`. -/
noncomputable def stdForm : BilinForm K (Fin N → K) := (Pi.basisFun K (Fin N)).toDual

lemma stdForm_e (i j : Fin N) : stdForm K N (e i) (e j) = if i = j then 1 else 0 :=
  Module.Basis.toDual_apply _ i j

lemma hasON_stdForm : HasON (stdForm K N) := 
  ⟨Fin N, inferInstance, inferInstance, Pi.basisFun K (Fin N), stdForm_e⟩

lemma adj_of_basis {c : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))}
    (h : ∀ a b a' b', tf (stdForm K N) (stdForm K N) (c (e a ⊗ₜ e b)) (e a' ⊗ₜ e b') =
      tf (stdForm K N) (stdForm K N) (c (e a' ⊗ₜ e b')) (e a ⊗ₜ e b)) :
    Adj (tf (stdForm K N) (stdForm K N)) c c := by
  have hs := (hasON_stdForm (K := K) (N := N)).tmul (hasON_stdForm (K := K) (N := N))
  have key : (tf (stdForm K N) (stdForm K N)) ∘ₗ c =
      (LinearMap.lcomp K K c) ∘ₗ (tf (stdForm K N) (stdForm K N)) :=
    tensor_ext fun a b => tensor_ext fun a' b' => by
      simp only [LinearMap.comp_apply, LinearMap.lcomp_apply]
      rw [h, hs.symm]
  exact fun u v => LinearMap.congr_fun (LinearMap.congr_fun key u) v

variable {d : Fin N → Kˣ} {ε : Kˣ}

lemma weight_swap (hd : ∀ i, d i * d i.rev = ε) (a c : Fin N) :
    d c.rev * (d a)⁻¹ = d a.rev * (d c)⁻¹ := by
  rw [eq_mul_inv_iff_mul_eq, mul_right_comm, mul_inv_eq_iff_eq_mul, mul_comm (d c.rev), hd,
    mul_comm, hd]

/-- **`Ř` is self-adjoint** for the standard form when `d_i d_{i'}` does not depend on `i`. -/
theorem adj_rMat (q q' : K) (hd : ∀ i, d i * d i.rev = ε) :
    Adj (tf (stdForm K N) (stdForm K N)) (rMat q q' d) (rMat q q' d) := by
  refine adj_of_basis fun a b a' b' => ?_
  have val (a b a' b' : Fin N) :
      tf (stdForm K N) (stdForm K N) (rVal q q' d a b) (e a' ⊗ₜ e b') =
      if b = a.rev then
        (if a = b then 1 else q') * ((if b = a' then 1 else 0) * (if a = b' then 1 else 0))
          + (if a < b then q - q' else 0) *
            ((if a = a' then 1 else 0) * (if b = b' then 1 else 0))
          - (q - q') * (if a < b' then (if b'.rev = a' then ((d b' * (d a)⁻¹ : Kˣ) : K) else 0)
              else 0)
      else (if a = b then q else 1) * ((if b = a' then 1 else 0) * (if a = b' then 1 else 0))
          + (if a < b then q - q' else 0) *
            ((if a = a' then 1 else 0) * (if b = b' then 1 else 0)) := by
    have hsum : tf (stdForm K N) (stdForm K N)
        (∑ i, if a < i then ((d i * (d a)⁻¹ : Kˣ) : K) • e i.rev ⊗ₜ e i else 0) (e a' ⊗ₜ e b') =
        if a < b' then (if b'.rev = a' then ((d b' * (d a)⁻¹ : Kˣ) : K) else 0) else 0 := by
      rw [map_sum, LinearMap.sum_apply, Finset.sum_eq_single b']
      · by_cases h : a < b'
        · rw [if_pos h, if_pos h, map_smul, LinearMap.smul_apply, tmul_apply, stdForm_e, stdForm_e,
            if_pos rfl, mul_one, smul_eq_mul, mul_ite, mul_one, mul_zero]
        · rw [if_neg h, if_neg h, map_zero, LinearMap.zero_apply]
      · intro i _ hi
        by_cases h : a < i
        · rw [if_pos h, map_smul, LinearMap.smul_apply, tmul_apply, stdForm_e, stdForm_e,
            if_neg hi, mul_zero, smul_zero]
        · rw [if_neg h, map_zero, LinearMap.zero_apply]
      · exact fun h => absurd (Finset.mem_univ _) h
    by_cases h : b = a.rev
    · rw [rVal, if_pos h, if_pos h]
      simp only [map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.sub_apply,
        LinearMap.smul_apply, hsum, tmul_apply, stdForm_e, smul_eq_mul]
    · rw [rVal, if_neg h, if_neg h]
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, tmul_apply,
        stdForm_e, smul_eq_mul]
  rw [rMat_apply, rMat_apply, val, val]
  have hw := weight_swap hd a a'
  have r1 := Fin.val_rev a
  have r2 := Fin.val_rev a'
  have r3 := Fin.val_rev b
  have r4 := Fin.val_rev b'
  by_cases hb : b = a.rev <;> by_cases hb' : b' = a'.rev
  · subst hb hb'
    have hlt : a < a'.rev ↔ a' < a.rev := by simp only [Fin.lt_def]; omega
    have h1 : a.rev = a' ↔ a = a'.rev := by simp only [Fin.ext_iff]; omega
    have h2 : a'.rev = a ↔ a = a'.rev := eq_comm
    have h3 : a' = a.rev ↔ a = a'.rev := eq_comm.trans h1
    have h4 : a.rev = a'.rev ↔ a = a' := Fin.rev_inj
    rw [if_pos rfl, if_pos rfl, hw]
    simp only [Fin.rev_rev, if_true, hlt, h1, h2, h3, h4, eq_comm (a := a') (b := a),
      eq_comm (a := a'.rev) (b := a.rev)]
    by_cases k1 : a = a'
    · subst k1; rfl
    · by_cases k2 : a = a'.rev
      · subst k2
        have k1' : a' ≠ a'.rev := Ne.symm k1
        simp only [Fin.rev_rev, if_neg k1, if_neg k1', mul_zero]
      · simp only [if_neg k1, if_neg k2, mul_zero]
  · have n3 : b'.rev ≠ a' := fun h => hb' (by rw [← h, Fin.rev_rev])
    have n1 : ¬(b = a' ∧ a = b') := fun ⟨h, h'⟩ => hb' (by rw [← h, ← h', hb, Fin.rev_rev])
    have n2 : ¬(a = a' ∧ b = b') := fun ⟨h, h'⟩ => hb' (by rw [← h, ← h', hb])
    rw [if_pos hb, if_neg hb']
    grind
  · have n3 : b.rev ≠ a := fun h => hb (by rw [← h, Fin.rev_rev])
    have n1 : ¬(b = a' ∧ a = b') := fun ⟨h, h'⟩ => hb (by rw [h, h', hb', Fin.rev_rev])
    have n2 : ¬(a = a' ∧ b = b') := fun ⟨h, h'⟩ => hb (by rw [h, h', hb'])
    rw [if_neg hb, if_pos hb']
    grind
  · rw [if_neg hb, if_neg hb']
    grind

lemma capCup_apply (a b a' b' : Fin N) :
    tf (stdForm K N) (stdForm K N) (capCup (cupT d) (capT d) (e a ⊗ₜ e b)) (e a' ⊗ₜ e b') =
      if b = a.rev ∧ b'.rev = a' then ((d b' * (d a)⁻¹ : Kˣ) : K) else 0 := by
  have hsum : tf (stdForm K N) (stdForm K N) (cupT d) (e a' ⊗ₜ e b') =
      if b'.rev = a' then (d b' : K) else 0 := by
    rw [cupT, map_sum, LinearMap.sum_apply, Finset.sum_eq_single b']
    · rw [map_smul, LinearMap.smul_apply, tmul_apply, stdForm_e, stdForm_e, if_pos rfl, mul_one,
        smul_eq_mul, mul_ite, mul_one, mul_zero]
    · intro i _ hi
      rw [map_smul, LinearMap.smul_apply, tmul_apply, stdForm_e, stdForm_e, if_neg hi, mul_zero,
        smul_zero]
    · exact fun h => absurd (Finset.mem_univ _) h
  change tf _ _ (capT d (e a ⊗ₜ e b) • cupT d) _ = _
  rw [map_smul, LinearMap.smul_apply, hsum, capT_apply, smul_eq_mul, ite_and]
  split_ifs
  · rw [Units.val_mul, mul_comm]
  · rw [mul_zero]
  · rw [zero_mul]
  · rw [zero_mul]

/-- **`Ω ∘ β` is self-adjoint** for the standard form when `d_i d_{i'}` does not depend on `i`. -/
theorem adj_capCup (hd : ∀ i, d i * d i.rev = ε) :
    Adj (tf (stdForm K N) (stdForm K N)) (capCup (cupT d) (capT d)) (capCup (cupT d) (capT d)) := by
  refine adj_of_basis fun a b a' b' => ?_
  rw [capCup_apply, capCup_apply]
  by_cases h : b = a.rev ∧ b'.rev = a'
  · obtain ⟨rfl, rfl⟩ := h
    rw [if_pos ⟨rfl, rfl⟩, if_pos ⟨(Fin.rev_rev _).symm, Fin.rev_rev _⟩, ← weight_swap hd,
      Fin.rev_rev]
  · rw [if_neg h, if_neg]
    rintro ⟨rfl, rfl⟩
    exact h ⟨(Fin.rev_rev _).symm, Fin.rev_rev _⟩

/-- `d_i d_{i'} = 1` for `so(N)`. -/
lemma soWeight_mul_rev (s : Kˣ) (i : Fin N) : soWeight s i * soWeight s i.rev = 1 := by
  have hv : (i.rev : ℕ) = N - (i + 1) := Fin.val_rev i
  have hi := i.isLt
  unfold soWeight
  rw [Fin.rev_rev]
  rcases lt_trichotomy i i.rev with h | h | h
  · rw [if_pos h, if_neg h.not_gt, if_neg h.ne', ← zpow_add]
    exact (congrArg _ (by omega)).trans (zpow_zero s)
  · rw [← h, if_neg (lt_irrefl i), if_pos rfl, mul_one]
  · rw [if_neg h.not_gt, if_neg h.ne', if_pos h, ← zpow_add]
    exact (congrArg _ (by omega)).trans (zpow_zero s)

/-- `d_i d_{i'} = -1` for `sp(N)`, `N` even. -/
lemma spWeight_mul_rev (s : Kˣ) (hN : Even N) (i : Fin N) :
    spWeight s i * spWeight s i.rev = -1 := by
  have hv : (i.rev : ℕ) = N - (i + 1) := Fin.val_rev i
  have hi := i.isLt
  obtain ⟨M, hM⟩ := hN
  unfold spWeight
  rw [Fin.rev_rev]
  rcases lt_trichotomy i i.rev with h | h | h
  · rw [if_pos h, if_neg h.not_gt, mul_neg, ← zpow_add]
    exact congrArg _ ((congrArg _ (by omega)).trans (zpow_zero s))
  · have := congrArg Fin.val h; omega
  · rw [if_neg h.not_gt, if_pos h, neg_mul, ← zpow_add]
    exact congrArg _ ((congrArg _ (by omega)).trans (zpow_zero s))

variable [LinearOrder K] [IsStrictOrderedRing K]

omit [LinearOrder K] [IsStrictOrderedRing K] in
lemma subsingleton_TPow_zero (n : ℕ) : Subsingleton (TPow K (Fin 0 → K) (n + 2)) := by
  refine subsingleton_of_forall_eq 0 fun u => ?_
  obtain ⟨g, rfl⟩ := exists_sum_tmul (Pi.basisFun K (Fin 0)) u
  exact Finset.sum_empty

/-- The kernel statement for `Ř` with weights for which `d_i d_{i'}` does not depend on `i`. -/
theorem vector_ker_le {q q' r r' : K} (hd : ∀ i, d i * d i.rev = ε)
    (h : IsBMW q q' r r' (rMat q q' d) (cupT d) (capT d)) {n k : ℕ} (hk : 2 * k < n)
    {A : Type*} [Ring A] [Algebra K A]
    (θ : BMW (n + 1) (q - q') r r' (capT d (cupT d)) →ₐ[K] A)
    (hθ : ∀ s : K, s • cups (fun i => θ (BMW.E i)) k = 0 → s = 0)
    {x : BMW (n + 1) (q - q') r r' (capT d (cupT d))} (hx : x ∈ tower K BMW.T BMW.E k)
    (h0 : θ x = 0) : tensorRep h n x = 0 := by
  cases N with
  | zero =>
    have := subsingleton_TPow_zero (K := K) n
    exact LinearMap.ext fun _ => Subsingleton.elim _ _
  | succ N =>
    refine tensorRep_ker_le h hasON_stdForm (adj_rMat q q' hd) (adj_capCup hd)
      (e 0 ⊗ₜ e (Fin.rev 0)) ?_ hk θ hθ hx h0
    rw [capCup_apply, if_pos ⟨rfl, Fin.rev_rev 0⟩]
    exact Units.ne_zero _

/-- Linear independence passes from the action through `Ř` to every representation `θ` of the same
BMW algebra in which the closing element is torsion-free, also over a larger ring. -/
theorem vector_linearIndependent {q q' r r' : K} (hd : ∀ i, d i * d i.rev = ε)
    (h : IsBMW q q' r r' (rMat q q' d) (cupT d) (capT d)) {n k : ℕ} (hk : 2 * k < n)
    {L A κ : Type*} [CommRing L] [Algebra K L] [Fintype κ] (l : Module.Basis κ K L) [Ring A]
    [Algebra K A] [Algebra L A] [IsScalarTower K L A]
    (θ : BMW (n + 1) (q - q') r r' (capT d (cupT d)) →ₐ[K] A)
    (hθ : ∀ s : L, s • cups (fun i => θ (BMW.E i)) k = 0 → s = 0) {ι : Type*} [Fintype ι]
    {w : ι → BMW (n + 1) (q - q') r r' (capT d (cupT d))}
    (hw : ∀ i, w i ∈ tower K BMW.T BMW.E k)
    (hi : LinearIndependent K fun i => tensorRep h n (w i)) :
    LinearIndependent L fun i => θ (w i) := by
  cases N with
  | zero =>
    have := subsingleton_TPow_zero (K := K) n
    have hι : IsEmpty ι := ⟨fun i =>
      one_ne_zero (α := K) (by
        classical
        have h1 := Fintype.linearIndependent_iff.mp hi (fun _ => 1)
          (LinearMap.ext fun _ => Subsingleton.elim _ _) i
        exact h1)⟩
    exact linearIndependent_empty_type
  | succ N =>
    refine tensorRep_linearIndependent h hasON_stdForm (adj_rMat q q' hd) (adj_capCup hd)
      (e 0 ⊗ₜ e (Fin.rev 0)) ?_ hk l θ hθ hw hi
    rw [capCup_apply, if_pos ⟨rfl, Fin.rev_rev 0⟩]
    exact Units.ne_zero _

/-- **`so(N)`, every `N`.** If `θ` is a representation of the BMW algebra of `so(N)` in which
`e_0 e_2 ⋯ e_{2k}` is torsion-free, then `θ x = 0` implies that `x` acts by zero through the
`R`-matrix, for `x` on the first `k + 1` strands. -/
theorem so_ker_le (s : Kˣ) (N : ℕ) {n k : ℕ} (hk : 2 * k < n) {A : Type*} [Ring A] [Algebra K A]
    (θ : BMW (n + 1) _ _ _ _ →ₐ[K] A)
    (hθ : ∀ c : K, c • cups (fun i => θ (BMW.E i)) k = 0 → c = 0)
    {x : BMW (n + 1) _ _ _ _} (hx : x ∈ tower K BMW.T BMW.E k) (h0 : θ x = 0) :
    soRep s N n x = 0 :=
  vector_ker_le (soWeight_mul_rev s) (so_isBMW s N) hk θ hθ hx h0

/-- **`sp(N)`, every even `N`.** The same statement for the BMW algebra of `sp(N)`. -/
theorem sp_ker_le (s : Kˣ) {N : ℕ} (hN : Even N) {n k : ℕ} (hk : 2 * k < n) {A : Type*} [Ring A]
    [Algebra K A] (θ : BMW (n + 1) _ _ _ _ →ₐ[K] A)
    (hθ : ∀ c : K, c • cups (fun i => θ (BMW.E i)) k = 0 → c = 0)
    {x : BMW (n + 1) _ _ _ _} (hx : x ∈ tower K BMW.T BMW.E k) (h0 : θ x = 0) :
    spRep s hN n x = 0 :=
  vector_ker_le (spWeight_mul_rev s hN) (sp_isBMW s hN) hk θ hθ hx h0

/-- **`so(N)`, every `N`**: elements on the first `k + 1` strands that act linearly independently
through the `R`-matrix are linearly independent in `θ`, also over a larger ring `L`. -/
theorem so_linearIndependent (s : Kˣ) (N : ℕ) {n k : ℕ} (hk : 2 * k < n) {L A κ : Type*}
    [CommRing L] [Algebra K L] [Fintype κ] (l : Module.Basis κ K L) [Ring A] [Algebra K A]
    [Algebra L A] [IsScalarTower K L A] (θ : BMW (n + 1) _ _ _ _ →ₐ[K] A)
    (hθ : ∀ c : L, c • cups (fun i => θ (BMW.E i)) k = 0 → c = 0) {ι : Type*} [Fintype ι]
    {w : ι → BMW (n + 1) _ _ _ _} (hw : ∀ i, w i ∈ tower K BMW.T BMW.E k)
    (hi : LinearIndependent K fun i => soRep s N n (w i)) : LinearIndependent L fun i => θ (w i) :=
  vector_linearIndependent (soWeight_mul_rev s) (so_isBMW s N) hk l θ hθ hw hi

/-- **`sp(N)`, every even `N`**: the same statement. -/
theorem sp_linearIndependent (s : Kˣ) {N : ℕ} (hN : Even N) {n k : ℕ} (hk : 2 * k < n)
    {L A κ : Type*} [CommRing L] [Algebra K L] [Fintype κ] (l : Module.Basis κ K L) [Ring A]
    [Algebra K A] [Algebra L A] [IsScalarTower K L A] (θ : BMW (n + 1) _ _ _ _ →ₐ[K] A)
    (hθ : ∀ c : L, c • cups (fun i => θ (BMW.E i)) k = 0 → c = 0) {ι : Type*} [Fintype ι]
    {w : ι → BMW (n + 1) _ _ _ _} (hw : ∀ i, w i ∈ tower K BMW.T BMW.E k)
    (hi : LinearIndependent K fun i => spRep s hN n (w i)) :
    LinearIndependent L fun i => θ (w i) :=
  vector_linearIndependent (spWeight_mul_rev s hN) (sp_isBMW s hN) hk l θ hθ hw hi

end Vector

end QOU.KohnoBCD.BMWTensor
