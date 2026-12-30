import QOU.Nuclear.TwoWeightPairSumEveryItem
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
set_option autoImplicit false
/-!
# The number `C` of the two-weight pair sum is the quadratic Casimir of `SU(4)`, and the deuteron check
Let `E_{ab}` be the matrix units of `gl(L)`, acting on functions of `n` labels in `L` as the sum over the particles. Then
`Σ_{ab} E_{ab} E_{ba} = |L| n + 2 Σ_{i<j} (exchange of i and j)`. For the four spin-isospin labels, the Casimir of `sl(4)` is
`Σ_{ab} E_{ab} E_{ba} - (1/4) (Σ_a E_{aa})²`, so four times it is `16 n + 8 X - n²`.
-/
namespace QOU.Nuclear.TwoWeightPairSum
open Finset Equiv Function QOU.Nuclear.NucleonPairSums

section Gl
variable {L M : Type*} [Fintype L] [DecidableEq L] [AddCommGroup M] {n : ℕ}

/-- The matrix unit `E_{ab}` on particle `i`. -/
def unitAt (i : Fin n) (a b : L) (f : (Fin n → L) → M) : (Fin n → L) → M := fun x => if x i = a then f (update x i b) else 0

/-- The matrix unit `E_{ab}` on `n` particles. -/
def unitTot (a b : L) (f : (Fin n → L) → M) : (Fin n → L) → M := ∑ i, unitAt i a b f

omit [Fintype L] in
theorem unitAt_sum {ι : Type*} (s : Finset ι) (i : Fin n) (a b : L) (f : ι → (Fin n → L) → M) :
    unitAt i a b (∑ k ∈ s, f k) = ∑ k ∈ s, unitAt i a b (f k) := by
  funext x
  simp only [unitAt, Finset.sum_apply]
  split_ifs <;> simp

theorem pair_diag (i : Fin n) (f : (Fin n → L) → M) :
    ∑ a, ∑ b, unitAt i a b (unitAt i b a f) = Fintype.card L • f := by
  funext x
  simp only [Finset.sum_apply, unitAt, update_self, if_true, update_idem, Pi.smul_apply]
  rw [Finset.sum_comm]
  simp [update_eq_self]

theorem pair_off {i j : Fin n} (hij : i ≠ j) (f : (Fin n → L) → M) :
    ∑ a, ∑ b, unitAt i a b (unitAt j b a f) = fun x => f (x ∘ swap i j) := by
  funext x
  simp only [Finset.sum_apply, unitAt, update_of_ne hij.symm]
  rw [Finset.sum_eq_single (x i) (fun a _ ha => by simp [Ne.symm ha]) (by simp),
    Finset.sum_eq_single (x j) (fun b _ hb => by simp [Ne.symm hb]) (by simp), if_pos rfl, if_pos rfl]
  congr 1
  funext k
  rcases eq_or_ne k j with rfl | hk
  · simp
  · rcases eq_or_ne k i with rfl | hk'
    · simp [update_of_ne hk]
    · simp [update_of_ne hk, update_of_ne hk', swap_apply_of_ne_of_ne hk' hk]

