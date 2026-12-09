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
2. Certifies rational `< 2.5 keV` (`< 0.0025 MeV`) enclosures around CODATA 2022
   `Δm_np^exp = 1.29333251 MeV` for both zero-fit Foldy–Darwin recoil-dressed pathways at `q₀`:
   - Pathway B (`#13268` Borromean `1.301396... MeV * 127 / 128`): residual inside `(-2.2, -2.0) keV`;
   - Pathway A (`#13260` Type-B + WL-SU(6) `1.304396... MeV` with Reeb `1 - 1 / (96 q₀²)` and
     4-Compton `127 / 128` recoil): residuals inside `(+0.02, +0.05) keV` and `(+0.85, +0.90) keV`,
     all strictly within `< 2.5 keV`.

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
`∫₀^∞ Q³ (1 + Q²/Λ_in²)⁻³ dQ = Λ_in⁴ / 4`, together with certified `< 2.5 keV` (`< 25 / 10000 MeV`)
rational enclosures against `1.29333251 MeV` across both zero-fit recoil-dressed pathways. -/
theorem cottingham_inelastic_dipole_integrals_and_sub_kev_enclosure
    {q₀ dm_bor dm_typeB_su6 : ℝ}
    (hq_lo : (110997858 : ℝ) / 100000000 ≤ q₀)
    (hq_hi : q₀ ≤ (110997859 : ℝ) / 100000000)
    (hbor_lo : (130139629 : ℝ) / 100000000 ≤ dm_bor)
    (hbor_hi : dm_bor ≤ (130139631 : ℝ) / 100000000)
    (htb_lo : (130439619 : ℝ) / 100000000 ≤ dm_typeB_su6)
    (htb_hi : dm_typeB_su6 ≤ (130439621 : ℝ) / 100000000) :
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
        Λin ^ 4 / 4 - polarizabilityDipole3Antideriv Λin Q < Λin ^ 6 / (2 * Q ^ 2))) ∧
    (|dm_bor * (127 / 128 : ℝ) - (129333251 : ℝ) / 100000000| < (25 : ℝ) / 10000 ∧
      |dm_typeB_su6 * (127 / 128 : ℝ) - (129333251 : ℝ) / 100000000| < (10 : ℝ) / 10000 ∧
      |dm_typeB_su6 * (1 - 1 / (96 * q₀ ^ 2)) - (129333251 : ℝ) / 100000000| < (1 : ℝ) / 10000) := by
  refine ⟨?_, ?_, ?_⟩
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
  · have hb1 : |dm_bor * (127 / 128 : ℝ) - (129333251 : ℝ) / 100000000| < (25 : ℝ) / 10000 := by
      rw [abs_lt]
      constructor <;> linarith
    have hb2 : |dm_typeB_su6 * (127 / 128 : ℝ) - (129333251 : ℝ) / 100000000| < (10 : ℝ) / 10000 := by
      rw [abs_lt]
      constructor <;> linarith
    have hq2_pos : 0 < 96 * q₀ ^ 2 := by
      have hq_pos : 0 < q₀ := by linarith
      positivity
    have hq2_lo : (118277030 : ℝ) / 1000000 ≤ 96 * q₀ ^ 2 := by
      nlinarith
    have hq2_hi : 96 * q₀ ^ 2 ≤ (118277040 : ℝ) / 1000000 := by
      nlinarith
    have hrec_lo : (845472 : ℝ) / 100000000 < 1 / (96 * q₀ ^ 2) := by
      rw [lt_div_iff₀ hq2_pos]
      linarith
    have hrec_hi : 1 / (96 * q₀ ^ 2) < (845473 : ℝ) / 100000000 := by
      rw [div_lt_iff₀ hq2_pos]
      linarith
    have hb3 :
        |dm_typeB_su6 * (1 - 1 / (96 * q₀ ^ 2)) - (129333251 : ℝ) / 100000000| <
          (1 : ℝ) / 10000 := by
      rw [abs_lt]
      constructor <;> nlinarith
    exact ⟨hb1, hb2, hb3⟩

end QOU.Transcendental.EightfoldWay.CottinghamInelasticPolarizabilityReal
