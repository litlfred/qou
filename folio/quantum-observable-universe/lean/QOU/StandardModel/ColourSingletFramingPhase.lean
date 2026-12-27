import Mathlib.Tactic
import Mathlib.CategoryTheory.Monoidal.Category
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
* The total `θ̄ = θ + arg det M` also needs the quark-mass phase; the framing
  part is exactly zero (§6), so any residual must come from the mass matrices.
* Multi-baryon singlets `(A, A, A)` are isomorphic to `𝟙`, so their twist is `1`
  by naturality alone. What they add is a constraint: the baryon and two-baryon
  singlet equations together force `κ¹⁸ = q⁻⁶`, `t⁹ = q²⁴`, the `SU(3)`
  normalisation up to roots of unity (§4,
  `singlet_pair_forces_su3_normalisation`). The `n = 6` full-twist eigenvalue
  `q⁻⁶` on the five-dimensional `S^{(2,2,2)}` is proved in §5 from a
  Temperley–Lieb certificate (`fullTwist_222`), so `su3_normalisation_of_singlets`
  has no Jucys–Murphy hypothesis left.
* §6 (`twist_eq_id_of_iso_unit`): any object isomorphic to `𝟙` has twist `id`,
  by naturality alone. So the framing phase is exactly `1` on every colour
  singlet, at every baryon number and every `q`; the framing leaves no residual
  `θ` at any order.

## Literature

Twist on `V_λ` equals `q^{⟨λ, λ+2ρ⟩}`: Reshetikhin–Turaev (1990); Turaev,
*Quantum invariants of knots and 3-manifolds*, Ch. XI; Kassel, *Quantum Groups*,
XIV. Full twist central in `H_n(q)`, acting on `S^λ` by `q^{2c(λ)}` via
Jucys–Murphy elements: Dipper–James (1987); Mathas, *Iwahori–Hecke algebras and
Schur algebras of the symmetric group* (1999), Ch. 3. The `−3` content of `(1³)`
and the sign `c_{λ'} = −c_λ` are also in
`QOU/MassTheory/ThreeRowSpringerFintypeAndBraidTwist.lean` (`diagramContentSum`).
-/

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace QOU.StandardModel.ColourSingletFraming

open Finset

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back.  -/

