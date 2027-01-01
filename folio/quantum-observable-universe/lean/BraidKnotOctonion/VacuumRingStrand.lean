import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import MathlibExt.BilinearFormHopf
import Mathlib.Algebra.Algebra.Basic
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.LinearAlgebra.Basis.Prod
import Mathlib.RingTheory.Finiteness.Prod

/-!
# The fundamental strand over the vacuum ring is the quadratic extension

`K` is a commutative ring, `δ : K`, and `A = AetherExt K δ = K[x]/(x² − δx + 1)` with root `q` and
conjugation `x ↦ x̄` (`deck`, `q ↔ q⁻¹`). `A` is taken as a `K`-module of rank two, with the form
`cup x y =` the coefficient of `q` in `(1 + q) x ȳ`. No root of `x² − δx + 1` in `K` is used.

* `cup_basis`, `cup_loop`, `cup_det`: in the basis `1, q` the form has entries `1, -1, 1 + δ, 1`. Its
  determinant is `δ + 2` and its loop value is `-δ`.
* `cup_flip`: exchanging the two strands is multiplication by `-q⁻¹`. So `q` is an operator of
  the strand here, not a scalar.
* `cup_norm_one`, `cup_qRoot`: every `u` with `u ū = 1` preserves the form, and `q` is one.
* `standard_form`: over `A` the form is `(1 + q) / (q − q⁻¹)` times the standard form
  `x₀ y₁ − q⁻¹ x₁ y₀` in the coordinates `(x, x̄)`, written without division.
* `dualForm`, `vacuumHopf`: if `δ + 2` is a unit then the form is perfect, and the Hopf algebra
  that preserves it is defined over `K`.
* `loop_iff`, `loop_plus`, `loop_minus`: an arbitrary form with entries `a, b, c, d` has loop value
  `-δ` if and only if `(δ + 2)(ad − bc) = (b − c)²`; then `(δ − 2)(ad − bc) = (b + c)² − 4ad`.
* `exists_form_iff`: an invertible form with loop value `-δ` exists if and only if
  `(δ + 2) v` is a square for some unit `v`.
* `sub_two_mem_sq`: if such an invertible form is antisymmetric modulo an ideal `I`, then `δ − 2 ∈ I²`.
  `no_classical_limit`: so if `δ − 2` is neither a unit nor a zero divisor, as in `ℤ[δ, (δ + 2)⁻¹]`, no
  such form becomes antisymmetric at `δ = 2`.
* `unique_form`: an invertible form with loop value `-δ` that takes a unit value `a = E(e, e)` is
  `a · cup` on `e` and its image under `q`. So up to a scale there is one such form.
* `jordan_at_two`: at `δ = 2` the operator `q` is not the identity, but `(q − 1)² = 0`.
* `mirror_crossing`: a semilinear map that fixes the cup-cap `e` sends the crossing `q − e` to its inverse.
* `vacuum_ring_strand_every_item`: all of this in one statement.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.VacuumRingStrand

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt

variable {K : Type*} [CommRing K] {δ : K}

/-- `A` is an algebra over `K`. -/
instance : Algebra K (AetherExt K δ) := (ofBase K δ).toAlgebra

@[simp] theorem smul_fst (r : K) (x : AetherExt K δ) : (r • x).fst = r * x.fst := by
  rw [Algebra.smul_def]; change (ofBase K δ r * x).fst = _; simp [ofBase]

@[simp] theorem smul_snd (r : K) (x : AetherExt K δ) : (r • x).snd = r * x.snd := by
  rw [Algebra.smul_def]; change (ofBase K δ r * x).snd = _; simp [ofBase]

/-- The form: the coefficient of `q` in `(1 + q) x ȳ`. -/
def cup (x y : AetherExt K δ) : K := ((1 + qRoot δ) * (x * deck K δ y)).snd

/-- The form in coordinates. -/
theorem cup_eq (x y : AetherExt K δ) :
    cup x y = x.fst * y.fst - x.fst * y.snd + (1 + δ) * (x.snd * y.fst) + x.snd * y.snd := by
  simp [cup, qRoot, deck]; ring

/-- The entries of the form in the basis `1, q`. -/
theorem cup_basis : cup (1 : AetherExt K δ) 1 = 1 ∧ cup 1 (qRoot δ) = -1 ∧
    cup (qRoot δ) 1 = 1 + δ ∧ cup (qRoot δ) (qRoot δ) = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [cup_eq] <;> simp [qRoot]

