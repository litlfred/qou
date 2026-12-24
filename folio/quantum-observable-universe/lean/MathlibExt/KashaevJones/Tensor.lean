import Mathlib.LinearAlgebra.DirectSum.Finsupp
import MathlibExt.KashaevJones.Fibre
import MathlibExt.KashaevJones.Matrices

/-!
# Pure tensors in `R^J ⊗ R^K`, and the numbers `s^k` and Gaussian binomials

`tp u v` is `u ⊗ v` in `(J × K) →₀ R`, and `tq u z` is `u ⊗ z` in `((J × K) × L) →₀ R` for `z ∈ (K × L) →₀ R`.
`ampL f`, `ampR g`, `last2 g` act on them as `f ⊗ 1`, `1 ⊗ g`, `1 ⊗ g`.

The Gaussian binomials satisfy both Pascal rules (`pascal₁`, `pascal₂`), the product rule `sBinom_mul`, and
`∑_n (-1)^n s^{-n(m)} [m+1 choose n] = 0` (`alt_sum`).

-- Ref: [murakami-murakami2001] §3
-/

namespace MathlibExt.KashaevJones

open Finsupp QuantumWeight

variable {R : Type*} [CommRing R] {J K L : Type*}

/-! ### Pure tensors -/

/-- `u ⊗ v`. -/
noncomputable def tp : (J →₀ R) →ₗ[R] (K →₀ R) →ₗ[R] (J × K →₀ R) :=
  (TensorProduct.mk R (J →₀ R) (K →₀ R)).compr₂ (finsuppTensorFinsupp' R J K).toLinearMap

theorem tp_single (a : J) (b : K) (c d : R) : tp (single a c) (single b d) = single (a, b) (c * d) := by
  simp [tp]

theorem tp_single_right (b : K) (u : J →₀ R) : tp u (single b (1 : R)) = mapDomain (fun a => (a, b)) u := by
  suffices h : (tp (R := R) (J := J)).flip (single b (1 : R)) = lmapDomain R R fun a => (a, b) from
    LinearMap.congr_fun h u
  refine lhom_ext' fun a => LinearMap.ext_ring ?_
  simp [tp_single]

theorem tp_single_left (a : J) (v : K →₀ R) : tp (single a (1 : R)) v = mapDomain (fun b => (a, b)) v := by
  suffices h : tp (R := R) (J := J) (K := K) (single a (1 : R)) = lmapDomain R R fun b => (a, b) from
    LinearMap.congr_fun h v
  refine lhom_ext' fun b => LinearMap.ext_ring ?_
  simp [tp_single]

theorem ampL_tp (f : Op R J) (u : J →₀ R) (v : K →₀ R) : ampL f (tp u v) = tp (f u) v := by
  suffices h : (tp (R := R) (J := J) (K := K)).compr₂ (ampL f) = tp ∘ₗ f from
    LinearMap.congr_fun (LinearMap.congr_fun h u) v
  refine lhom_ext' fun a => LinearMap.ext_ring (lhom_ext' fun b => LinearMap.ext_ring ?_)
  simp only [LinearMap.comp_apply, lsingle_apply, LinearMap.compr₂_apply]
  rw [tp_single, mul_one, ampL_single, tp_single_right]

theorem ampR_tp (f : Op R K) (u : J →₀ R) (v : K →₀ R) : ampR f (tp u v) = tp u (f v) := by
  suffices h : (tp (R := R) (J := J) (K := K)).compr₂ (ampR f) = (tp (R := R) (J := J) (K := K)).compl₂ f from
    LinearMap.congr_fun (LinearMap.congr_fun h u) v
  refine lhom_ext' fun a => LinearMap.ext_ring (lhom_ext' fun b => LinearMap.ext_ring ?_)
  simp only [LinearMap.comp_apply, lsingle_apply, LinearMap.compr₂_apply, LinearMap.compl₂_apply]
  rw [tp_single, mul_one, ampR_single, tp_single_left]

/-- `u ⊗ z`, for `z ∈ R^K ⊗ R^L`. -/
noncomputable def tq : (J →₀ R) →ₗ[R] (K × L →₀ R) →ₗ[R] ((J × K) × L →₀ R) :=
  (tp (R := R) (J := J) (K := K × L)).compr₂ (lmapDomain R R (Equiv.prodAssoc J K L).symm)

theorem tq_single_left (a : J) (z : K × L →₀ R) :
    tq (single a (1 : R)) z = mapDomain (fun p : K × L => ((a, p.1), p.2)) z := by
  rw [tq, LinearMap.compr₂_apply, tp_single_left, lmapDomain_apply, ← mapDomain_comp]; rfl

