import Mathlib.Tactic
import QOU.StandardModel.ThetaQcdFramingCp

/-!
# The colour-singlet three-strand framing phase is exactly `1` (beans `tqcp`, `qou-tcpx`)

**Tier: standard.** Everything here is true of the Hecke algebra `H₃(q)` and of
any ribbon category with an object `W` satisfying `Λ³W ≅ 𝟙`. It is not evidence
for the framework; it removes an assumption from the strong-CP route.

## What was open

`ThetaQcdFramingCp.ColorSectorCPEven` asks for a colour-sector framing phase that
is CP-even. The corpus's earlier discharge (`colorSectorCPEvenOfMirrorPair`, in
`QOU/Transcendental/StandardModel/StrongCPWritheCancellationAndStringTension.lean`)
*assumes* the vacuum is a mirror pair `w ⊕ w̄`, so its total writhe is zero by
construction. Bean `tqcp` asks instead for a colour-singlet writhe cancellation.

## What is proved here

1. **Hecke side (framework-native, exact).** With the corpus convention
   `σ² = (q − q⁻¹)σ + 1` (`HeckeTemperleyLieb/Algebra.lean`), the full twist
   `Δ² = (σ₁σ₂)³` acts on the three Specht modules of `H₃(q)` by
   `q⁶` on `(3)`, by the identity on the two-dimensional `(2,1)`, and by `q⁻⁶`
   on `(1³)`, i.e. by `q^{2c(λ)}` with contents `c = 3, 0, −3`. The `(2,1)` case
   is an explicit seminormal `2 × 2` computation (`fullTwist_21`).

2. **Ribbon side (one categorical input).** In a ribbon category the twist obeys
   `θ_{X⊗Y} = c_{Y,X} c_{X,Y} (θ_X ⊗ θ_Y)`, so on `W^{⊗3}` the twist restricted
   to the `λ`-isotypic summand is `ν · Δ²|_λ`, where `ν = κ⁶ t³` collects the
   R-matrix normalisation `κ` (six crossings) and the strand twist `t = θ_W`.
   The twist is natural and `θ_𝟙 = id`, so `Λ³W ≅ 𝟙` gives `θ = 1` on the
   `(1³)` summand. That single equation fixes `ν = q⁶` (`normalisation_eq`), and
   then the framing phase on each three-strand channel is
   `(3) ↦ q¹²`, `(2,1) ↦ q⁶`, `(1³) ↦ 1` (`framing_phases`).

3. **Strong CP.** The singlet phase is the constant `1`, a CP-even pure phase
   for *every* `q`, so `θ = 0` and never `π` (`singlet_theta_zero`,
   `colorSectorCPEvenOfSinglet`). At a real `q > 0, q ≠ 1` the octet `(2,1)` and
   decuplet `(3)` channels are **not** CP-even (`octet_not_cpEven`,
   `decuplet_not_cpEven`): on three strands, CP-evenness of the framing phase
   holds exactly on the colour singlet.

## What stays open (do not read more into this)

* That colour is carried by an object `W` with `Λ³W ≅ 𝟙` on the three-strand
  Hecke state space is bean `qou-ni4b`. The owner ruling of 2026-11-27 adopts
  such a `W` as an axiom datum for *flavour*; using it for colour is not ruled.
  The theorem below takes the singlet equation as a hypothesis and names it.
* Only colour singlets being asymptotic (confinement) is bean `qou-1jqd`.
* The smallness residual `|θ| < 10⁻¹⁰` is not addressed: the result is exact
  zero at the level of the framing phase.
* Multi-baryon singlets `(A, A, A)` are isomorphic to `𝟙`, so their twist is `1`
  by naturality alone. What they add is a constraint: the baryon and two-baryon
  singlet equations together force `κ¹⁸ = q⁻⁶`, `t⁹ = q²⁴`, the `SU(3)`
  normalisation up to roots of unity (§4,
  `singlet_pair_forces_su3_normalisation`). That theorem takes the `n = 6`
  Jucys–Murphy eigenvalue on `(2,2,2)` as the named hypothesis `hJM6`.

## Literature

Twist on `V_λ` equals `q^{⟨λ, λ+2ρ⟩}`: Reshetikhin–Turaev (1990); Turaev,
*Quantum invariants of knots and 3-manifolds*, Ch. XI; Kassel, *Quantum Groups*,
XIV. Full twist central in `H_n(q)`, acting on `S^λ` by `q^{2c(λ)}` via
Jucys–Murphy elements: Dipper–James (1987); Mathas, *Iwahori–Hecke algebras and
Schur algebras of the symmetric group* (1999), Ch. 3. The `−3` content of `(1³)`
and the sign `c_{λ'} = −c_λ` are also in
`QOU/MassTheory/ThreeRowSpringerFintypeAndBraidTwist.lean` (`diagramContentSum`).
-/