/-- The determinant of the form is `δ + 2`. -/
theorem cup_det : cup (1 : AetherExt K δ) 1 * cup (qRoot δ) (qRoot δ) -
    cup 1 (qRoot δ) * cup (qRoot δ) 1 = δ + 2 := by
  obtain ⟨h1, h2, h3, h4⟩ := cup_basis (K := K) (δ := δ)
  rw [h1, h2, h3, h4]; ring

/-- The conjugation is an involution. -/
theorem deck_deck (x : AetherExt K δ) : deck K δ (deck K δ x) = x :=
  (aetherExt_defining_relations_and_deck δ 0 x).2.2.2.2.1

/-- **Elements of norm one preserve the form.** -/
theorem cup_norm_one (u x y : AetherExt K δ) (hu : u * deck K δ u = 1) :
    cup (u * x) (u * y) = cup x y := by
  have h : u * x * deck K δ (u * y) = x * deck K δ y := by
    rw [map_mul]; linear_combination (x * deck K δ y) * hu
  rw [cup, h, cup]

/-- `q` preserves the form. -/
theorem cup_qRoot (x y : AetherExt K δ) : cup (qRoot δ * x) (qRoot δ * y) = cup x y := by
  refine cup_norm_one _ _ _ ?_
  obtain ⟨-, h2, -, -, -, -, h7, -⟩ := aetherExt_defining_relations_and_deck δ (0 : K) (0 : AetherExt K δ)
  rw [h7, h2]

/-- **Exchanging the two strands is multiplication by `-q⁻¹`.** -/
theorem cup_flip (x y : AetherExt K δ) : cup y x = -cup (qiRoot δ * x) y := by
  rw [cup_eq, cup_eq]; simp [qiRoot]; ring

/-- **Over `A` the form is the standard form**, in the coordinates `(x, x̄)`. -/
theorem standard_form (x y : AetherExt K δ) :
    ofBase K δ (cup x y) * (qRoot δ - qiRoot δ) =
      (1 + qRoot δ) * (x * deck K δ y - qiRoot δ * (deck K δ x * y)) := by
  rw [cup_eq]; ext <;> simp [ofBase, qRoot, qiRoot, deck] <;> ring

/-! ### The Hopf algebra over the vacuum ring -/

