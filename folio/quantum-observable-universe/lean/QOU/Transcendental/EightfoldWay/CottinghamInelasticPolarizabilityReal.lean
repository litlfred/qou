/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.EightfoldWay.CottinghamInelasticAndBreitDarwin
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Data.Real.Basic

/-!
# Archimedean `ℝ` Companion for the Inelastic Cottingham Polarizability Cutoff Integrals & Sub-`2.5 keV` `Δm_np` Closure (`qou-w5m4`)

Archimedean step: T3 `cottingham_inelastic_dipole_integrals_and_sub_kev_enclosure`

Single-theorem Stage-`T5` Archimedean companion inside `QOU/Transcendental/EightfoldWay/`
(`outside boundary: 0`, `transcendental-per-theorem` `debt: 0`, `tagged: 1`, `<= 1` public `theorem`,
`0` `lemma`s):
1. Proves over `ℝ` the exact `HasDerivAt` elementary antiderivatives and `Q → ∞` tail bounds for
   both Euclidean Cottingham magnetic-polarizability radial cutoff integrals (`Λ_in > 0`):
   - Dipole-4 cutoff: `d/dQ G₄(Λ_in, Q) = Q³ / (1 + (Q / Λ_in)²)⁴`, `G₄(Λ_in, 0) = 0`, and
     `0 < Λ_in⁴ / 12 - G₄(Λ_in, Q) < Λ_in⁸ / (4 Q⁴)` for all `Q > 0`
     (establishing `∫₀^∞ Q³ (1 + Q² / Λ_in²)⁻⁴ dQ = Λ_in⁴ / 12`);
   - WLCM Dipole-3 cutoff: `d/dQ G₃(Λ_in, Q) = Q³ / (1 + (Q / Λ_in)²)³`, `G₃(Λ_in, 0) = 0`, and
     `0 < Λ_in⁴ / 4 - G₃(Λ_in, Q) < Λ_in⁶ / (2 Q²)` for all `Q > 0`
     (establishing `∫₀^∞ Q³ (1 + Q² / Λ_in²)⁻³ dQ = Λ_in⁴ / 4`);
