import BraidKnotOctonion.BMWPermutation
import BraidKnotOctonion.BrauerRestrict
import BraidKnotOctonion.BrauerSkein

/-!
# Families of vector representations of the BMW algebra

`IsVectorFamily ε d` collects what the comparison with the KZ monodromy uses of the weights
`d s : Fin N → Kˣ`, `s ∈ Kˣ`: they are `±s^k`, `d_i d_{i'} = ε`, and `Ř` satisfies the relations of
the BMW algebra with `q = s²` and `r = ε q^{ε - N}`. The two families are `so(N)`, `ε = 1`
(`so_isVectorFamily`), and `sp(N)`, `ε = -1`, `N` even (`sp_isVectorFamily`).

At `s = 1` a family gives a representation of the Brauer algebra with loop value `ε N`
(`IsVectorFamily.isBMWRep_one`).
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv

universe u

section Family

variable {K : Type u} [CommRing K] {N : ℕ}

/-- A sign in `K`. -/
abbrev sgn (K : Type*) [CommRing K] (ε : ℤˣ) : Kˣ := Units.map (Int.castRingHom K).toMonoidHom ε

lemma sgn_mul_self (ε : ℤˣ) : sgn K ε * sgn K ε = 1 := by
  rw [← map_mul, Int.units_mul_self, map_one]

lemma sgn_one : sgn K 1 = 1 := map_one _

/-- `r = ε q^{ε - N}`, `q = s²`. -/
def rUnit (ε : ℤˣ) (N : ℕ) (s : Kˣ) : Kˣ := sgn K ε * (s ^ 2) ^ ((ε : ℤ) - N)

lemma rUnit_one (ε : ℤˣ) (N : ℕ) : rUnit (K := K) ε N 1 = sgn K ε := by
  rw [rUnit, one_pow, one_zpow, mul_one]

