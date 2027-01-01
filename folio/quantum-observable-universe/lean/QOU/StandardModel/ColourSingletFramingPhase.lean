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

variable {K : Type*} [CommRing K]

private theorem unit_mul_inv (u : Kˣ) : (u : K) * ((u⁻¹ : Kˣ) : K) = 1 := by
  rw [← Units.val_mul, mul_inv_cancel, Units.val_one]

/-! ## 1. The Hecke side: full twist on the Specht modules of `H₃(q)` -/

/-- The two one-dimensional representations send every `σᵢ` to an eigenvalue
    `x ∈ {q, −q⁻¹}` of the corpus Hecke quadratic `x² = (q − q⁻¹)x + 1`. -/
theorem heckeQuadratic_trivial (q : Kˣ) :
    (q : K) ^ 2 = ((q : K) - ((q⁻¹ : Kˣ) : K)) * (q : K) + 1 := by
  linear_combination unit_mul_inv q

theorem heckeQuadratic_sign (q : Kˣ) :
    (-((q⁻¹ : Kˣ) : K)) ^ 2 = ((q : K) - ((q⁻¹ : Kˣ) : K)) * (-((q⁻¹ : Kˣ) : K)) + 1 := by
  linear_combination unit_mul_inv q

/-- Full twist `(σ₁σ₂)³` on the trivial module `(3)`: `q⁶ = q^{2·3}`. -/
theorem fullTwist_3 (q : K) : (q * q) ^ 3 = q ^ 6 := by ring

/-- Full twist on the sign module `(1³)`: `q⁻⁶ = q^{2·(−3)}`. -/
theorem fullTwist_111 (q : Kˣ) :
    ((-((q⁻¹ : Kˣ) : K)) * (-((q⁻¹ : Kˣ) : K))) ^ 3 = (((q ^ 6)⁻¹ : Kˣ) : K) := by
  rw [← inv_pow, Units.val_pow_eq_pow_val]
  ring

/-- Seminormal `σ₁` on the Specht module `(2,1)`. -/
def sig1 (q : Kˣ) : Module.End K (Fin 2 → K) := kop ![![(q : K), 0], ![0, -((q⁻¹ : Kˣ) : K)]]

/-- Seminormal `σ₂` on the Specht module `(2,1)` (axial distance 2), with unit `u2` for `q² + 1`. -/
def sig2 (q u2 : Kˣ) : Module.End K (Fin 2 → K) :=
  kop ![![-(((q * u2)⁻¹ : Kˣ) : K), ((q : K) ^ 4 + (q : K) ^ 2 + 1) * ((u2⁻¹ : Kˣ) : K) ^ 2],
        ![1, (q : K) ^ 3 * ((u2⁻¹ : Kˣ) : K)]]

section Specht21
variable (q u2 : Kˣ) (hu2 : (u2 : K) = (q : K) ^ 2 + 1)
include hu2

omit hu2 in
theorem sig1_quadratic :
    sig1 q * sig1 q = ((q : K) - ((q⁻¹ : Kˣ) : K)) • sig1 q + 1 := by
  have hq := unit_mul_inv q
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig1, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination hq

theorem sig2_quadratic :
    sig2 q u2 * sig2 q u2 = ((q : K) - ((q⁻¹ : Kˣ) : K)) • sig2 q u2 + 1 := by
  have hq := unit_mul_inv q
  have hq2 : ((q : K) ^ 2 + 1) * ((u2⁻¹ : Kˣ) : K) = 1 := by
    rw [← hu2, unit_mul_inv]
  have hqu : (((q * u2)⁻¹ : Kˣ) : K) = ((q⁻¹ : Kˣ) : K) * ((u2⁻¹ : Kˣ) : K) := by
    rw [mul_inv_rev, Units.val_mul, mul_comm]
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig2, hqu, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_two]
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (-r^5*ri*v^2 + r^4*ri^2*v^2 - r^4*v^2 - r^3*ri^3*v^2 - r^3*ri*v^2 - r^2*ri^2*v - r^2*v^2 - r*ri^3*v^2 + r*ri^3*v - r*ri*v^2 - r*ri*v + r*ri - ri^2*v^2 + ri^2*v - v^2 + 1) * hq + (r^2*ri^2*(r^2*v - r*ri*v + ri^2*v + v + 1)) * hq2
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (-v^2*(r^2 - r + 1)*(r^2 + r + 1)*(r^3*v - r^2*ri*v - r - ri*v + ri)) * hq + (r*ri*v^2*(r - ri)*(r^2 - r + 1)*(r^2 + r + 1)) * hq2
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (-r^3*v + r^2*ri*v + r + ri*v - ri) * hq + (r*ri*(r - ri)) * hq2
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (-r^6*v^2 + r^5*ri*v^2 - r^4*v^2 + r^4*v + r^3*ri*v^2 - r^3*ri*v - r^2*v^2 - v^2 + 1) * hq + (r*ri*(r^4*v - r^3*ri*v + r^2*v + v + 1)) * hq2

theorem sig_braid : sig1 q * sig2 q u2 * sig1 q = sig2 q u2 * sig1 q * sig2 q u2 := by
  have hq := unit_mul_inv q
  have hq2 : ((q : K) ^ 2 + 1) * ((u2⁻¹ : Kˣ) : K) = 1 := by
    rw [← hu2, unit_mul_inv]
  have hqu : (((q * u2)⁻¹ : Kˣ) : K) = ((q⁻¹ : Kˣ) : K) * ((u2⁻¹ : Kˣ) : K) := by
    rw [mul_inv_rev, Units.val_mul, mul_comm]
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig2, hqu, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_two]
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (-ri*v*(r^5*ri*v + r^4*v + r^3*ri*v - r^3*ri + r^2*v - r^2 + v) + ri*v^2) * hq + (r^4*ri^3*v) * hq2
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (-r*ri*v^2*(r^2 - r + 1)*(r^2 + r + 1)*(r^2*v + v - 1) - v^3*(r^4 + r^2 + 1)) * hq + (r^2*ri^2*v^2*(r^2 - r + 1)*(r^2 + r + 1)) * hq2
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (-r*ri*(r^2*v + v - 1) + 1) * hq + (r^2*ri^2) * hq2
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (r*v*(r^5*ri^3*v + r^4*ri^2*v + r^4*v + r^3*ri^3*v - r^3*ri^3 + r^3*ri*v + r^2*ri^2*v - r^2*ri^2 + r^2*v + r*ri*v + v)) * hq + (-r^5*ri^4*v) * hq2

