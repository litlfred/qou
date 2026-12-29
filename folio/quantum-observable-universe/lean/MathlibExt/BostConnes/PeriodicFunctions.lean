import Mathlib.Algebra.Ring.Periodic
import Mathlib.Algebra.Algebra.Pi
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Prime.Int
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Periodic functions on the integers, over a commutative ring

`PerR R` is the algebra of periodic functions `ℤ → R`, for a commutative ring `R`. `shift n` moves the argument to the multiples
of `n` and extends by zero, `dil n h` is `x ↦ h (n x)`, and `ind n` is the indicator of the
multiples of `n`.

`cop S` is the indicator of the integers divisible by no prime of `S`. A functional `F` *scales* by
`χ : ℕ → R` when `F (shift n h) = χ n * F h` (`ScalesBy`). If `h (p y) = ω_p h(y)` for the primes of
`S`, such a functional satisfies `F (h · cop S) = ∏_{p ∈ S} (1 − ω_p χ_p) F h`
(`ScalesBy.apply_mul_cop`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

/-- The periodic functions `ℤ → R`. -/
def PerR (R : Type*) [CommRing R] : Subalgebra R (ℤ → R) where
  carrier := {h | ∃ N : ℕ, 0 < N ∧ Function.Periodic h (N : ℤ)}
  mul_mem' := by
    rintro f g ⟨N, hN, hf⟩ ⟨M, hM, hg⟩
    refine ⟨N * M, Nat.mul_pos hN hM, fun x => ?_⟩
    have h1 : f (x + (M : ℤ) * N) = f x := hf.int_mul M x
    have h2 : g (x + (N : ℤ) * M) = g x := hg.int_mul N x
    simp only [Pi.mul_apply, Nat.cast_mul]
    rw [mul_comm (N : ℤ), h1, mul_comm (M : ℤ), h2]
  add_mem' := by
    rintro f g ⟨N, hN, hf⟩ ⟨M, hM, hg⟩
    refine ⟨N * M, Nat.mul_pos hN hM, fun x => ?_⟩
    have h1 : f (x + (M : ℤ) * N) = f x := hf.int_mul M x
    have h2 : g (x + (N : ℤ) * M) = g x := hg.int_mul N x
    simp only [Pi.add_apply, Nat.cast_mul]
    rw [mul_comm (N : ℤ), h1, mul_comm (M : ℤ), h2]
  algebraMap_mem' c := ⟨1, one_pos, fun _ => rfl⟩

namespace PerR

variable {R : Type*} [CommRing R]

instance : CoeFun (PerR R) fun _ => ℤ → R := ⟨Subtype.val⟩

@[ext] theorem ext' {h k : PerR R} (H : ∀ x, h x = k x) : h = k := Subtype.ext (funext H)

@[simp] theorem add_apply (h k : PerR R) (x : ℤ) : (h + k) x = h x + k x := rfl
@[simp] theorem sub_apply (h k : PerR R) (x : ℤ) : (h - k) x = h x - k x := rfl
@[simp] theorem neg_apply (h : PerR R) (x : ℤ) : (-h) x = -h x := rfl
@[simp] theorem mul_apply (h k : PerR R) (x : ℤ) : (h * k) x = h x * k x := rfl
@[simp] theorem smul_apply (c : R) (h : PerR R) (x : ℤ) : (c • h) x = c * h x := rfl
@[simp] theorem one_apply (x : ℤ) : (1 : PerR R) x = 1 := rfl
@[simp] theorem zero_apply (x : ℤ) : (0 : PerR R) x = 0 := rfl

/-- Evaluation at an integer. -/
def ev (R : Type*) [CommRing R] (x : ℤ) : PerR R →ₐ[R] R := (Pi.evalAlgHom R (fun _ : ℤ => R) x).comp (PerR R).val

@[simp] theorem ev_apply (x : ℤ) (h : PerR R) : ev R x h = h x := rfl

@[simp] theorem sum_apply {ι : Type*} (s : Finset ι) (f : ι → PerR R) (x : ℤ) :
    (∑ i ∈ s, f i) x = ∑ i ∈ s, f i x := map_sum (ev R x) f s

@[simp] theorem prod_apply {ι : Type*} (s : Finset ι) (f : ι → PerR R) (x : ℤ) :
    (∏ i ∈ s, f i) x = ∏ i ∈ s, f i x := map_prod (ev R x) f s

/-- A function of a periodic function. -/
def comp (g : R → R) (h : PerR R) : PerR R :=
  ⟨fun x => g (h x), by obtain ⟨N, hN, H⟩ := h.2; exact ⟨N, hN, fun x => congrArg g (H x)⟩⟩

@[simp] theorem comp_apply (g : R → R) (h : PerR R) (x : ℤ) : comp g h x = g (h x) := rfl

/-- A function of the residue modulo `N`. -/
def ofResidue (N : ℕ) (hN : 0 < N) (g : ZMod N → R) : PerR R :=
  ⟨fun x => g x, N, hN, fun x => by simp⟩

@[simp] theorem ofResidue_apply (N : ℕ) (hN : 0 < N) (g : ZMod N → R) (x : ℤ) :
    ofResidue N hN g x = g x := rfl

/-- Every periodic function is a function of a residue. -/
theorem exists_eq_ofResidue (h : PerR R) : ∃ (N : ℕ) (hN : 0 < N) (g : ZMod N → R),
    h = ofResidue N hN g := by
  obtain ⟨N, hN, H⟩ := h.2
  haveI : NeZero N := ⟨hN.ne'⟩
  refine ⟨N, hN, fun z => h (z.val : ℤ), ext' fun x => ?_⟩
  rw [ofResidue_apply, ZMod.val_intCast, Int.emod_def, mul_comm]
  exact (H.sub_int_mul_eq (x / N)).symm

/-- `shift n h` is `h (x / n)` on the multiples of `n` and `0` elsewhere: `μ_n h μ_n*`. -/
noncomputable def shift (R : Type*) [CommRing R] (n : ℕ) (hn : 0 < n) : PerR R →ₗ[R] PerR R where
  toFun h := ⟨fun x => if (n : ℤ) ∣ x then h (x / n) else 0, by
    obtain ⟨N, hN, H⟩ := h.2
    refine ⟨n * N, Nat.mul_pos hn hN, fun x => ?_⟩
    have hn' : (n : ℤ) ≠ 0 := by exact_mod_cast hn.ne'
    have : (n : ℤ) ∣ x + (n * N : ℕ) ↔ (n : ℤ) ∣ x := by
      rw [Nat.cast_mul]; exact (dvd_add_left (dvd_mul_right _ _))
    simp only [this]
    split_ifs with hx
    · obtain ⟨y, rfl⟩ := hx
      rw [Nat.cast_mul, ← mul_add, Int.mul_ediv_cancel_left _ hn', Int.mul_ediv_cancel_left _ hn', H]
    · rfl⟩
  map_add' h k := ext' fun x => by
    show (if (n : ℤ) ∣ x then (h + k) (x / n) else 0) =
      (if (n : ℤ) ∣ x then h (x / n) else 0) + (if (n : ℤ) ∣ x then k (x / n) else 0)
    split_ifs <;> simp
  map_smul' c h := ext' fun x => by
    show (if (n : ℤ) ∣ x then (c • h) (x / n) else 0) =
      c * (if (n : ℤ) ∣ x then h (x / n) else 0)
    split_ifs <;> simp

theorem shift_apply {n : ℕ} (hn : 0 < n) (h : PerR R) (x : ℤ) :
    shift R n hn h x = if (n : ℤ) ∣ x then h (x / n) else 0 := rfl

theorem shift_mul_apply {n : ℕ} (hn : 0 < n) (h : PerR R) (y : ℤ) : shift R n hn h (n * y) = h y := by
  rw [shift_apply, if_pos (dvd_mul_right _ _),
    Int.mul_ediv_cancel_left _ (by exact_mod_cast hn.ne')]

theorem shift_of_not_dvd {n : ℕ} (hn : 0 < n) (h : PerR R) {x : ℤ} (hx : ¬ (n : ℤ) ∣ x) :
    shift R n hn h x = 0 := if_neg hx

/-- `h (n x)`: this is `μ_n* h μ_n`. -/
def dil (R : Type*) [CommRing R] (n : ℕ) : PerR R →ₐ[R] PerR R where
  toFun h := ⟨fun x => h (n * x), by
    obtain ⟨N, hN, H⟩ := h.2
    refine ⟨N, hN, fun x => ?_⟩
    have := H.int_mul n (n * x)
    push_cast [mul_add] at this ⊢
    exact this⟩
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

@[simp] theorem dil_apply (n : ℕ) (h : PerR R) (x : ℤ) : dil R n h x = h (n * x) := rfl

/-- The indicator of the multiples of `n`. -/
noncomputable def ind (R : Type*) [CommRing R] (n : ℕ) (hn : 0 < n) : PerR R := shift R n hn 1

theorem ind_apply {n : ℕ} (hn : 0 < n) (x : ℤ) : ind R n hn x = if (n : ℤ) ∣ x then 1 else 0 := rfl

/-- `1_{n | x} h(x) = 1_{n | x} k(x / n)`, `k(y) = h(n y)`. -/
theorem ind_mul {n : ℕ} (hn : 0 < n) (h : PerR R) : ind R n hn * h = shift R n hn (dil R n h) := by
  ext x
  rw [mul_apply, ind_apply]
  by_cases hx : (n : ℤ) ∣ x
  · obtain ⟨y, rfl⟩ := hx
    rw [shift_mul_apply, if_pos (dvd_mul_right _ _), one_mul, dil_apply]
  · rw [shift_of_not_dvd hn _ hx, if_neg hx, zero_mul]

/-- The indicator of the multiples of `p`, and `0` for `p = 0`. -/
noncomputable def mult (R : Type*) [CommRing R] (p : ℕ) : PerR R := if hp : 0 < p then ind R p hp else 0

theorem mult_apply {p : ℕ} (hp : 0 < p) (x : ℤ) : mult R p x = if (p : ℤ) ∣ x then 1 else 0 := by
  rw [mult, dif_pos hp, ind_apply]

/-- The indicator of the integers divisible by no element of `S`. -/
noncomputable def cop (R : Type*) [CommRing R] (S : Finset ℕ) : PerR R := ∏ p ∈ S, (1 - mult R p)

@[simp] theorem cop_empty : cop R ∅ = 1 := Finset.prod_empty

theorem cop_insert {S : Finset ℕ} {p : ℕ} (hp : p ∉ S) : cop R (insert p S) = (1 - mult R p) * cop R S :=
  Finset.prod_insert hp

theorem cop_apply {S : Finset ℕ} (hS : ∀ p ∈ S, p.Prime) (x : ℤ) :
    cop R S x = if ∀ p ∈ S, ¬ (p : ℤ) ∣ x then 1 else 0 := by
  rw [cop, prod_apply]
  split_ifs with h
  · refine Finset.prod_eq_one fun p hp => ?_
    rw [sub_apply, mult_apply (hS p hp).pos, if_neg (h p hp), one_apply, sub_zero]
  · push_neg at h
    obtain ⟨p, hp, hx⟩ := h
    refine Finset.prod_eq_zero hp ?_
    rw [sub_apply, mult_apply (hS p hp).pos, if_pos hx, one_apply, sub_self]

/-- Multiplying the argument by a number coprime to `S` does not change `cop S`. -/
theorem dil_cop {S : Finset ℕ} (hS : ∀ p ∈ S, p.Prime) {n : ℕ} (hn : ∀ p ∈ S, ¬ p ∣ n) :
    dil R n (cop R S) = cop R S := by
  ext x
  rw [dil_apply, cop_apply hS, cop_apply hS]
  congr 1
  refine propext (forall₂_congr fun p hp => not_congr ⟨fun h => ?_, fun h => h.mul_left _⟩)
  rw [Int.natCast_dvd, Int.natAbs_mul, Int.natAbs_natCast, (hS p hp).dvd_mul] at h
  exact Int.natCast_dvd.2 (h.resolve_left (hn p hp))

theorem smul_mul_eq (c : R) (h k : PerR R) : (c • h) * k = c • (h * k) := by
  ext x
  simp only [mul_apply, smul_apply, mul_assoc]

/-! ### Periods -/

theorem periodic_apply_eq {h : PerR R} {N : ℕ} (hh : Function.Periodic h (N : ℤ)) {u v : ℤ}
    (huv : (N : ℤ) ∣ u - v) : h u = h v := by
  obtain ⟨k, hk⟩ := huv
  have := hh.int_mul k v
  rw [show u = v + k * N by linarith]
  exact this

/-- A period of a periodic function. -/
noncomputable def per (h : PerR R) : ℕ := h.2.choose
theorem per_pos (h : PerR R) : 0 < per h := h.2.choose_spec.1
theorem per_spec (h : PerR R) : Function.Periodic h (per h : ℤ) := h.2.choose_spec.2

theorem periodic_mul_right {h : PerR R} {N : ℕ} (H : Function.Periodic h (N : ℤ)) (M : ℕ) :
    Function.Periodic h ((N * M : ℕ) : ℤ) := by
  have := H.int_mul M
  rwa [Int.cast_id, mul_comm, ← Nat.cast_mul] at this

/-- Two periodic functions have a common period. -/
theorem exists_common_period (h k : PerR R) : ∃ N : ℕ, 0 < N ∧ Function.Periodic h (N : ℤ) ∧
    Function.Periodic k (N : ℤ) :=
  ⟨per h * per k, Nat.mul_pos (per_pos h) (per_pos k), periodic_mul_right (per_spec h) _, by
    rw [mul_comm]; exact periodic_mul_right (per_spec k) _⟩

end PerR

/-! ### Functionals that scale -/

open PerR

variable {R : Type*} [CommRing R] {χ : ℕ → R} {F : PerR R →ₗ[R] R}

/-- `F (shift n h) = χ n * F h`. -/
def ScalesBy (χ : ℕ → R) (F : PerR R →ₗ[R] R) : Prop :=
  ∀ (n : ℕ) (hn : 0 < n) (h : PerR R), F (shift R n hn h) = χ n * F h

/-- The value on the part of `h` carried by the multiples of `p`. -/
theorem ScalesBy.apply_mult (hF : ScalesBy χ F) {p : ℕ} (hp : 0 < p) (h : PerR R) :
    F (mult R p * h) = χ p * F (dil R p h) := by
  rw [mult, dif_pos hp, ind_mul, hF]

/-- **The sieve identity.** -/
theorem ScalesBy.apply_mul_cop (hF : ScalesBy χ F) {h : PerR R} {ω : ℕ → R} (S : Finset ℕ)
    (hS : ∀ p ∈ S, p.Prime) (hω : ∀ p ∈ S, dil R p h = ω p • h) :
    F (h * cop R S) = (∏ p ∈ S, (1 - ω p * χ p)) * F h := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert p S hpS ih =>
    have hp := hS p (Finset.mem_insert_self _ _)
    have hS' := fun q hq => hS q (Finset.mem_insert_of_mem hq)
    have hd : dil R p (cop R S) = cop R S := dil_cop hS' fun q hq hqp => hpS <| by
      rwa [(Nat.prime_dvd_prime_iff_eq (hS' q hq) hp).1 hqp] at hq
    have e : h * cop R (insert p S) = h * cop R S - mult R p * (h * cop R S) := by
      rw [cop_insert hpS]; ring
    rw [e, map_sub, hF.apply_mult hp.pos, map_mul (dil R p), hd, hω p (Finset.mem_insert_self _ _),
      smul_mul_eq, map_smul, smul_eq_mul, Finset.prod_insert hpS,
      ih hS' fun q hq => hω q (Finset.mem_insert_of_mem hq)]
    ring

end BostConnes