/-- Weights `d_i = ±s^k` with `d_i d_{i'} = ε` that give a representation of the BMW algebra. -/
structure IsVectorFamily (ε : ℤˣ) (d : Kˣ → Fin N → Kˣ) : Prop where
  form : ∀ i, ∃ (u : ℤˣ) (k : ℤ), ∀ s, d s i = sgn K u * s ^ k
  rev : ∀ s i, d s i * d s i.rev = sgn K ε
  bmw : ∀ s, IsBMW (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (rUnit ε N s).1 ((rUnit ε N s)⁻¹ : Kˣ).1
    (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (d s)) (cupT (d s)) (capT (d s))
  adm : Admissible (TensorProduct.comm K (Fin N → K) (Fin N → K)).toLinearMap
    ((sgn K ε : K) • capCup (cupT (d 1)) (capT (d 1))) (sgn K ε : K) (N : K)

variable {ε : ℤˣ} {d : Kˣ → Fin N → Kˣ} (h : IsVectorFamily ε d)
include h

lemma IsVectorFamily.mul_self (i : Fin N) : d 1 i * d 1 i = 1 := by
  obtain ⟨u, k, hu⟩ := h.form i
  rw [hu, one_zpow, mul_one, sgn_mul_self]

/-- **The loop value at `s = 1`** is `ε N`. -/
lemma IsVectorFamily.loop_one : capT (d 1) (cupT (d 1)) = (sgn K ε : K) * N := by
  have e1 (i : Fin N) : capT (d 1) ((d 1 i : K) • e i.rev ⊗ₜ e i) = (sgn K ε : K) := by
    rw [map_smul, capT_apply, if_pos (Fin.rev_rev i).symm, smul_eq_mul, ← Units.val_mul]
    congr 1
    have a := h.mul_self i.rev
    rw [eq_comm, ← h.rev 1 i, inv_eq_of_mul_eq_one_left a]
  rw [cupT, map_sum, Finset.sum_congr rfl fun i _ => e1 i, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul, mul_comm]

/-- **At `s = 1`** the flips and the contractions satisfy the relations of the Brauer algebra. -/
theorem IsVectorFamily.isBMWRep_one (n : ℕ) :
    IsBMWRep (n + 1) (0 : K) (sgn K ε : K) (sgn K ε : K) ((sgn K ε : K) * N)
      (fun i => strand (TensorProduct.comm K (Fin N → K) (Fin N → K)).toLinearMap n i)
      (fun i => strand (capCup (cupT (d 1)) (capT (d 1))) n i) := by
  have a := isBMWRep (h.bmw 1) n
  have hi : (sgn K ε)⁻¹ = sgn K ε := inv_eq_of_mul_eq_one_left (sgn_mul_self ε)
  rw [h.loop_one, rUnit_one, hi] at a
  simp only [one_pow, inv_one, Units.val_one, sub_self] at a
  rwa [rMat_one] at a

end Family

section Kernel

variable {K L : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing L]
  [Algebra K L] {N : ℕ} {ε : ℤˣ} {d : Kˣ → Fin N → Kˣ} {d' : Lˣ → Fin N → Lˣ}

/-- **The kernel theorem for a family**, at parameters from the ordered ring `K`. -/
theorem IsVectorFamily.ker {κ : Type*} [Fintype κ] (l : Module.Basis κ K L)
    (h : IsVectorFamily ε d) (h' : IsVectorFamily ε d') (s : Kˣ) {s' : Lˣ}
    (hs : s' = Units.map (algebraMap K L).toMonoidHom s)
    (hd : ∀ i, d' s' i = Units.map (algebraMap K L).toMonoidHom (d s i)) {n k : ℕ}
    (hk : 2 * k < n) {A : Type*} [Ring A] [Algebra L A] (θ : BMW (n + 1) _ _ _ _ →ₐ[L] A)
    (hθ : ∀ c : L, c • cups (fun i => θ (BMW.E i)) k = 0 → c = 0)
    {x : BMW (n + 1) _ _ _ _} (hx : x ∈ tower L BMW.T BMW.E k) (h0 : θ x = 0) :
    tensorRep (h'.bmw s') n x = 0 := by
  subst hs
  have e (ε : ℤˣ) : sgn L ε = Units.map (algebraMap K L).toMonoidHom (sgn K ε) :=
    Units.ext (by simp)
  have er : rUnit ε N (Units.map (algebraMap K L).toMonoidHom s) =
      Units.map (algebraMap K L).toMonoidHom (rUnit ε N s) := by
    rw [rUnit, rUnit, map_mul, map_zpow, map_pow, e]
  refine vector_ker_le_baseChange l ?_ ?_ ?_ ?_ (fun i => by rw [hd]; rfl) (h.rev s) (h.bmw s)
    (h'.bmw _) hk θ hθ hx h0
  · rw [← map_pow]; rfl
  · rw [← map_pow, ← map_inv]; rfl
  · rw [er]; rfl
  · rw [er, ← map_inv]; rfl

end Kernel

/-! ### The two families -/

section Examples

variable (K : Type u) [CommRing K] [CharZero K] (N : ℕ)

/-- **`so(N)`, every `N`.** -/
theorem so_isVectorFamily : IsVectorFamily (K := K) (N := N) 1 soWeight where
  form := soWeight_eq
  rev s i := by rw [soWeight_mul_rev, sgn_one]
  bmw s := by
    have e : rUnit 1 N s = s ^ 2 * (s ^ 2)⁻¹ ^ N := by
      rw [rUnit, sgn_one, one_mul, Units.val_one, zpow_sub, zpow_one, zpow_natCast, inv_pow]
    have h := so_isBMW s N
    have e' : (rUnit 1 N s)⁻¹ = (s ^ 2)⁻¹ * (s ^ 2) ^ N := by
      rw [e, mul_inv, inv_pow (s ^ 2) N, inv_inv]
    rw [e', e, Units.val_mul, Units.val_mul, Units.val_pow_eq_pow_val,
      Units.val_pow_eq_pow_val (s ^ 2) N]
    exact h
  adm := by
    rw [sgn_one, Units.val_one, one_smul]
    by_cases hN : N = 1
    · subst hN
      have hd (i) : soWeight (K := K) (1 : Kˣ) i = (1 : Fin 1 → Kˣ) i := by
        obtain rfl := Subsingleton.elim i 0
        rfl
      refine .inr (.inr ⟨rfl, Nat.cast_one, tensor_ext fun a b => ?_, tensor_ext fun a b => ?_⟩)
      · obtain rfl := Subsingleton.elim a 0
        obtain rfl := Subsingleton.elim b 0
        change capT (soWeight (1 : Kˣ)) ((e (0 : Fin 1) : Fin 1 → K) ⊗ₜ e (0 : Fin 1)) •
          cupT (soWeight (N := 1) (1 : Kˣ)) = (e 0 ⊗ₜ e 0 : (Fin 1 → K) ⊗[K] (Fin 1 → K))
        rw [capT_apply, if_pos (Subsingleton.elim _ _), cupT, Fin.sum_univ_one, hd]
        simp only [Pi.one_apply, inv_one, Units.val_one, one_smul]
        rfl
      · obtain rfl := Subsingleton.elim a 0
        obtain rfl := Subsingleton.elim b 0
        rfl
    · refine .inl ⟨by exact_mod_cast hN, ?_⟩
      rw [one_mul]; exact_mod_cast (Nat.succ_ne_zero (N + 1))

variable {N}

/-- **`sp(N)`, `N` even.** -/
theorem sp_isVectorFamily (hN : Even N) : IsVectorFamily (K := K) (N := N) (-1) spWeight where
  form := spWeight_eq
  rev s i := by rw [spWeight_mul_rev s hN]; exact Units.ext (by simp)
  bmw s := by
    have e1 : sgn K (-1) = -1 := Units.ext (by simp)
    have e : rUnit (-1) N s = -(s ^ 2)⁻¹ * (s ^ 2)⁻¹ ^ N := by
      rw [rUnit, e1, Units.val_neg, Units.val_one, zpow_sub, zpow_neg, zpow_one, zpow_natCast,
        inv_pow, neg_mul, neg_mul, one_mul]
    have h := sp_isBMW s hN
    have e' : (rUnit (-1) N s)⁻¹ = -(s ^ 2) * (s ^ 2) ^ N := by
      rw [e, mul_inv, inv_pow (s ^ 2) N, inv_inv, inv_neg, inv_inv]
    rw [e', e, Units.val_mul, Units.val_mul, Units.val_pow_eq_pow_val,
      Units.val_pow_eq_pow_val (s ^ 2) N]
    exact h
  adm := by
    have e1 : ((sgn K (-1) : Kˣ) : K) = -1 := by simp
    rw [e1]
    by_cases h2 : N = 2
    · subst h2
      refine .inr (.inl ⟨rfl, Nat.cast_ofNat, tensor_ext fun a b => ?_⟩)
      have w0 : spWeight (1 : Kˣ) (0 : Fin 2) = 1 := by
        rw [spWeight, if_pos (by decide), one_zpow]
      have w1 : spWeight (1 : Kˣ) (1 : Fin 2) = -1 := by
        rw [spWeight, if_neg (by decide), one_zpow]
      change (-1 : K) • (capT (spWeight (1 : Kˣ)) (e a ⊗ₜ e b) • cupT (spWeight (1 : Kˣ))) =
        e a ⊗ₜ e b - e b ⊗ₜ e a
      rw [capT_apply, cupT, Fin.sum_univ_two, w0, w1, show Fin.rev (0 : Fin 2) = 1 from rfl,
        show Fin.rev (1 : Fin 2) = 0 from rfl]
      fin_cases a <;> fin_cases b
      · simp
      · simp [w0]; module
      · simp [w1]; module
      · simp
    · refine .inl ⟨?_, ?_⟩
      · intro h
        have : ((N + 1 : ℕ) : K) = 0 := by push_cast; rw [h]; ring
        exact Nat.succ_ne_zero _ (Nat.cast_eq_zero.1 this)
      · intro h
        exact h2 (by exact_mod_cast (by linear_combination -h : (N : K) = 2))

end Examples

end QOU.KohnoBCD.BMWTensor
