import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic

/-!
# Transvections and contractions on the exterior algebra

* `trans a φ t`: the linear map `m ↦ m + t φ(m) a`. If `φ a = 0` it acts on the exterior algebra as
  `1 + t (a ∧ (φ ⌋ ·))` (`map_trans`).
* `alt Y r c`: the sum of the contractions `Y_{i₁} ⌋ ⋯ Y_{iᵣ} ⌋` over all `i₁ < ⋯ < iᵣ < c` of alternating
  parity with `iᵣ ≡ c - 1` modulo `2`. It does not change if `s Yᵢ` is added to `Y_{i-1}` and
  subtracted from `Y_{i+1}`, unless `i = c` or `i = 0` (`alt_shift`).
-/

namespace MathlibExt.Electrical.Contraction

open ExteriorAlgebra

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The contraction with a linear form. -/
def ctr (φ : Module.Dual R M) : Module.End R (ExteriorAlgebra R M) :=
  CliffordAlgebra.contractLeft (Q := (0 : QuadraticForm R M)) φ

theorem ctr_add (φ ψ : Module.Dual R M) : ctr (φ + ψ) = ctr φ + ctr ψ := map_add _ _ _

theorem ctr_sub (φ ψ : Module.Dual R M) : ctr (φ - ψ) = ctr φ - ctr ψ := map_sub _ _ _

theorem ctr_smul (r : R) (φ : Module.Dual R M) : ctr (r • φ) = r • ctr φ := map_smul _ _ _

theorem ctr_mul_self (φ : Module.Dual R M) : ctr φ * ctr φ = 0 :=
  LinearMap.ext fun x => CliffordAlgebra.contractLeft_contractLeft φ x

theorem ctr_mul_comm (φ ψ : Module.Dual R M) : ctr φ * ctr ψ = -(ctr ψ * ctr φ) :=
  LinearMap.ext fun x => CliffordAlgebra.contractLeft_comm φ ψ x

theorem ctr_ι_mul (φ : Module.Dual R M) (m : M) (x : ExteriorAlgebra R M) :
    ctr φ (ι R m * x) = φ m • x - ι R m * ctr φ x :=
  CliffordAlgebra.contractLeft_ι_mul φ m x

theorem ctr_one (φ : Module.Dual R M) : ctr φ 1 = 0 := CliffordAlgebra.contractLeft_one _ φ

theorem ctr_algebraMap (φ : Module.Dual R M) (r : R) : ctr φ (algebraMap R _ r) = 0 :=
  CliffordAlgebra.contractLeft_algebraMap _ φ r

/-- Induction on products of vectors. -/
theorem induction_ι {P : ExteriorAlgebra R M → Prop} (h0 : ∀ r, P (algebraMap R _ r))
    (h1 : ∀ x y, P x → P y → P (x + y)) (h2 : ∀ m x, P x → P (ι R m * x)) (x) : P x :=
  CliffordAlgebra.left_induction (Q := (0 : QuadraticForm R M)) h0 h1 (fun x m hx => h2 m x hx) x

