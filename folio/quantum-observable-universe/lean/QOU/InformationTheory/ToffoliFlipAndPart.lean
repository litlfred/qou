import QOU.InformationTheory.ToffoliAllOrderingsConeAndRadical
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# What the target flip of the three-strand nuclear braid takes from both controls

Backs `prop:flip-amplitude-and-part`. A strand type is a `Bool`, `true` a proton. The flip entry
`offDiagTransfer8 k m = 8 P_flip` is the one of
`QOU.InformationTheory.ToffoliAllOrderingsConeAndRadical`.

* Item 1: `flip_and_part`, `flip_expansion` (the part that needs both controls is `-h³/4`, for the
  target on any strand, and `+h³/4` for the reverse flip; no `z` occurs in it).
* Item 2: `flip_first_order`, `flip_ne_zero` (no pair of controls switches the flip off).
* Item 3: `braid_at_one`, `sigma_at_one` (at `q = 1` the braid is one exchange of two strands).
* Item 4: `Braided.conserves`, `not_braided_of_changes_number`, `toffoli_not_braided`
  (braids of strand types conserve the number of protons, a Toffoli gate does not).

Operators on `n` strands are given by their entries `K s t` (from `s` to `t`), over any
commutative ring.

-- Ref: [leitner2026] folio/quantum-observable-universe/information-theory/flip-amplitude-and-part.ts
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.InformationTheory.FlipAndPart

section Flip

variable {R : Type*} [CommRing R]

/-- `8 ×` the flip amplitude of the third strand from neutron to proton, with controls `a`, `b`. -/
def flip8 (a b : Bool) (z h : R) : R := offDiagTransfer8 a b false a b true z h

/-- `8 ×` the reverse flip, from proton to neutron. -/
def flipBack8 (a b : Bool) (z h : R) : R := offDiagTransfer8 a b true a b false z h

/-- Second difference in the two controls: the part of `f` that needs both of them. -/
def andPart (f : Bool → Bool → R) : R :=
  f true true - f true false - f false true + f false false

/-- **Item 1.** The part of the flip that needs both controls is `-h³/4`, and `+h³/4` for the
reverse flip (here times `8`), for the target on strand 3, 2 or 1. -/
theorem flip_and_part (z h : R) :
    andPart (fun a b => flip8 a b z h) = -(2 * h ^ 3) ∧
    andPart (fun a b => flipBack8 a b z h) = 2 * h ^ 3 ∧
    andPart (fun a b => offDiagTransfer8 a false b a true b z h) = -(2 * h ^ 3) ∧
    andPart (fun a b => offDiagTransfer8 a true b a false b z h) = 2 * h ^ 3 ∧
    andPart (fun a b => offDiagTransfer8 false a b true a b z h) = -(2 * h ^ 3) ∧
    andPart (fun a b => offDiagTransfer8 true a b false a b z h) = 2 * h ^ 3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  · simp only [andPart, flip8, flipBack8, offDiagTransfer8, tracedVol0_4, tracedVol1_2,
      chain0Scaled, chain1Scaled, crossing2]
    ring

/-- **Item 1, expansion.**
`P(k₁, k₂) = P(0, 0) - (h²/8)(6z - 5h)(k₁ + k₂) - (h³/4) k₁ k₂`, times `8`. -/
theorem flip_expansion (a b : Bool) (z h : R) :
    flip8 a b z h = -(4 * h * (2 * h ^ 2 - 3 * h * z + z ^ 2 + 1))
      - h ^ 2 * (6 * z - 5 * h) * ((a.toNat : R) + (b.toNat : R))
      - 2 * h ^ 3 * ((a.toNat : R) * (b.toNat : R)) := by
  cases a <;> cases b <;>
  · simp only [flip8, offDiagTransfer8, tracedVol0_4, tracedVol1_2, chain0Scaled, chain1Scaled,
      crossing2, Bool.toNat_true, Bool.toNat_false, Nat.cast_one, Nat.cast_zero]
    ring

