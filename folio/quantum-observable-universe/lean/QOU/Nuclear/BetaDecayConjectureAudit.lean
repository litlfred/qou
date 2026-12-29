import QOU.Nuclear.DecayConjectures
import QOU.Nuclear.NineStrandC9LambdaAnchor
import QOU.Nuclear.NineStrandConditionalDischarge
import QOU.StandardModel.WeakDecayKMSPassivityAndCouplings

/-!
# Audit of the β-decay conjecture carriers: which ones carry content

Thread "Test the beta decay conjectures" (2026-12-04). For each β-decay conjecture class we ask
whether its Lean statement has mathematical content, or whether it is satisfied by a choice of
its own free parameters. A class of the second kind is a *definition in disguise*: it cannot be
false, so the paper must not call it a conjecture, and the real hypothesis lives elsewhere.

| class | result here |
|---|---|
| `NineStrandSaddleFactorises` (C9-F) | `↔ ΔF = 2Λ·L(q)` (existential form; now pinned, content = the grading) |
| `NineStrandHopfQuantum` (C9-H) | `↔ Q_β = ΔF`: it says the release is the `Q`-value |
| `DecayFunctionalIsWeightTrace` (C1) | inhabited for the functional it names: a definition |
| `NucleonElementsAreGammaGammaBase` (C2) | inhabited for the elements it names: a choice |
| `TritiumMirrorCoulombClosure` (replaced) | was inhabited for `dE := E(³He) − E(³H)`; the hypothesis is now `StrongChargeSymmetryK3` (`χpp = χnn`) |
| `ElectroweakVevFixedPointClassP` | the fixed point is **unique** when `H < 3h²·T` (derived) |
| `WeakAxialAndCabibboCayleyClass` | classical limit `g_A⁽⁰⁾(1) = 5/4` (derived) |

No measured value enters any statement below.

-- Ref: [leitner2026] docs/audits/2026-12-04-beta-decay-conjecture-tests.md
-/

noncomputable section

namespace QOU.Nuclear.BetaDecayConjectureAudit

open QOU.Nuclear.NineStrandBetaAmplitude

/-! ## §1 The nine-strand classes C9-F and C9-H -/

section NineStrand

variable {R K : Type*} [CommRing R] [CommRing K]

/-- **C9-F is the value of the pinned release.** Before the 2026-12-04 pin, the class
quantified over all saddle weights; every witness gave the same release (`nine_strand_release`)
and the all-`1` witness always existed, so it was equivalent to `ΔF = 2Λ·L(q)`. With the weights
pinned (`NineStrandSaddleFactorises`, owner card 2026-12-04) the equivalence is
`pinned_release`, and the conjectural content is the grading that the pin names. -/
theorem saddleFactorises_iff (L : UnitLog R K) (Λ : K) (q : Rˣ) (ΔF : K) :
    NineStrandSaddleFactorises L Λ q ΔF ↔ ΔF = 2 * Λ * L q := by
  rw [← pinned_release L Λ q]
  exact ⟨fun h => h.factorises, fun h => ⟨h⟩⟩

/-- **C9-H says only `Q_β = ΔF`.** With the kinematic `Q`-value `m_n − m_p − m_e`, the class
`m_n − m_p = m_e + ΔF` is the statement that the core release is the `Q`-value. -/
theorem hopfQuantum_iff (mn mp me ΔF : K) :
    NineStrandHopfQuantum mn mp me ΔF ↔ qValue mn mp me = ΔF := by
  unfold qValue
  constructor
  · rintro ⟨h⟩
    linear_combination h
  · intro h
    exact ⟨by linear_combination h⟩

/-- **C9-F and C9-H together are one equation**, `Q_β = 2Λ·L(q)`. -/
theorem c9F_and_c9H_iff (L : UnitLog R K) (Λ : K) (q : Rˣ) (mn mp me ΔF : K) :
    (NineStrandSaddleFactorises L Λ q ΔF ∧ NineStrandHopfQuantum mn mp me ΔF) ↔
      (ΔF = 2 * Λ * L q ∧ qValue mn mp me = ΔF) := by
  rw [saddleFactorises_iff, hopfQuantum_iff]

end NineStrand

/-! ## §2 The γγ-base classes C1 and C2 -/

section GammaGamma

open QOU.QBeta.DecayConjectures QOU.QBeta.FlavourWeightSplit
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

variable {R : Type*} [CommRing R]

/-- The weight-trace split, as a functional of the two elements. -/
def weightTraceFunctional (q : R) :
    Matrix (Fin 3) (Fin 3) R → Matrix (Fin 3) (Fin 3) R → R :=
  fun Mp Mn => epsN q Mn - epsP q Mp

