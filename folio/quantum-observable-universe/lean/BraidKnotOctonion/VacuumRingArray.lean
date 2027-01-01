import BraidKnotOctonion.VacuumRingStrand
import CompactQuantumMetrics.OqMatLeibniz
import CompactQuantumMetrics.OqSL
import MathlibExt.QuadraticDescent

/-!
# Maps that preserve the form of `V`, as quantum `2 × 2` arrays

`K` is the vacuum ring, with `δ`, and `A = K[x]/(x² - δ x + 1)` the aether ring, with `q = x`. `V` is `A` as a `K`-module, with
the form of `BraidKnotOctonion.VacuumRingStrand`. Here `δ + 2` and `δ² - 4` are units, and `B` is an algebra over `A`.

* `aetherQuad`: `K → A` is a quadratic extension in the sense of `MathlibExt.QuadraticDescent`.
* `std_iff`: an array `z` preserves the standard form of degree two and its dual if and only if it has the FRT relations and
  quantum determinant one.
* `IsArray`, `exists_array`, `IsArray.unique`, `IsArray.ext`: a `K`-linear map `V → V ⊗ B` is the same as a `2 × 2` array over
  `B`, in the coordinates `(x̄, x)` of `V`.
* `carries_of_std`, `std_of_carries`: **the map preserves the form of `V` if and only if the array has the FRT relations and
  quantum determinant one.**
* `one_sub_isUnit_of_standard`: the condition on `δ` is needed. If the form becomes the standard form over a ring with the root
  `s`, up to a factor, then `1 - s` is a unit there.
-/

set_option autoImplicit false

open TensorProduct

namespace BraidKnotOctonion.VacuumRingStrand

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt
open QOU.AlgebraicSubstrate.OqMat MathlibExt.QuadraticDescent
  MathlibExt.TensorBialgebra MathlibExt.BilinearFormHopf

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-! ### The extension -/

/-- **The aether ring is a quadratic extension of the vacuum ring**, when `δ² - 4` is a unit. -/
def aetherQuad (δ t : K) (ht : (δ ^ 2 - 4) * t = 1) : Quad K (AetherExt K δ) where
  q := ⟨qRoot δ, qiRoot δ, by ext <;> simp [qRoot, qiRoot], by ext <;> simp [qRoot, qiRoot]⟩
  bar := deck K δ
  bar_bar := deck_deck
  bar_q := by ext <;> simp [qRoot, qiRoot, deck]
  bar_algebraMap k := by change deck K δ (ofBase K δ k) = ofBase K δ k; ext <;> simp [ofBase, deck]
  exists_of_bar a h := by
    have h1 : a.fst + δ * a.snd = a.fst := congrArg AetherExt.fst h
    have h2 : -a.snd = a.snd := congrArg AetherExt.snd h
    have h3 : a.snd = 0 := by linear_combination (-a.snd) * ht + δ * t * h1 + 2 * t * h2
    exact ⟨a.fst, AetherExt.ext rfl h3.symm⟩
  injective k l h := congrArg AetherExt.fst h
  w := ofBase K δ t * (qRoot δ - qiRoot δ)
  w_mul := by
    change _ * (qRoot δ - qiRoot δ) = 1
    ext
    · simp [ofBase, qRoot, qiRoot]; linear_combination ht
    · simp [ofBase, qRoot, qiRoot]; ring

/-- The root is needed: if the form of `V` is, up to a factor, the standard form with parameter `s` over a `K`-algebra
`R`, then `1 - s` is a unit of `R`. -/
theorem one_sub_isUnit_of_standard {R : Type*} [CommRing R] [Algebra K R] (f g : AetherExt K δ → R) (c s : R)
    (h : ∀ x y, algebraMap K R (cup x y) = c * (f x * g y - s * (g x * f y))) : IsUnit (1 - s) := by
  have h1 := h 1 1
  rw [(cup_basis (K := K) (δ := δ)).1, map_one] at h1
  exact IsUnit.of_mul_eq_one (c * (f 1 * g 1)) (by linear_combination -h1)

/-! ### The four relations of a `2 × 2` array -/

section Array

variable {R : Type*} [CommRing R] {q : Rˣ} {B : Type*} [Ring B] [Algebra R B]

/-- The array `z` preserves the standard form, in the columns and in the rows. -/
structure Std (q : Rˣ) (z : Fin 2 → Fin 2 → B) : Prop where
  c00 : z 0 0 * z 1 0 - (q : R) • (z 1 0 * z 0 0) = 0
  c11 : z 0 1 * z 1 1 - (q : R) • (z 1 1 * z 0 1) = 0
  c01 : z 0 0 * z 1 1 - (q : R) • (z 1 0 * z 0 1) = 1
  c10 : z 0 1 * z 1 0 - (q : R) • (z 1 1 * z 0 0) = -(q : R) • (1 : B)
  r00 : z 0 0 * z 0 1 - (q : R) • (z 0 1 * z 0 0) = 0
  r11 : z 1 0 * z 1 1 - (q : R) • (z 1 1 * z 1 0) = 0
  r01 : z 0 0 * z 1 1 - (q : R) • (z 0 1 * z 1 0) = 1
  r10 : z 1 0 * z 0 1 - (q : R) • (z 1 1 * z 0 0) = -(q : R) • (1 : B)

/-- The quantum determinant of a `2 × 2` array. -/
theorem minor_two (z : Fin 2 → Fin 2 → B) :
    minor q z Finset.univ Finset.univ = z 0 0 * z 1 1 - (q : R) • (z 0 1 * z 1 0) := by
  have h0 : inversions (1 : Equiv.Perm (Fin 2)) = 0 := by decide
  have h1 : inversions (Equiv.swap (0 : Fin 2) 1) = 1 := by decide
  rw [det_eq_sum_perm, show (Finset.univ : Finset (Equiv.Perm (Fin 2))) =
    {1, Equiv.swap 0 1} by decide, Finset.sum_pair (by decide), h0, h1]
  simp [List.ofFn_succ, sub_eq_add_neg]

