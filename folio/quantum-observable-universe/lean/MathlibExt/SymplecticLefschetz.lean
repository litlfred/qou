import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Tactic.Module
import Mathlib.Tactic.Abel

/-!
# The Lefschetz property of a symplectic form

Let `M` be a module over a commutative ring `R` with a Darboux basis: vectors
`e i, f i` and dual functionals `e' i, f' i` for `i : ι`. In the exterior algebra
of `M` put `ω = ∑ i, e i ∧ f i`. If the exterior algebra has no `ℕ`-torsion, then
wedging with `ω ^ j` is injective in degree `k` whenever `k + j ≤ card ι`
(`Darboux.omega_pow_mul_injective`). In particular wedging with `ω` is injective
in every degree below half the rank of `M` (`Darboux.omega_mul_injective`).

The proof uses one commutator. Contracting with `f' i` after `e' i` and summing
gives an operator `Λ` lowering the degree by two, and on degree `k`
`Λ (ω ∧ x) = ω ∧ Λ x + (n - k) x`, `n = card ι`. If `ω ^ j ∧ x = 0`, applying `Λ`
and then `ω` shows `ω ^ (j + 1) ∧ Λ x = 0`, so `Λ x = 0` by induction on the
degree; what is left is a positive multiple of `ω ^ (j - 1) ∧ x`, and induction
on `j` finishes.

The torsion hypothesis is needed: for `n = 3`, `ω ∧ ω = 2 (…)` vanishes in
characteristic two.

The classical statement is the Lefschetz property of a symplectic form
(-- Ref: [huybrechts2005-complex-geometry]); the proof here is self-contained.
-/

namespace MathlibExt.SymplecticLefschetz

open ExteriorAlgebra

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]

/-- A Darboux basis: vectors `e, f`, functionals `e', f'` dual to them, and the
expansion of every vector in them. -/
structure Darboux (R M ι : Type*) [CommRing R] [AddCommGroup M] [Module R M]
    [Fintype ι] [DecidableEq ι] where
  e : ι → M
  f : ι → M
  e' : ι → Module.Dual R M
  f' : ι → Module.Dual R M
  e'_e : ∀ i j, e' i (e j) = if i = j then 1 else 0
  e'_f : ∀ i j, e' i (f j) = 0
  f'_e : ∀ i j, f' i (e j) = 0
  f'_f : ∀ i j, f' i (f j) = if i = j then 1 else 0
  expand : ∀ v, ∑ i, (e' i v • e i + f' i v • f i) = v

/-- Contraction of a form with a functional. -/
abbrev con (d : Module.Dual R M) : ExteriorAlgebra R M →ₗ[R] ExteriorAlgebra R M :=
  CliffordAlgebra.contractLeft (Q := (0 : QuadraticForm R M)) d

theorem con_ι_mul (d : Module.Dual R M) (v : M) (x : ExteriorAlgebra R M) :
    con d (ExteriorAlgebra.ι R v * x) = d v • x - ExteriorAlgebra.ι R v * con d x :=
  CliffordAlgebra.contractLeft_ι_mul d v x

/-- The degree-`k` part. -/
abbrev deg (R M : Type*) [CommRing R] [AddCommGroup M] [Module R M] (k : ℕ) :
    Submodule R (ExteriorAlgebra R M) :=
  LinearMap.range (ExteriorAlgebra.ι R : M →ₗ[R] ExteriorAlgebra R M) ^ k

theorem con_deg_zero (d : Module.Dual R M) {x : ExteriorAlgebra R M} (hx : x ∈ deg R M 0) :
    con d x = 0 := by
  have h1 : x ∈ (1 : Submodule R (ExteriorAlgebra R M)) := by simpa only [pow_zero] using hx
  obtain ⟨r, rfl⟩ := Submodule.mem_one.mp h1
  exact CliffordAlgebra.contractLeft_algebraMap (Q := (0 : QuadraticForm R M)) d r

