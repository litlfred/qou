import MathlibExt.DualQuasiBialgebra.ExteriorPowers
import MathlibExt.ElementaryStrand

/-!
# A strand with the quantum crossing is elementary

`Y` is a comodule with a basis of `n ≥ 2` letters, on which its crossing is the quantum crossing with unit parameters `q`
and `r`, over a commutative ring `R`.

* `QuantumLetters.onlyScalars`: if `q² - 1` is no zero divisor, every endomorphism of `Y` is a scalar. An endomorphism can
  be pulled through the crossing, and this is enough.
* `QuantumLetters.infiniteOrder`: if `q` is not a root of unity, no number of full turns of `Y` around itself is the
  identity. The turn multiplies `e₀ ⊗ e₀` by `(r q)²` and the antisymmetric tensor by `(r q⁻¹)²`.
* `QuantumLetters.elementary`: both together.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt.KoszulPair MathlibExt.ForceOfAStrand MathlibExt.MugerCentre
open Module MathlibExt.StrandsSplit

namespace DualQuasiBialgebra.Comod

universe u w

variable {R : Type u} {H : Type w} [CommRing R] [Ring H] [Bialgebra R H] [BraidedCategory (Comod (ofBialgebra R H))]
  {Y : Comod (ofBialgebra R H)} {n : ℕ} {e : Basis (Fin n) R Y.carrier} {q r : Rˣ}

/-- The crossing on two letters. -/
theorem QuantumLetters.apply (hβ : QuantumLetters Y e q r) (i j : Fin n) : (β_ Y Y).hom.lin (e i ⊗ₜ[R] e j) =
    (if i = j then (r * q : R) else r) • (e j ⊗ₜ[R] e i : Y.carrier ⊗[R] Y.carrier) +
      if i < j then (r * (q - (q⁻¹ : Rˣ)) : R) • (e i ⊗ₜ[R] e j : Y.carrier ⊗[R] Y.carrier) else 0 :=
  (hβ i j).trans (sum_crossing_smul q r i j fun a b => (e a ⊗ₜ[R] e b : Y.carrier ⊗[R] Y.carrier))

omit [BraidedCategory (Comod (ofBialgebra R H))] in
theorem repr_pair (x y a b : Fin n) : (e.tensorProduct e).repr (e x ⊗ₜ[R] e y) (a, b) = if a = x ∧ b = y then 1 else 0 := by
  rw [Basis.tensorProduct_repr_tmul_apply, e.repr_self, e.repr_self, Finsupp.single_apply, Finsupp.single_apply]
  by_cases h1 : x = a <;> by_cases h2 : y = b <;> simp [h1, h2, eq_comm]

/-- The matrix of an endomorphism commutes with the crossing. -/
theorem QuantumLetters.entries (hβ : QuantumLetters Y e q r) (f : Y ⟶ Y) (i j a b : Fin n) :
    (if a = j then (if b = j then (r * q : R) else r) * e.repr (f.lin (e i)) b else 0) +
      (if b = j ∧ a < j then (r * (q - (q⁻¹ : Rˣ)) : R) * e.repr (f.lin (e i)) a else 0) =
    (if a = j then (if i = j then (r * q : R) else r) * e.repr (f.lin (e i)) b else 0) +
      (if i < j ∧ a = i then (r * (q - (q⁻¹ : Rˣ)) : R) * e.repr (f.lin (e j)) b else 0) := by
  have h : (β_ Y Y).hom.lin (f.lin (e i) ⊗ₜ[R] e j) =
      TensorProduct.map .id f.lin ((β_ Y Y).hom.lin (e i ⊗ₜ[R] e j)) :=
    LinearMap.congr_fun (congrArg Hom.lin (BraidedCategory.braiding_naturality_left f Y)) (e i ⊗ₜ[R] e j)
  have h1 : ∀ y : Y.carrier, (e.tensorProduct e).repr ((β_ Y Y).hom.lin (y ⊗ₜ[R] e j)) (a, b) =
      (if a = j then (if b = j then (r * q : R) else r) * e.repr y b else 0) +
        (if b = j ∧ a < j then (r * (q - (q⁻¹ : Rˣ)) : R) * e.repr y a else 0) := by
    intro y
    refine LinearMap.congr_fun (f := Finsupp.lapply (a, b) ∘ₗ (e.tensorProduct e).repr.toLinearMap ∘ₗ (β_ Y Y).hom.lin ∘ₗ
      (TensorProduct.mk R Y.carrier Y.carrier).flip (e j)) (g :=
        (if a = j then (if b = j then (r * q : R) else r) • e.coord b else 0) +
          (if b = j ∧ a < j then (r * (q - (q⁻¹ : Rˣ)) : R) • e.coord a else 0)) (e.ext fun m => ?_) y |>.trans ?_
    · change (e.tensorProduct e).repr ((β_ Y Y).hom.lin (e m ⊗ₜ[R] e j)) (a, b) =
        (if a = j then (if b = j then (r * q : R) else r) • e.coord b else 0) (e m) +
          (if b = j ∧ a < j then (r * (q - (q⁻¹ : Rˣ)) : R) • e.coord a else 0) (e m)
      rw [hβ.apply, map_add, Finsupp.add_apply, map_smul, Finsupp.smul_apply, repr_pair]
      congr 1
      · by_cases haj : a = j <;> by_cases hbm : b = m
        · subst hbm; by_cases hbj : b = j <;> simp [haj, hbj]
        · by_cases hbj : b = j <;> simp [haj, hbj, Finsupp.single_apply] <;> grind
        · simp [haj]
        · simp [haj]
      · by_cases ham : a = m
        · subst ham; by_cases h1 : a < j <;> by_cases h2 : b = j <;> simp [h1, h2]
        · by_cases h1 : m < j <;> by_cases h2 : b = j ∧ a < j <;>
            simp [h1, h2, ham, Finsupp.single_apply]
    · split_ifs <;> simp
  have h3 : ∀ x y : Fin n, (e.tensorProduct e).repr (TensorProduct.map .id f.lin (e x ⊗ₜ[R] e y)) (a, b) =
      if a = x then e.repr (f.lin (e y)) b else 0 := fun x y => by
    rw [TensorProduct.map_tmul, LinearMap.id_apply, Basis.tensorProduct_repr_tmul_apply, e.repr_self, Finsupp.single_apply]
    simp only [eq_comm (a := a), smul_eq_mul, mul_ite, _root_.mul_one, MulZeroClass.mul_zero]
  have h2 := congrArg (fun z => (e.tensorProduct e).repr z (a, b)) h
  rw [← h1, h2, hβ.apply, map_add, map_add, Finsupp.add_apply, map_smul, map_smul, Finsupp.smul_apply, h3]
  congr 1
  · simp only [smul_eq_mul, mul_ite, MulZeroClass.mul_zero]
  · by_cases hij : i < j
    · rw [ite_eq_left hij, map_smul, map_smul, Finsupp.smul_apply, h3]
      simp [hij]
    · simp [hij]