/-- **The Casimir of `gl(L)` on `n` particles.** -/
theorem casimir_gl (f : (Fin n → L) → M) :
    ∑ a, ∑ b, unitTot a b (unitTot b a f) = (Fintype.card L * n) • f + 2 • ∑ p ∈ pairs n, fun x => f (x ∘ swap p.1 p.2) := by
  have h1 : ∑ a, ∑ b, unitTot a b (unitTot b a f) = ∑ i, ∑ j, ∑ a : L, ∑ b, unitAt i a b (unitAt j b a f) := by
    simp only [unitTot, unitAt_sum]
    have : ∀ a : L, ∑ b, ∑ i : Fin n, ∑ j, unitAt i a b (unitAt j b a f) = ∑ i, ∑ j, ∑ b, unitAt i a b (unitAt j b a f) := fun a => by
      rw [Finset.sum_comm]; exact sum_congr rfl fun i _ => Finset.sum_comm
    simp only [this]
    rw [Finset.sum_comm]; exact sum_congr rfl fun i _ => Finset.sum_comm
  rw [h1]
  set g : Fin n → Fin n → (Fin n → L) → M := fun i j => ∑ a : L, ∑ b, unitAt i a b (unitAt j b a f) with hg
  have hd : ∀ i, g i i = Fintype.card L • f := fun i => pair_diag i f
  have ho : ∀ i j, i ≠ j → g i j = fun x => f (x ∘ swap i j) := fun i j h => pair_off h f
  have h2 : ∑ i, ∑ j, g i j = ∑ p : Fin n × Fin n, g p.1 p.2 := (Fintype.sum_prod_type' _).symm
  have h3 : ∑ p : Fin n × Fin n, g p.1 p.2 =
      ∑ p ∈ univ.filter (fun p : Fin n × Fin n => p.1 = p.2), g p.1 p.2 + (∑ p ∈ pairs n, g p.1 p.2 +
        ∑ p ∈ univ.filter (fun p : Fin n × Fin n => p.2 < p.1), g p.1 p.2) := by
    rw [← sum_filter_add_sum_filter_not univ (fun p : Fin n × Fin n => p.1 = p.2)]
    congr 1
    rw [← sum_filter_add_sum_filter_not (univ.filter fun p : Fin n × Fin n => ¬p.1 = p.2) (fun p => p.1 < p.2), pairs,
      filter_filter, filter_filter]
    congr 1
    · exact sum_congr (filter_congr fun p _ => ⟨fun h => h.2, fun h => ⟨h.ne, h⟩⟩) fun _ _ => rfl
    · exact sum_congr (filter_congr fun p _ => ⟨fun h => lt_of_le_of_ne (not_lt.mp h.2) (Ne.symm h.1), fun h => ⟨h.ne', h.not_gt⟩⟩)
        fun _ _ => rfl
  have h4 : ∑ p ∈ univ.filter (fun p : Fin n × Fin n => p.1 = p.2), g p.1 p.2 = (Fintype.card L * n) • f := by
    have : univ.filter (fun p : Fin n × Fin n => p.1 = p.2) = univ.image fun i : Fin n => (i, i) := by
      ext ⟨a, b⟩; simp [eq_comm]
    rw [this, sum_image fun a _ b _ h => (Prod.mk.inj h).1]
    simp only [hd, sum_const, card_univ, Fintype.card_fin, smul_smul]
    rw [Nat.mul_comm]
  have h5 : ∑ p ∈ univ.filter (fun p : Fin n × Fin n => p.2 < p.1), g p.1 p.2 = ∑ p ∈ pairs n, fun x => f (x ∘ swap p.1 p.2) := by
    refine sum_nbij' Prod.swap Prod.swap (fun p hp => ?_) (fun p hp => ?_) (fun _ _ => rfl) (fun _ _ => rfl) fun p hp => ?_
    · simpa [pairs] using hp
    · simpa [pairs] using hp
    · rw [ho _ _ (mem_filter.mp hp).2.ne', Prod.fst_swap, Prod.snd_swap, swap_comm]
  have h6 : ∑ p ∈ pairs n, g p.1 p.2 = ∑ p ∈ pairs n, fun x => f (x ∘ swap p.1 p.2) :=
    sum_congr rfl fun p hp => ho _ _ (mem_filter.mp hp).2.ne
  rw [h2, h3, h4, h5, h6, two_smul]

theorem trace_unit (f : (Fin n → L) → M) : ∑ a, unitTot a a f = n • f := by
  funext x
  simp only [unitTot, Finset.sum_apply, unitAt, Pi.smul_apply]
  rw [Finset.sum_comm]
  have : ∀ i : Fin n, ∑ a : L, (if x i = a then f (update x i a) else 0) = f x := fun i => by
    rw [Finset.sum_eq_single (x i) (fun a _ ha => by simp [Ne.symm ha]) (by simp), if_pos rfl, update_eq_self]
  simp [this]
end Gl

variable {n : ℕ} {R X : Type*} [CommRing R]

/-- A state as a function of the spin-isospin labels. -/
def joint (ψ : State n (X → R)) : (Fin n → Bool × Bool) → X → R := fun z => ψ (fun i => (z i).1) fun i => (z i).2

/-- **`C` is the quadratic Casimir of `SU(4)`.** On a state on which the sum of the exchanges acts by `x`, four times
`Σ_{ab} E_{ab} E_{ba} - (1/4) (Σ_a E_{aa})²` acts by `16 n - n² + 8 x`. -/
theorem su4_casimir {x : R} {ψ : State n (X → R)} (h : ∑ p ∈ pairs n, spinEx p (isoEx p ψ) = x • ψ) :
    4 • ∑ a, ∑ b, unitTot a b (unitTot b a (joint ψ)) - ∑ a, unitTot a a (∑ b, unitTot b b (joint ψ))
      = (16 * n - (n : R) ^ 2 + 8 * x) • joint ψ := by
  have h1 : ∑ p ∈ pairs n, (fun z => joint ψ (z ∘ swap p.1 p.2)) = x • joint ψ := by
    funext z y
    have := congrFun (congrFun (congrFun h fun i => (z i).1) fun i => (z i).2) y
    simp only [Finset.sum_apply, Pi.smul_apply] at this ⊢
    exact this
  rw [casimir_gl, h1, trace_unit, trace_unit]
  funext z y
  simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply]
  simp only [nsmul_eq_mul, smul_eq_mul, Fintype.card_prod, Fintype.card_bool]
  push_cast
  ring

/-- **The deuteron state.** For `n = 2`, `S = 1`, `T = 0` the sum of the exchanges is `-1` and the force acts by `w₁₀`. -/
theorem deuteron {f : R} (hf : 4 * f = 1) (w10 w01 : R) {ψ : State 2 (X → R)} (hS : fourS ψ = (8 : R) • ψ) (hT : fourT ψ = (0 : R) • ψ) :
    ∑ p ∈ pairs 2, spinEx p (isoEx p ψ) = (-1 : R) • ψ ∧ ∑ p ∈ pairs 2, force f w10 w01 p ψ = w10 • ψ := by
  have hp : pairs 2 = {((0 : Fin 2), (1 : Fin 2))} := by decide
  have can : ∀ a b : State 2 (X → R), (4 : ℤ) • a = (4 : ℤ) • b → a = b := fun a b hab => by
    funext s t y
    have := congrFun (congrFun (congrFun hab s) t) y
    simp only [Pi.smul_apply, zsmul_eq_mul] at this
    push_cast at this
    linear_combination f * this - (a s t y - b s t y) * hf
  have hs : spinEx (0, 1) ψ = ψ := by
    have h := four_smul_sum_spinEx ψ
    rw [hp, sum_singleton, hS] at h
    refine can _ _ (h.trans ?_)
    funext s t y
    simp only [Pi.add_apply, Pi.smul_apply]
    simp only [zsmul_eq_mul, smul_eq_mul]; push_cast; ring
  have ht : isoEx (0, 1) ψ = -ψ := by
    have h := four_smul_sum_isoEx ψ
    rw [hp, sum_singleton, hT] at h
    refine can _ _ (h.trans ?_)
    funext s t y
    simp only [Pi.add_apply, Pi.smul_apply, Pi.neg_apply]
    simp only [zsmul_eq_mul, smul_eq_mul]; push_cast; ring
  have hneg : spinEx (0, 1) (-ψ) = -ψ := by
    have : spinEx (0, 1) (-ψ) = -spinEx (0, 1) ψ := rfl
    rw [this, hs]
  obtain ⟨-, -, h3, -⟩ := proj_spec hf (0, 1) ψ
  obtain ⟨h4, h5⟩ := h3 hs ht
  rw [hp, sum_singleton, sum_singleton, ht, hneg, force, h4, h5]
  constructor
  · simp
  · simp
end QOU.Nuclear.TwoWeightPairSum