/-- **Full twist on `(2,1)` is the identity**, `q^{2·0}`: content sum `0`. -/
theorem fullTwist_21 : (sig1 q * sig2 q u2) ^ 3 = 1 := by
  have hq := unit_mul_inv q
  have hq2 : ((q : K) ^ 2 + 1) * ((u2⁻¹ : Kˣ) : K) = 1 := by
    rw [← hu2, unit_mul_inv]
  have hqu : (((q * u2)⁻¹ : Kˣ) : K) = ((q⁻¹ : Kˣ) : K) * ((u2⁻¹ : Kˣ) : K) := by
    rw [mul_inv_rev, Units.val_mul, mul_comm]
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig2, hqu, pow_succ, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_two]
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (-r^8*ri^2*v^3 - 3*r^6*ri^2*v^3 - 3*r^4*ri^2*v^3 - 2*r^2*ri^2*v^3 + r^2*ri^2 + r*ri + 1) * hq + (r^3*ri^3*(r^4*v^2 + 2*r^2*v^2 + r^2*v + v^2 + v + 1)) * hq2
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (r^2*ri*v^4*(r^2 - r + 1)^2*(r^2 + r + 1)^2) * hq
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (-r*ri^2*v^2*(r^2 - r + 1)*(r^2 + r + 1) - ri*v^2*(r^4 + r^2 + 1 - r*ri)) * hq
  · set r : K := (q : K); set ri : K := ((q⁻¹ : Kˣ) : K); set v : K := ((u2⁻¹ : Kˣ) : K)
    linear_combination (-2*r^8*ri^2*v^3 - 3*r^6*ri^2*v^3 - 3*r^4*ri^2*v^3 - r^2*ri^2*v^3 + r^2*ri^2 + r*ri + 1 - r*ri*v^3*(r^6 + 2*r^4 + 2*r^2 + 1)) * hq + (r^3*ri^3*(r^4*v^2 + 2*r^2*v^2 + r^2*v + v^2 + v + 1)) * hq2

end Specht21

/-! ## 2. The ribbon side: the singlet equation fixes the normalisation

`ν = κ⁶ t³` is the scalar by which the ribbon twist on `W^{⊗3}` differs from the
Hecke full twist. It is not chosen: the next theorem determines it. -/

/-- **The singlet equation fixes the three-strand normalisation.** If the twist
    on the `(1³)` summand is `ν · q⁻⁶` (ribbon factorisation, part 1) and equals
    `1` (because that summand is `Λ³W ≅ 𝟙` and `θ_𝟙 = id`), then `ν = q⁶`. -/
theorem normalisation_eq (q : Kˣ) (ν : K) (hsinglet : ν * (((q ^ 6)⁻¹ : Kˣ) : K) = 1) :
    ν = (q : K) ^ 6 := by
  have h6 : (q : K) ^ 6 * (((q ^ 6)⁻¹ : Kˣ) : K) = 1 := by
    rw [← Units.val_pow_eq_pow_val, unit_mul_inv]
  linear_combination (q : K) ^ 6 * hsinglet - ν * h6

/-- **Framing phases of the three three-strand colour channels.** Under the
    singlet equation: decuplet `(3)` gets `q¹²`, octet `(2,1)` gets `q⁶` (as the
    scalar matrix `q⁶ • 1` on the two-dimensional Specht module), singlet gets `1`. -/
theorem framing_phases (q u2 : Kˣ) (ν : K) (hu2 : (u2 : K) = (q : K) ^ 2 + 1)
    (hsinglet : ν * (((q ^ 6)⁻¹ : Kˣ) : K) = 1) :
    ν * ((q : K) * (q : K)) ^ 3 = (q : K) ^ 12 ∧
    ν • (sig1 q * sig2 q u2) ^ 3 = ((q : K) ^ 6) • (1 : Module.End K (Fin 2 → K)) ∧
    ν * ((-((q⁻¹ : Kˣ) : K)) * (-((q⁻¹ : Kˣ) : K))) ^ 3 = 1 := by
  have hν := normalisation_eq q ν hsinglet
  refine ⟨?_, ?_, ?_⟩
  · rw [hν]; ring
  · rw [fullTwist_21 q u2 hu2, hν]
  · rw [fullTwist_111, hsinglet]

/-! ## 3. Strong CP: the singlet is CP-even with `θ = 0`; the other channels are not -/

section CP
variable [BarInvolution K]

/-- The singlet framing phase is CP-even and a pure phase, and equals `+1`:
    `θ = 0`, never `π`. It holds at every `q`, not only at a real pin. -/
theorem singlet_theta_zero (q : Kˣ) (ν : K) (hsinglet : ν * (((q ^ 6)⁻¹ : Kˣ) : K) = 1) :
    IsCPEven (ν * ((-((q⁻¹ : Kˣ) : K)) * (-((q⁻¹ : Kˣ) : K))) ^ 3) ∧
    IsPurePhase (ν * ((-((q⁻¹ : Kˣ) : K)) * (-((q⁻¹ : Kˣ) : K))) ^ 3) ∧
    ν * ((-((q⁻¹ : Kˣ) : K)) * (-((q⁻¹ : Kˣ) : K))) ^ 3 = 1 := by
  have h1 : ν * ((-((q⁻¹ : Kˣ) : K)) * (-((q⁻¹ : Kˣ) : K))) ^ 3 = 1 := by
    rw [fullTwist_111, hsinglet]
  refine ⟨?_, ?_, h1⟩
  · unfold IsCPEven; rw [h1, BarInvolution.bar_one]
  · unfold IsPurePhase; rw [h1, BarInvolution.bar_one, one_mul]