section Kernel

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R]
variable {m n p m' n' : Type*} [Fintype n] [Fintype p] [Fintype n']

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

variable [DecidableEq n] [DecidableEq p] [DecidableEq n']

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

theorem single_eq_smul (k : n) (c : R) :
    (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext i; simp [Pi.single_apply]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, apply_eq_sum]; simp only [h]

theorem ent_comp (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) (i : m) (j : p) :
    ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

theorem ent_neg (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (-X) i j = -ent X i j := rfl

theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

end Kernel

open QOU.StandardModel.ThetaQCDFraming (BarInvolution IsCPEven IsPurePhase ColorSectorCPEven)

variable {K : Type*} [Field K]

/-! ## 1. The Hecke side: full twist on the Specht modules of `H₃(q)` -/

/-- The two one-dimensional representations send every `σᵢ` to an eigenvalue
    `x ∈ {q, −q⁻¹}` of the corpus Hecke quadratic `x² = (q − q⁻¹)x + 1`. -/
theorem heckeQuadratic_trivial (q : K) (hq : q ≠ 0) : q ^ 2 = (q - q⁻¹) * q + 1 := by
  linear_combination mul_inv_cancel₀ hq

theorem heckeQuadratic_sign (q : K) (hq : q ≠ 0) :
    (-q⁻¹) ^ 2 = (q - q⁻¹) * (-q⁻¹) + 1 := by
  linear_combination mul_inv_cancel₀ hq

/-- Full twist `(σ₁σ₂)³` on the trivial module `(3)`: `q⁶ = q^{2·3}`. -/
theorem fullTwist_3 (q : K) : (q * q) ^ 3 = q ^ 6 := by ring

/-- Full twist on the sign module `(1³)`: `q⁻⁶ = q^{2·(−3)}`. -/
theorem fullTwist_111 (q : K) : ((-q⁻¹) * (-q⁻¹)) ^ 3 = (q ^ 6)⁻¹ := by
  rw [neg_mul_neg, inv_mul_eq_div, ← inv_pow]; ring

/-- Seminormal `σ₁` on the Specht module `(2,1)`. -/
def sig1 (q : K) : Module.End K (Fin 2 → K) := kop ![![q, 0], ![0, -q⁻¹]]

/-- Seminormal `σ₂` on the Specht module `(2,1)` (axial distance 2). -/
def sig2 (q : K) : Module.End K (Fin 2 → K) :=
  kop ![![-(q * (q ^ 2 + 1))⁻¹, (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2], ![1, q ^ 3 / (q ^ 2 + 1)]]

section Specht21
variable (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
include hq hq2

omit hq2 in
theorem sig1_quadratic : sig1 q * sig1 q = (q - q⁻¹) • sig1 q + 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig1, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_two] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq))

theorem sig2_quadratic : sig2 q * sig2 q = (q - q⁻¹) • sig2 q + 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig2, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_two] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q^5*q⁻¹*(q ^ 2 + 1)⁻¹^2 + q^4*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 - q^4*(q ^ 2 + 1)⁻¹^2 - q^3*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 - q^3*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^2*q⁻¹^2*(q ^ 2 + 1)⁻¹ - q^2*(q ^ 2 + 1)⁻¹^2 - q*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 + q*q⁻¹^3*(q ^ 2 + 1)⁻¹ - q*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q*q⁻¹*(q ^ 2 + 1)⁻¹ + q*q⁻¹ - q⁻¹^2*(q ^ 2 + 1)⁻¹^2 + q⁻¹^2*(q ^ 2 + 1)⁻¹ - (q ^ 2 + 1)⁻¹^2 + 1) * (mul_inv_cancel₀ hq) + (q^2*q⁻¹^2*(q^2*(q ^ 2 + 1)⁻¹ - q*q⁻¹*(q ^ 2 + 1)⁻¹ + q⁻¹^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹ + 1)) * (mul_inv_cancel₀ hq2)) | (linear_combination (norm := ring1) (-(q ^ 2 + 1)⁻¹^2*(q^2 - q + 1)*(q^2 + q + 1)*(q^3*(q ^ 2 + 1)⁻¹ - q^2*q⁻¹*(q ^ 2 + 1)⁻¹ - q - q⁻¹*(q ^ 2 + 1)⁻¹ + q⁻¹)) * (mul_inv_cancel₀ hq) + (q*q⁻¹*(q ^ 2 + 1)⁻¹^2*(q - q⁻¹)*(q^2 - q + 1)*(q^2 + q + 1)) * (mul_inv_cancel₀ hq2)) | (linear_combination (norm := ring1) (-q^3*(q ^ 2 + 1)⁻¹ + q^2*q⁻¹*(q ^ 2 + 1)⁻¹ + q + q⁻¹*(q ^ 2 + 1)⁻¹ - q⁻¹) * (mul_inv_cancel₀ hq) + (q*q⁻¹*(q - q⁻¹)) * (mul_inv_cancel₀ hq2)) | (linear_combination (norm := ring1) (-q^6*(q ^ 2 + 1)⁻¹^2 + q^5*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^4*(q ^ 2 + 1)⁻¹^2 + q^4*(q ^ 2 + 1)⁻¹ + q^3*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^3*q⁻¹*(q ^ 2 + 1)⁻¹ - q^2*(q ^ 2 + 1)⁻¹^2 - (q ^ 2 + 1)⁻¹^2 + 1) * (mul_inv_cancel₀ hq) + (q*q⁻¹*(q^4*(q ^ 2 + 1)⁻¹ - q^3*q⁻¹*(q ^ 2 + 1)⁻¹ + q^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹ + 1)) * (mul_inv_cancel₀ hq2))

theorem sig_braid : sig1 q * sig2 q * sig1 q = sig2 q * sig1 q * sig2 q := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig2, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_two] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q⁻¹*(q ^ 2 + 1)⁻¹*(q^5*q⁻¹*(q ^ 2 + 1)⁻¹ + q^4*(q ^ 2 + 1)⁻¹ + q^3*q⁻¹*(q ^ 2 + 1)⁻¹ - q^3*q⁻¹ + q^2*(q ^ 2 + 1)⁻¹ - q^2 + (q ^ 2 + 1)⁻¹)) * (mul_inv_cancel₀ hq) + (q^4*q⁻¹^3*(q ^ 2 + 1)⁻¹) * (mul_inv_cancel₀ hq2)) | (linear_combination (norm := ring1) (-q*q⁻¹*(q ^ 2 + 1)⁻¹^2*(q^2 - q + 1)*(q^2 + q + 1)*(q^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹ - 1)) * (mul_inv_cancel₀ hq) + (q^2*q⁻¹^2*(q ^ 2 + 1)⁻¹^2*(q^2 - q + 1)*(q^2 + q + 1)) * (mul_inv_cancel₀ hq2)) | (linear_combination (norm := ring1) (-q*q⁻¹*(q^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹ - 1)) * (mul_inv_cancel₀ hq) + (q^2*q⁻¹^2) * (mul_inv_cancel₀ hq2)) | (linear_combination (norm := ring1) (q*(q ^ 2 + 1)⁻¹*(q^5*q⁻¹^3*(q ^ 2 + 1)⁻¹ + q^4*q⁻¹^2*(q ^ 2 + 1)⁻¹ + q^4*(q ^ 2 + 1)⁻¹ + q^3*q⁻¹^3*(q ^ 2 + 1)⁻¹ - q^3*q⁻¹^3 + q^3*q⁻¹*(q ^ 2 + 1)⁻¹ + q^2*q⁻¹^2*(q ^ 2 + 1)⁻¹ - q^2*q⁻¹^2 + q^2*(q ^ 2 + 1)⁻¹ + q*q⁻¹*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹)) * (mul_inv_cancel₀ hq) + (-q^5*q⁻¹^4*(q ^ 2 + 1)⁻¹) * (mul_inv_cancel₀ hq2))

