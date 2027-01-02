import BraidKnotOctonion.QuantumWeylColourSwapLusztig
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Module
import Mathlib.Algebra.NoZeroSMulDivisors.Pi

/-!
# Lusztig's formula with the integral divided powers, and with every term

`QuantumWeylColourSwapLusztig` compares the colour swap `Tw` with Lusztig's sum written out with
explicit tables `dE2, dE3, dF2, dF3` and with the terms `a, b, c ≤ 3` only. This file removes both
restrictions.

* **The divided powers are characterised, not chosen.** Over `A = ℤ[v, v⁻¹]` the equation
  `[a]_v! · D = E^a` has at most one solution, since `A` is a domain and `[a]_v! ≠ 0`. So the
  divided powers of the integral form act on the lattice `A^{27}` by the tables (`divided_unique`).
* **Specialisation.** For a commutative ring `K` and a unit `q`, a `K`-linear operator on `K^{27}`
  that agrees with `D` on the image of the lattice under `v ↦ q` is the table over `K`
  (`isDivided_E_iff`, `isDivided_F_iff`). This holds at roots of unity too.
* **All terms.** `Tw_eq_sum`: on a vector of weight `n`, `Tw q` is Lusztig's sum over all
  `a, b, c < N` with `a - b + c = -n`, for every `N ≥ 4`. The terms with an index at least `4`
  vanish because the divided powers do.
* **One strand.** `swap_eq_sum`: on `V = K³` the same formula is
  `e₀ ↦ -q e₁, e₁ ↦ e₀, e₂ ↦ e₂`.
-/

namespace QOU.Braiding.QuantumWeylColourSwapLusztig

open QOU.Braiding.JimboGl3Singlet QOU.Braiding.QuantumWeylColourSwap
open LaurentPolynomial (T)
open scoped LaurentPolynomial

section Quantum

variable {K L : Type*} [CommRing K] [CommRing L]

/-- The quantum integer `[n] = Σ_{i<n} q^{n-1-i} q^{-i}`. -/
def qint (q qi : K) (n : ℕ) : K := ∑ i ∈ Finset.range n, q ^ (n - 1 - i) * qi ^ i

/-- The quantum factorial `[a]!`. -/
def qfac (q qi : K) (a : ℕ) : K := ∏ i ∈ Finset.range a, qint q qi (i + 1)

theorem qfac_map (f : K →+* L) (q qi : K) (a : ℕ) : f (qfac q qi a) = qfac (f q) (f qi) a := by
  simp [qfac, qint, map_prod, map_sum]

theorem qfac_one (a : ℕ) : qfac (1 : ℤ) 1 a = a.factorial := by
  induction a with
  | zero => simp [qfac]
  | succ a ih =>
    rw [qfac, Finset.prod_range_succ, ← qfac, ih, Nat.factorial_succ]
    simp [qint, mul_comm]

/-- The specialisation `ℤ[v, v⁻¹] → K`, `v ↦ q`. -/
noncomputable def spec (q : Kˣ) : ℤ[T;T⁻¹] →+* K := LaurentPolynomial.eval₂ (Int.castRingHom K) q

@[simp] theorem spec_T (q : Kˣ) (n : ℤ) : spec q (T n) = ((q ^ n : Kˣ) : K) := by simp [spec]

/-- `[a]_v!` is not zero in `ℤ[v, v⁻¹]`: at `v = 1` it is `a!`. -/
theorem qfac_ne_zero (a : ℕ) : qfac (T 1 : ℤ[T;T⁻¹]) (T (-1)) a ≠ 0 := fun h => by
  have := congrArg (spec (1 : ℤˣ)) h
  rw [qfac_map, map_zero, spec_T, spec_T, one_zpow, one_zpow, Units.val_one, qfac_one] at this
  exact Nat.factorial_ne_zero a (by exact_mod_cast this)

