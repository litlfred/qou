import QOU.MassTheory.PairSkeinMassConventionD
import QOU.StandardModel.Particles.Composites
import QOU.StandardModel.QuarkMassConditionalConjectures
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module

/-!
# What the leading mass laws of the pion and the kaon say, and where their form comes from

Beans qou-hu7x (`conj:chiral-light-quark-mass-laws`) and qou-mkem (the electromagnetic addend).
No measured value appears here. `R` is a commutative ring; an order is used only where a statement
is an inequality.

Write `p0, pp, kp, k0` for the squared masses of `π⁰, π⁺, K⁺, K⁰`, `ε` for the kaon's share of the
electromagnetic shift `d`, and `2 m_s = ρ (m_u + m_d)` for the strange ratio.

**1. The word.** `P = σ₀²` is the word of `π⁺` and of `K⁺`.
* `word_add_inv`: `P + P⁻¹ = δ² - 2` is a scalar of the vacuum ring, `δ = q + q⁻¹`.
* `word_part`: a functional that is linear on scalars and agrees on `P` and `P⁻¹` has
  `2 f(P) = (δ² - 2) f(1)`.
* `reading_eq`: a reading that does not see the generation agrees on `K⁺` and `π⁺`.

**2. The form `B (m_a + m_b)`.**
* `pair_conj`: the pair mass read at `q⁻¹` is the pair mass with the strands exchanged.
* `pair_form_iff`: the pair mass has the form `B (m_a + m_b)` only if `q - q⁻¹ = 0`.
* `pair_even_form`: its bar-even part has that form for every `q`, with `B = κ`.
* `pair_split`: read at `q` alone it separates `π⁺` from `π⁰` by `(q - q⁻¹)(m_u - m_d)/2`.
* `form_of_even`: a mass `α a + β b` with `β = ᾱ` and `ᾱ = α` has the form `α (a + b)`.
* `three_masses_fit`: any three flavoured masses have the form, so they do not test it.
* `square_not_form`: the form cannot hold for a mass and for its square.

**3. Content of the laws.**
* `laws_iff`: the laws hold for some `B, m_u, m_d, m_s, d` exactly when
  `k0 + kp = (ρ + 1) p0 + ε (pp - p0)`.
* `laws_free_share`: with `ε` free they hold for all masses with `pp - p0` a unit.
* `laws_without_ratio`: without the strange ratio they are a change of variables, for every `ε`.
* `ratio_share_shift_free`: at a fixed `q` the bar-even pair mass realises every `ρ`, `ε` and `d`.
* `word_mass_refutes`: masses that depend on the word alone violate them for `ε ≥ 1`, `ρ > 1`.

**4. The electromagnetic addend.** `kp = r pp + e`, with `r` the strong core.
* `addend_eq`: `2 e = 2 (ε - r) d - B (m_d - m_u)`.
* `share_gt_core`: `e > 0`, `d > 0`, `m_u ≤ m_d` force `ε > r`.
* `core_gt_shares`: `1`, `[2]` and `[3]/2` are all below `[3][4]` for `δ ≥ 2`.
* `addend_neg_of_dashen`: at `ε = 1` a positive addend makes `π⁺` lighter than `π⁰`.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.PionKaonMassLaws

/-! ## 1. The word -/

section Word

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `σ² + σ⁻² = (δ² - 2)·1`: the word of `π⁺` plus the word of `π⁻` is a scalar. -/
theorem word_add_inv (s t : A) (q qi : R) (hq : q * qi = 1) (hs : s * s = (q - qi) • s + 1)
    (ht : t = s - (q - qi) • (1 : A)) :
    s * s + t * t = ((q + qi) ^ 2 - 2) • (1 : A) := by
  have e : t * t = s * s - (2 * (q - qi)) • s + ((q - qi) ^ 2) • (1 : A) := by
    rw [ht]
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  have c : (q + qi) ^ 2 - 2 = (q - qi) ^ 2 + 2 := by linear_combination 4 * hq
  rw [e, hs, c]
  module

