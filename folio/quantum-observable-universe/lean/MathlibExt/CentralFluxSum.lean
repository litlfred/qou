import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Fintype.Option
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Independent central fluxes give an area bound, with no smallness condition

`ι` is a finite set of cells. On each cell sits a flux `k i : ZMod p` with a weight
`F i (k i) ≥ 0`, and `χ` is a function of the total flux `∑ k i` that averages to zero. Suppose
that changing the flux costs at most a factor `δ`: `δ * F i v ≤ F i v'`. Then

  `|∑ k, (∏ F i (k i)) χ (∑ k i)| ≤ D (1 - δ) ^ #ι ∑ k, ∏ F i (k i)`   (`flux_sum_le`).

The reason: write `F i = m i + r i` with `m i` the least value of `F i`. A term that contains some
`m i` does not depend on `k i`, so the sum over `k i` of `χ` gives zero. Only `∏ r i` survives, and
`∑ v, r i v ≤ (1 - δ) ∑ v, F i v`.

`flux_area_bound` carries this over to a positive functional `I` on an ordered algebra of
observables, with symmetries `τ k` that preserve `I` and shift the fluxes.
-/

namespace CentralFluxSum

open Finset

variable {ι K : Type*} [Fintype ι] [DecidableEq ι] {p : ℕ} [NeZero p]
variable [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- If one factor does not depend on its flux, the sum against `χ` vanishes. -/
theorem sum_eq_zero_of_const (G : ι → ZMod p → K) (χ : ZMod p → K) (hχ : ∑ v, χ v = 0) (i : ι)
    (hG : ∀ v v', G i v = G i v') :
    ∑ k : ι → ZMod p, (∏ j, G j (k j)) * χ (∑ j, k j) = 0 := by
  have hs : ∀ a : ZMod p, ∑ k : ι → ZMod p, (∏ j, G j (k j)) * χ (∑ j, k j) =
      ∑ k : ι → ZMod p, (∏ j, G j (k j)) * χ (∑ j, k j + a) := by
    intro a
    refine (Fintype.sum_equiv (Equiv.addRight (Pi.single i a)) _ _ fun k => ?_).symm
    simp only [Equiv.coe_addRight, Pi.add_apply, sum_add_distrib, sum_pi_single', mem_univ,
      ite_true]
    congr 1
    refine prod_congr rfl fun j _ => ?_
    by_cases h : j = i
    · subst h; exact hG _ _
    · rw [Pi.single_eq_of_ne (M := fun _ => ZMod p) h, add_zero]
  have h : ∑ _a : ZMod p, ∑ k : ι → ZMod p, (∏ j, G j (k j)) * χ (∑ j, k j) = 0 := by
    rw [sum_congr rfl fun a _ => hs a, sum_comm]
    refine sum_eq_zero fun k _ => ?_
    rw [← mul_sum, Fintype.sum_equiv (Equiv.addLeft (∑ j, k j)) (fun a => χ (∑ j, k j + a)) χ
      fun _ => rfl, hχ, mul_zero]
  rw [sum_const, card_univ, ZMod.card, nsmul_eq_mul] at h
  exact (mul_eq_zero.1 h).resolve_left (Nat.cast_ne_zero.2 (NeZero.ne p))

/-- Constants may be subtracted from the weights without changing the sum against `χ`. -/
theorem sum_sub_const (F : ι → ZMod p → K) (m : ι → K) (χ : ZMod p → K) (hχ : ∑ v, χ v = 0) :
    ∑ k : ι → ZMod p, (∏ j, (F j (k j) - m j)) * χ (∑ j, k j) =
      ∑ k : ι → ZMod p, (∏ j, F j (k j)) * χ (∑ j, k j) := by
  have key : ∀ s : Finset ι, ∑ k : ι → ZMod p,
      (∏ j, (F j (k j) - if j ∈ s then m j else 0)) * χ (∑ j, k j) =
      ∑ k : ι → ZMod p, (∏ j, F j (k j)) * χ (∑ j, k j) := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert i s hi ih =>
      have h0 : ∑ k : ι → ZMod p, (∏ j, if j = i then m i else F j (k j) -
          if j ∈ s then m j else 0) * χ (∑ j, k j) = 0 := sum_eq_zero_of_const
        (fun j v => if j = i then m i else F j v - if j ∈ s then m j else 0) χ hχ i
        (fun v v' => by simp)
      rw [← ih]
      refine (add_zero _).symm.trans ((congrArg (_ + ·) h0.symm).trans ?_)
      rw [← sum_add_distrib]
      refine sum_congr rfl fun k _ => ?_
      rw [← add_mul]
      congr 1
      have hr : ∀ j ∈ univ.erase i, (F j (k j) - if j ∈ insert i s then m j else 0) =
          F j (k j) - if j ∈ s then m j else 0 := fun j hj => by
        simp [(mem_erase.1 hj).1]
      have hr' : ∀ j ∈ univ.erase i, (if j = i then m i else F j (k j) - if j ∈ s then m j else 0) =
          F j (k j) - if j ∈ s then m j else 0 := fun j hj => by
        simp [(mem_erase.1 hj).1]
      rw [← mul_prod_erase univ _ (mem_univ i), ← mul_prod_erase univ _ (mem_univ i),
        ← mul_prod_erase univ (fun j => F j (k j) - if j ∈ s then m j else 0)
          (mem_univ i), prod_congr rfl hr, prod_congr rfl hr']
      simp only [mem_insert_self, ite_true, hi, ite_false]
      ring
  simpa using key univ

/-- **Independent fluxes decay with the number of cells.** -/
theorem flux_sum_le (F : ι → ZMod p → K) (χ : ZMod p → K) {δ D : K}
    (hδ : ∀ i v v', δ * F i v ≤ F i v') (hD : ∀ v, |χ v| ≤ D) (hχ : ∑ v, χ v = 0) :
    |∑ k : ι → ZMod p, (∏ j, F j (k j)) * χ (∑ j, k j)| ≤
      D * (1 - δ) ^ Fintype.card ι * ∑ k : ι → ZMod p, ∏ j, F j (k j) := by
  have hm : ∀ i, ∃ v, ∀ v', F i v ≤ F i v' := fun i => by
    obtain ⟨v, -, hv⟩ := exists_min_image univ (F i) univ_nonempty
    exact ⟨v, fun v' => hv v' (mem_univ _)⟩
  choose v hv using hm
  have h0 : 0 ≤ D := (abs_nonneg _).trans (hD 0)
  have hsum (G : ι → ZMod p → K) : ∑ k : ι → ZMod p, ∏ j, G j (k j) = ∏ j, ∑ a, G j a := by
    rw [prod_univ_sum, Fintype.piFinset_univ]
  have hle : ∑ k : ι → ZMod p, ∏ j, (F j (k j) - F j (v j)) ≤
      (1 - δ) ^ Fintype.card ι * ∑ k : ι → ZMod p, ∏ j, F j (k j) := by
    rw [hsum fun j a => F j a - F j (v j), hsum, ← card_univ, ← prod_const, ← prod_mul_distrib]
    refine prod_le_prod₀ (fun j _ => sum_nonneg fun a _ => sub_nonneg.2 (hv j a)) fun j _ => ?_
    have := sum_le_sum fun a (_ : a ∈ univ) => hδ j a (v j)
    rw [← mul_sum] at this
    rw [sum_sub_distrib]
    linarith
  rw [← sum_sub_const F (fun j => F j (v j)) χ hχ]
  calc _ ≤ ∑ k : ι → ZMod p, |(∏ j, (F j (k j) - F j (v j))) * χ (∑ j, k j)| :=
        abs_sum_le_sum_abs _ _
    _ ≤ ∑ k : ι → ZMod p, D * ∏ j, (F j (k j) - F j (v j)) := by
        refine sum_le_sum fun k _ => ?_
        have hp : 0 ≤ ∏ j, (F j (k j) - F j (v j)) := prod_nonneg fun j _ => sub_nonneg.2 (hv j _)
        rw [abs_mul, abs_of_nonneg hp, mul_comm]
        exact mul_le_mul_of_nonneg_right (hD _) hp
    _ ≤ D * ((1 - δ) ^ Fintype.card ι * ∑ k : ι → ZMod p, ∏ j, F j (k j)) := by
        rw [← mul_sum]; exact mul_le_mul_of_nonneg_left hle h0
    _ = _ := by ring

variable {Q X 𝒜 : Type*} [Fintype Q] [DecidableEq Q] [CommRing 𝒜] [Algebra K 𝒜]

/-- The flux that a plaquette sees: that of its cell, or none. -/
def seen (k : ι → ZMod p) : Option ι → ZMod p
  | some i => k i
  | none => 0

/-- A positive functional `I` on an algebra of observables, evaluated at the points of `X`, with
symmetries `τ k` for fluxes `k : ι → ZMod p`. The plaquette `q` sees the flux of its cell, and the
observable `W` sees the total flux. -/
structure FluxModel (cell : Q → Option ι) (I : 𝒜 →+ K) (ev : X → 𝒜 →+* K) (w : Q → 𝒜) (W : 𝒜)
    (f : X → Q → ZMod p → K) (χ : X → ZMod p → K) (τ : (ι → ZMod p) → 𝒜 →+* 𝒜) (δ D : K) :
    Prop where
  ev_const : ∀ x k, ev x (algebraMap K 𝒜 k) = k
  I_nonneg : ∀ g, (∀ x, 0 ≤ ev x g) → 0 ≤ I g
  I_smul : ∀ (k : K) g, I (algebraMap K 𝒜 k * g) = k * I g
  I_τ : ∀ k g, I (τ k g) = I g
  ev_w : ∀ x k q, ev x (τ k (w q)) = f x q (seen k (cell q))
  ev_W : ∀ x k, ev x (τ k W) = χ x (∑ i, k i)
  f_nonneg : ∀ x q v, 0 ≤ f x q v
  δ_nonneg : 0 ≤ δ
  δ_le_one : δ ≤ 1
  f_change : ∀ x q v v', δ * f x q v ≤ f x q v'
  χ_le : ∀ x v, |χ x v| ≤ D
  χ_sum : ∀ x, ∑ v, χ x v = 0

/-- **Area bound at every coupling.** If at most `n` plaquettes see the flux of each cell, then
`|I (∏ w · W)| ≤ D (1 - δ ^ n) ^ #cells · I (∏ w)`. -/
theorem flux_area_bound {cell : Q → Option ι} {I : 𝒜 →+ K} {ev : X → 𝒜 →+* K} {w : Q → 𝒜} {W : 𝒜}
    {f : X → Q → ZMod p → K} {χ : X → ZMod p → K} {τ : (ι → ZMod p) → 𝒜 →+* 𝒜} {δ D : K}
    (h : FluxModel cell I ev w W f χ τ δ D) {n : ℕ}
    (hn : ∀ i, (univ.filter fun q => cell q = some i).card ≤ n) :
    |I ((∏ q, w q) * W)| ≤ D * (1 - δ ^ n) ^ Fintype.card ι * I (∏ q, w q) := by
  -- the weights of the cells at a point
  let F : X → ι → ZMod p → K := fun x i v => ∏ q ∈ univ.filter fun q => cell q = some i, f x q v
  let R : X → K := fun x => ∏ q ∈ univ.filter fun q => cell q = none, f x q 0
  have hR : ∀ x, 0 ≤ R x := fun x => prod_nonneg fun q _ => h.f_nonneg x q 0
  have hw : ∀ x k, ev x (τ k (∏ q, w q)) = R x * ∏ i, F x i (k i) := by
    intro x k
    rw [map_prod, map_prod, prod_congr rfl fun q _ => h.ev_w x k q,
      ← prod_fiberwise univ cell, Fintype.prod_option]
    congr 1
    · exact prod_congr rfl fun q hq => by rw [(mem_filter.1 hq).2]; rfl
    · exact prod_congr rfl fun i _ => prod_congr rfl fun q hq => by rw [(mem_filter.1 hq).2]; rfl
  have hδF : ∀ x i v v', δ ^ n * F x i v ≤ F x i v' := by
    intro x i v v'
    refine (mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one h.δ_nonneg h.δ_le_one (hn i))
      (prod_nonneg fun q _ => h.f_nonneg x q v)).trans ?_
    rw [← prod_const, ← prod_mul_distrib]
    exact prod_le_prod₀ (fun q _ => mul_nonneg h.δ_nonneg (h.f_nonneg x q v))
      fun q _ => h.f_change x q v v'
  set B : K := D * (1 - δ ^ n) ^ Fintype.card ι with hB
  have hpt : ∀ x, |∑ k : ι → ZMod p, ev x (τ k ((∏ q, w q) * W))| ≤
      B * ∑ k : ι → ZMod p, ev x (τ k (∏ q, w q)) := by
    intro x
    have h1 := flux_sum_le (F x) (χ x) (hδF x) (h.χ_le x) (h.χ_sum x)
    simp only [map_mul, hw, h.ev_W, mul_assoc]
    rw [← mul_sum, ← mul_sum, abs_mul, abs_of_nonneg (hR x)]
    calc _ ≤ R x * (B * ∑ k : ι → ZMod p, ∏ i, F x i (k i)) :=
          mul_le_mul_of_nonneg_left h1 (hR x)
      _ = _ := by rw [hB]; ring
  -- integrate
  have hav : ∀ g, I (∑ k : ι → ZMod p, τ k g) = Fintype.card (ι → ZMod p) * I g := by
    intro g
    rw [map_sum, sum_congr rfl fun k _ => h.I_τ k g, sum_const, card_univ, nsmul_eq_mul]
  have hN : (0 : K) < Fintype.card (ι → ZMod p) := Nat.cast_pos.2 Fintype.card_pos
  have hup := h.I_nonneg (algebraMap K 𝒜 B * ∑ k : ι → ZMod p, τ k (∏ q, w q) -
      ∑ k : ι → ZMod p, τ k ((∏ q, w q) * W)) fun x => by
    rw [map_sub, map_mul, h.ev_const, map_sum, map_sum]
    exact sub_nonneg.2 (abs_le.1 (hpt x)).2
  have hlo := h.I_nonneg (algebraMap K 𝒜 B * ∑ k : ι → ZMod p, τ k (∏ q, w q) +
      ∑ k : ι → ZMod p, τ k ((∏ q, w q) * W)) fun x => by
    rw [map_add, map_mul, h.ev_const, map_sum, map_sum]
    linarith [(abs_le.1 (hpt x)).1]
  rw [map_sub, h.I_smul, hav, hav] at hup
  rw [map_add, h.I_smul, hav, hav] at hlo
  refine abs_le.2 ⟨le_of_mul_le_mul_left ?_ hN, le_of_mul_le_mul_left ?_ hN⟩ <;> linarith

end CentralFluxSum