/-- **Full twist on `(2,1)` is the identity**, `q^{2·0}`: content sum `0`. -/
theorem fullTwist_21 : (sig1 q * sig2 q) ^ 3 = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig2, pow_succ, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_two] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q^8*q⁻¹^2*(q ^ 2 + 1)⁻¹^3 - 3*q^6*q⁻¹^2*(q ^ 2 + 1)⁻¹^3 - 3*q^4*q⁻¹^2*(q ^ 2 + 1)⁻¹^3 - 2*q^2*q⁻¹^2*(q ^ 2 + 1)⁻¹^3 + q^2*q⁻¹^2 + q*q⁻¹ + 1) * (mul_inv_cancel₀ hq) + (q^3*q⁻¹^3*(q^4*(q ^ 2 + 1)⁻¹^2 + 2*q^2*(q ^ 2 + 1)⁻¹^2 + q^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹^2 + (q ^ 2 + 1)⁻¹ + 1)) * (mul_inv_cancel₀ hq2)) | (linear_combination (norm := ring1) (q^2*q⁻¹*(q ^ 2 + 1)⁻¹^4*(q^2 - q + 1)^2*(q^2 + q + 1)^2) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-q*q⁻¹^2*(q ^ 2 + 1)⁻¹^2*(q^2 - q + 1)*(q^2 + q + 1)) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-2*q^8*q⁻¹^2*(q ^ 2 + 1)⁻¹^3 - 3*q^6*q⁻¹^2*(q ^ 2 + 1)⁻¹^3 - 3*q^4*q⁻¹^2*(q ^ 2 + 1)⁻¹^3 - q^2*q⁻¹^2*(q ^ 2 + 1)⁻¹^3 + q^2*q⁻¹^2 + q*q⁻¹ + 1) * (mul_inv_cancel₀ hq) + (q^3*q⁻¹^3*(q^4*(q ^ 2 + 1)⁻¹^2 + 2*q^2*(q ^ 2 + 1)⁻¹^2 + q^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹^2 + (q ^ 2 + 1)⁻¹ + 1)) * (mul_inv_cancel₀ hq2))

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
  rw [← inv_mul_cancel_right₀ h6 ν, hsinglet, one_mul]

/-- **Framing phases of the three three-strand colour channels.** Under the
    singlet equation: decuplet `(3)` gets `q¹²`, octet `(2,1)` gets `q⁶` (as the
    scalar matrix `q⁶ • 1` on the two-dimensional Specht module), singlet gets `1`. -/
theorem framing_phases (q ν : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hsinglet : ν * (q ^ 6)⁻¹ = 1) :
    ν * (q * q) ^ 3 = q ^ 12 ∧
    ν • (sig1 q * sig2 q) ^ 3 = (q ^ 6) • (1 : Module.End K (Fin 2 → K)) ∧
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
  · unfold IsPurePhase; rw [h1, BarInvolution.bar_one, one_mul]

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
  have e3 : κ ^ 6 * t ^ 3 = q ^ 6 := by
    rw [← inv_mul_cancel_right₀ hq6 (κ ^ 6 * t ^ 3), h3, one_mul]
  have e6 : κ ^ 30 * t ^ 6 = q ^ 6 := by
    rw [← inv_mul_cancel_right₀ hq6 (κ ^ 30 * t ^ 6), hJM6, one_mul]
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
  have e : ∀ k : ℕ, s ^ k * s⁻¹ ^ k = 1 := fun k => by rw [← mul_pow, mul_inv_cancel₀ hs, one_pow]
  have e18 : s ^ 18 * (s ^ 18)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero _ hs)
  constructor
  · linear_combination (s ^ 18 * (s ^ 18)⁻¹) * e 6 + e18
  · linear_combination (s ^ 18 * (s ^ 18)⁻¹) * e 30 + e18

/-! ## 5. Discharging `hJM6`: the full twist on `S^{(2,2,2)}` is `q⁻⁶`

