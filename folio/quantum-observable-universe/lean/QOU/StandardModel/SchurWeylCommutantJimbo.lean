import QOU.StandardModel.ColourBridge
import QOU.StandardModel.SchurWeylCommutantRing
import Mathlib.Algebra.Polynomial.Laurent
import QOU.StandardModel.SchurWeylCommutantQ

/-!
# The commutant half of three-strand Schur–Weyl duality for Jimbo's `U_q(sl₃)` action

`ColourBridge.lean` proves that the iterated Jimbo coproducts `Δ²E_i`, `Δ²F_i`, `Δ²K_i` on
`V ⊗ V ⊗ V`, `V = R³`, commute with the two strand crossings `Ř₁ = rc1End q qi` and
`Ř₂ = rc2End q qi` (`jimbo_three_strand_commutes`). This file proves the converse for any
commutative ring `R` with `q * qi = 1` in which `q - 1`, `q² - 1` and `q³ - 1` are
non-zero-divisors: every endomorphism commuting with the Jimbo action lies in the algebra the two
crossings generate (`jimbo_schurWeyl_commutant`, `jimbo_commutant_iff`). The argument is
elementary, ring-first and division-free; every coefficient it divides by is a power of `q`.

1. **Weight step.** `Δ²K_i` is diagonal with eigenvalue `q ^ #i · qi ^ #(i+1)`. It fixes `e₀₁₂`,
   so `T e₀₁₂` vanishes off the six permutation tuples: on every other tuple one of the two
   eigenvalues is `q ^ m` or `qi ^ m` with `1 ≤ m ≤ 3`.
2. **Matching operator.** With `P_k = Ř_k - (q - qi)`, `P_k e_v = e_{s_k v}` whenever `v` is
   increasing at the pair `k` (`rCheckN` puts `q - qi` on the increasing pair). So the six
   permutation tuples are `e₀₁₂, P₁e₀₁₂, P₂e₀₁₂, P₂P₁e₀₁₂, P₁P₂e₀₁₂, P₁P₂P₁e₀₁₂`, and a combination
   `S` of words in the crossings agrees with `T` on `e₀₁₂`. `S` commutes with the Jimbo action.
3. **Value swaps.** `D := T - S` kills `e₀₁₂`; `Δ²F_i Δ²E_i e_w = α e_w + β e_{τ_i w}` with `β` a
   power of `q`, so `D` kills all six permutation tuples.
4. **Lowering by simple root vectors.** Every other tuple is, up to a power of `q`, the image of
   an already-killed tuple under one `Δ²E_i` or `Δ²F_i`. So `D = 0`.

The corollary `jimbo_commutant_iff_laurent` specialises to `ℤ[q, q⁻¹]`, `q = T 1`, `qi = T (-1)`.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.JimboColour
open QOU.IwahoriHecke.TensorEmbedGL

variable {R : Type*} [CommRing R]

/-- The three-strand index. -/
abbrev JS3 := Fin 3 × Fin 3 × Fin 3

/-- The basis vector `e_b`. -/
abbrev jev (b : JS3) : JS3 → R := Pi.single b 1

/-- The column of a kernel endomorphism on a basis vector. -/
theorem jkerEnd_col {ι : Type*} [Fintype ι] [DecidableEq ι] (k : ι → ι → R) (b : ι) :
    kerEnd k (Pi.single b (1 : R)) = fun a => k a b := by
  funext a
  simp [kerEnd_apply, Pi.single_apply]

/-- Column formula for `Δ²E_i = E ⊗ 1 ⊗ 1 + K ⊗ E ⊗ 1 + K ⊗ K ⊗ E` on a basis tuple. -/
theorem qDelta2E_single (q qi : R) (i : Fin 2) (b : JS3) :
    qDelta2E q qi i (jev b) =
      (if b.1 = i.succ then jev (i.castSucc, b.2.1, b.2.2) else 0) +
      (if b.2.1 = i.succ then kK q qi i b.1 b.1 • jev (b.1, i.castSucc, b.2.2) else 0) +
      (if b.2.2 = i.succ then (kK q qi i b.1 b.1 * kK q qi i b.2.1 b.2.1) •
        jev (b.1, b.2.1, i.castSucc) else 0) := by
  rw [qDelta2E, jev, jkerEnd_col]
  have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne
  have hne' : i.succ ≠ i.castSucc := hne.symm
  obtain ⟨b1, b2, b3⟩ := b
  funext ⟨a1, a2, a3⟩
  simp only [dE2, dEk, kronG, kronK, eK, idG, idK, Pi.add_apply, mul_add, ← add_assoc]
  congr 1
  · congr 1
    · split_ifs <;> simp_all
    · split_ifs <;> simp_all [Pi.single_apply, kK]
  · split_ifs <;> by_cases h1 : a1 = b1 <;> by_cases h2 : a2 = b2 <;>
      simp_all [kK]

