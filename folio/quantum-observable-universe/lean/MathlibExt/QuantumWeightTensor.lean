import MathlibExt.QuantumWeightModule
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# Tensor products of weight modules of `U_q(𝔤)`

Let `a` be a simply laced Cartan matrix (`a_{ij} ∈ {0, −1}` for `i ≠ j`) and `A` a commutative ring.
For weight modules `ρ` and `σ` in algebras `𝓔₁` and `𝓔₂`, the operators

  `Δ(E_i) = E_i ⊗ K_i + 1 ⊗ E_i`,  `Δ(F_i) = F_i ⊗ 1 + K_i⁻¹ ⊗ F_i`,
  `Δ(P_μ) = ∑_ν P_ν ⊗ P_{μ−ν}`

form a weight module in `𝓔₁ ⊗ 𝓔₂` (`tensorAlg`), so `M ⊗ N` is a weight module (`tensor`). Here
`K_i = ∑_μ q_i^{μ_i} P_μ`.

The relation of `E_i` and `F_i` is the identity `[m] q^n + q^{−m} [n] = [m+n]` (`qIntZ_add`). For
the Serre relation write `Δ(E_i) = A + B` and `Δ(E_j) = C + D`, where
`A B = q² B A`, `B C = q C B`, `D A = q A D`. The words in `A, C` and those in `B, D` cancel by the
Serre relations of the factors, and the mixed words cancel in pairs (`serre_two_add`).

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §9.1
-/

open TensorProduct

namespace QuantumWeight

open UqSl2Mod

/-! ### Quantum integers -/

section Numbers

variable {A : Type*} [CommRing A] (q : Aˣ)

lemma qIntZ_natCast (n : ℕ) : qIntZ q n = qInt q n := by simp [qIntZ]

lemma qIntZ_neg_natCast (n : ℕ) : qIntZ q (-n) = -qInt q n := by
  unfold qIntZ
  split_ifs with h
  · obtain rfl : n = 0 := by omega
    simp
  · simp