namespace QOU.StandardModel.ColourSingletFraming

open Matrix
open QOU.StandardModel.ThetaQCDFraming (BarInvolution IsCPEven IsPurePhase ColorSectorCPEven)

variable {K : Type*} [Field K]

/-! ## 1. The Hecke side: full twist on the Specht modules of `H₃(q)` -/

/-- The two one-dimensional representations send every `σᵢ` to an eigenvalue
    `x ∈ {q, −q⁻¹}` of the corpus Hecke quadratic `x² = (q − q⁻¹)x + 1`. -/
theorem heckeQuadratic_trivial (q : K) (hq : q ≠ 0) : q ^ 2 = (q - q⁻¹) * q + 1 := by
  field_simp; ring

theorem heckeQuadratic_sign (q : K) (hq : q ≠ 0) :
    (-q⁻¹) ^ 2 = (q - q⁻¹) * (-q⁻¹) + 1 := by
  field_simp; ring

/-- Full twist `(σ₁σ₂)³` on the trivial module `(3)`: `q⁶ = q^{2·3}`. -/
theorem fullTwist_3 (q : K) : (q * q) ^ 3 = q ^ 6 := by ring

/-- Full twist on the sign module `(1³)`: `q⁻⁶ = q^{2·(−3)}`. -/
theorem fullTwist_111 (q : K) : ((-q⁻¹) * (-q⁻¹)) ^ 3 = (q ^ 6)⁻¹ := by
  rw [neg_mul_neg, inv_mul_eq_div, ← inv_pow]; ring

/-- Seminormal `σ₁` on the Specht module `(2,1)`. -/
def sig1 (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; 0, -q⁻¹]