/-- Column formula for `Δ²F_i = F ⊗ K⁻¹ ⊗ K⁻¹ + 1 ⊗ F ⊗ K⁻¹ + 1 ⊗ 1 ⊗ F` on a basis tuple. -/
theorem qDelta2F_single (q qi : R) (i : Fin 2) (b : JS3) :
    qDelta2F q qi i (jev b) =
      (if b.1 = i.castSucc then (kK qi q i b.2.1 b.2.1 * kK qi q i b.2.2 b.2.2) •
        jev (i.succ, b.2.1, b.2.2) else 0) +
      (if b.2.1 = i.castSucc then kK qi q i b.2.2 b.2.2 • jev (b.1, i.succ, b.2.2) else 0) +
      (if b.2.2 = i.castSucc then jev (b.1, b.2.1, i.succ) else 0) := by
  rw [qDelta2F, jev, jkerEnd_col]
  have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne
  have hne' : i.succ ≠ i.castSucc := hne.symm
  obtain ⟨b1, b2, b3⟩ := b
  funext ⟨a1, a2, a3⟩
  simp only [dF2, dFk, kronG, kronK, fK, idG, idK, Pi.add_apply, mul_add, ← add_assoc]
  congr 1
  · congr 1
    · split_ifs <;> by_cases h2 : a2 = b2 <;> by_cases h3 : a3 = b3 <;>
        simp_all [kK]
    · split_ifs <;> by_cases h1 : a1 = b1 <;> by_cases h3 : a3 = b3 <;>
        simp_all [kK]
  · split_ifs <;> by_cases h1 : a1 = b1 <;> by_cases h2 : a2 = b2 <;>
      simp_all

/-- Number of entries of a tuple equal to `c`. -/
def jcnt (c : Fin 3) (b : JS3) : ℕ :=
  (if b.1 = c then 1 else 0) + (if b.2.1 = c then 1 else 0) + (if b.2.2 = c then 1 else 0)

theorem jkK_diag (q qi : R) (i : Fin 2) (c : Fin 3) :
    kK q qi i c c = q ^ (if c = i.castSucc then 1 else 0) * qi ^ (if c = i.succ then 1 else 0) := by
  have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne
  unfold kK
  by_cases h1 : c = i.castSucc
  · subst h1; simp [hne]
  · by_cases h2 : c = i.succ <;> simp [h1, h2, Ne.symm hne]

theorem dK2_apply (q qi : R) (i : Fin 2) (a b : JS3) :
    dK2 q qi i a b =
      if a = b then q ^ jcnt i.castSucc b * qi ^ jcnt i.succ b else 0 := by
  obtain ⟨a1, a2, a3⟩ := a
  obtain ⟨b1, b2, b3⟩ := b
  simp only [dK2, dKk, kronG, kronK]
  by_cases h : (a1, a2, a3) = (b1, b2, b3)
  · rw [if_pos h]
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, rfl, rfl⟩ := h
    rw [jkK_diag, jkK_diag, jkK_diag]
    simp only [jcnt, pow_add]
    ring
  · rw [if_neg h]
    simp only [Prod.mk.injEq, not_and_or] at h
    rcases h with h | h | h <;> simp [kK, h]

/-- `Δ²K_i` acts diagonally, by `q ^ #i · qi ^ #(i+1)`. -/
theorem qDelta2K_apply (q qi : R) (i : Fin 2) (v : JS3 → R) (u : JS3) :
    qDelta2K q qi i v u = q ^ jcnt i.castSucc u * qi ^ jcnt i.succ u * v u := by
  rw [qDelta2K, kerEnd_apply, Finset.sum_eq_single u]
  · rw [dK2_apply, if_pos rfl]
  · intro c _ hc
    rw [dK2_apply, if_neg (Ne.symm hc), zero_mul]
  · simp

