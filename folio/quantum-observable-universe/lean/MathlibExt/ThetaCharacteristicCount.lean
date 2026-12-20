import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.ReduceModChar
import Mathlib.Algebra.BigOperators.Pi

/-!
# Even and odd theta characteristics in every genus

Bean `qou-2eum`, step 2 (theta characteristics). Over `𝔽₂ = ZMod 2`, with no `ℝ` or `ℂ`.

A theta characteristic of a genus-`g` surface is a quadratic refinement of the intersection
form on `H₁(Σ, 𝔽₂) ≅ 𝔽₂^{2g}`; its parity is its Arf invariant ([farkas-kra1992] §VI.3;
Atiyah 1971). With a symplectic basis, `H₁ = (𝔽₂ × 𝔽₂)^g`, the form is
`ω(x, y) = Σ (uᵢvᵢ' + vᵢuᵢ')`, and `q₀(x) = Σ uᵢvᵢ` refines it. This file proves, for every `g`:

* `count_spec`, `two_mul_count_zero`, `two_mul_count_one`: `q₀` takes the value `0` at
  `(4^g + 2^g)/2` points and `1` at `(4^g − 2^g)/2` points (induction on `g`, `count_succ`);
* `count_zero_eq`, `count_one_eq`: for `g ≥ 1` these are `2^(g−1)(2^g + 1)` and
  `2^(g−1)(2^g − 1)`;
* `qc_add`: each `q_c = q₀ + ω(c, ·)` refines `ω`; `card_zeros_qc`: `q_c` has
  `#{q₀ = q₀(c)}` zeros, since `q_c(x) = q₀(x + c) + q₀(c)`;
* `theta_characteristic_counts`: exactly `2^(g−1)(2^g + 1)` characteristics `c` are even (their
  `q_c` has the larger number of zeros) and `2^(g−1)(2^g − 1)` are odd;
* `existsUnique_qc`: every quadratic refinement of `ω` is `q_c` for a unique `c`, so the
  characteristics are exactly the refinements;
* `genus_four`: `136` and `120` at `g = 4`, the counts checked by `decide` for Bring's curve in
  `BraidKnotOctonion.BringThetaCharacteristicsSymplectic`.

This derives, for all `g`, the counts that `evenThetaCount` / `oddThetaCount` in
`QOU.BringsSurface.BringNewtonIdealAndConductor50Arithmetic` state as definitions.
Not formalised: the identification of `H₁(Σ, 𝔽₂)` with `(𝔽₂ × 𝔽₂)^g`.

-- Ref: [farkas-kra1992] Farkas, Kra, Riemann Surfaces, §VI.3.
-/

set_option autoImplicit false

namespace ThetaCharCount

open Finset

/-- The hyperbolic quadratic form `q₀(u, v) = Σ uᵢvᵢ` on `𝔽₂^{2g}`, a point being a `g`-tuple of
pairs `(uᵢ, vᵢ)`. -/
def q0 {g : ℕ} (x : Fin g → ZMod 2 × ZMod 2) : ZMod 2 := ∑ i, (x i).1 * (x i).2

/-- The standard symplectic form `ω(x, y) = Σ (uᵢvᵢ' + vᵢuᵢ')`. -/
def omega {g : ℕ} (x y : Fin g → ZMod 2 × ZMod 2) : ZMod 2 :=
  ∑ i, ((x i).1 * (y i).2 + (x i).2 * (y i).1)

/-- The number of points where `q₀` takes the value `t`. -/
def count (g : ℕ) (t : ZMod 2) : ℕ := (univ.filter fun x : Fin g → ZMod 2 × ZMod 2 => q0 x = t).card

theorem count_eq_sum (g : ℕ) (t : ZMod 2) :
    count g t = ∑ x : Fin g → ZMod 2 × ZMod 2, if q0 x = t then 1 else 0 := by
  rw [count, card_filter]

theorem q0_cons {g : ℕ} (a : ZMod 2 × ZMod 2) (r : Fin g → ZMod 2 × ZMod 2) :
    q0 (Fin.cons a r : Fin (g + 1) → ZMod 2 × ZMod 2) = a.1 * a.2 + q0 r := by
  simp [q0, Fin.sum_univ_succ]

theorem sum_zmod2 (f : ZMod 2 → ℕ) : ∑ s, f s = f 0 + f 1 := Fin.sum_univ_two f

theorem one_add_eq_iff (s t : ZMod 2) : 1 + s = t ↔ s = t + 1 := by decide +revert

