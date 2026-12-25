import QOU.Nuclear.WignerCoefficientFromChannelSplit
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.Module
import BraidKnotOctonion.GelfandZetlinTrace

/-!
# The pair sums of a nucleus, from its states

`WignerCoefficientFromChannelSplit.contact_energy` assumes the values of three pair sums
(`PairSums`). They are derived here from the states of `A` nucleons, over any commutative ring.

A state is a function of the `A` spins and the `A` isospins. The spin operators are the Pauli
operators, written without complex numbers: `σ_x` flips a spin, `σ_z` multiplies by its sign, and
`σ_y σ_y'` of two particles is `−W W'` with `W = σ_z σ_x`.

1. **Dirac's exchange identity** (`pauliDot_eq`): `σ_i · σ_j = 2 P_ij − 1`, `P_ij` the exchange of
   the two spins. If the spins agree, `σ_z σ_z'` gives `1` and the flips cancel. If they differ,
   `σ_z σ_z'` gives `−1` and flipping both is the exchange.
2. **Spin and isospin pair sums** (`four_smul_sum_exchange`): `(Σ_i σ_i)²` has `A` diagonal terms,
   each `3`, and every pair twice, so `4 Σ_{i<j} P_ij = 4S² + A(A − 4)`.
3. **The shape** (`shape_of_specht`): on states of spin–isospin shape `λ` the sum of the exchanges
   `st` is the content sum `c(λ)`, because the sum of all transpositions is the sum of the
   Jucys–Murphy elements (`GelfandZetlinTrace.sum_jucysMurphy_acts`).
4. **Even pairs** (`position_exchange`): for fermions the exchange of positions is `−st`, so the
   number of even pairs is `Σ_{i<j} (1 − st)/2 = (A(A − 1)/2 − c)/2`.

`pairSums_of_state` collects these, `sum_even_force4` computes the sum of the contact force over the
even pairs, and `contact_energy_of_state` is the contact energy with no pair sum assumed. What
remains is the reading of the model: the contacts are spread evenly over the even pairs.

Refs: [wigner1937].
-/

namespace QOU.Nuclear.NucleonPairSums

open Finset Equiv

/-! ### Spin operators on functions of `A` two-valued labels -/

section Spin

variable {A : ℕ} {M : Type*} [AddCommGroup M]

/-- The sign `+1` for spin up, `−1` for spin down. -/
def sg (b : Bool) : ℤ := if b then 1 else -1

/-- Flip the spin of particle `i`. -/
def flip (i : Fin A) (x : Fin A → Bool) : Fin A → Bool := Function.update x i (!x i)

/-- `σ_x` of particle `i`. -/
def pauliX (i : Fin A) (f : (Fin A → Bool) → M) : (Fin A → Bool) → M := fun x => f (flip i x)

/-- `σ_z` of particle `i`. -/
def pauliZ (i : Fin A) (f : (Fin A → Bool) → M) : (Fin A → Bool) → M := fun x => sg (x i) • f x

/-- `W = σ_z σ_x` of particle `i`; `σ_y` is a square root of `−1` times `W`, so
`σ_y σ_y' = −W W'`. -/
def pauliW (i : Fin A) (f : (Fin A → Bool) → M) : (Fin A → Bool) → M :=
  fun x => sg (x i) • f (flip i x)

/-- `σ_i · σ_j`. -/
def pauliDot (i j : Fin A) (f : (Fin A → Bool) → M) : (Fin A → Bool) → M :=
  pauliX i (pauliX j f) - pauliW i (pauliW j f) + pauliZ i (pauliZ j f)

/-- Four times the square of the total spin: `(Σ_i σ_i)²`. -/
def fourSpinSq (f : (Fin A → Bool) → M) : (Fin A → Bool) → M := ∑ i, ∑ j, pauliDot i j f

/-- Permute the labels. -/
def permute (g : Perm (Fin A)) (f : (Fin A → Bool) → M) : (Fin A → Bool) → M := fun x => f (x ∘ g)

/-- The pairs `i < j`. -/
def pairs (A : ℕ) : Finset (Fin A × Fin A) := univ.filter fun p => p.1 < p.2

theorem pauliDot_self (i : Fin A) (f : (Fin A → Bool) → M) : pauliDot i i f = (3 : ℤ) • f := by
  funext x
  have e : flip i (flip i x) = x := by simp [flip]
  have e2 : flip i x i = !x i := by simp [flip]
  simp only [pauliDot, pauliX, pauliW, pauliZ, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, e, e2]
  cases x i <;> simp [sg] <;> abel