/-- Entry formula for `rc1N` (kept local so no matrix API is named here). -/
theorem jsw_rc1N_entry (q qi : R) (a b : JS3) :
    rc1N (d := 3) q qi a b = rCheckN q qi (a.1, a.2.1) (b.1, b.2.1) * (if a.2.2 = b.2.2 then 1 else 0) := rfl

/-- Entry formula for `rc2N`. -/
theorem jsw_rc2N_entry (q qi : R) (a b : JS3) :
    rc2N (d := 3) q qi a b = (if a.1 = b.1 then 1 else 0) * rCheckN q qi (a.2.1, a.2.2) (b.2.1, b.2.2) := rfl

/-- `P₁ = Ř₁ - (q - qi)` swaps the first two entries of a tuple increasing there. -/
theorem jP1_single (q qi : R) (b : JS3) (h : b.1 < b.2.1) :
    (rc1End q qi - (q - qi) • 1) (jev b) = jev (b.2.1, b.1, b.2.2) := by
  rw [LinearMap.sub_apply, rc1End, jev, jkerEnd_col]
  obtain ⟨b1, b2, b3⟩ := b
  have hne : b1 ≠ b2 := h.ne
  have hlt : ¬ b2 < b1 := not_lt.mpr h.le
  simp only at h hne hlt
  funext ⟨a1, a2, a3⟩
  simp only [jsw_rc1N_entry, rCheckN_apply, Pi.single_apply, Prod.mk.injEq,
    Pi.sub_apply, LinearMap.smul_apply, Module.End.one_apply, Pi.smul_apply, smul_eq_mul]
  by_cases e1 : a1 = b1 <;> by_cases e2 : a2 = b2 <;> by_cases e3 : a3 = b3 <;>
    by_cases f1 : a1 = b2 <;> by_cases f2 : a2 = b1 <;> simp_all

/-- `P₂ = Ř₂ - (q - qi)` swaps the last two entries of a tuple increasing there. -/
theorem jP2_single (q qi : R) (b : JS3) (h : b.2.1 < b.2.2) :
    (rc2End q qi - (q - qi) • 1) (jev b) = jev (b.1, b.2.2, b.2.1) := by
  rw [LinearMap.sub_apply, rc2End, jev, jkerEnd_col]
  obtain ⟨b1, b2, b3⟩ := b
  have hne : b2 ≠ b3 := h.ne
  have hlt : ¬ b3 < b2 := not_lt.mpr h.le
  simp only at h hne hlt
  funext ⟨a1, a2, a3⟩
  simp only [jsw_rc2N_entry, rCheckN_apply, Pi.single_apply, Prod.mk.injEq,
    Pi.sub_apply, LinearMap.smul_apply, Module.End.one_apply, Pi.smul_apply, smul_eq_mul]
  by_cases e1 : a1 = b1 <;> by_cases e2 : a2 = b2 <;> by_cases e3 : a3 = b3 <;>
    by_cases f1 : a2 = b3 <;> by_cases f2 : a3 = b2 <;> simp_all

/-- If `D` commutes with `X`, kills `e_w`, and `X e_w` is a unit times `e_u`, then `D` kills `e_u`. -/
theorem jkill_of {D X : Module.End R (JS3 → R)} (hX : D ∘ₗ X = X ∘ₗ D) {w : JS3}
    (hw : D (jev w) = 0) (u : JS3) (h0 : ∀ a, a ≠ u → X (jev w) a = 0)
    (hu : IsUnit (X (jev w) u)) : D (jev u) = 0 := by
  have hXw : X (jev w) = X (jev w) u • jev u := by
    funext a
    by_cases ha : a = u
    · subst ha; simp [jev]
    · simp [jev, ha, h0 a ha]
  exact kill_of_commute_smul D.toAddMonoidHom X.toAddMonoidHom (fun c v => D.map_smul c v)
    (fun v => LinearMap.congr_fun hX v) hu hw hXw

