import QOU.MassTheory.MTower.ChebyshevStates
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# F12m: where the states on the K₀-valued mass come from (upstream, categorical, `0` `Real.log`)

Pure algebraic & ordered-ring core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SuqStatesUpstream.lean`
(`prop:transcription-fibre-rank-two`), with **zero** `Real.log` and **zero** transcendental imports:
* `n_le_sum_of_prod_one` is proved purely algebraically over **every** strict ordered commutative
  ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` via the replacement identity
  `(1 - x_i)(x_j - 1) > 0 ⟹ x_i + x_j - x_i x_j > 1` (`0` `Real.log`!).
* `unitary_rank_two`, `even_of_neg_pow_pos`, `q0_qtwo_lt_four`, `classical_dim_of_unitary` hold
  over any strict ordered commutative ring (`q` a unit; inverses as `Ring.inverse`).

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.SuqStatesUpstream

open QOU.MTower.SuqStates Matrix

/-- §2: for every δ, the Chebyshev sequence satisfies the Clebsch–Gordan recursion. -/
theorem chebyshev_multiplicative {R : Type*} [CommRing R] (δ : R) :
    qi δ (0 + 1) = 1 ∧ ∀ k, qi δ (1 + 1) * qi δ (k + 1 + 1) = qi δ (k + 2 + 1) + qi δ (k + 1) := by
  refine ⟨by simp [qi], fun k => ?_⟩
  have h2 : qi δ (1 + 1) = δ := by simp [qi]
  rw [h2, show qi δ (k + 2 + 1) = δ * qi δ (k + 2) - qi δ (k + 1) from rfl]
  ring

/-- §1–2: a sequence with `φ 0 = 1` is a multiplicative state iff it is the Chebyshev sequence at
`δ = φ 1`. -/
theorem multiplicative_states_iff {R : Type*} [CommRing R] (φ : ℕ → R) :
    (φ 0 = 1 ∧ ∀ k, φ 1 * φ (k + 1) = φ (k + 2) + φ k) ↔ ∀ k, φ k = qi (φ 1) (k + 1) := by
  constructor
  · rintro ⟨h0, hCG⟩; exact multiplicative_state_forced φ h0 hCG
  · intro h
    refine ⟨by rw [h 0]; simp [qi], fun k => ?_⟩
    rw [h (k + 1), h (k + 2), h k]
    have := (chebyshev_multiplicative (φ 1)).2 k
    rw [show qi (φ 1) (1 + 1) = φ 1 by simp [qi]] at this
    simpa [add_assoc] using this

/-- §1: ranks of a monoidal fibre functor (`d 0 = 1`, Clebsch–Gordan) are Chebyshev in `d 1`. -/
theorem fibre_state_forced (d : ℕ → ℤ) (h0 : d 0 = 1)
    (hCG : ∀ k, d 1 * d (k + 1) = d (k + 2) + d k) : ∀ k, d k = qi (d 1) (k + 1) :=
  multiplicative_state_forced d h0 hCG

/-- §1: fibre rank 2 on `V₁` gives the classical dimension `k + 1`. -/
theorem fibre_state_two (d : ℕ → ℤ) (h0 : d 0 = 1)
    (hCG : ∀ k, d 1 * d (k + 1) = d (k + 2) + d k) (h1 : d 1 = 2) : ∀ k, d k = k + 1 := by
  intro k
  rw [fibre_state_forced d h0 hCG k, h1, classical_dim]
  push_cast; ring

/-- §3: for every δ the complement of `V₂` in `V₁ ⊗ V₁` has state value 1. -/
theorem volume_summand_one {R : Type*} [CommRing R] (δ : R) :
    qi δ 2 * qi δ 2 - qi δ 3 = 1 := by
  simp [qi]