/-- **`ColorSectorCPEven` from the colour singlet**, with the framing phase
    defined as the computed singlet twist rather than set to `1` by hand. The
    only input beyond the Hecke algebra is the singlet equation. -/
def colorSectorCPEvenOfSinglet [Nontrivial K] (q : Kˣ) (ν : K)
    (hsinglet : ν * (((q ^ 6)⁻¹ : Kˣ) : K) = 1) :
    ColorSectorCPEven K where
  framingPhase := ν * ((-((q⁻¹ : Kˣ) : K)) * (-((q⁻¹ : Kˣ) : K))) ^ 3
  framing_nonzero := by rw [(singlet_theta_zero q ν hsinglet).2.2]; exact one_ne_zero
  framing_pure := (singlet_theta_zero q ν hsinglet).2.1
  framing_cp_even := (singlet_theta_zero q ν hsinglet).1

theorem colorSectorCPEvenOfSinglet_phase [Nontrivial K] (q : Kˣ) (ν : K)
    (hsinglet : ν * (((q ^ 6)⁻¹ : Kˣ) : K) = 1) :
    (colorSectorCPEvenOfSinglet q ν hsinglet).framingPhase = 1 :=
  (singlet_theta_zero q ν hsinglet).2.2

/-- A power `qᵏ` with `bar q = q⁻¹` is CP-even only if `q^{2k} = 1`. -/
theorem qpow_cpEven_imp (q : Kˣ) (hbarq : BarInvolution.bar (q : K) = ((q⁻¹ : Kˣ) : K)) (k : ℕ)
    (h : IsCPEven ((q : K) ^ k)) : (q : K) ^ (2 * k) = 1 := by
  have hpure : IsPurePhase ((q : K) ^ k) :=
    QOU.StandardModel.ThetaQCDFraming.purePhase_qpow
      (by rw [hbarq, ← Units.val_mul, inv_mul_cancel, Units.val_one]) k
  have hsq : ((q : K) ^ k) ^ 2 = 1 := by
    unfold IsPurePhase at hpure
    unfold IsCPEven at h
    rw [h] at hpure
    rw [sq]; exact hpure
  rw [← pow_mul, mul_comm] at hsq
  exact hsq

end CP

/-- Over an ordered commutative ring, a positive `q ≠ 1` has no nontrivial power equal to `1`. -/
theorem pow_ne_one_of_pos_ne_one {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    {q : F} (hq0 : 0 < q) (hq1 : q ≠ 1) {m : ℕ} (hm : m ≠ 0) : q ^ m ≠ 1 := by
  intro h
  rcases lt_or_gt_of_ne hq1 with hlt | hgt
  · have : q ^ m < 1 := pow_lt_one₀ hq0.le hlt hm
    exact absurd h (ne_of_lt this)
  · have : 1 < q ^ m := one_lt_pow₀ hgt hm
    exact absurd h (ne_of_gt this)

section RealCP
variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] [BarInvolution F]

/-- **The octet channel is not CP-even** at a real `q > 0, q ≠ 1`: its framing
    phase `q⁶` would need `q¹² = 1`. -/
theorem octet_not_cpEven {q : Fˣ} (hq0 : 0 < (q : F)) (hq1 : (q : F) ≠ 1)
    (hbarq : BarInvolution.bar (q : F) = ((q⁻¹ : Fˣ) : F)) : ¬ IsCPEven ((q : F) ^ 6) := fun h =>
  pow_ne_one_of_pos_ne_one hq0 hq1 (by norm_num : (2 * 6 : ℕ) ≠ 0)
    (qpow_cpEven_imp q hbarq 6 h)

/-- **The decuplet channel is not CP-even** at a real `q > 0, q ≠ 1`: `q¹²`. -/
theorem decuplet_not_cpEven {q : Fˣ} (hq0 : 0 < (q : F)) (hq1 : (q : F) ≠ 1)
    (hbarq : BarInvolution.bar (q : F) = ((q⁻¹ : Fˣ) : F)) : ¬ IsCPEven ((q : F) ^ 12) := fun h =>
  pow_ne_one_of_pos_ne_one hq0 hq1 (by norm_num : (2 * 12 : ℕ) ≠ 0)
    (qpow_cpEven_imp q hbarq 12 h)

end RealCP

/-! ## 4. Two singlet equations force the SU(3) normalisation (bean `qou-c3kt`)

On `W^{⊗n}` the ribbon twist on the `λ`-summand is `κ^{n(n−1)} t^n · q^{2c(λ)}`
(R-matrix normalisation `κ`, strand twist `t = θ_W`, Jucys–Murphy eigenvalue
`q^{2c(λ)}` of the full twist on `S^λ`). Any summand isomorphic to `𝟙` has twist
`1` by naturality, whatever `κ` and `t` are. Applied to the baryon `(1³)`
(`n = 3`, `c = −3`) and the two-baryon singlet `(2,2,2)` (`n = 6`, `c = −3`), the
two equations fix `κ¹⁸ = q⁻⁶` and `t⁹ = q²⁴`: the `SU(3)` values
`κ = q^{−1/3}`, `t = q^{8/3}` up to roots of unity, and not the `U(3)` ones. -/