/-- Value-swap step: `F E e_w = α e_w + β e_u` with `β` a unit. -/
theorem jkill_swap {D E F : Module.End R (JS3 → R)} (hE : D ∘ₗ E = E ∘ₗ D)
    (hF : D ∘ₗ F = F ∘ₗ D) {w : JS3} (hw : D (jev w) = 0) (u : JS3) (hwu : u ≠ w)
    (h0 : ∀ a, a ≠ w → a ≠ u → F (E (jev w)) a = 0) (hu : IsUnit (F (E (jev w)) u)) :
    D (jev u) = 0 := by
  have hv : F (E (jev w)) = F (E (jev w)) w • jev w + F (E (jev w)) u • jev u := by
    funext a
    by_cases ha : a = w
    · subst ha; simp [jev, hwu]
    · by_cases hb : a = u
      · subst hb; simp [jev, ha]
      · simp [jev, ha, hb, h0 a ha hb]
  exact kill_swap_smul D.toAddMonoidHom E.toAddMonoidHom F.toAddMonoidHom
    (fun c v => D.map_smul c v) (fun v => LinearMap.congr_fun hE v)
    (fun v => LinearMap.congr_fun hF v) hu hw hv

variable {q qi : R}

/-- The commuting relations of `T` with the Jimbo action on three strands. -/
def JimboCommutes (q qi : R) (T : Module.End R (JS3 → R)) : Prop :=
  ∀ i : Fin 2, T ∘ₗ qDelta2E q qi i = qDelta2E q qi i ∘ₗ T ∧
    T ∘ₗ qDelta2F q qi i = qDelta2F q qi i ∘ₗ T ∧ T ∘ₗ qDelta2K q qi i = qDelta2K q qi i ∘ₗ T

/-- **Weight step.** `T e₀₁₂` is annihilated by `q ^ #i · qi ^ #(i+1) - 1` at every tuple. -/
theorem jimbo_weight (hq : q * qi = 1) (T : Module.End R (JS3 → R))
    (hT : JimboCommutes q qi T) (i : Fin 2) (u : JS3) :
    (q ^ jcnt i.castSucc u * qi ^ jcnt i.succ u - 1) * T (jev ((0, 1, 2) : JS3)) u = 0 := by
  have hK0 : qDelta2K q qi i (jev ((0, 1, 2) : JS3)) = jev ((0, 1, 2) : JS3) := by
    funext v
    rw [qDelta2K_apply]
    by_cases hv : v = (0, 1, 2)
    · subst hv
      fin_cases i <;> simp [jcnt, hq]
    · simp [jev, hv]
  have h := LinearMap.congr_fun (hT i).2.2 (jev ((0, 1, 2) : JS3))
  rw [LinearMap.comp_apply, LinearMap.comp_apply, hK0] at h
  have := congrFun h u
  rw [qDelta2K_apply] at this
  rw [sub_mul, one_mul, ← this, sub_self]

/-- `T e₀₁₂` is a combination of the six permutation tuples. -/
theorem jimbo_T_single_012 (hq : q * qi = 1)
    (hpow : ∀ n : ℕ, 0 < n → n ≤ 3 → ∀ r : R, (q ^ n - 1) * r = 0 → r = 0)
    (T : Module.End R (JS3 → R)) (hT : JimboCommutes q qi T) :
    T (jev ((0, 1, 2) : JS3)) =
      T (jev ((0, 1, 2) : JS3)) (0, 1, 2) • jev ((0, 1, 2) : JS3) +
      T (jev ((0, 1, 2) : JS3)) (1, 0, 2) • jev ((1, 0, 2) : JS3) +
      T (jev ((0, 1, 2) : JS3)) (0, 2, 1) • jev ((0, 2, 1) : JS3) +
      T (jev ((0, 1, 2) : JS3)) (1, 2, 0) • jev ((1, 2, 0) : JS3) +
      T (jev ((0, 1, 2) : JS3)) (2, 0, 1) • jev ((2, 0, 1) : JS3) +
      T (jev ((0, 1, 2) : JS3)) (2, 1, 0) • jev ((2, 1, 0) : JS3) := by
  funext u
  have w0 := jimbo_weight hq T hT 0 u
  have w1 := jimbo_weight hq T hT 1 u
  fin_cases u <;> simp [jev, Prod.ext_iff] <;>
    first
    | exact jweight_cancel hq hpow _ _ (by decide) (by decide) (by decide) w0
    | exact jweight_cancel hq hpow _ _ (by decide) (by decide) (by decide) w1