/-- Seminormal `σ₂` on the Specht module `(2,1)` (axial distance 2). -/
def sig2 (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![-(q * (q ^ 2 + 1))⁻¹, (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2; 1, q ^ 3 / (q ^ 2 + 1)]

section Specht21
variable (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
include hq hq2

omit hq2 in
theorem sig1_quadratic : sig1 q * sig1 q = (q - q⁻¹) • sig1 q + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem sig2_quadratic : sig2 q * sig2 q = (q - q⁻¹) • sig2 q + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig2, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem sig_braid : sig1 q * sig2 q * sig1 q = sig2 q * sig1 q * sig2 q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig2, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- **Full twist on `(2,1)` is the identity**, `q^{2·0}`: content sum `0`. -/
theorem fullTwist_21 : (sig1 q * sig2 q) ^ 3 = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig2, pow_succ, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

end Specht21

/-! ## 2. The ribbon side: the singlet equation fixes the normalisation

`ν = κ⁶ t³` is the scalar by which the ribbon twist on `W^{⊗3}` differs from the
Hecke full twist. It is not chosen: the next theorem determines it. -/

/-- **The singlet equation fixes the three-strand normalisation.** If the twist
    on the `(1³)` summand is `ν · q⁻⁶` (ribbon factorisation, part 1) and equals
    `1` (because that summand is `Λ³W ≅ 𝟙` and `θ_𝟙 = id`), then `ν = q⁶`. -/
theorem normalisation_eq (q ν : K) (hq : q ≠ 0) (hsinglet : ν * (q ^ 6)⁻¹ = 1) :
    ν = q ^ 6 := by
  have h6 : q ^ 6 ≠ 0 := pow_ne_zero 6 hq
  field_simp at hsinglet; exact hsinglet

/-- **Framing phases of the three three-strand colour channels.** Under the
    singlet equation: decuplet `(3)` gets `q¹²`, octet `(2,1)` gets `q⁶` (as the
    scalar matrix `q⁶ • 1` on the two-dimensional Specht module), singlet gets `1`. -/
theorem framing_phases (q ν : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hsinglet : ν * (q ^ 6)⁻¹ = 1) :
    ν * (q * q) ^ 3 = q ^ 12 ∧
    ν • (sig1 q * sig2 q) ^ 3 = (q ^ 6) • (1 : Matrix (Fin 2) (Fin 2) K) ∧
    ν * ((-q⁻¹) * (-q⁻¹)) ^ 3 = 1 := by
  have hν := normalisation_eq q ν hq hsinglet
  refine ⟨?_, ?_, ?_⟩
  · rw [hν]; ring
  · rw [fullTwist_21 q hq hq2, hν]
  · rw [fullTwist_111, hsinglet]

/-! ## 3. Strong CP: the singlet is CP-even with `θ = 0`; the other channels are not -/

section CP
variable [BarInvolution K]

/-- The singlet framing phase is CP-even and a pure phase, and equals `+1`:
    `θ = 0`, never `π`. It holds at every `q`, not only at a real pin. -/
theorem singlet_theta_zero (q ν : K) (hsinglet : ν * (q ^ 6)⁻¹ = 1) :
    IsCPEven (ν * ((-q⁻¹) * (-q⁻¹)) ^ 3) ∧ IsPurePhase (ν * ((-q⁻¹) * (-q⁻¹)) ^ 3) ∧
    ν * ((-q⁻¹) * (-q⁻¹)) ^ 3 = 1 := by
  have h1 : ν * ((-q⁻¹) * (-q⁻¹)) ^ 3 = 1 := by rw [fullTwist_111, hsinglet]
  refine ⟨?_, ?_, h1⟩
  · unfold IsCPEven; rw [h1, BarInvolution.bar_one]
  · unfold IsPurePhase; rw [h1, BarInvolution.bar_one, inv_one]

/-- **`ColorSectorCPEven` from the colour singlet**, with the framing phase
    defined as the computed singlet twist rather than set to `1` by hand. The
    only input beyond the Hecke algebra is the singlet equation. -/
def colorSectorCPEvenOfSinglet (q ν : K) (hsinglet : ν * (q ^ 6)⁻¹ = 1) :
    ColorSectorCPEven K where
  framingPhase := ν * ((-q⁻¹) * (-q⁻¹)) ^ 3
  framing_nonzero := by rw [(singlet_theta_zero q ν hsinglet).2.2]; exact one_ne_zero
  framing_pure := (singlet_theta_zero q ν hsinglet).2.1
  framing_cp_even := (singlet_theta_zero q ν hsinglet).1

theorem colorSectorCPEvenOfSinglet_phase (q ν : K) (hsinglet : ν * (q ^ 6)⁻¹ = 1) :
    (colorSectorCPEvenOfSinglet q ν hsinglet).framingPhase = 1 :=
  (singlet_theta_zero q ν hsinglet).2.2

/-- A power `qᵏ` with `bar q = q⁻¹` is CP-even only if `q^{2k} = 1`. -/
theorem qpow_cpEven_imp (q : K) (hq : q ≠ 0) (hbarq : BarInvolution.bar q = q⁻¹) (k : ℕ)
    (h : IsCPEven (q ^ k)) : q ^ (2 * k) = 1 :=
  (QOU.StandardModel.ThetaQCDFraming.cpEven_qpow_iff hq hbarq k).1 h

end CP

/-- Over an ordered field, a positive `q ≠ 1` has no nontrivial power equal to `1`. -/
theorem pow_ne_one_of_pos_ne_one {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    {q : F} (hq0 : 0 < q) (hq1 : q ≠ 1) {m : ℕ} (hm : m ≠ 0) : q ^ m ≠ 1 := by
  intro h
  rcases lt_or_gt_of_ne hq1 with hlt | hgt
  · have : q ^ m < 1 := pow_lt_one₀ hq0.le hlt hm
    exact absurd h (ne_of_lt this)
  · have : 1 < q ^ m := one_lt_pow₀ hgt hm
    exact absurd h (ne_of_gt this)

section RealCP
variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F] [BarInvolution F]

/-- **The octet channel is not CP-even** at a real `q > 0, q ≠ 1`: its framing
    phase `q⁶` would need `q¹² = 1`. -/
theorem octet_not_cpEven {q : F} (hq0 : 0 < q) (hq1 : q ≠ 1)
    (hbarq : BarInvolution.bar q = q⁻¹) : ¬ IsCPEven (q ^ 6) := fun h =>
  pow_ne_one_of_pos_ne_one hq0 hq1 (by norm_num : (2 * 6 : ℕ) ≠ 0)
    (qpow_cpEven_imp q hq0.ne' hbarq 6 h)

/-- **The decuplet channel is not CP-even** at a real `q > 0, q ≠ 1`: `q¹²`. -/
theorem decuplet_not_cpEven {q : F} (hq0 : 0 < q) (hq1 : q ≠ 1)
    (hbarq : BarInvolution.bar q = q⁻¹) : ¬ IsCPEven (q ^ 12) := fun h =>
  pow_ne_one_of_pos_ne_one hq0 hq1 (by norm_num : (2 * 12 : ℕ) ≠ 0)
    (qpow_cpEven_imp q hq0.ne' hbarq 12 h)

end RealCP

/-! ## 4. Two singlet equations force the SU(3) normalisation (bean `qou-c3kt`)

On `W^{⊗n}` the ribbon twist on the `λ`-summand is `κ^{n(n−1)} t^n · q^{2c(λ)}`
(R-matrix normalisation `κ`, strand twist `t = θ_W`, Jucys–Murphy eigenvalue
`q^{2c(λ)}` of the full twist on `S^λ`). Any summand isomorphic to `𝟙` has twist
`1` by naturality, whatever `κ` and `t` are. Applied to the baryon `(1³)`
(`n = 3`, `c = −3`) and the two-baryon singlet `(2,2,2)` (`n = 6`, `c = −3`), the
two equations fix `κ¹⁸ = q⁻⁶` and `t⁹ = q²⁴`: the `SU(3)` values
`κ = q^{−1/3}`, `t = q^{8/3}` up to roots of unity, and not the `U(3)` ones.

The `n = 6` Jucys–Murphy eigenvalue `q^{2c(2,2,2)} = q⁻⁶` is the standard
theorem (Dipper–James; Mathas 1999, Ch. 3). It is the hypothesis `hJM6` below,
not proved here, since the `(2,2,2)` Specht module is five-dimensional. -/

/-- **Singlet consistency forces the `SU(3)` normalisation.** From the baryon
    singlet `κ⁶ t³ q⁻⁶ = 1` and the two-baryon singlet `κ³⁰ t⁶ q⁻⁶ = 1`:
    `κ¹⁸ = q⁻⁶` and `t⁹ = q²⁴`. -/
theorem singlet_pair_forces_su3_normalisation (q κ t : K) (hq : q ≠ 0) (hκ : κ ≠ 0)
    (h3 : κ ^ 6 * t ^ 3 * (q ^ 6)⁻¹ = 1)
    (hJM6 : κ ^ 30 * t ^ 6 * (q ^ 6)⁻¹ = 1) :
    κ ^ 18 = (q ^ 6)⁻¹ ∧ t ^ 9 = q ^ 24 := by
  have hq6 : q ^ 6 ≠ 0 := pow_ne_zero 6 hq
  have e3 : κ ^ 6 * t ^ 3 = q ^ 6 := by field_simp at h3; exact h3
  have e6 : κ ^ 30 * t ^ 6 = q ^ 6 := by field_simp at hJM6; exact hJM6
  have hk18 : κ ^ 18 * q ^ 6 = 1 := by
    have h12 : κ ^ 12 * t ^ 6 = q ^ 12 := by
      calc κ ^ 12 * t ^ 6 = (κ ^ 6 * t ^ 3) ^ 2 := by ring
        _ = q ^ 12 := by rw [e3]; ring
    have hk12 : κ ^ 12 ≠ 0 := pow_ne_zero 12 hκ
    have : κ ^ 18 * (κ ^ 12 * t ^ 6) = κ ^ 30 * t ^ 6 := by ring
    rw [h12, e6] at this
    have h' : κ ^ 18 * q ^ 6 * q ^ 6 = 1 * q ^ 6 := by linear_combination this
    exact mul_right_cancel₀ hq6 h'
  refine ⟨eq_inv_of_mul_eq_one_left hk18, ?_⟩
  have : (κ ^ 6 * t ^ 3) ^ 3 * q ^ 6 = t ^ 9 * (κ ^ 18 * q ^ 6) := by ring
  rw [e3, hk18] at this
  linear_combination -this

/-- The `SU(3)` values `κ = s⁻¹`, `t = s⁸` with `q = s³` (that is, `κ = q^{−1/3}`,
    `t = q^{8/3}`) satisfy both singlet equations: the hypotheses above are
    consistent. -/
theorem su3_normalisation_solves (s : K) (hs : s ≠ 0) :
    (s⁻¹) ^ 6 * (s ^ 8) ^ 3 * ((s ^ 3) ^ 6)⁻¹ = 1 ∧
    (s⁻¹) ^ 30 * (s ^ 8) ^ 6 * ((s ^ 3) ^ 6)⁻¹ = 1 := by
  constructor <;> field_simp

end QOU.StandardModel.ColourSingletFraming