theorem tq_tp (u : J →₀ R) (v : K →₀ R) (w : L →₀ R) : tq u (tp v w) = tp (tp u v) w := by
  suffices h : (tp (R := R) (J := K) (K := L)).compr₂ (tq u) = tp ∘ₗ tp u from
    LinearMap.congr_fun (LinearMap.congr_fun h v) w
  refine lhom_ext' fun b => LinearMap.ext_ring (lhom_ext' fun c => LinearMap.ext_ring ?_)
  simp only [LinearMap.comp_apply, lsingle_apply, LinearMap.compr₂_apply]
  suffices h : (tq (R := R) (J := J)).flip (tp (single b 1) (single c 1)) =
      (tp (R := R) (K := L)).flip (single c 1) ∘ₗ (tp (R := R) (J := J)).flip (single b 1) from
    LinearMap.congr_fun h u
  refine lhom_ext' fun a => LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, lsingle_apply, LinearMap.flip_apply]
  rw [tq_single_left, tp_single, tp_single, tp_single, mapDomain_single, mul_one, mul_one]

theorem last2_tq (g : Op R (K × L)) (u : J →₀ R) (z : K × L →₀ R) : last2 g (tq u z) = tq u (g z) := by
  suffices h : last2 g ∘ₗ (tq (R := R) (J := J)).flip z = (tq (R := R) (J := J)).flip (g z) from
    LinearMap.congr_fun h u
  refine lhom_ext' fun a => LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, lsingle_apply, LinearMap.flip_apply]
  rw [tq_single_left, last2_map, tq_single_left]

theorem last2_tp (g : Op R (K × L)) (u : J →₀ R) (v : K →₀ R) (w : L →₀ R) :
    last2 g (tp (tp u v) w) = tq u (g (tp v w)) := by rw [← tq_tp, last2_tq]

/-! ### Powers of `r` and Gaussian binomials -/

section Numbers

variable (r : Rˣ)

theorem zp_add (a b : ℤ) : zp r (a + b) = zp r a * zp r b := by
  rw [zp, zpow_add, Units.val_mul]; rfl

theorem zp_zero : zp r 0 = 1 := by simp [zp]

theorem zp_nat (n : ℕ) : ((r ^ 2 : Rˣ) : R) ^ n = zp r (2 * n) := by
  rw [zp, zpow_mul, ← Units.val_pow_eq_pow_val]; norm_cast

theorem zp_nat_inv (n : ℕ) : (((r ^ 2)⁻¹ : Rˣ) : R) ^ n = zp r (-2 * n) := by
  rw [zp, zpow_mul, ← Units.val_pow_eq_pow_val, zpow_neg]; norm_cast

theorem sBinom_zero (n : ℕ) : sBinom r n 0 = 1 := qBinom_zero _ n

theorem sBinom_eq_zero {n k : ℕ} (h : n < k) : sBinom r n k = 0 := qBinom_eq_zero _ h

theorem sBinom_self (n : ℕ) : sBinom r n n = 1 := by
  rw [sBinom, qBinom_symm _ n n 0 (by omega), qBinom_zero]

/-- `[n+1 choose k+1] = s^{k+1} [n choose k+1] + s^{-(n-k)} [n choose k]`. -/
theorem pascal₁ {n k : ℕ} (h : k ≤ n) (α : ℤ) : zp r α * sBinom r (n + 1) (k + 1) =
    zp r (α + 2 * (k + 1)) * sBinom r n (k + 1) + zp r (α - 2 * ((n : ℤ) - k)) * sBinom r n k := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [sBinom, qBinom_pascal, zp_nat, zp_nat_inv, zp_add, sub_eq_add_neg α, zp_add]
  push_cast
  rw [show -(2 * ((k : ℤ) + m - k)) = -2 * m by ring]
  simp only [sBinom]; ring

