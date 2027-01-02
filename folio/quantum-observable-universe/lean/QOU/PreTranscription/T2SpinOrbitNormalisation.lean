import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring
import QOU.PreTranscription.T2VacuumAetherHypothesisStrata

set_option autoImplicit false

/-!
# The spin-orbit radial normalisation over the vacuum ring and its quadratic extension

`k` is a commutative ring, `δ : k`, and `k_q = AetherExt k δ = k[x]/(x² - δx + 1)`.  The corpus
operator is `𝒟 = q⁻¹ D + (1 - q⁻¹) M Γ`, with `Γ² = 1`, `D` odd and the lift `M` even.

* §1: neither `q - 1` nor `q⁻²(q - 1)` lies in `k`, and no common rescaling repairs both
  coefficients of `𝒟²`.  A linear lift `λ W` gives a coefficient `λ (q - 1)` in `k` exactly when
  `λ` is a `k`-multiple of `1 - q⁻¹`.
* §2: `𝒟²`, the rescaled square, the commutator `[𝒟, W]`, and the deck-symmetrised square.
* §3: an explicit model over every nontrivial `k` in which the constant of the lift is free and the
  lift need not be a polynomial in the well.
* §4: the quarter in clause (d) exists in `k_q` exactly when `4` is a unit of `k`.
-/

namespace QOU.PreTranscription.T2SpinOrbitNormalisation

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt

/-! ## 1. The coefficients in `k_q` -/

section Coefficients

variable {k : Type*} [CommRing k] (δ : k)

/-- The kinetic coefficient `q - 1`. -/
def kin : AetherExt k δ := qRoot δ - 1

/-- The raw coefficient `q⁻²(q - 1)`. -/
def raw : AetherExt k δ := qiRoot δ * qiRoot δ * (qRoot δ - 1)

/-- The element `x` of `k_q` comes from the vacuum ring `k`. -/
def InVacuum {δ : k} (x : AetherExt k δ) : Prop := ∃ c : k, ofBase k δ c = x

theorem inVacuum_iff {δ : k} (x : AetherExt k δ) : InVacuum x ↔ x.snd = 0 := by
  constructor
  · rintro ⟨c, rfl⟩; rfl
  · intro h; exact ⟨x.fst, by ext <;> simp [ofBase, h]⟩

/-- `q⁻²(q - 1) = (1 + δ - δ²) + (δ - 1) q`. -/
theorem raw_coordinates : raw δ = ⟨1 + δ - δ ^ 2, δ - 1⟩ := by
  ext <;> simp [raw, qRoot, qiRoot] <;> ring

/-- The raw and kinetic coefficients agree exactly at the classical value `δ = 2`. -/
theorem raw_eq_kin_iff : raw δ = kin δ ↔ δ = 2 := by
  rw [raw_coordinates]
  constructor
  · intro h
    have h2 := congrArg AetherExt.snd h
    simp [kin, qRoot] at h2
    linear_combination h2
  · rintro rfl
    ext <;> simp [kin, qRoot] <;> ring

/-- A `k`-multiple `c (q - 1)` lies in `k` only for `c = 0`. -/
theorem kin_inVacuum_iff (c : k) : InVacuum (ofBase k δ c * kin δ) ↔ c = 0 := by
  rw [inVacuum_iff]; simp [kin, qRoot, ofBase]

/-- A `k`-multiple `c q⁻²(q - 1)` lies in `k` exactly when `c (δ - 1) = 0`. -/
theorem raw_inVacuum_iff (c : k) : InVacuum (ofBase k δ c * raw δ) ↔ c * (δ - 1) = 0 := by
  rw [inVacuum_iff, raw_coordinates]; simp [ofBase]

/-- **No common normalisation.** If a factor `s` puts both the kinetic weight `q⁻²` and the cross
weight `q⁻²(q - 1)` of `𝒟²` in `k`, then `s = 0`. -/
theorem no_common_normalisation (s : AetherExt k δ)
    (hK : InVacuum (s * (qiRoot δ * qiRoot δ))) (hC : InVacuum (s * raw δ)) : s = 0 := by
  obtain ⟨c, hc⟩ := hK
  have hq : qRoot δ * qiRoot δ = 1 := by ext <;> simp [qRoot, qiRoot]
  have h1 : s * raw δ = ofBase k δ c * kin δ := by rw [hc]; unfold raw kin; ring
  rw [h1, kin_inVacuum_iff] at hC
  rw [hC, map_zero] at hc
  linear_combination (-(qRoot δ * qRoot δ)) * hc - s * (qRoot δ * qiRoot δ + 1) * hq