/-- **Singlet consistency forces the `SU(3)` normalisation.** From the baryon
    singlet `κ⁶ t³ q⁻⁶ = 1` and the two-baryon singlet `κ³⁰ t⁶ q⁻⁶ = 1`:
    `κ¹⁸ = q⁻⁶` and `t⁹ = q²⁴`. -/
theorem singlet_pair_forces_su3_normalisation (q κ : Kˣ) (t : K)
    (h3 : (κ : K) ^ 6 * t ^ 3 * (((q ^ 6)⁻¹ : Kˣ) : K) = 1)
    (hJM6 : (κ : K) ^ 30 * t ^ 6 * (((q ^ 6)⁻¹ : Kˣ) : K) = 1) :
    (κ : K) ^ 18 = (((q ^ 6)⁻¹ : Kˣ) : K) ∧ t ^ 9 = (q : K) ^ 24 := by
  have hq6 : (q : K) ^ 6 * (((q ^ 6)⁻¹ : Kˣ) : K) = 1 := by
    rw [← Units.val_pow_eq_pow_val, unit_mul_inv]
  have e3 : (κ : K) ^ 6 * t ^ 3 = (q : K) ^ 6 := normalisation_eq q _ h3
  have e6 : (κ : K) ^ 30 * t ^ 6 = (q : K) ^ 6 := normalisation_eq q _ hJM6
  have h12 : (κ : K) ^ 12 * t ^ 6 = (q : K) ^ 12 := by
    calc (κ : K) ^ 12 * t ^ 6 = ((κ : K) ^ 6 * t ^ 3) ^ 2 := by ring
      _ = (q : K) ^ 12 := by rw [e3]; ring
  have hk18 : (κ : K) ^ 18 * (q : K) ^ 6 = 1 := by
    have hmul : (κ : K) ^ 18 * ((κ : K) ^ 12 * t ^ 6) = (κ : K) ^ 30 * t ^ 6 := by ring
    rw [h12, e6] at hmul
    linear_combination (((q ^ 6)⁻¹ : Kˣ) : K) * hmul - ((κ : K) ^ 18 * (q : K) ^ 6 - 1) * hq6
  have hk18_eq : (κ : K) ^ 18 = (((q ^ 6)⁻¹ : Kˣ) : K) := by
    linear_combination (((q ^ 6)⁻¹ : Kˣ) : K) * hk18 - (κ : K) ^ 18 * hq6
  refine ⟨hk18_eq, ?_⟩
  have : ((κ : K) ^ 6 * t ^ 3) ^ 3 * (q : K) ^ 6 = t ^ 9 * ((κ : K) ^ 18 * (q : K) ^ 6) := by ring
  rw [e3, hk18] at this
  linear_combination -this

/-- The `SU(3)` values `κ = s⁻¹`, `t = s⁸` with `q = s³` (that is, `κ = q^{−1/3}`,
    `t = q^{8/3}`) satisfy both singlet equations: the hypotheses above are
    consistent. -/
theorem su3_normalisation_solves (s : Kˣ) :
    (((s⁻¹ : Kˣ) : K)) ^ 6 * ((s : K) ^ 8) ^ 3 * ((((s ^ 3) ^ 6)⁻¹ : Kˣ) : K) = 1 ∧
    (((s⁻¹ : Kˣ) : K)) ^ 30 * ((s : K) ^ 8) ^ 6 * ((((s ^ 3) ^ 6)⁻¹ : Kˣ) : K) = 1 := by
  have hs := unit_mul_inv s
  have e : ∀ k : ℕ, (s : K) ^ k * (((s⁻¹ : Kˣ) : K)) ^ k = 1 := fun k => by
    rw [← mul_pow, hs, one_pow]
  have e18 : (s : K) ^ 18 * ((((s ^ 3) ^ 6)⁻¹ : Kˣ) : K) = 1 := by
    rw [← pow_mul, ← Units.val_pow_eq_pow_val, unit_mul_inv]
  constructor
  · linear_combination ((s : K) ^ 18 * ((((s ^ 3) ^ 6)⁻¹ : Kˣ) : K)) * e 6 + e18
  · linear_combination ((s : K) ^ 18 * ((((s ^ 3) ^ 6)⁻¹ : Kˣ) : K)) * e 30 + e18

/-! ## 5. Discharging `hJM6`: the full twist on `S^{(2,2,2)}` is `q⁻⁶` -/

/-- Temperley–Lieb generator `e_1` on the five matchings. -/
def tlE0 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![(q : K) + ((q⁻¹ : Kˣ) : K), 0, 1, 0, 1], ![0, (q : K) + ((q⁻¹ : Kˣ) : K), 0, 1, 0],
        ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]

/-- Temperley–Lieb generator `e_2` on the five matchings. -/
def tlE1 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0], ![1, 0, (q : K) + ((q⁻¹ : Kˣ) : K), 0, 0],
        ![0, 1, 0, (q : K) + ((q⁻¹ : Kˣ) : K), 1], ![0, 0, 0, 0, 0]]

/-- Temperley–Lieb generator `e_3` on the five matchings. -/
def tlE2 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![(q : K) + ((q⁻¹ : Kˣ) : K), 1, 1, 0, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0],
        ![0, 0, 0, 0, 0], ![0, 0, 0, 1, (q : K) + ((q⁻¹ : Kˣ) : K)]]

/-- Temperley–Lieb generator `e_4` on the five matchings. -/
def tlE3 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, 0, 0, 0], ![1, (q : K) + ((q⁻¹ : Kˣ) : K), 0, 0, 0], ![0, 0, 0, 0, 0],
        ![0, 0, 1, (q : K) + ((q⁻¹ : Kˣ) : K), 1], ![0, 0, 0, 0, 0]]

/-- Temperley–Lieb generator `e_5` on the five matchings. -/
def tlE4 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![(q : K) + ((q⁻¹ : Kˣ) : K), 1, 0, 0, 1], ![0, 0, 0, 0, 0],
        ![0, 0, (q : K) + ((q⁻¹ : Kˣ) : K), 1, 0], ![0, 0, 0, 0, 0], ![0, 0, 0, 0, 0]]

