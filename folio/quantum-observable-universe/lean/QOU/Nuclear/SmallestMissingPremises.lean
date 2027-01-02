import QOU.Nuclear.N43RmfKenyonReebSpinOrbitBridge
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Rat.Lemmas
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic.Push

/-!
# Two inputs of the production binding: the cell weights and the spin-orbit strength

Thread "Derive the selected choices", 2027-01-02. Audit:
`docs/audits/2027-01-02-cell-weights-and-spin-orbit-strength.md`.

**Cells.** Production gives a bond `b`, a closed triangle `b ρ`, a tetrahedron `b ρ²` and an octahedron `b ρ⁴`.
An energy `E` of finite sets of nucleons is written with cell weights as `E S = ∑ c ⊆ S, w c` (`energy`).

* `energy_injective`: the energies of all sets fix the weights, so a cell weight is a statement about an energy.
* `weight_eq_zero_of_pairwise`: if the energy is a sum over pairs, every cell of three or more nucleons weighs `0`.
* `weight_eq_zero_of_apart`: if two parts of a cell have no energy between them, whatever subsets are taken, the cell weighs `0`.
* `energy_update`: changing the weight of one cell `c` changes only the energies of the sets that contain all of `c`.
  So the energies of up to five nucleons say nothing about the octahedron.

**Spin-orbit.** Production takes `C` with `2 C = ρ (q - 1)`, `(q⁴ + 1) ρ² = q⁴ + q² + 1`.

* `strength_not_rational`: no `C = x / y` with `x, y` polynomials in `s = q^(1/2)` satisfies this. The eigenvalues of
  the spin-1/2 braiding, its twist and its closed traces are rational in `s`, so none of them is this strength.
* `strength_window`: in the corridor `1.107 ≤ q ≤ 1.115`, with the `l²` strength of production, every `C` from `0.0625` to
  `0.0725` gives the same seven closed shells. So the closed shells do not fix the strength.
-/

set_option autoImplicit false

namespace QOU.Nuclear.SmallestMissingPremises

section Cells

variable {V R : Type*} [DecidableEq V] [CommRing R]

/-- The energy of a set of nucleons: the sum of the weights of the cells inside it. -/
def energy (w : Finset V → R) (S : Finset V) : R := ∑ c ∈ S.powerset, w c

theorem energy_eq_add (w : Finset V → R) (S : Finset V) :
    energy w S = w S + ∑ c ∈ S.ssubsets, w c := by
  rw [energy, Finset.ssubsets, Finset.add_sum_erase _ _ (Finset.mem_powerset_self S)]

/-- The energies of all sets fix the weights. -/
theorem energy_injective {w w' : Finset V → R} (h : ∀ S, energy w S = energy w' S) : w = w' := by
  funext S
  induction S using Finset.strongInduction with
  | H S ih =>
    have e := h S
    rw [energy_eq_add, energy_eq_add,
      Finset.sum_congr rfl (fun c hc => ih c (Finset.mem_ssubsets.1 hc))] at e
    exact add_right_cancel e

/-- A sum over pairs gives no weight to a cell of three or more nucleons. -/
theorem weight_eq_zero_of_pairwise {w : Finset V → R} (p : Finset V → R)
    (h : ∀ S, energy w S = ∑ c ∈ S.powersetCard 2, p c) {S : Finset V} (hS : 3 ≤ S.card) : w S = 0 := by
  have e : w = fun c => if c.card = 2 then p c else 0 := by
    apply energy_injective
    intro T
    rw [h, energy, ← Finset.sum_filter, Finset.powersetCard_eq_filter]
  rw [e]
  simp [show S.card ≠ 2 by omega]

