import QOU.BringsSurface.BringSymmetryCharacterTable
import HeckeTemperleyLieb.SymmetricCoxeter
import MathlibExt.GroupAlgebraCharacterInversion
import MathlibExt.AdjointUnits
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Data.Fintype.Perm

/-!
# The fourteen irreducible representations of `S₅ × C₂` by integer tables

Four representations of `S₅` of degrees `1, 4, 5, 6` are given by integer tables for the four Coxeter
generators: the trivial one, the vectors with coordinate sum `0` on five points, the vectors with coordinate
sum `0` on six points (through the exotic action of `S₅` on six points), and the exterior square of the second. Twisting by the sign of `S₅` and by the sign of `C₂` gives fourteen representations `rep i`
over every commutative ring.

* `isConj_classRep`: every element is conjugate to exactly one of fourteen elements `classRep j`.
* `trace_rep`: the trace of `rep i` at `classRep j` is the entry `chi i j` of the character table.
* `blocks_bijective`: if `240` is a unit of `k`, then `k[S₅ × C₂]` is the product of the fourteen matrix
  algebras `End(k^{d_i})`.
-/

namespace QOU.BringsSurface.SymmetryGroup

open Equiv MathlibExt.CharacterInversion

/-! ### Integer tables as linear maps -/

section Tables

variable {k : Type*} [CommRing k] {n : ℕ}

/-- The linear map of an integer table. -/
def op (k : Type*) [CommRing k] {n : ℕ} (A : Fin n → Fin n → ℤ) : Blk k n :=
  LinearMap.pi fun i => ∑ j, (A i j : k) • LinearMap.proj j

theorem op_apply (A : Fin n → Fin n → ℤ) (v : Fin n → k) (i : Fin n) : op k A v i = ∑ j, (A i j : k) * v j := by
  simp [op]

/-- The product of tables. -/
def tmul (A B : Fin n → Fin n → ℤ) : Fin n → Fin n → ℤ := fun i j => ∑ l, A i l * B l j

/-- The unit table. -/
def tone (n : ℕ) : Fin n → Fin n → ℤ := fun i j => if i = j then 1 else 0

theorem op_tmul (A B : Fin n → Fin n → ℤ) : op k (tmul A B) = op k A * op k B := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [Module.End.mul_apply, op_apply, op_apply]
  simp only [op_apply, tmul, Int.cast_sum, Int.cast_mul, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_assoc _ _ _

theorem op_tone : op k (tone n) = 1 := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [op_apply]
  simp [tone]

theorem trace_op (A : Fin n → Fin n → ℤ) :
    LinearMap.trace k (Fin n → k) (op k A) = ((∑ i, A i i : ℤ) : k) := by
  rw [MathlibExt.Adjoint.trace_eq_sum (Pi.basisFun k (Fin n)), Int.cast_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  change (Pi.basisFun k (Fin n)).repr (op k A (Pi.basisFun k (Fin n) i)) i = _
  rw [Pi.basisFun_repr, Pi.basisFun_apply, op_apply]
  simp [Pi.single_apply]

end Tables

/-! ### The four base representations of `S₅` -/

/-- The degree of a base representation. -/
def bdim : Fin 4 → ℕ
  | 0 => 1 | 1 => 4 | 2 => 5 | 3 => 6

/-- The tables of the Coxeter generators. -/
def tab : ∀ b : Fin 4, Fin 4 → Fin (bdim b) → Fin (bdim b) → ℤ
  | 0 => fun i => (![![![1]],
      ![![1]],
      ![![1]],
      ![![1]]] : Fin 4 → Fin 1 → Fin 1 → ℤ) i
  | 1 => fun i => (![![![0, 1, 0, 0], ![1, 0, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]],
      ![![1, 0, 0, 0], ![0, 0, 1, 0], ![0, 1, 0, 0], ![0, 0, 0, 1]],
      ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 0, 1], ![0, 0, 1, 0]],
      ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![-1, -1, -1, -1]]] : Fin 4 → Fin 4 → Fin 4 → ℤ) i
  | 2 => fun i => (![![![0, 1, 0, 0, 0], ![1, 0, 0, 0, 0], ![0, 0, 0, 1, 0], ![0, 0, 1, 0, 0], ![-1, -1, -1, -1, -1]],
      ![![0, 0, 1, 0, 0], ![0, 0, 0, 0, 1], ![1, 0, 0, 0, 0], ![-1, -1, -1, -1, -1], ![0, 1, 0, 0, 0]],
      ![![0, 1, 0, 0, 0], ![1, 0, 0, 0, 0], ![-1, -1, -1, -1, -1], ![0, 0, 0, 0, 1], ![0, 0, 0, 1, 0]],
      ![![0, 0, 1, 0, 0], ![0, 0, 0, 1, 0], ![1, 0, 0, 0, 0], ![0, 1, 0, 0, 0], ![-1, -1, -1, -1, -1]]] :
      Fin 4 → Fin 5 → Fin 5 → ℤ) i
  | 3 => fun i => (![
      ![![-1, 0, 0, 0, 0, 0], ![0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 1, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0], ![0, 0, 0, 0, 0, 1]],
      ![![0, 1, 0, 0, 0, 0], ![1, 0, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0], ![0, 0, 0, -1, 0, 0], ![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 1, 0]],
      ![![1, 0, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0], ![0, 1, 0, 0, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 0, -1]],
      ![![1, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0], ![-1, -1, -1, 0, 0, 0], ![0, 0, 0, 1, 0, 0], ![1, 0, 0, -1, -1, 0], ![0, 1, 0, 1, 0, -1]]]
      : Fin 4 → Fin 6 → Fin 6 → ℤ) i