/-- `σ'_1 = e_1 − q⁻¹` on `S^{(2,2,2)}`. -/
def sc0 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![(q : K), 0, 1, 0, 1], ![0, (q : K), 0, 1, 0], ![0, 0, -((q⁻¹ : Kˣ) : K), 0, 0],
        ![0, 0, 0, -((q⁻¹ : Kˣ) : K), 0], ![0, 0, 0, 0, -((q⁻¹ : Kˣ) : K)]]

/-- `σ'_2 = e_2 − q⁻¹` on `S^{(2,2,2)}`. -/
def sc1 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![-((q⁻¹ : Kˣ) : K), 0, 0, 0, 0], ![0, -((q⁻¹ : Kˣ) : K), 0, 0, 0],
        ![1, 0, (q : K), 0, 0], ![0, 1, 0, (q : K), 1], ![0, 0, 0, 0, -((q⁻¹ : Kˣ) : K)]]

/-- `σ'_3 = e_3 − q⁻¹` on `S^{(2,2,2)}`. -/
def sc2 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![(q : K), 1, 1, 0, 0], ![0, -((q⁻¹ : Kˣ) : K), 0, 0, 0],
        ![0, 0, -((q⁻¹ : Kˣ) : K), 0, 0], ![0, 0, 0, -((q⁻¹ : Kˣ) : K), 0], ![0, 0, 0, 1, (q : K)]]

/-- `σ'_4 = e_4 − q⁻¹` on `S^{(2,2,2)}`. -/
def sc3 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![-((q⁻¹ : Kˣ) : K), 0, 0, 0, 0], ![1, (q : K), 0, 0, 0],
        ![0, 0, -((q⁻¹ : Kˣ) : K), 0, 0], ![0, 0, 1, (q : K), 1], ![0, 0, 0, 0, -((q⁻¹ : Kˣ) : K)]]

/-- `σ'_5 = e_5 − q⁻¹` on `S^{(2,2,2)}`. -/
def sc4 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![(q : K), 1, 0, 0, 1], ![0, -((q⁻¹ : Kˣ) : K), 0, 0, 0], ![0, 0, (q : K), 1, 0],
        ![0, 0, 0, -((q⁻¹ : Kˣ) : K), 0], ![0, 0, 0, 0, -((q⁻¹ : Kˣ) : K)]]

/-- Prefix product `σ'_1 ⋯ σ'_2` (intermediate certificate). -/
def scPre1 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, (q : K), 0, -((q⁻¹ : Kˣ) : K)], ![0, 0, 0, (q : K), 1],
        ![-((q⁻¹ : Kˣ) : K), 0, -1, 0, 0], ![0, -((q⁻¹ : Kˣ) : K), 0, -1, -((q⁻¹ : Kˣ) : K)],
        ![0, 0, 0, 0, ((q⁻¹ : Kˣ) : K) ^ 2]]

/-- Prefix product `σ'_1 ⋯ σ'_3` (intermediate certificate). -/
def scPre2 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, -1, -((q⁻¹ : Kˣ) : K), -1], ![0, 0, 0, 0, (q : K)],
        ![-1, -((q⁻¹ : Kˣ) : K), 0, 0, 0], ![0, ((q⁻¹ : Kˣ) : K) ^ 2, 0, 0, -1],
        ![0, 0, 0, ((q⁻¹ : Kˣ) : K) ^ 2, ((q⁻¹ : Kˣ) : K)]]

/-- Prefix product `σ'_1 ⋯ σ'_4` (intermediate certificate). -/
def scPre3 (q : Kˣ) : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, 0, -1, 0], ![0, 0, 0, 0, -1], ![0, -1, 0, 0, 0],
        ![((q⁻¹ : Kˣ) : K) ^ 2, ((q⁻¹ : Kˣ) : K), 0, 0, ((q⁻¹ : Kˣ) : K)],
        ![0, 0, ((q⁻¹ : Kˣ) : K) ^ 2, ((q⁻¹ : Kˣ) : K), 0]]

/-- The rotation permutation matrix. -/
def rotP : Module.End K (Fin 5 → K) :=
  kop ![![0, 0, 0, 1, 0], ![0, 0, 0, 0, 1], ![0, 1, 0, 0, 0], ![1, 0, 0, 0, 0], ![0, 0, 1, 0, 0]]

section Specht222
variable (q : Kˣ)

theorem sc0_eq : sc0 q = tlE0 q - ((q⁻¹ : Kˣ) : K) • 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;> simp [sc0, tlE0, ent_one, ent_kop, ent_smul, ent_sub, ent_add]

theorem sc1_eq : sc1 q = tlE1 q - ((q⁻¹ : Kˣ) : K) • 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;> simp [sc1, tlE1, ent_one, ent_kop, ent_smul, ent_sub, ent_add]

theorem sc2_eq : sc2 q = tlE2 q - ((q⁻¹ : Kˣ) : K) • 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;> simp [sc2, tlE2, ent_one, ent_kop, ent_smul, ent_sub, ent_add]

theorem sc3_eq : sc3 q = tlE3 q - ((q⁻¹ : Kˣ) : K) • 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;> simp [sc3, tlE3, ent_one, ent_kop, ent_smul, ent_sub, ent_add]

theorem sc4_eq : sc4 q = tlE4 q - ((q⁻¹ : Kˣ) : K) • 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;> simp [sc4, tlE4, ent_one, ent_kop, ent_smul, ent_sub, ent_add]

set_option maxHeartbeats 1000000 in
/-- Hecke quadratic for `σ'_1`. -/
theorem sc0_quadratic : sc0 q * sc0 q = ((q : K) - ((q⁻¹ : Kˣ) : K)) • sc0 q + 1 := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination hq