/-- Elements of the algebra generated by the crossings commute with every operator commuting with
both crossings. -/
theorem jadjoin_comp_comm {X : Module.End R (JS3 → R)}
    (h1 : rc1End q qi ∘ₗ X = X ∘ₗ rc1End q qi) (h2 : rc2End q qi ∘ₗ X = X ∘ₗ rc2End q qi)
    {y : Module.End R (JS3 → R)} (hy : y ∈ Algebra.adjoin R {rc1End q qi, rc2End q qi}) :
    y ∘ₗ X = X ∘ₗ y := by
  have hle : Algebra.adjoin R {rc1End q qi, rc2End q qi} ≤ Subalgebra.centralizer R {X} := by
    rw [Algebra.adjoin_le_iff]
    rintro z (rfl | rfl) <;> rw [SetLike.mem_coe, Subalgebra.mem_centralizer_iff] <;>
      rintro g rfl
    · exact h1.symm
    · exact h2.symm
  exact ((Subalgebra.mem_centralizer_iff R).mp (hle hy) _ rfl).symm

/-- **Jimbo–Schur–Weyl, commutant half, three strands.** Over a commutative ring with
`q * qi = 1` in which `q - 1`, `q² - 1`, `q³ - 1` are non-zero-divisors, every endomorphism of
`(R³)^{⊗3}` commuting with the Jimbo action of `U_q(sl₃)` lies in the algebra generated by the two
strand crossings. -/
theorem jimbo_schurWeyl_commutant (hq : q * qi = 1)
    (hpow : ∀ n : ℕ, 0 < n → n ≤ 3 → ∀ r : R, (q ^ n - 1) * r = 0 → r = 0)
    (T : Module.End R (JS3 → R)) (hT : JimboCommutes q qi T) :
    T ∈ Algebra.adjoin R {rc1End q qi, rc2End q qi} := by
  have hU : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hq
  have hUi : IsUnit qi := IsUnit.of_mul_eq_one (a := qi) q (by rw [mul_comm, hq])
  set A := Algebra.adjoin R {rc1End q qi, rc2End q qi} with hA
  have hs1 : rc1End q qi ∈ A := Algebra.subset_adjoin (Set.mem_insert _ _)
  have hs2 : rc2End q qi ∈ A :=
    Algebra.subset_adjoin (Set.mem_insert_of_mem _ (Set.mem_singleton _))
  set P1 := rc1End q qi - (q - qi) • (1 : Module.End R (JS3 → R)) with hP1
  set P2 := rc2End q qi - (q - qi) • (1 : Module.End R (JS3 → R)) with hP2
  have hP1A : P1 ∈ A := A.sub_mem hs1 (A.smul_mem A.one_mem _)
  have hP2A : P2 ∈ A := A.sub_mem hs2 (A.smul_mem A.one_mem _)
  set c : JS3 → R := T (jev ((0, 1, 2) : JS3)) with hc
  set S : Module.End R (JS3 → R) :=
    c (0, 1, 2) • 1 + c (1, 0, 2) • P1 + c (0, 2, 1) • P2 + c (1, 2, 0) • (P2 * P1) +
      c (2, 0, 1) • (P1 * P2) + c (2, 1, 0) • (P1 * P2 * P1) with hSdef
  have hS : S ∈ A := by
    refine A.add_mem (A.add_mem (A.add_mem (A.add_mem (A.add_mem ?_ ?_) ?_) ?_) ?_) ?_
    · exact A.smul_mem A.one_mem _
    · exact A.smul_mem hP1A _
    · exact A.smul_mem hP2A _
    · exact A.smul_mem (A.mul_mem hP2A hP1A) _
    · exact A.smul_mem (A.mul_mem hP1A hP2A) _
    · exact A.smul_mem (A.mul_mem (A.mul_mem hP1A hP2A) hP1A) _
  have e1 : P1 (jev ((0, 1, 2) : JS3)) = jev ((1, 0, 2) : JS3) := jP1_single q qi _ (by decide)
  have e2 : P2 (jev ((0, 1, 2) : JS3)) = jev ((0, 2, 1) : JS3) := jP2_single q qi _ (by decide)
  have e21 : P2 (jev ((1, 0, 2) : JS3)) = jev ((1, 2, 0) : JS3) := jP2_single q qi _ (by decide)
  have e12 : P1 (jev ((0, 2, 1) : JS3)) = jev ((2, 0, 1) : JS3) := jP1_single q qi _ (by decide)
  have e121 : P1 (jev ((1, 2, 0) : JS3)) = jev ((2, 1, 0) : JS3) := jP1_single q qi _ (by decide)
  have hSe : S (jev ((0, 1, 2) : JS3)) = T (jev ((0, 1, 2) : JS3)) := by
    rw [jimbo_T_single_012 hq hpow T hT]
    simp only [hSdef, LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply,
      Module.End.mul_apply, e1, e2, e21, e12, e121, hc]
  set D := T - S with hDdef
  have hcomm : ∀ X : Module.End R (JS3 → R), T ∘ₗ X = X ∘ₗ T →
      rc1End q qi ∘ₗ X = X ∘ₗ rc1End q qi → rc2End q qi ∘ₗ X = X ∘ₗ rc2End q qi →
      D ∘ₗ X = X ∘ₗ D := fun X hTX h1 h2 => by
    rw [hDdef, LinearMap.sub_comp, LinearMap.comp_sub, hTX, jadjoin_comp_comm h1 h2 hS]
  have hJ := jimbo_three_strand_commutes q qi hq
  have hE : ∀ i, D ∘ₗ qDelta2E q qi i = qDelta2E q qi i ∘ₗ D := fun i =>
    hcomm _ (hT i).1 (hJ i).1.1 (hJ i).2.1
  have hF : ∀ i, D ∘ₗ qDelta2F q qi i = qDelta2F q qi i ∘ₗ D := fun i =>
    hcomm _ (hT i).2.1 (hJ i).1.2.1 (hJ i).2.2.1
  -- the six permutation tuples
  have p012 : D (jev ((0, 1, 2) : JS3)) = 0 := by
    rw [hDdef, LinearMap.sub_apply, hSe, sub_self]
  have p102 : D (jev ((1, 0, 2) : JS3)) = 0 :=
    jkill_swap (hE 0) (hF 0) p012 _ (by decide)
      (fun a ha hb => by simp [qDelta2E_single, qDelta2F_single, ha, hb])
      (by simp [qDelta2E_single, qDelta2F_single, kK, hU, hUi])
  have p021 : D (jev ((0, 2, 1) : JS3)) = 0 :=
    jkill_swap (hE 1) (hF 1) p012 _ (by decide)
      (fun a ha hb => by simp [qDelta2E_single, qDelta2F_single, ha, hb])
      (by simp [qDelta2E_single, qDelta2F_single, kK, hU, hUi])
  have p201 : D (jev ((2, 0, 1) : JS3)) = 0 :=
    jkill_swap (hE 1) (hF 1) p102 _ (by decide)
      (fun a ha hb => by simp [qDelta2E_single, qDelta2F_single, ha, hb])
      (by simp [qDelta2E_single, qDelta2F_single, kK, hU, hUi])
  have p120 : D (jev ((1, 2, 0) : JS3)) = 0 :=
    jkill_swap (hE 0) (hF 0) p021 _ (by decide)
      (fun a ha hb => by simp [qDelta2E_single, qDelta2F_single, ha, hb])
      (by simp [qDelta2E_single, qDelta2F_single, kK, hU, hUi])
  have p210 : D (jev ((2, 1, 0) : JS3)) = 0 :=
    jkill_swap (hE 1) (hF 1) p120 _ (by decide)
      (fun a ha hb => by simp [qDelta2E_single, qDelta2F_single, ha, hb])
      (by simp [qDelta2E_single, qDelta2F_single, kK, hU, hUi])
  -- lowering by simple root vectors
  have p002 : D (jev ((0, 0, 2) : JS3)) = 0 :=
    jkill_of (hE 0) p012 _ (fun a ha => by simp [qDelta2E_single, ha])
      (by simp [qDelta2E_single, kK, hU])
  have p020 : D (jev ((0, 2, 0) : JS3)) = 0 :=
    jkill_of (hE 0) p021 _ (fun a ha => by simp [qDelta2E_single, ha])
      (by simp [qDelta2E_single, kK, hU])
  have p200 : D (jev ((2, 0, 0) : JS3)) = 0 :=
    jkill_of (hE 0) p201 _ (fun a ha => by simp [qDelta2E_single, ha])
      (by simp [qDelta2E_single, kK, hU])
  have p011 : D (jev ((0, 1, 1) : JS3)) = 0 :=
    jkill_of (hE 1) p012 _ (fun a ha => by simp [qDelta2E_single, ha])
      (by simp [qDelta2E_single, kK, hU])
  have p101 : D (jev ((1, 0, 1) : JS3)) = 0 :=
    jkill_of (hE 1) p102 _ (fun a ha => by simp [qDelta2E_single, ha])
      (by simp [qDelta2E_single, kK, hU])
  have p110 : D (jev ((1, 1, 0) : JS3)) = 0 :=
    jkill_of (hE 1) p120 _ (fun a ha => by simp [qDelta2E_single, ha])
      (by simp [qDelta2E_single, kK, hU])
  have p112 : D (jev ((1, 1, 2) : JS3)) = 0 :=
    jkill_of (hF 0) p012 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single, kK, hU])
  have p121 : D (jev ((1, 2, 1) : JS3)) = 0 :=
    jkill_of (hF 0) p021 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single, kK, hU])
  have p211 : D (jev ((2, 1, 1) : JS3)) = 0 :=
    jkill_of (hF 0) p201 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single, kK, hU])
  have p022 : D (jev ((0, 2, 2) : JS3)) = 0 :=
    jkill_of (hF 1) p012 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single, kK, hU])
  have p202 : D (jev ((2, 0, 2) : JS3)) = 0 :=
    jkill_of (hF 1) p102 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single, kK, hU])
  have p220 : D (jev ((2, 2, 0) : JS3)) = 0 :=
    jkill_of (hF 1) p120 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single, kK, hU])
  have p001 : D (jev ((0, 0, 1) : JS3)) = 0 :=
    jkill_of (hE 1) p002 _ (fun a ha => by simp [qDelta2E_single, ha])
      (by simp [qDelta2E_single, kK])
  have p010 : D (jev ((0, 1, 0) : JS3)) = 0 :=
    jkill_of (hE 1) p020 _ (fun a ha => by simp [qDelta2E_single, ha])
      (by simp [qDelta2E_single, kK])
  have p100 : D (jev ((1, 0, 0) : JS3)) = 0 :=
    jkill_of (hE 1) p200 _ (fun a ha => by simp [qDelta2E_single, ha])
      (by simp [qDelta2E_single])
  have p122 : D (jev ((1, 2, 2) : JS3)) = 0 :=
    jkill_of (hF 0) p022 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single, kK])
  have p212 : D (jev ((2, 1, 2) : JS3)) = 0 :=
    jkill_of (hF 0) p202 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single, kK])
  have p221 : D (jev ((2, 2, 1) : JS3)) = 0 :=
    jkill_of (hF 0) p220 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single])
  have p000 : D (jev ((0, 0, 0) : JS3)) = 0 :=
    jkill_of (hE 0) p001 _ (fun a ha => by simp [qDelta2E_single, ha])
      (by simp [qDelta2E_single, kK, hU])
  have p111 : D (jev ((1, 1, 1) : JS3)) = 0 :=
    jkill_of (hF 0) p011 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single, kK, hU])
  have p222 : D (jev ((2, 2, 2) : JS3)) = 0 :=
    jkill_of (hF 1) p122 _ (fun a ha => by simp [qDelta2F_single, ha])
      (by simp [qDelta2F_single, kK, hU])
  have hall : ∀ u : JS3, D (jev u) = 0 := by
    intro u
    fin_cases u <;> assumption
  have hD0 : D = 0 := by
    refine LinearMap.pi_ext fun u x => ?_
    have hx : Pi.single u x = x • (jev u : JS3 → R) := by
      funext a; simp [jev, Pi.single_apply]
    rw [hx, map_smul, hall u, smul_zero, LinearMap.zero_apply]
  have hTS : T = S := sub_eq_zero.mp hD0
  rw [hTS]
  exact hS