theorem tab_sq (b : Fin 4) (i : Fin 4) : tmul (tab b i) (tab b i) = tone _ := by
  revert b i; decide +kernel

theorem tab_braid (b : Fin 4) (i j : Fin 4) (h : i.val + 1 = j.val ∨ j.val + 1 = i.val) :
    tmul (tmul (tab b i) (tab b j)) (tab b i) = tmul (tmul (tab b j) (tab b i)) (tab b j) := by
  revert b i j; decide +kernel

theorem tab_comm (b : Fin 4) (i j : Fin 4) (h : ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val)) :
    tmul (tab b i) (tab b j) = tmul (tab b j) (tab b i) := by
  revert b i j; decide +kernel

/-- `s² = 1`, the braid relation and commutation give the Coxeter relations. -/
theorem coxeter_of {M : Type*} [Monoid M] (x : Fin 4 → M) (h1 : ∀ i, x i * x i = 1)
    (h2 : ∀ i j : Fin 4, (i.val + 1 = j.val ∨ j.val + 1 = i.val) → x i * x j * x i = x j * x i * x j)
    (h3 : ∀ i j : Fin 4, ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val) → x i * x j = x j * x i) (i j : Fin 4) :
    (x i * x j) ^ (CoxeterMatrix.A 4 i j) = 1 := by
  have sq2 : ∀ k l, x k * x l = x l * x k → (x k * x l) ^ 2 = 1 := fun k l h => by
    rw [sq]; nth_rewrite 2 [h]
    rw [mul_assoc, ← mul_assoc (x l), h1, one_mul, h1]
  have cube : ∀ k l, x k * x l * x k = x l * x k * x l → (x k * x l) ^ 3 = 1 := fun k l h => by
    have e : (x k * x l) ^ 3 = (x k * x l * x k) * (x l * x k * x l) := by
      simp only [pow_succ, pow_zero, one_mul, mul_assoc]
    rw [e, ← h]
    have e2 : x k * x l * x k * (x k * x l * x k) = x k * (x l * (x k * x k) * x l) * x k := by
      simp only [mul_assoc]
    rw [e2, h1, mul_one, h1, mul_one, h1]
  by_cases hij : i = j
  · subst hij; simp [h1]
  by_cases ha : i.val + 1 = j.val ∨ j.val + 1 = i.val
  · have hm : CoxeterMatrix.A 4 i j = 3 := by
      fin_cases i <;> fin_cases j <;> simp_all [CoxeterMatrix.A]
    rw [hm]; exact cube _ _ (h2 i j ha)
  · have hm : CoxeterMatrix.A 4 i j = 2 := by
      fin_cases i <;> fin_cases j <;> simp_all [CoxeterMatrix.A]
    rw [hm]; exact sq2 _ _ (h3 i j ha)

