import MathlibExt.TiltingSl2.DividedPowers
import Mathlib.Tactic.Module

/-!
# The tensor product with the two-dimensional module

For a system of divided powers on a module `M`, `DP.twist` is the system on `M ⊗ V = M × M` for the
coproduct `Δ E = E ⊗ K + 1 ⊗ E`, `Δ F = F ⊗ 1 + K⁻¹ ⊗ F`. The operators are blocks of size two, and
each relation is four relations in `End M`. The relation of `E^{(a)}` and `F^{(b)}` is the Pascal
rule for `[m choose t]`, `m ∈ ℤ`.
-/

set_option autoImplicit false

namespace MathlibExt.TiltingSl2

open QuantumWeight

namespace DP

/-! ### The entries of the relations -/

section Entries

variable {A : Type*} [CommRing A] {q : Aˣ} {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : DP q 𝓔)

theorem E_mul_corner (a b : ℕ) :
    (z q a • ρ.E a) * ρ.E (b - 1) + ρ.E (a - 1) * (z q (-b) • ρ.E b)
      = qBinom q (a + b) a • ρ.E (a + b - 1) := by
  rcases a with _ | a
  · rw [Nat.cast_zero, z_zero, ρ.E_zero, ρ.E_neg (0 - 1) (by omega), qBinom_zero, zero_mul,
      add_zero, one_smul, one_mul, zero_add, one_smul]
  rcases b with _ | b
  · rw [Nat.cast_zero, neg_zero, z_zero, ρ.E_zero, ρ.E_neg (0 - 1) (by omega), mul_zero, zero_add,
      one_smul, mul_one, add_zero, add_zero, qBinom_symm q (a + 1) (a + 1) 0 (by omega),
      qBinom_zero, one_smul]
  have h1 := ρ.E_mul (a + 1) b
  have h2 := ρ.E_mul a (b + 1)
  rw [show ((b + 1 : ℕ) : ℤ) - 1 = b by push_cast; ring,
    show ((a + 1 : ℕ) : ℤ) - 1 = a by push_cast; ring, smul_mul_assoc, mul_smul_comm, h1, h2,
    show ((a + 1 : ℕ) : ℤ) + b = a + 1 + b by push_cast; ring,
    show (a : ℤ) + ((b + 1 : ℕ) : ℤ) = a + 1 + b by push_cast; ring,
    show ((a + 1 : ℕ) : ℤ) + ((b + 1 : ℕ) : ℤ) - 1 = a + 1 + b by push_cast; ring, smul_smul,
    smul_smul, ← add_smul]
  congr 1
  have h := qBinom_pascal q a (b + 1)
  rw [show a + 1 + (b + 1) = a + (b + 1) + 1 by ring, h, z_nat, z_neg_nat,
    show a + 1 + b = a + (b + 1) by ring]

theorem F_mul_corner (a b : ℕ) :
    (z q (a - 1) • (ρ.F (a - 1) * ρ.Ki)) * ρ.F b + ρ.F a * (z q (b - 1) • (ρ.F (b - 1) * ρ.Ki))
      = qBinom q (a + b) a • z q (a + b - 1) • (ρ.F (a + b - 1) * ρ.Ki) := by
  have h0 : ∀ x : 𝓔, (x * ρ.Ki) * ρ.F b = z q (2 * b) • (x * ρ.F b * ρ.Ki) := fun x => by
    rw [mul_assoc, ρ.Ki_F, mul_smul_comm, mul_assoc]
  rw [smul_mul_assoc, h0, mul_smul_comm, ← mul_assoc]
  rcases a with _ | a
  · rw [Nat.cast_zero, ρ.F_zero, ρ.F_neg (0 - 1) (by omega), qBinom_zero, zero_mul, zero_mul,
      smul_zero, smul_zero, zero_add, one_smul, one_mul, zero_add]
  rcases b with _ | b
  · rw [Nat.cast_zero, mul_zero, z_zero, ρ.F_zero, ρ.F_neg (0 - 1) (by omega), mul_zero, zero_mul,
      smul_zero, one_smul, mul_one, add_zero, add_zero, add_zero,
      qBinom_symm q (a + 1) (a + 1) 0 (by omega), qBinom_zero, one_smul]
  have h1 := ρ.F_mul (a + 1) b
  have h2 := ρ.F_mul a (b + 1)
  rw [show ((b + 1 : ℕ) : ℤ) - 1 = b by push_cast; ring,
    show ((a + 1 : ℕ) : ℤ) - 1 = a by push_cast; ring, h1, h2,
    show ((a + 1 : ℕ) : ℤ) + b = a + 1 + b by push_cast; ring,
    show (a : ℤ) + ((b + 1 : ℕ) : ℤ) = a + 1 + b by push_cast; ring,
    show ((a + 1 : ℕ) : ℤ) + ((b + 1 : ℕ) : ℤ) - 1 = a + 1 + b by push_cast; ring,
    smul_mul_assoc, smul_mul_assoc, smul_smul, smul_smul, smul_smul, smul_smul, ← add_smul]
  congr 1
  have h := qBinom_pascal' q a (b + 1)
  have e1 : z q (a : ℤ) * z q (2 * ((b + 1 : ℕ) : ℤ))
      = z q ((b + 1 : ℕ) : ℤ) * z q (a + 1 + b) := by
    rw [← z_add, ← z_add]; congr 1; push_cast; ring
  have e2 : z q (b : ℤ) = z q (-((a + 1 : ℕ) : ℤ)) * z q (a + 1 + b) := by
    rw [← z_add]; congr 1; push_cast; ring
  rw [show a + 1 + (b + 1) = a + (b + 1) + 1 by ring, h, e1, e2, z_nat, z_neg_nat,
    show a + 1 + b = a + (b + 1) by ring]
  ring