/-- Contraction commutes with linear maps. -/
theorem ctr_map {M' : Type*} [AddCommGroup M'] [Module R M'] (φ : Module.Dual R M') (g : M →ₗ[R] M')
    (x : ExteriorAlgebra R M) : ctr φ (map g x) = map g (ctr (φ ∘ₗ g) x) := by
  induction x using induction_ι with
  | h0 r => rw [AlgHom.commutes, ctr_algebraMap, ctr_algebraMap, map_zero]
  | h1 x y hx hy => simp only [map_add, hx, hy]
  | h2 m x hx =>
    rw [map_mul, map_apply_ι, ctr_ι_mul, ctr_ι_mul, hx, map_sub, map_smul, map_mul, map_apply_ι]
    rfl

/-- The linear map `m ↦ m + t φ(m) a`. -/
def trans (a : M) (φ : Module.Dual R M) (t : R) : Module.End R M := 1 + t • φ.smulRight a

theorem trans_apply (a : M) (φ : Module.Dual R M) (t : R) (m : M) :
    trans a φ t m = m + t • φ m • a := rfl

/-- The derivation `x ↦ a ∧ (φ ⌋ x)`. -/
def der (a : M) (φ : Module.Dual R M) : Module.End R (ExteriorAlgebra R M) :=
  LinearMap.mulLeft R (ι R a) * ctr φ

theorem der_apply (a : M) (φ : Module.Dual R M) (x : ExteriorAlgebra R M) :
    der a φ x = ι R a * ctr φ x := rfl

theorem ι_mul_ι_mul (a m : M) (x : ExteriorAlgebra R M) :
    ι R a * (ι R m * x) = -(ι R m * (ι R a * x)) := by
  rw [← mul_assoc, ← mul_assoc, ← neg_mul, eq_neg_of_add_eq_zero_left (ι_add_mul_swap a m)]

theorem der_ι_mul (a : M) (φ : Module.Dual R M) (m : M) (x : ExteriorAlgebra R M) :
    der a φ (ι R m * x) = φ m • (ι R a * x) + ι R m * der a φ x := by
  rw [der_apply, ctr_ι_mul, mul_sub, mul_smul_comm, ι_mul_ι_mul, sub_neg_eq_add, der_apply]

/-- A transvection acts on the exterior algebra as `1 + t (a ∧ (φ ⌋ ·))`. -/
theorem map_trans (a : M) (φ : Module.Dual R M) (t : R) (x : ExteriorAlgebra R M) :
    map (trans a φ t) x = x + t • der a φ x := by
  induction x using induction_ι with
  | h0 r => rw [AlgHom.commutes, der_apply, ctr_algebraMap, mul_zero, smul_zero, add_zero]
  | h1 x y hx hy => simp only [map_add, hx, hy, smul_add]; abel
  | h2 m x hx =>
    have h : ι R a * der a φ x = 0 := by
      rw [der_apply, ← mul_assoc, ι_sq_zero, zero_mul]
    rw [map_mul, map_apply_ι, hx, trans_apply, map_add, map_smul, map_smul, der_ι_mul, add_mul,
      mul_add, mul_add, smul_mul_assoc, smul_mul_assoc, smul_mul_assoc, smul_mul_assoc,
      mul_smul_comm, mul_smul_comm, h]
    simp only [smul_zero, add_zero, smul_add, smul_smul]
    abel

/-! ## Contractions with alternating parity -/

/-- The sum of the `Y_{i₁} ⌋ ⋯ Y_{iᵣ} ⌋` over all `i₁ < ⋯ < iᵣ < c` of alternating parity with
`iᵣ ≡ c - 1` modulo `2`. -/
def alt (Y : ℕ → Module.Dual R M) : ℕ → ℕ → Module.End R (ExteriorAlgebra R M)
  | 0, _ => 1
  | _ + 1, 0 => 0
  | r + 1, 1 => alt Y r 0 * ctr (Y 0)
  | r + 1, c + 2 => alt Y (r + 1) c + alt Y r (c + 1) * ctr (Y (c + 1))
termination_by r c => (r, c)

variable (Y : ℕ → Module.Dual R M)

theorem alt_zero (c : ℕ) : alt Y 0 c = 1 := by rw [alt]

theorem alt_succ_zero (r : ℕ) : alt Y (r + 1) 0 = 0 := by rw [alt]

theorem alt_succ_one (r : ℕ) : alt Y (r + 1) 1 = alt Y r 0 * ctr (Y 0) := by rw [alt]

theorem alt_succ_add_two (r c : ℕ) :
    alt Y (r + 1) (c + 2) = alt Y (r + 1) c + alt Y r (c + 1) * ctr (Y (c + 1)) := by rw [alt]

theorem alt_one_mul (c : ℕ) (r : ℕ) :
    alt Y (r + 1) (c + 1) * ctr (Y c) = alt Y (r + 1) (c - 1) * ctr (Y c) := by
  cases c with
  | zero => rw [alt_succ_one, alt_succ_zero, mul_assoc, ctr_mul_self, mul_zero, zero_mul]
  | succ c =>
    rw [alt_succ_add_two, add_mul, mul_assoc, ctr_mul_self, mul_zero, add_zero, Nat.add_sub_cancel]

variable {Y}

theorem alt_congr {Y' : ℕ → Module.Dual R M} : ∀ (r c : ℕ), (∀ j < c, Y' j = Y j) →
    alt Y' r c = alt Y r c
  | 0, _ => fun _ => by rw [alt_zero, alt_zero]
  | _ + 1, 0 => fun _ => by rw [alt_succ_zero, alt_succ_zero]
  | r + 1, 1 => fun h => by
    rw [alt_succ_one, alt_succ_one, alt_congr r 0 (by omega), h 0 one_pos]
  | r + 1, c + 2 => fun h => by
    rw [alt_succ_add_two, alt_succ_add_two, alt_congr (r + 1) c fun j hj => h j (by omega),
      alt_congr r (c + 1) fun j hj => h j (by omega), h (c + 1) (by omega)]
termination_by r c => (r, c)

/-- The change of the forms under a transvection: `s Yᵢ` is added to `Y_{i-1}` and subtracted from
`Y_{i+1}`. -/
structure IsShift (Y Y' : ℕ → Module.Dual R M) (i : ℕ) (s : R) : Prop where
  pred : ∀ j, j + 1 = i → Y' j = Y j + s • Y i
  succ : Y' (i + 1) = Y (i + 1) - s • Y i
  other : ∀ j, j + 1 ≠ i → j ≠ i + 1 → Y' j = Y j

variable {Y' : ℕ → Module.Dual R M} {i : ℕ} {s : R}

theorem alt_shift_self (h : IsShift Y Y' i s) (hi : i ≠ 0) (r : ℕ) :
    alt Y' (r + 1) i = alt Y (r + 1) i + s • (alt Y r (i - 1) * ctr (Y i)) := by
  match i, h with
  | 0, _ => exact absurd rfl hi
  | 1, h =>
    rw [alt_succ_one, alt_succ_one, h.pred 0 rfl, alt_congr r 0 (by omega), ctr_add, ctr_smul, mul_add,
      mul_smul_comm]
  | i + 2, h =>
    rw [alt_succ_add_two, alt_succ_add_two, h.pred (i + 1) rfl,
      alt_congr (r + 1) i fun j hj => h.other j (by omega) (by omega),
      alt_congr r (i + 1) fun j hj => h.other j (by omega) (by omega), ctr_add, ctr_smul,
      mul_add, mul_smul_comm, add_assoc]
    rfl

/-- `alt Y r c` changes under a transvection only if `i = c` or `i = 0`. -/
theorem alt_shift (h : IsShift Y Y' i s) (hi : i ≠ 0) : ∀ (r c : ℕ), c ≠ i → alt Y' r c = alt Y r c
  | 0, _ => fun _ => by rw [alt_zero, alt_zero]
  | _ + 1, 0 => fun _ => by rw [alt_succ_zero, alt_succ_zero]
  | r + 1, 1 => fun hc => by
    rw [alt_succ_one, alt_succ_one, alt_congr r 0 (by omega), h.other 0 (by omega) (by omega)]
  | r + 1, c + 2 => fun hc => by
    rw [alt_succ_add_two, alt_succ_add_two]
    rcases lt_trichotomy (c + 1) i with h1 | h1 | h1
    · rw [alt_congr (r + 1) c fun j hj => h.other j (by omega) (by omega),
        alt_congr r (c + 1) fun j hj => h.other j (by omega) (by omega),
        h.other (c + 1) (by omega) (by omega)]
    · rw [alt_shift h hi (r + 1) c (by omega), h.other (c + 1) (by omega) (by omega)]
      cases r with
      | zero => rw [alt_zero, alt_zero]
      | succ r =>
        rw [h1, alt_shift_self h hi, add_mul, smul_mul_assoc, mul_assoc,
          ctr_mul_self, mul_zero, smul_zero, add_zero]
    · by_cases h2 : c = i
      · have e : alt Y' r (c + 1) = alt Y r (c + 1) := alt_shift h hi r (c + 1) (by omega)
        rw [e]
        clear e
        subst h2
        rw [alt_shift_self h hi, h.succ, ctr_sub, ctr_smul, mul_sub,
          mul_smul_comm]
        have : alt Y r (c + 1) * ctr (Y c) = alt Y r (c - 1) * ctr (Y c) := by
          cases r with
          | zero => rw [alt_zero, alt_zero]
          | succ r => exact alt_one_mul Y c r
        rw [this]; abel
      · rw [alt_shift h hi (r + 1) c h2, alt_shift h hi r (c + 1) (by omega),
          h.other (c + 1) (by omega) (by omega)]
termination_by r c => (r, c)

end MathlibExt.Electrical.Contraction