/-- **Item 2, first order.** Modulo `h²` the flip is `-(h/2)(z² + 1)` for every pair of controls. -/
theorem flip_first_order (a b : Bool) (z h : R) :
    ∃ r : R, flip8 a b z h = -(4 * h * (z ^ 2 + 1)) + h ^ 2 * r :=
  ⟨-(4 * (2 * h - 3 * z)) - (6 * z - 5 * h) * ((a.toNat : R) + (b.toNat : R))
      - 2 * h * ((a.toNat : R) * (b.toNat : R)), by rw [flip_expansion]; ring⟩

/-- The three flip amplitudes at `z = q³/(q²+1)`, `h = q - 1/q`, denominators cleared
(`q p = 1`, `(q²+1) d = 1`). -/
theorem flip_cleared {q p d : R} (hp : q * p = 1) (hd : (q ^ 2 + 1) * d = 1) :
    flip8 false false (q ^ 3 * d) (q - p) * (q ^ 3 * (q ^ 2 + 1) ^ 2)
      = -(4 * (q ^ 2 - 1) * (q ^ 6 + q ^ 4 + q ^ 2 + 2)) ∧
    (∀ a, flip8 a (!a) (q ^ 3 * d) (q - p) * (q ^ 3 * (q ^ 2 + 1) ^ 2)
      = -((q ^ 2 - 1) * (q ^ 8 + 4 * q ^ 6 + 8 * q ^ 4 + 4 * q ^ 2 + 3))) ∧
    flip8 true true (q ^ 3 * d) (q - p) * (q ^ 3 * (q ^ 2 + 1) ^ 2)
      = -(4 * (q ^ 2 - 1) * (q ^ 2 * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1))) := by
  have h1 : q * (q - p) = q ^ 2 - 1 := by linear_combination -hp
  have h2 : (q ^ 2 + 1) * (q ^ 3 * d) = q ^ 3 := by linear_combination q ^ 3 * hd
  simp only [flip_expansion, Bool.toNat_true, Bool.toNat_false, Nat.cast_one, Nat.cast_zero]
  generalize q - p = h at *
  generalize q ^ 3 * d = z at *
  have key : ∀ x y w : R,
      (-(4 * h * (2 * h ^ 2 - 3 * h * z + z ^ 2 + 1)) - h ^ 2 * (6 * z - 5 * h) * (x + y)
          - 2 * h ^ 3 * w) * (q ^ 3 * (q ^ 2 + 1) ^ 2)
        = -(4 * (q ^ 2 - 1) * (2 * (q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) ^ 2
            - 3 * (q ^ 2 - 1) * q * q ^ 3 * (q ^ 2 + 1) + q ^ 2 * (q ^ 3) ^ 2
            + q ^ 2 * (q ^ 2 + 1) ^ 2))
          - (q ^ 2 - 1) ^ 2 * (6 * q * q ^ 3 * (q ^ 2 + 1)
            - 5 * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2) * (x + y)
          - 2 * (q ^ 2 - 1) ^ 3 * (q ^ 2 + 1) ^ 2 * w := by
    intro x y w
    calc _ = -(4 * (q * h) * (2 * (q * h) ^ 2 * (q ^ 2 + 1) ^ 2
            - 3 * (q * h) * q * ((q ^ 2 + 1) * z) * (q ^ 2 + 1) + q ^ 2 * ((q ^ 2 + 1) * z) ^ 2
            + q ^ 2 * (q ^ 2 + 1) ^ 2))
          - (q * h) ^ 2 * (6 * q * ((q ^ 2 + 1) * z) * (q ^ 2 + 1)
            - 5 * (q * h) * (q ^ 2 + 1) ^ 2) * (x + y)
          - 2 * (q * h) ^ 3 * (q ^ 2 + 1) ^ 2 * w := by ring
      _ = _ := by rw [h1, h2]
  refine ⟨?_, fun a => ?_, ?_⟩
  · rw [key]; ring
  · cases a <;>
    · simp only [Bool.not_true, Bool.not_false, Bool.toNat_true, Bool.toNat_false, Nat.cast_one,
        Nat.cast_zero]
      rw [key]; ring
  · rw [key]; ring