/-- **The commutant of the three-strand Jimbo action is the crossing algebra.** Under the same
hypotheses, `T` commutes with every `Δ²E_i`, `Δ²F_i`, `Δ²K_i` iff `T` lies in the algebra
generated by `Ř₁` and `Ř₂`. The direction from the algebra is `jimbo_three_strand_commutes`. -/
theorem jimbo_commutant_iff (hq : q * qi = 1)
    (hpow : ∀ n : ℕ, 0 < n → n ≤ 3 → ∀ r : R, (q ^ n - 1) * r = 0 → r = 0)
    (T : Module.End R (JS3 → R)) :
    JimboCommutes q qi T ↔ T ∈ Algebra.adjoin R {rc1End q qi, rc2End q qi} := by
  refine ⟨jimbo_schurWeyl_commutant hq hpow T, fun hT i => ?_⟩
  have hJ := jimbo_three_strand_commutes q qi hq i
  exact ⟨jadjoin_comp_comm hJ.1.1 hJ.2.1 hT, jadjoin_comp_comm hJ.1.2.1 hJ.2.2.1 hT,
    jadjoin_comp_comm hJ.1.2.2 hJ.2.2.2 hT⟩

end QOU.StandardModel.JimboColour

namespace QOU.StandardModel.JimboColour