theorem Ki_E_P (k μ : ℤ) :
    ρ.Ki * (ρ.E k * ρ.P μ) = z q (-(μ + 2 * k)) • (ρ.E k * ρ.P μ) := by
  rw [ρ.E_P, ← mul_assoc, ρ.Ki_P, smul_mul_assoc]

variable (a b : ℕ) (ν : ℤ)

theorem EF_corner₁₁ :
    ((z q a • ρ.E a) * ρ.F b + ρ.E (a - 1) * (z q (b - 1) • (ρ.F (b - 1) * ρ.Ki))) * ρ.P ν
      = ∑ t ∈ Finset.range (a + 1), qbz q (ν + 1 + a - b) t •
          (ρ.F (b - t) * (z q (a - t) • ρ.E (a - t)) * ρ.P ν) := by
  have h1 := ρ.EF_int a b ν (a + 1) (by omega)
  have h2 := ρ.EF_int (a - 1) (b - 1) ν a (by omega)
  have h3 : (z q (b - 1) • (ρ.F (b - 1) * ρ.Ki)) * ρ.P ν
      = z q (b - 1 - ν) • (ρ.F (b - 1) * ρ.P ν) := by
    rw [smul_mul_assoc, mul_assoc, ρ.Ki_P, mul_smul_comm, smul_smul, ← z_add]; rfl
  rw [add_mul, smul_mul_assoc, smul_mul_assoc, h1, mul_assoc (ρ.E _), h3, mul_smul_comm,
    ← mul_assoc, h2, Finset.sum_range_succ', Finset.sum_range_succ', smul_add, Finset.smul_sum,
    Finset.smul_sum, add_right_comm, ← Finset.sum_add_distrib]
  refine congrArg₂ _ (Finset.sum_congr rfl fun t _ => ?_) ?_
  · have e : ν + 1 + a - b = (ν + a - b) + 1 := by ring
    have e' : ν + ((a : ℤ) - 1) - (b - 1) = ν + a - b := by ring
    rw [e, e', qbz_pascal, show (b : ℤ) - 1 - t = b - ((t + 1 : ℕ) : ℤ) by push_cast; ring,
      show (a : ℤ) - 1 - t = a - ((t + 1 : ℕ) : ℤ) by push_cast; ring, mul_smul_comm,
      smul_mul_assoc, smul_smul, smul_smul, smul_smul, ← add_smul]
    congr 1
    have h4 : z q (t + 1) * z q ((a : ℤ) - ((t + 1 : ℕ) : ℤ)) = z q a := by
      rw [← z_add]; congr 1; push_cast; ring
    have h5 : z q (t - (ν + a - b)) * z q ((a : ℤ) - ((t + 1 : ℕ) : ℤ)) = z q (b - 1 - ν) := by
      rw [← z_add]; congr 1; push_cast; ring
    rw [← h4, ← h5]
    ring
  · rw [qbz_zero, qbz_zero, Nat.cast_zero, sub_zero, sub_zero, one_smul, one_smul, mul_smul_comm,
      smul_mul_assoc]