The two-row Specht module `S^{(3,3)}` of `H₆(q)` is the Temperley–Lieb module on
the five non-crossing perfect matchings of six points (Catalan number `C₃ = 5`),
with `e_i` acting by joining points `i, i+1` (a closed loop costs
`δ = q + q⁻¹`) and the corpus convention `σ_i = q − e_i`. Its conjugate
`S^{(2,2,2)}` is the same space with `σ'_i = e_i − q⁻¹ = −σ_i⁻¹`, which swaps the
eigenvalues `q ↔ −q⁻¹` (the automorphism that sends `S^λ` to `S^{λ'}`).

Basis order (pairs of points `0 … 5`):
`{01,23,45}`, `{01,25,34}`, `{03,12,45}`, `{05,12,34}`, `{05,14,23}`.

The computation is short because `σ'_1 σ'_2 σ'_3 σ'_4 σ'_5 = q⁻¹ · P` with `P` a
permutation matrix (rotation of the hexagon on matchings) and `P⁶ = 1`. -/

/-- Temperley–Lieb generator `e_1` on the five matchings. -/
def tlE0 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![q + q⁻¹, 0, 1, 0, 1], ![0, q + q⁻¹, 0, 1, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]

/-- Temperley–Lieb generator `e_2` on the five matchings. -/
def tlE1 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![1, 0, q + q⁻¹, 0, 0], ![0, 1, 0, q + q⁻¹, 1], ![0, 0, 0, 0, 0]]

/-- Temperley–Lieb generator `e_3` on the five matchings. -/
def tlE2 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![q + q⁻¹, 1, 1, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 1, q + q⁻¹]]

/-- Temperley–Lieb generator `e_4` on the five matchings. -/
def tlE3 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, 0, 0, 0], ![1, q + q⁻¹, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 1, q + q⁻¹, 1], ![0, 0, 0, 0, 0]]

/-- Temperley–Lieb generator `e_5` on the five matchings. -/
def tlE4 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![q + q⁻¹, 1, 0, 0, 1], ![0, 0, 0, 0, 0], ![0, 0, q + q⁻¹, 1, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]

/-- `σ'_1 = e_1 − q⁻¹` on `S^{(2,2,2)}`. -/
def sc0 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![q, 0, 1, 0, 1], ![0, q, 0, 1, 0], ![0, 0, -q⁻¹, 0, 0], ![0, 0, 0, -q⁻¹, 0], ![0, 0, 0, 0, -q⁻¹]]

/-- `σ'_2 = e_2 − q⁻¹` on `S^{(2,2,2)}`. -/
def sc1 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![-q⁻¹, 0, 0, 0, 0], ![0, -q⁻¹, 0, 0, 0], ![1, 0, q, 0, 0], ![0, 1, 0, q, 1], ![0, 0, 0, 0, -q⁻¹]]

/-- `σ'_3 = e_3 − q⁻¹` on `S^{(2,2,2)}`. -/
def sc2 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![q, 1, 1, 0, 0], ![0, -q⁻¹, 0, 0, 0], ![0, 0, -q⁻¹, 0, 0], ![0, 0, 0, -q⁻¹, 0], ![0, 0, 0, 1, q]]

/-- `σ'_4 = e_4 − q⁻¹` on `S^{(2,2,2)}`. -/
def sc3 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![-q⁻¹, 0, 0, 0, 0], ![1, q, 0, 0, 0], ![0, 0, -q⁻¹, 0, 0], ![0, 0, 1, q, 1], ![0, 0, 0, 0, -q⁻¹]]

/-- `σ'_5 = e_5 − q⁻¹` on `S^{(2,2,2)}`. -/
def sc4 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![q, 1, 0, 0, 1], ![0, -q⁻¹, 0, 0, 0], ![0, 0, q, 1, 0], ![0, 0, 0, -q⁻¹, 0], ![0, 0, 0, 0, -q⁻¹]]

/-- Prefix product `σ'_1 ⋯ σ'_2` (intermediate certificate). -/
def scPre1 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, q, 0, -q⁻¹], ![0, 0, 0, q, 1], ![-q⁻¹, 0, -1, 0, 0], ![0, -q⁻¹, 0, -1, -q⁻¹], ![0, 0, 0, 0, q⁻¹ ^ 2]]

/-- Prefix product `σ'_1 ⋯ σ'_3` (intermediate certificate). -/
def scPre2 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, -1, -q⁻¹, -1], ![0, 0, 0, 0, q], ![-1, -q⁻¹, 0, 0, 0], ![0, q⁻¹ ^ 2, 0, 0, -1], ![0, 0, 0, q⁻¹ ^ 2, q⁻¹]]