theorem deg_succ_induction {k : ℕ} {p : ExteriorAlgebra R M → Prop}
    (hadd : ∀ x y, p x → p y → p (x + y))
    (hmul : ∀ v, ∀ x ∈ deg R M k, p (ExteriorAlgebra.ι R v * x))
    {x : ExteriorAlgebra R M} (hx : x ∈ deg R M (k + 1)) : p x := by
  rw [deg, pow_succ'] at hx
  refine Submodule.mul_induction_on hx ?_ hadd
  rintro _ ⟨v, rfl⟩ y hy
  exact hmul v y hy

theorem ι_mul_mem {k : ℕ} (v : M) {x : ExteriorAlgebra R M} (hx : x ∈ deg R M k) :
    ExteriorAlgebra.ι R v * x ∈ deg R M (k + 1) := by
  rw [deg, pow_succ']
  exact Submodule.mul_mem_mul ⟨v, rfl⟩ hx

/-- Contraction lowers the degree by one. -/
theorem con_mem (d : Module.Dual R M) : ∀ {k : ℕ} {x : ExteriorAlgebra R M},
    x ∈ deg R M (k + 1) → con d x ∈ deg R M k
  | 0, x, hx => by
    refine deg_succ_induction (p := fun x => con d x ∈ deg R M 0) ?_ ?_ hx
    · intro x y hx hy
      rw [map_add]; exact add_mem hx hy
    · intro v x hx
      rw [con_ι_mul, con_deg_zero d hx, mul_zero, sub_zero]
      exact Submodule.smul_mem _ _ hx
  | k + 1, x, hx => by
    refine deg_succ_induction (p := fun x => con d x ∈ deg R M (k + 1)) ?_ ?_ hx
    · intro x y hx hy
      rw [map_add]; exact add_mem hx hy
    · intro v x hx
      rw [con_ι_mul]
      exact sub_mem (Submodule.smul_mem _ _ hx) (ι_mul_mem v (con_mem d hx))

namespace Darboux

variable (B : Darboux R M ι)

/-- The symplectic form `ω = ∑ i, e i ∧ f i`. -/
def omega : ExteriorAlgebra R M :=
  ∑ i, ExteriorAlgebra.ι R (B.e i) * ExteriorAlgebra.ι R (B.f i)

/-- The lowering operator `Λ = ∑ i, con (f' i) ∘ con (e' i)`. -/
def lower : ExteriorAlgebra R M →ₗ[R] ExteriorAlgebra R M :=
  ∑ i, con (B.f' i) ∘ₗ con (B.e' i)

/-- The number operator `∑ i, e i ∧ con (e' i) + f i ∧ con (f' i)`. -/
def number (x : ExteriorAlgebra R M) : ExteriorAlgebra R M :=
  ∑ i, (ExteriorAlgebra.ι R (B.e i) * con (B.e' i) x + ExteriorAlgebra.ι R (B.f i) * con (B.f' i) x)

theorem ι_mul_ι_mul (v w : M) (x : ExteriorAlgebra R M) :
    ExteriorAlgebra.ι R v * (ExteriorAlgebra.ι R w * x)
      = -(ExteriorAlgebra.ι R w * (ExteriorAlgebra.ι R v * x)) := by
  rw [← mul_assoc, ← mul_assoc, ← neg_mul]
  congr 1
  exact eq_neg_of_add_eq_zero_left (ExteriorAlgebra.ι_add_mul_swap v w)

theorem number_ι_mul (v : M) (x : ExteriorAlgebra R M) :
    B.number (ExteriorAlgebra.ι R v * x)
      = ExteriorAlgebra.ι R v * x + ExteriorAlgebra.ι R v * B.number x := by
  have h : ExteriorAlgebra.ι R v * x
      = ∑ i, (B.e' i v • (ExteriorAlgebra.ι R (B.e i) * x)
          + B.f' i v • (ExteriorAlgebra.ι R (B.f i) * x)) := by
    conv_lhs => rw [← B.expand v]
    simp only [map_sum, map_add, map_smul, Finset.sum_mul, add_mul, smul_mul_assoc]
  conv_rhs => rw [h]
  simp only [number, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [con_ι_mul, con_ι_mul, mul_sub, mul_sub, mul_add, ι_mul_ι_mul (B.e i) v,
    ι_mul_ι_mul (B.f i) v, mul_smul_comm, mul_smul_comm]
  abel

/-- The number operator multiplies by the degree. -/
theorem number_eq : ∀ {k : ℕ} {x : ExteriorAlgebra R M}, x ∈ deg R M k → B.number x = k • x
  | 0, x, hx => by simp [number, con_deg_zero _ hx]
  | k + 1, x, hx => by
    refine deg_succ_induction (p := fun x => B.number x = (k + 1) • x) ?_ ?_ hx
    · intro x y hx hy
      rw [smul_add, ← hx, ← hy]
      simp only [number, map_add, mul_add, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun i _ => by abel
    · intro v x hx
      rw [number_ι_mul, number_eq hx, mul_smul_comm, succ_nsmul']

theorem con_e'_omega_mul (i : ι) (x : ExteriorAlgebra R M) :
    con (B.e' i) (B.omega * x) = ExteriorAlgebra.ι R (B.f i) * x + B.omega * con (B.e' i) x := by
  simp only [omega, Finset.sum_mul, map_sum, mul_assoc, con_ι_mul, B.e'_e, B.e'_f, zero_smul,
    zero_sub, mul_neg, sub_neg_eq_add, Finset.sum_add_distrib, ite_smul, one_smul,
    Finset.sum_ite_eq, Finset.mem_univ, if_true]

theorem con_f'_omega_mul (i : ι) (x : ExteriorAlgebra R M) :
    con (B.f' i) (B.omega * x) = -(ExteriorAlgebra.ι R (B.e i) * x) + B.omega * con (B.f' i) x := by
  simp only [omega, Finset.sum_mul, map_sum, mul_assoc, con_ι_mul, B.f'_e, B.f'_f, zero_smul,
    zero_sub, mul_sub, neg_sub, Finset.sum_sub_distrib, ite_smul, one_smul, mul_ite, mul_zero,
    Finset.sum_ite_eq, Finset.mem_univ, if_true]
  abel

/-- The commutator `Λ ω + N = ω Λ + n`. -/
theorem lower_omega_mul (x : ExteriorAlgebra R M) :
    B.lower (B.omega * x) + B.number x = B.omega * B.lower x + Fintype.card ι • x := by
  have hc : Fintype.card ι • x = ∑ _i : ι, x := by simp
  rw [hc]
  simp only [lower, number, LinearMap.sum_apply, LinearMap.comp_apply, Finset.mul_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [con_e'_omega_mul, map_add, con_ι_mul, con_f'_omega_mul, B.f'_f, if_pos rfl, one_smul]
  abel

theorem omega_mul_mem {k : ℕ} {x : ExteriorAlgebra R M} (hx : x ∈ deg R M k) :
    B.omega * x ∈ deg R M (k + 2) := by
  rw [omega, Finset.sum_mul]
  refine Submodule.sum_mem _ fun i _ => ?_
  rw [mul_assoc]
  exact ι_mul_mem _ (ι_mul_mem _ hx)

theorem omega_pow_mul_mem {k : ℕ} (j : ℕ) {x : ExteriorAlgebra R M} (hx : x ∈ deg R M k) :
    B.omega ^ j * x ∈ deg R M (k + 2 * j) := by
  induction j with
  | zero => simpa using hx
  | succ j ih =>
    rw [pow_succ', mul_assoc]
    exact B.omega_mul_mem ih

/-- On degree `k`, `Λ ω^(j+1) = ω^(j+1) Λ + (j+1)(n - k - j) ω^j`, written without
subtraction for `n = k + j + m`. -/
theorem lower_omega_pow_mul {k m : ℕ} {x : ExteriorAlgebra R M} (hx : x ∈ deg R M k) (j : ℕ)
    (hn : Fintype.card ι = k + j + m) :
    B.lower (B.omega ^ (j + 1) * x)
      = B.omega ^ (j + 1) * B.lower x + ((j + 1) * m) • (B.omega ^ j * x) := by
  induction j generalizing m with
  | zero =>
    have h := B.lower_omega_mul x
    rw [B.number_eq hx, hn, add_zero, add_smul] at h
    simp only [zero_add, pow_one, pow_zero, one_mul]
    refine add_right_cancel (b := k • x) ?_
    rw [h]; abel
  | succ j ih =>
    have h := B.lower_omega_mul (B.omega ^ (j + 1) * x)
    rw [B.number_eq (B.omega_pow_mul_mem (j + 1) hx),
      ih (m := m + 1) (by omega), hn, mul_add B.omega, ← mul_assoc, ← pow_succ', mul_smul_comm,
      ← mul_assoc, ← pow_succ', ← mul_assoc, ← pow_succ'] at h
    refine add_right_cancel (b := (k + 2 * (j + 1)) • (B.omega ^ (j + 1) * x)) ?_
    rw [h]
    module

/-- **Lefschetz.** Without `ℕ`-torsion, wedging with `ω ^ j` is injective in
degree `k` when `k + j ≤ n`, half the rank. -/
theorem omega_pow_mul_injective
    (htor : ∀ (m : ℕ) (y : ExteriorAlgebra R M), m ≠ 0 → m • y = 0 → y = 0) :
    ∀ (k j : ℕ), k + j ≤ Fintype.card ι → ∀ x ∈ deg R M k, B.omega ^ j * x = 0 → x = 0 := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ihk =>
  intro j
  induction j with
  | zero => intro _ x _ h; simpa using h
  | succ j ihj =>
    intro hkj x hx h
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le hkj
    have key := B.lower_omega_pow_mul (m := m + 1) hx j (by omega)
    rw [h, map_zero] at key
    have hlow : B.lower x = 0 := by
      match k, ihk, hx, hkj with
      | 0, _, hx, _ => simp [lower, con_deg_zero _ hx]
      | 1, _, hx, _ => simp [lower, con_deg_zero _ (con_mem _ hx)]
      | k + 2, ihk, hx, hkj =>
        refine ihk k (by omega) (j + 2) (by omega) _ ?_ ?_
        · rw [lower, LinearMap.sum_apply]
          exact Submodule.sum_mem _ fun i _ => con_mem _ (con_mem _ hx)
        · have h2 := congrArg (fun y => B.omega * y) key
          simp only [mul_zero, mul_add, mul_smul_comm] at h2
          rw [← mul_assoc, ← mul_assoc, ← pow_succ', ← pow_succ', h, smul_zero, add_zero] at h2
          exact h2.symm
    rw [hlow, mul_zero, zero_add] at key
    exact ihj (by omega) x hx (htor _ _ (by positivity) key.symm)

/-- Wedging with `ω` is injective in every degree below half the rank. -/
theorem omega_mul_injective
    (htor : ∀ (m : ℕ) (y : ExteriorAlgebra R M), m ≠ 0 → m • y = 0 → y = 0)
    {k : ℕ} (hk : k < Fintype.card ι) {x : ExteriorAlgebra R M} (hx : x ∈ deg R M k)
    (h : B.omega * x = 0) : x = 0 :=
  B.omega_pow_mul_injective htor k 1 hk x hx (by rwa [pow_one])

/-- Over a `ℚ`-algebra the torsion hypothesis holds. -/
theorem omega_mul_injective_of_rat [Algebra ℚ R] {k : ℕ} (hk : k < Fintype.card ι)
    {x : ExteriorAlgebra R M} (hx : x ∈ deg R M k) (h : B.omega * x = 0) : x = 0 := by
  refine B.omega_mul_injective (fun m y hm hy => ?_) hk hx h
  have h1 : algebraMap ℚ R (m : ℚ)⁻¹ * (m : R) = 1 := by
    rw [← map_natCast (algebraMap ℚ R), ← map_mul, inv_mul_cancel₀ (Nat.cast_ne_zero.mpr hm),
      map_one]
  rw [← one_smul R y, ← h1, mul_smul, Nat.cast_smul_eq_nsmul, hy, smul_zero]

end Darboux

end MathlibExt.SymplecticLefschetz