/-- If two parts `A`, `B` have no energy between them, no cell that meets both has weight. -/
theorem weight_eq_zero_of_apart {w : Finset V → R} {A B : Finset V} (h0 : w ∅ = 0)
    (h : ∀ S ⊆ A ∪ B, energy w S = energy w (S ∩ A) + energy w (S \ A)) :
    ∀ S ⊆ A ∪ B, (S ∩ A).Nonempty → (S \ A).Nonempty → w S = 0 := by
  intro S
  induction S using Finset.strongInduction with
  | H S ih =>
    intro hS hA hB
    have e := h S hS
    have key : ∑ c ∈ S.ssubsets, w c = energy w (S ∩ A) + energy w (S \ A) := by
      have hd : Disjoint ((S ∩ A).powerset.erase ∅) ((S \ A).powerset.erase ∅) := by
        rw [Finset.disjoint_left]
        intro c h1 h2
        obtain ⟨x, hx⟩ := Finset.nonempty_iff_ne_empty.2 (Finset.mem_erase.1 h1).1
        have a := Finset.mem_powerset.1 (Finset.mem_erase.1 h1).2 hx
        have b := Finset.mem_powerset.1 (Finset.mem_erase.1 h2).2 hx
        exact (Finset.mem_sdiff.1 b).2 (Finset.mem_inter.1 a).2
      have er (T : Finset V) : energy w T = ∑ c ∈ T.powerset.erase ∅, w c := by
        rw [energy, ← Finset.add_sum_erase _ _ (Finset.empty_mem_powerset T), h0, zero_add]
      rw [er, er, ← Finset.sum_union hd]
      symm
      apply Finset.sum_subset
      · intro c hc
        rw [Finset.mem_ssubsets]
        rcases Finset.mem_union.1 hc with hc | hc
        · have a := Finset.mem_powerset.1 (Finset.mem_erase.1 hc).2
          refine ⟨a.trans Finset.inter_subset_left, fun hs => ?_⟩
          obtain ⟨x, hx⟩ := hB
          exact (Finset.mem_sdiff.1 hx).2
            (Finset.mem_inter.1 (a (hs (Finset.mem_sdiff.1 hx).1))).2
        · have a := Finset.mem_powerset.1 (Finset.mem_erase.1 hc).2
          refine ⟨a.trans Finset.sdiff_subset, fun hs => ?_⟩
          obtain ⟨x, hx⟩ := hA
          exact (Finset.mem_sdiff.1 (a (hs (Finset.mem_inter.1 hx).1))).2 (Finset.mem_inter.1 hx).2
      · intro c hc hn
        have hc' := Finset.mem_ssubsets.1 hc
        by_cases hz : c = ∅
        · rw [hz, h0]
        have n1 : ¬ c ⊆ S ∩ A := fun a =>
          hn (Finset.mem_union_left _ (Finset.mem_erase.2 ⟨hz, Finset.mem_powerset.2 a⟩))
        have n2 : ¬ c ⊆ S \ A := fun a =>
          hn (Finset.mem_union_right _ (Finset.mem_erase.2 ⟨hz, Finset.mem_powerset.2 a⟩))
        refine ih c hc' (hc'.1.trans hS) ?_ ?_
        · obtain ⟨x, hx, hx'⟩ := Finset.not_subset.1 n2
          refine ⟨x, Finset.mem_inter.2 ⟨hx, ?_⟩⟩
          by_contra hxA
          exact hx' (Finset.mem_sdiff.2 ⟨hc'.1 hx, hxA⟩)
        · obtain ⟨x, hx, hx'⟩ := Finset.not_subset.1 n1
          exact ⟨x, Finset.mem_sdiff.2 ⟨hx, fun hxA => hx' (Finset.mem_inter.2 ⟨hc'.1 hx, hxA⟩)⟩⟩
    rw [energy_eq_add, key] at e
    exact left_eq_add.1 (by rw [add_comm]; exact e.symm)