theorem EF_corner₁₂ :
    (ρ.E (a - 1) * ρ.F b) * ρ.P ν = ∑ t ∈ Finset.range (a + 1), qbz q (ν - 1 + a - b) t •
      (ρ.F (b - t) * ρ.E (a - t - 1) * ρ.P ν) := by
  rw [ρ.EF_int (a - 1) b ν (a + 1) (by omega)]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [show ν + ((a : ℤ) - 1) - b = ν - 1 + a - b by ring, sub_right_comm (a : ℤ) 1]

theorem EF_corner₂₁ :
    ((z q (-a) • ρ.E a) * (z q (b - 1) • (ρ.F (b - 1) * ρ.Ki))) * ρ.P ν
      = ∑ t ∈ Finset.range (a + 1), qbz q (ν + 1 + a - b) t •
          ((z q (b - t - 1) • (ρ.F (b - t - 1) * ρ.Ki)) * (z q (a - t) • ρ.E (a - t)) * ρ.P ν) := by
  have h1 := ρ.EF_int a (b - 1) ν (a + 1) (by omega)
  rw [smul_mul_smul_comm, smul_mul_assoc, ← mul_assoc, mul_assoc, ρ.Ki_P, mul_smul_comm, h1,
    smul_smul, Finset.smul_sum]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [smul_mul_smul_comm, smul_mul_assoc, mul_assoc (ρ.F _), mul_assoc (ρ.F _), mul_assoc (ρ.F _),
    mul_assoc ρ.Ki, Ki_E_P, mul_smul_comm, smul_smul, smul_smul, smul_smul,
    show ν + a - ((b : ℤ) - 1) = ν + 1 + a - b by ring, sub_right_comm (b : ℤ) 1]
  congr 1
  have e : z q (-a) * z q (b - 1) * z q (-ν)
      = z q (b - t - 1) * z q (a - t) * z q (-(ν + 2 * (a - t))) := by
    rw [← z_add, ← z_add, ← z_add, ← z_add]
    congr 1
    ring
  rw [e]
  ring

theorem EF_corner₂₂ :
    ((z q (-a) • ρ.E a) * ρ.F b) * ρ.P ν
      = ∑ t ∈ Finset.range (a + 1), qbz q (ν - 1 + a - b) t •
          (((z q (b - t - 1) • (ρ.F (b - t - 1) * ρ.Ki)) * ρ.E (a - t - 1)
            + ρ.F (b - t) * (z q (-(a - t)) • ρ.E (a - t))) * ρ.P ν) := by
  have h1 := ρ.EF_int a b ν (a + 1) (by omega)
  have h2 : ∀ t : ℕ, (z q (b - t - 1) • (ρ.F (b - t - 1) * ρ.Ki)) * ρ.E (a - t - 1) * ρ.P ν
      = z q (b + t + 1 - 2 * a - ν) • (ρ.F (b - t - 1) * ρ.E (a - t - 1) * ρ.P ν) := fun t => by
    rw [smul_mul_assoc, smul_mul_assoc, mul_assoc (ρ.F _), mul_assoc (ρ.F _), mul_assoc ρ.Ki,
      Ki_E_P, mul_smul_comm, smul_smul, ← z_add, mul_assoc]
    congr 2
    ring
  have hlast : ρ.E ((a : ℤ) - a - 1) = 0 := ρ.E_neg _ (by omega)
  have h3 : ∀ t : ℕ, qbz q (ν - 1 + a - b) t •
      (((z q (b - t - 1) • (ρ.F (b - t - 1) * ρ.Ki)) * ρ.E (a - t - 1)
        + ρ.F (b - t) * (z q (-(a - t)) • ρ.E (a - t))) * ρ.P ν)
      = qbz q (ν - 1 + a - b) t • z q (b + t + 1 - 2 * a - ν) •
          (ρ.F (b - t - 1) * ρ.E (a - t - 1) * ρ.P ν)
        + qbz q (ν - 1 + a - b) t • z q (-(a - t)) • (ρ.F (b - t) * ρ.E (a - t) * ρ.P ν) :=
    fun t => by rw [add_mul, h2, smul_add, mul_smul_comm, smul_mul_assoc]
  rw [Finset.sum_congr rfl fun t _ => h3 t, smul_mul_assoc, smul_mul_assoc, h1,
    Finset.sum_add_distrib, Finset.sum_range_succ
      (fun t : ℕ => qbz q (ν - 1 + a - b) t • z q (b + t + 1 - 2 * a - ν) •
      (ρ.F (b - t - 1) * ρ.E (a - t - 1) * ρ.P ν)) a, hlast, mul_zero, zero_mul,
    smul_zero, smul_zero, add_zero, Finset.sum_range_succ' _ a, Finset.sum_range_succ' _ a,
    ← add_assoc, ← Finset.sum_add_distrib, smul_add, Finset.smul_sum]
  refine congrArg₂ _ (Finset.sum_congr rfl fun t _ => ?_) ?_
  · rw [show ν + a - b = (ν - 1 + a - b) + 1 by ring, qbz_pascal,
      show (b : ℤ) - t - 1 = b - ((t + 1 : ℕ) : ℤ) by push_cast; ring,
      show (a : ℤ) - t - 1 = a - ((t + 1 : ℕ) : ℤ) by push_cast; ring, smul_smul, smul_smul,
      smul_smul, ← add_smul]
    congr 1
    have h4 : z q (-a) * z q (t + 1) = z q (-((a : ℤ) - ((t + 1 : ℕ) : ℤ))) := by
      rw [← z_add]; congr 1; push_cast; ring
    have h5 : z q (-a) * z q (t - (ν - 1 + a - b)) = z q (b + t + 1 - 2 * a - ν) := by
      rw [← z_add]; congr 1; ring
    rw [← h4, ← h5]
    ring
  · rw [qbz_zero, qbz_zero, Nat.cast_zero, sub_zero, sub_zero, one_smul, one_smul]