/-- Prefix product `σ'_1 ⋯ σ'_4` (intermediate certificate). -/
def scPre3 (q : K) : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, 0, -1, 0], ![0, 0, 0, 0, -1], ![0, -1, 0, 0, 0], ![q⁻¹ ^ 2, q⁻¹, 0, 0, q⁻¹], ![0, 0, q⁻¹ ^ 2, q⁻¹, 0]]

/-- The rotation permutation matrix. -/
def rotP : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, 0, 1, 0], ![0, 0, 0, 0, 1], ![0, 1, 0, 0, 0], ![1, 0, 0, 0, 0], ![0, 0, 1, 0, 0]]

section Specht222
variable (q : K) (hq : q ≠ 0)
include hq

omit hq in
theorem sc0_eq : sc0 q = tlE0 q - q⁻¹ • 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;> simp [sc0, tlE0, ent_one, ent_kop, ent_smul, ent_sub, ent_add]

omit hq in
theorem sc1_eq : sc1 q = tlE1 q - q⁻¹ • 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;> simp [sc1, tlE1, ent_one, ent_kop, ent_smul, ent_sub, ent_add]

omit hq in
theorem sc2_eq : sc2 q = tlE2 q - q⁻¹ • 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;> simp [sc2, tlE2, ent_one, ent_kop, ent_smul, ent_sub, ent_add]

omit hq in
theorem sc3_eq : sc3 q = tlE3 q - q⁻¹ • 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;> simp [sc3, tlE3, ent_one, ent_kop, ent_smul, ent_sub, ent_add]

omit hq in
theorem sc4_eq : sc4 q = tlE4 q - q⁻¹ • 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;> simp [sc4, tlE4, ent_one, ent_kop, ent_smul, ent_sub, ent_add]

set_option maxHeartbeats 1000000 in
/-- Hecke quadratic for `σ'_1`. -/
theorem sc0_quadratic : sc0 q * sc0 q = (q - q⁻¹) • sc0 q + 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
/-- Hecke quadratic for `σ'_2`. -/
theorem sc1_quadratic : sc1 q * sc1 q = (q - q⁻¹) • sc1 q + 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc1, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
/-- Hecke quadratic for `σ'_3`. -/
theorem sc2_quadratic : sc2 q * sc2 q = (q - q⁻¹) • sc2 q + 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc2, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
/-- Hecke quadratic for `σ'_4`. -/
theorem sc3_quadratic : sc3 q * sc3 q = (q - q⁻¹) • sc3 q + 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc3, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
/-- Hecke quadratic for `σ'_5`. -/
theorem sc4_quadratic : sc4 q * sc4 q = (q - q⁻¹) • sc4 q + 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc4, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
/-- Braid relation for `σ'_1, σ'_2`. -/
theorem sc_braid0 : sc0 q * sc1 q * sc0 q = sc1 q * sc0 q * sc1 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, sc1, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q - q⁻¹) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q + q⁻¹) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
/-- Braid relation for `σ'_2, σ'_3`. -/
theorem sc_braid1 : sc1 q * sc2 q * sc1 q = sc2 q * sc1 q * sc2 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc1, sc2, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q + q⁻¹) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-q - q⁻¹) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
/-- Braid relation for `σ'_3, σ'_4`. -/
theorem sc_braid2 : sc2 q * sc3 q * sc2 q = sc3 q * sc2 q * sc3 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc2, sc3, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q - q⁻¹) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q + q⁻¹) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
/-- Braid relation for `σ'_4, σ'_5`. -/
theorem sc_braid3 : sc3 q * sc4 q * sc3 q = sc4 q * sc3 q * sc4 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc3, sc4, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q + q⁻¹) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-q - q⁻¹) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem sc_comm02 : sc0 q * sc2 q = sc2 q * sc0 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, sc2, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1

set_option maxHeartbeats 1000000 in
theorem sc_comm03 : sc0 q * sc3 q = sc3 q * sc0 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, sc3, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1

set_option maxHeartbeats 1000000 in
theorem sc_comm04 : sc0 q * sc4 q = sc4 q * sc0 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, sc4, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1

set_option maxHeartbeats 1000000 in
theorem sc_comm13 : sc1 q * sc3 q = sc3 q * sc1 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc1, sc3, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1

set_option maxHeartbeats 1000000 in
theorem sc_comm14 : sc1 q * sc4 q = sc4 q * sc1 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc1, sc4, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1

set_option maxHeartbeats 1000000 in
theorem sc_comm24 : sc2 q * sc4 q = sc4 q * sc2 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc2, sc4, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1

