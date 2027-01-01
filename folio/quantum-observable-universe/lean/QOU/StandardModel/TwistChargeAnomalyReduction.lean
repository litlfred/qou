/-
# Check A reduced: twist charges, one neutral neutrino, and hydrogen neutrality

Bean `qou-qvpl` follow-up (front `8f-ew`, sibling S4 of the stability epic, 2026-12-04).
Audit: `docs/audits/2026-12-04-electroweak-gap-map.md` §5.

`HopfFramingAndHirzebruchDefect.CategoricalRibbonHyperchargeDerivationHypothesis` (Check A) asks
for an abelian charge on one generation that is anomaly free **and** has a neutral lepton, derived
rather than quoted. This file shows how much of that is forced by the strand-twist reading of
charge, and isolates what is left.

**Setting (the twist reading of `FramedBraidRibbonTwistHypercharge`).** A state's electric charge is
its total strand twist over three, `Q = T/3`. Leptons have equal twists on their three strands
(colour singlet), so `T_ℓ ∈ {−3, 0, 3}`. Quarks have a twist multiset with a three-element
colour orbit, so `T_q ∈ {−2, −1, 1, 2}`. Doublet members differ by `ΔQ = 1` (`ΔT = 3`), and each
right-handed singlet carries the charge of its doublet partner. So one generation is fixed by two
numbers `(Q_u, Q_ν)`, and the hypercharges are `Y = Q − T₃`.

* `anomalyFree_doublet_iff` (standard tier; Babu–Mohapatra 1989, Foot–Joshi–Lew–Volkas 1990):
  under these premises the four anomaly conditions hold **iff** `Q_ν = 0` and `Q_u = 2/3`. The
  gravitational anomaly is exactly `Q_ν`, and the `SU(2)²U(1)` anomaly is `3Q_u + Q_ν − 2`.
* `anomalyFree_of_neutrino_iff_hydrogen`: once `Q_ν = 0`, anomaly freedom is **equivalent to
  hydrogen neutrality** `Q(uud) + Q(e) = 0`.
* `twist_anomaly_unique` (framework): among the twist values the colour rule allows, exactly one
  pair is anomaly free, `(T_u, T_ν) = (2, 0)`, which is the corpus survivor table
  (`u = {0,1,1}`, `ν = {0,0,0}`).
* `checkA_of_neutrino_and_hydrogen`: the two fields of Check A (`anomalyFree`, `neutral`) follow
  from **two named premises**: the neutrino carries no charge twist, `T_ν = 0`
  (a weight, not the geometric twist of the strand: `def:neutrino-knot` is one strand with one full twist
  and framing `+1`, also drawn as the closure of `σ₁` with writhe `+1` and twist `0`), and hydrogen is neutral. No instance of the class is written (Rule 13a).

So Check A reduces from "four anomaly conditions plus a neutral lepton" to "an untwisted neutrino
plus a neutral nucleon–electron pair", given the twist reading. Neither premise is derived here.
Everything is over `ℚ`; no measured value enters.

-- Ref: [geng-marshak1989] C. Q. Geng, R. E. Marshak, Phys. Rev. D 39 (1989) 693.
-- Ref: [babu-mohapatra1989] K. S. Babu, R. N. Mohapatra, Phys. Rev. Lett. 63 (1989) 938.
-- Ref: [foot-joshi-lew-volkas1990] R. Foot, G. C. Joshi, H. Lew, R. R. Volkas, Mod. Phys. Lett.
--   A 5 (1990) 2721.
-- Ref: [bilson-thompson2005] S. O. Bilson-Thompson, arXiv:hep-ph/0503213.
-/
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Linarith
import QOU.StandardModel.AnomalyFreeHyperchargeUniqueness

namespace QOU.StandardModel.TwistChargeAnomalyReduction

open QOU.StandardModel.AnomalyFreeHypercharge

/-- One generation fixed by the up-quark charge `Q_u` and the neutrino charge `Q_ν`: doublets
`(Q_u, Q_u − 1)` and `(Q_ν, Q_ν − 1)`, right-handed singlets carrying their partners' charges,
written as left-handed conjugates (`yu = −Q(u_R)`, as in `AnomalyFreeHypercharge.Charges`). -/
def doubletCharges (Qu Qnu : ℚ) : Charges ℚ where
  yQ := Qu - 1 / 2
  yu := -Qu
  yd := -(Qu - 1)
  yL := Qnu - 1 / 2
  ye := -(Qnu - 1)

