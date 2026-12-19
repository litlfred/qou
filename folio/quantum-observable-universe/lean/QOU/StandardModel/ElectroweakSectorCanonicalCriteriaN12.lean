import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.StandardModel.ElectroweakSectorCanonicalCriteriaN12` — canonical tests of `C_sector`

Named choice `N12`, sub-problem O2 (`C_sector`): which of the slot words `σ₁⁴` (W), `σ₃⁶` (Z),
`σ₅⁸` (H/B) at the far-commuting triple `(1,3,5)` of `B₆` lies in the bar-even singlet `A₊`?
Exploratory probe: `computations/probes/n12_sector_canonical_criteria_probe.py` (exact sympy).
This file formalises the clean parts (Mathlib only, ring-first, no division, no axioms):

1. **Slot position is invisible to every trace** (`slot_swap_13`, `slot_swap_35`,
   `trace_slot_symmetric_13`, `trace_slot_symmetric_35`): in any group whose elements
   `s₁,…,s₅` satisfy the braid relations, the cabled crossings `β = s₂s₁s₃s₂` and
   `γ = s₄s₃s₅s₄` conjugate `s₁ ↔ s₃` (fixing `s₅`) and `s₃ ↔ s₅` (fixing `s₁`). So the full
   `S₃` on the three slots is inner, and any class function `f` (`f (x * y) = f (y * x)`) of
   `s₁^a s₃^b s₅^c` is symmetric in `(a, b, c)`. A sector criterion can only see the exponent `k`.
2. **The most bar-even slot is the bottom one** (`bar_even_dominance_step`,
   `bar_even_ratio_strictly_decreasing`): with `σ^{2k} = c_k + d_k ε`,
   `2c_k = q^{2k} + q^{-2k}`, `2d_k = q^{2k} − q^{-2k}`, one has
   `(2c_a)(2d_b) − (2c_b)(2d_a) = 2 (q^{2(b−a)} − q^{-2(b−a)}) > 0` for `a < b`, `q > 1`: the ratio
   `c_k / d_k` decreases strictly in `k`. "Largest bar-even weight" selects `W = σ₁⁴`, not `H`.
3. **Universal grading is uniform** (`slot_reps_all_odd`): under the corpus slot map
   `σ^{2k} ↦ V_{2k−1}` the highest weights `3, 5, 7` are all odd, so the only tensor `ℤ/2`-grading of
   `Rep U_q(sl₂)` (and the Frobenius–Schur indicator `(−1)^n`) puts all three slots in one class.
4. **Riemann–Hurwitz separates the top carrier** (`involution_quotient_genus_le_two`,
   `carrier_is_involution_quotient_iff`, `no_proper_quotient_of_genus_three`): an involution of a
   closed genus-4 surface with `r` fixed points has quotient genus `g'` with
   `6 = 2(2g' − 2) + r`, so `g' ≤ 2`. Among the carrier genera `{1, 2, 3}` exactly `g = 3`
   (`H = T(2,8)`) is not an involution quotient; for Bring's surface the transposition (`r = 6`)
   and the double transposition (`r = 2`) realise `g' = 1, 2` (fixed points computed exactly in
   the probe; here only the Riemann–Hurwitz arithmetic `bring_involution_data` is recorded).
5. **The bridge is a premise** (`InvolutionQuotientSectorBridge`, `0` instances): IF the sector
   rule is "a carrier is bar-odd (doublet) iff its genus is the genus of `Σ₄/ι` for an
   involution `ι`", THEN `H` is the unique singlet (`singlet_forced_of_bridge`). The bridge is a
   new modelling premise, not derived; `bridge_satisfiable` shows it is non-vacuous.