/-- **The β-decay functional** (`def:decay-functional-weight-trace`), with the down quark on the line
`K = q` (label of 2026-12-05): `K^{⊗3}` is `q` on the neutron weight space `udd` and `q⁻¹` on the
proton weight space `uud`. `epsP` and `epsN` are named after the earlier label: `epsP` is the
component `q · tr / [2]³` and `epsN` the component `q⁻¹ · tr / [2]³`. -/
def decayFunctional (q : R) := fun Mp Mn => epsP q Mn - epsN q Mp

/-- Exchanging the two labels changes the sign and exchanges the two elements. -/
theorem decayFunctional_eq_neg (q : R) : ∀ Mp Mn,
    decayFunctional q Mp Mn = -weightTraceFunctional q Mn Mp := fun _ _ => (neg_sub _ _).symm

/-- On the γγ base `V³` the functional is `−(q² − 1)P(q)/(q⁴(q² + 1)³)`, stated without division over
any commutative ring in which `q` and `q² + 1` are units. The matrices `V3A` act on the `(2,1)` weight
space, two strands on the line `K = q`, which is the neutron `udd` under this label; `V3B` act on the
`(1,2)` weight space, the proton `uud`. -/
theorem decayFunctional_V3 (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    q ^ 4 * (q ^ 2 + 1) ^ 3 * decayFunctional q (borromeanV3B q) (borromeanV3A q) =
      -((q ^ 2 - 1) * polyP q) := by
  have h := Ring.mul_inverse_cancel q hq
  have e : q * qd2 q = q ^ 2 + 1 := by unfold qd2; linear_combination h
  have hD := Ring.mul_inverse_cancel (qd2 q ^ 3)
    ((isUnit_of_mul_isUnit_right (e ▸ hq2 : IsUnit (q * qd2 q))).pow 3)
  unfold decayFunctional epsP epsN polyP
  rw [trace_borromeanV3A q hq, trace_borromeanV3B q hq, ← e]
  generalize Ring.inverse (qd2 q ^ 3) = D at hD ⊢
  generalize qd2 q = d at hD ⊢
  generalize Ring.inverse q = r at h ⊢
  have h6 : q ^ 6 * r ^ 6 = 1 := by rw [← mul_pow, h, one_pow]
  linear_combination (-(q ^ 7 * r ^ 6 * (q - r) *
      (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1))) * hD
    - (q * (q - r) *
      (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1)) * h6
    + (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) * h

/-- **C1 is a definition.** The functional it names satisfies it. The class has content only once
the β-decay functional is defined independently of the weight trace; the corpus has no such
definition (`docs/audits/2026-11-15-one-sided-weak-vertex.md`: vertex placement open). -/
theorem decayFunctionalIsWeightTrace_of_def (q : R) :
    DecayFunctionalIsWeightTrace q (weightTraceFunctional q) :=
  ⟨fun _ _ => rfl⟩

/-- **C2 is a choice.** The class is satisfied by the elements it names. -/
theorem nucleonElementsAreGammaGammaBase_of_def (q : R) :
    NucleonElementsAreGammaGammaBase q (borromeanV3A q) (borromeanV3B q) :=
  ⟨rfl, rfl⟩

end GammaGamma

/-! ## §3 The tritium mirror closure -/

section Tritium

open QOU.Nuclear.NineStrandConditionalDischarge

variable {K : Type*} [CommRing K]

/-- **The tritium endpoint is kinematic.** With nuclear masses `2m_n + m_p − B(³H)` and
`m_n + 2m_p − B(³He)`, `Q_β(³H) = Q_β(n) − (B(³H) − B(³He))` for every value of the bindings.
No Coulomb or charge-symmetry input is used. So any closure of the form
`Q_β(³H) = Q_β(n) − ΔE` *is* the statement `ΔE = B(³H) − B(³He)`; feeding the measured
binding difference in as `ΔE` makes the tritium row a restatement of the neutron row. -/
theorem qValueTritium_eq_kinematic (mn mp me B_H3 B_He3 : K) :
    qValueTritium mn mp me B_H3 B_He3 = qValue mn mp me - (B_H3 - B_He3) := by
  unfold qValueTritium tritiumMass helium3Mass qValue
  ring

/-- **What the closure assumes.** If the bindings split as strong minus Coulomb, the closure
`Q_β(³H) = Q_β(n) − (E_C(³He) − E_C(³H))` holds iff the strong bindings are equal. On the
`K₃` model that is the hypothesis `χpp = χnn` (charge symmetry) of
`fifteen_strand_tritium_qbeta_reduction`. -/
theorem tritium_closure_iff_strong_equal (mn mp me Bs_H3 Bs_He3 E_H3 E_He3 : K) :
    qValueTritium mn mp me (Bs_H3 - E_H3) (Bs_He3 - E_He3) =
        qValue mn mp me - (E_He3 - E_H3) ↔ Bs_H3 = Bs_He3 := by
  rw [qValueTritium_eq_kinematic]
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

end Tritium

/-! ## §4 The electroweak fixed point is unique away from `q = 1` -/

section CubicUnique

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **A cubic `aα³ − Hα² + Tα − 1` with `a > 0` and `H² < 3aT` is strictly increasing,** so it has
at most one root. Proof: `f x − f y = (x − y)·g`, and `12a·g = (3a s − 2H)² + 3a²d² + 4(3aT − H²)`
with `s = x + y`, `d = x − y`. -/
theorem cubic_root_unique (a H T x y : K) (ha : 0 < a) (hdisc : H ^ 2 < 3 * a * T)
    (hx : a * x ^ 3 - H * x ^ 2 + T * x - 1 = 0) (hy : a * y ^ 3 - H * y ^ 2 + T * y - 1 = 0) :
    x = y := by
  have hg : 0 < a * (x ^ 2 + x * y + y ^ 2) - H * (x + y) + T := by
    have h12 : 0 < 12 * a * (a * (x ^ 2 + x * y + y ^ 2) - H * (x + y) + T) := by
      have e : 12 * a * (a * (x ^ 2 + x * y + y ^ 2) - H * (x + y) + T) =
          (3 * a * (x + y) - 2 * H) ^ 2 + 3 * a ^ 2 * (x - y) ^ 2 + 4 * (3 * a * T - H ^ 2) := by
        ring
      rw [e]
      have h1 := sq_nonneg (3 * a * (x + y) - 2 * H)
      have h2 : 0 ≤ 3 * a ^ 2 * (x - y) ^ 2 := by positivity
      linarith
    have h12a : 0 < 12 * a := by linarith
    exact pos_of_mul_pos_right h12 h12a.le
  have hprod : (x - y) * (a * (x ^ 2 + x * y + y ^ 2) - H * (x + y) + T) = 0 := by
    linear_combination hx - hy
  rcases mul_eq_zero.mp hprod with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h hg.ne'

end CubicUnique

section ElectroweakUnique

/- `ElectroweakVevFixedPointClassP` and `ewFixedPoint_iff_cubicP` are stated over an ordered
commutative ring upstream (`QOU.StandardModel.ElectroweakBringSchwingerBridge`), with `1 / α_v`
read as `Ring.inverse α_v`; this section follows them. -/
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

open QOU.StandardModel in
/-- **The electroweak fixed point is unique in the window `[0, 2/T_EW]`.** Write `T = T_EW`,
`H = ewHabiroNormP p q`, `c = h²`. When `12·c·H + 4·H·T < T³`, two nonnegative fixed points with
`α·T ≤ 2` coincide, for either loop sign. With the promoted custodial sign `ewLoopSign = -1`
(owner ruling 2026-12-24 22:35Z; `QOU.StandardModel.ElectroweakVevCustodialClosure`), global
uniqueness (`ew_fixed_point_unique_global` via `cubic_root_unique`) also holds with no window
restriction. Over an ordered commutative ring the fixed points are taken to be units, as `1 / α_v`
asks. -/
theorem ew_fixed_point_unique_in_window (p q α β : K)
    (hT : 0 < ewFixedPointConstP p q) (hH : 0 ≤ ewHabiroNormP p q) (hc : 0 ≤ ewLoopContraction q)
    (hHT : 12 * ewLoopContraction q * ewHabiroNormP p q +
        4 * ewHabiroNormP p q * ewFixedPointConstP p q < ewFixedPointConstP p q ^ 3)
    (hαT : α * ewFixedPointConstP p q ≤ 2) (hβT : β * ewFixedPointConstP p q ≤ 2)
    (hαu : IsUnit α) (hβu : IsUnit β)
    [hα : ElectroweakVevFixedPointClassP p q α] [hβ : ElectroweakVevFixedPointClassP p q β] :
    α = β := by
  have hpα := (ewFixedPoint_iff_cubicP p q α hαu).mp hα.fixed_point
  have hpβ := (ewFixedPoint_iff_cubicP p q β hβu).mp hβ.fixed_point
  unfold ewFixedPointCubicP at hpα hpβ
  have hg := ewShape_factor_pos hT hH hc hHT hα.alpha_v_pos.le hβ.alpha_v_pos.le hαT hβT
  have hprod : (α - β) * (ewLoopSign * (ewHabiroNormP p q * (α + β) -
      ewLoopContraction q * ewHabiroNormP p q * (β ^ 2 + α * β + α ^ 2)) +
        ewFixedPointConstP p q) = 0 := by
    linear_combination hpα - hpβ
  rcases mul_eq_zero.mp hprod with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h hg.ne'

open QOU.StandardModel in
/-- **Global uniqueness of the custodial `σ = -1` electroweak fixed point.**
At `ewLoopSign = -1` (owner ruling 2026-12-24 22:35Z), the characteristic cubic is
`(c·H)·α³ − H·α² + T·α − 1`, which is strictly increasing on all of `K` whenever `0 < c·H` and
`H² < 3·(c·H)·T`, so any two unit fixed points coincide globally (no window bound needed). -/
theorem ew_fixed_point_unique_global (p q α β : K)
    (ha : 0 < ewLoopContraction q * ewHabiroNormP p q)
    (hdisc : ewHabiroNormP p q ^ 2 < 3 * (ewLoopContraction q * ewHabiroNormP p q) * ewFixedPointConstP p q)
    (hαu : IsUnit α) (hβu : IsUnit β)
    [hα : ElectroweakVevFixedPointClassP p q α] [hβ : ElectroweakVevFixedPointClassP p q β] :
    α = β := by
  have hpα := (ewFixedPoint_iff_cubicP p q α hαu).mp hα.fixed_point
  have hpβ := (ewFixedPoint_iff_cubicP p q β hβu).mp hβ.fixed_point
  unfold ewFixedPointCubicP ewLoopSign at hpα hpβ
  exact cubic_root_unique (ewLoopContraction q * ewHabiroNormP p q) (ewHabiroNormP p q)
    (ewFixedPointConstP p q) α β ha hdisc (by linear_combination hpα) (by linear_combination hpβ)

end ElectroweakUnique

/-! ## §5 The axial coupling at the classical point -/

section AxialClassical

open QOU.StandardModel

variable {R : Type*} [CommRing R]

/-- `[2]_q = 2` at `q = 1`. -/
private theorem qTwoUnit_one : qTwoUnit (1 : Rˣ) = 2 := by
  unfold qTwoUnit; norm_num

/-- **Classical limit `g_A⁽⁰⁾(1) = 5/4`.** The reflection-block depletion `1 − [2]_q⁻²` is `3/4` at
`q = 1`, so the SU(6) value `5/3` is depleted to `5/4`. Stated for units `2`, `3` (automatic over
a field of characteristic zero), with `5/4` read as `5 · 4⁻¹`. -/
theorem gAZero_one (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    gAZero (1 : Rˣ) = 5 * Ring.inverse 4 := by
  unfold gAZero
  rw [qTwoUnit_one]
  have h4 : IsUnit (4 : R) := by
    have e : (4 : R) = 2 * 2 := by norm_num
    rw [e]; exact h2.mul h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have e4 := Ring.mul_inverse_cancel _ h4
  have hsq : (2 : R) ^ 2 = 4 := by norm_num
  rw [hsq]
  linear_combination 5 * Ring.inverse (4 : R) * e3 - 5 * Ring.inverse (3 : R) * e4

/-- At `q = 1` the Cabibbo weights are `|V_ud|² = 1`, `|V_us|² = 0`: no mixing classically.
Stated for a unit `2` (automatic over a field of characteristic zero). -/
theorem cabibbo_one (h2 : IsUnit (2 : R)) :
    vUdSq (1 : Rˣ) = 1 ∧ vUsSq (1 : Rˣ) = 0 := by
  have hh : hSkeinUnit (1 : Rˣ) = 0 := by unfold hSkeinUnit; simp
  have h4 : IsUnit (4 : R) := by
    have e : (4 : R) = 2 * 2 := by norm_num
    rw [e]; exact h2.mul h2
  unfold vUdSq vUsSq cabibboCayleyDen
  rw [qTwoUnit_one, hh]
  have hsq : (2 : R) ^ 2 + 4 * 0 ^ 2 = 4 := by norm_num
  have hsq' : (2 : R) ^ 2 = 4 := by norm_num
  rw [hsq, hsq']
  exact ⟨Ring.mul_inverse_cancel _ h4, by simp⟩

end AxialClassical

end QOU.Nuclear.BetaDecayConjectureAudit