theorem count_succ (g : ℕ) (t : ZMod 2) :
    count (g + 1) t = 3 * count g t + count g (t + 1) := by
  rw [count_eq_sum, count_eq_sum, count_eq_sum,
    ← Equiv.sum_comp (Fin.consEquiv fun _ : Fin (g + 1) => ZMod 2 × ZMod 2),
    Fintype.sum_prod_type]
  have hc : ∀ p : (ZMod 2 × ZMod 2) × (Fin g → ZMod 2 × ZMod 2),
      (Fin.consEquiv fun _ : Fin (g + 1) => ZMod 2 × ZMod 2) p = Fin.cons p.1 p.2 := fun _ => rfl
  simp only [Fintype.sum_prod_type, sum_zmod2, hc, q0_cons]
  simp only [mul_zero, mul_one, zero_add, one_add_eq_iff]
  ring

theorem count_zero_zero : count 0 0 = 1 := by decide

theorem count_zero_one : count 0 1 = 0 := by decide

/-- Joint closed form: the values `0` and `1` of `q₀` are taken `c₀ + c₁ = 4^g` times in all, and
`c₀ − c₁ = 2^g`. -/
theorem count_spec (g : ℕ) : count g 0 + count g 1 = 4 ^ g ∧ count g 0 = count g 1 + 2 ^ g := by
  induction g with
  | zero => rw [count_zero_zero, count_zero_one]; simp
  | succ g ih =>
    rw [count_succ, count_succ, show (0 : ZMod 2) + 1 = 1 from rfl,
      show (1 : ZMod 2) + 1 = 0 from rfl, pow_succ, pow_succ]
    omega

/-- `2 · #{q₀ = 0} = 4^g + 2^g`. -/
theorem two_mul_count_zero (g : ℕ) : 2 * count g 0 = 4 ^ g + 2 ^ g := by
  have := count_spec g; omega

/-- `2 · #{q₀ = 1} = 4^g − 2^g`. -/
theorem two_mul_count_one (g : ℕ) : 2 * count g 1 = 4 ^ g - 2 ^ g := by
  have := count_spec g; omega

/-- **Even theta characteristics**: for `g ≥ 1`, `q₀` vanishes at `2^(g−1)(2^g + 1)` points. -/
theorem count_zero_eq (g : ℕ) (hg : 1 ≤ g) : count g 0 = 2 ^ (g - 1) * (2 ^ g + 1) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hg
  have h := two_mul_count_zero (k + 1)
  have h4 : (4 : ℕ) ^ (k + 1) = 2 ^ (k + 1) * 2 ^ (k + 1) := by
    rw [← mul_pow]; norm_num
  rw [h4, pow_succ 2 k] at h
  simp only [Nat.add_sub_cancel]
  have : 2 * count (k + 1) 0 = 2 * (2 ^ k * (2 ^ k * 2 + 1)) := by rw [h]; ring
  rw [pow_succ]; omega

/-- **Odd theta characteristics**: for `g ≥ 1`, `q₀` takes the value `1` at
`2^(g−1)(2^g − 1)` points. -/
theorem count_one_eq (g : ℕ) (hg : 1 ≤ g) : count g 1 = 2 ^ (g - 1) * (2 ^ g - 1) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hg
  have h := count_spec (k + 1)
  have h0 := count_zero_eq (k + 1) hg
  simp only [Nat.add_sub_cancel] at h0 ⊢
  have hp : 1 ≤ 2 ^ (k + 1) := Nat.one_le_two_pow
  rw [Nat.mul_sub, mul_one]
  rw [Nat.mul_add, mul_one] at h0
  omega

/-! ## Theta characteristics as quadratic refinements -/