/-- **The word part of a mass that does not separate `π⁺` from `π⁻` lies in the vacuum ring.**
Only additivity of `f`, and linearity on the multiples of `1`, are used. -/
theorem word_part (f : A →+ R) (hf1 : ∀ r : R, f (r • (1 : A)) = r * f 1) (s t : A)
    (q qi : R) (hq : q * qi = 1) (hs : s * s = (q - qi) • s + 1) (ht : t = s - (q - qi) • (1 : A))
    (hf : f (t * t) = f (s * s)) : 2 * f (s * s) = ((q + qi) ^ 2 - 2) * f 1 := by
  have h := congrArg f (word_add_inv s t q qi hq hs ht)
  rw [map_add, hf, hf1] at h
  linear_combination h

open QOU.StandardModel.Particles in
/-- **A reading of the word, the strand weights and the orientations, but not of the generations,
gives `K⁺` and `π⁺` the same value.** -/
theorem reading_eq {X : Type*} (F : QOU.BraidKnot.BraidWord 2 → ℤ → Bool → ℤ → Bool → X) :
    F kaonPlus.word kaonPlus.quark.weight kaonPlus.quark.matter kaonPlus.antiquark.weight
        kaonPlus.antiquark.matter
      = F pionPlus.word pionPlus.quark.weight pionPlus.quark.matter pionPlus.antiquark.weight
        pionPlus.antiquark.matter := rfl

end Word

/-! ## 2. The form `B (m_a + m_b)` -/

section Form

variable {R : Type*} [CommRing R]

open QOU.MassTheory.PairSkeinD