/-- `[a]_v!` is not a zero divisor in `ℤ[v, v⁻¹]`, so divided powers over it are unique. -/
theorem divided_unique {M : Type*} [AddCommGroup M] [Module ℤ[T;T⁻¹] M]
    [NoZeroSMulDivisors ℤ[T;T⁻¹] M] {a : ℕ} {D D' X : M → M}
    (h : ∀ w, qfac (T 1 : ℤ[T;T⁻¹]) (T (-1)) a • D w = X^[a] w)
    (h' : ∀ w, qfac (T 1 : ℤ[T;T⁻¹]) (T (-1)) a • D' w = X^[a] w) : D = D' :=
  funext fun w => smul_right_injective _ (qfac_ne_zero a) ((h w).trans (h' w).symm)

/-- `DK` is the `a`-th divided power of `X`, specialised along `p`: there is an operator `D` on the
lattice `M` over `ℤ[v, v⁻¹]` with `[a]_v! · D = X^a`, and `DK` agrees with `D` on the image of `p`. -/
def IsDivided {M N : Type*} [AddCommGroup M] [Module ℤ[T;T⁻¹] M] [AddCommGroup N] [Module K N]
    (p : M → N) (X : M → M) (a : ℕ) (DK : N →ₗ[K] N) : Prop :=
  ∃ D : M → M, (∀ w, qfac (T 1 : ℤ[T;T⁻¹]) (T (-1)) a • D w = X^[a] w) ∧ ∀ w, DK (p w) = p (D w)

theorem T_mul : (T 1 * T (-1) : ℤ[T;T⁻¹]) = 1 := by rw [← LaurentPolynomial.T_add]; simp

end Quantum

section Three

variable {K L : Type*} [CommRing K] [CommRing L]

/-- The table of `E^(a)` on `V^{⊗3}`. -/
def dpE (q qi : K) : ℕ → T3 K → T3 K
  | 0 => fun w => w
  | 1 => DE q qi
  | 2 => dE2 q qi
  | 3 => dE3 q qi
  | _ + 4 => fun _ => 0

/-- The table of `F^(a)` on `V^{⊗3}`. -/
def dpF (q qi : K) : ℕ → T3 K → T3 K
  | 0 => fun w => w
  | 1 => DF q qi
  | 2 => dF2 q qi
  | 3 => dF3 q qi
  | _ + 4 => fun _ => 0

theorem DE_zero (q qi : K) : DE q qi 0 = 0 := by funext a b c; simp [DE]
theorem DF_zero (q qi : K) : DF q qi 0 = 0 := by funext a b c; simp [DF]

theorem qfac_two (q qi : K) : qfac q qi 2 = q + qi := by
  simp [qfac, qint, Finset.prod_range_succ, Finset.sum_range_succ]

theorem qfac_three (q qi : K) (hq : q * qi = 1) :
    qfac q qi 3 = (q + qi) * (q ^ 2 + 1 + qi ^ 2) := by
  simp [qfac, qint, Finset.prod_range_succ, Finset.sum_range_succ, hq]

/-- `[a]! · E^(a) = E^a` for every `a`, over every commutative ring. -/
theorem qfac_smul_dpE (q qi : K) (hq : q * qi = 1) (w : T3 K) :
    ∀ a, qfac q qi a • dpE q qi a w = (DE q qi)^[a] w
  | 0 => by simp [qfac, dpE]
  | 1 => by simp [qfac, qint, dpE]
  | 2 => by rw [qfac_two]; exact two_dE2 q qi hq w
  | 3 => by rw [qfac_three q qi hq]; exact six_dE3 q qi hq w
  | a + 4 => by
    rw [Function.iterate_add_apply]
    change _ • (0 : T3 K) = (DE q qi)^[a] (DE q qi (DE q qi (DE q qi (DE q qi w))))
    rw [DE_pow_four, smul_zero, Function.iterate_fixed (DE_zero q qi)]

/-- `[a]! · F^(a) = F^a` for every `a`, over every commutative ring. -/
theorem qfac_smul_dpF (q qi : K) (hq : q * qi = 1) (w : T3 K) :
    ∀ a, qfac q qi a • dpF q qi a w = (DF q qi)^[a] w
  | 0 => by simp [qfac, dpF]
  | 1 => by simp [qfac, qint, dpF]
  | 2 => by rw [qfac_two]; exact two_dF2 q qi hq w
  | 3 => by rw [qfac_three q qi hq]; exact six_dF3 q qi hq w
  | a + 4 => by
    rw [Function.iterate_add_apply]
    change _ • (0 : T3 K) = (DF q qi)^[a] (DF q qi (DF q qi (DF q qi (DF q qi w))))
    rw [DF_pow_four, smul_zero, Function.iterate_fixed (DF_zero q qi)]

/-- Apply a ring map to every coordinate. -/
def push (f : K →+* L) (w : T3 K) : T3 L := fun a b c => f (w a b c)

theorem push_dpE (f : K →+* L) (q qi : K) (w : T3 K) (a : ℕ) :
    push f (dpE q qi a w) = dpE (f q) (f qi) a (push f w) := by
  match a with
  | 0 => rfl
  | 1 => funext x y z; simp [push, dpE, DE, kdr, apply_ite f]
  | 2 => funext x y z; simp [push, dpE, dE2, apply_ite f]
  | 3 => funext x y z; simp [push, dpE, dE3, apply_ite f]
  | _ + 4 => funext x y z; simp [push, dpE]

theorem push_dpF (f : K →+* L) (q qi : K) (w : T3 K) (a : ℕ) :
    push f (dpF q qi a w) = dpF (f q) (f qi) a (push f w) := by
  match a with
  | 0 => rfl
  | 1 => funext x y z; simp [push, dpF, DF, kdi, apply_ite f]
  | 2 => funext x y z; simp [push, dpF, dF2, apply_ite f]
  | 3 => funext x y z; simp [push, dpF, dF3, apply_ite f]
  | _ + 4 => funext x y z; simp [push, dpF]

/-- The table of `E^(a)` as a linear map. -/
def dpEl (q qi : K) (a : ℕ) : T3 K →ₗ[K] T3 K where
  toFun := dpE q qi a
  map_add' u v := by
    match a with
    | 0 => rfl
    | 1 => funext x y z; simp only [dpE, DE, Pi.add_apply]; split_ifs <;> ring
    | 2 => funext x y z; simp only [dpE, dE2, Pi.add_apply]; split_ifs <;> ring
    | 3 => funext x y z; simp only [dpE, dE3, Pi.add_apply]; split_ifs <;> ring
    | _ + 4 => simp [dpE]
  map_smul' r v := by
    match a with
    | 0 => rfl
    | 1 => funext x y z; simp only [dpE, DE, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring
    | 2 => funext x y z; simp only [dpE, dE2, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring
    | 3 => funext x y z; simp only [dpE, dE3, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring
    | _ + 4 => simp [dpE]

/-- The table of `F^(a)` as a linear map. -/
def dpFl (q qi : K) (a : ℕ) : T3 K →ₗ[K] T3 K where
  toFun := dpF q qi a
  map_add' u v := by
    match a with
    | 0 => rfl
    | 1 => funext x y z; simp only [dpF, DF, Pi.add_apply]; split_ifs <;> ring
    | 2 => funext x y z; simp only [dpF, dF2, Pi.add_apply]; split_ifs <;> ring
    | 3 => funext x y z; simp only [dpF, dF3, Pi.add_apply]; split_ifs <;> ring
    | _ + 4 => simp [dpF]
  map_smul' r v := by
    match a with
    | 0 => rfl
    | 1 => funext x y z; simp only [dpF, DF, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring
    | 2 => funext x y z; simp only [dpF, dF2, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring
    | 3 => funext x y z; simp only [dpF, dF3, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring
    | _ + 4 => simp [dpF]

/-- Two linear maps out of `K^{27}` that agree on the image of the lattice agree. -/
theorem ext_push (f : K →+* L) {M : Type*} [AddCommMonoid M] [Module L M] {g h : T3 L →ₗ[L] M}
    (H : ∀ w : T3 K, g (push f w) = h (push f w)) : g = h := by
  refine LinearMap.pi_ext' fun x => LinearMap.pi_ext' fun y => LinearMap.pi_ext' fun z =>
    LinearMap.ext_ring ?_
  have := H (Pi.single x (Pi.single y (Pi.single z 1)))
  rwa [show push f (Pi.single x (Pi.single y (Pi.single z (1 : K)))) =
    Pi.single x (Pi.single y (Pi.single z (1 : L))) from funext fun a => funext fun b => funext fun c => by
      by_cases hx : a = x <;> by_cases hy : b = y <;> by_cases hz : c = z <;>
        simp [push, Pi.single_apply, hx, hy, hz]] at this

/-- The specialised divided power `E^(a)` on `V^{⊗3}` exists, is unique, and is the table. -/
theorem isDivided_E_iff (q : Kˣ) (a : ℕ) (DK : T3 K →ₗ[K] T3 K) :
    IsDivided (push (spec q)) (DE (T 1) (T (-1))) a DK ↔ DK = dpEl (q : K) ((q⁻¹ : Kˣ) : K) a := by
  constructor
  · rintro ⟨D, h, hK⟩
    refine ext_push (spec q) fun w => ?_
    rw [hK, divided_unique h fun w => qfac_smul_dpE _ _ T_mul w a, push_dpE]; simp [dpEl]
  · rintro rfl
    refine ⟨_, fun w => qfac_smul_dpE _ _ T_mul w a, fun w => ?_⟩
    rw [push_dpE]; simp [dpEl]

/-- The specialised divided power `F^(a)` on `V^{⊗3}` exists, is unique, and is the table. -/
theorem isDivided_F_iff (q : Kˣ) (a : ℕ) (DK : T3 K →ₗ[K] T3 K) :
    IsDivided (push (spec q)) (DF (T 1) (T (-1))) a DK ↔ DK = dpFl (q : K) ((q⁻¹ : Kˣ) : K) a := by
  constructor
  · rintro ⟨D, h, hK⟩
    refine ext_push (spec q) fun w => ?_
    rw [hK, divided_unique h fun w => qfac_smul_dpF _ _ T_mul w a, push_dpF]; simp [dpFl]
  · rintro rfl
    refine ⟨_, fun w => qfac_smul_dpF _ _ T_mul w a, fun w => ?_⟩
    rw [push_dpF]; simp [dpFl]

/-- One term of Lusztig's sum. -/
def term {N : Type*} [AddCommGroup N] [Module K N] (q : Kˣ) (E F : ℕ → N →ₗ[K] N) (n : ℤ) (w : N)
    (a b c : ℕ) : N :=
  if (a : ℤ) - b + c = -n then
    ((-1) ^ b * ((q ^ ((b : ℤ) - a * c) : Kˣ) : K)) • E a (F b (E c w)) else 0

/-- A sum over `range N` of terms that vanish from `m` on is the sum over `range m`. -/
theorem sum_range_eq {M : Type*} [AddCommMonoid M] {m N : ℕ} (hN : m ≤ N) {g : ℕ → M}
    (h : ∀ a, g (a + m) = 0) : ∑ a ∈ Finset.range N, g a = ∑ a ∈ Finset.range m, g a :=
  (Finset.sum_subset (Finset.range_mono hN) fun a _ ha => by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' (not_lt.1 (Finset.mem_range.not.1 ha))
    exact h k).symm

/-- Only the terms with all three indices below `m` count, if the operators vanish from `m` on. -/
theorem sum_term {M : Type*} [AddCommGroup M] [Module K M] (q : Kˣ) {E F : ℕ → M →ₗ[K] M} {m N : ℕ}
    (hE : ∀ k, E (k + m) = 0) (hF : ∀ k, F (k + m) = 0) (n : ℤ) (w : M) (hN : m ≤ N) :
    ∑ a ∈ Finset.range N, ∑ b ∈ Finset.range N, ∑ c ∈ Finset.range N, term q E F n w a b c =
    ∑ a ∈ Finset.range m, ∑ b ∈ Finset.range m, ∑ c ∈ Finset.range m, term q E F n w a b c := by
  rw [sum_range_eq hN fun a => by simp [term, hE]]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [sum_range_eq hN fun b => by simp [term, hF]]
  exact Finset.sum_congr rfl fun b _ => sum_range_eq hN fun c => by simp [term, hE]

theorem wproj_eq_zero {n : ℤ} (h : n < -3 ∨ 3 < n) (w : T3 K) : wproj n w = 0 := by
  funext a b c
  have : ∀ x, -1 ≤ wt1 x ∧ wt1 x ≤ 1 := by decide
  have ha := this a; have hb := this b; have hc := this c
  exact if_neg (by omega)

theorem Tw_zero (q : K) : Tw q 0 = 0 := by
  funext a b c; fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [Tw]

theorem val_pow_inv (q : Kˣ) (k : ℕ) : (((q ^ k)⁻¹ : Kˣ) : K) = ((q⁻¹ : Kˣ) : K) ^ k := by
  rw [← inv_pow, Units.val_pow_eq_pow_val]

set_option maxHeartbeats 1000000 in
/-- The sum over `range 4` is the explicit sum of `lusztigT`, weight by weight. -/
theorem sum_wproj (q : Kˣ) (n : ℤ) (h₁ : -3 ≤ n) (h₂ : n ≤ 3) (w : T3 K) :
    ∑ a ∈ Finset.range 4, ∑ b ∈ Finset.range 4, ∑ c ∈ Finset.range 4,
      term q (dpEl (q : K) ((q⁻¹ : Kˣ) : K)) (dpFl (q : K) ((q⁻¹ : Kˣ) : K)) n (wproj n w) a b c =
    Tw (q : K) (wproj n w) := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := q.mul_inv
  have E0 : ∀ v, dpEl (q : K) ((q⁻¹ : Kˣ) : K) 0 v = v := fun _ => rfl
  have E1 : ∀ v, dpEl (q : K) ((q⁻¹ : Kˣ) : K) 1 v = DE (q : K) ((q⁻¹ : Kˣ) : K) v := fun _ => rfl
  have E2 : ∀ v, dpEl (q : K) ((q⁻¹ : Kˣ) : K) 2 v = dE2 (q : K) ((q⁻¹ : Kˣ) : K) v := fun _ => rfl
  have E3 : ∀ v, dpEl (q : K) ((q⁻¹ : Kˣ) : K) 3 v = dE3 (q : K) ((q⁻¹ : Kˣ) : K) v := fun _ => rfl
  have F0 : ∀ v, dpFl (q : K) ((q⁻¹ : Kˣ) : K) 0 v = v := fun _ => rfl
  have F1 : ∀ v, dpFl (q : K) ((q⁻¹ : Kˣ) : K) 1 v = DF (q : K) ((q⁻¹ : Kˣ) : K) v := fun _ => rfl
  have F2 : ∀ v, dpFl (q : K) ((q⁻¹ : Kˣ) : K) 2 v = dF2 (q : K) ((q⁻¹ : Kˣ) : K) v := fun _ => rfl
  have F3 : ∀ v, dpFl (q : K) ((q⁻¹ : Kˣ) : K) 3 v = dF3 (q : K) ((q⁻¹ : Kˣ) : K) v := fun _ => rfl
  interval_cases n
  · rw [Tw_eq_lusztigWm3 _ _ hq, lusztigWm3]
    simp [term, Finset.sum_range_succ, E0, E1, E2, E3, F0, F1, F2, F3, val_pow_inv, zpow_ofNat]
    module
  · rw [Tw_eq_lusztigWm2 _ _ hq, lusztigWm2]
    simp [term, Finset.sum_range_succ, E0, E1, E2, E3, F0, F1, F2, F3, val_pow_inv, zpow_ofNat]
    module
  · rw [Tw_eq_lusztigWm1 _ _ hq, lusztigWm1]
    simp [term, Finset.sum_range_succ, E0, E1, E2, E3, F0, F1, F2, F3, val_pow_inv, zpow_ofNat]
    module
  · rw [Tw_eq_lusztigW0 _ _ hq, lusztigW0]
    simp [term, Finset.sum_range_succ, E0, E1, E2, E3, F0, F1, F2, F3, val_pow_inv, zpow_ofNat]
    module
  · rw [Tw_eq_lusztigW1 _ _ hq, lusztigW1]
    simp [term, Finset.sum_range_succ, E0, E1, E2, E3, F0, F1, F2, F3, val_pow_inv, zpow_ofNat]
    module
  · rw [Tw_eq_lusztigW2 _ _ hq, lusztigW2]
    simp [term, Finset.sum_range_succ, E0, E1, E2, E3, F0, F1, F2, F3, val_pow_inv, zpow_ofNat]
    module
  · rw [Tw_eq_lusztigW3 _ _ hq, lusztigW3]
    simp [term, Finset.sum_range_succ, E0, E1, E2, E3, F0, F1, F2, F3, val_pow_inv, zpow_ofNat]
    try module

/-- **The colour swap is Lusztig's quantum Weyl element, with every term of the sum.** -/
theorem Tw_eq_sum (q : Kˣ) {E F : ℕ → T3 K →ₗ[K] T3 K}
    (hE : ∀ a, IsDivided (push (spec q)) (DE (T 1) (T (-1))) a (E a))
    (hF : ∀ a, IsDivided (push (spec q)) (DF (T 1) (T (-1))) a (F a))
    {N : ℕ} (hN : 4 ≤ N) (n : ℤ) (w : T3 K) :
    Tw (q : K) (wproj n w) =
      ∑ a ∈ Finset.range N, ∑ b ∈ Finset.range N, ∑ c ∈ Finset.range N, term q E F n (wproj n w) a b c := by
  obtain rfl : E = dpEl (q : K) ((q⁻¹ : Kˣ) : K) := funext fun a => (isDivided_E_iff q a _).1 (hE a)
  obtain rfl : F = dpFl (q : K) ((q⁻¹ : Kˣ) : K) := funext fun a => (isDivided_F_iff q a _).1 (hF a)
  rw [sum_term q (fun _ => rfl) (fun _ => rfl) n _ hN]
  by_cases h : -3 ≤ n ∧ n ≤ 3
  · exact (sum_wproj q n h.1 h.2 w).symm
  · rw [wproj_eq_zero (by omega), Tw_zero]; simp [term]

end Three

section One

variable {K L : Type*} [CommRing K] [CommRing L]

/-- `E` on `V = K³`: `e₁ ↦ e₀`. -/
def eV (w : Fin 3 → K) : Fin 3 → K := fun x => if x = 0 then w 1 else 0

/-- `F` on `V = K³`: `e₀ ↦ e₁`. -/
def fV (w : Fin 3 → K) : Fin 3 → K := fun x => if x = 1 then w 0 else 0

/-- The corrected swap `e₀ ↦ -q e₁`, `e₁ ↦ e₀`, `e₂ ↦ e₂`. -/
def swapV (q : K) (w : Fin 3 → K) : Fin 3 → K :=
  fun x => if x = 0 then w 1 else if x = 1 then -q * w 0 else w 2

/-- The weight-`n` part of `w ∈ V`. -/
def wprojV (n : ℤ) (w : Fin 3 → K) : Fin 3 → K := fun x => if wt1 x = n then w x else 0

/-- `E^(a)` on `V`. -/
def dpEV : ℕ → (Fin 3 → K) →ₗ[K] (Fin 3 → K)
  | 0 => LinearMap.id
  | 1 => { toFun := eV
           map_add' := fun u v => by funext x; by_cases h : x = 0 <;> simp [eV, h]
           map_smul' := fun r v => by funext x; by_cases h : x = 0 <;> simp [eV, h] }
  | _ + 2 => 0

/-- `F^(a)` on `V`. -/
def dpFV : ℕ → (Fin 3 → K) →ₗ[K] (Fin 3 → K)
  | 0 => LinearMap.id
  | 1 => { toFun := fV
           map_add' := fun u v => by funext x; by_cases h : x = 1 <;> simp [fV, h]
           map_smul' := fun r v => by funext x; by_cases h : x = 1 <;> simp [fV, h] }
  | _ + 2 => 0

theorem qfac_smul_dpEV (q qi : K) (w : Fin 3 → K) : ∀ a, qfac q qi a • dpEV a w = eV^[a] w
  | 0 => by simp [qfac, dpEV]
  | 1 => by simp [qfac, qint, dpEV]
  | a + 2 => by
    rw [Function.iterate_add_apply, show eV^[2] w = 0 from funext fun x => by simp [eV],
      Function.iterate_fixed (funext fun x => by simp [eV])]
    exact smul_zero _

theorem qfac_smul_dpFV (q qi : K) (w : Fin 3 → K) : ∀ a, qfac q qi a • dpFV a w = fV^[a] w
  | 0 => by simp [qfac, dpFV]
  | 1 => by simp [qfac, qint, dpFV]
  | a + 2 => by
    rw [Function.iterate_add_apply, show fV^[2] w = 0 from funext fun x => by simp [fV],
      Function.iterate_fixed (funext fun x => by simp [fV])]
    exact smul_zero _

theorem comp_dpEV (f : K →+* L) (w : Fin 3 → K) : ∀ a, dpEV a (f ∘ w) = f ∘ dpEV a w
  | 0 => rfl
  | 1 => funext fun x => by by_cases h : x = 0 <;> simp [dpEV, eV, h]
  | _ + 2 => funext fun x => by simp [dpEV]

theorem comp_dpFV (f : K →+* L) (w : Fin 3 → K) : ∀ a, dpFV a (f ∘ w) = f ∘ dpFV a w
  | 0 => rfl
  | 1 => funext fun x => by by_cases h : x = 1 <;> simp [dpFV, fV, h]
  | _ + 2 => funext fun x => by simp [dpFV]

theorem ext_comp (f : K →+* L) {M : Type*} [AddCommMonoid M] [Module L M]
    {g h : (Fin 3 → L) →ₗ[L] M} (H : ∀ w : Fin 3 → K, g (f ∘ w) = h (f ∘ w)) : g = h := by
  refine LinearMap.pi_ext' fun x => LinearMap.ext_ring ?_
  have := H (Pi.single x 1)
  rwa [show f ∘ Pi.single x (1 : K) = Pi.single x (1 : L) from funext fun a => by
    by_cases hx : a = x <;> simp [Pi.single_apply, hx]] at this

theorem isDivided_eV_iff (q : Kˣ) (a : ℕ) (DK : (Fin 3 → K) →ₗ[K] (Fin 3 → K)) :
    IsDivided (fun w => spec q ∘ w) eV a DK ↔ DK = dpEV a := by
  constructor
  · rintro ⟨D, h, hK⟩
    refine ext_comp (spec q) fun w => ?_
    rw [hK, divided_unique h fun w => qfac_smul_dpEV _ _ w a, comp_dpEV]
  · rintro rfl
    exact ⟨_, fun w => qfac_smul_dpEV _ _ w a, fun w => comp_dpEV _ _ _⟩

theorem isDivided_fV_iff (q : Kˣ) (a : ℕ) (DK : (Fin 3 → K) →ₗ[K] (Fin 3 → K)) :
    IsDivided (fun w => spec q ∘ w) fV a DK ↔ DK = dpFV a := by
  constructor
  · rintro ⟨D, h, hK⟩
    refine ext_comp (spec q) fun w => ?_
    rw [hK, divided_unique h fun w => qfac_smul_dpFV _ _ w a, comp_dpFV]
  · rintro rfl
    exact ⟨_, fun w => qfac_smul_dpFV _ _ w a, fun w => comp_dpFV _ _ _⟩

/-- **One strand.** Lusztig's formula on `V` is `e₀ ↦ -q e₁`, `e₁ ↦ e₀`, `e₂ ↦ e₂`. -/
theorem swap_eq_sum (q : Kˣ) {E F : ℕ → (Fin 3 → K) →ₗ[K] (Fin 3 → K)}
    (hE : ∀ a, IsDivided (fun w => spec q ∘ w) eV a (E a))
    (hF : ∀ a, IsDivided (fun w => spec q ∘ w) fV a (F a))
    {N : ℕ} (hN : 2 ≤ N) (n : ℤ) (w : Fin 3 → K) :
    swapV (q : K) (wprojV n w) =
      ∑ a ∈ Finset.range N, ∑ b ∈ Finset.range N, ∑ c ∈ Finset.range N, term q E F n (wprojV n w) a b c := by
  obtain rfl : E = dpEV := funext fun a => (isDivided_eV_iff q a _).1 (hE a)
  obtain rfl : F = dpFV := funext fun a => (isDivided_fV_iff q a _).1 (hF a)
  rw [sum_term q (fun _ => rfl) (fun _ => rfl) n _ hN]
  by_cases h : n = -1 ∨ n = 0 ∨ n = 1
  · rcases h with rfl | rfl | rfl <;> funext x <;> fin_cases x <;>
      simp [term, Finset.sum_range_succ, dpEV, dpFV, eV, fV, swapV, wprojV, wt1]
  · have : wprojV n w = 0 := funext fun x => if_neg (by
      have : ∀ x, wt1 x = -1 ∨ wt1 x = 0 ∨ wt1 x = 1 := by decide
      have := this x; omega)
    rw [this]; funext x; simp [term, swapV]

end One

/-- **The colour swap is Lusztig's quantum Weyl element.** For every unit `q` of a commutative ring:
the divided powers of the integral form specialise to unique operators on `V^{⊗3}`, and with them,
on the part of weight `n`, `Tw q` is Lusztig's sum over all `a, b, c < N` with `a - b + c = -n`, for
every `N ≥ 4`. The seven parts of weight `-3, …, 3` add up to the whole vector (`wproj_sum`). -/
theorem Tw_is_lusztig {K : Type*} [CommRing K] (q : Kˣ) :
    (∀ a, ∃! D : T3 K →ₗ[K] T3 K, IsDivided (push (spec q)) (DE (T 1) (T (-1))) a D) ∧
    (∀ a, ∃! D : T3 K →ₗ[K] T3 K, IsDivided (push (spec q)) (DF (T 1) (T (-1))) a D) ∧
    ∀ E F : ℕ → T3 K →ₗ[K] T3 K,
      (∀ a, IsDivided (push (spec q)) (DE (T 1) (T (-1))) a (E a)) →
      (∀ a, IsDivided (push (spec q)) (DF (T 1) (T (-1))) a (F a)) →
      ∀ N, 4 ≤ N → ∀ (n : ℤ) (w : T3 K), Tw (q : K) (wproj n w) =
        ∑ a ∈ Finset.range N, ∑ b ∈ Finset.range N, ∑ c ∈ Finset.range N,
          term q E F n (wproj n w) a b c :=
  ⟨fun a => ⟨_, (isDivided_E_iff q a _).2 rfl, fun _ h => (isDivided_E_iff q a _).1 h⟩,
   fun a => ⟨_, (isDivided_F_iff q a _).2 rfl, fun _ h => (isDivided_F_iff q a _).1 h⟩,
   fun _ _ hE hF _ hN n w => Tw_eq_sum q hE hF hN n w⟩

end QOU.Braiding.QuantumWeylColourSwapLusztig