set_option maxHeartbeats 1000000 in
/-- Hecke quadratic for `σ'_2`. -/
theorem sc1_quadratic : sc1 q * sc1 q = ((q : K) - ((q⁻¹ : Kˣ) : K)) • sc1 q + 1 := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc1, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination hq

set_option maxHeartbeats 1000000 in
/-- Hecke quadratic for `σ'_3`. -/
theorem sc2_quadratic : sc2 q * sc2 q = ((q : K) - ((q⁻¹ : Kˣ) : K)) • sc2 q + 1 := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc2, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination hq

set_option maxHeartbeats 1000000 in
/-- Hecke quadratic for `σ'_4`. -/
theorem sc3_quadratic : sc3 q * sc3 q = ((q : K) - ((q⁻¹ : Kˣ) : K)) • sc3 q + 1 := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc3, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination hq

set_option maxHeartbeats 1000000 in
/-- Hecke quadratic for `σ'_5`. -/
theorem sc4_quadratic : sc4 q * sc4 q = ((q : K) - ((q⁻¹ : Kˣ) : K)) • sc4 q + 1 := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc4, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination hq

set_option maxHeartbeats 1000000 in
/-- Braid relation for `σ'_1, σ'_2`. -/
theorem sc_braid0 : sc0 q * sc1 q * sc0 q = sc1 q * sc0 q * sc1 q := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, sc1, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination (-(q : K) - ((q⁻¹ : Kˣ) : K)) * hq | linear_combination -hq | linear_combination hq | linear_combination ((q : K) + ((q⁻¹ : Kˣ) : K)) * hq

set_option maxHeartbeats 1000000 in
/-- Braid relation for `σ'_2, σ'_3`. -/
theorem sc_braid1 : sc1 q * sc2 q * sc1 q = sc2 q * sc1 q * sc2 q := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc1, sc2, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination ((q : K) + ((q⁻¹ : Kˣ) : K)) * hq | linear_combination -hq | linear_combination hq | linear_combination (-(q : K) - ((q⁻¹ : Kˣ) : K)) * hq

set_option maxHeartbeats 1000000 in
/-- Braid relation for `σ'_3, σ'_4`. -/
theorem sc_braid2 : sc2 q * sc3 q * sc2 q = sc3 q * sc2 q * sc3 q := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc2, sc3, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination (-(q : K) - ((q⁻¹ : Kˣ) : K)) * hq | linear_combination -hq | linear_combination hq | linear_combination ((q : K) + ((q⁻¹ : Kˣ) : K)) * hq

set_option maxHeartbeats 1000000 in
/-- Braid relation for `σ'_4, σ'_5`. -/
theorem sc_braid3 : sc3 q * sc4 q * sc3 q = sc4 q * sc3 q * sc4 q := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc3, sc4, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination ((q : K) + ((q⁻¹ : Kˣ) : K)) * hq | linear_combination hq | linear_combination -hq | linear_combination (-(q : K) - ((q⁻¹ : Kˣ) : K)) * hq

set_option maxHeartbeats 1000000 in
theorem sc_comm02 : sc0 q * sc2 q = sc2 q * sc0 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, sc2, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    ring1

set_option maxHeartbeats 1000000 in
theorem sc_comm03 : sc0 q * sc3 q = sc3 q * sc0 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, sc3, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    ring1

set_option maxHeartbeats 1000000 in
theorem sc_comm04 : sc0 q * sc4 q = sc4 q * sc0 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, sc4, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    ring1

set_option maxHeartbeats 1000000 in
theorem sc_comm13 : sc1 q * sc3 q = sc3 q * sc1 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc1, sc3, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    ring1

set_option maxHeartbeats 1000000 in
theorem sc_comm14 : sc1 q * sc4 q = sc4 q * sc1 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc1, sc4, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    ring1

set_option maxHeartbeats 1000000 in
theorem sc_comm24 : sc2 q * sc4 q = sc4 q * sc2 q := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc2, sc4, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    ring1