end Entries

/-! ### Blocks -/

section Blocks

variable {A : Type*} [CommRing A] {M : Type*} [AddCommGroup M] [Module A M]

/-- The endomorphism `(x, y) ↦ (a x + b y, c x + d y)` of `M × M`. -/
def bl (a b c d : Module.End A M) : Module.End A (M × M) :=
  (a ∘ₗ LinearMap.fst A M M + b ∘ₗ LinearMap.snd A M M).prod
    (c ∘ₗ LinearMap.fst A M M + d ∘ₗ LinearMap.snd A M M)

@[simp] theorem bl_apply (a b c d : Module.End A M) (x : M × M) :
    bl a b c d x = (a x.1 + b x.2, c x.1 + d x.2) := rfl

theorem bl_mul (a b c d a' b' c' d' : Module.End A M) : bl a b c d * bl a' b' c' d'
    = bl (a * a' + b * c') (a * b' + b * d') (c * a' + d * c') (c * b' + d * d') := by
  refine LinearMap.ext fun x => ?_
  simp only [Module.End.mul_apply, bl_apply, LinearMap.add_apply, map_add]
  ext <;> simp only <;> abel

theorem bl_smul (r : A) (a b c d : Module.End A M) :
    r • bl a b c d = bl (r • a) (r • b) (r • c) (r • d) := by
  refine LinearMap.ext fun x => ?_
  simp only [LinearMap.smul_apply, bl_apply, Prod.smul_mk, smul_add]

theorem bl_sum {ι : Type*} (s : Finset ι) (a b c d : ι → Module.End A M) :
    ∑ i ∈ s, bl (a i) (b i) (c i) (d i)
      = bl (∑ i ∈ s, a i) (∑ i ∈ s, b i) (∑ i ∈ s, c i) (∑ i ∈ s, d i) := by
  refine LinearMap.ext fun x => ?_
  simp only [LinearMap.sum_apply, bl_apply]
  ext
  · simp only [Prod.fst_sum, Finset.sum_add_distrib]
  · simp only [Prod.snd_sum, Finset.sum_add_distrib]

theorem bl_one : bl (1 : Module.End A M) 0 0 1 = 1 := by
  refine LinearMap.ext fun x => ?_
  simp

theorem bl_zero : bl (0 : Module.End A M) 0 0 0 = 0 := by
  refine LinearMap.ext fun x => ?_
  simp

variable {q : Aˣ} (ρ : DP q (Module.End A M))