section Reps

variable (k : Type*) [CommRing k]

theorem op_coxeter (b i j : Fin 4) :
    (op k (tab b i) * op k (tab b j)) ^ (CoxeterMatrix.A 4 i j) = 1 :=
  coxeter_of (fun i => op k (tab b i)) (fun i => by rw [← op_tmul, tab_sq, op_tone])
    (fun i j h => by simp only [← op_tmul]; rw [tab_braid b i j h])
    (fun i j h => by simp only [← op_tmul]; rw [tab_comm b i j h]) i j

/-- The base representation of `S₅`. -/
noncomputable def base (b : Fin 4) : Perm (Fin 5) →* Blk k (bdim b) :=
  (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).lift ⟨fun i => op k (tab b i), op_coxeter k b⟩

/-- The adjacent transposition. -/
def adj (i : Fin 4) : Perm (Fin 5) := swap i.castSucc i.succ

theorem base_adj (b i : Fin 4) : base k b (adj i) = op k (tab b i) := by
  have h := (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).lift_apply_simple (f := fun i => op k (tab b i))
    (op_coxeter k b) i
  rwa [show (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem 4).simple i = adj i from
    QOU.Hecke.SymmetricCoxeter.toPerm_simple 4 i] at h

/-- The table of a word in the Coxeter generators. -/
def wtab (b : Fin 4) : List (Fin 4) → Fin (bdim b) → Fin (bdim b) → ℤ
  | [] => tone _
  | i :: w => tmul (tab b i) (wtab b w)

/-- The permutation of a word. -/
def wperm : List (Fin 4) → Perm (Fin 5)
  | [] => 1
  | i :: w => adj i * wperm w

theorem base_wperm (b : Fin 4) (w : List (Fin 4)) : base k b (wperm w) = op k (wtab b w) := by
  induction w with
  | nil => rw [wperm, map_one, wtab, op_tone]
  | cons i w ih => rw [wperm, map_mul, ih, base_adj, wtab, op_tmul]

/-! ### The fourteen representations -/

/-- Which base representation. -/
def rbase : Fin 14 → Fin 4 := ![0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3]

/-- Whether it is twisted by the sign of `S₅`. -/
def rsign : Fin 14 → ℕ := ![0, 1, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 0, 0]

/-- Whether it is twisted by the sign of `C₂`. -/
def rtwo : Fin 14 → ℕ := ![0, 1, 0, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 1]

/-- The degrees `1, 1, 1, 1, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6`. -/
def deg (i : Fin 14) : ℕ := bdim (rbase i)

/-- The sign of `C₂`. -/
def csign : Multiplicative (ZMod 2) →* ℤ where
  toFun x := if x = 1 then 1 else -1
  map_one' := by decide
  map_mul' := by decide

/-- The linear character of the twist. -/
def twist (i : Fin 14) : G →* ℤ where
  toFun g := (Perm.sign g.1 : ℤ) ^ rsign i * csign g.2 ^ rtwo i
  map_one' := by simp
  map_mul' g h := by simp [mul_pow]; ring

/-- **The fourteen representations.** -/
noncomputable def rep (i : Fin 14) : G →* Blk k (deg i) where
  toFun g := (twist i g : k) • base k (rbase i) g.1
  map_one' := by simp; rfl
  map_mul' g h := by
    rw [map_mul, Prod.fst_mul, map_mul, Int.cast_mul]
    have key : ∀ (a b : k) (X Y : Blk k (bdim (rbase i))), (a * b) • (X * Y) = a • X * b • Y :=
      fun a b X Y => by rw [Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul]
    exact key _ _ _ _

end Reps

/-! ### The fourteen classes -/

/-- Words for the seven classes of `S₅`. -/
def cword : Fin 7 → List (Fin 4) := ![[], [0], [0, 2], [0, 1], [0, 1, 3], [0, 1, 2], [0, 1, 2, 3]]

/-- The class of `S₅`, in the order of the columns of the table. -/
def cperm : Fin 14 → Fin 7 := ![0, 1, 2, 4, 1, 3, 6, 5, 4, 5, 3, 6, 2, 0]

