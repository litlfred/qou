import QOU.Transcendental.FluidDynamics.TripleLinking.Parity
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.PontryaginModEq
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginMilnor.IsConjTwistIsPontryagin

/-!
# Pontryagin's invariant is twice Milnor's invariant: `pontryagin_eq_two_milnor`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginMilnor`.

Archimedean step: T2 `pontryagin_eq_two_milnor`

-- Ref: [dgkmsv2009] Theorem A and Remark 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- **DeTurck, Gluck, Komendarczyk, Melvin, Shonkwiler, Vela-Vick, Theorem A, second statement.** For two links with the same linking numbers `p`, `q`, `r`:
Milnor's numbers `μ`, `μ'` exist and are unique in `ℤ/d`, `d = gcd (p, q, r)`, and the numbers `n` with `ν(g_L, g_L') = n` are exactly those congruent to
`2 (μ - μ')` modulo `2 d`.

Cited result: deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#theorem:A
Cited result: deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#remark:1 -/
theorem pontryagin_eq_two_milnor (L L' : Link3) (p q r : ℤ) (hL : L.HasLinking p q r) (hL' : L'.HasLinking p q r) :
    let d := Int.gcd p (Int.gcd q r)
    (∃! m : ZMod d, L.IsMilnor d m) ∧
      ∀ k k' n : ℤ, L.IsMilnor d k → L'.IsMilnor d k' →
        (IsPontryagin L.char L'.char n ↔ n ≡ 2 * (k - k') [ZMOD 2 * d]) := by
  intro d
  obtain ⟨D, hD⟩ := exists_isDegree
  have dp : (d : ℤ) ∣ p := Int.gcd_dvd_left ..
  have dqr : (d : ℤ) ∣ (Int.gcd q r : ℤ) := Int.gcd_dvd_right ..
  have dq : (d : ℤ) ∣ q := dqr.trans (Int.gcd_dvd_left ..)
  have dr : (d : ℤ) ∣ r := dqr.trans (Int.gcd_dvd_right ..)
  obtain ⟨P, Q, ζ, P', Q', ζ', hζ, hζ', i, j, ⟨i', hi⟩, ⟨j', hj⟩, law⟩ :=
    exists_law hD L.knotPair L'.knotPair hL.2.2 hL'.2.2 (L.base : Off L.X L.Y) (L'.base : Off L'.X L'.Y)
  have m := L.isMilnor_iff hL dp dq dr hζ
  have m' := L'.isMilnor_iff hL' dp dq dr hζ'
  have t := law L.baseLoop L'.baseLoop (Link3.sphMap hL).hasDegs (Link3.sphMap hL').hasDegs
  constructor
  · obtain ⟨k, hk⟩ := hζ.even_loop L.baseLoop
    refine ⟨((-k : ℤ) : ZMod d), (m _).2 ⟨-k, by rw [hk]; ring, rfl⟩, fun y hy => ?_⟩
    obtain ⟨l, hl, rfl⟩ := (m _).1 hy
    rw [show l = -k by linarith]
  · intro k k' n hk hk'
    obtain ⟨l, hl, e⟩ := (m _).1 hk
    obtain ⟨l', hl', e'⟩ := (m' _).1 hk'
    obtain ⟨a, ha⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).1 e
    obtain ⟨a', ha'⟩ := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).1 e'
    obtain ⟨p', hp⟩ := dp
    obtain ⟨q', hq⟩ := dq
    have b : -(ζ L.Z - ζ' L'.Z + (q * i + p * j)) ≡ 2 * (k - k') [ZMOD 2 * d] := by
      refine (Int.modEq_iff_dvd.2 ⟨a - a' - (q' * i' + p' * j'), ?_⟩).symm
      rw [hl, hl', hi, hj]
      linear_combination 2 * ha - 2 * ha' - 2 * i' * hq - 2 * j' * hp
    have c : IsPontryagin L.char L'.char _ := IsConjTwist.isPontryagin hD (Link3.sphMap hL') t
    refine (pontryagin_modEq hL' c n).trans ?_
    exact ⟨fun h => h.trans b, fun h => h.trans b.symm⟩

end QOU.TripleLinking