/-- **Classification.** The kinetic-normalised coefficient `λ (q - 1)` of the lift `λ W` lies in `k`
exactly when `λ = v (1 - q⁻¹)` with `v` in `k`; the coefficient is then `v (δ - 2)`. -/
theorem lift_inVacuum_iff (l : AetherExt k δ) :
    InVacuum (l * kin δ) ↔ ∃ v : k, l = ofBase k δ v * (1 - qiRoot δ) := by
  rw [inVacuum_iff]
  constructor
  · intro h
    refine ⟨l.snd, ?_⟩
    simp only [kin, qRoot, mul_snd, sub_fst, sub_snd, one_fst, one_snd] at h
    ext
    · simp only [ofBase, qiRoot, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, mul_fst,
        sub_fst, sub_snd, one_fst, one_snd]
      linear_combination h
    · simp [ofBase, qiRoot]
  · rintro ⟨v, rfl⟩
    simp [kin, qRoot, qiRoot, ofBase]; ring

theorem lift_value (v : k) :
    ofBase k δ v * (1 - qiRoot δ) * kin δ = ofBase k δ (v * (δ - 2)) := by
  ext <;> simp [kin, qRoot, qiRoot, ofBase] <;> ring

/-- Deck conjugates: `q - 1 ↦ -q⁻¹(q - 1)`. Both coefficients have norm `2 - δ`; their traces are
`δ - 2` and `(2 - δ)(1 + δ)`. -/
theorem deck_norm_trace :
    deck k δ (kin δ) = -(qiRoot δ * kin δ) ∧
    kin δ * deck k δ (kin δ) = ofBase k δ (2 - δ) ∧
    raw δ * deck k δ (raw δ) = ofBase k δ (2 - δ) ∧
    kin δ + deck k δ (kin δ) = ofBase k δ (δ - 2) ∧
    raw δ + deck k δ (raw δ) = ofBase k δ ((2 - δ) * (1 + δ)) := by
  rw [raw_coordinates]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
    ext <;> simp [kin, qRoot, qiRoot, ofBase, deck] <;> ring

/-- The other parity: `q - 1` changes sign under the deck involution iff `δ = 2`, and `q⁻²(q - 1)`
does iff `(2 - δ)(1 + δ) = 0`. -/
theorem deck_odd_iff :
    (deck k δ (kin δ) = -kin δ ↔ δ = 2) ∧
    (deck k δ (raw δ) = -raw δ ↔ (2 - δ) * (1 + δ) = 0) := by
  obtain ⟨-, -, -, h4, h5⟩ := deck_norm_trace δ
  have inj : ∀ c : k, ofBase k δ c = 0 ↔ c = 0 := fun c =>
    ⟨fun h => congrArg AetherExt.fst h, fun h => by rw [h, map_zero]⟩
  constructor
  · rw [eq_neg_iff_add_eq_zero, add_comm, h4, inj, sub_eq_zero]
  · rw [eq_neg_iff_add_eq_zero, add_comm, h5, inj]

/-- The deck-odd coefficient `h = q - q⁻¹` is the value of the lift constant `1 + q⁻¹`. -/
theorem odd_lift_value : (1 + qiRoot δ) * kin δ = qRoot δ - qiRoot δ := by
  ext <;> simp [kin, qRoot, qiRoot]; ring