/-- **Item 2.** For `q > 0`, `q ≠ 1` the flip is non-zero for every pair of controls. -/
theorem flip_ne_zero [LinearOrder R] [IsStrictOrderedRing R] {q p d : R} (hq : 0 < q)
    (hq1 : q ≠ 1) (hp : q * p = 1) (hd : (q ^ 2 + 1) * d = 1) (a b : Bool) :
    flip8 a b (q ^ 3 * d) (q - p) ≠ 0 := by
  obtain ⟨hnn, hmix, hpp⟩ := flip_cleared hp hd
  have h1 : q ^ 2 - 1 ≠ 0 := by
    have : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    rw [this]
    exact mul_ne_zero (sub_ne_zero.mpr hq1) (by positivity)
  have finish : ∀ {x y c : R}, x * y = -c → c ≠ 0 → x ≠ 0 := by
    intro x y c h hc hx
    rw [hx, zero_mul] at h
    exact hc (neg_eq_zero.mp h.symm)
  cases a <;> cases b
  · exact finish hnn (mul_ne_zero (mul_ne_zero four_ne_zero h1) (by positivity))
  · exact finish (hmix false) (mul_ne_zero h1 (by positivity))
  · exact finish (hmix true) (mul_ne_zero h1 (by positivity))
  · exact finish hpp (mul_ne_zero (mul_ne_zero four_ne_zero h1) (by positivity))

/-- **Item 3.** At `q = 1` (`h = 0`) the braid element is the single crossing `σ₁` (normal-form
coordinate `2`) for all eight orderings: `8 T = 8 σ₁`. -/
theorem braid_at_one (k0 k1 k2 : Bool) (i : Fin 6) :
    toffoli8NF k0 k1 k2 (0 : R) i = if i = 2 then 8 else 0 := by
  cases k0 <;> cases k1 <;> cases k2 <;> fin_cases i <;>
    simp [toffoli8NF, chain0Scaled, chain1Scaled, crossing2] <;> norm_num

end Flip

section Braids

variable {n : ℕ} {R : Type*} [CommRing R]

/-- The number of protons among `n` strands. -/
def protons (s : Fin n → Bool) : ℕ := ∑ i, (s i).toNat

/-- Exchange the types of strands `i` and `j`. -/
def exch (i j : Fin n) (s : Fin n → Bool) : Fin n → Bool := s ∘ Equiv.swap i j

theorem protons_exch (i j : Fin n) (s : Fin n → Bool) : protons (exch i j s) = protons s :=
  Equiv.sum_comp (Equiv.swap i j) fun k => (s k).toNat

/-- Entries of the crossing of strands `i`, `j` on types (`p = 1/q`): equal types are multiplied by
`q`; different types are exchanged, plus `q - p` times the same state when strand `i` is the
neutron. -/
def sigma (q p : R) (i j : Fin n) (s t : Fin n → Bool) : R :=
  if s i = s j then (if t = s then q else 0)
  else (if t = exch i j s then 1 else 0) + (if t = s ∧ s i = false then q - p else 0)