/-- The form as a bilinear map. -/
def cupLin (δ : K) : AetherExt K δ →ₗ[K] AetherExt K δ →ₗ[K] K :=
  LinearMap.mk₂ K cup (fun x x' y => by simp only [cup_eq, add_fst, add_snd]; ring)
    (fun r x y => by simp only [cup_eq, smul_fst, smul_snd, smul_eq_mul]; ring)
    (fun x y y' => by simp only [cup_eq, add_fst, add_snd]; ring)
    (fun r x y => by simp only [cup_eq, smul_fst, smul_snd, smul_eq_mul]; ring)

@[simp] theorem cupLin_apply (x y : AetherExt K δ) : cupLin δ x y = cup x y := rfl

/-- **The form is perfect when `δ + 2` has an inverse `v`:** its dual element is
`v (1 ⊗ (1 + q) + q ⊗ (q − 1 − δ))`. -/
def dualForm (v : K) (hv : (δ + 2) * v = 1) : MathlibExt.BilinearFormHopf.DualForm K (AetherExt K δ) where
  E := cupLin δ
  n := 2
  a := ![1, qRoot δ]
  b := ![⟨v, v⟩, ⟨-(1 + δ) * v, v⟩]
  left x := by
    ext
    · simp [Fin.sum_univ_two, cup_eq, qRoot]; linear_combination x.fst * hv
    · simp [Fin.sum_univ_two, cup_eq, qRoot]; linear_combination x.snd * hv
  right x := by
    ext
    · simp [Fin.sum_univ_two, cup_eq, qRoot]; linear_combination x.fst * hv
    · simp [Fin.sum_univ_two, cup_eq, qRoot]; linear_combination x.snd * hv

/-- The coordinates `A ≃ K × K`. -/
def coords (δ : K) : AetherExt K δ ≃ₗ[K] K × K where
  toFun x := (x.fst, x.snd)
  invFun p := ⟨p.1, p.2⟩
  map_add' _ _ := rfl
  map_smul' r x := by simp
  left_inv _ := rfl
  right_inv _ := rfl

instance : Module.Free K (AetherExt K δ) := Module.Free.of_equiv (coords δ).symm
instance : Module.Finite K (AetherExt K δ) := Module.Finite.equiv (coords δ).symm

/-- **The Hopf algebra that preserves the form is defined over `K`.** -/
@[reducible] noncomputable def vacuumHopf (v : K) (hv : (δ + 2) * v = 1) : HopfAlgebra K (dualForm v hv).Alg :=
  (dualForm v hv).hopfAlgebra

/-- The loop, `∑ E(a_i, b_i)`, is `-δ`. -/
theorem cup_loop (v : K) (hv : (δ + 2) * v = 1) :
    ∑ i, (dualForm v hv).E ((dualForm v hv).a i) ((dualForm v hv).b i) = -δ := by
  change ∑ i : Fin 2, cup ((![1, qRoot δ] : Fin 2 → AetherExt K δ) i) ((![⟨v, v⟩, ⟨-(1 + δ) * v, v⟩] :
    Fin 2 → AetherExt K δ) i) = -δ
  simp [Fin.sum_univ_two, cup_eq, qRoot]; linear_combination -δ * hv

/-! ### Every form with this loop value -/

/-- **The loop value and the determinant.** For entries `a, b, c, d` the loop value is `-δ`, cleared of the
determinant, if and only if `(δ + 2)(ad − bc) = (b − c)²`. -/
theorem loop_iff (a b c d : K) : 2 * (a * d) - b ^ 2 - c ^ 2 = -δ * (a * d - b * c) ↔
    (δ + 2) * (a * d - b * c) = (b - c) ^ 2 :=
  ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩

/-- The other root of the discriminant: `(δ − 2)(ad − bc) = (b + c)² − 4ad`. -/
theorem loop_minus {a b c d : K} (h : 2 * (a * d) - b ^ 2 - c ^ 2 = -δ * (a * d - b * c)) :
    (δ - 2) * (a * d - b * c) = (b + c) ^ 2 - 4 * (a * d) := by linear_combination h

/-- **When a form exists.** -/
theorem exists_form_iff : (∃ a b c d : K, IsUnit (a * d - b * c) ∧
      2 * (a * d) - b ^ 2 - c ^ 2 = -δ * (a * d - b * c)) ↔
    ∃ v s : K, IsUnit v ∧ (δ + 2) * v = s ^ 2 := by
  constructor
  · rintro ⟨a, b, c, d, hu, h⟩
    exact ⟨_, b - c, hu, (loop_iff a b c d).mp h⟩
  · rintro ⟨v, s, hv, h⟩
    exact ⟨1, s, 0, v, by simpa using hv, by linear_combination h⟩

/-- **The classical point.** If the form is antisymmetric modulo `I`, then `δ − 2 ∈ I²`. -/
theorem sub_two_mem_sq (I : Ideal K) {a b c d : K} (hu : IsUnit (a * d - b * c))
    (h : 2 * (a * d) - b ^ 2 - c ^ 2 = -δ * (a * d - b * c))
    (ha : a ∈ I) (hd : d ∈ I) (hbc : b + c ∈ I) : δ - 2 ∈ I ^ 2 := by
  have h1 : (δ - 2) * (a * d - b * c) ∈ I ^ 2 := by
    rw [loop_minus h, sq I, sq (b + c)]
    exact Ideal.sub_mem _ (Ideal.mul_mem_mul hbc hbc) (Ideal.mul_mem_left _ _ (Ideal.mul_mem_mul ha hd))
  obtain ⟨w, hw⟩ := hu.exists_right_inv
  have h2 := Ideal.mul_mem_right w _ h1
  rwa [mul_assoc, hw, mul_one] at h2

/-- **No classical limit over the vacuum ring.** If `δ − 2` is neither a unit nor a zero divisor, no
invertible form over `K` with loop value `-δ` becomes antisymmetric at `δ = 2`. -/
theorem no_classical_limit (hn : ¬IsUnit (δ - 2)) (h0 : ∀ x : K, (δ - 2) * x = 0 → x = 0) {a b c d : K}
    (hu : IsUnit (a * d - b * c)) (h : 2 * (a * d) - b ^ 2 - c ^ 2 = -δ * (a * d - b * c)) :
    ¬(δ - 2 ∣ a ∧ δ - 2 ∣ d ∧ δ - 2 ∣ b + c) := fun ⟨ha, hd, hbc⟩ => by
  have h1 := sub_two_mem_sq _ hu h (Ideal.mem_span_singleton.mpr ha) (Ideal.mem_span_singleton.mpr hd)
    (Ideal.mem_span_singleton.mpr hbc)
  rw [Ideal.span_singleton_pow, Ideal.mem_span_singleton] at h1
  obtain ⟨r, hr⟩ := h1
  have h2 := h0 (1 - (δ - 2) * r) (by linear_combination hr)
  exact hn (IsUnit.of_mul_eq_one r (by linear_combination -h2))

/-- **There is one form up to scale.** Let the form with entries `a, b, c, d` have determinant with
inverse `w`, and loop value `-δ`. Then there is a vector `(x, y)`, the image of `(1, 0)` under `q`, such
that in the pair `(1, 0), (x, y)` the form is `a · cup`. If `δ + 2` and `a` are units then the pair is a
basis. -/
theorem unique_form {a b c d w : K} (hw : (a * d - b * c) * w = 1)
    (h : 2 * (a * d) - b ^ 2 - c ^ 2 = -δ * (a * d - b * c)) :
    ∃ x y : K, (∀ s t s' t' : K,
      a * ((s + t * x) * (s' + t' * x)) + b * ((s + t * x) * (t' * y)) + c * ((t * y) * (s' + t' * x)) +
        d * ((t * y) * (t' * y)) = a * cup (⟨s, t⟩ : AetherExt K δ) ⟨s', t'⟩) ∧
      (IsUnit (δ + 2) → IsUnit a → IsUnit y) := by
  have hl := (loop_iff a b c d).mp h
  refine ⟨-1 + b * (b - c) * w, -(b - c) * a * w, fun s t s' t' => ?_, fun h2 ha => ?_⟩
  · generalize hx : -1 + b * (b - c) * w = x
    generalize hy : -(b - c) * a * w = y
    have h1 : a * x + b * y = -a := by rw [← hx, ← hy]; ring
    have h3 : c * x + d * y = -b := by rw [← hx, ← hy]; linear_combination (-(b - c)) * hw
    have h4 : a * x + c * y = (1 + δ) * a := by
      rw [← hx, ← hy]; linear_combination (-(a * w)) * hl + (δ + 2) * a * hw
    have h5 : a * (x * x) + b * (x * y) + c * (y * x) + d * (y * y) = a := by
      linear_combination x * h1 + y * h3 - h1
    rw [cup_eq]
    linear_combination (s * t') * h1 + (t * s') * h4 + (t * t') * h5
  · have h6 : IsUnit ((b - c) ^ 2) := by rw [← hl]; exact h2.mul (IsUnit.of_mul_eq_one w hw)
    have h7 : IsUnit (b - c) := (isUnit_pow_iff two_ne_zero).mp h6
    exact (h7.neg.mul ha).mul (IsUnit.of_mul_eq_one (a * d - b * c) (by rw [mul_comm]; exact hw))

/-- **At `δ = 2`** the operator `q` of the strand is not the identity, but `(q − 1)² = 0`. -/
theorem jordan_at_two [Nontrivial K] :
    (qRoot (2 : K) - 1) ^ 2 = 0 ∧ qRoot (2 : K) ≠ 1 := by
  refine ⟨?_, fun h => zero_ne_one (congrArg AetherExt.fst h)⟩
  rw [sq]; ext <;> simp [qRoot]; ring

/-- The standard form with a root `q ∈ K`: it is antisymmetric at `q = 1`, and there `δ − 2` is
`q⁻¹ (q − 1)²`, a square up to a unit. -/
theorem standard_sub_two {q qi : K} (hq : q * qi = 1) : q + qi - 2 = qi * (q - 1) ^ 2 := by
  linear_combination (2 - q) * hq

/-! ### The crossing and the mirror -/

/-- **The mirror.** Let `e² = (q + q⁻¹) e`. If a ring map `φ` exchanges `q` and `q⁻¹` and fixes `e`, it
sends the crossing `q − e` to its inverse. -/
theorem mirror_crossing {B : Type*} [Ring B] (φ : B →+* B) {q qi e : B} (hq : q * qi = 1)
    (hqi : qi * q = 1) (hqe : q * e = e * q) (he : e * e = q * e + qi * e)
    (h1 : φ q = qi) (h2 : φ e = e) : (q - e) * φ (q - e) = 1 ∧ φ (q - e) * (q - e) = 1 := by
  have hie : qi * e = e * qi := by
    calc qi * e = qi * e * (q * qi) := by rw [hq, mul_one]
      _ = qi * (q * e) * qi := by rw [hqe]; simp only [mul_assoc]
      _ = e * qi := by rw [← mul_assoc qi, hqi, one_mul]
  rw [map_sub, h1, h2]
  constructor
  · rw [sub_mul, mul_sub, mul_sub, hq, he, ← hie]; abel
  · rw [sub_mul, mul_sub, mul_sub, hqi, he, ← hqe]; abel

/-! ### One statement -/

/-- **The strand of degree two over the vacuum ring is the quadratic extension.** Every item of
`prop:vacuum-ring-strand`, over any commutative ring. -/
theorem vacuum_ring_strand_every_item {B : Type*} [Ring B] :
    -- 1. the form, its entries and its determinant
    ((∀ x y : AetherExt K δ, cupLin δ x y = ((1 + qRoot δ) * (x * deck K δ y)).snd) ∧
      (cupLin δ 1 1 = 1 ∧ cupLin δ 1 (qRoot δ) = -1 ∧ cupLin δ (qRoot δ) 1 = 1 + δ ∧
        cupLin δ (qRoot δ) (qRoot δ) = 1) ∧
      cupLin δ 1 1 * cupLin δ (qRoot δ) (qRoot δ) - cupLin δ 1 (qRoot δ) * cupLin δ (qRoot δ) 1 = δ + 2) ∧
    -- 2. the root acts on the strand
    ((∀ u x y : AetherExt K δ, u * deck K δ u = 1 → cupLin δ (u * x) (u * y) = cupLin δ x y) ∧
      (∀ x y : AetherExt K δ, cupLin δ (qRoot δ * x) (qRoot δ * y) = cupLin δ x y) ∧
      ∀ x y : AetherExt K δ, cupLin δ y x = -cupLin δ (qiRoot δ * x) y) ∧
    -- 3. the standard form over the extension
    (∀ x y : AetherExt K δ, ofBase K δ (cupLin δ x y) * (qRoot δ - qiRoot δ) =
      (1 + qRoot δ) * (x * deck K δ y - qiRoot δ * (deck K δ x * y))) ∧
    -- 4. the dual element, the loop value and the Hopf algebra over the vacuum ring
    (IsUnit (δ + 2) → ∃ D : MathlibExt.BilinearFormHopf.DualForm K (AetherExt K δ), D.E = cupLin δ ∧
      ∑ i, D.E (D.a i) (D.b i) = -δ ∧
      ∃ H : HopfAlgebra K D.Alg, H.toBialgebra = (inferInstance : Bialgebra K D.Alg)) ∧
    -- 5. there is one such form up to scale
    (∀ a b c d : K, IsUnit (a * d - b * c) → 2 * (a * d) - b ^ 2 - c ^ 2 = -δ * (a * d - b * c) →
      IsUnit (δ + 2) → IsUnit a → ∃ x y : K, IsUnit y ∧ ∀ s t s' t' : K,
        a * ((s + t * x) * (s' + t' * x)) + b * ((s + t * x) * (t' * y)) +
          c * ((t * y) * (s' + t' * x)) + d * ((t * y) * (t' * y)) =
        a * cupLin δ (⟨s, t⟩ : AetherExt K δ) ⟨s', t'⟩) ∧
    -- 6. when a form with this loop value exists
    ((∃ a b c d : K, IsUnit (a * d - b * c) ∧
        2 * (a * d) - b ^ 2 - c ^ 2 = -δ * (a * d - b * c)) ↔
      ∃ v s : K, IsUnit v ∧ (δ + 2) * v = s ^ 2) ∧
    -- 7. no form with the classical limit
    (¬IsUnit (δ - 2) → (∀ x : K, (δ - 2) * x = 0 → x = 0) → ∀ a b c d : K, IsUnit (a * d - b * c) →
      2 * (a * d) - b ^ 2 - c ^ 2 = -δ * (a * d - b * c) →
      ¬(δ - 2 ∣ a ∧ δ - 2 ∣ d ∧ δ - 2 ∣ b + c)) ∧
    -- 8. the mirror inverts the crossing
    (∀ (φ : B →+* B) (q qi e : B), q * qi = 1 → qi * q = 1 → q * e = e * q → e * e = q * e + qi * e →
      φ q = qi → φ e = e → (q - e) * φ (q - e) = 1 ∧ φ (q - e) * (q - e) = 1) := by
  refine ⟨⟨fun _ _ => rfl, cup_basis, cup_det⟩, ⟨cup_norm_one, cup_qRoot, cup_flip⟩, standard_form,
    fun h => ?_, fun a b c d hu h h2 ha => ?_, exists_form_iff,
    fun hn h0 _ _ _ _ hu h => no_classical_limit hn h0 hu h,
    fun φ _ _ _ hq hqi hqe he h1 h2 => mirror_crossing φ hq hqi hqe he h1 h2⟩
  · obtain ⟨v, hv⟩ := h.exists_right_inv
    exact ⟨dualForm v hv, rfl, cup_loop v hv, vacuumHopf v hv, rfl⟩
  · obtain ⟨w, hw⟩ := hu.exists_right_inv
    obtain ⟨x, y, hf, hy⟩ := unique_form (δ := δ) hw h
    exact ⟨x, y, hy h2 ha, hf⟩

end BraidKnotOctonion.VacuumRingStrand