open LaurentPolynomial

/-- **Jimbo–Schur–Weyl on three strands over `ℤ[q, q⁻¹]`.** With `q = T 1` and `qi = T (-1)`, the
commutant of the Jimbo action of `U_q(sl₃)` on `(ℤ[q,q⁻¹]³)^{⊗3}` is the algebra generated by the
two strand crossings. -/
theorem jimbo_commutant_iff_laurent
    (Tm : Module.End (LaurentPolynomial ℤ) (JS3 → LaurentPolynomial ℤ)) :
    JimboCommutes (T 1) (T (-1)) Tm ↔
      Tm ∈ Algebra.adjoin (LaurentPolynomial ℤ) {rc1End (T 1) (T (-1)), rc2End (T 1) (T (-1))} :=
  jimbo_commutant_iff (by rw [← T_add]; simp)
    (fun n hn _ r h => laurent_T_pow_sub_one_nzd n hn r h) Tm

/-- **Every item of the page.** (1) If `2` and `3` are non-zero-divisors of the commutative ring, an
endomorphism of `V^{⊗3}`, `V` free of rank `3`, commutes with the primitive coproducts of all
traceless `x` iff it lies in the algebra generated by the two crossings at `q = 1`; for example
over `ℤ`, and over every domain of characteristic `0`. (2) If `q - 1`, `q² - 1`, `q³ - 1` are
non-zero-divisors, an endomorphism commutes with the iterated Jimbo coproducts of all `E_i`, `F_i`,
`K_i` iff it lies in the algebra generated by the two crossings; for example over `ℤ[q, q⁻¹]`. -/
theorem schur_weyl_commutant_every_item :
    (∀ {K : Type*} [CommRing K], (∀ r : K, 2 * r = 0 → r = 0) → (∀ r : K, 3 * r = 0 → r = 0) →
      ∀ T : Module.End K (SW3 → K),
        (∀ x ∈ slEnd K, T ∘ₗ lie3End x = lie3End x ∘ₗ T) ↔
          T ∈ Algebra.adjoin K {rc1End (1 : K) 1, rc2End (1 : K) 1}) ∧
    (∀ {K : Type*} [CommRing K] [IsDomain K] [CharZero K],
      (∀ r : K, 2 * r = 0 → r = 0) ∧ ∀ r : K, 3 * r = 0 → r = 0) ∧
    (∀ {R : Type*} [CommRing R] (q qi : R), q * qi = 1 → (∀ r : R, (q - 1) * r = 0 → r = 0) →
      (∀ r : R, (q ^ 2 - 1) * r = 0 → r = 0) → (∀ r : R, (q ^ 3 - 1) * r = 0 → r = 0) →
      ∀ T : Module.End R (JS3 → R),
        JimboCommutes q qi T ↔ T ∈ Algebra.adjoin R {rc1End q qi, rc2End q qi}) ∧
    ∀ Tm : Module.End (LaurentPolynomial ℤ) (JS3 → LaurentPolynomial ℤ),
      JimboCommutes (T 1) (T (-1)) Tm ↔
        Tm ∈ Algebra.adjoin (LaurentPolynomial ℤ) {rc1End (T 1) (T (-1)), rc2End (T 1) (T (-1))} := by
  refine ⟨fun {K} _ h2 h3 T => ⟨schurWeyl_commutant h2 h3 T, fun hT x hx => sw_adjoin_commutes hT hx⟩,
    fun {K} _ _ _ => ⟨fun r h => (mul_eq_zero.mp h).resolve_left (by norm_num),
      fun r h => (mul_eq_zero.mp h).resolve_left (by norm_num)⟩,
    fun {R} _ q qi hq h1 h2 h3 T => jimbo_commutant_iff hq (fun n hn hn3 => ?_) T,
    jimbo_commutant_iff_laurent⟩
  obtain rfl | rfl | rfl : n = 1 ∨ n = 2 ∨ n = 3 := by omega
  · simpa only [pow_one] using h1
  · exact h2
  · exact h3

end QOU.StandardModel.JimboColour