set_option maxHeartbeats 1000000 in
theorem scPre1_eq : sc0 q * sc1 q = scPre1 q := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [sc0, sc1, scPre1, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination -hq | linear_combination hq

set_option maxHeartbeats 1000000 in
theorem scPre2_eq : scPre1 q * sc2 q = scPre2 q := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [scPre1, sc2, scPre2, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination hq | linear_combination -hq | linear_combination ((q⁻¹ : Kˣ) : K) * hq

set_option maxHeartbeats 1000000 in
theorem scPre3_eq : scPre2 q * sc3 q = scPre3 q := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [scPre2, sc3, scPre3, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination hq | linear_combination ((q⁻¹ : Kˣ) : K) * hq

set_option maxHeartbeats 1000000 in
theorem scPre4_eq : scPre3 q * sc4 q = ((q⁻¹ : Kˣ) : K) • (rotP : Module.End K (Fin 5 → K)) := by
  have hq := unit_mul_inv q
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [scPre3, sc4, rotP, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination ((q⁻¹ : Kˣ) : K) * hq

/-- `σ'_1 ⋯ σ'_5 = q⁻¹ · P`. -/
theorem sc_product :
    sc0 q * sc1 q * sc2 q * sc3 q * sc4 q = ((q⁻¹ : Kˣ) : K) • (rotP : Module.End K (Fin 5 → K)) := by
  rw [scPre1_eq q, scPre2_eq q, scPre3_eq q, scPre4_eq q]

theorem rotP_pow_six : (rotP : Module.End K (Fin 5 → K)) ^ 6 = 1 := by
  refine ext_ent fun a b => ?_; fin_cases a <;> fin_cases b <;>
    simp [rotP, pow_succ, ent_mul, ent_kop, ent_smul, ent_sub, ent_add, ent_one, Fin.sum_univ_five]

/-- **`hJM6` discharged:** the full twist `(σ'_1 ⋯ σ'_5)⁶` acts on `S^{(2,2,2)}`
    by `q⁻⁶ = q^{2c(2,2,2)}`. -/
theorem fullTwist_222 :
    (sc0 q * sc1 q * sc2 q * sc3 q * sc4 q) ^ 6 =
      (((q ^ 6)⁻¹ : Kˣ) : K) • (1 : Module.End K (Fin 5 → K)) := by
  rw [sc_product q, smul_pow, rotP_pow_six, ← inv_pow, Units.val_pow_eq_pow_val]

end Specht222

/-- **The `SU(3)` normalisation from the baryon and two-baryon singlets**, with
    both full-twist eigenvalues proved in this file (`fullTwist_111`,
    `fullTwist_222`). The singlet equations say: normalisation times full twist
    is the identity on the singlet summand. -/
theorem su3_normalisation_of_singlets (q κ : Kˣ) (t : K)
    (h3 : (κ : K) ^ 6 * t ^ 3 * ((-((q⁻¹ : Kˣ) : K)) * (-((q⁻¹ : Kˣ) : K))) ^ 3 = 1)
    (h6 : ((κ : K) ^ 30 * t ^ 6) • (sc0 q * sc1 q * sc2 q * sc3 q * sc4 q) ^ 6 =
      (1 : Module.End K (Fin 5 → K))) :
    (κ : K) ^ 18 = (((q ^ 6)⁻¹ : Kˣ) : K) ∧ t ^ 9 = (q : K) ^ 24 := by
  rw [fullTwist_111] at h3
  rw [fullTwist_222 q, smul_smul] at h6
  have h6' : (κ : K) ^ 30 * t ^ 6 * (((q ^ 6)⁻¹ : Kˣ) : K) = 1 := by
    have := congrArg (fun T => ent T 0 0) h6
    simpa [ent_smul, ent_one] using this
  exact singlet_pair_forces_su3_normalisation q κ t h3 h6'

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
variable (q : Kˣ)

set_option maxHeartbeats 1000000 in
theorem detSq_step1 : sc2 q (detSqVec (q : K)) = detSqStep1 (q : K) := by
  have hq := unit_mul_inv q
  ext i; fin_cases i <;>
    simp [sc2, detSqVec, detSqStep1, kop_apply, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination (q : K) * hq | linear_combination ((q : K) ^ 2 + 1) * hq

private theorem uinv_cancel_step (q : Kˣ) (a b : K)
    (h : (q : K) * a = (q : K) * b) : a = b := by
  linear_combination ((q⁻¹ : Kˣ) : K) * h + (b - a) * unit_mul_inv q

set_option maxHeartbeats 1000000 in
theorem detSq_step2 : sc3 q (detSqStep1 (q : K)) = detSqStep2 (q : K) := by
  have hq := unit_mul_inv q
  ext i; fin_cases i <;>
    (apply uinv_cancel_step q; simp [sc3, detSqStep1, detSqStep2, kop_apply, Fin.sum_univ_five];
      try (ring_nf; try (simp only [mul_comm ((q⁻¹ : Kˣ) : K), ← mul_assoc, hq]; ring)))

set_option maxHeartbeats 1000000 in
theorem detSq_step3 : sc4 q (detSqStep2 (q : K)) = detSqStep3 (q : K) := by
  have hq := unit_mul_inv q
  ext i; fin_cases i <;>
    (apply uinv_cancel_step q; simp [sc4, detSqStep2, detSqStep3, kop_apply, Fin.sum_univ_five];
      try (ring_nf; try (simp only [mul_comm ((q⁻¹ : Kˣ) : K), ← mul_assoc, hq]; ring)))

set_option maxHeartbeats 1000000 in
theorem detSq_step4 : sc1 q (detSqStep3 (q : K)) = detSqStep4 (q : K) := by
  have hq := unit_mul_inv q
  ext i; fin_cases i <;>
    (apply uinv_cancel_step q; simp [sc1, detSqStep3, detSqStep4, kop_apply, Fin.sum_univ_five];
      try (ring_nf; try (simp only [mul_comm ((q⁻¹ : Kˣ) : K), ← mul_assoc, hq]; ring)))

set_option maxHeartbeats 1000000 in
theorem detSq_step5 : sc2 q (detSqStep4 (q : K)) = detSqStep5 (q : K) := by
  have hq := unit_mul_inv q
  ext i; fin_cases i <;>
    (apply uinv_cancel_step q; simp [sc2, detSqStep4, detSqStep5, kop_apply, Fin.sum_univ_five];
      try (ring_nf; try (simp only [mul_comm ((q⁻¹ : Kˣ) : K), ← mul_assoc, hq]; ring)))

set_option maxHeartbeats 1000000 in
theorem detSq_step6 : sc3 q (detSqStep5 (q : K)) = detSqStep6 (q : K) := by
  have hq := unit_mul_inv q
  ext i; fin_cases i <;>
    (apply uinv_cancel_step q; simp [sc3, detSqStep5, detSqStep6, kop_apply, Fin.sum_univ_five];
      try (ring_nf; try (simp only [mul_comm ((q⁻¹ : Kˣ) : K), ← mul_assoc, hq]; ring)))

set_option maxHeartbeats 1000000 in
theorem detSq_step7 : sc0 q (detSqStep6 (q : K)) = detSqStep7 (q : K) := by
  have hq := unit_mul_inv q
  ext i; fin_cases i <;>
    (apply uinv_cancel_step q; simp [sc0, detSqStep6, detSqStep7, kop_apply, Fin.sum_univ_five];
      try (ring_nf; try (simp only [mul_comm ((q⁻¹ : Kˣ) : K), ← mul_assoc, hq]; ring)))

set_option maxHeartbeats 1000000 in
theorem detSq_step8 : sc1 q (detSqStep7 (q : K)) = detSqStep8 (q : K) := by
  have hq := unit_mul_inv q
  ext i; fin_cases i <;>
    (apply uinv_cancel_step q; simp [sc1, detSqStep7, detSqStep8, kop_apply, Fin.sum_univ_five];
      try (ring_nf; try (simp only [mul_comm ((q⁻¹ : Kˣ) : K), ← mul_assoc, hq]; ring)))

set_option maxHeartbeats 1000000 in
theorem detSq_step9 : sc2 q (detSqStep8 (q : K)) = detSqStep9 (q : K) := by
  have hq := unit_mul_inv q
  ext i; fin_cases i <;>
    (apply uinv_cancel_step q; simp [sc2, detSqStep8, detSqStep9, kop_apply, Fin.sum_univ_five];
      try (ring_nf; try (simp only [mul_comm ((q⁻¹ : Kˣ) : K), ← mul_assoc, hq]; ring)))

/-- `detSqVec` is a common `−q⁻¹`-eigenvector of `σ'₁, σ'₂, σ'₄, σ'₅`, so it spans
    the `(1³) ⊗ (1³)` line (`Λ³W ⊗ Λ³W`) in `S^{(2,2,2)}`. -/
theorem detSq_antisym :
    sc0 q (detSqVec (q : K)) = (-((q⁻¹ : Kˣ) : K)) • detSqVec (q : K) ∧
    sc1 q (detSqVec (q : K)) = (-((q⁻¹ : Kˣ) : K)) • detSqVec (q : K) ∧
    sc3 q (detSqVec (q : K)) = (-((q⁻¹ : Kˣ) : K)) • detSqVec (q : K) ∧
    sc4 q (detSqVec (q : K)) = (-((q⁻¹ : Kˣ) : K)) • detSqVec (q : K) := by
  have hq := unit_mul_inv q
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;>
    simp [sc0, sc1, sc3, sc4, detSqVec, kop_apply, Fin.sum_univ_five] <;>
    first | ring1 | linear_combination (-(q : K) ^ 2 - 1) * hq | linear_combination (q : K) * hq

/-- **The block braid acts on `Λ³W ⊗ Λ³W` by `q³`.** -/
theorem blockBraid_detSq :
    (sc2 q * sc1 q * sc0 q * sc3 q * sc2 q * sc1 q * sc4 q * sc3 q * sc2 q) (detSqVec (q : K)) =
      (q : K) ^ 3 • detSqVec (q : K) := by
  simp only [Module.End.mul_apply]
  rw [detSq_step1 q, detSq_step2 q, detSq_step3 q, detSq_step4 q,
    detSq_step5 q, detSq_step6 q, detSq_step7 q, detSq_step8 q, detSq_step9 q]
  ext i; fin_cases i <;> simp [detSqStep9, detSqVec] <;> ring

end DetSq

/-- **`Λ³W` is a boson iff the normalisation is `SU(3)`'s.** Twist `κ⁶t³q⁻⁶ = 1`
    and self-braiding `κ⁹q³ = 1` imply `κ¹⁸ = q⁻⁶` and `t⁹ = q²⁴`; the `SU(3)`
    values `κ = s⁻¹`, `t = s⁸`, `q = s³` satisfy both boson equations. -/
theorem boson_iff (q κ : Kˣ) (t : K)
    (htw : (κ : K) ^ 6 * t ^ 3 * (((q ^ 6)⁻¹ : Kˣ) : K) = 1)
    (hbr : (κ : K) ^ 9 * (q : K) ^ 3 = 1) :
    (κ : K) ^ 18 = (((q ^ 6)⁻¹ : Kˣ) : K) ∧ t ^ 9 = (q : K) ^ 24 := by
  have hq6 : (q : K) ^ 6 * (((q ^ 6)⁻¹ : Kˣ) : K) = 1 := by
    rw [← Units.val_pow_eq_pow_val, unit_mul_inv]
  have hJM6 : (κ : K) ^ 30 * t ^ 6 * (((q ^ 6)⁻¹ : Kˣ) : K) = 1 := by
    have : (κ : K) ^ 30 * t ^ 6 * (((q ^ 6)⁻¹ : Kˣ) : K) =
        ((κ : K) ^ 6 * t ^ 3 * (((q ^ 6)⁻¹ : Kˣ) : K)) ^ 2 * ((κ : K) ^ 9 * (q : K) ^ 3) ^ 2 := by
      linear_combination (-(κ : K) ^ 30 * t ^ 6 * (((q ^ 6)⁻¹ : Kˣ) : K)) * hq6
    rw [this, htw, hbr]; ring
  exact singlet_pair_forces_su3_normalisation q κ t htw hJM6

theorem su3_is_boson (s : Kˣ) :
    (((s⁻¹ : Kˣ) : K)) ^ 6 * ((s : K) ^ 8) ^ 3 * ((((s ^ 3) ^ 6)⁻¹ : Kˣ) : K) = 1 ∧
    (((s⁻¹ : Kˣ) : K)) ^ 9 * ((s : K) ^ 3) ^ 3 = 1 := by
  have hs := unit_mul_inv s
  have e : ∀ k : ℕ, (s : K) ^ k * (((s⁻¹ : Kˣ) : K)) ^ k = 1 := fun k => by
    rw [← mul_pow, hs, one_pow]
  have e18 : (s : K) ^ 18 * ((((s ^ 3) ^ 6)⁻¹ : Kˣ) : K) = 1 := by
    rw [← pow_mul, ← Units.val_pow_eq_pow_val, unit_mul_inv]
  constructor
  · linear_combination ((s : K) ^ 18 * ((((s ^ 3) ^ 6)⁻¹ : Kˣ) : K)) * e 6 + e18
  · linear_combination e 9

end QOU.StandardModel.ColourSingletFraming