theorem flip_flip_eq_swap {i j : Fin A} (hij : i ≠ j) (x : Fin A → Bool) (h : x i ≠ x j) :
    flip j (flip i x) = x ∘ swap i j := by
  funext k
  by_cases h1 : k = j
  · subst h1
    simp only [flip, Function.update_self, Function.comp, swap_apply_right,
      Function.update_of_ne hij.symm]
    revert h; cases x i <;> cases x k <;> simp
  · by_cases h2 : k = i
    · subst h2
      simp only [flip, Function.update_self, Function.comp, swap_apply_left,
        Function.update_of_ne h1]
      revert h; cases x k <;> cases x j <;> simp
    · simp [flip, Function.update_of_ne h1, Function.update_of_ne h2, swap_apply_of_ne_of_ne h2 h1]

/-- **Dirac's exchange identity**: `σ_i · σ_j = 2 P_ij − 1`. -/
theorem pauliDot_eq {i j : Fin A} (hij : i ≠ j) (f : (Fin A → Bool) → M) :
    pauliDot i j f = (2 : ℤ) • permute (swap i j) f - f := by
  funext x
  have e2 : flip i x j = x j := by simp [flip, Function.update_of_ne hij.symm]
  simp only [pauliDot, pauliX, pauliW, pauliZ, permute, Pi.add_apply, Pi.sub_apply, Pi.smul_apply,
    e2]
  by_cases h : x i = x j
  · have e : x ∘ swap i j = x := by
      funext k
      by_cases h1 : k = i
      · subst h1; simp [h]
      · by_cases h3 : k = j
        · subst h3; simp [h]
        · simp [swap_apply_of_ne_of_ne h1 h3]
    rw [e, h]
    cases x j <;> simp [sg, two_smul]
  · rw [flip_flip_eq_swap hij x h]
    revert h
    cases x i <;> cases x j <;> simp [sg, two_smul] <;> abel