/-- `z(q⁻¹) = z(q) - h`. -/
theorem zD_inv (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    zD (Ring.inverse q) = zD q - hD q := by
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have e2 : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  have e3 : (Ring.inverse q ^ 2 + 1) * (q ^ 2 * Ring.inverse (q ^ 2 + 1)) = 1 := by
    linear_combination e2 + (q * Ring.inverse q + 1) * Ring.inverse (q ^ 2 + 1) * e1
  have e4 : Ring.inverse (Ring.inverse q ^ 2 + 1) = q ^ 2 * Ring.inverse (q ^ 2 + 1) := by
    have hu : IsUnit (Ring.inverse q ^ 2 + 1) := IsUnit.of_mul_eq_one (a := _) _ e3
    have := Ring.inverse_mul_cancel _ hu
    calc _ = Ring.inverse (Ring.inverse q ^ 2 + 1)
          * ((Ring.inverse q ^ 2 + 1) * (q ^ 2 * Ring.inverse (q ^ 2 + 1))) := by rw [e3, mul_one]
      _ = _ := by rw [← mul_assoc, this, one_mul]
  rw [zD_sub_hD q hq h2, zD, e4]
  linear_combination (Ring.inverse q * Ring.inverse (q ^ 2 + 1)) * (q * Ring.inverse q + 1) * e1

theorem hD_inv (q : R) (hq : IsUnit q) : hD (Ring.inverse q) = -hD q := by
  have : Ring.inverse (Ring.inverse q) = q := by
    obtain ⟨u, rfl⟩ := hq
    rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  simp only [hD, QStep.stepTwo, this]
  ring

/-- **Reading the pair mass at `q⁻¹` exchanges the two strands.** The antiparticle, which has the
dual weights in the exchanged order and is read at `q⁻¹`, therefore has the mass of the particle. -/
theorem pair_conj (q a b : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    pairMassD (Ring.inverse q) a b = pairMassD q b a := by
  rw [pairMassD_eq, pairMassD_eq, zD_inv q hq h2, hD_inv q hq]
  ring

/-- **The pair mass itself does not have the form of the leading laws**: if
`S(a, b) = B (a + b)` for all weights, then `q - q⁻¹ = 0`. -/
theorem pair_form_iff (q : R) :
    (∃ B : R, ∀ a b : R, pairMassD q a b = B * (a + b)) ↔ hD q = 0 := by
  constructor
  · rintro ⟨B, h⟩
    have h1 := h 1 0
    have h2 := h 0 1
    rw [pairMassD_eq] at h1 h2
    linear_combination h1 - h2
  · intro h
    exact ⟨zD q, fun a b => by rw [pairMassD_eq, h]; ring⟩

/-- **The bar-even part of the pair mass has the form of the leading laws**, with `B = κ`. -/
theorem pair_even_form (q a b : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    pairMassD q a b + pairMassD (Ring.inverse q) a b = kappaD q * (a + b) := by
  rw [pair_conj q a b hq h2, pairMassD_eq, pairMassD_eq, kappaD_eq]
  ring

/-- The neutral pion, half `u ū` and half `d d̄`, has the bar-even mass `κ (m_u + m_d)`, the same as
the charged pion. -/
theorem neutral_even_form (q u d : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    (pairMassD q u u + pairMassD (Ring.inverse q) u u)
        + (pairMassD q d d + pairMassD (Ring.inverse q) d d)
      = 2 * (pairMassD q u d + pairMassD (Ring.inverse q) u d) := by
  rw [pair_even_form q u u hq h2, pair_even_form q d d hq h2, pair_even_form q u d hq h2]
  ring

/-- The pair mass read at `q` alone separates the two pions even without electromagnetism, by
`2 (π⁺ - π⁰) = h (m_u - m_d)`. -/
theorem pair_split (q u d : R) :
    2 * pairMassD q u d - (pairMassD q u u + pairMassD q d d) = hD q * (u - d) := by
  simp only [pairMassD_eq]
  ring

/-- **Where the form comes from.** Let a mass be linear in the strand weights, `α a + β b`. If the
antiparticle read at `q⁻¹` has the same mass and the mass is bar-even, it is `α (a + b)`. -/
theorem form_of_even (bar : R →+* R) (α β : R)
    (hC : ∀ a b : R, bar a = a → bar b = b → bar (α * b + β * a) = α * a + β * b)
    (he : ∀ a b : R, bar a = a → bar b = b → bar (α * a + β * b) = α * a + β * b) :
    ∀ a b : R, α * a + β * b = α * (a + b) := by
  have h1 := hC 1 0 (map_one _) (map_zero _)
  have h2 := he 0 1 (map_zero _) (map_one _)
  simp only [mul_one, mul_zero, zero_add, add_zero] at h1 h2
  intro a b
  rw [← h1, h2]
  ring

/-- **Three flavoured masses never test the form.** If `2` is a unit, any three elements are
`m_u + m_d`, `m_u + m_s`, `m_d + m_s`. -/
theorem three_masses_fit (i x y z : R) (hi : 2 * i = 1) :
    ∃ u d s : R, u + d = x ∧ u + s = y ∧ d + s = z :=
  ⟨i * (x + y - z), i * (x + z - y), i * (y + z - x), by linear_combination x * hi,
    by linear_combination y * hi, by linear_combination z * hi⟩

/-- **The form cannot hold both for a mass and for its square**, for all weights. -/
theorem square_not_form (B C : R) (h : ∀ a b : R, (B * (a + b)) ^ 2 = C * (a + b)) :
    2 * B ^ 2 = 0 := by
  have h1 := h 1 0
  have h2 := h 1 1
  linear_combination h2 - 2 * h1

end Form

/-! ## 3. The content of the laws -/

section Content

variable {R : Type*} [CommRing R]

/-- The leading laws with strange ratio `ρ` and electromagnetic share `ε`. -/
structure Laws (ρ ε B u d s D p0 pp kp k0 : R) : Prop where
  pi0 : p0 = B * (u + d)
  pip : pp = B * (u + d) + D
  kpl : kp = B * (u + s) + ε * D
  kze : k0 = B * (d + s)
  strange : 2 * s = ρ * (u + d)

open QOU.StandardModel.QuarkMassConditionalConjectures in
/-- The class of the conjecture together with a strange ratio `ρ` is `Laws`. -/
theorem laws_of_class (ρ B u d s D ε p0 pp kp k0 : R)
    [h : ChiralLightQuarkMassLaws R B u d s D ε p0 pp kp k0] (hs : 2 * s = ρ * (u + d)) :
    Laws ρ ε B u d s D p0 pp kp k0 :=
  ⟨h.pi0_law, h.pip_law, h.kp_law, h.k0_law, hs⟩

/-- The one relation among the four masses. -/
theorem Laws.relation {ρ ε B u d s D p0 pp kp k0 : R} (h : Laws ρ ε B u d s D p0 pp kp k0) :
    k0 + kp = (ρ + 1) * p0 + ε * (pp - p0) := by
  rw [h.pi0, h.pip, h.kpl, h.kze]
  linear_combination B * h.strange

/-- **The laws say exactly one thing about the four masses.** -/
theorem laws_iff (ρ ε i p0 pp kp k0 : R) (hi : 2 * i = 1) :
    (∃ B u d s D : R, Laws ρ ε B u d s D p0 pp kp k0) ↔
      k0 + kp = (ρ + 1) * p0 + ε * (pp - p0) := by
  constructor
  · rintro ⟨B, u, d, s, D, h⟩
    exact h.relation
  · intro h
    refine ⟨1, i * (p0 + kp - k0 - ε * (pp - p0)), i * (p0 - kp + k0 + ε * (pp - p0)),
      i * (ρ * p0), pp - p0, ?_, ?_, ?_, ?_, ?_⟩
    · linear_combination -p0 * hi
    · linear_combination -p0 * hi
    · linear_combination i * h - kp * hi + ε * (pp - p0) * hi
    · linear_combination i * h - k0 * hi
    · ring

/-- **With the share `ε` left free the laws exclude nothing**: they hold for every four masses with
`pp - p0` a unit. -/
theorem laws_free_share (ρ i p0 pp kp k0 : R) (hi : 2 * i = 1) (hu : IsUnit (pp - p0)) :
    ∃ ε B u d s D : R, Laws ρ ε B u d s D p0 pp kp k0 := by
  obtain ⟨v, hv⟩ := hu.exists_right_inv
  refine ⟨v * (k0 + kp - (ρ + 1) * p0), (laws_iff ρ _ i p0 pp kp k0 hi).2 ?_⟩
  linear_combination -(k0 + kp - (ρ + 1) * p0) * hv

/-- **Without the strange ratio the laws are a change of variables**: for every share `ε`, every four
masses satisfy the other four laws, with `B = 1`. -/
theorem laws_without_ratio (ε i p0 pp kp k0 : R) (hi : 2 * i = 1) :
    ∃ u d s D : R, p0 = u + d ∧ pp = u + d + D ∧ kp = u + s + ε * D ∧ k0 = d + s := by
  refine ⟨i * (p0 + kp - k0 - ε * (pp - p0)), i * (p0 - kp + k0 + ε * (pp - p0)),
    i * (kp + k0 - p0 - ε * (pp - p0)), pp - p0, ?_, ?_, ?_, ?_⟩
  · linear_combination -p0 * hi
  · linear_combination -p0 * hi
  · linear_combination (-kp + ε * (pp - p0)) * hi
  · linear_combination -k0 * hi

open QOU.MassTheory.PairSkeinD in
/-- The bar-even pair mass `S(a, b) + S̄(a, b)`. -/
noncomputable def evenMass (q a b : R) : R := pairMassD q a b + pairMassD (Ring.inverse q) a b

open QOU.MassTheory.PairSkeinD in
/-- **The strange ratio, the share and the size of the electromagnetic shift are independent of the
word and of the bar-even pair mass.** At one and the same `q`, with equal up and down weights `1`,
every `ρ`, `ε` and `D` occur in the laws with `B = κ`; the pion masses do not depend on `ρ` or `ε`. -/
theorem ratio_share_shift_free (q ρ ε D : R) (hq : IsUnit q)
    (h2 : IsUnit (q ^ 2 + 1)) :
    Laws ρ ε (kappaD q) 1 1 ρ D (evenMass q 1 1) (evenMass q 1 1 + D)
      (evenMass q 1 ρ + ε * D) (evenMass q 1 ρ) := by
  simp only [evenMass, pair_even_form q _ _ hq h2]
  exact ⟨by ring, by ring, by ring, by ring, by ring⟩

end Content

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **A mass that depends on the word alone violates the laws** for every share `ε ≥ 1` and strange
ratio `ρ > 1`, when `π⁺` is not lighter than `π⁰`. -/
theorem word_mass_refutes {ρ ε B u d s D p0 pp : R} (h : Laws ρ ε B u d s D p0 pp pp p0)
    (h0 : 0 < p0) (hp : p0 ≤ pp) (hε : 1 ≤ ε) (hρ : 1 < ρ) : False := by
  have e := h.relation
  nlinarith [mul_nonneg (sub_nonneg.2 hε) (sub_nonneg.2 hp), mul_pos (sub_pos.2 hρ) h0]

/-! ## 4. The electromagnetic addend -/

/-- The strong core `r` read on the isospin average without electromagnetism, `ρ = 2r - 1`, and the
addend `e = kp - r pp`: `2 e = 2 (ε - r) D - B (d - u)`. -/
theorem addend_eq {R : Type*} [CommRing R] {r ε B u d s D p0 pp kp k0 e : R}
    (h : Laws (2 * r - 1) ε B u d s D p0 pp kp k0) (he : kp = r * pp + e) :
    2 * e = 2 * (ε - r) * D - B * (d - u) := by
  have h1 := h.kpl
  have h2 := h.pip
  linear_combination -2 * he + 2 * h1 - 2 * r * h2 + B * h.strange

/-- **A positive addend needs a kaon share larger than the whole core.** -/
theorem share_gt_core {r ε B u d s D p0 pp kp k0 e : R}
    (h : Laws (2 * r - 1) ε B u d s D p0 pp kp k0) (he : kp = r * pp + e) (hB : 0 ≤ B)
    (hud : u ≤ d) (hD : 0 < D) (hpos : 0 < e) : r < ε := by
  have h1 := addend_eq h he
  have h2 := mul_nonneg hB (sub_nonneg.2 hud)
  by_contra hc
  nlinarith [mul_nonneg (sub_nonneg.2 (not_lt.1 hc)) hD.le]

/-- **The shares named with the conjecture are below the core.** With `t = q + q⁻¹ ≥ 2`,
`[2] = t`, `[3] = t² - 1`, `[4] = t³ - 2t`: `1`, `[2]` and `[3]/2` are less than `[3][4]`. -/
theorem core_gt_shares (t : R) (ht : 2 ≤ t) :
    1 < (t ^ 2 - 1) * (t ^ 3 - 2 * t) ∧ t < (t ^ 2 - 1) * (t ^ 3 - 2 * t) ∧
      t ^ 2 - 1 < 2 * ((t ^ 2 - 1) * (t ^ 3 - 2 * t)) := by
  have h3 : 3 ≤ t ^ 2 - 1 := by nlinarith
  have h4 : 2 * t ≤ t ^ 3 - 2 * t := by nlinarith [mul_nonneg (sub_nonneg.2 ht) (sub_nonneg.2 h3)]
  have h : 3 * (2 * t) ≤ (t ^ 2 - 1) * (t ^ 3 - 2 * t) :=
    mul_le_mul h3 h4 (by linarith) (by linarith)
  refine ⟨by linarith, by linarith, ?_⟩
  nlinarith [mul_le_mul_of_nonneg_left h4 (show (0 : R) ≤ t ^ 2 - 1 by linarith)]

/-- **With the equal share `ε = 1`, a positive addend makes `π⁺` lighter than `π⁰`.** -/
theorem addend_neg_of_dashen {r B u d s D p0 pp kp k0 e : R}
    (h : Laws (2 * r - 1) 1 B u d s D p0 pp kp k0) (he : kp = r * pp + e) (hr : 1 < r)
    (hB : 0 ≤ B) (hud : u ≤ d) (hpos : 0 < e) : pp < p0 := by
  have h1 := addend_eq h he
  have h2 := mul_nonneg hB (sub_nonneg.2 hud)
  have h3 : pp = p0 + D := by rw [h.pi0, h.pip]
  by_contra hc
  have hD : 0 ≤ D := by linarith [not_lt.1 hc]
  nlinarith [mul_nonneg (sub_pos.2 hr).le hD]

end Order

end QOU.EightfoldWay.PionKaonMassLaws
