import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.GCDMonoid.Nat
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.Algebra.Group.Subgroup.ZPowers.Lemmas
import Mathlib.RingTheory.Int.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Which charges of a line are left, when strands carry charges

Strand number `i` has degree `k i` and carries the charge `y i` of a commutative group `M` of charges. The class of a product
of strands and lines is the number of strands of each kind, modulo the degree, with the charge: an element of
`(∀ i, ZMod (k i)) × M`.

* `matter k y`: the classes of what the charged strands generate. `mem_matter`: these are the classes `(n i mod k i)ᵢ` with
  charge `∑ n i • y i` up to the charges `k i • y i`.
* `zero_mem_matter`: a pure charge `m` is such a class exactly if it is a sum of the charges `k i • y i`. So these are the charges
  that occur without a strand.
* `quotientEquiv`: the classes modulo `matter` are the charges modulo the `k i • y i`.
* `sharedCentreEquiv`: the characters of the centre (a `k i`-th root of one for strand `i`, and a character of the charges) which
  are trivial on all charged strands are the characters of the charges which are trivial on every `k i • y i`.
* `dets_eq_zmultiples`, `quotientInt`, `sharedCentreRoots`: for one line, `M = ℤ`, the group of classes left over is cyclic of order
  `gcd (k i * y i)`, and the shared centre is the group of roots of one of that order.
* `mem_matter_int`: which charges go with given numbers of strands.
* `order_two`: for two strands with `k * y + l * x = 0` the order is `lcm k l * gcd x y`, so it is the least common multiple
  exactly if `x` and `y` are coprime.
-/

set_option autoImplicit false

namespace MathlibExt.SharedCentre

open AddSubgroup

section Charges

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {M : Type*} [AddCommGroup M] (k : ι → ℕ) (y : ι → M)

/-- The charges `k i • y i` of the determinants. -/
def dets : AddSubgroup M := closure (Set.range fun i => k i • y i)

/-- The classes of what the charged strands generate. -/
def matter : AddSubgroup ((∀ i, ZMod (k i)) × M) := closure (Set.range fun i => (Pi.single i 1, y i))

omit [Fintype ι] [DecidableEq ι] in
theorem det_mem (i : ι) : k i • y i ∈ dets k y := subset_closure ⟨i, rfl⟩

omit [DecidableEq ι] in
/-- Integers that vanish modulo each `k i` give a sum of the charges `k i • y i`. -/
theorem sum_mem_dets {n : ι → ℤ} (h : ∀ i, ((n i : ℤ) : ZMod (k i)) = 0) : ∑ i, n i • y i ∈ dets k y := by
  refine sum_mem fun i _ => ?_
  obtain ⟨c, hc⟩ := (CharP.intCast_eq_zero_iff (ZMod (k i)) (k i) (n i)).1 (h i)
  rw [hc, mul_comm, mul_zsmul, natCast_zsmul]
  exact zsmul_mem (det_mem k y i) c