/-- The part in `C₂`. -/
def ctwo : Fin 14 → Multiplicative (ZMod 2) :=
  ![1, 1, Multiplicative.ofAdd 1, Multiplicative.ofAdd 1, Multiplicative.ofAdd 1, 1, 1, 1, 1,
    Multiplicative.ofAdd 1, Multiplicative.ofAdd 1, Multiplicative.ofAdd 1, 1, Multiplicative.ofAdd 1]

/-- **Representatives of the classes**, in the order of the columns of the table. -/
def classRep (j : Fin 14) : G := (wperm (cword (cperm j)), ctwo j)

/-- The numbers of fixed points of `p` and of `p²`. -/
def fixes (p : Perm (Fin 5)) : ℕ × ℕ :=
  ((Finset.univ.filter fun x => p x = x).card, (Finset.univ.filter fun x => p (p x) = x).card)

theorem fixes_conj {p q : Perm (Fin 5)} (h : IsConj p q) : fixes p = fixes q := by
  obtain ⟨c, rfl⟩ := isConj_iff.1 h
  have key : ∀ (P Q : Fin 5 → Prop) [DecidablePred P] [DecidablePred Q], (∀ x, P x ↔ Q (c x)) →
      (Finset.univ.filter P).card = (Finset.univ.filter Q).card := fun P Q _ _ h =>
    Finset.card_bij (fun x _ => c x) (fun x hx => by simpa [h] using hx) (fun x _ y _ h => c.injective h)
      fun y hy => ⟨c⁻¹ y, by simpa [h] using hy, by simp⟩
  exact Prod.ext (key _ _ fun x => by simp) (key _ _ fun x => by simp)

theorem fixes_inj : Function.Injective fun a : Fin 7 => fixes (wperm (cword a)) := by decide +kernel

/-- The multiset with `a` ones, `b` twos, and so on. -/
def ofCounts (a b c d e : ℕ) : Multiset ℕ :=
  Multiset.replicate a 1 + Multiset.replicate b 2 + Multiset.replicate c 3 + Multiset.replicate d 4 + Multiset.replicate e 5

/-- The seven partitions of `5`. -/
def parts5 : List (Multiset ℕ) := [{5}, {4, 1}, {3, 2}, {3, 1, 1}, {2, 2, 1}, {2, 1, 1, 1}, {1, 1, 1, 1, 1}]

theorem ofCounts_mem : ∀ (b : Fin 3) (c d e : Fin 2), 2 * b.val + 3 * c.val + 4 * d.val + 5 * e.val ≤ 5 →
    ofCounts (5 - (2 * b.val + 3 * c.val + 4 * d.val + 5 * e.val)) b c d e ∈ parts5 := by decide +kernel

/-- A partition of `5` is one of seven multisets. -/
theorem partition_five (π : Multiset ℕ) (h0 : ∀ x ∈ π, 0 < x) (h : π.sum = 5) : π ∈ parts5 := by
  have hm : ∀ x ∈ π, 1 ≤ x ∧ x ≤ 5 := fun x hx =>
    ⟨h0 x hx, h ▸ Multiset.single_le_sum (fun _ _ => Nat.zero_le _) x hx⟩
  have hp : π = ofCounts (π.count 1) (π.count 2) (π.count 3) (π.count 4) (π.count 5) := by
    refine Multiset.ext.2 fun a => ?_
    simp only [ofCounts, Multiset.count_add, Multiset.count_replicate]
    by_cases ha : 1 ≤ a ∧ a ≤ 5
    · obtain ⟨h1, h2⟩ := ha
      interval_cases a <;> simp
    · rw [Multiset.count_eq_zero.2 fun hx => ha (hm a hx)]
      rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
  have hs : π.count 1 + 2 * π.count 2 + 3 * π.count 3 + 4 * π.count 4 + 5 * π.count 5 = 5 := by
    have e := congrArg Multiset.sum hp
    rw [h] at e
    simp only [ofCounts, Multiset.sum_add, Multiset.sum_replicate, smul_eq_mul] at e
    omega
  have k := ofCounts_mem ⟨π.count 2, by omega⟩ ⟨π.count 3, by omega⟩ ⟨π.count 4, by omega⟩ ⟨π.count 5, by omega⟩
    (by simp only; omega)
  simp only at k
  rw [show 5 - (2 * π.count 2 + 3 * π.count 3 + 4 * π.count 4 + 5 * π.count 5) = π.count 1 by omega, ← hp] at k
  exact k