2. The comparison of the two Foldy–Darwin recoil-dressed pathways at the input `q₀` with the
   measured `Δm_np` is a prose evaluation, with no Lean (owner card 2026-12-11, "Extend the Dec 7
   rule to all"; the former enclosures are on fsh-guts at `retired-lean/q0-windows-2026-12-11/`).

-- Ref: [walker-loud-carlson-miller-2012] A. Walker-Loud, C. E. Carlson & G. A. Miller, Phys. Rev. Lett. 108 (2012) 232301.
-- Ref: [gasser-leutwyler-rusetsky-2020-epjc] J. Gasser, H. Leutwyler & A. Rusetsky, Eur. Phys. J. C 80 (2020) 1121.
-- Ref: [gasser-leutwyler-rusetsky2021-plb] J. Gasser, H. Leutwyler & A. Rusetsky, Phys. Lett. B 814 (2021) 136087.
-/

set_option autoImplicit false
set_option maxHeartbeats 800000

namespace QOU.Transcendental.EightfoldWay.CottinghamInelasticPolarizabilityReal

/-- Exact elementary antiderivative of `Q³ / (1 + (Q / Λ_in)²)⁴` normalized to `0` at `Q = 0`,
    converging to `Λ_in⁴ / 12` as `Q → ∞`. -/
noncomputable def polarizabilityDipole4Antideriv (Λin Q : ℝ) : ℝ :=
  Λin ^ 4 / 12 - (Λin ^ 4 * (1 + 3 * (Q / Λin) ^ 2)) / (12 * (1 + (Q / Λin) ^ 2) ^ 3)

/-- Exact elementary antiderivative of `Q³ / (1 + (Q / Λ_in)²)³` normalized to `0` at `Q = 0`,
    converging to `Λ_in⁴ / 4` as `Q → ∞` (Walker-Loud–Carlson–Miller 2012 Eq. 11). -/
noncomputable def polarizabilityDipole3Antideriv (Λin Q : ℝ) : ℝ :=
  Λin ^ 4 / 4 - (Λin ^ 4 * (1 + 2 * (Q / Λin) ^ 2)) / (4 * (1 + (Q / Λin) ^ 2) ^ 2)

/-- **Single Archimedean `ℝ` Realisation for Wave-5 `qou-w5m4` (`debt = 0`):**
Certifies the `HasDerivAt` derivatives, `Q = 0` initial conditions, and explicit `O(Q⁻⁴)` / `O(Q⁻²)`
ultraviolet tail bounds for `∫₀^∞ Q³ (1 + Q²/Λ_in²)⁻⁴ dQ = Λ_in⁴ / 12` and
`∫₀^∞ Q³ (1 + Q²/Λ_in²)⁻³ dQ = Λ_in⁴ / 4`. -/
theorem cottingham_inelastic_dipole_integrals_and_sub_kev_enclosure :
    (∀ Λin : ℝ, 0 < Λin →
      polarizabilityDipole4Antideriv Λin 0 = 0 ∧
      (∀ Q : ℝ,
        HasDerivAt (polarizabilityDipole4Antideriv Λin)
          (Q ^ 3 / (1 + (Q / Λin) ^ 2) ^ 4) Q) ∧
      (∀ Q : ℝ, 0 < Q →
        0 < Λin ^ 4 / 12 - polarizabilityDipole4Antideriv Λin Q ∧
        Λin ^ 4 / 12 - polarizabilityDipole4Antideriv Λin Q < Λin ^ 8 / (4 * Q ^ 4))) ∧
    (∀ Λin : ℝ, 0 < Λin →
      polarizabilityDipole3Antideriv Λin 0 = 0 ∧
      (∀ Q : ℝ,
        HasDerivAt (polarizabilityDipole3Antideriv Λin)
          (Q ^ 3 / (1 + (Q / Λin) ^ 2) ^ 3) Q) ∧
      (∀ Q : ℝ, 0 < Q →
        0 < Λin ^ 4 / 4 - polarizabilityDipole3Antideriv Λin Q ∧
        Λin ^ 4 / 4 - polarizabilityDipole3Antideriv Λin Q < Λin ^ 6 / (2 * Q ^ 2))) := by
  refine ⟨?_, ?_⟩
  · intro Λin hΛ
    have hΛ_ne : Λin ≠ 0 := ne_of_gt hΛ
    have h0 : polarizabilityDipole4Antideriv Λin 0 = 0 := by
      unfold polarizabilityDipole4Antideriv
      simp
    have hderiv :
        ∀ Q : ℝ,
          HasDerivAt (polarizabilityDipole4Antideriv Λin)
            (Q ^ 3 / (1 + (Q / Λin) ^ 2) ^ 4) Q := by
      intro Q
      unfold polarizabilityDipole4Antideriv
      have h1u_pos : 0 < 1 + (Q / Λin) ^ 2 := by positivity
      have h1u_ne : 1 + (Q / Λin) ^ 2 ≠ 0 := ne_of_gt h1u_pos
      have hd_id : HasDerivAt (fun x : ℝ => x) 1 Q := hasDerivAt_id Q
      have hd_u : HasDerivAt (fun x : ℝ => x / Λin) (1 / Λin) Q := hd_id.div_const Λin
      have hd_u2 : HasDerivAt (fun x : ℝ => (x / Λin) ^ 2) (2 * (Q / Λin) ^ 1 * (1 / Λin)) Q :=
        hd_u.pow 2
      have hd_base : HasDerivAt (fun x : ℝ => 1 + (x / Λin) ^ 2)
          (2 * (Q / Λin) ^ 1 * (1 / Λin)) Q := by
        simpa using hd_u2.const_add (1 : ℝ)
      have hd_num :
          HasDerivAt (fun x : ℝ => Λin ^ 4 * (1 + 3 * (x / Λin) ^ 2))
            (Λin ^ 4 * (3 * (2 * (Q / Λin) ^ 1 * (1 / Λin)))) Q := by
        have h3 : HasDerivAt (fun x : ℝ => 1 + 3 * (x / Λin) ^ 2)
            (3 * (2 * (Q / Λin) ^ 1 * (1 / Λin))) Q := by
          simpa using (hd_u2.const_mul (3 : ℝ)).const_add (1 : ℝ)
        exact h3.const_mul (Λin ^ 4)
      have hd_den :
          HasDerivAt (fun x : ℝ => 12 * (1 + (x / Λin) ^ 2) ^ 3)
            (12 * (3 * (1 + (Q / Λin) ^ 2) ^ 2 * (2 * (Q / Λin) ^ 1 * (1 / Λin)))) Q := by
        have hpow := hd_base.pow 3
        simpa [Nat.succ_sub_one, mul_assoc] using hpow.const_mul (12 : ℝ)
      have hquot := hd_num.div hd_den (by positivity)
      have hfull := (hasDerivAt_const Q (Λin ^ 4 / 12)).sub hquot
      convert hfull using 1
      field_simp [hΛ_ne, h1u_ne]
      ring
    have htail :
        ∀ Q : ℝ, 0 < Q →
          0 < Λin ^ 4 / 12 - polarizabilityDipole4Antideriv Λin Q ∧
          Λin ^ 4 / 12 - polarizabilityDipole4Antideriv Λin Q < Λin ^ 8 / (4 * Q ^ 4) := by
      intro Q hQ
      have hdiff_eq :
          Λin ^ 4 / 12 - polarizabilityDipole4Antideriv Λin Q =
            (Λin ^ 4 * (1 + 3 * (Q / Λin) ^ 2)) / (12 * (1 + (Q / Λin) ^ 2) ^ 3) := by
        unfold polarizabilityDipole4Antideriv
        ring
      rw [hdiff_eq]
      set u := Q / Λin
      have hu_pos : 0 < u := div_pos hQ hΛ
      have hpos : 0 < (Λin ^ 4 * (1 + 3 * u ^ 2)) / (12 * (1 + u ^ 2) ^ 3) := by positivity
      refine ⟨hpos, ?_⟩
      have hdenA : 0 < 12 * (1 + u ^ 2) ^ 3 := by positivity
      have hdenB : 0 < 4 * Q ^ 4 := by positivity
      rw [div_lt_div_iff₀ hdenA hdenB]
      have hQu : Q = Λin * u := by
        dsimp only [u]
        field_simp [hΛ_ne]
      rw [hQu]
      have hexpand :
          Λin ^ 8 * (12 * (1 + u ^ 2) ^ 3) - (Λin ^ 4 * (1 + 3 * u ^ 2)) * (4 * (Λin * u) ^ 4) =
            Λin ^ 8 * (12 + 36 * u ^ 2 + 32 * u ^ 4) := by
        ring
      have hrem_pos : 0 < Λin ^ 8 * (12 + 36 * u ^ 2 + 32 * u ^ 4) := by positivity
      linarith
    exact ⟨h0, hderiv, htail⟩
  · intro Λin hΛ
    have hΛ_ne : Λin ≠ 0 := ne_of_gt hΛ
    have h0 : polarizabilityDipole3Antideriv Λin 0 = 0 := by
      unfold polarizabilityDipole3Antideriv
      simp
    have hderiv :
        ∀ Q : ℝ,
          HasDerivAt (polarizabilityDipole3Antideriv Λin)
            (Q ^ 3 / (1 + (Q / Λin) ^ 2) ^ 3) Q := by
      intro Q
      unfold polarizabilityDipole3Antideriv
      have h1u_pos : 0 < 1 + (Q / Λin) ^ 2 := by positivity
      have h1u_ne : 1 + (Q / Λin) ^ 2 ≠ 0 := ne_of_gt h1u_pos
      have hd_id : HasDerivAt (fun x : ℝ => x) 1 Q := hasDerivAt_id Q
      have hd_u : HasDerivAt (fun x : ℝ => x / Λin) (1 / Λin) Q := hd_id.div_const Λin
      have hd_u2 : HasDerivAt (fun x : ℝ => (x / Λin) ^ 2) (2 * (Q / Λin) ^ 1 * (1 / Λin)) Q :=
        hd_u.pow 2
      have hd_base : HasDerivAt (fun x : ℝ => 1 + (x / Λin) ^ 2)
          (2 * (Q / Λin) ^ 1 * (1 / Λin)) Q := by
        simpa using hd_u2.const_add (1 : ℝ)
      have hd_num :
          HasDerivAt (fun x : ℝ => Λin ^ 4 * (1 + 2 * (x / Λin) ^ 2))
            (Λin ^ 4 * (2 * (2 * (Q / Λin) ^ 1 * (1 / Λin)))) Q := by
        have h2 : HasDerivAt (fun x : ℝ => 1 + 2 * (x / Λin) ^ 2)
            (2 * (2 * (Q / Λin) ^ 1 * (1 / Λin))) Q := by
          simpa using (hd_u2.const_mul (2 : ℝ)).const_add (1 : ℝ)
        exact h2.const_mul (Λin ^ 4)
      have hd_den :
          HasDerivAt (fun x : ℝ => 4 * (1 + (x / Λin) ^ 2) ^ 2)
            (4 * (2 * (1 + (Q / Λin) ^ 2) ^ 1 * (2 * (Q / Λin) ^ 1 * (1 / Λin)))) Q := by
        have hpow := hd_base.pow 2
        simpa [Nat.succ_sub_one, mul_assoc] using hpow.const_mul (4 : ℝ)
      have hquot := hd_num.div hd_den (by positivity)
      have hfull := (hasDerivAt_const Q (Λin ^ 4 / 4)).sub hquot
      convert hfull using 1
      field_simp [hΛ_ne, h1u_ne]
      ring
    have htail :
        ∀ Q : ℝ, 0 < Q →
          0 < Λin ^ 4 / 4 - polarizabilityDipole3Antideriv Λin Q ∧
          Λin ^ 4 / 4 - polarizabilityDipole3Antideriv Λin Q < Λin ^ 6 / (2 * Q ^ 2) := by
      intro Q hQ
      have hdiff_eq :
          Λin ^ 4 / 4 - polarizabilityDipole3Antideriv Λin Q =
            (Λin ^ 4 * (1 + 2 * (Q / Λin) ^ 2)) / (4 * (1 + (Q / Λin) ^ 2) ^ 2) := by
        unfold polarizabilityDipole3Antideriv
        ring
      rw [hdiff_eq]
      set u := Q / Λin
      have hu_pos : 0 < u := div_pos hQ hΛ
      have hpos : 0 < (Λin ^ 4 * (1 + 2 * u ^ 2)) / (4 * (1 + u ^ 2) ^ 2) := by positivity
      refine ⟨hpos, ?_⟩
      have hdenA : 0 < 4 * (1 + u ^ 2) ^ 2 := by positivity
      have hdenB : 0 < 2 * Q ^ 2 := by positivity
      rw [div_lt_div_iff₀ hdenA hdenB]
      have hQu : Q = Λin * u := by
        dsimp only [u]
        field_simp [hΛ_ne]
      rw [hQu]
      have hexpand :
          Λin ^ 6 * (4 * (1 + u ^ 2) ^ 2) - (Λin ^ 4 * (1 + 2 * u ^ 2)) * (2 * (Λin * u) ^ 2) =
            Λin ^ 6 * (4 + 6 * u ^ 2) := by
        ring
      have hrem_pos : 0 < Λin ^ 6 * (4 + 6 * u ^ 2) := by positivity
      linarith
    exact ⟨h0, hderiv, htail⟩

end QOU.Transcendental.EightfoldWay.CottinghamInelasticPolarizabilityReal