/-- `[n+1 choose k+1] = s^{-(k+1)} [n choose k+1] + s^{n-k} [n choose k]`. -/
theorem pascal₂ {n k : ℕ} (h : k ≤ n) (α : ℤ) : zp r α * sBinom r (n + 1) (k + 1) =
    zp r (α - 2 * (k + 1)) * sBinom r n (k + 1) + zp r (α + 2 * ((n : ℤ) - k)) * sBinom r n k := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [sBinom, qBinom_pascal', zp_nat, zp_nat_inv, sub_eq_add_neg α, zp_add, zp_add]
  push_cast
  rw [show -(2 * ((k : ℤ) + 1)) = -2 * (k + 1) by ring, show (k : ℤ) + m - k = m by ring]
  simp only [sBinom]; ring

/-- `∑_{n ≤ m+1} (-1)^n s^{-nm} [m+1 choose n] = 0`. -/
theorem alt_sum (m : ℕ) :
    ∑ n ∈ Finset.range (m + 2), (-1) ^ n * zp r (-2 * n * m) * sBinom r (m + 1) n = 0 := by
  have key : ∀ M, M ≤ m + 1 → ∑ n ∈ Finset.range (M + 1), (-1) ^ n * zp r (-2 * n * m) * sBinom r (m + 1) n =
      (-1) ^ M * zp r (-2 * M * (m + 1)) * sBinom r m M := by
    intro M
    induction M with
    | zero => simp [sBinom_zero, zp_zero]
    | succ M ih =>
      intro hM
      rw [Finset.sum_range_succ, ih (by omega), mul_assoc _ (zp r (-2 * ((M + 1 : ℕ) : ℤ) * m)),
        pascal₂ r (by omega : M ≤ m)]
      push_cast
      rw [show -2 * ((M : ℤ) + 1) * m + 2 * (m - M) = -2 * M * (m + 1) by ring,
        show -2 * ((M : ℤ) + 1) * m - 2 * (M + 1) = -2 * (M + 1) * (m + 1) by ring]
      ring
  rw [key (m + 1) le_rfl, sBinom_eq_zero r (Nat.lt_succ_self m), mul_zero]

/-- `∏_{k=1}^n (s^k - s^{-k})`. -/
def sFact (n : ℕ) : R := ∏ k ∈ Finset.range n, (zp r (2 * (k + 1)) - zp r (-2 * (k + 1)))

theorem sFact_succ (n : ℕ) :
    sFact r (n + 1) = sFact r n * (zp r (2 * (n + 1)) - zp r (-2 * (n + 1))) := Finset.prod_range_succ _ _

theorem sBinom_ratio {n k : ℕ} (h : k ≤ n) :
    (zp r (2 * (k + 1)) - zp r (-2 * (k + 1))) * sBinom r n (k + 1) =
      (zp r (2 * ((n : ℤ) - k)) - zp r (-2 * ((n : ℤ) - k))) * sBinom r n k := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
  have := qBinom_ratio (r ^ 2) _ k m rfl
  simp only [zp_nat, zp_nat_inv] at this
  push_cast at this ⊢
  rw [show (k : ℤ) + m - k = m by ring]
  exact this

theorem sBinom_fact {n k : ℕ} (h : k ≤ n) : sBinom r n k * sFact r k * sFact r (n - k) = sFact r n := by
  induction k with
  | zero => simp [sBinom_zero, sFact]
  | succ k ih =>
    rw [← ih (by omega), sFact_succ, show n - k = n - (k + 1) + 1 by omega, sFact_succ]
    have h1 := sBinom_ratio r (by omega : k ≤ n)
    have h2 : (((n - (k + 1) : ℕ) : ℤ) + 1) = (n : ℤ) - k := by omega
    rw [h2]
    linear_combination (sFact r k * sFact r (n - (k + 1))) * h1

/-- The product rule, when no `s^k - s^{-k}` with `k ≥ 1` is a zero divisor. -/
theorem sBinom_mul_of_regular (hr : ∀ n, IsRegular (sFact r n)) {l p q : ℕ} (h : p + q ≤ l) :
    sBinom r l p * sBinom r (l - p) q = sBinom r l (p + q) * sBinom r (p + q) p := by
  have h1 := sBinom_fact r (by omega : p ≤ l)
  have h2 := sBinom_fact r (by omega : q ≤ l - p)
  have h3 := sBinom_fact r h
  have h4 := sBinom_fact r (by omega : p ≤ p + q)
  rw [Nat.add_sub_cancel_left] at h4
  rw [show l - p - q = l - (p + q) by omega] at h2
  apply (hr p).left; apply (hr q).left; apply (hr (l - (p + q))).left
  dsimp only
  linear_combination sBinom r l p * sFact r p * h2 + h1 - h3 - sBinom r l (p + q) * sFact r (l - (p + q)) * h4

end Numbers

section Map

variable {S : Type*} [CommRing S] (φ : R →+* S) (r : Rˣ)

theorem map_zp (k : ℤ) : φ (zp r k) = zp (Units.map φ.toMonoidHom r) k := by
  rw [zp, zp, ← map_zpow]; rfl

theorem map_sBinom (n k : ℕ) : φ (sBinom r n k) = sBinom (Units.map φ.toMonoidHom r) n k := by
  rw [sBinom, sBinom, map_qBinom, map_pow]

end Map

end MathlibExt.KashaevJones