/-- **Clause (d).** `4 ν = -(q - 1)` is solvable in `k_q` iff `4` is invertible in `k`; the same
holds for `4 ν = -q⁻²(q - 1)`. A solution never lies in `k` unless `k` is trivial. -/
theorem thomas_solvable_iff :
    ((∃ ν : AetherExt k δ, ofBase k δ 4 * ν = -kin δ) ↔ ∃ a : k, 4 * a = 1) ∧
    ((∃ ν : AetherExt k δ, ofBase k δ 4 * ν = -raw δ) ↔ ∃ a : k, 4 * a = 1) ∧
    (∀ ν : AetherExt k δ, ofBase k δ 4 * ν = -kin δ → InVacuum ν → (1 : k) = 0) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨ν, h⟩
    have h1 := congrArg AetherExt.fst h
    simp [kin, qRoot, ofBase] at h1
    exact ⟨ν.fst, h1⟩
  · rintro ⟨a, ha⟩
    refine ⟨-(ofBase k δ a * kin δ), ?_⟩
    have : ofBase k δ 4 * ofBase k δ a = 1 := by rw [← map_mul, ha, map_one]
    linear_combination (-kin δ) * this
  · rintro ⟨ν, h⟩
    rw [raw_coordinates] at h
    have h1 := congrArg AetherExt.fst h
    have h2 := congrArg AetherExt.snd h
    simp [ofBase] at h1 h2
    exact ⟨-ν.fst - δ * ν.snd, by linear_combination -h1 - δ * h2⟩
  · rintro ⟨a, ha⟩
    refine ⟨-(ofBase k δ a * raw δ), ?_⟩
    have : ofBase k δ 4 * ofBase k δ a = 1 := by rw [← map_mul, ha, map_one]
    linear_combination (-raw δ) * this
  · intro ν h hν
    have h2 := congrArg AetherExt.snd h
    simp [kin, qRoot, ofBase, (inVacuum_iff ν).1 hν] at h2
    exact h2

end Coefficients

/-! ## 2. The operator -/

section Operator

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E] {D Γ M W : E}

/-- `a D + b M Γ`; the corpus operator has `a = q⁻¹`, `b = 1 - q⁻¹`. -/
def op (a b : R) (D M Γ : E) : E := a • D + b • (M * Γ)