-- Ref: [kassel2008] Ch. 1 (braid relations; cabling)
-- Ref: [farkas-kra1992] §V.1 (Riemann–Hurwitz)
-- Ref: [weber2005] (Bring's surface, Aut = S₅)
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakSectorCanonicalCriteriaN12

/-! ## 1. Slot position is inner -/

section SlotPermutation

variable {G : Type*} [Group G] {s₁ s₂ s₃ s₄ s₅ : G}

/-- `β = s₂ s₁ s₃ s₂` (the 2-cabled crossing of blocks `{1,2}` and `{3,4}`) carries `s₁` to `s₃`. -/
theorem slot_swap_13_left (b12 : s₁ * s₂ * s₁ = s₂ * s₁ * s₂)
    (b23 : s₂ * s₃ * s₂ = s₃ * s₂ * s₃) (c13 : s₁ * s₃ = s₃ * s₁) :
    (s₂ * s₁ * s₃ * s₂) * s₁ = s₃ * (s₂ * s₁ * s₃ * s₂) := by
  calc (s₂ * s₁ * s₃ * s₂) * s₁ = s₂ * (s₁ * s₃) * s₂ * s₁ := by simp only [mul_assoc]
    _ = s₂ * s₃ * (s₁ * s₂ * s₁) := by rw [c13]; simp only [mul_assoc]
    _ = (s₂ * s₃ * s₂) * s₁ * s₂ := by rw [b12]; simp only [mul_assoc]
    _ = s₃ * s₂ * (s₃ * s₁) * s₂ := by rw [b23]; simp only [mul_assoc]
    _ = s₃ * (s₂ * s₁ * s₃ * s₂) := by rw [← c13]; simp only [mul_assoc]

/-- `β = s₂ s₁ s₃ s₂` carries `s₃` to `s₁`. -/
theorem slot_swap_13_right (b12 : s₁ * s₂ * s₁ = s₂ * s₁ * s₂)
    (b23 : s₂ * s₃ * s₂ = s₃ * s₂ * s₃) :
    (s₂ * s₁ * s₃ * s₂) * s₃ = s₁ * (s₂ * s₁ * s₃ * s₂) := by
  calc (s₂ * s₁ * s₃ * s₂) * s₃ = s₂ * s₁ * (s₃ * s₂ * s₃) := by simp only [mul_assoc]
    _ = (s₂ * s₁ * s₂) * s₃ * s₂ := by rw [← b23]; simp only [mul_assoc]
    _ = s₁ * (s₂ * s₁ * s₃ * s₂) := by rw [← b12]; simp only [mul_assoc]

/-- An element commuting with each letter of a word commutes with the word: `β s₅ = s₅ β`. -/
theorem slot_fix_5 (c15 : s₁ * s₅ = s₅ * s₁) (c25 : s₂ * s₅ = s₅ * s₂)
    (c35 : s₃ * s₅ = s₅ * s₃) :
    (s₂ * s₁ * s₃ * s₂) * s₅ = s₅ * (s₂ * s₁ * s₃ * s₂) := by
  calc (s₂ * s₁ * s₃ * s₂) * s₅ = s₂ * s₁ * s₃ * (s₂ * s₅) := by simp only [mul_assoc]
    _ = s₂ * s₁ * (s₃ * s₅) * s₂ := by rw [c25]; simp only [mul_assoc]
    _ = s₂ * (s₁ * s₅) * s₃ * s₂ := by rw [c35]; simp only [mul_assoc]
    _ = (s₂ * s₅) * s₁ * s₃ * s₂ := by rw [c15]; simp only [mul_assoc]
    _ = s₅ * (s₂ * s₁ * s₃ * s₂) := by rw [c25]; simp only [mul_assoc]

/-- From `x * a = b * x` get `x * a ^ n = b ^ n * x`. -/
theorem intertwine_pow {x a b : G} (h : x * a = b * x) (n : ℕ) : x * a ^ n = b ^ n * x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, mul_assoc, h, ← mul_assoc, ← pow_succ]

/-- A class function is invariant under any intertwining `x * u = v * x`. -/
theorem classfun_intertwine {R : Type*} (f : G → R) (hf : ∀ a b : G, f (a * b) = f (b * a))
    {x u v : G} (h : x * u = v * x) : f v = f u := by
  have : v = x * u * x⁻¹ := by rw [h, mul_inv_cancel_right]
  rw [this, hf, ← mul_assoc, inv_mul_cancel, one_mul]