/-- §3: with the classical exterior square (`rank Λ²(ℂᴺ) = N choose 2`), rank 1 forces `N = 2`. -/
theorem classical_exterior_pins_two (N : ℕ) (h : N.choose 2 = 1) : N = 2 := by
  rcases N with _ | _ | _ | N
  · simp at h
  · simp at h
  · rfl
  · exfalso
    have hc : (N + 3).choose 2 = (N + 3) * (N + 2) / 2 := Nat.choose_two_right (N + 3)
    have h6 : 6 ≤ (N + 3) * (N + 2) := by nlinarith
    have hge : 3 ≤ (N + 3) * (N + 2) / 2 := (Nat.le_div_iff_mul_le (by norm_num)).2 (by omega)
    have h' : (N + 3).choose 2 = 1 := h
    omega

/-! ### `prop:transcription-fibre-rank-two`: pure ordered-ring AM–GM (`0` `Real.log`) -/

private theorem prod_lt_one_of_le_one_of_lt_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ι : Type*} [DecidableEq ι] {s : Finset ι} {f : ι → R}
    (hpos : ∀ i ∈ s, 0 < f i) (hle : ∀ i ∈ s, f i ≤ 1)
    {i₀ : ι} (hi₀ : i₀ ∈ s) (hlt : f i₀ < 1) :
    ∏ i ∈ s, f i < 1 := by
  rw [← Finset.mul_prod_erase s f hi₀]
  have hrest_pos : 0 < ∏ i ∈ s.erase i₀, f i :=
    Finset.prod_pos fun i hi => hpos i (Finset.mem_of_mem_erase hi)
  have hrest_le : ∏ i ∈ s.erase i₀, f i ≤ 1 :=
    Finset.prod_le_one₀ (fun i hi => (hpos i (Finset.mem_of_mem_erase hi)).le)
      (fun i hi => hle i (Finset.mem_of_mem_erase hi))
  calc f i₀ * ∏ i ∈ s.erase i₀, f i
      < 1 * ∏ i ∈ s.erase i₀, f i := mul_lt_mul_of_pos_right hlt hrest_pos
    _ = ∏ i ∈ s.erase i₀, f i := one_mul _
    _ ≤ 1 := hrest_le

private theorem one_le_prod_aux
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ι : Type*} [DecidableEq ι] (s : Finset ι) {f : ι → R}
    (hle : ∀ i ∈ s, 1 ≤ f i) : 1 ≤ ∏ i ∈ s, f i := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.prod_insert ha]
    have ha1 : 1 ≤ f a := hle a (Finset.mem_insert_self a s)
    have hs1 : 1 ≤ ∏ i ∈ s, f i := ih fun i hi => hle i (Finset.mem_insert_of_mem hi)
    exact one_le_mul_of_one_le_of_one_le ha1 hs1

private theorem one_lt_prod_of_one_le_of_one_lt
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ι : Type*} [DecidableEq ι] {s : Finset ι} {f : ι → R}
    (hle : ∀ i ∈ s, 1 ≤ f i) {i₀ : ι} (hi₀ : i₀ ∈ s) (hlt : 1 < f i₀) :
    1 < ∏ i ∈ s, f i := by
  rw [← Finset.mul_prod_erase s f hi₀]
  have hrest_le : 1 ≤ ∏ i ∈ s.erase i₀, f i :=
    one_le_prod_aux (s.erase i₀) fun i hi => hle i (Finset.mem_of_mem_erase hi)
  have hrest_pos : 0 < ∏ i ∈ s.erase i₀, f i := lt_of_lt_of_le zero_lt_one hrest_le
  calc (1 : R) ≤ ∏ i ∈ s.erase i₀, f i := hrest_le
    _ = 1 * ∏ i ∈ s.erase i₀, f i := (one_mul _).symm
    _ < f i₀ * ∏ i ∈ s.erase i₀, f i := mul_lt_mul_of_pos_right hlt hrest_pos