set_option maxHeartbeats 1000000 in
theorem scPre1_eq : sc0 q * sc1 q = scPre1 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, sc1, scPre1, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (-1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem scPre2_eq : scPre1 q * sc2 q = scPre2 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [scPre1, sc2, scPre2, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q⁻¹) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem scPre3_eq : scPre2 q * sc3 q = scPre3 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [scPre2, sc3, scPre3, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q⁻¹) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem scPre4_eq : scPre3 q * sc4 q = q⁻¹ • (rotP : Module.End K (Fin 5 → K)) := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [scPre3, sc4, rotP, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q⁻¹) * (mul_inv_cancel₀ hq))

/-- `σ'_1 ⋯ σ'_5 = q⁻¹ · P`. -/
theorem sc_product :
    sc0 q * sc1 q * sc2 q * sc3 q * sc4 q = q⁻¹ • (rotP : Module.End K (Fin 5 → K)) := by
  rw [scPre1_eq q hq, scPre2_eq q hq, scPre3_eq q hq, scPre4_eq q hq]

omit hq in
theorem rotP_pow_six : (rotP : Module.End K (Fin 5 → K)) ^ 6 = 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [rotP, pow_succ, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five]

/-- **`hJM6` discharged:** the full twist `(σ'_1 ⋯ σ'_5)⁶` acts on `S^{(2,2,2)}`
    by `q⁻⁶ = q^{2c(2,2,2)}`. -/
theorem fullTwist_222 :
    (sc0 q * sc1 q * sc2 q * sc3 q * sc4 q) ^ 6 =
      (q ^ 6)⁻¹ • (1 : Module.End K (Fin 5 → K)) := by
  rw [sc_product q hq, smul_pow, rotP_pow_six, inv_pow]

end Specht222

/-- **The `SU(3)` normalisation from the baryon and two-baryon singlets**, with
    both full-twist eigenvalues proved in this file (`fullTwist_111`,
    `fullTwist_222`). The singlet equations say: normalisation times full twist
    is the identity on the singlet summand. -/
theorem su3_normalisation_of_singlets (q κ t : K) (hq : q ≠ 0) (hκ : κ ≠ 0)
    (h3 : κ ^ 6 * t ^ 3 * ((-q⁻¹) * (-q⁻¹)) ^ 3 = 1)
    (h6 : (κ ^ 30 * t ^ 6) • (sc0 q * sc1 q * sc2 q * sc3 q * sc4 q) ^ 6 =
      (1 : Module.End K (Fin 5 → K))) :
    κ ^ 18 = (q ^ 6)⁻¹ ∧ t ^ 9 = q ^ 24 := by
  rw [fullTwist_111] at h3
  rw [fullTwist_222 q hq, smul_smul] at h6
  have h6' : κ ^ 30 * t ^ 6 * (q ^ 6)⁻¹ = 1 := by
    have := congrArg (fun T => ent T 0 0) h6
    simpa [ent_smul, ent_one] using this
  exact singlet_pair_forces_su3_normalisation q κ t hq hκ h3 h6'

/-! ## 6. Every colour-singlet summand has twist exactly `1` (all baryon numbers)

The singlet equations above were imposed on `(1³)` and `(2,2,2)`. In fact they
hold for every summand isomorphic to the unit, by naturality of the twist alone:
no ribbon identity and no `κ`, `t` are needed. So the colour-sector framing phase
is exactly `1` on the whole singlet sector, at every `q` and every baryon number:
there is no residual `θ` from the framing at any order. -/

open CategoryTheory MonoidalCategory in
/-- **Twist is trivial on anything isomorphic to `𝟙`.** For a natural
    automorphism `θ` of the identity functor of a monoidal category with
    `θ_𝟙 = id`, every object `X ≅ 𝟙` has `θ_X = id`. -/
theorem twist_eq_id_of_iso_unit {C : Type*} [Category C] [MonoidalCategory C]
    (θ : 𝟭 C ≅ 𝟭 C) (hθ : θ.hom.app (𝟙_ C) = 𝟙 _) {X : C} (i : X ≅ 𝟙_ C) :
    θ.hom.app X = 𝟙 X := by
  have hnat : θ.hom.app X ≫ i.hom = i.hom := by
    have := θ.hom.naturality i.hom
    simp only [Functor.id_map, Functor.id_obj] at this
    rw [← this, hθ]; exact Category.comp_id _
  calc θ.hom.app X = θ.hom.app X ≫ i.hom ≫ i.inv := by rw [i.hom_inv_id]; exact (Category.comp_id _).symm
    _ = i.hom ≫ i.inv := by rw [← Category.assoc, hnat]
    _ = 𝟙 X := i.hom_inv_id

/-! ## 7. `Λ³W` is a boson exactly in the `SU(3)` normalisation

