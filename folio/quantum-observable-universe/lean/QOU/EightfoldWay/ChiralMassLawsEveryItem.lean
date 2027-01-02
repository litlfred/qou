import QOU.EightfoldWay.PionKaonMassLaws

/-!
# What the chiral mass laws say: every item in one theorem

`chiral_mass_laws_every_item` states together the four items of the page. `Laws` are the four laws
with the ratio `2 mₛ = ρ (m_u + m_d)`, and `pairMassD q a b` is the pair mass `S_q(a, b)`.
-/

namespace QOU.EightfoldWay.PionKaonMassLaws

open QOU.MassTheory.PairSkeinD

/-- **What the chiral mass laws say.** -/
theorem chiral_mass_laws_every_item :
    (∀ {R : Type*} [CommRing R] (i : R), 2 * i = 1 →
      (∀ ρ ε p0 pp kp k0 : R, (∃ B u d s D : R, Laws ρ ε B u d s D p0 pp kp k0) ↔
        k0 + kp = (ρ + 1) * p0 + ε * (pp - p0)) ∧
      ∀ ρ p0 pp kp k0 : R, IsUnit (pp - p0) →
        ∃ ε B u d s D : R, Laws ρ ε B u d s D p0 pp kp k0) ∧
    (∀ {R : Type*} [CommRing R] (q : R),
      ((∃ B : R, ∀ a b : R, pairMassD q a b = B * (a + b)) ↔ hD q = 0) ∧
      (IsUnit q → IsUnit (q ^ 2 + 1) → ∀ a b : R,
        pairMassD q a b + pairMassD (Ring.inverse q) a b = kappaD q * (a + b)) ∧
      ∀ u d : R, 2 * pairMassD q u d - (pairMassD q u u + pairMassD q d d) = hD q * (u - d)) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (ρ ε B u d s D p0 pp : R),
      0 < p0 → p0 ≤ pp → 1 ≤ ε → 1 < ρ → ¬ Laws ρ ε B u d s D p0 pp pp p0) ∧
    (∀ {R : Type*} [CommRing R] (r ε B u d s D p0 pp kp k0 e : R),
      Laws (2 * r - 1) ε B u d s D p0 pp kp k0 → kp = r * pp + e →
        2 * e = 2 * (ε - r) * D - B * (d - u)) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R],
      (∀ r ε B u d s D p0 pp kp k0 e : R, Laws (2 * r - 1) ε B u d s D p0 pp kp k0 →
        kp = r * pp + e → 0 ≤ B → u ≤ d → 0 < e →
          (0 < D → r < ε) ∧ (ε = 1 → 1 < r → pp < p0)) ∧
      ∀ t : R, 2 ≤ t → 1 < (t ^ 2 - 1) * (t ^ 3 - 2 * t) ∧ t < (t ^ 2 - 1) * (t ^ 3 - 2 * t) ∧
        t ^ 2 - 1 < 2 * ((t ^ 2 - 1) * (t ^ 3 - 2 * t))) := by
  refine ⟨fun i hi => ⟨fun ρ ε p0 pp kp k0 => laws_iff ρ ε i p0 pp kp k0 hi,
      fun ρ p0 pp kp k0 hu => laws_free_share ρ i p0 pp kp k0 hi hu⟩,
    fun q => ⟨pair_form_iff q, fun hq h2 a b => pair_even_form q a b hq h2, pair_split q⟩,
    fun ρ ε B u d s D p0 pp h0 hp hε hρ h => word_mass_refutes h h0 hp hε hρ,
    fun r ε B u d s D p0 pp kp k0 e h he => addend_eq h he,
    fun r ε B u d s D p0 pp kp k0 e h he hB hud hpos => ⟨fun hD => share_gt_core h he hB hud hD hpos,
      ?_⟩, core_gt_shares⟩
  rintro rfl hr
  exact addend_neg_of_dashen h he hr hB hud hpos

end QOU.EightfoldWay.PionKaonMassLaws