/-- **Pure Ordered-Ring Product-One AM–GM (`0` `Real.log`):**
In **any** strict ordered commutative ring `R`, positive elements `x : Fin n → R` with
product `1` satisfy `(n : R) ≤ ∑ i, x i`. -/
theorem n_le_sum_of_prod_one {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {n : ℕ} (x : Fin n → R) (hx : ∀ i, 0 < x i) (hp : ∏ i, x i = 1) :
    (n : R) ≤ ∑ i, x i := by
  induction n with
  | zero => simp
  | succ m ih =>
    rcases m with _ | k
    · rw [Fin.prod_univ_one] at hp
      rw [Fin.sum_univ_one, hp, Nat.cast_one]
    · by_cases hall : ∀ i : Fin (k + 2), x i = 1
      · have hsum : ∑ i : Fin (k + 2), x i = (k + 2 : R) := by
          simp [hall]
        push_cast at hsum ⊢
        linarith
      · push_neg at hall
        obtain ⟨i₀, hi₀⟩ := hall
        have hex_lt : ∃ i : Fin (k + 2), x i < 1 := by
          by_contra hge
          push_neg at hge
          rcases lt_or_gt_of_ne hi₀ with hlt | hgt
          · linarith [hge i₀]
          · have h1 := one_lt_prod_of_one_le_of_one_lt (s := Finset.univ)
              (fun i _ => hge i) (Finset.mem_univ i₀) hgt
            linarith
        have hex_gt : ∃ j : Fin (k + 2), 1 < x j := by
          by_contra hle
          push_neg at hle
          rcases lt_or_gt_of_ne hi₀ with hlt | hgt
          · have h1 := prod_lt_one_of_le_one_of_lt_one (s := Finset.univ)
              (fun i _ => hx i) (fun i _ => hle i) (Finset.mem_univ i₀) hlt
            linarith
          · linarith [hle i₀]
        obtain ⟨a, ha⟩ := hex_lt
        obtain ⟨b, hb⟩ := hex_gt
        have hab : a ≠ b := by
          intro heq; subst heq; linarith
        -- Re-index so `a` and `b` occupy the last two slots via a transposition equivalence
        let σ₁ : Equiv.Perm (Fin (k + 2)) := Equiv.swap a (Fin.last (k + 1))
        let b' : Fin (k + 2) := σ₁ b
        have hb'_ne : b' ≠ Fin.last (k + 1) := by
          intro h
          have : σ₁ b = σ₁ a := by simp [b', σ₁, h]
          exact hab (σ₁.injective this).symm
        let σ₂ : Equiv.Perm (Fin (k + 2)) :=
          Equiv.swap b' (Fin.castSucc (Fin.last k))
        let σ : Equiv.Perm (Fin (k + 2)) := σ₁.trans σ₂
        let z : Fin (k + 2) → R := fun t => x (σ.symm t)
        have hz_pos : ∀ t, 0 < z t := fun t => hx _
        have hz_prod : ∏ t, z t = 1 := by
          dsimp only [z]
          exact (Equiv.prod_comp σ.symm x).trans hp
        have hz_sum : ∑ t, z t = ∑ i, x i := by
          dsimp only [z]
          exact Equiv.sum_comp σ.symm x
        have hza : z (Fin.last (k + 1)) = x a := by
          have hne1 : Fin.last (k + 1) ≠ b' := hb'_ne.symm
          have hne2 : Fin.last (k + 1) ≠ Fin.castSucc (Fin.last k) :=
            (Fin.castSucc_lt_last (Fin.last k)).ne'
          simp [z, σ, σ₂, σ₁, Equiv.swap_apply_of_ne_of_ne hne1 hne2]
        have hzb : z (Fin.castSucc (Fin.last k)) = x b := by
          simp [z, σ, σ₂, b', σ₁]
        let y : Fin (k + 1) → R := fun j =>
          if j = Fin.last k then z (Fin.castSucc (Fin.last k)) * z (Fin.last (k + 1))
          else z (Fin.castSucc j)
        have hy_pos : ∀ j, 0 < y j := by
          intro j
          dsimp [y]
          split_ifs
          · exact mul_pos (hz_pos _) (hz_pos _)
          · exact hz_pos _
        have hy_prod : ∏ j, y j = 1 := by
          rw [Fin.prod_univ_castSucc]
          have hy_last : y (Fin.last k) = z (Fin.castSucc (Fin.last k)) * z (Fin.last (k + 1)) := by
            simp [y]
          have hy_init : (∏ i : Fin k, y (Fin.castSucc i)) =
              ∏ i : Fin k, z (Fin.castSucc (Fin.castSucc i)) := by
            refine Finset.prod_congr rfl fun i _ => ?_
            have hne : Fin.castSucc i ≠ Fin.last k := (Fin.castSucc_lt_last i).ne
            simp [y, hne]
          rw [hy_last, hy_init, ← mul_assoc]
          have hz_split : ∏ t : Fin (k + 2), z t =
              (∏ i : Fin k, z (Fin.castSucc (Fin.castSucc i))) *
                z (Fin.castSucc (Fin.last k)) * z (Fin.last (k + 1)) := by
            rw [Fin.prod_univ_castSucc, Fin.prod_univ_castSucc]
          rwa [← hz_split]
        have hy_sum : ∑ j, y j =
            (∑ t, z t) - z (Fin.castSucc (Fin.last k)) - z (Fin.last (k + 1)) +
              z (Fin.castSucc (Fin.last k)) * z (Fin.last (k + 1)) := by
          rw [Fin.sum_univ_castSucc]
          have hy_last : y (Fin.last k) = z (Fin.castSucc (Fin.last k)) * z (Fin.last (k + 1)) := by
            simp [y]
          have hy_init : (∑ i : Fin k, y (Fin.castSucc i)) =
              ∑ i : Fin k, z (Fin.castSucc (Fin.castSucc i)) := by
            refine Finset.sum_congr rfl fun i _ => ?_
            have hne : Fin.castSucc i ≠ Fin.last k := (Fin.castSucc_lt_last i).ne
            simp [y, hne]
          have hz_split : ∑ t : Fin (k + 2), z t =
              (∑ i : Fin k, z (Fin.castSucc (Fin.castSucc i))) +
                z (Fin.castSucc (Fin.last k)) + z (Fin.last (k + 1)) := by
            rw [Fin.sum_univ_castSucc, Fin.sum_univ_castSucc]
          rw [hy_last, hy_init, hz_split]
          ring
        have hih := ih y hy_pos hy_prod
        have hgap : 0 < (1 - x a) * (x b - 1) := mul_pos (by linarith) (by linarith)
        rw [hy_sum, hz_sum, hza, hzb] at hih
        push_cast at hih ⊢
        nlinarith

/-- `c < 0` and `c^n > 0` force `n` even over any strict ordered ring. -/
theorem even_of_neg_pow_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c : R} (hc : c < 0) {n : ℕ} (h : 0 < c ^ n) : Even n := by
  rcases Nat.even_or_odd n with he | ho
  · exact he
  · exact absurd h (not_lt.2 (Odd.pow_nonpos ho hc.le))

/-- **Unitarity forces rank 2 whenever `[2]_q < 4` (over any strict ordered commutative ring,
`q` a unit).** -/
theorem unitary_rank_two {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (n : ℕ) (q : Kˣ) (h2 : 2 ≤ n) (he : Even n)
    (hle : (n : K) ≤ (q : K) + ↑q⁻¹) (h4 : (q : K) + ↑q⁻¹ < 4) : n = 2 := by
  have : (n : K) < 4 := lt_of_le_of_lt hle h4
  have hn : n < 4 := by exact_mod_cast this
  obtain ⟨k, rfl⟩ := he
  omega

/-- `q₀ + q₀⁻¹ < 4` at `q₀ = 110998/100000`, over any strict ordered commutative ring in which
`100000` and `110998` are units (inverses as `Ring.inverse`). -/
theorem q0_qtwo_lt_four {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (h1 : IsUnit (100000 : K)) (h2 : IsUnit (110998 : K)) :
    (110998 : K) * Ring.inverse 100000 + 100000 * Ring.inverse 110998 < 4 := by
  have e1 : (100000 : K) * Ring.inverse 100000 = 1 := Ring.mul_inverse_cancel _ h1
  have e2 : (110998 : K) * Ring.inverse 110998 = 1 := Ring.mul_inverse_cancel _ h2
  have p1 : (0 : K) < Ring.inverse 100000 := by
    by_contra h; push_neg at h; nlinarith
  have p2 : (0 : K) < Ring.inverse 110998 := by
    by_contra h; push_neg at h; nlinarith
  have hx : (110998 : K) * Ring.inverse 100000 < 2 := by nlinarith
  have hy : (100000 : K) * Ring.inverse 110998 < 1 := by nlinarith
  linarith

/-- With rank two derived, the ranks of the fibre functor are the classical dimensions. -/
theorem classical_dim_of_unitary {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (d : ℕ → ℤ) (q : Kˣ) (h0 : d 0 = 1)
    (hCG : ∀ k, d 1 * d (k + 1) = d (k + 2) + d k)
    (h2 : 2 ≤ (d 1).toNat) (he : Even (d 1).toNat) (hle : ((d 1).toNat : K) ≤ (q : K) + ↑q⁻¹)
    (h4 : (q : K) + ↑q⁻¹ < 4) (hpos : 0 ≤ d 1) : ∀ k, d k = k + 1 := by
  have hn := unitary_rank_two _ q h2 he hle h4
  have h1 : d 1 = 2 := by omega
  exact fibre_state_two d h0 hCG h1

theorem rank_two_not_from_states_alone : qi (3 : ℤ) (1 + 1) ≠ 2 := by
  simp [qi]

/-- §4: the pivotal element on the fundamental two-dimensional module (`q` a unit). -/
def pivotalK {K : Type*} [CommRing K] (q : Kˣ) : Matrix (Fin 2) (Fin 2) K :=
  !![(q : K), 0; 0, ↑q⁻¹]

theorem pivotal_trace_V1 {K : Type*} [CommRing K] (q : Kˣ) :
    trace (pivotalK q) = (q : K) + ↑q⁻¹ := by
  simp [pivotalK, trace, Fin.sum_univ_two]

theorem pivotal_trace_V1_neg {K : Type*} [CommRing K] (q : Kˣ) :
    trace (-pivotalK q) = -((q : K) + ↑q⁻¹) := by
  rw [trace_neg, pivotal_trace_V1]

theorem pivotal_trace_V1_at_one {K : Type*} [CommRing K] : trace (pivotalK (1 : Kˣ)) = 2 := by
  rw [pivotal_trace_V1]; simp; norm_num

/-- Gram determinant of the trace form on `H₂` with `t(T) = z` (`q` a unit). -/
def gramDetH2 {K : Type*} [CommRing K] (q : Kˣ) (z : K) : K :=
  1 * (((q : K) - ↑q⁻¹) * z + 1) - z * z

theorem frobenius_gram_det_tau0 {K : Type*} [CommRing K] (q : Kˣ) : gramDetH2 q 0 = 1 := by
  simp [gramDetH2]

theorem frobenius_axioms_admit_zD :
    gramDetH2 (Units.mk0 (2 : ℚ) two_ne_zero) ((2 : ℚ) ^ 3 / ((2 : ℚ) ^ 2 + 1)) = 21 / 25 := by
  norm_num [gramDetH2, Units.val_inv_eq_inv_val, Units.val_mk0]

end QOU.MTower.SuqStatesUpstream