/-- Changing the weight of one cell `c` by `t` changes the energy by `t` exactly for the sets that contain `c`. -/
theorem energy_update (w : Finset V → R) (c : Finset V) (t : R) (S : Finset V) :
    energy (fun d => w d + if d = c then t else 0) S = energy w S + if c ⊆ S then t else 0 := by
  rw [energy, Finset.sum_add_distrib, Finset.sum_ite_eq']
  simp only [Finset.mem_powerset, energy]

end Cells

section SpinOrbit

open Polynomial

theorem sq_values {x y : ℚ} (h : 257 * x ^ 2 = 273 * y ^ 2) : x = 0 ∧ y = 0 := by
  have hy : y = 0 := by
    by_contra hy
    have hi : y * y⁻¹ = 1 := mul_inv_cancel₀ hy
    have h1 : IsSquare ((70161 : ℕ) : ℚ) := ⟨257 * x * y⁻¹, by
      push_cast
      linear_combination (-(257 * y⁻¹ ^ 2)) * h - 70161 * (y * y⁻¹ + 1) * hi⟩
    rw [Rat.isSquare_natCast_iff] at h1
    obtain ⟨r, hr⟩ := h1
    rcases Nat.lt_or_ge r 265 with h2 | h2
    · have : r ≤ 264 := by omega
      have := Nat.mul_le_mul this this
      omega
    · have := Nat.mul_le_mul h2 h2
      omega
  refine ⟨?_, hy⟩
  rw [hy] at h
  exact pow_eq_zero_iff (two_ne_zero) |>.1 (by linear_combination h / 257)

/-- `(s⁸ + s⁴ + 1)/(s⁸ + 1)`, that is `ρ²` at `q = s²`, is not the square of a rational function of `s`. -/
theorem rho_not_rational : ∀ (n : ℕ) (x y : ℚ[X]), y.natDegree ≤ n →
    (X ^ 8 + 1) * x ^ 2 = (X ^ 8 + X ^ 4 + 1) * y ^ 2 → y = 0 := by
  intro n
  induction n with
  | zero =>
    intro x y hn h
    have hv := congrArg (eval 2) h
    simp only [eval_mul, eval_add, eval_pow, eval_X, eval_one] at hv
    rw [eq_C_of_natDegree_le_zero hn] at hv ⊢
    have := (sq_values (x := eval 2 x) (y := y.coeff 0)
      (by simp only [eval_C] at hv; linear_combination hv)).2
    rw [this, C_0]
  | succ n ih =>
    intro x y hn h
    have hv := congrArg (eval 2) h
    simp only [eval_mul, eval_add, eval_pow, eval_X, eval_one] at hv
    obtain ⟨hx, hy⟩ := sq_values (x := eval 2 x) (y := eval 2 y) (by linear_combination hv)
    obtain ⟨x', rfl⟩ := dvd_iff_isRoot.2 hx
    obtain ⟨y', rfl⟩ := dvd_iff_isRoot.2 hy
    have hX : (X - C (2 : ℚ)) ≠ 0 := X_sub_C_ne_zero 2
    have h' : (X ^ 8 + 1) * x' ^ 2 = (X ^ 8 + X ^ 4 + 1) * y' ^ 2 := by
      apply mul_left_cancel₀ (pow_ne_zero 2 hX)
      linear_combination h
    by_cases h0 : y' = 0
    · rw [h0, mul_zero]
    · rw [natDegree_mul hX h0, natDegree_X_sub_C] at hn
      exact absurd (ih x' y' (by omega) h') h0

/-- **Production's spin-orbit strength is not rational in `s = q^(1/2)`.** From `2 C = ρ (q - 1)` and
`(q⁴ + 1) ρ² = q⁴ + q² + 1`: `4 (q⁴ + 1) C² = (q⁴ + q² + 1)(q - 1)²`. With `C = x / y` this forces `y = 0`. -/
theorem strength_not_rational {x y : ℚ[X]}
    (h : 4 * (X ^ 8 + 1) * x ^ 2 = (X ^ 8 + X ^ 4 + 1) * (X ^ 2 - 1) ^ 2 * y ^ 2) : y = 0 := by
  have h1 := rho_not_rational _ (2 * x) ((X ^ 2 - 1) * y) le_rfl (by linear_combination h)
  rcases mul_eq_zero.1 h1 with h2 | h2
  · have h3 : (X ^ 2 - C (1 : ℚ)) ≠ 0 := X_pow_sub_C_ne_zero (by norm_num) 1
    rw [C_1] at h3
    exact absurd h2 h3
  · exact h2

/-- **The closed shells do not fix the strength.** -/
theorem strength_window {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q D C : K}
    (h1 : 1107 ≤ 1000 * q) (h2 : 1000 * q ≤ 1115) (hD : 4 * q ^ 2 * D = q - 1)
    (c1 : 625 ≤ 10000 * C) (c2 : 10000 * C ≤ 725) :
    N43RmfKenyonReebSpinOrbitBridge.InZeroFPSevenMagicChamber (1 : K) C D := by
  have hq : 0 < q := by linarith
  have d1 : 218 ≤ 10000 * D := by
    by_contra hc
    push Not at hc
    nlinarith [mul_pos hq hq, mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 h2)]
  have d2 : 10000 * D ≤ 232 := by
    by_contra hc
    push Not at hc
    nlinarith [mul_pos hq hq, mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 h2)]
  constructor <;> linarith

end SpinOrbit

end QOU.Nuclear.SmallestMissingPremises