/-- These relations are the FRT relations with determinant one. -/
theorem std_iff (z : Fin 2 → Fin 2 → B) :
    Std q z ↔ IsFRT (R := R) (q := q) z ∧ minor q z Finset.univ Finset.univ = 1 := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  rw [minor_two]
  constructor
  · intro h
    have anti : z 0 1 * z 1 0 = z 1 0 * z 0 1 := by
      exact sub_left_injective (h.c10.trans h.r10.symm)
    have diag : z 0 0 * z 1 1 = z 1 1 * z 0 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) • (z 0 1 * z 1 0) := by
      have h1 : ((q⁻¹ : Rˣ) : R) • (z 0 1 * z 1 0) - z 1 1 * z 0 0 = -1 := by
        have h0 := congrArg (fun b : B => ((q⁻¹ : Rˣ) : R) • b) h.c10
        simpa only [smul_sub, smul_smul, hq, one_smul, smul_neg, neg_smul] using h0
      have h2 : z 1 1 * z 0 0 = ((q⁻¹ : Rˣ) : R) • (z 0 1 * z 1 0) + 1 := by
        rw [← neg_neg (1 : B), ← h1]; abel
      have h3 := eq_add_of_sub_eq h.r01
      rw [h2, h3]; module
    refine ⟨⟨?_, ?_, ?_, ?_⟩, h.r01⟩
    · intro i j l hjl
      obtain ⟨rfl, rfl⟩ : j = 0 ∧ l = 1 := by omega
      fin_cases i
      · exact sub_eq_zero.mp h.r00
      · exact sub_eq_zero.mp h.r11
    · intro i k j hik
      obtain ⟨rfl, rfl⟩ : i = 0 ∧ k = 1 := by omega
      fin_cases j
      · exact sub_eq_zero.mp h.c00
      · exact sub_eq_zero.mp h.c11
    · intro i k j l hik hjl
      obtain ⟨rfl, rfl⟩ : i = 0 ∧ k = 1 := by omega
      obtain ⟨rfl, rfl⟩ : l = 0 ∧ j = 1 := by omega
      exact anti
    · intro i k j l hik hjl
      obtain ⟨rfl, rfl⟩ : i = 0 ∧ k = 1 := by omega
      obtain ⟨rfl, rfl⟩ : j = 0 ∧ l = 1 := by omega
      exact diag
  · rintro ⟨h, hd⟩
    have h01 : (0 : Fin 2) < 1 := by decide
    have anti := h.anti h01 h01
    have diag := h.diag h01 h01
    have h2 : z 0 1 * z 1 0 - (q : R) • (z 1 1 * z 0 0) = -(q : R) • (1 : B) := by
      have h3 : z 1 1 * z 0 0 = 1 + ((q⁻¹ : Rˣ) : R) • (z 0 1 * z 1 0) := by
        rw [diag] at hd; rw [← hd]; module
      rw [h3, smul_add, smul_smul, q.mul_inv, one_smul, neg_smul]; abel
    exact ⟨sub_eq_zero.mpr (h.col h01), sub_eq_zero.mpr (h.col h01), by rw [← anti]; exact hd, h2,
      sub_eq_zero.mpr (h.row h01), sub_eq_zero.mpr (h.row h01), hd, by rw [← anti]; exact h2⟩

end Array

/-! ### Maps that preserve the form, in coordinates -/

section Carries

variable {t v : K} (ht : (δ ^ 2 - 4) * t = 1) (hv : (δ + 2) * v = 1) {B : Type*} [Ring B] [Algebra K B]
  [Algebra (AetherExt K δ) B] [IsScalarTower K (AetherExt K δ) B]

/-- The coordinate `1` of `A`. -/
def cf (δ : K) : Module.Dual K (AetherExt K δ) := (LinearMap.fst K K K) ∘ₗ (coords δ).toLinearMap

/-- The coordinate `q` of `A`. -/
def cs (δ : K) : Module.Dual K (AetherExt K δ) := (LinearMap.snd K K K) ∘ₗ (coords δ).toLinearMap

@[simp] theorem cf_apply (x : AetherExt K δ) : cf δ x = x.fst := rfl
@[simp] theorem cs_apply (x : AetherExt K δ) : cs δ x = x.snd := rfl

theorem smul_split {M : Type*} [AddCommGroup M] [Module K M] [Module (AetherExt K δ) M] [IsScalarTower K (AetherExt K δ) M]
    (x : AetherExt K δ) (m : M) : x • m = x.fst • m + qRoot δ • x.snd • m := by
  rw [← algebraMap_smul (AetherExt K δ) x.fst, ← algebraMap_smul (AetherExt K δ) x.snd, smul_smul, ← add_smul]
  congr 1
  change x = ofBase K δ x.fst + qRoot δ * ofBase K δ x.snd
  ext <;> simp [ofBase, qRoot]

omit [Algebra (AetherExt K δ) B] [IsScalarTower K (AetherExt K δ) B] in
/-- An element of `V ⊗ B` in the coordinates `1`, `q` of `V`. -/
theorem split_tensor (s : AetherExt K δ ⊗[K] B) : s = 1 ⊗ₜ coef (cf δ) s + qRoot δ ⊗ₜ coef (cs δ) s := by
  induction s using TensorProduct.inductionOn with
  | tmul x b =>
    rw [coef_tmul, coef_tmul, ← smul_tmul, ← smul_tmul, ← add_tmul]
    congr 1
    ext <;> simp [qRoot]
  | add s t hs ht => conv_lhs => rw [hs, ht]
                     rw [map_add, map_add, tmul_add, tmul_add]; abel

/-- The value of an element of `V ⊗ B` at `q ↦ p`. -/
noncomputable def ev (p : AetherExt K δ) (s : AetherExt K δ ⊗[K] B) : B := coef (cf δ) s + p • coef (cs δ) s