/-- Product of two operators with the same `D`, `M`, `Γ`. -/
theorem op_mul (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (hM : M * Γ = Γ * M) (a b a' b' : R) :
    op a b D M Γ * op a' b' D M Γ =
      (a * a') • (D * D) + (a * b') • (D * M * Γ) - (b * a') • (M * D * Γ)
        + (b * b') • (M * M) := by
  have h1 : M * Γ * D = -(M * D * Γ) := by
    rw [mul_assoc, mul_assoc, hD, mul_neg, neg_neg]
  have h2 : M * Γ * (M * Γ) = M * M := by
    calc M * Γ * (M * Γ) = M * (Γ * M) * Γ := by simp only [mul_assoc]
      _ = M * M * (Γ * Γ) := by rw [← hM]; simp only [mul_assoc]
      _ = M * M := by rw [hΓ, mul_one]
  have h3 : D * (M * Γ) = D * M * Γ := (mul_assoc _ _ _).symm
  simp only [op, add_mul, mul_add, smul_mul_smul_comm, h1, h2, h3, smul_neg]
  abel

/-- **Raw and kinetic are one operator and its multiple by the unit `q`.** With `M = l W`, `𝒟²` has
the raw source `l q⁻²(q - 1)` and `(q 𝒟)²` has the kinetic source `l (q - 1)`. -/
theorem raw_and_kinetic (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (hW : W * Γ = Γ * W)
    (q qi l : R) (hq : q * qi = 1) :
    op qi (1 - qi) D (l • W) Γ * op qi (1 - qi) D (l • W) Γ =
      (qi * qi) • (D * D) + (l * (qi * qi * (q - 1))) • ((D * W - W * D) * Γ)
        + (l * (1 - qi)) ^ 2 • (W * W) ∧
    (q • op qi (1 - qi) D (l • W) Γ) * (q • op qi (1 - qi) D (l • W) Γ) =
      D * D + (l * (q - 1)) • ((D * W - W * D) * Γ) + (l * (q - 1)) ^ 2 • (W * W) := by
  have hM : (l • W) * Γ = Γ * (l • W) := by rw [smul_mul_assoc, hW, mul_smul_comm]
  have e : q • op qi (1 - qi) D (l • W) Γ = op 1 (q - 1) D (l • W) Γ := by
    simp only [op, smul_add, smul_smul]
    rw [hq, show q * (1 - qi) = q - 1 by linear_combination -hq]
  constructor
  · rw [op_mul hΓ hD hM, sub_mul (D * W) (W * D) Γ]
    simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
    linear_combination (norm := module) (-(l * qi) * hq) • (D * W * Γ) + ((l * qi) * hq) • (W * D * Γ)
  · rw [e, op_mul hΓ hD hM, sub_mul (D * W) (W * D) Γ]
    simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
    module

/-- Rescaling by a unit does not change which elements commute with the operator, so the
first-order calculus `a ↦ [𝒟, a]` cannot see the difference between the two readings. -/
theorem calculus_blind (u : Rˣ) (X a : E) :
    ((u : R) • X) * a = a * ((u : R) • X) ↔ X * a = a * X := by
  rw [smul_mul_assoc, mul_smul_comm]
  constructor
  · intro h
    have := congrArg (fun y => ((u⁻¹ : Rˣ) : R) • y) h
    simpa [smul_smul] using this
  · intro h; rw [h]

/-- **A reading that ignores the overall unit is the kinetic one.** `f` takes the kinetic and cross
weights of a square, is unchanged when the operator is multiplied by a unit, and returns the cross
weight when the kinetic weight is `1`. -/
theorem unit_invariant_reading (f : R → R → R)
    (hinv : ∀ (u : Rˣ) (a c : R), f (u * u * a) (u * u * c) = f a c)
    (hone : ∀ c, f 1 c = c) (q qi l : R) (hq : q * qi = 1) :
    f (qi * qi) (l * (qi * qi * (q - 1))) = l * (q - 1) := by
  have h := hinv ⟨q, qi, hq, by rw [mul_comm]; exact hq⟩ (qi * qi) (l * (qi * qi * (q - 1)))
  rw [← h, ← hone (l * (q - 1))]
  congr 1
  · linear_combination (q * qi + 1) * hq
  · change q * q * (l * (qi * qi * (q - 1))) = _
    linear_combination (l * (q - 1)) * (q * qi + 1) * hq

/-- **The commutator normalisation.** `[𝒟, W] = q⁻¹ [D, W]`. If `l (1 - q⁻¹) = 1`, the source of
`𝒟²` is exactly `[𝒟, W] Γ`; the kinetic coefficient is then `q`, and `2 - q - q⁻¹` is a unit. -/
theorem commutator_normalisation (hW : W * Γ = Γ * W) (q qi l : R) (hq : q * qi = 1) :
    op qi (1 - qi) D (l • W) Γ * W - W * op qi (1 - qi) D (l • W) Γ = qi • (D * W - W * D) ∧
    (l * (1 - qi) = 1 →
      (l * (qi * qi * (q - 1))) • ((D * W - W * D) * Γ) = qi • (D * W - W * D) * Γ ∧
      l * (q - 1) = q ∧ IsUnit (2 - (q + qi))) := by
  constructor
  · have h : W * Γ * W = W * (W * Γ) := by rw [mul_assoc, ← hW]
    simp only [op, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, h, smul_sub]
    abel
  · intro hl
    have hk : l * (q - 1) = q := by linear_combination q * hl + l * hq
    refine ⟨?_, hk, ?_⟩
    · rw [smul_mul_assoc]
      congr 1
      linear_combination (qi * qi) * hk + qi * hq
    · have h1 : IsUnit (1 - qi) := ⟨⟨1 - qi, l, by rw [mul_comm]; exact hl, hl⟩, rfl⟩
      have h2 : IsUnit (q : R) := ⟨⟨q, qi, hq, by rw [mul_comm]; exact hq⟩, rfl⟩
      have h3 : 2 - (q + qi) = -(q * ((1 - qi) * (1 - qi))) := by
        linear_combination (qi - 2) * hq
      rw [h3]
      exact (h2.mul (h1.mul h1)).neg

/-- **The deck-symmetrised square, even lift.** `σ` is an involution of the scalars with `σ q = q⁻¹`,
and `β` a `σ`-semilinear ring map fixing `D`, `Γ` and `M`. Every coefficient of
`𝒟 β(𝒟) + β(𝒟) 𝒟` is a polynomial in `δ = q + q⁻¹`: the source has coefficient `δ - 2`. -/
theorem symmetrised_square_even (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (hM : M * Γ = Γ * M)
    (σ : R →+* R) (β : E →+* E) (hβ : ∀ (c : R) (x : E), β (c • x) = σ c • β x)
    (hβD : β D = D) (hβΓ : β Γ = Γ) (hβM : β M = M)
    (q qi : R) (hq : q * qi = 1) (hσ : σ qi = q) :
    op qi (1 - qi) D M Γ * β (op qi (1 - qi) D M Γ)
        + β (op qi (1 - qi) D M Γ) * op qi (1 - qi) D M Γ =
      (2 : R) • (D * D) + (q + qi - 2) • ((D * M - M * D) * Γ)
        + (2 * (2 - (q + qi))) • (M * M) := by
  have e : β (op qi (1 - qi) D M Γ) = op q (1 - q) D M Γ := by
    simp only [op, map_add, hβ, map_mul, hβD, hβΓ, hβM, map_sub, map_one, hσ]
  rw [e, op_mul hΓ hD hM, op_mul hΓ hD hM, sub_mul (D * M) (M * D) Γ]
  linear_combination (norm := module) (2 * hq) • (D * D) - (2 * hq) • (D * M * Γ)
    + (2 * hq) • (M * D * Γ) + (2 * hq) • (M * M)

/-- **The deck-symmetrised square, odd lift.** If instead `β M = -M`, the source has coefficient
`h = q - q⁻¹`. -/
theorem symmetrised_square_odd (hΓ : Γ * Γ = 1) (hD : D * Γ = -(Γ * D)) (hM : M * Γ = Γ * M)
    (σ : R →+* R) (β : E →+* E) (hβ : ∀ (c : R) (x : E), β (c • x) = σ c • β x)
    (hβD : β D = D) (hβΓ : β Γ = Γ) (hβM : β M = -M)
    (q qi : R) (hq : q * qi = 1) (hσ : σ qi = q) :
    op qi (1 - qi) D M Γ * β (op qi (1 - qi) D M Γ)
        + β (op qi (1 - qi) D M Γ) * op qi (1 - qi) D M Γ =
      (2 : R) • (D * D) + (q - qi) • ((D * M - M * D) * Γ)
        + (2 * (q + qi - 2)) • (M * M) := by
  have e : β (op qi (1 - qi) D M Γ) = op q (q - 1) D M Γ := by
    simp only [op, map_add, hβ, map_mul, hβD, hβΓ, hβM, map_sub, map_one, hσ]
    rw [neg_mul]; module
  rw [e, op_mul hΓ hD hM, op_mul hΓ hD hM, sub_mul (D * M) (M * D) Γ]
  linear_combination (norm := module) (2 * hq) • (D * D) - (2 * hq) • (M * M)

end Operator

/-! ## 3. An explicit model -/

/-- Operators on two chirality components, `⟨a, b, c, d⟩` sending `(x, y)` to
`(a x + b y, c x + d y)`. -/
@[ext]
structure Op2 (S : Type*) where
  a : S
  b : S
  c : S
  d : S

namespace Op2

variable {S : Type*} [CommRing S]

instance : Zero (Op2 S) := ⟨⟨0, 0, 0, 0⟩⟩
instance : One (Op2 S) := ⟨⟨1, 0, 0, 1⟩⟩
instance : Add (Op2 S) := ⟨fun u v => ⟨u.a + v.a, u.b + v.b, u.c + v.c, u.d + v.d⟩⟩
instance : Neg (Op2 S) := ⟨fun u => ⟨-u.a, -u.b, -u.c, -u.d⟩⟩
instance : Mul (Op2 S) := ⟨fun u v => ⟨u.a * v.a + u.b * v.c, u.a * v.b + u.b * v.d,
  u.c * v.a + u.d * v.c, u.c * v.b + u.d * v.d⟩⟩

@[simp] lemma zero_a : (0 : Op2 S).a = 0 := rfl
@[simp] lemma zero_b : (0 : Op2 S).b = 0 := rfl
@[simp] lemma zero_c : (0 : Op2 S).c = 0 := rfl
@[simp] lemma zero_d : (0 : Op2 S).d = 0 := rfl
@[simp] lemma one_a : (1 : Op2 S).a = 1 := rfl
@[simp] lemma one_b : (1 : Op2 S).b = 0 := rfl
@[simp] lemma one_c : (1 : Op2 S).c = 0 := rfl
@[simp] lemma one_d : (1 : Op2 S).d = 1 := rfl
@[simp] lemma add_a (u v : Op2 S) : (u + v).a = u.a + v.a := rfl
@[simp] lemma add_b (u v : Op2 S) : (u + v).b = u.b + v.b := rfl
@[simp] lemma add_c (u v : Op2 S) : (u + v).c = u.c + v.c := rfl
@[simp] lemma add_d (u v : Op2 S) : (u + v).d = u.d + v.d := rfl
@[simp] lemma neg_a (u : Op2 S) : (-u).a = -u.a := rfl
@[simp] lemma neg_b (u : Op2 S) : (-u).b = -u.b := rfl
@[simp] lemma neg_c (u : Op2 S) : (-u).c = -u.c := rfl
@[simp] lemma neg_d (u : Op2 S) : (-u).d = -u.d := rfl
@[simp] lemma mul_a (u v : Op2 S) : (u * v).a = u.a * v.a + u.b * v.c := rfl
@[simp] lemma mul_b (u v : Op2 S) : (u * v).b = u.a * v.b + u.b * v.d := rfl
@[simp] lemma mul_c (u v : Op2 S) : (u * v).c = u.c * v.a + u.d * v.c := rfl
@[simp] lemma mul_d (u v : Op2 S) : (u * v).d = u.c * v.b + u.d * v.d := rfl

instance : Ring (Op2 S) where
  add_assoc _ _ _ := by ext <;> simp [add_assoc]
  zero_add _ := by ext <;> simp
  add_zero _ := by ext <;> simp
  add_comm _ _ := by ext <;> simp [add_comm]
  neg_add_cancel _ := by ext <;> simp
  nsmul := nsmulRec
  zsmul := zsmulRec
  left_distrib _ _ _ := by ext <;> simp <;> ring
  right_distrib _ _ _ := by ext <;> simp <;> ring
  zero_mul _ := by ext <;> simp
  mul_zero _ := by ext <;> simp
  mul_assoc _ _ _ := by ext <;> simp <;> ring
  one_mul _ := by ext <;> simp
  mul_one _ := by ext <;> simp

@[simp] lemma sub_a (u v : Op2 S) : (u - v).a = u.a - v.a := by simp [sub_eq_add_neg]
@[simp] lemma sub_b (u v : Op2 S) : (u - v).b = u.b - v.b := by simp [sub_eq_add_neg]
@[simp] lemma sub_c (u v : Op2 S) : (u - v).c = u.c - v.c := by simp [sub_eq_add_neg]
@[simp] lemma sub_d (u v : Op2 S) : (u - v).d = u.d - v.d := by simp [sub_eq_add_neg]

/-- Scalars act diagonally. -/
def scalar : S →+* Op2 S where
  toFun s := ⟨s, 0, 0, s⟩
  map_one' := rfl
  map_zero' := rfl
  map_mul' _ _ := by ext <;> simp
  map_add' _ _ := by ext <;> simp

instance : Algebra S (Op2 S) :=
  scalar.toAlgebra' fun s x => by ext <;> simp [scalar, mul_comm]

lemma smul_eq (s : S) (x : Op2 S) : s • x = ⟨s * x.a, s * x.b, s * x.c, s * x.d⟩ := by
  rw [Algebra.smul_def]
  change scalar s * x = _
  ext <;> simp [scalar]

/-- A ring map of the scalars, applied to each entry. -/
def mapHom (σ : S →+* S) : Op2 S →+* Op2 S where
  toFun u := ⟨σ u.a, σ u.b, σ u.c, σ u.d⟩
  map_one' := by ext <;> simp
  map_zero' := by ext <;> simp
  map_mul' _ _ := by ext <;> simp
  map_add' _ _ := by ext <;> simp

/-- Chirality. -/
def gam : Op2 S := ⟨1, 0, 0, -1⟩
/-- The odd operator exchanging the two components. -/
def dir : Op2 S := ⟨0, 1, 1, 0⟩
/-- The well with value `e` on the first component. -/
def well (e : S) : Op2 S := ⟨e, 0, 0, 0⟩

end Op2

open Op2

/-- The stated conditions on `(D, Γ, W)`: `Γ² = 1`, `D` odd, `W` even, `[D, W]` commutes with `W`,
and a `σ`-semilinear ring map fixes all three. -/
def Conditions {S E : Type*} [CommRing S] [Ring E] [Algebra S E] (σ : S →+* S) (D Γ W : E) : Prop :=
  Γ * Γ = 1 ∧ D * Γ = -(Γ * D) ∧ W * Γ = Γ * W ∧
    (D * W - W * D) * W = W * (D * W - W * D) ∧
    ∃ β : E →+* E, (∀ (c : S) (x : E), β (c • x) = σ c • β x) ∧ β D = D ∧ β Γ = Γ ∧ β W = W

/-- The model satisfies every condition when `e² = 0` and `σ e = e`. -/
theorem model_conditions {S : Type*} [CommRing S] (σ : S →+* S) (e : S) (he : e * e = 0)
    (hσ : σ e = e) : Conditions σ (dir : Op2 S) gam (well e) := by
  refine ⟨?_, ?_, ?_, ?_, mapHom σ, ?_, ?_, ?_, ?_⟩
  · ext <;> simp [gam]
  · ext <;> simp [gam, dir]
  · ext <;> simp [gam, well]
  · ext <;> simp [dir, well, he]
  · intro c x; rw [smul_eq, smul_eq]; ext <;> simp [mapHom]
  · ext <;> simp [mapHom, dir]
  · ext <;> simp [mapHom, gam]
  · ext <;> simp [mapHom, well, hσ]

theorem well_pow {S : Type*} [CommRing S] (e : S) :
    ∀ n : ℕ, (well e : Op2 S) ^ (n + 1) = well (e ^ (n + 1))
  | 0 => by simp
  | n + 1 => by
      rw [pow_succ, well_pow e n]
      ext <;> simp [well, pow_succ]

/-- The two diagonal entries of `p(W)` agree up to a multiple of `e`. -/
theorem poly_entries {S : Type*} [CommRing S] (e : S) (p : Polynomial S) :
    ∃ y : S, (Polynomial.aeval (well e : Op2 S) p).a
      = (Polynomial.aeval (well e : Op2 S) p).d + e * y := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr =>
    obtain ⟨y, hy⟩ := hp
    obtain ⟨z, hz⟩ := hr
    refine ⟨y + z, ?_⟩
    rw [map_add, add_a, add_d, hy, hz]; ring
  | monomial n c =>
    rw [Polynomial.aeval_monomial, ← Algebra.smul_def, smul_eq]
    rcases n with _ | n
    · exact ⟨0, by simp⟩
    · refine ⟨c * e ^ n, ?_⟩
      rw [well_pow]
      simp only [well]; ring

/-- The projection to the first component is not a polynomial in the well when `e² = 0 ≠ e`. -/
theorem well_one_not_poly {S : Type*} [CommRing S] (e : S) (he : e * e = 0) (h0 : e ≠ 0)
    (p : Polynomial S) : Polynomial.aeval (well e : Op2 S) p ≠ well 1 := by
  intro h
  obtain ⟨y, hy⟩ := poly_entries e p
  rw [h] at hy
  simp only [well] at hy
  exact h0 (by linear_combination e * hy + y * he)

/-- The projection to the first component is even, commutes with the well, is fixed by the
entrywise map, and has a source with an entry equal to `1`. -/
theorem well_one_facts {S : Type*} [CommRing S] (σ : S →+* S) (e : S) :
    (well 1 : Op2 S) * gam = gam * well 1 ∧ (well 1 : Op2 S) * well e = well e * well 1 ∧
    mapHom σ (well 1) = well 1 ∧
    (((dir : Op2 S) * well 1 - well 1 * dir) * gam = 0 → (1 : S) = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> simp [well, gam]
  · ext <;> simp [well]
  · ext <;> simp [mapHom, well]
  · intro h
    have h1 := congrArg Op2.c h
    simpa [dir, well, gam] using h1

/-- An even, deck-fixed lift that commutes with the well, has a source, and is not a polynomial in
the well. -/
theorem lift_not_poly {S : Type*} [CommRing S] (σ : S →+* S) (e : S) (he : e * e = 0)
    (h0 : e ≠ 0) : ∃ M : Op2 S, M * gam = gam * M ∧ M * well e = well e * M ∧ mapHom σ M = M ∧
      (dir * M - M * dir) * gam ≠ 0 ∧
      ∀ p : Polynomial S, Polynomial.aeval (well e) p ≠ M := by
  obtain ⟨m1, m2, m3, m4⟩ := well_one_facts σ e
  exact ⟨well 1, m1, m2, m3, fun h => h0 (by linear_combination e * m4 h),
    well_one_not_poly e he h0⟩

/-- The vacuum ring of the model: `k[ε]`, with loop value `δ`. -/
abbrev modelRing (k : Type*) [CommRing k] (δ : k) : Type _ :=
  AetherExt (DualNumber k) (algebraMap k (DualNumber k) δ)

/-- The square-zero element `ε` in the quadratic extension of `k[ε]`. -/
def eps (k : Type*) [CommRing k] (δ : k) : modelRing k δ := ofBase _ _ DualNumber.eps

theorem eps_mul_eps {k : Type*} [CommRing k] (δ : k) : eps k δ * eps k δ = 0 := by
  unfold eps; rw [← map_mul, DualNumber.eps_mul_eps, map_zero]

theorem eps_ne_zero {k : Type*} [CommRing k] [Nontrivial k] (δ : k) : eps k δ ≠ 0 := by
  intro h
  have h1 := congrArg (fun x => (AetherExt.fst x).snd) h
  simp [eps, ofBase] at h1

/-- A constant of `k` in the quadratic extension of `k[ε]`. -/
def const {k : Type*} [CommRing k] (δ c : k) : modelRing k δ :=
  ofBase _ _ (algebraMap k (DualNumber k) c)

/-- The deck involution of the model's quadratic extension. -/
def bar (k : Type*) [CommRing k] (δ : k) : modelRing k δ →+* modelRing k δ :=
  deck (DualNumber k) (algebraMap k (DualNumber k) δ)

theorem bar_eps {k : Type*} [CommRing k] (δ : k) : bar k δ (eps k δ) = eps k δ := by
  ext <;> simp [eps, bar, deck, ofBase]

/-- The kinetic coefficient `q - 1` in the model. -/
def modelKin {k : Type*} [CommRing k] (δ : k) : modelRing k δ :=
  kin (algebraMap k (DualNumber k) δ)

/-- The `l·s` source `x [D, W] Γ` of the model. -/
def source {k : Type*} [CommRing k] (δ : k) (x : modelRing k δ) : Op2 (modelRing k δ) :=
  x • ((dir * well (eps k δ) - well (eps k δ) * dir) * gam)

/-- **Clause (c) is independent.** Over every `k` and `δ`: the model satisfies the conditions for the
deck involution, and for constants `l, m` in `k` the kinetic sources of the lifts `l W` and `m W`
agree only if `l = m`. If `k` is nontrivial there is also a lift `M`, even, commuting with `W`, fixed
by the deck involution and with nonzero source, that is not a polynomial in `W`. -/
theorem lift_independent {k : Type*} [CommRing k] (δ : k) :
    Conditions (bar k δ) (dir : Op2 (modelRing k δ)) gam (well (eps k δ)) ∧
    (∀ l m : k, source δ (const δ l * modelKin δ) = source δ (const δ m * modelKin δ) → l = m) ∧
    (Nontrivial k → ∃ M : Op2 (modelRing k δ),
      M * gam = gam * M ∧ M * well (eps k δ) = well (eps k δ) * M ∧ mapHom (bar k δ) M = M ∧
      (dir * M - M * dir) * gam ≠ 0 ∧
      ∀ p : Polynomial (modelRing k δ), Polynomial.aeval (well (eps k δ)) p ≠ M) := by
  refine ⟨model_conditions _ _ (eps_mul_eps δ) (bar_eps δ), ?_, ?_⟩
  · intro l m h
    rw [source, source, smul_eq, smul_eq] at h
    have h1 := congrArg (fun x => (AetherExt.snd (Op2.c x)).snd) h
    have hof : ∀ c, ofBase (DualNumber k) (algebraMap k (DualNumber k) δ) c = ⟨c, 0⟩ :=
      fun _ => rfl
    simp [dir, well, gam, eps, const, modelKin, kin, qRoot, hof,
      -TrivSqZeroExt.algebraMap_eq_inl] at h1
    simpa [TrivSqZeroExt.algebraMap_eq_inl] using h1
  · intro hk
    exact lift_not_poly (bar k δ) (eps k δ) (eps_mul_eps δ) (eps_ne_zero δ)

end QOU.PreTranscription.T2SpinOrbitNormalisation