theorem exists_conj (p : Perm (Fin 5)) : ∃ a : Fin 7, IsConj p (wperm (cword a)) := by
  have hL : ∀ p : Perm (Fin 5), p.partition.parts ∈ parts5.toFinset := fun p =>
    List.mem_toFinset.2 (partition_five _ (fun _ hx => p.partition.parts_pos hx) p.partition.parts_sum)
  let f : Fin 7 → parts5.toFinset := fun a => ⟨(wperm (cword a)).partition.parts, hL _⟩
  have hf : Function.Injective f := fun a b h =>
    fixes_inj (fixes_conj (Perm.partition_eq_of_isConj.2 (Nat.Partition.ext (congrArg Subtype.val h))))
  have hc : Fintype.card (Fin 7) = Fintype.card parts5.toFinset := by
    rw [Fintype.card_coe]; decide +kernel
  have hs : Function.Surjective f := ((Fintype.bijective_iff_injective_and_card f).2 ⟨hf, hc⟩).2
  obtain ⟨a, ha⟩ := hs ⟨p.partition.parts, hL p⟩
  exact ⟨a, Perm.partition_eq_of_isConj.2 (Nat.Partition.ext (congrArg Subtype.val ha)).symm⟩

theorem isConj_prod {x y : G} : IsConj x y ↔ IsConj x.1 y.1 ∧ x.2 = y.2 := by
  constructor
  · intro h
    obtain ⟨c, rfl⟩ := isConj_iff.1 h
    exact ⟨isConj_iff.2 ⟨c.1, rfl⟩, by simp [mul_comm]⟩
  · rintro ⟨h1, h2⟩
    obtain ⟨c, hc⟩ := isConj_iff.1 h1
    exact isConj_iff.2 ⟨(c, 1), Prod.ext hc (by simp [h2])⟩

theorem classRep_inj : Function.Injective fun j : Fin 14 => (cperm j, ctwo j) := by decide +kernel

theorem classRep_surj : ∀ x : Fin 7 × Multiplicative (ZMod 2), ∃ j : Fin 14, (cperm j, ctwo j) = x := by
  decide +kernel

/-- **Every element is conjugate to exactly one of the fourteen.** -/
theorem isConj_classRep (g : G) : ∃! j, IsConj g (classRep j) := by
  obtain ⟨a, ha⟩ := exists_conj g.1
  obtain ⟨j, hj⟩ := classRep_surj (a, g.2)
  have hj1 : cperm j = a := congrArg Prod.fst hj
  have hj2 : ctwo j = g.2 := congrArg Prod.snd hj
  refine ⟨j, isConj_prod.2 ⟨by rw [classRep, hj1]; exact ha, hj2.symm⟩, fun l hl => ?_⟩
  obtain ⟨h1, h2⟩ := isConj_prod.1 hl
  refine classRep_inj (Prod.ext ?_ (h2.symm.trans hj2.symm))
  exact fixes_inj (fixes_conj ((h1.symm.trans ha).trans (by change IsConj _ (wperm (cword (cperm j))); rw [hj1])))

theorem isConj_iff_inv (g : G) (j : Fin 14) :
    IsConj g (classRep j) ↔ fixes g.1 = fixes (classRep j).1 ∧ g.2 = (classRep j).2 := by
  constructor
  · exact fun h => ⟨fixes_conj (isConj_prod.1 h).1, (isConj_prod.1 h).2⟩
  · rintro ⟨h1, h2⟩
    obtain ⟨a, ha⟩ := exists_conj g.1
    have e : a = cperm j := fixes_inj ((fixes_conj ha).symm.trans h1)
    exact isConj_prod.2 ⟨by rw [e] at ha; exact ha, h2⟩