omit [IsScalarTower K (AetherExt K δ) B] in
/-- The value of an element of `V ⊗ B` at `p`, from its two coordinates. -/
theorem ev_eq (p : AetherExt K δ) (s : AetherExt K δ ⊗[K] B) : ev p s = coef (cf δ) s + p • coef (cs δ) s := rfl

omit [Algebra (AetherExt K δ) B] [IsScalarTower K (AetherExt K δ) B] in
/-- The form with coefficients, in coordinates. -/
theorem contr_eq (s s' : AetherExt K δ ⊗[K] B) : contr (cupLin δ) s s' =
    coef (cf δ) s * coef (cf δ) s' - coef (cf δ) s * coef (cs δ) s' +
      (1 + δ) • (coef (cs δ) s * coef (cf δ) s') + coef (cs δ) s * coef (cs δ) s' := by
  obtain ⟨h1, h2, h3, h4⟩ := cup_basis (K := K) (δ := δ)
  conv_lhs => rw [split_tensor s, split_tensor s']
  simp only [map_add, LinearMap.add_apply, contr_tmul]
  change cup _ _ • _ + cup _ _ • _ + (cup _ _ • _ + cup _ _ • _) = _
  rw [h1, h2, h3, h4]; module

/-- Over `A` it is the standard form. -/
theorem contr_standard (s s' : AetherExt K δ ⊗[K] B) : (qRoot δ - qiRoot δ) • contr (cupLin δ) s s' =
    (1 + qRoot δ) • (ev (qRoot δ) s * ev (qiRoot δ) s' - qiRoot δ • (ev (qiRoot δ) s * ev (qRoot δ) s')) := by
  rw [contr_eq, ← algebraMap_smul (AetherExt K δ) (1 + δ)]
  simp only [ev_eq, add_mul, mul_add, smul_mul_assoc, mul_smul_comm]
  match_scalars <;> ext <;> simp [qRoot, qiRoot, show ∀ r : K, algebraMap K (AetherExt K δ) r = ⟨r, 0⟩ from fun _ => rfl] <;> ring

/-- The array of a map `V → V ⊗ B`, in the coordinates `(x̄, x)` of `V`. -/
def IsArray (M : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] B) (z : Fin 2 → Fin 2 → B) : Prop :=
  ∀ x, ev (qiRoot δ) (M x) = deck K δ x • z 0 0 + x • z 0 1 ∧ ev (qRoot δ) (M x) = deck K δ x • z 1 0 + x • z 1 1

/-- `w (q - q⁻¹) = 1`. -/
theorem exists_w (ht : (δ ^ 2 - 4) * t = 1) : ∃ w : AetherExt K δ, w * (qRoot δ - qiRoot δ) = 1 :=
  ⟨_, (aetherQuad δ t ht).w_mul⟩

theorem q_mul_qi (δ : K) : qRoot δ * qiRoot δ = 1 := by ext <;> simp [qRoot, qiRoot]

theorem one_add_q (hv : (δ + 2) * v = 1) :
    (1 + qRoot δ) * ((1 + qiRoot δ) * ofBase K δ v) = 1 := by
  ext
  · simp [qRoot, qiRoot, ofBase]; linear_combination hv
  · simp [qRoot, qiRoot, ofBase]; ring

omit [IsScalarTower K (AetherExt K δ) B] in
/-- The coordinates of `s` from its two values. -/
theorem coords_of_ev {w : AetherExt K δ} (hw : w * (qRoot δ - qiRoot δ) = 1) (s : AetherExt K δ ⊗[K] B) :
    coef (cs δ) s = w • (ev (qRoot δ) s - ev (qiRoot δ) s) ∧
      coef (cf δ) s = w • (qRoot δ • ev (qiRoot δ) s - qiRoot δ • ev (qRoot δ) s) := by
  constructor
  · rw [ev_eq, ev_eq]; match_scalars <;> first | ring1 | linear_combination -hw
  · rw [ev_eq, ev_eq]; match_scalars <;> first | ring1 | linear_combination -hw

omit [IsScalarTower K (AetherExt K δ) B] in
/-- The values on the dual element, for the four pairs of coordinates. -/
theorem sum_dual {M : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] B} {z : Fin 2 → Fin 2 → B} (hz : IsArray M z)
    (k l : Fin 2) (Z : Fin 2 → AetherExt K δ → B) (hZ0 : ∀ x, Z 0 x = ev (qiRoot δ) (M x))
    (hZ1 : ∀ x, Z 1 x = ev (qRoot δ) (M x)) :
    Z k 1 * Z l ⟨v, v⟩ + Z k (qRoot δ) * Z l ⟨-(1 + δ) * v, v⟩ =
      (ofBase K δ v * ((qRoot δ - qiRoot δ) * (1 + qiRoot δ))) • (z k 0 * z l 1 - qRoot δ • (z k 1 * z l 0)) := by
  have hZ : ∀ k x, Z k x = deck K δ x • z k 0 + x • z k 1 := fun k x => by
    fin_cases k
    · exact (hZ0 x).trans (hz x).1
    · exact (hZ1 x).trans (hz x).2
  simp only [hZ, add_mul, mul_add, smul_mul_assoc, mul_smul_comm]
  match_scalars <;> ext <;> simp [qRoot, qiRoot, deck, ofBase] <;> ring

omit [Algebra (AetherExt K δ) B] [IsScalarTower K (AetherExt K δ) B] in
/-- A product in `T(V) ⊗ B`, in coordinates. -/
theorem mul_split (s s' : AetherExt K δ ⊗[K] B) :
    (TensorAlgebra.ι K).rTensor B s * (TensorAlgebra.ι K).rTensor B s' =
      (TensorAlgebra.ι K (1 : AetherExt K δ) * TensorAlgebra.ι K 1) ⊗ₜ (coef (cf δ) s * coef (cf δ) s') +
      (TensorAlgebra.ι K (1 : AetherExt K δ) * TensorAlgebra.ι K (qRoot δ)) ⊗ₜ (coef (cf δ) s * coef (cs δ) s') +
      (TensorAlgebra.ι K (qRoot δ) * TensorAlgebra.ι K 1) ⊗ₜ (coef (cs δ) s * coef (cf δ) s') +
      (TensorAlgebra.ι K (qRoot δ) * TensorAlgebra.ι K (qRoot δ)) ⊗ₜ (coef (cs δ) s * coef (cs δ) s') := by
  conv_lhs => rw [split_tensor s, split_tensor s']
  simp only [map_add, LinearMap.rTensor_tmul, add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul]
  abel

omit [Algebra (AetherExt K δ) B] [IsScalarTower K (AetherExt K δ) B] in
/-- The image of the dual element of the form under `M`. -/
theorem hat_cup (M : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] B) : hat M (dualForm v hv).cup =
    (TensorAlgebra.ι K).rTensor B (M 1) * (TensorAlgebra.ι K).rTensor B (M ⟨v, v⟩) +
      (TensorAlgebra.ι K).rTensor B (M (qRoot δ)) * (TensorAlgebra.ι K).rTensor B (M ⟨-(1 + δ) * v, v⟩) := by
  have h : (dualForm v hv).cup = TensorAlgebra.ι K (1 : AetherExt K δ) * TensorAlgebra.ι K ⟨v, v⟩ +
      TensorAlgebra.ι K (qRoot δ) * TensorAlgebra.ι K ⟨-(1 + δ) * v, v⟩ :=
    Fin.sum_univ_two (fun i : Fin 2 => TensorAlgebra.ι K ((![1, qRoot δ] : Fin 2 → AetherExt K δ) i) *
      TensorAlgebra.ι K ((![⟨v, v⟩, ⟨-(1 + δ) * v, v⟩] : Fin 2 → AetherExt K δ) i))
  rw [h, map_add, map_mul, map_mul, hat_ι, hat_ι, hat_ι, hat_ι]

theorem cup_tmul_one : (dualForm v hv).cup ⊗ₜ[K] (1 : B) =
    (TensorAlgebra.ι K (1 : AetherExt K δ) * TensorAlgebra.ι K 1) ⊗ₜ (v • (1 : B)) +
      (TensorAlgebra.ι K (1 : AetherExt K δ) * TensorAlgebra.ι K (qRoot δ)) ⊗ₜ (v • (1 : B)) +
      (TensorAlgebra.ι K (qRoot δ) * TensorAlgebra.ι K (1 : AetherExt K δ)) ⊗ₜ ((-(1 + δ) * v) • (1 : B)) +
      (TensorAlgebra.ι K (qRoot δ) * TensorAlgebra.ι K (qRoot δ)) ⊗ₜ (v • (1 : B)) := by
  have h := hat_cup hv (scalar B (LinearMap.id : AetherExt K δ →ₗ[K] AetherExt K δ))
  rw [hat_scalar, mapT_id] at h
  refine h.trans ?_
  rw [mul_split, mul_split]
  simp only [scalar_apply, coef_tmul, LinearMap.id_apply, cf_apply, cs_apply, one_fst, one_snd, qRoot, smul_mul_smul_comm,
    mul_one, one_mul, zero_mul, zero_smul, tmul_zero, add_zero, zero_add]
  abel

/-- **A map whose array has the standard relations preserves the form of `V` and its dual element.** -/
theorem carries_of_std (ht : (δ ^ 2 - 4) * t = 1) {M : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] B}
    {z : Fin 2 → Fin 2 → B} (hz : IsArray M z)
    (h : Std (R := AetherExt K δ) (aetherQuad δ t ht).q z) :
    Carries (dualForm v hv).tensors (dualForm v hv).tensors M := by
  obtain ⟨w, hw⟩ := exists_w ht
  have hq := q_mul_qi δ
  have c00 : z 0 0 * z 1 0 - qRoot δ • (z 1 0 * z 0 0) = 0 := h.c00
  have c11 : z 0 1 * z 1 1 - qRoot δ • (z 1 1 * z 0 1) = 0 := h.c11
  have c01 : z 0 0 * z 1 1 - qRoot δ • (z 1 0 * z 0 1) = 1 := h.c01
  have c10 : z 0 1 * z 1 0 - qRoot δ • (z 1 1 * z 0 0) = -qRoot δ • (1 : B) := h.c10
  have r00 : z 0 0 * z 0 1 - qRoot δ • (z 0 1 * z 0 0) = 0 := h.r00
  have r11 : z 1 0 * z 1 1 - qRoot δ • (z 1 1 * z 1 0) = 0 := h.r11
  have r01 : z 0 0 * z 1 1 - qRoot δ • (z 0 1 * z 1 0) = 1 := h.r01
  have r10 : z 1 0 * z 0 1 - qRoot δ • (z 1 1 * z 0 0) = -qRoot δ • (1 : B) := h.r10
  refine DualForm.carries_iff.mpr ⟨fun x y => ?_, ?_⟩
  · have h1 : (qRoot δ - qiRoot δ) • contr (cupLin δ) (M x) (M y) =
        (qRoot δ - qiRoot δ) • algebraMap K B (cup x y) := by
      rw [contr_standard, (hz x).1, (hz x).2, (hz y).1, (hz y).2, IsScalarTower.algebraMap_apply K (AetherExt K δ) B,
        Algebra.algebraMap_eq_smul_one, smul_smul, mul_comm (qRoot δ - qiRoot δ)]
      refine Eq.trans ?_ (congrArg (· • (1 : B)) (standard_form x y)).symm
      generalize deck K δ x = x'
      generalize deck K δ y = y'
      simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm]
      linear_combination (norm := skip) (-(1 + qRoot δ) * qiRoot δ * (x' * y')) • c00 +
        (-(1 + qRoot δ) * qiRoot δ * (x * y)) • c11 + (-(1 + qRoot δ) * qiRoot δ * (x' * y)) • c01 +
        (-(1 + qRoot δ) * qiRoot δ * (x * y')) • c10
      match_scalars <;> first | ring1 | (ext <;> simp [qRoot, qiRoot] <;> ring)
    have h2 := congrArg (w • ·) h1
    simp only [smul_smul, hw, one_smul] at h2
    exact h2
  · rw [hat_cup, cup_tmul_one, mul_split, mul_split]
    let Z : Fin 2 → AetherExt K δ → B := ![fun x => ev (qiRoot δ) (M x), fun x => ev (qRoot δ) (M x)]
    have S := fun k l => sum_dual (v := v) hz k l Z (fun _ => rfl) fun _ => rfl
    have s00 := S 0 0
    have s01 := S 0 1
    have s10 := S 1 0
    have s11 := S 1 1
    simp only [Z, Matrix.cons_val_zero, Matrix.cons_val_one] at s00 s01 s10 s11
    rw [r00, smul_zero] at s00
    rw [r11, smul_zero] at s11
    rw [r01] at s01
    rw [r10] at s10
    have cst : ∀ k : K, k • (1 : B) = ofBase K δ k • (1 : B) := fun k => (algebraMap_smul (AetherExt K δ) k 1).symm
    have hqi : qRoot δ + qiRoot δ = ofBase K δ δ := by ext <;> simp [qRoot, qiRoot, ofBase]
    rw [cst v, cst (-(1 + δ) * v), map_mul, map_neg, map_add (ofBase K δ), map_one (ofBase K δ), ← hqi]
    generalize ofBase K δ v = v' at *
    have x00 : coef (cf δ) (M 1) * coef (cf δ) (M ⟨v, v⟩) +
        coef (cf δ) (M (qRoot δ)) * coef (cf δ) (M ⟨-(1 + δ) * v, v⟩) = (v') • (1 : B) := by
      simp only [(coords_of_ev hw _).2, smul_sub, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm]
      linear_combination (norm := skip) (w ^ 2 * qRoot δ ^ 2) • s00 - (w ^ 2 * (qRoot δ * qiRoot δ)) • s01 -
        (w ^ 2 * (qRoot δ * qiRoot δ)) • s10 + (w ^ 2 * qiRoot δ ^ 2) • s11
      match_scalars <;> first | ring1 | linear_combination v' * (w * (qRoot δ - qiRoot δ) + 1) * hw +
        v' * w ^ 2 * (qRoot δ - qiRoot δ) * ((qRoot δ - qiRoot δ) + qRoot δ * qiRoot δ) * hq
    have x01 : coef (cf δ) (M 1) * coef (cs δ) (M ⟨v, v⟩) +
        coef (cf δ) (M (qRoot δ)) * coef (cs δ) (M ⟨-(1 + δ) * v, v⟩) = (v') • (1 : B) := by
      simp only [(coords_of_ev hw _).1, (coords_of_ev hw _).2, smul_sub, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm]
      linear_combination (norm := skip) (w ^ 2 * qRoot δ) • s01 - (w ^ 2 * qRoot δ) • s00 -
        (w ^ 2 * qiRoot δ) • s11 + (w ^ 2 * qiRoot δ) • s10
      match_scalars <;> first | ring1 | linear_combination v' * (w * (qRoot δ - qiRoot δ) + 1) * hw -
        w ^ 2 * v' * (qRoot δ - qiRoot δ) * qiRoot δ * hq
    have x10 : coef (cs δ) (M 1) * coef (cf δ) (M ⟨v, v⟩) +
        coef (cs δ) (M (qRoot δ)) * coef (cf δ) (M ⟨-(1 + δ) * v, v⟩) = (-(1 + (qRoot δ + qiRoot δ)) * v') • (1 : B) := by
      simp only [(coords_of_ev hw _).1, (coords_of_ev hw _).2, smul_sub, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm]
      linear_combination (norm := skip) (w ^ 2 * qRoot δ) • s10 - (w ^ 2 * qRoot δ) • s00 -
        (w ^ 2 * qiRoot δ) • s11 + (w ^ 2 * qiRoot δ) • s01
      match_scalars <;> first | ring1 | linear_combination -(1 + qRoot δ + qiRoot δ) * v' * (w * (qRoot δ - qiRoot δ) + 1) * hw -
        w ^ 2 * v' * (qRoot δ - qiRoot δ) * qRoot δ * hq
    have x11 : coef (cs δ) (M 1) * coef (cs δ) (M ⟨v, v⟩) +
        coef (cs δ) (M (qRoot δ)) * coef (cs δ) (M ⟨-(1 + δ) * v, v⟩) = (v') • (1 : B) := by
      simp only [(coords_of_ev hw _).1, smul_sub, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm]
      linear_combination (norm := skip) (w ^ 2) • s11 - (w ^ 2) • s10 - (w ^ 2) • s01 + (w ^ 2) • s00
      match_scalars <;> first | ring1 | linear_combination v' * (w * (qRoot δ - qiRoot δ) + 1) * hw +
        w ^ 2 * v' * (qRoot δ - qiRoot δ) * hq
    have e : ∀ (a b c d : TensorAlgebra K (AetherExt K δ)) (p p' r r' s s' u u' : B),
        a ⊗ₜ[K] p + b ⊗ₜ[K] r + c ⊗ₜ[K] s + d ⊗ₜ[K] u + (a ⊗ₜ[K] p' + b ⊗ₜ[K] r' + c ⊗ₜ[K] s' + d ⊗ₜ[K] u') =
          a ⊗ₜ[K] (p + p') + b ⊗ₜ[K] (r + r') + c ⊗ₜ[K] (s + s') + d ⊗ₜ[K] (u + u') := by
      intros; simp only [tmul_add]; abel
    rw [e, x00, x01, x10, x11]

omit [Algebra (AetherExt K δ) B] [IsScalarTower K (AetherExt K δ) B] in
/-- A pairing of two elements of `V ⊗ B`, read off from their product in `T(V) ⊗ B`. -/
theorem coef_pair (ξ η : Module.Dual K (AetherExt K δ)) (s s' : AetherExt K δ ⊗[K] B) :
    coef (cap ((LinearMap.mul K K).compl₁₂ ξ η)) ((TensorAlgebra.ι K).rTensor B s * (TensorAlgebra.ι K).rTensor B s') =
      coef ξ s * coef η s' := by
  rw [coef_cap_mul]
  induction s using TensorProduct.inductionOn with
  | add s t hs ht => simp only [map_add, add_mul, hs, ht, LinearMap.add_apply]
  | tmul x b =>
    induction s' using TensorProduct.inductionOn with
    | add s t hs ht => simp only [map_add, mul_add, hs, ht]
    | tmul y c => rw [contr_tmul, coef_tmul, coef_tmul, smul_mul_assoc, mul_smul_comm, smul_smul]; rfl

/-- **A map that preserves the form of `V` and its dual element has the standard relations.** -/
theorem std_of_carries (ht : (δ ^ 2 - 4) * t = 1) {M : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] B}
    {z : Fin 2 → Fin 2 → B} (hz : IsArray M z)
    (h : Carries (dualForm v hv).tensors (dualForm v hv).tensors M) :
    Std (R := AetherExt K δ) (aetherQuad δ t ht).q z := by
  obtain ⟨w, hw⟩ := exists_w ht
  have hq := q_mul_qi δ
  obtain ⟨hE, hC⟩ := DualForm.carries_iff.mp h
  have hu := one_add_q hv
  -- the form
  have T : ∀ x y, ev (qRoot δ) (M x) * ev (qiRoot δ) (M y) - qiRoot δ • (ev (qiRoot δ) (M x) * ev (qRoot δ) (M y)) =
      (x * deck K δ y - qiRoot δ * deck K δ x * y) • (1 : B) := fun x y => by
    have h1 := contr_standard (M x) (M y)
    have h2 : contr (cupLin δ) (M x) (M y) = algebraMap K B (cup x y) := hE x y
    rw [h2, IsScalarTower.algebraMap_apply K (AetherExt K δ) B, Algebra.algebraMap_eq_smul_one, smul_smul,
      mul_comm (qRoot δ - qiRoot δ)] at h1
    have h3 := (congrArg (· • (1 : B)) (standard_form x y)).symm.trans h1
    have h4 := congrArg (((1 + qiRoot δ) * ofBase K δ v) • ·) h3
    simp only [smul_smul, ← mul_assoc] at h4
    have h5 : (1 + qiRoot δ) * ofBase K δ v * (1 + qRoot δ) = 1 := by rw [mul_comm]; exact hu
    rw [h5, one_smul, one_mul] at h4
    exact h4.symm
  have hd1 : deck K δ 1 = 1 := map_one _
  have hdq : deck K δ (qRoot δ) = qiRoot δ := by ext <;> simp [qRoot, qiRoot, deck]
  have t11 := T 1 1
  have t1q := T 1 (qRoot δ)
  have tq1 := T (qRoot δ) 1
  have tqq := T (qRoot δ) (qRoot δ)
  rw [(hz 1).1, (hz 1).2, hd1] at t11
  rw [(hz 1).1, (hz 1).2, (hz (qRoot δ)).1, (hz (qRoot δ)).2, hd1, hdq] at t1q tq1
  rw [(hz (qRoot δ)).1, (hz (qRoot δ)).2, hdq] at tqq
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm] at t11 t1q tq1 tqq
  have c : ∀ b : B, b = (w * (qRoot δ - qiRoot δ)) ^ 2 • b := fun b => by rw [hw, one_pow, one_smul]
  have c00 : z 0 0 * z 1 0 - qRoot δ • (z 1 0 * z 0 0) = 0 := by
    refine (c _).trans (Eq.trans ?_ (c _).symm)
    linear_combination (norm := skip) (-qRoot δ * w ^ 2) • (qRoot δ ^ 2 • t11 - qRoot δ • t1q - qRoot δ • tq1 + tqq)
    match_scalars <;> first | ring1 | (linear_combination (exp := 1) (w ^ 2 * (qRoot δ - qiRoot δ) ^ 2) * hq) |
      (linear_combination (exp := 1) (-w ^ 2 * (qRoot δ - qiRoot δ) ^ 2) * hq)
  have c11 : z 0 1 * z 1 1 - qRoot δ • (z 1 1 * z 0 1) = 0 := by
    refine (c _).trans (Eq.trans ?_ (c _).symm)
    linear_combination (norm := skip) (-qRoot δ * w ^ 2) • (qiRoot δ ^ 2 • t11 - qiRoot δ • t1q - qiRoot δ • tq1 + tqq)
    match_scalars <;> first | ring1 | (linear_combination (exp := 1) (w ^ 2 * (qRoot δ - qiRoot δ) ^ 2) * hq) |
      (linear_combination (exp := 1) (-w ^ 2 * (qRoot δ - qiRoot δ) ^ 2) * hq)
  have c01 : z 0 0 * z 1 1 - qRoot δ • (z 1 0 * z 0 1) = 1 := by
    refine (c _).trans (Eq.trans ?_ (c _).symm)
    linear_combination (norm := skip) (-qRoot δ * w ^ 2) • (-(qRoot δ * qiRoot δ) • t11 + qRoot δ • t1q + qiRoot δ • tq1 - tqq)
    match_scalars <;> first | ring1 | (linear_combination (exp := 1) (w ^ 2 * (qRoot δ - qiRoot δ) ^ 2) * hq) |
      (linear_combination (exp := 1) (-w ^ 2 * (qRoot δ - qiRoot δ) ^ 2) * hq)
  have c10 : z 0 1 * z 1 0 - qRoot δ • (z 1 1 * z 0 0) = -qRoot δ • (1 : B) := by
    refine (c _).trans (Eq.trans ?_ (c _).symm)
    linear_combination (norm := skip) (-qRoot δ * w ^ 2) • (-(qRoot δ * qiRoot δ) • t11 + qiRoot δ • t1q + qRoot δ • tq1 - tqq)
    match_scalars <;> first | ring1 | (linear_combination (exp := 1) (w ^ 2 * (qRoot δ - qiRoot δ) ^ 2) * hq) |
      (linear_combination (exp := 1) (-w ^ 2 * (qRoot δ - qiRoot δ) ^ 2) * hq)
  -- the dual element
  have X : ∀ ξ η : Module.Dual K (AetherExt K δ), coef ξ (M 1) * coef η (M ⟨v, v⟩) +
      coef ξ (M (qRoot δ)) * coef η (M ⟨-(1 + δ) * v, v⟩) =
      (ξ 1 * η 1 * v + ξ 1 * η (qRoot δ) * v + ξ (qRoot δ) * η 1 * (-(1 + δ) * v) + ξ (qRoot δ) * η (qRoot δ) * v) •
        (1 : B) := fun ξ η => by
    have h1 := congrArg (coef (cap ((LinearMap.mul K K).compl₁₂ ξ η))) hC
    rw [hat_cup, cup_tmul_one, map_add, coef_pair, coef_pair] at h1
    rw [h1]
    simp only [map_add, coef_tmul, cap_ι_mul_ι, smul_smul, ← add_smul]
    rfl
  have cst : ∀ k : K, k • (1 : B) = ofBase K δ k • (1 : B) := fun k => (algebraMap_smul (AetherExt K δ) k 1).symm
  have hqi : qRoot δ + qiRoot δ = ofBase K δ δ := by ext <;> simp [qRoot, qiRoot, ofBase]
  have x00 := X (cf δ) (cf δ)
  have x01 := X (cf δ) (cs δ)
  have x10 := X (cs δ) (cf δ)
  have x11 := X (cs δ) (cs δ)
  have hf : (qRoot δ).fst = 0 := rfl
  have hs : (qRoot δ).snd = 1 := rfl
  simp only [cf_apply, cs_apply, one_fst, one_snd, hf, hs, mul_zero, zero_mul, mul_one, one_mul, add_zero, zero_add]
    at x00 x01 x10 x11
  rw [cst] at x00 x01 x10 x11
  rw [map_mul, map_neg, map_add (ofBase K δ), map_one (ofBase K δ), ← hqi] at x10
  let Z : Fin 2 → AetherExt K δ → B := ![fun x => ev (qiRoot δ) (M x), fun x => ev (qRoot δ) (M x)]
  have S := fun k l => sum_dual (v := v) hz k l Z (fun _ => rfl) fun _ => rfl
  generalize ofBase K δ v = v' at *
  have hu' : (1 + qRoot δ) * ((1 + qiRoot δ) * v') = 1 := hu
  have hc : w * (1 + qRoot δ) * (v' * ((qRoot δ - qiRoot δ) * (1 + qiRoot δ))) = 1 := by
    linear_combination (v' * (1 + qRoot δ) * (1 + qiRoot δ)) * hw + hu'
  have R : ∀ k l, z k 0 * z l 1 - qRoot δ • (z k 1 * z l 0) =
      (w * (1 + qRoot δ)) • (Z k 1 * Z l ⟨v, v⟩ + Z k (qRoot δ) * Z l ⟨-(1 + δ) * v, v⟩) := fun k l => by
    rw [S, smul_smul, hc, one_smul]
  have r00 := R 0 0
  have r01 := R 0 1
  have r10 := R 1 0
  have r11 := R 1 1
  simp only [Z, Matrix.cons_val_zero, Matrix.cons_val_one, ev_eq, add_mul, mul_add, smul_mul_assoc, mul_smul_comm]
    at r00 r01 r10 r11
  have r00' : z 0 0 * z 0 1 - qRoot δ • (z 0 1 * z 0 0) = 0 := by
    linear_combination (norm := skip) r00 + (w * (1 + qRoot δ)) • (x00 + qiRoot δ • x01 + qiRoot δ • x10 + (qiRoot δ * qiRoot δ) • x11)
    match_scalars <;> first | ring1 | (linear_combination (exp := 1) (-w * (1 + qRoot δ) * v') * hq)
  have r11' : z 1 0 * z 1 1 - qRoot δ • (z 1 1 * z 1 0) = 0 := by
    linear_combination (norm := skip) r11 + (w * (1 + qRoot δ)) • (x00 + qRoot δ • x01 + qRoot δ • x10 + (qRoot δ * qRoot δ) • x11)
    match_scalars <;> first | ring1 | (linear_combination (exp := 1) (-w * (1 + qRoot δ) * v') * hq)
  have r01' : z 0 0 * z 1 1 - qRoot δ • (z 0 1 * z 1 0) = 1 := by
    linear_combination (norm := skip) r01 + (w * (1 + qRoot δ)) • (x00 + qRoot δ • x01 + qiRoot δ • x10 + (qiRoot δ * qRoot δ) • x11)
    match_scalars <;> first | ring1 | (linear_combination (exp := 1) (v' * (1 + qRoot δ) * (1 + qiRoot δ)) * hw + hu' -
                                              (w * v' * (1 + qRoot δ)) * hq)
  have r10' : z 1 0 * z 0 1 - qRoot δ • (z 1 1 * z 0 0) = -qRoot δ • (1 : B) := by
    linear_combination (norm := skip) r10 + (w * (1 + qRoot δ)) • (x00 + qiRoot δ • x01 + qRoot δ • x10 + (qRoot δ * qiRoot δ) • x11)
    match_scalars <;> first | ring1 | (linear_combination (exp := 1) (-qRoot δ * (v' * (1 + qRoot δ) * (1 + qiRoot δ))) * hw -
                                              qRoot δ * hu' + (w * v' * (1 + qRoot δ) * (qRoot δ - 1 - qiRoot δ)) * hq)
  exact ⟨c00, c11, c01, c10, r00', r11', r01', r10'⟩

/-! ### Arrays -/

variable {C : Type*} [Ring C] [Algebra K C] [Algebra (AetherExt K δ) C] [IsScalarTower K (AetherExt K δ) C]

/-- Values at `p` are natural in the algebra. -/
theorem ev_push (p : AetherExt K δ) (f : B →ₐ[AetherExt K δ] C) (s : AetherExt K δ ⊗[K] B) :
    ev p ((f.restrictScalars K).toLinearMap.lTensor (AetherExt K δ) s) = f (ev p s) := by
  rw [ev_eq, ev_eq, map_add, map_smul, ← map_coef, ← map_coef]; rfl

/-- Algebra maps carry arrays to arrays. -/
theorem IsArray.push {M : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] B} {z : Fin 2 → Fin 2 → B} (hz : IsArray M z)
    (f : B →ₐ[AetherExt K δ] C) : IsArray (MathlibExt.TensorBialgebra.push (f.restrictScalars K) M) fun i j => f (z i j) := fun x => by
  constructor
  · refine (ev_push _ f (M x)).trans ?_
    rw [(hz x).1, map_add, map_smul, map_smul]
  · refine (ev_push _ f (M x)).trans ?_
    rw [(hz x).2, map_add, map_smul, map_smul]

omit [IsScalarTower K (AetherExt K δ) B] in
/-- A map has at most one array. -/
theorem IsArray.unique (ht : (δ ^ 2 - 4) * t = 1) {M : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] B}
    {z z' : Fin 2 → Fin 2 → B} (hz : IsArray M z) (hz' : IsArray M z') (i j : Fin 2) : z i j = z' i j := by
  obtain ⟨w, hw⟩ := exists_w ht
  have hdq : deck K δ (qRoot δ) = qiRoot δ := by ext <;> simp [qRoot, qiRoot, deck]
  have key : ∀ a b a' b' : B, a + b = a' + b' → qiRoot δ • a + qRoot δ • b = qiRoot δ • a' + qRoot δ • b' →
      a = a' ∧ b = b' := fun a b a' b' h1 h2 => by
    constructor
    · linear_combination (norm := skip) (w * qRoot δ) • h1 - w • h2
      match_scalars <;> first | ring1 | (linear_combination -hw) | (linear_combination hw)
    · linear_combination (norm := skip) w • h2 - (w * qiRoot δ) • h1
      match_scalars <;> first | ring1 | (linear_combination -hw) | (linear_combination hw)
  have h1 := (hz 1).1.symm.trans (hz' 1).1
  have h2 := (hz 1).2.symm.trans (hz' 1).2
  have h3 := (hz (qRoot δ)).1.symm.trans (hz' (qRoot δ)).1
  have h4 := (hz (qRoot δ)).2.symm.trans (hz' (qRoot δ)).2
  rw [map_one, one_smul, one_smul, one_smul, one_smul] at h1 h2
  rw [hdq] at h3 h4
  fin_cases i <;> fin_cases j
  · exact (key _ _ _ _ h1 h3).1
  · exact (key _ _ _ _ h1 h3).2
  · exact (key _ _ _ _ h2 h4).1
  · exact (key _ _ _ _ h2 h4).2

/-- A map is determined by its array. -/
theorem IsArray.ext (ht : (δ ^ 2 - 4) * t = 1) {M M' : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] B}
    {z : Fin 2 → Fin 2 → B} (hz : IsArray M z) (hz' : IsArray M' z) : M = M' := by
  obtain ⟨w, hw⟩ := exists_w ht
  refine LinearMap.ext fun x => ?_
  rw [split_tensor (M x), split_tensor (M' x), (coords_of_ev hw _).1, (coords_of_ev hw _).2, (coords_of_ev hw _).1,
    (coords_of_ev hw _).2, (hz x).1, (hz x).2, (hz' x).1, (hz' x).2]

/-- Every map has an array. -/
theorem exists_array (ht : (δ ^ 2 - 4) * t = 1) (M : AetherExt K δ →ₗ[K] AetherExt K δ ⊗[K] B) :
    ∃ z : Fin 2 → Fin 2 → B, IsArray M z := by
  obtain ⟨w, hw⟩ := exists_w ht
  have key : ∀ (p : AetherExt K δ) (x : AetherExt K δ), ev p (M x) =
      deck K δ x • (w • (qRoot δ • ev p (M 1) - ev p (M (qRoot δ)))) +
        x • (w • (ev p (M (qRoot δ)) - qiRoot δ • ev p (M 1))) := fun p x => by
    have h1 : M x = x.fst • M 1 + x.snd • M (qRoot δ) := by
      rw [← map_smul, ← map_smul, ← map_add]
      congr 1
      ext <;> simp [qRoot]
    have h2 : ev p (M x) = ofBase K δ x.fst • ev p (M 1) + ofBase K δ x.snd • ev p (M (qRoot δ)) := by
      have h3 : ∀ (k : K) (b : B), ofBase K δ k • b = k • b := fun k b => algebraMap_smul (AetherExt K δ) k b
      rw [h1, h3, h3]
      simp only [ev_eq, map_add, map_smul, smul_add, smul_comm p]
      abel
    have h4 : deck K δ x = ofBase K δ x.fst + qiRoot δ * ofBase K δ x.snd := by
      ext
      · simp [deck, ofBase, qiRoot]
      · simp [deck, ofBase, qiRoot]
    have h5 : x = ofBase K δ x.fst + qRoot δ * ofBase K δ x.snd := by ext <;> simp [ofBase, qRoot]
    rw [h2, h4]
    conv_rhs => rw [show ∀ b : B, x • b = (ofBase K δ x.fst + qRoot δ * ofBase K δ x.snd) • b from
      fun b => congrArg (· • b) h5]
    match_scalars
    · linear_combination (-ofBase K δ x.fst) * hw
    · linear_combination (-ofBase K δ x.snd) * hw
  exact ⟨![![_, _], ![_, _]], fun x => ⟨key _ x, key _ x⟩⟩

end Carries

end BraidKnotOctonion.VacuumRingStrand