/-- **The classes of what the charged strands generate.** -/
theorem mem_matter {z : ∀ i, ZMod (k i)} {m : M} :
    (z, m) ∈ matter k y ↔ ∃ n : ι → ℤ, (∀ i, ((n i : ℤ) : ZMod (k i)) = z i) ∧ m = ∑ i, n i • y i := by
  constructor
  · intro h
    have key : ∀ p ∈ matter k y, ∃ n : ι → ℤ, (∀ i, ((n i : ℤ) : ZMod (k i)) = p.1 i) ∧ p.2 = ∑ i, n i • y i := by
      intro p hp
      induction hp using closure_induction with
      | mem p hp =>
        obtain ⟨j, rfl⟩ := hp
        refine ⟨Pi.single j 1, fun i => ?_, ?_⟩
        · rcases eq_or_ne i j with rfl | h
          · simp
          · simp [h]
        · simp [Pi.single_apply, ite_smul]
      | zero => exact ⟨0, fun i => by simp, by simp⟩
      | add a b _ _ ha hb =>
        obtain ⟨n, h1, h2⟩ := ha
        obtain ⟨n', h1', h2'⟩ := hb
        exact ⟨n + n', fun i => by simp [h1, h1'], by simp [h2, h2', add_smul, Finset.sum_add_distrib]⟩
      | neg a _ ha =>
        obtain ⟨n, h1, h2⟩ := ha
        exact ⟨-n, fun i => by simp [h1], by simp [h2]⟩
    exact key _ h
  · rintro ⟨n, h, rfl⟩
    have e : ((z, ∑ i, n i • y i) : (∀ i, ZMod (k i)) × M) = ∑ i, n i • ((Pi.single i 1, y i) : (∀ i, ZMod (k i)) × M) := by
      refine Prod.ext (funext fun j => ?_) (by simp [Prod.snd_sum])
      refine Eq.symm ((congrFun Prod.fst_sum j).trans ((Finset.sum_apply _ _ _).trans ((Finset.sum_eq_single j ?_ ?_).trans ?_)))
      · intro i _ hi
        simp [Pi.single_eq_of_ne (Ne.symm hi)]
      · simp
      · simp [h]
    have h1 : ∀ i, ((Pi.single i 1, y i) : (∀ i, ZMod (k i)) × M) ∈ matter k y := fun i => subset_closure ⟨i, rfl⟩
    exact e ▸ sum_mem fun i _ => zsmul_mem (h1 i) (n i)

/-- **The charges that occur without a strand** are the sums of the charges `k i • y i`. -/
theorem zero_mem_matter {m : M} : ((0 : ∀ i, ZMod (k i)), m) ∈ matter k y ↔ m ∈ dets k y := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · obtain ⟨n, hn, rfl⟩ := (mem_matter k y).1 h
    exact sum_mem_dets k y hn
  · have : dets k y ≤ (matter k y).comap (AddMonoidHom.inr (∀ i, ZMod (k i)) M) := by
      refine (closure_le _).2 ?_
      rintro _ ⟨j, rfl⟩
      refine (mem_matter k y).2 ⟨Pi.single j (k j : ℤ), fun i => ?_, by simp [Pi.single_apply, ite_smul]⟩
      rcases eq_or_ne i j with rfl | h
      · simp
      · simp [h]
    exact this h

/-- Every class is a pure charge, up to what the charged strands generate. -/
theorem exists_charge (z : ∀ i, ZMod (k i)) (m : M) : ∃ m' : M, (z, m) - (0, m') ∈ matter k y := by
  choose n hn using fun i => ZMod.intCast_surjective (z i)
  exact ⟨m - ∑ i, n i • y i, (mem_matter k y).2 ⟨n, fun i => by simp [hn], by simp⟩⟩