theorem q0_add {g : ℕ} (x y : Fin g → ZMod 2 × ZMod 2) :
    q0 (x + y) = q0 x + q0 y + omega x y := by
  simp only [q0, omega, Pi.add_apply, Prod.fst_add, Prod.snd_add, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  ring

theorem omega_add_right {g : ℕ} (c x y : Fin g → ZMod 2 × ZMod 2) :
    omega c (x + y) = omega c x + omega c y := by
  simp only [omega, Pi.add_apply, Prod.fst_add, Prod.snd_add, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  ring

theorem omega_comm {g : ℕ} (x y : Fin g → ZMod 2 × ZMod 2) : omega x y = omega y x := by
  simp only [omega]
  refine sum_congr rfl fun i _ => ?_
  ring

/-- The quadratic refinement `q_c = q₀ + ω(c, ·)` attached to a characteristic `c`. -/
def qc {g : ℕ} (c x : Fin g → ZMod 2 × ZMod 2) : ZMod 2 := q0 x + omega c x

/-- Each `q_c` refines `ω`: `q_c(x + y) = q_c(x) + q_c(y) + ω(x, y)`. -/
theorem qc_add {g : ℕ} (c x y : Fin g → ZMod 2 × ZMod 2) :
    qc c (x + y) = qc c x + qc c y + omega x y := by
  simp only [qc, q0_add, omega_add_right]; ring

theorem zmod2_add_self (a : ZMod 2) : a + a = 0 := by decide +revert

theorem add_eq_zero_iff_eq' (a b : ZMod 2) : a + b = 0 ↔ a = b := by decide +revert

/-- `q_c(x) = q₀(x + c) + q₀(c)`. -/
theorem qc_eq {g : ℕ} (c x : Fin g → ZMod 2 × ZMod 2) : qc c x = q0 (x + c) + q0 c := by
  rw [qc, q0_add, omega_comm, add_assoc (q0 x), add_comm (q0 c), ← add_assoc, add_assoc,
    zmod2_add_self, add_zero]

/-- **The zeros of `q_c`**: `q_c` vanishes at `#{q₀ = q₀(c)}` points, so `2^(g−1)(2^g + 1)`
when `q₀(c) = 0` (even) and `2^(g−1)(2^g − 1)` when `q₀(c) = 1` (odd). -/
theorem card_zeros_qc {g : ℕ} (c : Fin g → ZMod 2 × ZMod 2) :
    (univ.filter fun x => qc c x = 0).card = count g (q0 c) := by
  rw [card_filter, count_eq_sum, ← Equiv.sum_comp (Equiv.addRight c)]
  refine sum_congr rfl fun x _ => ?_
  have hcc : x + c + c = x := by
    rw [add_assoc]
    convert add_zero x
    funext i
    ext <;> exact zmod2_add_self _
  rw [Equiv.coe_addRight, qc_eq, hcc]
  simp only [add_eq_zero_iff_eq']

/-- The two zero counts differ, so the parity of `q_c` is read from its number of zeros. -/
theorem count_zero_ne_count_one (g : ℕ) : count g 0 ≠ count g 1 := by
  have := count_spec g; have : 0 < 2 ^ g := Nat.two_pow_pos g; omega

/-- **Number of even and odd theta characteristics in genus `g ≥ 1`**: among the `4^g`
characteristics `c`, exactly `2^(g−1)(2^g + 1)` give a refinement `q_c` with the larger number
`2^(g−1)(2^g + 1)` of zeros (even), and `2^(g−1)(2^g − 1)` give one with
`2^(g−1)(2^g − 1)` zeros (odd). -/
theorem theta_characteristic_counts (g : ℕ) (hg : 1 ≤ g) :
    (univ.filter fun c : Fin g → ZMod 2 × ZMod 2 =>
        (univ.filter fun x => qc c x = 0).card = 2 ^ (g - 1) * (2 ^ g + 1)).card =
      2 ^ (g - 1) * (2 ^ g + 1) ∧
    (univ.filter fun c : Fin g → ZMod 2 × ZMod 2 =>
        (univ.filter fun x => qc c x = 0).card = 2 ^ (g - 1) * (2 ^ g - 1)).card =
      2 ^ (g - 1) * (2 ^ g - 1) := by
  have hne := count_zero_ne_count_one g
  have hz : ∀ s : ZMod 2, s = 0 ∨ s = 1 := by decide
  constructor
  · rw [← count_zero_eq g hg, count]
    congr 1; ext c
    simp only [mem_filter, mem_univ, true_and, card_zeros_qc]
    rcases hz (q0 c) with h | h <;> rw [h]
    · exact iff_of_true rfl rfl
    · exact iff_of_false (fun h' => hne (Eq.symm h')) (by decide)
  · rw [← count_one_eq g hg, count]
    congr 1; ext c
    simp only [mem_filter, mem_univ, true_and, card_zeros_qc]
    rcases hz (q0 c) with h | h <;> rw [h]
    · exact iff_of_false (fun h' => hne h') (by decide)
    · exact iff_of_true rfl rfl

/-! ## Every quadratic refinement of `ω` is a `q_c` -/

/-- A quadratic refinement of `ω`. -/
def IsRefinement {g : ℕ} (q : (Fin g → ZMod 2 × ZMod 2) → ZMod 2) : Prop :=
  ∀ x y, q (x + y) = q x + q y + omega x y

theorem zmod2_cases (a : ZMod 2) : a = 0 ∨ a = 1 := by decide +revert

/-- `ω(c, ·)` evaluated on a coordinate vector. -/
theorem omega_single {g : ℕ} (c : Fin g → ZMod 2 × ZMod 2) (i : Fin g) (p : ZMod 2 × ZMod 2) :
    omega c (Pi.single i p) = (c i).1 * p.2 + (c i).2 * p.1 := by
  rw [omega, Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [hj]
  · intro h; exact absurd (Finset.mem_univ i) h

/-- **Classification**: every quadratic refinement `q` of `ω` is `q_c` for a unique `c`, namely
`cᵢ = (f(eᵢᵛ), f(eᵢᵘ))` with `f = q − q₀` (which is additive). -/
theorem existsUnique_qc {g : ℕ} {q : (Fin g → ZMod 2 × ZMod 2) → ZMod 2} (hq : IsRefinement q) :
    ∃! c, ∀ x, q x = qc c x := by
  set f : (Fin g → ZMod 2 × ZMod 2) → ZMod 2 := fun x => q x + q0 x with hf
  have fadd : ∀ x y, f (x + y) = f x + f y := fun x y => by
    simp only [hf, hq x y, q0_add]
    have := zmod2_add_self (omega x y)
    linear_combination this
  let F : (Fin g → ZMod 2 × ZMod 2) →+ ZMod 2 :=
    { toFun := f
      map_zero' := by
        have h := fadd 0 0
        rw [add_zero] at h
        have h2 := zmod2_add_self (f 0)
        linear_combination (norm := first | ring1 | (ring_nf; reduce_mod_char)) h - h2
      map_add' := fadd }
  set c : Fin g → ZMod 2 × ZMod 2 := fun i => (f (Pi.single i (0, 1)), f (Pi.single i (1, 0)))
    with hc
  have hsmul : ∀ (i : Fin g) (a : ZMod 2) (e : ZMod 2 × ZMod 2), e = (1, 0) ∨ e = (0, 1) →
      F (Pi.single i (a • e)) = a * F (Pi.single i e) := fun i a e _ => by
    rcases zmod2_cases a with rfl | rfl
    · rw [zero_smul, Pi.single_zero, map_zero, zero_mul]
    · rw [one_smul, one_mul]
  have hFx : ∀ x, F x = omega c x := fun x => by
    have hx : x = ∑ i, (Pi.single i ((x i).1 • ((1 : ZMod 2), (0 : ZMod 2))) +
        Pi.single i ((x i).2 • ((0 : ZMod 2), (1 : ZMod 2)))) := by
      funext j
      simp only [Finset.sum_add_distrib, Pi.add_apply, Finset.sum_apply, Pi.single_apply,
        Finset.sum_ite_eq, Finset.mem_univ, if_true]
      ext <;> simp
    conv_lhs => rw [hx]
    rw [map_sum, omega]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_add, hsmul i _ _ (Or.inl rfl), hsmul i _ _ (Or.inr rfl)]
    simp only [hc]
    show _ = f (Pi.single i (0, 1)) * (x i).2 + f (Pi.single i (1, 0)) * (x i).1
    change (x i).1 * f _ + (x i).2 * f _ = _
    ring
  refine ⟨c, fun x => ?_, fun c' hc' => ?_⟩
  · have h := hFx x
    change q x + q0 x = omega c x at h
    rw [qc]
    have := zmod2_add_self (q0 x)
    linear_combination (norm := first | ring1 | (ring_nf; reduce_mod_char)) h + this
  · funext i
    have e1 := hc' (Pi.single i (0, 1))
    have e2 := hc' (Pi.single i (1, 0))
    have f1 := hFx (Pi.single i (0, 1))
    have f2 := hFx (Pi.single i (1, 0))
    change q _ + q0 _ = _ at f1 f2
    simp only [qc, omega_single] at e1 e2 f1 f2
    simp only [mul_zero, mul_one, add_zero, zero_add] at e1 e2 f1 f2
    ext
    · linear_combination (norm := first | ring1 | (ring_nf; reduce_mod_char)) e1 - f1
    · linear_combination (norm := first | ring1 | (ring_nf; reduce_mod_char)) e2 - f2

/-- At genus `4` (Bring's curve): `136` even and `120` odd characteristics. -/
theorem genus_four : count 4 0 = 136 ∧ count 4 1 = 120 :=
  ⟨count_zero_eq 4 (by norm_num), count_one_eq 4 (by norm_num)⟩

end ThetaCharCount
