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
| `ElectroweakVevFixedPointClassP` | the fixed point is **unique** when `H < 3ℏ_q²·T` (derived) |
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

/- Stated on the ring forms `ElectroweakVevFixedPointClassPR` / `ewFixedPoint_iff_cubicPR` of
`QOU.StandardModel.ElectroweakBringSchwingerBridge`; over an ordered field of characteristic zero
they agree with the field forms (`electroweakVevFixedPointClassPR_iff`, `ewHabiroNormPR_eq`,
`hbarQR_eq_hbarQ`, `ewFixedPointConstPR_eq`). -/
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

open QOU.StandardModel in
/-- **The electroweak fixed point is unique** when `ℏ_q² H > 0` and `H < 3ℏ_q²·T_EW`: two positive
fixed points of the Bring–Schwinger equation coincide. So `ElectroweakVevFixedPointClassPR`
names one number, not a choice among roots. (At `q = 1`, `ℏ_q = 0` and the cubic drops to a
quadratic, which can have two positive roots; the condition fails there.) -/
theorem ew_fixed_point_unique (p q α β : K)
    (ha : 0 < (hbarQR q) ^ 2 * ewHabiroNormPR p q)
    (hdisc : ewHabiroNormPR p q ^ 2 <
      3 * ((hbarQR q) ^ 2 * ewHabiroNormPR p q) * ewFixedPointConstPR p q)
    [hα : ElectroweakVevFixedPointClassPR p q α] [hβ : ElectroweakVevFixedPointClassPR p q β] :
    α = β := by
  have hpα := (ewFixedPoint_iff_cubicPR p q α hα.alpha_v_unit).mp hα.fixed_point
  have hpβ := (ewFixedPoint_iff_cubicPR p q β hβ.alpha_v_unit).mp hβ.fixed_point
  unfold ewFixedPointCubicPR at hpα hpβ
  exact cubic_root_unique _ _ _ α β ha hdisc (by linear_combination hpα) (by linear_combination hpβ)

end ElectroweakUnique

/-! ## §5 The axial coupling at the classical point -/

section AxialClassical

open QOU.StandardModel

/-- `Ring.inverse a = b` from `a * b = 1`. -/
private theorem inverse_eq_of_mul_eq_one {R : Type*} [CommRing R] {a b : R} (h : a * b = 1) :
    Ring.inverse a = b := by
  have ha : IsUnit a := isUnit_of_mul_eq_one a b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

/-- **Classical limit `g_A⁽⁰⁾(1) = 5/4`.** The reflection-block depletion `1 − [2]_q⁻²` is `3/4` at
`q = 1`, so the SU(6) value `5/3` is depleted to `5/4`. Stated over every commutative ring in
which `2` and `3` are units (automatic over a field of characteristic zero). -/
theorem gAZero_one {R : Type*} [CommRing R] (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) :
    gAZero (1 : Rˣ) = 5 * Ring.inverse 4 := by
  unfold gAZero qTwoUnit
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have h4 : ∀ x : R, x = 4 → Ring.inverse x = Ring.inverse 2 * Ring.inverse 2 := by
    intro x hx
    apply inverse_eq_of_mul_eq_one
    rw [hx]
    linear_combination (2 * Ring.inverse (2 : R) + 1) * e2
  simp only [Units.val_one, inv_one]
  rw [h4 ((1 + 1) ^ 2) (by norm_num), h4 4 rfl]
  linear_combination (-5 * (2 * Ring.inverse 2 + 1) *
      (3 * Ring.inverse 2 ^ 2 * Ring.inverse 3 - Ring.inverse 2 ^ 2 + Ring.inverse 3)) * e2 +
    (20 * Ring.inverse 2 ^ 4) * e3

/-- At `q = 1` the Cabibbo weights are `|V_ud|² = 1`, `|V_us|² = 0`: no mixing classically.
Stated over every commutative ring in which `2` is a unit. -/
theorem cabibbo_one {R : Type*} [CommRing R] (h2 : IsUnit (2 : R)) :
    vUdSq (1 : Rˣ) = 1 ∧ vUsSq (1 : Rˣ) = 0 := by
  unfold vUdSq vUsSq qTwoUnit hSkeinUnit cabibboCayleyDen
  have h4 : IsUnit ((4 : R)) := by
    have : (4 : R) = 2 * 2 := by norm_num
    rw [this]; exact h2.mul h2
  simp only [Units.val_one, inv_one, sub_self]
  refine ⟨?_, by ring⟩
  have e : (1 + 1 : R) ^ 2 + 4 * 0 ^ 2 = 4 := by norm_num
  have e' : (1 + 1 : R) ^ 2 = 4 := by norm_num
  rw [e, e']
  exact Ring.mul_inverse_cancel _ h4

end AxialClassical

end QOU.Nuclear.BetaDecayConjectureAudit