/-- **Slot symmetry 1 ↔ 3.** Every class function of `s₁^a s₃^b s₅^c` is symmetric in `(a, b)`. -/
theorem trace_slot_symmetric_13 {R : Type*} (f : G → R) (hf : ∀ a b : G, f (a * b) = f (b * a))
    (b12 : s₁ * s₂ * s₁ = s₂ * s₁ * s₂) (b23 : s₂ * s₃ * s₂ = s₃ * s₂ * s₃)
    (c13 : s₁ * s₃ = s₃ * s₁) (c15 : s₁ * s₅ = s₅ * s₁) (c25 : s₂ * s₅ = s₅ * s₂)
    (c35 : s₃ * s₅ = s₅ * s₃) (a b c : ℕ) :
    f (s₁ ^ a * s₃ ^ b * s₅ ^ c) = f (s₁ ^ b * s₃ ^ a * s₅ ^ c) := by
  have h1 := intertwine_pow (slot_swap_13_left b12 b23 c13) a
  have h3 := intertwine_pow (slot_swap_13_right b12 b23) b
  have h5 := intertwine_pow (slot_fix_5 c15 c25 c35) c
  have hcomm : s₃ ^ a * s₁ ^ b = s₁ ^ b * s₃ ^ a :=
    ((Commute.pow_pow (show Commute s₁ s₃ from c13) b a)).symm.eq
  have key : (s₂ * s₁ * s₃ * s₂) * (s₁ ^ a * s₃ ^ b * s₅ ^ c) = (s₁ ^ b * s₃ ^ a * s₅ ^ c) * (s₂ * s₁ * s₃ * s₂) := by
    calc (s₂ * s₁ * s₃ * s₂) * (s₁ ^ a * s₃ ^ b * s₅ ^ c) = ((s₂ * s₁ * s₃ * s₂) * s₁ ^ a) * s₃ ^ b * s₅ ^ c := by
          simp only [mul_assoc]
      _ = s₃ ^ a * ((s₂ * s₁ * s₃ * s₂) * s₃ ^ b) * s₅ ^ c := by rw [h1]; simp only [mul_assoc]
      _ = s₃ ^ a * s₁ ^ b * ((s₂ * s₁ * s₃ * s₂) * s₅ ^ c) := by rw [h3]; simp only [mul_assoc]
      _ = (s₃ ^ a * s₁ ^ b) * s₅ ^ c * (s₂ * s₁ * s₃ * s₂) := by rw [h5]; simp only [mul_assoc]
      _ = (s₁ ^ b * s₃ ^ a * s₅ ^ c) * (s₂ * s₁ * s₃ * s₂) := by rw [hcomm]
  exact (classfun_intertwine f hf key).symm

/-- **Slot symmetry 3 ↔ 5** (the same lemma applied to `s₅, s₄, s₃` with `s₁` far):
every class function of `s₁^a s₃^b s₅^c` is symmetric in `(b, c)`. -/
theorem trace_slot_symmetric_35 {R : Type*} (f : G → R) (hf : ∀ a b : G, f (a * b) = f (b * a))
    (b34 : s₃ * s₄ * s₃ = s₄ * s₃ * s₄) (b45 : s₄ * s₅ * s₄ = s₅ * s₄ * s₅)
    (c35 : s₃ * s₅ = s₅ * s₃) (c13 : s₁ * s₃ = s₃ * s₁) (c14 : s₁ * s₄ = s₄ * s₁)
    (c15 : s₁ * s₅ = s₅ * s₁) (a b c : ℕ) :
    f (s₁ ^ a * s₃ ^ b * s₅ ^ c) = f (s₁ ^ a * s₃ ^ c * s₅ ^ b) := by
  -- write `s₁^a s₃^b s₅^c = s₅^c s₃^b s₁^a` and use the 1↔3 lemma on the reversed chain
  -- `t₁ = s₅, t₂ = s₄, t₃ = s₃, t₅ = s₁`.
  have r : ∀ x y : ℕ, s₁ ^ a * s₃ ^ x * s₅ ^ y = s₅ ^ y * s₃ ^ x * s₁ ^ a := by
    intro x y
    have e13 : Commute (s₁ ^ a) (s₃ ^ x) := Commute.pow_pow (show Commute s₁ s₃ from c13) a x
    have e15 : Commute (s₁ ^ a) (s₅ ^ y) := Commute.pow_pow (show Commute s₁ s₅ from c15) a y
    have e35 : Commute (s₃ ^ x) (s₅ ^ y) := Commute.pow_pow (show Commute s₃ s₅ from c35) x y
    calc s₁ ^ a * s₃ ^ x * s₅ ^ y = s₃ ^ x * (s₁ ^ a * s₅ ^ y) := by rw [e13.eq, mul_assoc]
      _ = s₃ ^ x * (s₅ ^ y * s₁ ^ a) := by rw [e15.eq]
      _ = s₅ ^ y * s₃ ^ x * s₁ ^ a := by rw [← mul_assoc, e35.eq]
  rw [r b c, r c b]
  exact trace_slot_symmetric_13 (s₁ := s₅) (s₂ := s₄) (s₃ := s₃) (s₅ := s₁) f hf
    b45.symm b34.symm c35.symm c15.symm c14.symm c13.symm c b a