theorem count_perm : ∀ a : Fin 7, (Finset.univ.filter fun p : Perm (Fin 5) => fixes p = fixes (wperm (cword a))).card
    = (![1, 10, 15, 20, 20, 30, 24] : Fin 7 → ℕ) a := by decide +kernel

/-- **The sizes of the classes.** -/
theorem card_class (j : Fin 14) : (Nat.card {g : G // IsConj g (classRep j)} : ℤ) = classSize j := by
  have e : {g : G // IsConj g (classRep j)} ≃ {p : Perm (Fin 5) // fixes p = fixes (wperm (cword (cperm j)))} :=
    { toFun := fun g => ⟨g.1.1, ((isConj_iff_inv _ _).1 g.2).1⟩
      invFun := fun p => ⟨(p.1, ctwo j), (isConj_iff_inv _ _).2 ⟨p.2, rfl⟩⟩
      left_inv := fun g => Subtype.ext (Prod.ext rfl ((isConj_iff_inv _ _).1 g.2).2.symm)
      right_inv := fun _ => rfl }
  rw [Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_subtype, count_perm]
  clear e; revert j; decide

/-! ### The characters -/

section Characters

variable (k : Type*) [CommRing k]

theorem trace_table : ∀ i j : Fin 14, twist i (classRep j) * ∑ a, wtab (rbase i) (cword (cperm j)) a a = chi i j := by
  decide +kernel

/-- **The character table.** -/
theorem trace_rep (i j : Fin 14) :
    LinearMap.trace k (Fin (deg i) → k) (rep k i (classRep j)) = (chi i j : k) := by
  change LinearMap.trace k (Fin (bdim (rbase i)) → k) ((twist i (classRep j) : k) • base k (rbase i) (wperm _)) = _
  rw [map_smul, base_wperm, trace_op, smul_eq_mul, ← Int.cast_mul, trace_table]

theorem trace_conj (i : Fin 14) {g h : G} (c : IsConj g h) :
    LinearMap.trace k (Fin (deg i) → k) (rep k i g) = LinearMap.trace k (Fin (deg i) → k) (rep k i h) := by
  obtain ⟨c, rfl⟩ := isConj_iff.1 c
  rw [map_mul, LinearMap.trace_mul_comm, ← map_mul, inv_mul_cancel_left]

theorem deg_chi : ∀ j : Fin 14, ∑ i, (deg i : ℤ) * chi i j = if j = 0 then 240 else 0 := by decide +kernel

theorem classRep_zero : classRep 0 = 1 := by decide +kernel

theorem sum_trace (g : G) :
    ∑ i, (deg i : k) * LinearMap.trace k (Fin (deg i) → k) (rep k i g) = if g = 1 then (Fintype.card G : k) else 0 := by
  obtain ⟨j, hj, hu⟩ := isConj_classRep g
  have h1 : ∀ i, (deg i : k) * LinearMap.trace k (Fin (deg i) → k) (rep k i g) = (((deg i : ℤ) * chi i j : ℤ) : k) := by
    intro i; rw [trace_conj k i hj, trace_rep]; push_cast; rfl
  rw [Finset.sum_congr rfl fun i _ => h1 i, ← Int.cast_sum, deg_chi, card_G]
  by_cases hg : g = 1
  · subst hg
    have : (0 : Fin 14) = j := hu 0 (by change IsConj 1 (classRep 0); rw [classRep_zero])
    rw [if_pos this.symm, if_pos rfl]; norm_num
  · rw [if_neg hg, if_neg, Int.cast_zero]
    rintro rfl
    change IsConj g (classRep 0) at hj
    rw [classRep_zero] at hj
    exact hg (isConj_one_left.1 hj)

theorem sum_deg_sq : ∑ i, deg i ^ 2 = Fintype.card G := by rw [card_G]; decide

/-- **`k[S₅ × C₂]` is the product of the fourteen matrix algebras**, if `240` is a unit of `k`. -/
theorem blocks_bijective (h : IsUnit (240 : k)) : Function.Bijective (toBlocks (rep k)) :=
  bijective_of_characters (rep k) (sum_trace k) (by rw [card_G]; exact_mod_cast h) sum_deg_sq

end Characters

end QOU.BringsSurface.SymmetryGroup