lemma qIntZ_succ (m : ℤ) :
    qIntZ q (m + 1) = ((q ^ m : Aˣ) : A) + ((q⁻¹ : Aˣ) : A) * qIntZ q m := by
  rcases Int.eq_nat_or_neg m with ⟨n, rfl | rfl⟩
  · rw [show ((n : ℤ) + 1) = ((n + 1 : ℕ) : ℤ) by push_cast; rfl, qIntZ_natCast, qIntZ_natCast,
      qInt_succ, zpow_natCast, Units.val_pow_eq_pow_val]
  · cases n with
    | zero => simp [qIntZ]
    | succ n =>
      rw [show (-((n + 1 : ℕ) : ℤ) + 1) = -(n : ℤ) by push_cast; ring, qIntZ_neg_natCast,
        qIntZ_neg_natCast, qInt_succ', zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
      linear_combination qInt q n * q.inv_mul

lemma sub_mul_qIntZ (m : ℤ) : ((q : A) - ((q⁻¹ : Aˣ) : A)) * qIntZ q m =
    ((q ^ m : Aˣ) : A) - ((q ^ (-m) : Aˣ) : A) := by
  rcases Int.eq_nat_or_neg m with ⟨n, rfl | rfl⟩
  · rw [qIntZ_natCast, sub_mul_qInt, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val,
      Units.val_pow_eq_pow_val]
  · rw [qIntZ_neg_natCast, mul_neg, sub_mul_qInt, neg_neg, zpow_neg, zpow_natCast, ← inv_pow,
      Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, neg_sub]

/-- `[m] q^n + q^{−m} [n] = [m+n]`. -/
lemma qIntZ_add (m n : ℤ) : ((q ^ n : Aˣ) : A) * qIntZ q m + ((q ^ (-m) : Aˣ) : A) * qIntZ q n =
    qIntZ q (m + n) := by
  have step : ∀ n : ℤ, ((q ^ (n + 1) : Aˣ) : A) * qIntZ q m
        + ((q ^ (-m) : Aˣ) : A) * qIntZ q (n + 1) - qIntZ q (m + (n + 1))
      = ((q⁻¹ : Aˣ) : A) * (((q ^ n : Aˣ) : A) * qIntZ q m
        + ((q ^ (-m) : Aˣ) : A) * qIntZ q n - qIntZ q (m + n)) := by
    intro n
    rw [← add_assoc, qIntZ_succ, qIntZ_succ, zpow_add q m n, zpow_add_one q n, Units.val_mul,
      Units.val_mul]
    linear_combination ((q ^ n : Aˣ) : A) * sub_mul_qIntZ q m
  refine sub_eq_zero.mp ?_
  induction n using Int.induction_on with
  | zero => simp [qIntZ]
  | succ n ih => rw [step, ih, mul_zero]
  | pred n ih =>
    have h := step (-(n : ℤ) - 1)
    rw [sub_add_cancel, ih] at h
    have h2 := congrArg (fun z => (q : A) * z) h
    simp only [mul_zero] at h2
    rw [← mul_assoc, Units.mul_inv, one_mul] at h2
    exact h2.symm

end Numbers

/-! ### Serre expressions -/

section Serre

variable {A 𝓔 : Type*} [CommRing A] [Ring 𝓔] [Algebra A 𝓔] (c : Aˣ)

lemma serre_one_eq (x y : 𝓔) : serre c 1 x y = x * y - y * x := by
  simp [serre, Finset.sum_range_succ, qBinom, sub_eq_add_neg]

lemma serre_two_eq (x y : 𝓔) : serre c 2 x y =
    x * x * y - ((c : A) + ((c⁻¹ : Aˣ) : A)) • (x * y * x) + y * x * x := by
  simp only [serre, Finset.sum_range_succ, Finset.sum_range_zero, qBinom]
  simp [pow_two, sub_eq_add_neg, mul_assoc, add_comm]
  rw [← neg_smul]; congr 1; ring

/-- The Serre relation for `a_{ij} = 0` in a tensor product. -/
lemma serre_one_add {a b x y : 𝓔} (hbx : b * x = x * b) (hya : y * a = a * y)
    (h1 : serre c 1 a x = 0) (h2 : serre c 1 b y = 0) : serre c 1 (a + b) (x + y) = 0 := by
  rw [serre_one_eq] at *
  have : (a + b) * (x + y) - (x + y) * (a + b)
      = (a * x - x * a) + (b * y - y * b) + (b * x - x * b) - (y * a - a * y) := by noncomm_ring
  rw [this, h1, h2, hbx, hya]; simp

/-- The Serre relation for `a_{ij} = −1` in a tensor product. -/
lemma serre_two_add {a b x y : 𝓔}
    (hba : b * a = (((c⁻¹ : Aˣ) : A) * ((c⁻¹ : Aˣ) : A)) • (a * b))
    (hbx : b * x = (c : A) • (x * b)) (hya : y * a = (c : A) • (a * y))
    (h1 : serre c 2 a x = 0) (h2 : serre c 2 b y = 0) : serre c 2 (a + b) (x + y) = 0 := by
  have hc : (c : A) * ((c⁻¹ : Aˣ) : A) = 1 := c.mul_inv
  rw [serre_two_eq] at *
  set e := ((c⁻¹ : Aˣ) : A)
  set u := (c : A)
  -- words with two letters `a` and `y`, or two letters `b` and `x`
  have m1 : a * a * y - (u + e) • (a * y * a) + y * a * a = 0 := by
    have e1 : a * y * a = u • (a * a * y) := by rw [mul_assoc, hya, mul_smul_comm, mul_assoc]
    have e2 : y * a * a = (u * u) • (a * a * y) := by
      rw [hya, smul_mul_assoc, e1, smul_smul]
    rw [e1, e2]
    match_scalars
    linear_combination -hc
  have m2 : b * b * x - (u + e) • (b * x * b) + x * b * b = 0 := by
    have e1 : b * x * b = u • (x * b * b) := by rw [hbx, smul_mul_assoc]
    have e2 : b * b * x = (u * u) • (x * b * b) := by
      rw [mul_assoc, hbx, mul_smul_comm, ← mul_assoc, e1, smul_smul]
    rw [e1, e2]
    match_scalars
    linear_combination -hc
  have m3 : a * b * y + b * a * y - (u + e) • (a * y * b + b * y * a) + (y * a * b + y * b * a)
      = 0 := by
    have e1 : b * a * y = (e * e) • (a * b * y) := by rw [hba, smul_mul_assoc]
    have e2 : b * y * a = (u * (e * e)) • (a * b * y) := by
      rw [mul_assoc, hya, mul_smul_comm, ← mul_assoc, e1, smul_smul]
    have e3 : y * a * b = u • (a * y * b) := by rw [hya, smul_mul_assoc]
    have e4 : y * b * a = (e * e * u) • (a * y * b) := by
      rw [mul_assoc, hba, mul_smul_comm, ← mul_assoc, e3, smul_smul]
    rw [e1, e2, e3, e4]
    match_scalars
    · linear_combination (-(e * u) - 1 - e * e) * hc
    · linear_combination e * hc
  have m4 : a * b * x + b * a * x - (u + e) • (a * x * b + b * x * a) + (x * a * b + x * b * a)
      = 0 := by
    have e1 : a * b * x = u • (a * x * b) := by
      rw [mul_assoc, hbx, mul_smul_comm, mul_assoc]
    have e2 : b * a * x = (e * e * u) • (a * x * b) := by
      rw [hba, smul_mul_assoc, e1, smul_smul]
    have e4 : x * b * a = (e * e) • (x * a * b) := by
      rw [mul_assoc, hba, mul_smul_comm, ← mul_assoc]
    have e3 : b * x * a = (u * (e * e)) • (x * a * b) := by
      rw [hbx, smul_mul_assoc, e4, smul_smul]
    rw [e1, e2, e3, e4]
    match_scalars
    · linear_combination e * hc
    · linear_combination (-(e * u) - 1 - e * e) * hc
  have key : (a + b) * (a + b) * (x + y) - (u + e) • ((a + b) * (x + y) * (a + b))
        + (x + y) * (a + b) * (a + b)
      = (a * a * x - (u + e) • (a * x * a) + x * a * a)
        + (b * b * y - (u + e) • (b * y * b) + y * b * b)
        + (a * a * y - (u + e) • (a * y * a) + y * a * a)
        + (b * b * x - (u + e) • (b * x * b) + x * b * b)
        + (a * b * y + b * a * y - (u + e) • (a * y * b + b * y * a) + (y * a * b + y * b * a))
        + (a * b * x + b * a * x - (u + e) • (a * x * b + b * x * a) + (x * a * b + x * b * a)) := by
    simp only [add_mul, mul_add]
    module
  rw [key, h1, h2, m1, m2, m3, m4]
  simp

variable {𝓔' : Type*} [Ring 𝓔'] [Algebra A 𝓔']

lemma serre_tmul_left (n : ℕ) {x y : 𝓔} {u w : 𝓔'} (h : Commute u w) :
    serre c n (x ⊗ₜ[A] u) (y ⊗ₜ[A] w) = serre c n x y ⊗ₜ[A] (u ^ n * w) := by
  rw [serre, serre, TensorProduct.sum_tmul]
  refine Finset.sum_congr rfl fun r hr => ?_
  have hr : r ≤ n := by rw [Finset.mem_range] at hr; omega
  rw [Algebra.TensorProduct.tmul_pow, Algebra.TensorProduct.tmul_pow,
    Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul,
    TensorProduct.smul_tmul', mul_assoc (u ^ (n - r)), ← (h.pow_left r).eq, ← mul_assoc, ← pow_add,
    Nat.sub_add_cancel hr]

lemma serre_tmul_right (n : ℕ) {x y : 𝓔'} {u w : 𝓔} (h : Commute u w) :
    serre c n (u ⊗ₜ[A] x) (w ⊗ₜ[A] y) = (u ^ n * w) ⊗ₜ[A] serre c n x y := by
  rw [serre, serre, TensorProduct.tmul_sum]
  refine Finset.sum_congr rfl fun r hr => ?_
  have hr : r ≤ n := by rw [Finset.mem_range] at hr; omega
  rw [Algebra.TensorProduct.tmul_pow, Algebra.TensorProduct.tmul_pow,
    Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul,
    TensorProduct.tmul_smul, mul_assoc (u ^ (n - r)), ← (h.pow_left r).eq, ← mul_assoc, ← pow_add,
    Nat.sub_add_cancel hr]

end Serre

namespace QWt

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {A : Type*} [CommRing A] {q : Aˣ}

/-! ### The operators `K_i` -/

section Cartan

variable {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QWt q a d 𝓔)

lemma ext_right {x y : 𝓔} (h : ∀ μ, x * ρ.P μ = y * ρ.P μ) : x = y := by
  rw [← mul_one x, ← mul_one y, ← ρ.P_sum, Finset.mul_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun μ _ => h μ

/-- `K_i^z = ∑_μ q_i^{z μ_i} P_μ`. -/
def Kz (i : I) (z : ℤ) : 𝓔 := ∑ μ ∈ ρ.S, (((q ^ d i) ^ (z * μ i) : Aˣ) : A) • ρ.P μ

lemma Kz_P (i : I) (z : ℤ) (μ : I → ℤ) :
    ρ.Kz i z * ρ.P μ = (((q ^ d i) ^ (z * μ i) : Aˣ) : A) • ρ.P μ := by
  have h0 : ∀ ν, (((q ^ d i) ^ (z * ν i) : Aˣ) : A) • ρ.P ν * ρ.P μ
      = if ν = μ then (((q ^ d i) ^ (z * μ i) : Aˣ) : A) • ρ.P μ else 0 := by
    intro ν
    rw [smul_mul_assoc, ρ.P_mul]
    split_ifs with h
    · rw [h]
    · rw [smul_zero]
  rw [Kz, Finset.sum_mul, Finset.sum_congr rfl fun ν _ => h0 ν, Finset.sum_ite_eq']
  split_ifs with h
  · rfl
  · have : ρ.P μ = 0 := by
      rw [← mul_one (ρ.P μ), ← ρ.P_sum, Finset.mul_sum]
      exact Finset.sum_eq_zero fun ν hν => by
        rw [ρ.P_mul, if_neg (by rintro rfl; exact h hν)]
    rw [this, smul_zero]

lemma Kz_commute (i j : I) (y z : ℤ) : Commute (ρ.Kz i y) (ρ.Kz j z) :=
  ρ.ext_right fun μ => by
    rw [mul_assoc, mul_assoc, Kz_P, Kz_P, mul_smul_comm, mul_smul_comm, Kz_P, Kz_P, smul_comm]

lemma Kz_E (i j : I) (z : ℤ) :
    ρ.Kz i z * ρ.E j = (((q ^ d i) ^ (z * a i j) : Aˣ) : A) • (ρ.E j * ρ.Kz i z) :=
  ρ.ext_right fun μ => by
    rw [smul_mul_assoc, mul_assoc, mul_assoc, Kz_P, ρ.E_P, ← mul_assoc, Kz_P, mul_smul_comm, ρ.E_P,
      smul_mul_assoc, smul_smul, ← Units.val_mul, ← zpow_add, Pi.add_apply, root]
    congr 3; ring

lemma Kz_F (i j : I) (z : ℤ) :
    ρ.Kz i z * ρ.F j = (((q ^ d i) ^ (-(z * a i j)) : Aˣ) : A) • (ρ.F j * ρ.Kz i z) :=
  ρ.ext_right fun μ => by
    rw [smul_mul_assoc, mul_assoc, mul_assoc, Kz_P, ρ.F_P, ← mul_assoc, Kz_P, mul_smul_comm, ρ.F_P,
      smul_mul_assoc, smul_smul, ← Units.val_mul, ← zpow_add, Pi.sub_apply, root]
    congr 3; ring

lemma E_Kz (i j : I) (z : ℤ) :
    ρ.E j * ρ.Kz i z = (((q ^ d i) ^ (-(z * a i j)) : Aˣ) : A) • (ρ.Kz i z * ρ.E j) := by
  rw [Kz_E, smul_smul, ← Units.val_mul, ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one,
    one_smul]

lemma F_Kz (i j : I) (z : ℤ) :
    ρ.F j * ρ.Kz i z = (((q ^ d i) ^ (z * a i j) : Aˣ) : A) • (ρ.Kz i z * ρ.F j) := by
  rw [Kz_F, smul_smul, ← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one,
    one_smul]

end Cartan

/-! ### The tensor product -/

section Tensor

variable {𝓔₁ 𝓔₂ : Type*} [Ring 𝓔₁] [Algebra A 𝓔₁] [Ring 𝓔₂] [Algebra A 𝓔₂]
  (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂)

/-- `Δ(E_i) = E_i ⊗ K_i + 1 ⊗ E_i`. -/
def tE (i : I) : 𝓔₁ ⊗[A] 𝓔₂ := ρ.E i ⊗ₜ σ.Kz i 1 + 1 ⊗ₜ σ.E i

/-- `Δ(F_i) = F_i ⊗ 1 + K_i⁻¹ ⊗ F_i`. -/
def tF (i : I) : 𝓔₁ ⊗[A] 𝓔₂ := ρ.F i ⊗ₜ 1 + ρ.Kz i (-1) ⊗ₜ σ.F i

/-- The projection to weight `μ`. -/
def tP (μ : I → ℤ) : 𝓔₁ ⊗[A] 𝓔₂ := ∑ ν ∈ ρ.S, ρ.P ν ⊗ₜ σ.P (μ - ν)

lemma tP_mul (μ ν κ : I → ℤ) (x : 𝓔₁) (y : 𝓔₂) :
    tP ρ σ μ * ((ρ.P ν * x) ⊗ₜ (σ.P κ * y))
      = if μ = ν + κ then (ρ.P ν * x) ⊗ₜ (σ.P κ * y) else 0 := by
  have h0 : ∀ ν', (ρ.P ν' ⊗ₜ[A] σ.P (μ - ν')) * ((ρ.P ν * x) ⊗ₜ (σ.P κ * y))
      = if ν' = ν then (if μ = ν + κ then (ρ.P ν * x) ⊗ₜ (σ.P κ * y) else 0) else 0 := by
    intro ν'
    rw [Algebra.TensorProduct.tmul_mul_tmul, ← mul_assoc, ← mul_assoc, ρ.P_mul, σ.P_mul]
    by_cases h1 : ν' = ν
    · subst h1
      rw [if_pos rfl, if_pos rfl]
      by_cases h2 : μ = ν' + κ
      · rw [if_pos h2, if_pos (by rw [h2]; abel)]
        rw [h2, add_sub_cancel_left]
      · rw [if_neg h2, if_neg fun h => h2 (by rw [← h]; abel), zero_mul, tmul_zero]
    · rw [if_neg h1, if_neg h1, zero_mul, zero_tmul]
  rw [tP, Finset.sum_mul, Finset.sum_congr rfl fun ν' _ => h0 ν', Finset.sum_ite_eq']
  split_ifs with h h2
  · rfl
  · rfl
  · have : ρ.P ν = 0 := by
      rw [← mul_one (ρ.P ν), ← ρ.P_sum, Finset.mul_sum]
      exact Finset.sum_eq_zero fun ν' hν => by
        rw [ρ.P_mul, if_neg (by rintro rfl; exact h hν)]
    rw [this, zero_mul, zero_tmul]
  · rfl

lemma tP_mul' (μ ν κ : I → ℤ) : tP ρ σ μ * (ρ.P ν ⊗ₜ σ.P κ)
    = if μ = ν + κ then ρ.P ν ⊗ₜ σ.P κ else 0 := by
  simpa only [mul_one] using tP_mul ρ σ μ ν κ 1 1

lemma ext_tP {x y : 𝓔₁ ⊗[A] 𝓔₂} (h : ∀ ν κ, x * (ρ.P ν ⊗ₜ σ.P κ) = y * (ρ.P ν ⊗ₜ σ.P κ)) :
    x = y := by
  have h1 : (1 : 𝓔₁ ⊗[A] 𝓔₂) = ∑ ν ∈ ρ.S, ∑ κ ∈ σ.S, ρ.P ν ⊗ₜ σ.P κ := by
    simp_rw [← TensorProduct.tmul_sum, ← TensorProduct.sum_tmul]
    rw [ρ.P_sum, σ.P_sum]; rfl
  rw [← mul_one x, ← mul_one y, h1]
  simp only [Finset.mul_sum]
  exact Finset.sum_congr rfl fun ν _ => Finset.sum_congr rfl fun κ _ => h ν κ

lemma tE_P (i : I) (ν κ : I → ℤ) : tE ρ σ i * (ρ.P ν ⊗ₜ σ.P κ)
    = (((q ^ d i) ^ (1 * κ i) : Aˣ) : A) • ((ρ.P (ν + root a i) * ρ.E i) ⊗ₜ (σ.P κ * 1))
      + (ρ.P ν * 1) ⊗ₜ (σ.P (κ + root a i) * σ.E i) := by
  rw [tE, add_mul, Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, Kz_P,
    ρ.E_P, σ.E_P, tmul_smul]
  simp only [one_mul, mul_one]

lemma tF_P (i : I) (ν κ : I → ℤ) : tF ρ σ i * (ρ.P ν ⊗ₜ σ.P κ)
    = (ρ.P (ν - root a i) * ρ.F i) ⊗ₜ (σ.P κ * 1)
      + (((q ^ d i) ^ (-1 * ν i) : Aˣ) : A) • ((ρ.P ν * 1) ⊗ₜ (σ.P (κ - root a i) * σ.F i)) := by
  rw [tF, add_mul, Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, Kz_P,
    ρ.F_P, σ.F_P, ← smul_tmul']
  simp only [one_mul, mul_one]

lemma tP_mul_tP (μ μ' : I → ℤ) : tP ρ σ μ * tP ρ σ μ' = if μ = μ' then tP ρ σ μ else 0 :=
  ext_tP ρ σ fun ν κ => by
  rw [mul_assoc, tP_mul', ite_mul, tP_mul', zero_mul]
  by_cases h2 : μ' = ν + κ
  · rw [if_pos h2, tP_mul']
    by_cases h1 : μ = ν + κ
    · rw [if_pos h1, if_pos (h1.trans h2.symm)]
    · rw [if_neg h1, if_neg fun h => h1 (h.trans h2)]
  · rw [if_neg h2, mul_zero]
    by_cases h1 : μ = μ'
    · rw [if_pos h1, if_neg fun h => h2 (h1 ▸ h)]
    · rw [if_neg h1]

lemma sum_tP : ∑ μ ∈ (ρ.S ×ˢ σ.S).image fun p => p.1 + p.2, tP ρ σ μ = 1 :=
  ext_tP ρ σ fun ν κ => by
  rw [one_mul, Finset.sum_mul, Finset.sum_congr rfl fun μ _ => tP_mul' ρ σ μ ν κ,
    Finset.sum_ite_eq']
  split_ifs with h
  · rfl
  · by_cases h1 : ν ∈ ρ.S
    · have h2 : κ ∉ σ.S := fun h2 =>
        h (Finset.mem_image.mpr ⟨(ν, κ), Finset.mem_product.mpr ⟨h1, h2⟩, rfl⟩)
      have : σ.P κ = 0 := by
        rw [← mul_one (σ.P κ), ← σ.P_sum, Finset.mul_sum]
        exact Finset.sum_eq_zero fun ν' hν => by
          rw [σ.P_mul, if_neg (by rintro rfl; exact h2 hν)]
      rw [this, tmul_zero]
    · have : ρ.P ν = 0 := by
        rw [← mul_one (ρ.P ν), ← ρ.P_sum, Finset.mul_sum]
        exact Finset.sum_eq_zero fun ν' hν => by
          rw [ρ.P_mul, if_neg (by rintro rfl; exact h1 hν)]
      rw [this, zero_tmul]

lemma tE_tP (i : I) (μ : I → ℤ) : tE ρ σ i * tP ρ σ μ = tP ρ σ (μ + root a i) * tE ρ σ i :=
  ext_tP ρ σ fun ν κ => by
  rw [mul_assoc, mul_assoc, tP_mul', mul_ite, mul_zero, tE_P, mul_add, mul_smul_comm, tP_mul,
    tP_mul]
  by_cases h : μ = ν + κ
  · rw [if_pos h, if_pos (by rw [h]; abel), if_pos (by rw [h]; abel)]
  · rw [if_neg h, if_neg fun h' => h (add_right_cancel (b := root a i) (by rw [h']; abel)),
      if_neg fun h' => h (add_right_cancel (b := root a i) (by rw [h']; abel)), smul_zero,
      add_zero]

lemma tF_tP (i : I) (μ : I → ℤ) : tF ρ σ i * tP ρ σ μ = tP ρ σ (μ - root a i) * tF ρ σ i :=
  ext_tP ρ σ fun ν κ => by
  rw [mul_assoc, mul_assoc, tP_mul', mul_ite, mul_zero, tF_P, mul_add, mul_smul_comm, tP_mul,
    tP_mul]
  by_cases h : μ = ν + κ
  · rw [if_pos h, if_pos (by rw [h]; abel), if_pos (by rw [h]; abel)]
  · rw [if_neg h, if_neg fun h' => h (sub_left_injective (b := root a i) (by
        dsimp only; rw [h']; abel)),
      if_neg fun h' => h (sub_left_injective (b := root a i) (by dsimp only; rw [h']; abel)),
      smul_zero, add_zero]

variable (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i)
include hs

omit [DecidableEq I] [Fintype I] in
lemma qpow_symm (i j : I) (z : ℤ) : (q ^ d i) ^ (z * a i j) = (q ^ d j) ^ (z * a j i) := by
  rw [← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul]
  congr 1
  linear_combination z * hs i j

lemma tE_tF (i j : I) : tE ρ σ i * tF ρ σ j - tF ρ σ j * tE ρ σ i
    = (ρ.E i * ρ.F j - ρ.F j * ρ.E i) ⊗ₜ σ.Kz i 1
      + ρ.Kz j (-1) ⊗ₜ (σ.E i * σ.F j - σ.F j * σ.E i) := by
  have h : (ρ.E i * ρ.Kz j (-1)) ⊗ₜ[A] (σ.Kz i 1 * σ.F j)
      = (ρ.Kz j (-1) * ρ.E i) ⊗ₜ (σ.F j * σ.Kz i 1) := by
    rw [E_Kz, Kz_F, ← smul_tmul', tmul_smul, smul_smul, ← Units.val_mul,
      show -(-1 * a j i) = 1 * a j i by ring, qpow_symm hs j i 1, ← zpow_add, add_neg_cancel,
      zpow_zero, Units.val_one, one_smul]
  rw [tE, tF]
  simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one]
  rw [h, TensorProduct.sub_tmul, TensorProduct.tmul_sub]
  abel

lemma tE_tF_tP (i j : I) (μ : I → ℤ) : (tE ρ σ i * tF ρ σ j - tF ρ σ j * tE ρ σ i) * tP ρ σ μ =
    if i = j then qIntZ (q ^ d i) (μ i) • tP ρ σ μ else 0 :=
  ext_tP ρ σ fun ν κ => by
  rw [mul_assoc, tP_mul', mul_ite, mul_zero, tE_tF ρ σ hs, add_mul,
    Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, ρ.EF, σ.EF, Kz_P,
    Kz_P]
  by_cases hij : i = j
  · subst hij
    rw [if_pos rfl, if_pos rfl, if_pos rfl, smul_mul_assoc, tP_mul']
    by_cases h : μ = ν + κ
    · rw [if_pos h, if_pos h, tmul_smul, ← smul_tmul', ← smul_tmul', tmul_smul, smul_smul,
        smul_smul, ← add_smul, one_mul, neg_one_mul, qIntZ_add, h]
      rfl
    · rw [if_neg h, if_neg h, smul_zero]
  · rw [if_neg hij, if_neg hij, if_neg hij, zero_tmul, tmul_zero, add_zero, zero_mul, ite_self]

variable (hd : ∀ i, a i i = 2) (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1)
include hd hl

lemma tE_serre {i j : I} (hij : i ≠ j) :
    serre (q ^ d i) (1 - a i j).toNat (tE ρ σ i) (tE ρ σ j) = 0 := by
  have h1 := ρ.serre_E i j hij
  have h2 := σ.serre_E i j hij
  have hx : ((1 : 𝓔₁) ⊗ₜ[A] σ.E i) * (ρ.E j ⊗ₜ σ.Kz j 1)
      = (((q ^ d i) ^ (-(1 * a i j)) : Aˣ) : A) • ((ρ.E j ⊗ₜ σ.Kz j 1) * (1 ⊗ₜ σ.E i)) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, E_Kz, tmul_smul,
      show -(1 * a j i) = -1 * a j i by ring, qpow_symm hs j i, show -1 * a i j = -(1 * a i j) by ring]
    simp only [one_mul, mul_one]
  have hy : ((1 : 𝓔₁) ⊗ₜ[A] σ.E j) * (ρ.E i ⊗ₜ σ.Kz i 1)
      = (((q ^ d i) ^ (-(1 * a i j)) : Aˣ) : A) • ((ρ.E i ⊗ₜ σ.Kz i 1) * (1 ⊗ₜ σ.E j)) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, E_Kz, tmul_smul]
    simp only [one_mul, mul_one]
  have s1 : serre (q ^ d i) (1 - a i j).toNat (ρ.E i ⊗ₜ[A] σ.Kz i 1) (ρ.E j ⊗ₜ σ.Kz j 1) = 0 := by
    rw [serre_tmul_left _ _ (σ.Kz_commute i j 1 1), h1, zero_tmul]
  have s2 : serre (q ^ d i) (1 - a i j).toNat ((1 : 𝓔₁) ⊗ₜ[A] σ.E i) (1 ⊗ₜ σ.E j) = 0 := by
    rw [serre_tmul_right _ _ (Commute.one_left 1), h2, tmul_zero]
  rcases hl i j hij with h | h
  · rw [h] at hx hy s1 s2 ⊢
    refine serre_one_add _ (by simpa using hx) (by simpa using hy) s1 s2
  · rw [h] at hx hy s1 s2 ⊢
    refine serre_two_add _ ?_ (by simpa using hx) (by simpa using hy) s1 s2
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, E_Kz, tmul_smul,
      hd, ← Units.val_mul, show -(1 * (2 : ℤ)) = -1 + -1 by norm_num, zpow_add, zpow_neg_one]
    simp only [one_mul, mul_one]

lemma tF_serre {i j : I} (hij : i ≠ j) :
    serre (q ^ d i) (1 - a i j).toNat (tF ρ σ i) (tF ρ σ j) = 0 := by
  have h1 := ρ.serre_F i j hij
  have h2 := σ.serre_F i j hij
  have hx : (ρ.F i ⊗ₜ[A] (1 : 𝓔₂)) * (ρ.Kz j (-1) ⊗ₜ σ.F j)
      = (((q ^ d i) ^ (-1 * a i j) : Aˣ) : A) • ((ρ.Kz j (-1) ⊗ₜ σ.F j) * (ρ.F i ⊗ₜ 1)) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, F_Kz,
      ← smul_tmul', qpow_symm hs j i]
    simp only [one_mul, mul_one]
  have hy : (ρ.F j ⊗ₜ[A] (1 : 𝓔₂)) * (ρ.Kz i (-1) ⊗ₜ σ.F i)
      = (((q ^ d i) ^ (-1 * a i j) : Aˣ) : A) • ((ρ.Kz i (-1) ⊗ₜ σ.F i) * (ρ.F j ⊗ₜ 1)) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, F_Kz,
      ← smul_tmul']
    simp only [one_mul, mul_one]
  have s1 : serre (q ^ d i) (1 - a i j).toNat (ρ.F i ⊗ₜ[A] (1 : 𝓔₂)) (ρ.F j ⊗ₜ 1) = 0 := by
    rw [serre_tmul_left _ _ (Commute.one_left 1), h1, zero_tmul]
  have s2 : serre (q ^ d i) (1 - a i j).toNat (ρ.Kz i (-1) ⊗ₜ[A] σ.F i) (ρ.Kz j (-1) ⊗ₜ σ.F j)
      = 0 := by
    rw [serre_tmul_right _ _ (ρ.Kz_commute i j (-1) (-1)), h2, tmul_zero]
  rw [tF, tF, add_comm (ρ.F i ⊗ₜ[A] _), add_comm (ρ.F j ⊗ₜ[A] _)]
  rcases hl i j hij with h | h
  · rw [h] at hx hy s1 s2 ⊢
    refine serre_one_add _ (by simpa using hx) (by simpa using hy) s2 s1
  · rw [h] at hx hy s1 s2 ⊢
    refine serre_two_add _ ?_ (by simpa using hx) (by simpa using hy) s2 s1
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, F_Kz,
      ← smul_tmul', hd, ← Units.val_mul, show -1 * (2 : ℤ) = -1 + -1 by norm_num, zpow_add,
      zpow_neg_one]
    simp only [one_mul, mul_one]

