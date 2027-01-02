import QOU.Nuclear.NucleonSplitTwoScale

/-!
# The nucleon split with one or two scales: every item in one theorem

`nucleon_split_scales_every_item` states together the three parts of the page. The divisions are
products with an inverse: `xi` stands for `x⁻¹`, with `x * xi = 1`.
-/

namespace QOU.Nuclear.NucleonSplitTwoScale

/-- **The nucleon split with one or two scales.** -/
theorem nucleon_split_scales_every_item {R : Type*} [CommRing R] :
    (∀ L E a Q ai Qi Gi : R, a * ai = 1 → Q * Qi = 1 → -(a * Q * E) * Gi = 1 →
      2 * L * E * Gi = -(2 * L) * (ai * Qi)) ∧
    (∀ f a Q hc D M hi Di Mi r ri : R, hc * hi = 1 → D * Di = 1 → M * Mi = 1 → r = D * hc * Mi →
      r * ri = 1 → -(f * a * Q * hc * ri) = -(f * a * Q * M * Di) ∧
      ∀ E₁ q qi : R, q * qi = 1 → 2 * D ^ 2 * E₁ = q * M →
        (-(f * a * Q * M * Di)) ^ 2 = 2 * f ^ 2 * a ^ 2 * Q ^ 2 * M * E₁ * qi ∧
        ∀ E₀ c₁ L fi ai Qi ci Gi : R, E₁ = c₁ * E₀ → f * fi = 1 → a * ai = 1 → Q * Qi = 1 →
          c₁ * ci = 1 → -(f * a * Q * M * Di) * Gi = 1 →
          (2 * L * E₀ * Gi) ^ 2 =
            2 * q * L ^ 2 * (fi ^ 2 * ai ^ 2 * Qi ^ 2 * ci) * (E₀ * Mi)) := by
  refine ⟨fun L E a Q ai Qi Gi ha hQ hG => ?_, fun f a Q hc D M hi Di Mi r ri hh hD hM hr hri =>
    ⟨?_, fun E₁ q qi hq hE => ⟨?_, fun E₀ c₁ L fi ai Qi ci Gi hE0 hf ha hQ hc1 hG => ?_⟩⟩⟩
  · have e : a * Q * (ai * Qi) = 1 := by linear_combination Q * Qi * ha + hQ
    linear_combination (-(2 * L * E * Gi)) * e - 2 * L * (ai * Qi) * hG
  · have e : hc * ri = M * Di := by
      subst hr
      linear_combination (-(hc * ri)) * hD - D * Di * hc * ri * hM + M * Di * hri
    linear_combination (-(f * a * Q)) * e
  · have e : M * Di ^ 2 = 2 * E₁ * qi := by
      linear_combination (-(M * Di ^ 2)) * hq - Di ^ 2 * qi * hE + 2 * E₁ * qi * (D * Di + 1) * hD
    linear_combination f ^ 2 * a ^ 2 * Q ^ 2 * M * e
  · subst hE0
    have hG2 : (f * a * Q * M * Di) ^ 2 * Gi ^ 2 = 1 := by
      linear_combination (-(f * a * Q * M * Di) * Gi + 1) * hG
    have e : M * Di ^ 2 = 2 * (c₁ * E₀) * qi := by
      linear_combination (-(M * Di ^ 2)) * hq - Di ^ 2 * qi * hE +
        2 * (c₁ * E₀) * qi * (D * Di + 1) * hD
    have e2 : q = 2 * (f ^ 2 * a ^ 2 * Q ^ 2 * M * c₁) * E₀ * Gi ^ 2 := by
      linear_combination -(q * hG2) + q * f ^ 2 * a ^ 2 * Q ^ 2 * M * Gi ^ 2 * e +
        2 * (f ^ 2 * a ^ 2 * Q ^ 2 * M * c₁) * E₀ * Gi ^ 2 * hq
    have e3 : f ^ 2 * a ^ 2 * Q ^ 2 * c₁ * M * (fi ^ 2 * ai ^ 2 * Qi ^ 2 * ci * Mi) = 1 := by
      have : (f * fi) ^ 2 * (a * ai) ^ 2 * (Q * Qi) ^ 2 * (c₁ * ci) * (M * Mi) = 1 := by
        rw [hf, ha, hQ, hc1, hM]; ring
      linear_combination this
    linear_combination (-(4 * L ^ 2 * E₀ ^ 2 * Gi ^ 2)) * e3 -
      2 * L ^ 2 * E₀ * (fi ^ 2 * ai ^ 2 * Qi ^ 2 * ci * Mi) * e2

end QOU.Nuclear.NucleonSplitTwoScale