end SlotPermutation

/-! ## 2. Bar-even weight decreases with the framing -/

section BarEven

variable {R : Type*} [CommRing R]

/-- Ring identity (division-free): `(2c_a)(2d_b) − (2c_b)(2d_a) = 2 (q^{2b} qi^{2a} − q^{2a} qi^{2b})`
with `2c_k = q^{2k} + qi^{2k}`, `2d_k = q^{2k} − qi^{2k}`. -/
theorem bar_even_dominance_step (q qi : R) (a b : ℕ) :
    (q ^ (2 * a) + qi ^ (2 * a)) * (q ^ (2 * b) - qi ^ (2 * b)) -
        (q ^ (2 * b) + qi ^ (2 * b)) * (q ^ (2 * a) - qi ^ (2 * a)) =
      2 * (q ^ (2 * b) * qi ^ (2 * a) - q ^ (2 * a) * qi ^ (2 * b)) := by
  ring

/-- **The bar-even/bar-odd ratio strictly decreases in `k`** (`q > 1`, `q · qi = 1`): for
`b = a + m`, `m ≥ 1`, `(2c_a)(2d_b) > (2c_b)(2d_a)`. So "the most bar-even slot" is the one with
the smallest framing (`W = σ₁⁴`), never `σ₅⁸`. -/
theorem bar_even_ratio_strictly_decreasing [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : 1 < q) (hqi : 0 < qi) (hqq : q * qi = 1) (a m : ℕ) (hm : 0 < m) :
    (q ^ (2 * (a + m)) + qi ^ (2 * (a + m))) * (q ^ (2 * a) - qi ^ (2 * a)) <
      (q ^ (2 * a) + qi ^ (2 * a)) * (q ^ (2 * (a + m)) - qi ^ (2 * (a + m))) := by
  have e := bar_even_dominance_step q qi a (a + m)
  have u : q ^ (2 * (a + m)) * qi ^ (2 * a) = q ^ (2 * m) := by
    rw [show 2 * (a + m) = 2 * m + 2 * a by ring, pow_add, mul_assoc, ← mul_pow, hqq, one_pow,
      mul_one]
  have v : q ^ (2 * a) * qi ^ (2 * (a + m)) = qi ^ (2 * m) := by
    rw [show 2 * (a + m) = 2 * a + 2 * m by ring, pow_add, ← mul_assoc, ← mul_pow, hqq, one_pow,
      one_mul]
  have hqi1 : qi < 1 := by nlinarith
  have h1 : 1 < q ^ (2 * m) := one_lt_pow₀ hq (by omega)
  have h2 : qi ^ (2 * m) < 1 := pow_lt_one₀ hqi.le hqi1 (by omega)
  rw [u, v] at e
  linarith

end BarEven

/-! ## 3. Universal grading is uniform on the three slots -/

/-- Under `σ^{2k} ↦ V_{2k−1}` the slot highest weights `3, 5, 7` (`k = 2, 3, 4`) are all odd: one
class of the universal `ℤ/2`-grading of `Rep U_q(sl₂)` (Frobenius–Schur indicator `−1` for all). -/
theorem slot_reps_all_odd : ∀ k ∈ ({2, 3, 4} : Finset ℕ), (2 * k - 1) % 2 = 1 := by decide

/-! ## 4. Riemann–Hurwitz: genus 3 is not an involution quotient of genus 4 -/

/-- Riemann–Hurwitz relation for a degree-`n` branched cover of a genus-`g'` surface by a genus-4
surface with total ramification `r`: `2·4 − 2 = n (2g' − 2) + r`. -/
def RHRelation (n g' r : ℕ) : Prop := (6 : ℤ) = (n : ℤ) * (2 * (g' : ℤ) - 2) + (r : ℤ)

/-- Every involution quotient of a closed genus-4 surface has genus at most `2`. -/
theorem involution_quotient_genus_le_two {g' r : ℕ} (h : RHRelation 2 g' r) : g' ≤ 2 := by
  unfold RHRelation at h; push_cast at h; omega