/-- **The tensor product of weight modules**, in the tensor product of the algebras. -/
def tensorAlg : QWt q a d (𝓔₁ ⊗[A] 𝓔₂) where
  E := tE ρ σ
  F := tF ρ σ
  S := (ρ.S ×ˢ σ.S).image fun p => p.1 + p.2
  P := tP ρ σ
  P_mul := tP_mul_tP ρ σ
  P_sum := sum_tP ρ σ
  E_P := tE_tP ρ σ
  F_P := tF_tP ρ σ
  EF := tE_tF_tP ρ σ hs
  serre_E _ _ hij := tE_serre ρ σ hs hd hl hij
  serre_F _ _ hij := tF_serre ρ σ hs hd hl hij

end Tensor

/-- **The tensor product of two weight modules**, with
`Δ(E_i) = E_i ⊗ K_i + 1 ⊗ E_i` and `Δ(F_i) = F_i ⊗ 1 + K_i⁻¹ ⊗ F_i`. -/
noncomputable def tensor {M N : Type*} [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N]
    (ρ : QWt q a d (Module.End A M)) (σ : QWt q a d (Module.End A N))
    (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hd : ∀ i, a i i = 2)
    (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1) : QWt q a d (Module.End A (M ⊗[A] N)) :=
  (ρ.tensorAlg σ hs hd hl).map (RingHom.id A)
    (Module.endTensorEndAlgHom (R := A) (S := A) (A := A) (M := M) (N := N)).toRingHom
    fun c x => map_smul Module.endTensorEndAlgHom c x

end QWt

end QuantumWeight