`Λ³W` is invertible at level 3 (quantum dimension `1`); in the `gl₃`-type
normalisation it is the determinant, not `𝟙`. Making it `≅ 𝟙` is a
condensation (de-equivariantisation), which needs `Λ³W` to be a **boson**:
twist `1` and self-braiding `1`. The twist is the singlet equation of §2. The
self-braiding is the block braid of three strands over three,
`β = σ'₃σ'₂σ'₁ σ'₄σ'₃σ'₂ σ'₅σ'₄σ'₃` (nine crossings), on the `Λ³W ⊗ Λ³W` line
of `S^{(2,2,2)}`, times `κ⁹`. That line is spanned by `detSqVec`, the common
`−q⁻¹`-eigenvector of `σ'₁, σ'₂, σ'₄, σ'₅`, and `β` acts on it by `q³`
(`blockBraid_detSq`). So `c_{Λ³W,Λ³W} = κ⁹ q³`.

Consequence (`boson_iff`): `Λ³W` is a boson iff `κ⁹ = q⁻³` and `κ⁶t³ = q⁶`,
which implies the `SU(3)` normalisation of §4 and fixes the sign that
`κ¹⁸ = q⁻⁶` leaves open (`κ⁹ = −q⁻³` would make `Λ³W` a fermion, which cannot be
condensed). So the named hypothesis `Λ³W ≅ 𝟙` reduces to: the level-3 strand,
plus condensing its bosonic determinant. -/

/-- The `Λ³W ⊗ Λ³W` line in `S^{(2,2,2)}` (scaled by `q⁴ + q² + 1`). -/
def detSqVec (q : K) : Fin 5 → K := ![-q^3 - q, q^2, q^2, -q^3 - q, q^4 + q^2 + 1]
def detSqStep1 (q : K) : Fin 5 → K := ![-q^4 + q^2, -q, -q, q^2 + 1, q^5]
def detSqStep2 (q : K) : Fin 5 → K := ![q^3 - q, -q^4, 1, q^5 + q^3, -q^4]
def detSqStep3 (q : K) : Fin 5 → K := ![-q^4 - q^2, q^3, q^5 + q^3 + q, -q^4 - q^2, q^3]
def detSqStep4 (q : K) : Fin 5 → K := ![q^3 + q, -q^2, q^6, -q^5 + q^3, -q^2]
def detSqStep5 (q : K) : Fin 5 → K := ![q^6 + q^4, q, -q^5, q^4 - q^2, -q^5]
def detSqStep6 (q : K) : Fin 5 → K := ![-q^5 - q^3, q^6 + q^4 + q^2, q^4, -q^5 - q^3, q^4]
def detSqStep7 (q : K) : Fin 5 → K := ![-q^6 + q^4, q^7, -q^3, q^4 + q^2, -q^3]
def detSqStep8 (q : K) : Fin 5 → K := ![q^5 - q^3, -q^6, -q^6, q^7 + q^5, q^2]
def detSqStep9 (q : K) : Fin 5 → K := ![-q^6 - q^4, q^5, q^5, -q^6 - q^4, q^7 + q^5 + q^3]

section DetSq
variable (q : K) (hq : q ≠ 0)
include hq

set_option maxHeartbeats 1000000 in
theorem detSq_step1 : sc2 q (detSqVec q) = detSqStep1 q := by
  ext i; fin_cases i <;>
    simp [sc2, detSqVec, detSqStep1, kop_apply, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q^2 + 1) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem detSq_step2 : sc3 q (detSqStep1 q) = detSqStep2 q := by
  ext i; fin_cases i <;>
    simp [sc3, detSqStep1, detSqStep2, kop_apply, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q*(q - 1)*(q + 1)) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q^4) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem detSq_step3 : sc4 q (detSqStep2 q) = detSqStep3 q := by
  ext i; fin_cases i <;>
    simp [sc4, detSqStep2, detSqStep3, kop_apply, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q^3) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-q^2*(q^2 + 1)) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem detSq_step4 : sc1 q (detSqStep3 q) = detSqStep4 q := by
  ext i; fin_cases i <;>
    simp [sc1, detSqStep3, detSqStep4, kop_apply, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q*(q^2 + 1)) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q^2) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem detSq_step5 : sc2 q (detSqStep4 q) = detSqStep5 q := by
  ext i; fin_cases i <;>
    simp [sc2, detSqStep4, detSqStep5, kop_apply, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q^5) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q^2*(q - 1)*(q + 1)) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem detSq_step6 : sc3 q (detSqStep5 q) = detSqStep6 q := by
  ext i; fin_cases i <;>
    simp [sc3, detSqStep5, detSqStep6, kop_apply, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q^3*(q^2 + 1)) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q^4) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem detSq_step7 : sc0 q (detSqStep6 q) = detSqStep7 q := by
  ext i; fin_cases i <;>
    simp [sc0, detSqStep6, detSqStep7, kop_apply, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q^3) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q^2*(q^2 + 1)) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem detSq_step8 : sc1 q (detSqStep7 q) = detSqStep8 q := by
  ext i; fin_cases i <;>
    simp [sc1, detSqStep7, detSqStep8, kop_apply, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q^3*(q - 1)*(q + 1)) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q^6) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q^2) * (mul_inv_cancel₀ hq))