/-- **The classes that are left over are the charges modulo the charges of the determinants.** -/
noncomputable def quotientEquiv : M ⧸ dets k y ≃+ ((∀ i, ZMod (k i)) × M) ⧸ matter k y :=
  AddEquiv.ofBijective (QuotientAddGroup.map (dets k y) (matter k y) (AddMonoidHom.inr _ _)
    fun _ h => (zero_mem_matter k y).2 h) (by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro a
    induction a using QuotientAddGroup.induction_on with
    | H m =>
      intro h
      exact (QuotientAddGroup.eq_zero_iff m).2 ((zero_mem_matter k y).1 ((QuotientAddGroup.eq_zero_iff _).1 h))
  · intro b
    induction b using QuotientAddGroup.induction_on with
    | H p =>
      obtain ⟨m', h⟩ := exists_charge k y p.1 p.2
      refine ⟨(m' : M ⧸ dets k y), ?_⟩
      refine (QuotientAddGroup.eq_iff_sub_mem (x := ((0, m') : (∀ i, ZMod (k i)) × M)) (y := p)).2 ?_
      have := neg_mem h
      rwa [neg_sub] at this)

end Charges

section Centre

variable {ι : Type*} {M : Type*} [AddCommGroup M] (k : ι → ℕ) (y : ι → M) (A : Type*) [CommGroup A]

/-- **The characters of the centre which are trivial on all charged strands**: strand `i` gets a `k i`-th root of one, the
charges get a character, and on each charged strand the two cancel. -/
def sharedCentre : Subgroup ((ι → A) × (Multiplicative M →* A)) where
  carrier := {p | (∀ i, p.1 i ^ k i = 1) ∧ ∀ i, p.1 i * p.2 (.ofAdd (y i)) = 1}
  mul_mem' {a b} ha hb := ⟨fun i => by simp [mul_pow, ha.1, hb.1], fun i => by
    have h1 := ha.2 i
    have h2 := hb.2 i
    simp only [Prod.fst_mul, Prod.snd_mul, Pi.mul_apply, MonoidHom.mul_apply]
    rw [mul_mul_mul_comm, h1, h2, mul_one]⟩
  one_mem' := ⟨fun i => by simp, fun i => by simp⟩
  inv_mem' {a} ha := ⟨fun i => by simp [ha.1], fun i => by
    have h1 := ha.2 i
    simp only [Prod.fst_inv, Prod.snd_inv, Pi.inv_apply, MonoidHom.inv_apply]
    rw [← mul_inv, h1, inv_one]⟩

/-- The characters of the charges which are trivial on the charges of the determinants. -/
def trivialOnDets : Subgroup (Multiplicative M →* A) where
  carrier := {u | ∀ i, u (.ofAdd (k i • y i)) = 1}
  mul_mem' ha hb i := by rw [MonoidHom.mul_apply, ha i, hb i, mul_one]
  one_mem' _ := rfl
  inv_mem' ha i := by rw [MonoidHom.inv_apply, ha i, inv_one]

/-- **The shared centre, read on the charges.** -/
def sharedCentreEquiv : sharedCentre k y A ≃* trivialOnDets k y A where
  toFun p := ⟨p.1.2, fun i => by
    have h := eq_inv_of_mul_eq_one_right (p.2.2 i)
    rw [ofAdd_nsmul, map_pow, h, inv_pow, p.2.1 i, inv_one]⟩
  invFun u := ⟨(fun i => (u.1 (.ofAdd (y i)))⁻¹, u.1), fun i => by
    have h := u.2 i
    rw [ofAdd_nsmul, map_pow] at h
    rw [inv_pow, h, inv_one], fun i => inv_mul_cancel _⟩
  left_inv p := Subtype.ext (Prod.ext (funext fun i => (eq_inv_of_mul_eq_one_left (p.2.2 i)).symm) rfl)
  right_inv _ := rfl
  map_mul' _ _ := rfl

end Centre

section OneLine

variable {ι : Type*} [Fintype ι] (k : ι → ℕ) (y : ι → ℤ)

/-- The number of classes left over for one line. -/
def order : ℕ := Finset.univ.gcd fun i => (k i • y i).natAbs

theorem order_dvd_iff {d : ℕ} : d ∣ order k y ↔ ∀ i, (d : ℤ) ∣ k i • y i := by
  rw [order, Finset.dvd_gcd_iff]
  exact ⟨fun h i => Int.natCast_dvd.2 (h i (Finset.mem_univ i)), fun h i _ => Int.natCast_dvd.1 (h i)⟩

/-- **The charges that occur without a strand are the multiples of one number.** -/
theorem dets_eq_zmultiples : dets k y = zmultiples (order k y : ℤ) := by
  refine le_antisymm ((closure_le _).2 ?_) ?_
  · rintro _ ⟨i, rfl⟩
    exact Int.mem_zmultiples_iff.2 ((order_dvd_iff k y).1 dvd_rfl i)
  · have hp := Submodule.IsPrincipal.principal (S := AddSubgroup.toIntSubmodule (dets k y))
    obtain ⟨a, ha⟩ := hp
    have h : dets k y = zmultiples a := by
      ext m
      exact (SetLike.ext_iff.1 ha m).trans (Submodule.mem_span_singleton.trans mem_zmultiples_iff.symm)
    rw [h, zmultiples_le, Int.mem_zmultiples_iff, ← Int.natAbs_dvd]
    refine Int.natCast_dvd_natCast.2 ((order_dvd_iff k y).2 fun i => Int.natAbs_dvd.2 ?_)
    exact Int.mem_zmultiples_iff.1 (h ▸ det_mem k y i)

/-- **For one line the classes left over form a cyclic group of order `gcd (k i * y i)`.** -/
noncomputable def quotientInt [DecidableEq ι] :
    ((∀ i, ZMod (k i)) × ℤ) ⧸ matter k y ≃+ ZMod (order k y) :=
  (quotientEquiv k y).symm.trans ((QuotientAddGroup.quotientAddEquivOfEq (dets_eq_zmultiples k y)).trans
    (Int.quotientZMultiplesNatEquivZMod _))

/-- **For one line the shared centre is the group of roots of one of order `gcd (k i * y i)`.** -/
theorem trivialOnDets_iff {A : Type*} [CommGroup A] (u : Multiplicative ℤ →* A) :
    u ∈ trivialOnDets k y A ↔ u (.ofAdd 1) ^ order k y = 1 := by
  have e : ∀ m : ℤ, u (.ofAdd m) = u (.ofAdd 1) ^ m := fun m => by
    rw [← map_zpow, ← ofAdd_zsmul, smul_eq_mul, mul_one]
  constructor
  · intro h
    have : dets k y ≤ (MonoidHom.toAdditiveRight u).ker := (closure_le _).2 (by rintro _ ⟨i, rfl⟩; exact h i)
    have h1 : (order k y : ℤ) ∈ dets k y := by rw [dets_eq_zmultiples]; exact mem_zmultiples _
    have h2 : u (.ofAdd (order k y : ℤ)) = 1 := this h1
    rwa [e, zpow_natCast] at h2
  · intro h i
    obtain ⟨c, hc⟩ := (order_dvd_iff k y).1 dvd_rfl i
    rw [hc, e, zpow_mul, zpow_natCast, h, one_zpow]

/-- **The shared centre for one line**, with values in any commutative group: the roots of one of order `gcd (k i * y i)`. -/
def sharedCentreRoots (A : Type*) [CommGroup A] : sharedCentre k y A ≃* (powMonoidHom (order k y) : A →* A).ker :=
  (sharedCentreEquiv k y A).trans
    { toFun := fun u => ⟨u.1 (.ofAdd 1), (trivialOnDets_iff k y u.1).1 u.2⟩
      invFun := fun a => ⟨zpowersHom A a.1, (trivialOnDets_iff k y _).2 (by
        rw [zpowersHom_apply, toAdd_ofAdd, zpow_one]; exact a.2)⟩
      left_inv := fun u => Subtype.ext (MonoidHom.ext_mint (by rw [zpowersHom_apply, toAdd_ofAdd, zpow_one]))
      right_inv := fun a => Subtype.ext (by
        change zpowersHom A a.1 (.ofAdd 1) = a.1
        rw [zpowersHom_apply, toAdd_ofAdd, zpow_one])
      map_mul' := fun _ _ => rfl }

/-- **Which charges go with `n i` strands of each kind**: those that differ from `∑ n i * y i` by a multiple of the order. -/
theorem mem_matter_int [DecidableEq ι] (n : ι → ℤ) (m : ℤ) :
    ((fun i => ((n i : ℤ) : ZMod (k i))), m) ∈ matter k y ↔ (order k y : ℤ) ∣ m - ∑ i, n i * y i := by
  have h1 : ((fun i => ((n i : ℤ) : ZMod (k i))), ∑ i, n i * y i) ∈ matter k y :=
    (mem_matter k y).2 ⟨n, fun _ => rfl, rfl⟩
  rw [← Int.mem_zmultiples_iff, ← dets_eq_zmultiples, ← zero_mem_matter]
  constructor
  · intro h
    have h2 := sub_mem h h1
    rwa [Prod.mk_sub_mk, sub_self] at h2
  · intro h
    have h2 := add_mem h h1
    rwa [Prod.mk_add_mk, zero_add, sub_add_cancel] at h2

end OneLine

section TwoStrands

/-- **Two strands whose charges balance**: `k * y + l * x = 0`. The order is the least common multiple of the degrees times the
greatest common divisor of the charges. -/
theorem order_two {k l : ℕ} (hk : 0 < k) {x y : ℤ} (h : (k : ℤ) * y + l * x = 0) :
    order ![l, k] ![x, y] = Nat.lcm k l * Int.gcd x y := by
  have e : l * x.natAbs = k * y.natAbs := by
    have := congrArg Int.natAbs (show (l : ℤ) * x = -((k : ℤ) * y) by linear_combination h)
    simpa [Int.natAbs_mul] using this
  have h0 : order ![l, k] ![x, y] = k * y.natAbs := by
    refine Nat.dvd_antisymm ?_ ?_
    · have := Int.natCast_dvd.1 ((order_dvd_iff ![l, k] ![x, y]).1 dvd_rfl 1)
      simpa [Int.natAbs_mul] using this
    · refine (order_dvd_iff _ _).2 fun i => Int.natCast_dvd.2 ?_
      fin_cases i
      · simp [Int.natAbs_mul, e]
      · simp [Int.natAbs_mul]
  refine h0.trans (Nat.eq_of_mul_eq_mul_left (Nat.gcd_pos_of_pos_left l hk) ?_)
  rw [← mul_assoc (Nat.gcd k l) (Nat.lcm k l), Nat.gcd_mul_lcm, Int.gcd, ← Nat.gcd_mul_left, ← Nat.gcd_mul_right]
  congr 1
  · rw [← e, mul_assoc]
  · ring

/-- The order is the least common multiple of the degrees exactly if the charges are coprime. -/
theorem order_two_eq_lcm {k l : ℕ} (hk : 0 < k) (hl : 0 < l) {x y : ℤ} (h : (k : ℤ) * y + l * x = 0) :
    order ![l, k] ![x, y] = Nat.lcm k l ↔ Int.gcd x y = 1 := by
  rw [order_two hk h]
  exact Nat.mul_eq_left (Nat.lcm_pos hk hl).ne'

end TwoStrands

end MathlibExt.SharedCentre