/-- **Item 3.** At `q = 1` the crossing exchanges the two strands. -/
theorem sigma_at_one (i j : Fin n) (s t : Fin n → Bool) :
    sigma (1 : R) 1 i j s t = if t = exch i j s then 1 else 0 := by
  unfold sigma
  by_cases h : s i = s j
  · have : exch i j s = s := by
      funext k
      simp only [exch, Function.comp_apply]
      by_cases hk : k = i
      · rw [hk, Equiv.swap_apply_left, h]
      · by_cases hk' : k = j
        · rw [hk', Equiv.swap_apply_right, h]
        · rw [Equiv.swap_apply_of_ne_of_ne hk hk']
    rw [if_pos h, this]
  · rw [if_neg h, sub_self, ite_self, add_zero]

/-- On two strands the crossing satisfies `σ² = (q - p) σ + 1` when `q p = 1`. -/
theorem sigma_quadratic {q p : R} (hp : q * p = 1) (s t : Fin 2 → Bool) :
    ∑ u, sigma q p 0 1 s u * sigma q p 0 1 u t
      = (q - p) * sigma q p 0 1 s t + if t = s then 1 else 0 := by
  have hs : ∀ v : Fin 2 → Bool, v = ![v 0, v 1] := fun v => by
    funext k; fin_cases k <;> rfl
  rw [hs s, hs t, ← (finTwoArrowEquiv Bool).symm.sum_comp, Fintype.sum_prod_type]
  cases s 0 <;> cases s 1 <;> cases t 0 <;> cases t 1 <;>
    simp [sigma, exch, funext_iff, Fin.forall_fin_two, finTwoArrowEquiv] <;>
    first | linear_combination hp | linear_combination (0 : R)

/-- Everything made from crossings by sums, scalars and composition. -/
inductive Braided (q p : R) : ((Fin n → Bool) → (Fin n → Bool) → R) → Prop
  | sigma (i j : Fin n) : Braided q p (sigma q p i j)
  | one : Braided q p fun s t => if t = s then 1 else 0
  | add {K L} : Braided q p K → Braided q p L → Braided q p fun s t => K s t + L s t
  | smul (c : R) {K} : Braided q p K → Braided q p fun s t => c * K s t
  | comp {K L} : Braided q p K → Braided q p L → Braided q p fun s t => ∑ u, K s u * L u t

/-- **Item 4.** Every combination of braids conserves the number of protons. -/
theorem Braided.conserves {q p : R} {K : (Fin n → Bool) → (Fin n → Bool) → R}
    (h : Braided q p K) : ∀ s t, protons s ≠ protons t → K s t = 0 := by
  induction h with
  | sigma i j =>
    intro s t hst
    have h1 : t ≠ s := fun e => hst (by rw [e])
    have h2 : t ≠ exch i j s := fun e => hst (by rw [e, protons_exch])
    unfold FlipAndPart.sigma
    have h3 : ¬(t = s ∧ s i = false) := fun e => h1 e.1
    rw [if_neg h1, if_neg h2, if_neg h3, add_zero, ite_self]
  | one =>
    intro s t hst
    exact if_neg fun e => hst (by rw [e])
  | add _ _ hK hL =>
    intro s t hst
    exact (congrArg₂ (· + ·) (hK s t hst) (hL s t hst)).trans (add_zero 0)
  | smul c _ hK =>
    intro s t hst
    exact (congrArg (c * ·) (hK s t hst)).trans (mul_zero c)
  | comp _ _ hK hL =>
    intro s t hst
    refine Finset.sum_eq_zero fun u _ => ?_
    by_cases hu : protons s = protons u
    · rw [hL u t fun e => hst (hu.trans e), mul_zero]
    · rw [hK s u hu, zero_mul]

/-- **Item 4.** A map `f` of the states that changes the number of protons somewhere is not a
combination of braids, and neither is a multiple `c ≠ 0` of it. -/
theorem not_braided_of_changes_number {q p c : R} (hc : c ≠ 0)
    (f : (Fin n → Bool) → (Fin n → Bool)) (s : Fin n → Bool) (hs : protons s ≠ protons (f s)) :
    ¬ Braided q p fun s t => if t = f s then c else 0 := fun h => by
  have := h.conserves s (f s) hs
  rw [if_pos rfl] at this
  exact hc this

/-- The Toffoli gate with controls `a`, `b` and target `t` among `n` strands. -/
def toffoli (a b t : Fin n) (s : Fin n → Bool) : Fin n → Bool :=
  Function.update s t (xor (s t) (s a && s b))

/-- Changing a neutron on strand `t` into a proton raises the number of protons by one. -/
theorem protons_update_true (s : Fin n → Bool) (t : Fin n) (ht : s t = false) :
    protons (Function.update s t true) = protons s + 1 := by
  have hsplit : ∀ u : Fin n → Bool,
      protons u = (u t).toNat + ∑ i ∈ Finset.univ.erase t, (u i).toNat := fun u =>
    (Finset.add_sum_erase Finset.univ (fun i => (u i).toNat) (Finset.mem_univ t)).symm
  have hrest : ∑ i ∈ Finset.univ.erase t, (Function.update s t true i).toNat
      = ∑ i ∈ Finset.univ.erase t, (s i).toNat := Finset.sum_congr rfl fun i hi => by
    rw [Function.update_of_ne (Finset.ne_of_mem_erase hi)]
  rw [hsplit, hsplit s, hrest, Function.update_self, ht, Bool.toNat_true, Bool.toNat_false,
    zero_add, add_comm]

/-- **Item 4.** For every `q`, on any number of strands, no combination of braids of the strand types
is a non-zero multiple of a Toffoli gate. -/
theorem toffoli_not_braided {q p c : R} (hc : c ≠ 0) {a b t : Fin n} (ha : a ≠ t) (hb : b ≠ t) :
    ¬ Braided q p fun s u => if u = toffoli a b t s then c else 0 := by
  refine not_braided_of_changes_number hc _ (Function.update (fun _ => true) t false) ?_
  have e : toffoli a b t (Function.update (fun _ => true) t false)
      = Function.update (Function.update (fun _ => true) t false) t true := by
    simp [toffoli, Function.update_of_ne ha, Function.update_of_ne hb]
  rw [e, protons_update_true _ _ (Function.update_self ..)]
  exact (Nat.succ_ne_self _).symm

/-- **Item 4.** The same for the NOT gate on one strand. -/
theorem not_gate_not_braided {q p c : R} (hc : c ≠ 0) (t : Fin n) :
    ¬ Braided q p fun s u => if u = Function.update s t (!(s t)) then c else 0 := by
  refine not_braided_of_changes_number hc _ (fun _ => false) ?_
  have := protons_update_true (fun _ : Fin n => false) t rfl
  simp only [Bool.not_false, this]
  exact (Nat.succ_ne_self _).symm

end Braids

/-- **`prop:flip-amplitude-and-part`**, items 1 to 4 together. -/
theorem flip_amplitude_and_part {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q p d : R} (hq : 0 < q) (hq1 : q ≠ 1) (hp : q * p = 1) (hd : (q ^ 2 + 1) * d = 1) :
    (∀ (a b : Bool) (z h : R),
      flip8 a b z h = flip8 false false z h
        - h ^ 2 * (6 * z - 5 * h) * ((a.toNat : R) + (b.toNat : R))
        - 2 * h ^ 3 * ((a.toNat : R) * (b.toNat : R))) ∧
    (∀ a b : Bool, flip8 a b (q ^ 3 * d) (q - p) ≠ 0) ∧
    (∀ (k0 k1 k2 : Bool) (i : Fin 6),
      toffoli8NF k0 k1 k2 (0 : R) i = if i = 2 then 8 else 0) ∧
    (∀ (n : ℕ) (r s c : R) (a b t : Fin n), c ≠ 0 → a ≠ t → b ≠ t →
      ¬ Braided r s fun x y => if y = toffoli a b t x then c else 0) := by
  refine ⟨fun a b z h => ?_, flip_ne_zero hq hq1 hp hd, braid_at_one,
    fun n r s c a b t hc ha hb => toffoli_not_braided hc ha hb⟩
  rw [flip_expansion a b, flip_expansion false false]
  simp only [Bool.toNat_false, Nat.cast_zero]
  ring

end QOU.InformationTheory.FlipAndPart
