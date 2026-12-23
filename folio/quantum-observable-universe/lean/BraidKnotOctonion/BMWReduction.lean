import BraidKnotOctonion.BMWStructure
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The BMW relations from a pair of generators

Let `t_i` satisfy the braid relations and let `e_i` be the fixed polynomial in `t_i` given by the
skein relation.

* `ThreeStrand.scalar_eq`: on three strands, assume the relations of a single generator and
  `e_1 t_2 e_1 = c e_1`, `e_1 e_2 e_1 = c' e_1` for scalars `c`, `c'`. Then
  `z (c r - 1)(r δ - c)(δ + 2cr + cz + crz² - c²rz) = 0`, so `c = r⁻¹` when the other factors can be
  cancelled (`ThreeStrand.scalar_eq_inv`).
* `ThreeStrand.loop_two_eq_one`: then also `c' = 1`, when `r - z` can be cancelled.
* `ThreeStrand.of_braid`: the relations between `t_1`, `t_2`, `e_1`, `e_2` that do not contain these
  scalars follow from the braid relation.
* `IsBMWRep.of_adjacent`: the relations on all strands follow from those of the adjacent pairs.
-/

namespace QOU.KohnoBCD

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- Two braid generators with elements `e₁`, `e₂`, the relations of a single generator, and the
relations that follow from the braid relation when `e_i` is a polynomial in `t_i`. -/
structure ThreeStrand (z r r' δ : K) (t₁ t₂ e₁ e₂ : A) : Prop where
  rr' : r * r' = 1
  loop : z * δ = z + r' - r
  braid : t₁ * t₂ * t₁ = t₂ * t₁ * t₂
  skein₁ : t₁ * t₁ = 1 + z • t₁ - (z * r) • e₁
  skein₂ : t₂ * t₂ = 1 + z • t₂ - (z * r) • e₂
  te₁ : t₁ * e₁ = r • e₁
  te₂ : t₂ * e₂ = r • e₂
  et₁ : e₁ * t₁ = r • e₁
  et₂ : e₂ * t₂ = r • e₂
  ee₁ : e₁ * e₁ = δ • e₁
  ee₂ : e₂ * e₂ = δ • e₂
  slide₁ : t₁ * t₂ * e₁ = e₂ * (t₁ * t₂)
  slide₂ : t₂ * t₁ * e₂ = e₁ * (t₂ * t₁)

namespace ThreeStrand

variable {z r r' δ : K} {t₁ t₂ e₁ e₂ : A}

lemma swap (h : ThreeStrand z r r' δ t₁ t₂ e₁ e₂) : ThreeStrand z r r' δ t₂ t₁ e₂ e₁ :=
  ⟨h.rr', h.loop, h.braid.symm, h.skein₂, h.skein₁, h.te₂, h.te₁, h.et₂, h.et₁, h.ee₂, h.ee₁,
    h.slide₂, h.slide₁⟩

variable (h : ThreeStrand z r r' δ t₁ t₂ e₁ e₂)
include h

lemma inv_mul : (t₁ - z • 1 + z • e₁) * t₁ = 1 := by
  rw [add_mul, sub_mul, h.skein₁, smul_mul_assoc, smul_mul_assoc, h.et₁, one_mul, smul_smul]
  abel

lemma mul_inv : t₁ * (t₁ - z • 1 + z • e₁) = 1 := by
  rw [mul_add, mul_sub, h.skein₁, mul_smul_comm, mul_smul_comm, h.te₁, mul_one, smul_smul]
  abel

variable {c c' : K}

/-- `e₁ e₂ t₁ t₂ = r c e₁`. -/
lemma e_e_t_t (hc : e₁ * t₂ * e₁ = c • e₁) : e₁ * e₂ * (t₁ * t₂) = (r * c) • e₁ := by
  rw [mul_assoc, ← h.slide₁, ← mul_assoc, ← mul_assoc, h.et₁, smul_mul_assoc, smul_mul_assoc, hc,
    smul_smul]

/-- `e₁ t₂⁻¹ e₁ = (c - z δ + z c') e₁`. -/
lemma e_inv_e (hc : e₁ * t₂ * e₁ = c • e₁) (hc' : e₁ * e₂ * e₁ = c' • e₁) :
    e₁ * (t₂ - z • 1 + z • e₂) * e₁ = (c - z * δ + z * c') • e₁ := by
  rw [mul_add, mul_sub, add_mul, sub_mul, hc, mul_smul_comm, mul_smul_comm, mul_one,
    smul_mul_assoc, smul_mul_assoc, h.ee₁, hc']
  module

/-- `e₁ e₂ = r⁻¹ (c - z δ + z c') e₁ t₂ t₁`. -/
lemma e_e (hc : e₁ * t₂ * e₁ = c • e₁) (hc' : e₁ * e₂ * e₁ = c' • e₁) :
    e₁ * e₂ = (r' * (c - z * δ + z * c')) • (e₁ * t₂ * t₁) := by
  set u₁ := t₁ - z • 1 + z • e₁
  set u₂ := t₂ - z • 1 + z • e₂
  have i1 : u₁ * t₁ = 1 := h.inv_mul
  have i2 : u₂ * t₂ = 1 := h.swap.inv_mul
  have j1 : t₁ * u₁ = 1 := h.mul_inv
  have j2 : t₂ * u₂ = 1 := h.swap.mul_inv
  have hu : e₁ * u₁ = r' • e₁ := by
    have h1 : e₁ * t₁ * u₁ = r • (e₁ * u₁) := by rw [h.et₁, smul_mul_assoc]
    rw [mul_assoc, j1, mul_one] at h1
    conv_rhs => rw [h1]
    rw [smul_smul, mul_comm r' r, h.rr', one_smul]
  -- slide for the inverses
  have hs : e₂ * (u₁ * u₂) = u₁ * u₂ * e₁ := by
    have h1 := h.slide₂
    calc e₂ * (u₁ * u₂) = u₁ * (u₂ * t₂) * t₁ * e₂ * (u₁ * u₂) := by
          rw [i2, mul_one, i1, one_mul]
      _ = u₁ * u₂ * (t₂ * t₁ * e₂) * (u₁ * u₂) := by simp only [mul_assoc]
      _ = u₁ * u₂ * e₁ * (t₂ * (t₁ * u₁) * u₂) := by rw [h1]; simp only [mul_assoc]
      _ = u₁ * u₂ * e₁ := by rw [j1, mul_one, j2, mul_one]
  have h2 : e₁ * e₂ * (u₁ * u₂) = (r' * (c - z * δ + z * c')) • e₁ := by
    rw [mul_assoc, hs, ← mul_assoc, ← mul_assoc, hu, smul_mul_assoc, smul_mul_assoc,
      h.e_inv_e hc hc', smul_smul]
  calc e₁ * e₂ = e₁ * e₂ * (u₁ * (u₂ * t₂) * t₁) := by rw [i2, mul_one, i1, mul_one]
    _ = e₁ * e₂ * (u₁ * u₂) * t₂ * t₁ := by simp only [mul_assoc]
    _ = _ := by rw [h2, smul_mul_assoc, smul_mul_assoc]

lemma e_t_t_e (hc : e₁ * t₂ * e₁ = c • e₁) : e₁ * t₂ * t₁ * e₁ = (r * c) • e₁ := by
  rw [mul_assoc _ t₁, h.te₁, mul_smul_comm, hc, smul_smul]

/-- `c' = c (c - z δ + z c')`. -/
lemma loop_two (hc : e₁ * t₂ * e₁ = c • e₁) (hc' : e₁ * e₂ * e₁ = c' • e₁)
    (hf : ∀ a : K, a • e₁ = 0 → a = 0) : c' = c * (c - z * δ + z * c') := by
  have h1 := hc'
  rw [h.e_e hc hc', smul_mul_assoc, h.e_t_t_e hc, smul_smul] at h1
  have h2 := hf (r' * (c - z * δ + z * c') * (r * c) - c') (by rw [sub_smul, h1, sub_self])
  linear_combination -h2 + (c * (c - z * δ + z * c')) * h.rr'

/-- **The equation for the scalar `c`.** -/
theorem scalar_eq (hc : e₁ * t₂ * e₁ = c • e₁) (hc' : e₁ * e₂ * e₁ = c' • e₁)
    (hf : ∀ a : K, a • e₁ = 0 → a = 0) :
    z * ((c * r - 1) * (r * δ - c) *
      (δ + 2 * c * r + c * z + c * r * z ^ 2 - c ^ 2 * r * z)) = 0 := by
  have h1 := h.e_e_t_t hc
  rw [h.e_e hc hc', smul_mul_assoc] at h1
  have h2 : e₁ * t₂ * t₁ * (t₁ * t₂) = e₁ + z • (e₁ * t₂) - (z * r) • (e₁ * e₂) +
      (z * r) • (e₁ * t₂ * t₁) - (z * r * c) • (e₁ * t₂) := by
    calc e₁ * t₂ * t₁ * (t₁ * t₂) = e₁ * t₂ * (t₁ * t₁) * t₂ := by simp only [mul_assoc]
      _ = e₁ * (t₂ * t₂) + z • (e₁ * (t₂ * t₁ * t₂)) - (z * r) • (e₁ * t₂ * e₁ * t₂) := by
        rw [h.skein₁, mul_sub, mul_add, mul_one, sub_mul, add_mul, mul_smul_comm, mul_smul_comm,
          smul_mul_assoc, smul_mul_assoc]
        simp only [mul_assoc]
      _ = _ := by
        rw [hc, h.skein₂, ← h.braid, mul_sub, mul_add, mul_one, mul_smul_comm, mul_smul_comm,
          ← mul_assoc, ← mul_assoc, h.et₁]
        simp only [smul_mul_assoc]
        module
  have h3 := congrArg (· * e₁) h1
  simp only [h2, smul_mul_assoc, add_mul, sub_mul, hc, hc', h.ee₁, h.e_t_t_e hc] at h3
  have h4 := hf (r' * (c - z * δ + z * c') *
    (δ + z * c - z * r * c' + z * r * (r * c) - z * r * c * c) - r * c * δ) (by
      rw [sub_smul, sub_eq_zero]
      refine Eq.trans ?_ (h3.trans (smul_smul _ _ _))
      module)
  have h5 := h.loop_two hc hc' hf
  linear_combination (r ^ 2 * (1 - z * c) ^ 2) * h4 - (r ^ 2 * z * (-r' * (-(c - z * δ + z * c') *
      c * r * z + (c - z * δ + z * c') * r - c ^ 3 * r * z ^ 2 + c ^ 2 * r ^ 2 * z ^ 2 + 2 * c ^ 2
      * r * z + c ^ 2 * z ^ 2 - c * δ * r * z ^ 2 + c * δ * z - c * r ^ 2 * z - c * z - δ))) * h5 +
    (-c ^ 4 * r ^ 2 * z ^ 2 + c ^ 3 * δ * r ^ 2 * z ^ 3 + c ^ 3 * r ^ 3 * z ^ 2 +
      2 * c ^ 3 * r ^ 2 * z + 2 * c ^ 3 * r * z ^ 2 - c ^ 2 * δ * r ^ 3 * z ^ 3 -
      3 * c ^ 2 * δ * r ^ 2 * z ^ 2 - c ^ 2 * δ * r * z ^ 3 + c ^ 2 * δ * r * z -
      c ^ 2 * r ^ 3 * z - 2 * c ^ 2 * r * z - c ^ 2 * z ^ 2 + c * δ ^ 2 * r ^ 2 * z ^ 3 -
      c * δ ^ 2 * r * z ^ 2 + c * δ * r ^ 3 * z ^ 2 + 2 * c * δ * r * z ^ 2 - c * δ * z +
      δ ^ 2 * r * z) * h.rr' +
    (c ^ 3 * r ^ 2 * z ^ 2 - c ^ 2 * r ^ 2 * z - c ^ 2 * r * z ^ 2 + c * δ * r ^ 2 * z ^ 2 +
      c * δ * r ^ 2 - c * δ * r * z) * h.loop

/-- **`e₁ t₂ e₁ = r⁻¹ e₁`**, when the other factors of `scalar_eq` can be cancelled. -/
theorem scalar_eq_inv (hc : e₁ * t₂ * e₁ = c • e₁) (hc' : e₁ * e₂ * e₁ = c' • e₁)
    (hf : ∀ a : K, a • e₁ = 0 → a = 0) (hz : IsRegular z) (h1 : IsRegular (r * δ - c))
    (h2 : IsRegular (δ + 2 * c * r + c * z + c * r * z ^ 2 - c ^ 2 * r * z)) : c = r' := by
  have h3 := hz.left ((h.scalar_eq hc hc' hf).trans (mul_zero z).symm)
  have h4 := h1.right ((h2.right (h3.trans (zero_mul _).symm)).trans (zero_mul _).symm)
  have h6 : c * r - 1 = 0 := h4
  linear_combination r' * h6 - c * h.rr'

/-- The half twist `t₁ t₂ t₁` exchanges `e₁` and `e₂`. -/
lemma twist_e : t₁ * t₂ * t₁ * e₁ = e₂ * (t₁ * t₂ * t₁) := by
  rw [mul_assoc, h.te₁, mul_smul_comm, h.slide₁, h.braid,
    show e₂ * (t₂ * t₁ * t₂) = e₂ * t₂ * (t₁ * t₂) by simp only [mul_assoc], h.et₂, smul_mul_assoc]

lemma twist_t : t₁ * t₂ * t₁ * t₂ = t₁ * (t₁ * t₂ * t₁) := by
  calc t₁ * t₂ * t₁ * t₂ = t₁ * (t₂ * t₁ * t₂) := by simp only [mul_assoc]
    _ = _ := by rw [← h.braid]

lemma exists_twist_inv : ∃ v, t₁ * t₂ * t₁ * v = 1 := by
  have i1 := h.mul_inv
  have i2 := h.swap.mul_inv
  set u₁ := t₁ - z • 1 + z • e₁
  set u₂ := t₂ - z • 1 + z • e₂
  refine ⟨u₁ * u₂ * u₁, ?_⟩
  calc t₁ * t₂ * t₁ * (u₁ * u₂ * u₁) = t₁ * (t₂ * (t₁ * u₁) * u₂) * u₁ := by
        simp only [mul_assoc]
    _ = 1 := by rw [i1, mul_one, i2, mul_one, i1]

/-- The scalar for the pair in the other order. -/
lemma swap_scalar (hc : e₁ * t₂ * e₁ = c • e₁) : e₂ * t₁ * e₂ = c • e₂ := by
  obtain ⟨v, hv⟩ := h.exists_twist_inv
  have he := h.twist_e
  have ht := h.twist_t
  set w := t₁ * t₂ * t₁
  calc e₂ * t₁ * e₂ = e₂ * (t₁ * (e₂ * w)) * v := by
        rw [mul_assoc, mul_assoc, mul_assoc, mul_assoc, hv, mul_one]
    _ = e₂ * (t₁ * w) * e₁ * v := by rw [← he]; simp only [mul_assoc]
    _ = w * (e₁ * t₂ * e₁) * v := by
      rw [← ht, ← mul_assoc e₂ w t₂, ← he]; simp only [mul_assoc]
    _ = c • e₂ := by rw [hc, mul_smul_comm, he, smul_mul_assoc, mul_assoc, hv, mul_one]

/-- If `c = r⁻¹` then `e₁ e₂ e₁ = c' e₁` with `c' = 1`, provided `1 - z r⁻¹` can be cancelled. -/
lemma loop_two_eq_one (hc : e₁ * t₂ * e₁ = r' • e₁) (hc' : e₁ * e₂ * e₁ = c' • e₁)
    (hf : ∀ a : K, a • e₁ = 0 → a = 0) (hz : ∀ a : K, a * (r - z) = 0 → a = 0) : c' = 1 := by
  have h1 := h.loop_two hc hc' hf
  refine sub_eq_zero.1 (hz _ ?_)
  linear_combination r * h1 - h.loop + (r' - z * δ + z * c') * h.rr'

lemma ett (hc : e₁ * t₂ * e₁ = r' • e₁) (hc' : e₁ * e₂ * e₁ = e₁) :
    e₁ * t₂ * t₁ = e₁ * e₂ := by
  rw [h.e_e hc (hc'.trans (one_smul K e₁).symm),
    show r' * (r' - z * δ + z * 1) = 1 by linear_combination h.rr' - r' * h.loop, one_smul]

lemma swap_loop (hc' : e₁ * e₂ * e₁ = e₁) :
    e₂ * e₁ * e₂ = e₂ := by
  obtain ⟨v, hv⟩ := h.exists_twist_inv
  have he := h.twist_e
  have he' : t₁ * t₂ * t₁ * e₂ = e₁ * (t₁ * t₂ * t₁) := by rw [h.braid, h.swap.twist_e]
  set w := t₁ * t₂ * t₁
  have h1 : e₂ * e₁ * e₂ * w = e₂ * w := by
    rw [mul_assoc, ← he, ← mul_assoc, mul_assoc e₂, ← he', ← mul_assoc, ← he, mul_assoc,
      mul_assoc, ← mul_assoc e₁, hc']
  calc e₂ * e₁ * e₂ = e₂ * e₁ * e₂ * w * v := by rw [mul_assoc _ w v, hv, mul_one]
    _ = e₂ := by rw [h1, mul_assoc, hv, mul_one]

end ThreeStrand

variable {z r r' δ : K}

/-- **Reduction to adjacent pairs.** The relations hold if the `t_i` satisfy the far commutation
relations, `z r` is a unit, every adjacent pair satisfies the relations `ThreeStrand`, and
`e_i t_{i+1} e_i = r⁻¹ e_i`, `e_i e_{i+1} e_i = e_i`. -/
theorem IsBMWRep.of_adjacent {m : ℕ} {t e : Fin m → A} (hu : IsUnit (z * r))
    (single : ∀ i, t i * t i = 1 + z • t i - (z * r) • e i)
    (te : ∀ i, t i * e i = r • e i) (et : ∀ i, e i * t i = r • e i)
    (ee : ∀ i, e i * e i = δ • e i)
    (far : ∀ i j : Fin m, (i : ℕ) + 2 ≤ j → t i * t j = t j * t i)
    (adj : ∀ i j : Fin m, (i : ℕ) + 1 = j → ThreeStrand z r r' δ (t i) (t j) (e i) (e j) ∧
      e i * t j * e i = r' • e i ∧ e i * e j * e i = e i) :
    IsBMWRep m z r r' δ t e := by
  obtain ⟨u, hu⟩ := hu
  have hv : (↑u⁻¹ : K) * (z * r) = 1 := by rw [← hu, Units.inv_mul]
  have he (i) : e i = (↑u⁻¹ : K) • (1 + z • t i - t i * t i) := by
    rw [single, sub_sub_cancel, smul_smul, hv, one_smul]
  have hte {i : Fin m} {x : A} (hx : Commute (t i) x) : Commute (e i) x := by
    rw [he]
    exact (((Commute.one_left x).add_left (hx.smul_left z)).sub_left
      (hx.mul_left hx)).smul_left _
  have hf (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) : Commute (t i) (t j) := far i j h
  exact {
    tt_far := far
    te_far := fun i j h => (hte (hf i j h).symm).symm
    et_far := fun i j h => hte (hf i j h)
    ee_far := fun i j h => hte (hte (hf i j h).symm).symm
    braid := fun i j h => (adj i j h).1.braid
    skein := single
    te := te
    et := et
    ee := ee
    eee := fun i j h => (adj i j h).2.2
    eee' := fun i j h => (adj i j h).1.swap_loop (adj i j h).2.2
    tte := fun i j h => by
      obtain ⟨h0, h1, h2⟩ := adj i j h
      rw [h0.slide₁, ← mul_assoc, h0.swap.ett (h0.swap_scalar h1) (h0.swap_loop h2)]
    tte' := fun i j h => by
      obtain ⟨h0, h1, h2⟩ := adj i j h
      rw [h0.slide₂, ← mul_assoc, h0.ett h1 h2]
    ett := fun i j h => (adj i j h).1.ett (adj i j h).2.1 (adj i j h).2.2
    ett' := fun i j h => by
      obtain ⟨h0, h1, h2⟩ := adj i j h
      exact h0.swap.ett (h0.swap_scalar h1) (h0.swap_loop h2)
    ete := fun i j h => (adj i j h).2.1
    ete' := fun i j h => (adj i j h).1.swap_scalar (adj i j h).2.1 }

/-- The relations `ThreeStrand` for a braid pair: the two slide relations and the relations of the
second generator follow from the relations of the first, because `e_i` is a polynomial in `t_i`. -/
theorem ThreeStrand.of_braid {t₁ t₂ e₁ e₂ : A} (hu : IsUnit (z * r)) (rr' : r * r' = 1)
    (loop : z * δ = z + r' - r) (braid : t₁ * t₂ * t₁ = t₂ * t₁ * t₂)
    (skein₁ : t₁ * t₁ = 1 + z • t₁ - (z * r) • e₁)
    (skein₂ : t₂ * t₂ = 1 + z • t₂ - (z * r) • e₂)
    (te₁ : t₁ * e₁ = r • e₁) (te₂ : t₂ * e₂ = r • e₂) (et₁ : e₁ * t₁ = r • e₁)
    (et₂ : e₂ * t₂ = r • e₂) (ee₁ : e₁ * e₁ = δ • e₁) (ee₂ : e₂ * e₂ = δ • e₂) :
    ThreeStrand z r r' δ t₁ t₂ e₁ e₂ := by
  obtain ⟨u, hu⟩ := hu
  have hv : (↑u⁻¹ : K) * (z * r) = 1 := by rw [← hu, Units.inv_mul]
  have key {a b x y w : A} (ha : a * a = 1 + z • a - (z * r) • x)
      (hb : b * b = 1 + z • b - (z * r) • y) (hw : w * a = b * w) : w * x = y * w := by
    have hx : x = (↑u⁻¹ : K) • (1 + z • a - a * a) := by
      rw [ha, sub_sub_cancel, smul_smul, hv, one_smul]
    have hy : y = (↑u⁻¹ : K) • (1 + z • b - b * b) := by
      rw [hb, sub_sub_cancel, smul_smul, hv, one_smul]
    rw [hx, hy, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, mul_add, add_mul, mul_one,
      one_mul, mul_smul_comm, smul_mul_assoc, hw, ← mul_assoc, hw, mul_assoc, hw, mul_assoc]
  exact ⟨rr', loop, braid, skein₁, skein₂, te₁, te₂, et₁, et₂, ee₁, ee₂,
    key skein₁ skein₂ (by rw [braid, mul_assoc]),
    key skein₂ skein₁ (by rw [← braid, mul_assoc])⟩

end QOU.KohnoBCD