/-- The electric charges come out as intended: `Q(u_L) = Q_u`, `Q(d_L) = Q_u − 1`,
`Q(ν_L) = Q_ν`, `Q(e_L) = Q_ν − 1`. -/
theorem doubletCharges_charge (Qu Qnu : ℚ) (a : Fin 3) :
    charge (doubletCharges Qu Qnu) (.Q a 0) = Qu ∧
    charge (doubletCharges Qu Qnu) (.Q a 1) = Qu - 1 ∧
    charge (doubletCharges Qu Qnu) (.L 0) = Qnu ∧
    charge (doubletCharges Qu Qnu) (.L 1) = Qnu - 1 := by
  simp only [charge, twoT3, hyp, doubletCharges, Ring.inverse_eq_inv']
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- The gravitational anomaly is the neutrino charge. -/
theorem anomGrav_doublet (Qu Qnu : ℚ) : anomGrav (doubletCharges Qu Qnu) = Qnu := by
  simp only [anomGrav, doubletCharges]; ring

/-- The `SU(2)²U(1)` anomaly. -/
theorem anomSU2_doublet (Qu Qnu : ℚ) : anomSU2 (doubletCharges Qu Qnu) = 3 * Qu + Qnu - 2 := by
  simp only [anomSU2, doubletCharges]; ring

/-- The `SU(3)²U(1)` anomaly vanishes identically on doublet charges. -/
theorem anomSU3_doublet (Qu Qnu : ℚ) : anomSU3 (doubletCharges Qu Qnu) = 0 := by
  simp only [anomSU3, doubletCharges]; ring

/-- **Anomaly freedom on doublet charges** (standard tier): the four anomalies vanish iff
`Q_ν = 0` and `Q_u = 2/3`. -/
theorem anomalyFree_doublet_iff (Qu Qnu : ℚ) :
    AnomalyFree (doubletCharges Qu Qnu) ↔ Qnu = 0 ∧ Qu = 2 / 3 := by
  constructor
  · rintro ⟨-, h2, hg, -⟩
    rw [anomGrav_doublet] at hg
    rw [anomSU2_doublet, hg] at h2
    exact ⟨hg, by linarith⟩
  · rintro ⟨hn, hu⟩
    subst hn hu
    refine ⟨anomSU3_doublet _ _, ?_, ?_, ?_⟩
    · rw [anomSU2_doublet]; norm_num
    · rw [anomGrav_doublet]
    · simp only [anomCubic, doubletCharges]; norm_num

/-- With an uncharged neutrino, the lepton doublet has a neutral member. -/
theorem hasNeutralLepton_doublet (Qu : ℚ) : HasNeutralLepton (doubletCharges Qu 0) :=
  ⟨0, (doubletCharges_charge Qu 0 0).2.2.1⟩

/-- Hydrogen neutrality: the nucleon `uud` and the charged lepton have opposite charge. -/
def HydrogenNeutral (Qu Qnu : ℚ) : Prop := (2 * Qu + (Qu - 1)) + (Qnu - 1) = 0

/-- **Given an uncharged neutrino, anomaly freedom is hydrogen neutrality.** -/
theorem anomalyFree_of_neutrino_iff_hydrogen (Qu : ℚ) :
    AnomalyFree (doubletCharges Qu 0) ↔ HydrogenNeutral Qu 0 := by
  rw [anomalyFree_doublet_iff]
  unfold HydrogenNeutral
  constructor
  · rintro ⟨-, h⟩; rw [h]; norm_num
  · intro h; exact ⟨rfl, by linarith⟩

/-- **Check A from two named premises.** If the neutrino is uncharged and hydrogen is neutral,
the doublet charges are anomaly free and have a neutral lepton: the two fields that
`CategoricalRibbonHyperchargeDerivationHypothesis` asks for. -/
theorem checkA_of_neutrino_and_hydrogen (Qu Qnu : ℚ) (hν : Qnu = 0)
    (hH : HydrogenNeutral Qu Qnu) :
    AnomalyFree (doubletCharges Qu Qnu) ∧ HasNeutralLepton (doubletCharges Qu Qnu) := by
  subst hν
  exact ⟨(anomalyFree_of_neutrino_iff_hydrogen Qu).mpr hH, hasNeutralLepton_doublet Qu⟩

/-! ## The twist reading -/

/-- Charges from total twists: `Q = T/3`. -/
def twistCharges (Tu Tnu : ℤ) : Charges ℚ := doubletCharges ((Tu : ℚ) / 3) ((Tnu : ℚ) / 3)

/-- Total twists allowed for a quark: a multiset in `{−1, 0, 1}³` with a three-element colour
orbit has total `±1` or `±2`. -/
def QuarkTwist (T : ℤ) : Prop := T = -2 ∨ T = -1 ∨ T = 1 ∨ T = 2

/-- Total twists allowed for a lepton: three equal twists in `{−1, 0, 1}`. -/
def LeptonTwist (T : ℤ) : Prop := T = -3 ∨ T = 0 ∨ T = 3

/-- **Anomaly freedom in twist form:** `(T_u, T_ν) = (2, 0)` and nothing else. -/
theorem anomalyFree_twist_iff (Tu Tnu : ℤ) :
    AnomalyFree (twistCharges Tu Tnu) ↔ Tnu = 0 ∧ Tu = 2 := by
  unfold twistCharges
  rw [anomalyFree_doublet_iff]
  constructor
  · rintro ⟨hn, hu⟩
    refine ⟨?_, ?_⟩
    · have : (Tnu : ℚ) = 0 := by linarith [hn]
      exact_mod_cast this
    · have : (Tu : ℚ) = 2 := by linarith [hu]
      exact_mod_cast this
  · rintro ⟨rfl, rfl⟩
    norm_num

/-- **Uniqueness among the allowed twists** (framework tier). Among doublets whose two members
both have allowed twists (`T_u`, `T_u − 3` quark twists; `T_ν`, `T_ν − 3` lepton twists), exactly
one is anomaly free: `T_u = 2`, `T_ν = 0`, the survivor table `u = {0,1,1}`, `d = {0,0,−1}`,
`ν = {0,0,0}`, `e = {−1,−1,−1}`. Of the four allowed doublet pairs, three fail. -/
theorem twist_anomaly_unique (Tu Tnu : ℤ) (_hu : QuarkTwist Tu) (_hd : QuarkTwist (Tu - 3))
    (_hn : LeptonTwist Tnu) (_he : LeptonTwist (Tnu - 3)) :
    AnomalyFree (twistCharges Tu Tnu) ↔ (Tu = 2 ∧ Tnu = 0) := by
  rw [anomalyFree_twist_iff]
  exact and_comm

/-- The allowed doublet pairs are exactly `T_u ∈ {1, 2}` and `T_ν ∈ {0, 3}`. -/
theorem allowed_doublet_twists (Tu Tnu : ℤ) :
    (QuarkTwist Tu ∧ QuarkTwist (Tu - 3) ↔ Tu = 1 ∨ Tu = 2) ∧
    (LeptonTwist Tnu ∧ LeptonTwist (Tnu - 3) ↔ Tnu = 0 ∨ Tnu = 3) := by
  unfold QuarkTwist LeptonTwist
  constructor <;> constructor
  · rintro ⟨h1, h2⟩; omega
  · rintro (h | h) <;> subst h <;> decide
  · rintro ⟨h1, h2⟩; omega
  · rintro (h | h) <;> subst h <;> decide

/-- **The other three allowed pairs each break an anomaly.** `(1,0)`: hydrogen charged
(`SU(2)²U(1) ≠ 0`); `(2,3)` and `(1,3)`: charged neutrino (gravitational anomaly `≠ 0`). -/
theorem other_pairs_anomalous :
    ¬ AnomalyFree (twistCharges 1 0) ∧ ¬ AnomalyFree (twistCharges 2 3) ∧
    ¬ AnomalyFree (twistCharges 1 3) := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [anomalyFree_twist_iff] <;> decide

/-- In twist form the two premises are `T_ν = 0` (untwisted neutrino) and hydrogen neutrality
`2T_u + (T_u − 3) + (T_ν − 3) = 0`. -/
theorem checkA_twist (Tu Tnu : ℤ) (hν : Tnu = 0) (hH : 2 * Tu + (Tu - 3) + (Tnu - 3) = 0) :
    AnomalyFree (twistCharges Tu Tnu) ∧ HasNeutralLepton (twistCharges Tu Tnu) := by
  subst hν
  have hTu : Tu = 2 := by omega
  subst hTu
  refine ⟨(anomalyFree_twist_iff 2 0).mpr ⟨rfl, rfl⟩, ?_⟩
  have := hasNeutralLepton_doublet ((2 : ℤ) / 3 : ℚ)
  simpa [twistCharges] using this

/-! ## The Georgi–Glashow route, and the sign of `Y`

The corpus also carries the matter convention `Λ^even(C ⊕ V) = 1 ⊕ 10 ⊕ 5̄`, i.e. the
`5̄ ⊕ Λ²5` pattern (`AnomalyFreeHypercharge.IsSU5Pattern`). On that route anomaly freedom is
automatic (`su5Pattern_anomalyFree`), so Check A needs only the neutral lepton, which
`def:neutrino-knot` asserts (`Q(ν) = 0`). The sign of `Y` is then the choice of **which isospin
member of the lepton doublet is the neutrino**. -/

/-- **Check A on the Georgi–Glashow route:** the `5̄ ⊕ Λ²5` pattern with one neutral lepton
gives both fields of the carrier. -/
theorem checkA_of_su5Pattern (c : Charges ℚ) (hp : IsSU5Pattern c) (hn : HasNeutralLepton c) :
    AnomalyFree c ∧ HasNeutralLepton c :=
  ⟨su5Pattern_anomalyFree c hp, hn⟩

/-- **The sign of `Y` is the isospin of the neutrino.** On the `5̄ ⊕ Λ²5` pattern, the upper
(`T₃ = +½`) lepton is neutral iff `yQ = +1/6`, and the lower (`T₃ = −½`) iff `yQ = −1/6`. -/
theorem hypercharge_sign_is_neutrino_isospin (c : Charges ℚ) (hp : IsSU5Pattern c) :
    (charge c (.L 0) = 0 ↔ c.yQ = 1 / 6) ∧ (charge c (.L 1) = 0 ↔ c.yQ = -1 / 6) := by
  obtain ⟨y2, y3, htr, hL, -, hQ, -, -⟩ := hp
  have hy3 : y3 = -2 / 3 * y2 := by linarith
  simp only [charge, twoT3, hyp, hL, hQ, hy3, Ring.inverse_eq_inv']
  constructor <;> constructor <;> intro h <;> linarith

/-! ## The neutral lepton from a massless photon

On `5 = C ⊕ V` with `Q(α) = T₃ + α·Y₀`, `Y₀ = diag(−2,−2,−2,3,3)`, the isospin doublet of `5`
has charges `½ + 3α` and `−½ + 3α`, and the lepton doublet of `5̄` has their negatives. A Higgs
doublet in `5` breaks `SU(2) × U(1)` to the photon's `U(1)` only if its vacuum component is
neutral, that is, only if the photon stays massless. So "the photon is massless" and "one lepton
is neutral" are the same condition, `α = ±1/6`. -/

/-- Charges of the isospin doublet of `5` under `Q(α)`. -/
def higgsCharges (α : ℚ) : ℚ × ℚ := (1 / 2 + 3 * α, -1 / 2 + 3 * α)

/-- Charges of the lepton doublet of `5̄`. -/
def leptonCharges (α : ℚ) : ℚ × ℚ := (-(1 / 2 + 3 * α), -(-1 / 2 + 3 * α))

/-- **A neutral Higgs vacuum ⟺ a neutral lepton ⟺ `α = ±1/6`.** -/
theorem neutral_higgs_iff_neutral_lepton (α : ℚ) :
    ((higgsCharges α).1 = 0 ∨ (higgsCharges α).2 = 0) ↔
      ((leptonCharges α).1 = 0 ∨ (leptonCharges α).2 = 0) := by
  simp only [higgsCharges, leptonCharges, neg_eq_zero]

theorem neutral_higgs_iff_alpha (α : ℚ) :
    ((higgsCharges α).1 = 0 ∨ (higgsCharges α).2 = 0) ↔ (α = -1 / 6 ∨ α = 1 / 6) := by
  simp only [higgsCharges]
  constructor
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; rw [h]; norm_num
    · right; rw [h]; norm_num

end QOU.StandardModel.TwistChargeAnomalyReduction