theorem sum_sum_eq {N : Type*} [AddCommGroup N] (g : Fin A → Fin A → N)
    (hg : ∀ i j, g i j = g j i) :
    ∑ i, ∑ j, g i j = ∑ i, g i i + (2 : ℤ) • ∑ p ∈ pairs A, g p.1 p.2 := by
  have h0 : ∑ i, ∑ j, g i j = ∑ p : Fin A × Fin A, g p.1 p.2 := (Fintype.sum_prod_type' g).symm
  have h1 : ∑ p ∈ univ.filter (fun p : Fin A × Fin A => p.2 < p.1), g p.1 p.2
      = ∑ p ∈ pairs A, g p.1 p.2 := by
    refine sum_nbij' Prod.swap Prod.swap ?_ ?_ ?_ ?_ ?_ <;> simp [pairs]
    intro a b _; exact hg a b
  have h2 : ∑ p ∈ univ.filter (fun p : Fin A × Fin A => p.1 = p.2), g p.1 p.2 = ∑ i, g i i := by
    symm
    refine sum_nbij' (fun i => (i, i)) Prod.fst ?_ ?_ ?_ ?_ ?_ <;> simp
  have h3 : ∀ p : Fin A × Fin A, g p.1 p.2 = (if p.1 = p.2 then g p.1 p.2 else 0)
      + (if p.1 < p.2 then g p.1 p.2 else 0) + (if p.2 < p.1 then g p.1 p.2 else 0) := by
    rintro ⟨a, b⟩
    rcases lt_trichotomy a b with h | h | h
    · simp [h, h.ne, h.le.not_gt]
    · simp [h]
    · simp [h, h.ne', h.le.not_gt]
  rw [h0, sum_congr rfl fun p _ => h3 p, sum_add_distrib, sum_add_distrib, ← sum_filter,
    ← sum_filter, ← sum_filter, h1, h2, two_smul]
  simp only [pairs]
  abel

/-- There are `A(A − 1)/2` pairs. -/
theorem card_pairs (A : ℕ) : 2 * (#(pairs A) : ℤ) = A * A - A := by
  have h := sum_sum_eq (A := A) (fun _ _ => (1 : ℤ)) fun _ _ => rfl
  simp only [sum_const, card_univ, Fintype.card_fin, smul_eq_mul, nsmul_eq_mul, mul_one] at h
  linear_combination -h

/-- **The spin pair sum**: `4 Σ_{i<j} P_ij = (Σ_i σ_i)² + A(A − 4)`. -/
theorem four_smul_sum_exchange (f : (Fin A → Bool) → M) :
    (4 : ℤ) • ∑ p ∈ pairs A, permute (swap p.1 p.2) f =
      fourSpinSq f + ((A : ℤ) * (A - 4)) • f := by
  have hs : ∀ i j, pauliDot i j f = pauliDot j i f := by
    intro i j
    rcases eq_or_ne i j with h | h
    · rw [h]
    · rw [pauliDot_eq h, pauliDot_eq h.symm, swap_comm]
  have h1 : ∑ p ∈ pairs A, pauliDot p.1 p.2 f =
      (2 : ℤ) • ∑ p ∈ pairs A, permute (swap p.1 p.2) f - (#(pairs A) : ℤ) • f := by
    rw [sum_congr rfl fun p hp => pauliDot_eq (mem_filter.1 hp).2.ne f, sum_sub_distrib, smul_sum,
      sum_const, natCast_zsmul]
  have h2 : ∑ i : Fin A, pauliDot i i f = (3 * (A : ℤ)) • f := by
    rw [sum_congr rfl fun i _ => pauliDot_self i f, sum_const, card_univ, Fintype.card_fin,
      ← natCast_zsmul, smul_smul, mul_comm]
  have e : (A : ℤ) * (A - 4) = 2 * (#(pairs A) : ℤ) - 3 * A := by rw [card_pairs]; ring
  rw [fourSpinSq, sum_sum_eq _ hs, h1, h2, e]
  module

end Spin

/-! ### Nucleon states -/

section Nucleon

variable {A : ℕ} {M : Type*} [AddCommGroup M]

variable (A M) in
/-- States of `A` nucleons: functions of the `A` spins and the `A` isospins, with values in `M`
(numbers, or functions of the `A` positions). -/
abbrev State : Type _ := (Fin A → Bool) → (Fin A → Bool) → M

/-- `4S²`, on the spins. -/
def fourS (ψ : State A M) : State A M := fourSpinSq ψ

/-- `4T²`, on the isospins. -/
def fourT (ψ : State A M) : State A M := fun x => fourSpinSq (ψ x)

/-- The spin exchange `s_ij` of a pair. -/
def spinEx (p : Fin A × Fin A) (ψ : State A M) : State A M := fun x => ψ (x ∘ swap p.1 p.2)

/-- The isospin exchange `t_ij` of a pair. -/
def isoEx (p : Fin A × Fin A) (ψ : State A M) : State A M := fun x y => ψ x (y ∘ swap p.1 p.2)

/-- The symmetric group permutes spin and isospin labels together. -/
def permuteBoth (g : Perm (Fin A)) (ψ : State A M) : State A M := fun x y => ψ (x ∘ g) (y ∘ g)

omit [AddCommGroup M] in
theorem spinEx_isoEx (p : Fin A × Fin A) (ψ : State A M) :
    spinEx p (isoEx p ψ) = permuteBoth (swap p.1 p.2) ψ := rfl

/-- **Dirac's pair sum for the spin.** -/
theorem four_smul_sum_spinEx (ψ : State A M) :
    (4 : ℤ) • ∑ p ∈ pairs A, spinEx p ψ = fourS ψ + ((A : ℤ) * (A - 4)) • ψ :=
  four_smul_sum_exchange ψ

/-- **Dirac's pair sum for the isospin.** -/
theorem four_smul_sum_isoEx (ψ : State A M) :
    (4 : ℤ) • ∑ p ∈ pairs A, isoEx p ψ = fourT ψ + ((A : ℤ) * (A - 4)) • ψ := by
  funext x
  have h := four_smul_sum_exchange (ψ x)
  rw [Pi.smul_apply, sum_apply, Pi.add_apply, Pi.smul_apply]
  exact h

/-- **Fermions**: if exchanging two nucleons completely (position, spin and isospin) changes the
sign of the state, then the exchange of their positions is `r_ij = −(st)_ij`. -/
theorem position_exchange {Q N : Type*} [AddCommGroup N] {ψ : State A ((Fin A → Q) → N)}
    (i j : Fin A)
    (hψ : ∀ x y r, ψ (x ∘ swap i j) (y ∘ swap i j) (r ∘ swap i j) = -ψ x y r) :
    (fun x y r => ψ x y (r ∘ swap i j)) = -spinEx (i, j) (isoEx (i, j) ψ) := by
  funext x y r
  have h := hψ x y (r ∘ swap i j)
  have e : (r ∘ swap i j) ∘ swap i j = r := by funext k; simp
  rw [e] at h
  exact (neg_eq_iff_eq_neg.2 h).symm

variable {R X : Type*} [CommRing R]

/-- A state with definite total spin, isospin and spin–isospin shape: `4S² = S2`, `4T² = T2`, and
the sum of all transpositions of the spin–isospin labels is `c`. -/
structure IsLevel (S2 T2 c : R) (ψ : State A (X → R)) : Prop where
  spin : fourS ψ = S2 • ψ
  iso : fourT ψ = T2 • ψ
  shape : ∑ p ∈ pairs A, spinEx p (isoEx p ψ) = c • ψ

/-- **The pair sums hold on every such state.** `sumS`, `sumT`, `sumST` are the values of the pair
sums of the exchanges, and `nEven` the number of spatially even pairs, `Σ_{i<j} (1 − (st)_ij)/2`. -/
theorem pairSums_of_state [NoZeroDivisors R] {S2 T2 c sumS sumT sumST nEven : R}
    {ψ : State A (X → R)} (h0 : ψ ≠ 0) (h : IsLevel S2 T2 c ψ)
    (hS : ∑ p ∈ pairs A, spinEx p ψ = sumS • ψ) (hT : ∑ p ∈ pairs A, isoEx p ψ = sumT • ψ)
    (hST : ∑ p ∈ pairs A, spinEx p (isoEx p ψ) = sumST • ψ)
    (hN : ∑ p ∈ pairs A, (ψ - spinEx p (isoEx p ψ)) = (2 * nEven) • ψ) :
    WignerCoefficientFromChannelSplit.PairSums (A : R) S2 T2 c sumS sumT sumST nEven := by
  have inj : ∀ a b : R, a • ψ = b • ψ → a = b := fun a b e => by
    obtain ⟨x, hx⟩ := Function.ne_iff.1 h0
    obtain ⟨y, hy⟩ := Function.ne_iff.1 hx
    have e1 : (a - b) • ψ x y = 0 := by
      rw [sub_smul, sub_eq_zero]; exact congrFun (congrFun e x) y
    exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero e1).resolve_right hy)
  have hc : (2 : R) * (#(pairs A) : R) = A * A - A := by
    exact_mod_cast congrArg (Int.cast (R := R)) (card_pairs A)
  have k4 : ∀ a : R, (4 : ℤ) • a • ψ = (4 * a) • ψ := fun a => by
    rw [← Int.cast_smul_eq_zsmul R, smul_smul]; norm_num
  have kA : ((A : ℤ) * (A - 4)) • ψ = ((A : R) * (A - 4)) • ψ := by
    rw [← Int.cast_smul_eq_zsmul R]; push_cast; rfl
  refine ⟨inj _ _ ?_, inj _ _ ?_, inj _ _ (hST.symm.trans h.shape), ?_⟩
  · have e := four_smul_sum_spinEx ψ
    rw [hS, h.spin] at e
    exact (k4 _).symm.trans (e.trans (by rw [kA, add_smul]))
  · have e := four_smul_sum_isoEx ψ
    rw [hT, h.iso] at e
    exact (k4 _).symm.trans (e.trans (by rw [kA, add_smul]))
  · rw [sum_sub_distrib, h.shape, sum_const, ← Nat.cast_smul_eq_nsmul R, ← sub_smul] at hN
    linear_combination 2 * (inj _ _ hN).symm + hc

/-- Four times the contact force on a pair, `Σ(1 − st) + Δ(s − t)`. -/
def force4 (Sig Del : R) (p : Fin A × Fin A) (ψ : State A (X → R)) : State A (X → R) :=
  Sig • (ψ - spinEx p (isoEx p ψ)) + Del • (spinEx p ψ - isoEx p ψ)

/-- **The even-pair sum of the force.** `(1 − st)/2` projects on the even pairs; twice the sum of
the projected forces is `2(2Σ N_even + Δ(sumS − sumT))`. -/
theorem sum_even_force4 {sumS sumT nEven : R} (Sig Del : R) {ψ : State A (X → R)}
    (hS : ∑ p ∈ pairs A, spinEx p ψ = sumS • ψ) (hT : ∑ p ∈ pairs A, isoEx p ψ = sumT • ψ)
    (hN : ∑ p ∈ pairs A, (ψ - spinEx p (isoEx p ψ)) = (2 * nEven) • ψ) :
    ∑ p ∈ pairs A, (force4 Sig Del p ψ - spinEx p (isoEx p (force4 Sig Del p ψ))) =
      (2 * (2 * Sig * nEven + Del * (sumS - sumT))) • ψ := by
  have e : ∀ p : Fin A × Fin A, force4 Sig Del p ψ - spinEx p (isoEx p (force4 Sig Del p ψ)) =
      (2 * Sig) • (ψ - spinEx p (isoEx p ψ)) + (2 * Del) • (spinEx p ψ - isoEx p ψ) := by
    intro p
    have inv : ∀ x : Fin A → Bool, (x ∘ swap p.1 p.2) ∘ swap p.1 p.2 = x := fun x => by
      funext k; simp
    funext x y
    simp only [force4, spinEx, isoEx, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, inv]
    module
  rw [sum_congr rfl fun p _ => e p, sum_add_distrib, ← smul_sum, ← smul_sum, hN, sum_sub_distrib,
    hS, hT]
  module

/-- **The contact energy of a nucleus, on its states.** `ψ` is a state of `A` nucleons with
`4S² = S2`, `4T² = T2`; `evenSumF4` is the value on `ψ` of the sum over the even pairs of four times
the contact force. If the `zA/2` contacts are spread evenly over the `nEven` even pairs, then
`32 · nEven · E = 8 z A Σ nEven + z A Δ (S2 − T2)`. No pair sum is assumed. -/
theorem contact_energy_of_state [NoZeroDivisors R] (h2 : IsLeftRegular (2 : R))
    {S2 T2 c sumS sumT nEven z Sig Del E evenSumF4 : R} {ψ : State A (X → R)} (h0 : ψ ≠ 0)
    (h : IsLevel S2 T2 c ψ)
    (hS : ∑ p ∈ pairs A, spinEx p ψ = sumS • ψ) (hT : ∑ p ∈ pairs A, isoEx p ψ = sumT • ψ)
    (hN : ∑ p ∈ pairs A, (ψ - spinEx p (isoEx p ψ)) = (2 * nEven) • ψ)
    (hF : ∑ p ∈ pairs A, (force4 Sig Del p ψ - spinEx p (isoEx p (force4 Sig Del p ψ))) =
      (2 * evenSumF4) • ψ)
    (hContact : 8 * nEven * E = z * A * evenSumF4) :
    32 * nEven * E = 8 * z * A * Sig * nEven + z * A * Del * (S2 - T2) := by
  refine WignerCoefficientFromChannelSplit.contact_energy (A : R) S2 T2 c sumS sumT c nEven z Sig
    Del E evenSumF4 (pairSums_of_state h0 h hS hT h.shape hN) (h2 ?_) hContact
  obtain ⟨x, hx⟩ := Function.ne_iff.1 h0
  obtain ⟨y, hy⟩ := Function.ne_iff.1 hx
  have e := congrFun (congrFun (hF.symm.trans (sum_even_force4 Sig Del hS hT hN)) x) y
  have e1 : (2 * evenSumF4 - 2 * (2 * Sig * nEven + Del * (sumS - sumT))) • ψ x y = 0 := by
    rw [sub_smul, sub_eq_zero]; exact e
  exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero e1).resolve_right hy)

end Nucleon

/-! ### The shape -/

section Shape

open QOU.BraidKnot QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification

/-- **The value `c` is the content sum of the shape.** If `ψ` lies in the image of a map from the
Specht module of `λ` into the states, equivariant for the joint permutation of spin and isospin
labels, then `Σ_{i<j} (st)_ij ψ = c(λ) ψ`. -/
theorem shape_of_specht {A : ℕ} {X : Type*} {lam : YoungDiagram}
    (h : nOf lam = A) (φ : SpechtSubmodule (k := ℚ) lam → State A (X → ℚ)) (hφ : IsLinearMap ℚ φ)
    (hact : ∀ g v, φ (spechtRepAt (k := ℚ) h g v) = permuteBoth g (φ v))
    (v : SpechtSubmodule (k := ℚ) lam) :
    ∑ p ∈ pairs A, spinEx p (isoEx p (φ v)) =
      ((∑ x ∈ lam.cells, JucysMurphy.cellContent x : ℤ) : ℚ) • φ v :=
  GelfandZetlinTrace.sum_swap_of_shape h permuteBoth φ hφ hact v

end Shape

end QOU.Nuclear.NucleonPairSums