set_option maxHeartbeats 1000000 in
theorem detSq_step9 : sc2 q (detSqStep8 q) = detSqStep9 q := by
  ext i; fin_cases i <;>
    simp [sc2, detSqStep8, detSqStep9, kop_apply, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (q^5) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (-q^4*(q^2 + 1)) * (mul_inv_cancel₀ hq))

/-- `detSqVec` is a common `−q⁻¹`-eigenvector of `σ'₁, σ'₂, σ'₄, σ'₅`, so it spans
    the `(1³) ⊗ (1³)` line (`Λ³W ⊗ Λ³W`) in `S^{(2,2,2)}`. -/
theorem detSq_antisym :
    sc0 q (detSqVec q) = (-q⁻¹) • detSqVec q ∧ sc1 q (detSqVec q) = (-q⁻¹) • detSqVec q ∧
    sc3 q (detSqVec q) = (-q⁻¹) • detSqVec q ∧ sc4 q (detSqVec q) = (-q⁻¹) • detSqVec q := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;>
    simp [sc0, sc1, sc3, sc4, detSqVec, kop_apply, Fin.sum_univ_five] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q^2 - 1) * (mul_inv_cancel₀ hq)) | (linear_combination (norm := ring1) (q) * (mul_inv_cancel₀ hq))

/-- **The block braid acts on `Λ³W ⊗ Λ³W` by `q³`.** -/
theorem blockBraid_detSq :
    (sc2 q * sc1 q * sc0 q * sc3 q * sc2 q * sc1 q * sc4 q * sc3 q * sc2 q) (detSqVec q) =
      q ^ 3 • detSqVec q := by
  simp only [Module.End.mul_apply]
  rw [detSq_step1 q hq, detSq_step2 q hq, detSq_step3 q hq, detSq_step4 q hq,
    detSq_step5 q hq, detSq_step6 q hq, detSq_step7 q hq, detSq_step8 q hq, detSq_step9 q hq]
  ext i; fin_cases i <;> simp [detSqStep9, detSqVec] <;> ring

end DetSq

/-- **`Λ³W` is a boson iff the normalisation is `SU(3)`'s.** Twist `κ⁶t³q⁻⁶ = 1`
    and self-braiding `κ⁹q³ = 1` imply `κ¹⁸ = q⁻⁶` and `t⁹ = q²⁴`; the `SU(3)`
    values `κ = s⁻¹`, `t = s⁸`, `q = s³` satisfy both boson equations. -/
theorem boson_iff (q κ t : K) (hq : q ≠ 0) (hκ : κ ≠ 0)
    (htw : κ ^ 6 * t ^ 3 * (q ^ 6)⁻¹ = 1) (hbr : κ ^ 9 * q ^ 3 = 1) :
    κ ^ 18 = (q ^ 6)⁻¹ ∧ t ^ 9 = q ^ 24 := by
  have hJM6 : κ ^ 30 * t ^ 6 * (q ^ 6)⁻¹ = 1 := by
    have : κ ^ 30 * t ^ 6 * (q ^ 6)⁻¹ =
        (κ ^ 6 * t ^ 3 * (q ^ 6)⁻¹) ^ 2 * (κ ^ 9 * q ^ 3) ^ 2 := by
      try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
      · linear_combination (-κ^30*t^6*q⁻¹^6*(q*q⁻¹ + 1)*(q^2*q⁻¹^2 - q*q⁻¹ + 1)*(q^2*q⁻¹^2
          + q*q⁻¹ + 1)) * (mul_inv_cancel₀ hq)
    rw [this, htw, hbr]; ring
  exact singlet_pair_forces_su3_normalisation q κ t hq hκ htw hJM6

theorem su3_is_boson (s : K) (hs : s ≠ 0) :
    (s⁻¹) ^ 6 * (s ^ 8) ^ 3 * ((s ^ 3) ^ 6)⁻¹ = 1 ∧ (s⁻¹) ^ 9 * (s ^ 3) ^ 3 = 1 := by
  have e : ∀ k : ℕ, s ^ k * s⁻¹ ^ k = 1 := fun k => by rw [← mul_pow, mul_inv_cancel₀ hs, one_pow]
  have e18 : s ^ 18 * (s ^ 18)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero _ hs)
  constructor
  · linear_combination (s ^ 18 * (s ^ 18)⁻¹) * e 6 + e18
  · linear_combination e 9

end QOU.StandardModel.ColourSingletFraming