/-- **Carrier genera vs involution quotients.** For `g ∈ {1, 2, 3}`:
`g` is the quotient genus of some involution of genus 4 iff `g ≠ 3`. -/
theorem carrier_is_involution_quotient_iff (g : ℕ) (hg : g = 1 ∨ g = 2 ∨ g = 3) :
    (∃ r : ℕ, RHRelation 2 g r) ↔ g ≠ 3 := by
  unfold RHRelation
  constructor
  · rintro ⟨r, hr⟩; push_cast at hr; omega
  · intro h3
    rcases hg with rfl | rfl | rfl
    · exact ⟨6, by norm_num⟩
    · exact ⟨2, by norm_num⟩
    · exact absurd rfl h3

/-- Genus 3 is not the base of ANY branched cover of degree `n ≥ 2` by a genus-4 surface. -/
theorem no_proper_quotient_of_genus_three {n r : ℕ} (hn : 2 ≤ n) : ¬ RHRelation n 3 r := by
  unfold RHRelation; push_cast; intro h; nlinarith

/-- Bring's surface: the transposition class (`r = 6` fixed points) and the double-transposition
class (`r = 2`) of `S₅` satisfy Riemann–Hurwitz with quotient genera `1` and `2` (fixed-point
counts computed exactly in `n12_sector_canonical_criteria_probe.py`, section E). -/
theorem bring_involution_data : RHRelation 2 1 6 ∧ RHRelation 2 2 2 := by
  unfold RHRelation; norm_num

/-! ## 5. The bridge premise (zero instances) -/

/-- Electroweak carrier labels with Seifert genus `g = k − 1`. -/
inductive EWSlot | W | Z | H
  deriving DecidableEq, Repr

/-- Seifert genus of the slot word `σ^{2k}`: `1, 2, 3`. -/
def EWSlot.genus : EWSlot → ℕ
  | .W => 1
  | .Z => 2
  | .H => 3

/-- **Modelling premise, not derived (`0` instances).** A sector assignment `odd : EWSlot → Prop`
(bar-odd doublet `A₋`) obeys the involution-quotient rule: a slot is a doublet iff its genus is
the genus of `Σ₄ / ι` for some involution `ι` (two-sheeted). -/
class InvolutionQuotientSectorBridge (odd : EWSlot → Prop) : Prop where
  odd_iff : ∀ x : EWSlot, odd x ↔ ∃ r : ℕ, RHRelation 2 x.genus r

/-- **Under the bridge, `H = σ₅⁸` is the unique singlet** (`A₊`), and `W, Z` are doublets. -/
theorem singlet_forced_of_bridge (odd : EWSlot → Prop) [inst : InvolutionQuotientSectorBridge odd] :
    ∀ x : EWSlot, ¬ odd x ↔ x = .H := by
  intro x
  rw [inst.odd_iff]
  cases x
  · refine ⟨fun h => absurd ⟨6, ?_⟩ h, fun h => by cases h⟩
    unfold RHRelation EWSlot.genus; norm_num
  · refine ⟨fun h => absurd ⟨2, ?_⟩ h, fun h => by cases h⟩
    unfold RHRelation EWSlot.genus; norm_num
  · refine ⟨fun _ => rfl, fun _ => ?_⟩
    rintro ⟨r, hr⟩
    unfold RHRelation EWSlot.genus at hr; push_cast at hr; omega

/-- The bridge is satisfiable (non-vacuous): `odd = (· ≠ H)` is an instance. -/
theorem bridge_satisfiable : InvolutionQuotientSectorBridge (fun x : EWSlot => x ≠ .H) := by
  refine ⟨fun x => ?_⟩
  cases x
  · refine ⟨fun _ => ⟨6, ?_⟩, fun _ h => by cases h⟩
    unfold RHRelation EWSlot.genus; norm_num
  · refine ⟨fun _ => ⟨2, ?_⟩, fun _ h => by cases h⟩
    unfold RHRelation EWSlot.genus; norm_num
  · refine ⟨fun h => absurd rfl h, fun ⟨r, hr⟩ => ?_⟩
    unfold RHRelation EWSlot.genus at hr; push_cast at hr; omega

end QOU.StandardModel.ElectroweakSectorCanonicalCriteriaN12
