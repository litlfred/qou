import QOU.Core.TowerProfile
import Mathlib.Tactic.FieldSimp

/-!
# QOU.Core.PolynomialCut — a rational polynomial applied to a located cut

Bean `qou-tnz2`; owner 2026-12-04 21:56Z (algebraic stays algebraic). The 4₁
Kashaev invariant is an integer polynomial in `c = cos(2π/N)`
(`QOU.Core.KashaevLevelProduct`), so its real place is that polynomial applied to
the root-isolation cut of `c`. This file gives `polyCut P c` by rational interval
bounds: a lower probe is a rational below `P` on a probe box of `c`, an upper
probe one above it. It is located by the Lipschitz bound of
`QOU.Core.Profile.exists_lipschitz`. No `ℝ`, no `[Coev]`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.PolynomialCut

open QOU.Core.LawvereCut Polynomial

/-- `P` applied to the cut `c`. -/
def polyCut (P : ℚ[X]) (c : Cut ℚ) : Cut ℚ where
  lower r := ∃ a b, c.lower a ∧ c.upper b ∧ ∀ y, a ≤ y → y ≤ b → r ≤ P.eval y
  upper r := ∃ a b, c.lower a ∧ c.upper b ∧ ∀ y, a ≤ y → y ≤ b → P.eval y ≤ r
  lower_down _ _ h := fun ⟨a, b, ha, hb, hr⟩ => ⟨a, b, ha, hb, fun y h1 h2 => h.trans (hr y h1 h2)⟩
  upper_up _ _ h := fun ⟨a, b, ha, hb, hr⟩ => ⟨a, b, ha, hb, fun y h1 h2 => (hr y h1 h2).trans h⟩
  ev r s := fun ⟨a, b, ha, hb, hr⟩ ⟨a', b', ha', hb', hs⟩ => by
    have h1 := c.ev a b' ha hb'
    have h2 := c.ev a' b ha' hb
    exact (hr (max a a') (le_max_left _ _) (max_le (c.ev a b ha hb) h2)).trans
      (hs (max a a') (le_max_right _ _) (max_le h1 (c.ev a' b' ha' hb')))

/-- **Located.** -/
theorem polyCut_located (P : ℚ[X]) {c : Cut ℚ} (hc : c.Located) : (polyCut P c).Located := by
  obtain ⟨a₀, b₀, ha₀, hb₀, -⟩ := hc 1 one_pos
  set M := |a₀| + |b₀|
  obtain ⟨L, hL0, hL⟩ := QOU.Core.Profile.exists_lipschitz P M (by positivity)
  intro ε hε
  set δ := ε / (2 * (L + 1))
  have hδ : 0 < δ := div_pos hε (by positivity)
  obtain ⟨a, b, ha, hb, hab⟩ := hc δ hδ
  -- shrink the box into `[a₀, b₀]`
  set a' := max a a₀
  set b' := min b b₀
  have ha' : c.lower a' := by
    rcases le_total a a₀ with h | h
    · simpa [a', max_eq_right h] using ha₀
    · simpa [a', max_eq_left h] using ha
  have hb' : c.upper b' := by
    rcases le_total b b₀ with h | h
    · simpa [b', min_eq_left h] using hb
    · simpa [b', min_eq_right h] using hb₀
  have hab' : a' ≤ b' := c.ev a' b' ha' hb'
  have hw : b' - a' ≤ δ := by
    have : a ≤ a' := le_max_left _ _
    have : b' ≤ b := min_le_left _ _
    linarith
  have hbox : ∀ y, a' ≤ y → y ≤ b' → |y| ≤ M := by
    intro y h1 h2
    have e1 : a₀ ≤ a' := le_max_right _ _
    have e2 : b' ≤ b₀ := min_le_right _ _
    rw [abs_le]
    constructor
    · have := neg_abs_le a₀; have := abs_nonneg b₀; linarith
    · have := le_abs_self b₀; have := abs_nonneg a₀; linarith
  have hclose : ∀ y, a' ≤ y → y ≤ b' → |P.eval y - P.eval a'| ≤ L * δ := by
    intro y h1 h2
    refine (hL y a' (hbox y h1 h2) (hbox a' le_rfl hab')).trans ?_
    apply mul_le_mul_of_nonneg_left _ hL0
    rw [abs_of_nonneg (by linarith)]
    linarith
  refine ⟨P.eval a' - L * δ, P.eval a' + L * δ,
    ⟨a', b', ha', hb', fun y h1 h2 => by linarith [(abs_le.mp (hclose y h1 h2)).1]⟩,
    ⟨a', b', ha', hb', fun y h1 h2 => by linarith [(abs_le.mp (hclose y h1 h2)).2]⟩, ?_⟩
  have : 2 * L * δ ≤ ε := by
    have hδe : δ * (2 * (L + 1)) = ε := by
      simp only [δ]; exact div_mul_cancel₀ _ (ne_of_gt (by linarith))
    nlinarith
  linarith

end QOU.Core.PolynomialCut