/-- The system on `M ⊗ V`. -/
def twist : DP q (Module.End A (M × M)) where
  P μ := bl (ρ.P (μ - 1)) 0 0 (ρ.P (μ + 1))
  E k := bl (z q k • ρ.E k) (ρ.E (k - 1)) 0 (z q (-k) • ρ.E k)
  F k := bl (ρ.F k) 0 (z q (k - 1) • (ρ.F (k - 1) * ρ.Ki)) (ρ.F k)
  K := bl (z q 1 • ρ.K) 0 0 (z q (-1) • ρ.K)
  Ki := bl (z q (-1) • ρ.Ki) 0 0 (z q 1 • ρ.Ki)
  P_mul μ := by simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, ρ.P_mul]
  P_ne μ ν h := by
    simp only [bl_mul, mul_zero, zero_mul, add_zero, ρ.P_ne (μ - 1) (ν - 1) (by omega),
      ρ.P_ne (μ + 1) (ν + 1) (by omega), bl_zero]
  E_zero := by
    rw [neg_zero, z_zero, one_smul, ρ.E_zero, ρ.E_neg (0 - 1) (by omega), bl_one]
  F_zero := by
    rw [ρ.F_zero, ρ.F_neg (0 - 1) (by omega), zero_mul, smul_zero, bl_one]
  E_neg k h := by
    rw [ρ.E_neg k h, ρ.E_neg (k - 1) (by omega), smul_zero, smul_zero, bl_zero]
  F_neg k h := by
    rw [ρ.F_neg k h, ρ.F_neg (k - 1) (by omega), zero_mul, smul_zero, bl_zero]
  E_mul a b := by
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, E_mul_corner, bl_smul, smul_zero]
    simp only [smul_mul_smul_comm, ρ.E_mul, ← z_add, neg_add, smul_comm (qBinom q (a + b) a)]
  F_mul a b := by
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, F_mul_corner, bl_smul, smul_zero,
      ρ.F_mul]
  E_P k μ := by
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, smul_mul_assoc, mul_smul_comm,
      smul_zero, ρ.E_P, show μ + 1 + 2 * (k - 1) = μ + 2 * k - 1 by ring,
      show μ - 1 + 2 * k = μ + 2 * k - 1 by ring, show μ + 1 + 2 * k = μ + 2 * k + 1 by ring]
  F_P k μ := by
    have h : ρ.F (k - 1) * ρ.Ki * ρ.P (μ - 1) = ρ.P (μ - 2 * k + 1) * (ρ.F (k - 1) * ρ.Ki) := by
      rw [mul_assoc, ρ.Ki_P, ← ρ.P_Ki, ← mul_assoc, ρ.F_P, mul_assoc]
      congr 2
      ring
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, smul_mul_assoc, mul_smul_comm, h,
      smul_zero, ρ.F_P, show μ - 1 - 2 * k = μ - 2 * k - 1 by ring,
      show μ + 1 - 2 * k = μ - 2 * k + 1 by ring]
  K_Ki := by
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, smul_mul_smul_comm, ρ.K_Ki, ← z_add,
      neg_add_cancel, add_neg_cancel, z_zero, one_smul, bl_one]
  Ki_K := by
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, smul_mul_smul_comm, ρ.Ki_K, ← z_add,
      neg_add_cancel, add_neg_cancel, z_zero, one_smul, bl_one]
  K_P μ := by
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, smul_mul_assoc, ρ.K_P, smul_smul,
      ← z_add, bl_smul, smul_zero, show 1 + (μ - 1) = μ by ring, show -1 + (μ + 1) = μ by ring]
  P_K μ := by
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, mul_smul_comm, ρ.P_K, smul_smul,
      ← z_add, bl_smul, smul_zero, show 1 + (μ - 1) = μ by ring, show -1 + (μ + 1) = μ by ring]
  K_E k := by
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, smul_mul_assoc,
      mul_smul_comm, ρ.K_E, smul_smul, ← z_add, bl_smul, smul_zero]
    congr 3 <;> ring
  K_F k := by
    have h : ρ.K * (ρ.F (k - 1) * ρ.Ki) = z q (-(2 * (k - 1))) • (ρ.F (k - 1)) := by
      rw [← mul_assoc, ρ.K_F, smul_mul_assoc, mul_assoc, ρ.K_Ki, mul_one]
    have h' : ρ.F (k - 1) * ρ.Ki * ρ.K = ρ.F (k - 1) := by rw [mul_assoc, ρ.Ki_K, mul_one]
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, smul_mul_assoc,
      mul_smul_comm, ρ.K_F, h, h', smul_smul, ← z_add, bl_smul, smul_zero]
    congr 3 <;> ring
  EF a b μ := by
    have h11 := ρ.EF_corner₁₁ a b (μ - 1)
    have h12 := ρ.EF_corner₁₂ a b (μ + 1)
    have h21 := ρ.EF_corner₂₁ a b (μ - 1)
    have h22 := ρ.EF_corner₂₂ a b (μ + 1)
    rw [sub_add_cancel] at h11 h21
    rw [add_sub_cancel_right] at h12 h22
    simp only [bl_mul, mul_zero, zero_mul, add_zero, zero_add, bl_smul, bl_sum]
    rw [h11, h12, h21, h22]

end Blocks

end DP

end MathlibExt.TiltingSl2