/-- **Only scalars** are endomorphisms of `Y`, if `q² - 1` is no zero divisor. -/
theorem QuantumLetters.onlyScalars (hβ : QuantumLetters Y e q r) (hn : 2 ≤ n)
    (hq : ∀ x : R, x * ((q : R) ^ 2 - 1) = 0 → x = 0) : OnlyScalars R Y := by
  intro f
  have hqq : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  have hd : ∀ x : R, (r * (q - (q⁻¹ : Rˣ)) : R) * x = 0 → x = 0 := fun x hx => hq x (by
    linear_combination ((r⁻¹ : Rˣ) : R) * q * hx - x * ((q : R) ^ 2 - 1) * Units.inv_mul r +
      (((r⁻¹ : Rˣ) : R) * r * x) * hqq)
  have hd1 : ∀ x : R, x * ((q : R) - 1) = 0 → x = 0 := fun x hx => hq x (by linear_combination ((q : R) + 1) * hx)
  have hoff : ∀ i b, b ≠ i → e.repr (f.lin (e i)) b = 0 := fun i b hb => by
    have h := hβ.entries f i b b b
    simp only [ite_true, lt_irrefl, and_false, ite_false, add_zero, hb.symm] at h
    have h' : ¬ (i < b ∧ b = i) := fun h => hb h.2
    rw [ite_eq_right h', add_zero] at h
    exact hd1 _ (by linear_combination ((r⁻¹ : Rˣ) : R) * h - e.repr (f.lin (e i)) b * ((q : R) - 1) * Units.inv_mul r)
  have hdiag : ∀ i j, i < j → e.repr (f.lin (e i)) i = e.repr (f.lin (e j)) j := fun i j hij => by
    have h := hβ.entries f i j i j
    simp only [hij.ne, hij, ite_false, and_self, ite_true, _root_.zero_add] at h
    exact sub_eq_zero.1 (hd _ (by rw [mul_sub, h, sub_self]))
  let z : Fin n := ⟨0, by omega⟩
  have hz : ∀ i, e.repr (f.lin (e i)) i = e.repr (f.lin (e z)) z := fun i => by
    rcases (Nat.zero_le i.1).eq_or_lt with h | h
    · rw [show i = z from Fin.ext h.symm]
    · exact (hdiag z i h).symm
  refine ⟨e.repr (f.lin (e z)) z, Hom.ext (e.ext fun i => e.repr.injective (Finsupp.ext fun b => ?_))⟩
  have h1 : e.repr ((e.repr (f.lin (e z)) z • 𝟙 Y : Y ⟶ Y).lin (e i)) b =
      e.repr (f.lin (e z)) z * (Finsupp.single i (1 : R)) b := by
    change e.repr (e.repr (f.lin (e z)) z • e i) b = _
    rw [map_smul, Finsupp.smul_apply, e.repr_self, smul_eq_mul]
  rw [h1]
  by_cases hb : b = i
  · subst hb; rw [hz, Finsupp.single_eq_same, _root_.mul_one]
  · rw [hoff i b hb, Finsupp.single_eq_of_ne hb, MulZeroClass.mul_zero]

/-- The full turn on a vector that the crossing multiplies by `c`. -/
theorem turns_eigen {c : R} {x : Y.carrier ⊗[R] Y.carrier} (hx : (β_ Y Y).hom.lin x = c • x) :
    ∀ m : ℕ, (turns Y m).lin x = c ^ (2 * m) • x
  | 0 => by rw [Nat.mul_zero, pow_zero, one_smul]; rfl
  | m + 1 => by
    change (β_ Y Y).hom.lin ((β_ Y Y).hom.lin ((turns Y m).lin x)) = _
    rw [turns_eigen hx m, map_smul, map_smul, hx, map_smul, hx, smul_smul, smul_smul]
    congr 1; ring

/-- **The full turn has infinite order**, if `q` is not a root of unity. -/
theorem QuantumLetters.infiniteOrder (hβ : QuantumLetters Y e q r) (hn : 2 ≤ n)
    (hq : ∀ m : ℕ, 0 < m → (q : R) ^ m ≠ 1) : InfiniteOrder Y := by
  intro m hm h
  let i : Fin n := ⟨0, by omega⟩
  let j : Fin n := ⟨1, by omega⟩
  have hij : i < j := Nat.zero_lt_one
  have hqq : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  have hrep : ∀ (x : Y.carrier ⊗[R] Y.carrier) (c : R) (p : Fin n × Fin n), (β_ Y Y).hom.lin x = c • x →
      (e.tensorProduct e).repr x p = 1 → c ^ (2 * m) = 1 := fun x c p hx h1 => by
    have h2 := (turns_eigen hx m).symm.trans (LinearMap.congr_fun (congrArg Hom.lin h) x)
    have h3 := congrArg (fun z => (e.tensorProduct e).repr z p) h2
    simpa [h1] using h3
  have h1 : (r * q : R) ^ (2 * m) = 1 := hrep (e i ⊗ₜ[R] e i) _ (i, i) (by
    rw [hβ.apply, ite_eq_left rfl, ite_eq_right (lt_irrefl _), add_zero]) (by
      simp [Basis.tensorProduct_repr_tmul_apply])
  have h2 : (-(r * (q⁻¹ : Rˣ)) : R) ^ (2 * m) = 1 := hrep (e i ⊗ₜ[R] e j - (q : R) • (e j ⊗ₜ[R] e i)) _ (i, j) (by
    rw [map_sub, map_smul, hβ.apply, hβ.apply, ite_eq_right hij.ne, ite_eq_left hij, ite_eq_right hij.ne',
      ite_eq_right hij.not_gt, add_zero, smul_sub, smul_smul, smul_smul]
    have e1 : (r * (q - (q⁻¹ : Rˣ)) : R) - q * r = -(r * (q⁻¹ : Rˣ)) := by ring
    have e2 : (-(r * (q⁻¹ : Rˣ)) * q : R) = -r := by linear_combination (-(r : R)) * hqq
    rw [e2, ← e1, sub_smul, neg_smul]; abel) (by
      simp [Basis.tensorProduct_repr_tmul_apply, hij.ne, hij.ne'])
  refine hq (4 * m) (by omega) ?_
  have h3 : ((q⁻¹ : Rˣ) : R) ^ (2 * m) * (q : R) ^ (2 * m) = 1 := by rw [← mul_pow, Units.inv_mul, one_pow]
  have h4 : ((r : R) ^ (2 * m)) * (q : R) ^ (2 * m) = 1 := by rw [← mul_pow]; exact h1
  have h5 : ((r : R) ^ (2 * m)) * ((q⁻¹ : Rˣ) : R) ^ (2 * m) = 1 := by
    rw [← mul_pow, ← h2, pow_mul, pow_mul, neg_sq]
  have h6 : (q : R) ^ (4 * m) = (q : R) ^ (2 * m) * (q : R) ^ (2 * m) := by rw [← pow_add]; congr 1; omega
  rw [h6]
  linear_combination h4 - (q : R) ^ (2 * m) * (q : R) ^ (2 * m) * h5 + (r : R) ^ (2 * m) * (q : R) ^ (2 * m) * h3

/-- **`Y` is elementary** if `q² - 1` is no zero divisor and `q` is not a root of unity. -/
theorem QuantumLetters.elementary (hβ : QuantumLetters Y e q r) (hn : 2 ≤ n)
    (hq : ∀ x : R, x * ((q : R) ^ 2 - 1) = 0 → x = 0) (hq' : ∀ m : ℕ, 0 < m → (q : R) ^ m ≠ 1) : Elementary R Y :=
  ⟨hβ.onlyScalars hn hq, hβ.infiniteOrder hn hq'⟩

end DualQuasiBialgebra.Comod
