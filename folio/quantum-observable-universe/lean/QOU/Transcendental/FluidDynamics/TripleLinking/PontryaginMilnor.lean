import QOU.Transcendental.FluidDynamics.TripleLinking.Parity
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink.PontryaginModEq

/-!
# Pontryagin's invariant is twice Milnor's invariant

DeTurck, Gluck, Komendarczyk, Melvin, Shonkwiler and Vela-Vick, Theorem A, second statement, in the form of Remark 1 of the source:
`2 (μ(L) - μ(L')) ≡ ν(g_L, g_L')` modulo `2 gcd (p, q, r)` for two three-component links `L`, `L'` in `S³` with the same pairwise linking numbers
`p`, `q`, `r` (`pontryagin_eq_two_milnor`). The first statement is `QOU.TripleLinking.degrees_charMap`.

**Milnor's `μ`** (`IsMilnor`). Let `d = gcd (p, q, r)`. A map `φ` from the homotopy classes of loops in the complement of `X ∪ Y`, based at the point
`Z(0)`, to the truncated Magnus series `1 + aX + bY + zXY` over `ℤ/d`, multiplicative for the composition of loops, such that `a` and `b` are the linking
numbers with `X` and `Y`. Then `φ[Z] = 1 + μ XY`.

**Pontryagin's `ν`** (`IsPontryagin`). The source defines `ν(g, g')` by a difference cocycle with values in `π₃(S²) = ℤ`. Here `SU(2) = S³` acts on `S²`
by rotations: `ν(g, g') = n` if `g` is homotopic to `(s, t, u) ↦ w v w̄`, `v = g'(s, t, u)`, for a map `w : T³ → S³` of degree `-n`. The sign is the one for
which the Hopf integral `∫ α ∧ dα`, `dα = g^*(area)`, of `w ↦ w i w̄` is `-deg w`, where `S³` has the orientation of the basis `1, i, j, k`.

**The proof** is new. The characteristic maps of two links are conjugate by a map of the 3-torus into `S³`. Its degree is `ζ - ζ'` up to twice a multiple of
the linking numbers (`exists_law`), where `ζ` is an integer of the third component as a loop in the complement of the first two, and Milnor's number is
`-ζ / 2` (`Link3.isMilnor_iff`).

-- Ref: [dgkmsv2009] Theorem A and Remark 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- A homotopy of maps into the unit imaginary quaternions is a homotopy of maps into the unit sphere of `ℝ³`. -/
lemma IHtp.homotopic3 {g g' : E3 → E3} (h : IHtp (fun x => qI (g x)) fun x => qI (g' x)) : Homotopic3 g g' := by
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := h
  have e : ∀ q, qI ![(H q).imI, (H q).imJ, (H q).imK] = H q := fun q => by
    have := (uH q).im
    ext <;> simp [qI_apply, quatI]
    exact this.symm
  refine ⟨fun q => ![(H q).imI, (H q).imJ, (H q).imK], ?_, fun x => qI_inj ((e _).trans (H0 x)), fun x => qI_inj ((e _).trans (H1 x)), fun t x i => ?_,
    fun q => ?_⟩
  · refine continuous_pi fun j => ?_
    fin_cases j
    · exact Quaternion.continuous_imI.comp cH
    · exact Quaternion.continuous_imJ.comp cH
    · exact Quaternion.continuous_imK.comp cH
  · have : H (t, x + Pi.single i 1) = H (t, x) := pH t x i
    simp only [this]
  · rw [← norm_qI, e, (uH q).unit]

/-- **From a comparison map to Pontryagin's invariant.** -/
theorem Tw.isPontryagin (hD : IsDegree D) {g g' : E3 → E3} {p : Fin 3 → ℤ} (h : SphMap (fun x => qI (g' x)) p) {n : ℤ}
    (t : Tw D (fun x => qI (g x)) (fun x => qI (g' x)) n) : IsPontryagin g g' (-n) := by
  obtain ⟨w, uw, dw, hw⟩ := t
  obtain ⟨W, cW, uW, hW⟩ := uw.exists_smooth
  let u : E3 → S3 := fun x => ptS (W x) (uW.unit x)
  have cu : ContDiff ℝ 1 fun x => (u x).v := coL.contDiff.comp cW
  refine ⟨u, cu, fun x i => by simp only [u, uW.per x i], ?_, IHtp.homotopic3 ?_⟩
  · rw [deg3_eq cu]
    show sphDeg W = _
    rw [← hD.smooth uW cW, ← hD.htp hW, dw]; push_cast; ring
  · have : (fun x => qI (-rotL (u x) (g' x))) = fun x => W x * qI (g' x) * star (W x) := funext fun x => qI_rotL _ _
    rw [this]
    exact hw.trans (.conj_htp h.smooth.continuous h.per h.isUI hW)

/-- **DeTurck, Gluck, Komendarczyk, Melvin, Shonkwiler, Vela-Vick, Theorem A, second statement.** For two links with the same linking numbers `p`, `q`, `r`:
Milnor's numbers `μ`, `μ'` exist and are unique in `ℤ/d`, `d = gcd (p, q, r)`, and the numbers `n` with `ν(g_L, g_L') = n` are exactly those congruent to
`2 (μ - μ')` modulo `2 d`.

Cited result: deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#theorem:A -/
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
    have c : IsPontryagin L.char L'.char _ := Tw.isPontryagin hD (Link3.sphMap hL') t
    refine (pontryagin_modEq hL' c n).trans ?_
    exact ⟨fun h => h.trans b, fun h => h.trans b.symm⟩

end QOU.TripleLinking
