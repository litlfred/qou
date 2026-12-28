import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Monoidal.Discrete
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# N34: the colour vacuum ring gives the volume line and its character, not the trivialisation

`R` is any commutative ring and `q : R` any element. The colour vacuum ring is quantum three-space
`xᵢ xⱼ = q xⱼ xᵢ` (`i < j`). Its relation space in `W ⊗ W` is `Rel2 q`, and the top term of its Koszul
complex is `(Rel ⊗ W) ∩ (W ⊗ Rel)`, written `Rel3 q`. Coefficients are taken in an arbitrary,
possibly non-commutative, `R`-algebra `H`. A symmetry is an array `u a i` in `H`, standing for the
coaction `eᵢ ↦ ∑ₐ eₐ ⊗ u a i`.

* `rel3_iff`: the Koszul top is the free line on the volume tensor `vol q`.
* `act3_vol`: every symmetry of the relations acts on that line by one element `qdet q u`.
* `qdet_pmul`: `qdet` is multiplicative on commuting pairs, so it is a group-like character.
* `qdet_twist`: twisting `W` by a central character `z` keeps every relation and multiplies the
  determinant by `z³`.
* `labelled_volume_iff`: in the category graded by `ℤ`, the object `W` placed in degree `m` has a
  volume form exactly when `m = 0`.
* `charge_*`: what the degree-two volume form and the anomaly sums say about the abelian charges.
-/

namespace QOU.PreTranscription.T2ColourDeterminantCharacter

open scoped BigOperators

section Koszul

variable {R H : Type*} [CommRing R] [Ring H] [Algebra R H]

/-- The quadratic relations of quantum three-space, as a condition on coefficients in `W ⊗ W`. -/
def Rel2 (q : R) (t : Fin 3 → Fin 3 → H) : Prop :=
  (∀ i, t i i = 0) ∧ ∀ i j, i < j → t j i = (-q) • t i j

/-- The Koszul top `(Rel ⊗ W) ∩ (W ⊗ Rel)` inside `W ⊗ W ⊗ W`. -/
def Rel3 (q : R) (T : Fin 3 → Fin 3 → Fin 3 → H) : Prop :=
  (∀ c, Rel2 q fun a b => T a b c) ∧ ∀ a, Rel2 q fun b c => T a b c

/-- The volume tensor: `(-q)` to the number of inversions on permutations, `0` on repeats. -/
def vol (q : R) : Fin 3 → Fin 3 → Fin 3 → R
  | 0, 1, 2 => 1
  | 0, 2, 1 => -q
  | 1, 0, 2 => -q
  | 1, 2, 0 => q ^ 2
  | 2, 0, 1 => q ^ 2
  | 2, 1, 0 => -q ^ 3
  | _, _, _ => 0

/-- **The Koszul top is a free line**, with basis the volume tensor and coordinate the
`(0,1,2)` coefficient. -/
theorem rel3_iff (q : R) (T : Fin 3 → Fin 3 → Fin 3 → H) :
    Rel3 q T ↔ ∀ a b c, T a b c = vol q a b c • T 0 1 2 := by
  constructor
  · rintro ⟨h1, h2⟩
    have d1 : ∀ i c, T i i c = 0 := fun i c => (h1 c).1 i
    have d2 : ∀ a i, T a i i = 0 := fun a i => (h2 a).1 i
    have s1 : ∀ i j c, i < j → T j i c = (-q) • T i j c := fun i j c h => (h1 c).2 i j h
    have s2 : ∀ a i j, i < j → T a j i = (-q) • T a i j := fun a i j h => (h2 a).2 i j h
    have e021 : T 0 2 1 = (-q) • T 0 1 2 := s2 0 1 2 (by decide)
    have e102 : T 1 0 2 = (-q) • T 0 1 2 := s1 0 1 2 (by decide)
    have e120 : T 1 2 0 = (-q) • T 1 0 2 := s2 1 0 2 (by decide)
    have e201 : T 2 0 1 = (-q) • T 0 2 1 := s1 0 2 1 (by decide)
    have e210 : T 2 1 0 = (-q) • T 1 2 0 := s1 1 2 0 (by decide)
    have e010 : T 0 1 0 = (-q) • T 0 0 1 := s2 0 0 1 (by decide)
    have e020 : T 0 2 0 = (-q) • T 0 0 2 := s2 0 0 2 (by decide)
    have e121 : T 1 2 1 = (-q) • T 1 1 2 := s2 1 1 2 (by decide)
    have e101 : T 1 0 1 = (-q) • T 0 1 1 := s1 0 1 1 (by decide)
    have e202 : T 2 0 2 = (-q) • T 0 2 2 := s1 0 2 2 (by decide)
    have e212 : T 2 1 2 = (-q) • T 1 2 2 := s1 1 2 2 (by decide)
    intro a b c
    fin_cases a <;> fin_cases b <;> fin_cases c <;>
      simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, vol, zero_smul, one_smul,
        d1, d2, e010, e020, e121, e101, e202, e212, e210, e120, e201, e102, e021, smul_zero,
        smul_smul] <;>
      first | rfl | (congr 1; ring)
  · intro h
    refine ⟨fun c => ⟨fun i => ?_, fun i j hij => ?_⟩, fun a => ⟨fun i => ?_, fun i j hij => ?_⟩⟩
    · show T i i c = 0
      rw [h i i c]; fin_cases i <;> fin_cases c <;> simp [vol]
    · show T j i c = (-q) • T i j c
      rw [h j i c, h i j c, smul_smul]
      congr 1
      revert hij
      fin_cases i <;> fin_cases j <;> fin_cases c <;> simp [vol] <;> ring
    · show T a i i = 0
      rw [h a i i]; fin_cases i <;> fin_cases a <;> simp [vol]
    · show T a j i = (-q) • T a i j
      rw [h a j i, h a i j, smul_smul]
      congr 1
      revert hij
      fin_cases i <;> fin_cases j <;> fin_cases a <;> simp [vol] <;> ring

/-- The coaction on `W ⊗ W`. -/
def act2 (u : Fin 3 → Fin 3 → H) (t : Fin 3 → Fin 3 → R) (a b : Fin 3) : H :=
  ∑ i, ∑ j, t i j • (u a i * u b j)

/-- The coaction on `W ⊗ W ⊗ W`. -/
def act3 (u : Fin 3 → Fin 3 → H) (T : Fin 3 → Fin 3 → Fin 3 → R) (a b c : Fin 3) : H :=
  ∑ i, ∑ j, ∑ k, T i j k • (u a i * u b j * u c k)

/-- `u` is a symmetry of the colour vacuum ring: it carries relations to relations. -/
def Preserves (q : R) (u : Fin 3 → Fin 3 → H) : Prop :=
  ∀ t : Fin 3 → Fin 3 → R, Rel2 q t → Rel2 q (act2 u t)

/-- The determinant of a symmetry: the coefficient by which it moves the volume tensor. -/
def qdet (q : R) (u : Fin 3 → Fin 3 → H) : H := act3 u (vol q) 0 1 2

theorem vol_rel3 (q : R) : Rel3 (H := R) q (vol q) := by
  rw [rel3_iff]
  intro a b c
  simp [vol]

theorem rel2_mul_right (q : R) {t : Fin 3 → Fin 3 → H} (h : Rel2 q t) (x : H) :
    Rel2 q fun a b => t a b * x :=
  ⟨fun i => by simp [h.1 i], fun i j hij => by simp only [h.2 i j hij, smul_mul_assoc]⟩

theorem rel2_mul_left (q : R) {t : Fin 3 → Fin 3 → H} (h : Rel2 q t) (x : H) :
    Rel2 q fun a b => x * t a b :=
  ⟨fun i => by simp [h.1 i], fun i j hij => by simp only [h.2 i j hij, mul_smul_comm]⟩

theorem rel2_sum (q : R) {t : Fin 3 → Fin 3 → Fin 3 → H} (h : ∀ k, Rel2 q (t k)) :
    Rel2 q fun a b => ∑ k, t k a b :=
  ⟨fun i => by simp [(h _).1 i], fun i j hij => by
    simp only [(h _).2 i j hij, Finset.smul_sum]⟩

theorem act3_eq_right (u : Fin 3 → Fin 3 → H) (T : Fin 3 → Fin 3 → Fin 3 → R) (a b c : Fin 3) :
    act3 u T a b c = ∑ k, act2 u (fun i j => T i j k) a b * u c k := by
  simp only [act3, act2, Finset.sum_mul, smul_mul_assoc]
  exact (Finset.sum_congr rfl fun i _ => Finset.sum_comm).trans Finset.sum_comm

theorem act3_eq_left (u : Fin 3 → Fin 3 → H) (T : Fin 3 → Fin 3 → Fin 3 → R) (a b c : Fin 3) :
    act3 u T a b c = ∑ i, u a i * act2 u (T i) b c := by
  simp only [act3, act2, Finset.mul_sum, mul_smul_comm, mul_assoc]

/-- **Every symmetry of the colour vacuum ring acts on the volume line by its determinant.** -/
theorem act3_vol (q : R) (u : Fin 3 → Fin 3 → H) (hu : Preserves q u) (a b c : Fin 3) :
    act3 u (vol q) a b c = vol q a b c • qdet q u := by
  have hv := vol_rel3 q
  refine (rel3_iff q (act3 u (vol q))).1 ⟨fun c => ?_, fun a => ?_⟩ a b c
  · simp only [act3_eq_right]
    exact rel2_sum q fun k => rel2_mul_right q (hu _ (hv.1 k)) _
  · simp only [act3_eq_left]
    exact rel2_sum q fun i => rel2_mul_left q (hu _ (hv.2 i)) _

/-- The volume tensor is fixed exactly when the determinant is `1`. -/
theorem vol_fixed_iff (q : R) (u : Fin 3 → Fin 3 → H) (hu : Preserves q u) :
    (∀ a b c, act3 u (vol q) a b c = vol q a b c • (1 : H)) ↔ qdet q u = 1 := by
  constructor
  · intro h; simpa [vol, qdet] using h 0 1 2
  · intro h a b c; rw [act3_vol q u hu, h]

/-- An invariant functional `f` on the volume line that acts on `H` without torsion already forces
trivial determinant. -/
theorem qdet_eq_one_of_invariant (q : R) (u : Fin 3 → Fin 3 → H) (f : R)
    (hf : ∀ x : H, f • x = 0 → x = 0) (h : f • qdet q u = f • (1 : H)) : qdet q u = 1 :=
  sub_eq_zero.1 (hf _ (by rw [smul_sub, h, sub_self]))

theorem sum_swap3 (f : Fin 3 → Fin 3 → Fin 3 → Fin 3 → H) :
    ∑ i, ∑ j, ∑ k, ∑ l, f i j k l = ∑ l, ∑ i, ∑ j, ∑ k, f i j k l :=
  (Finset.sum_congr rfl fun _ _ =>
    (Finset.sum_congr rfl fun _ _ => Finset.sum_comm).trans Finset.sum_comm).trans Finset.sum_comm

/-- The product of two symmetries, `(u v) a i = ∑ₗ u a l * v l i`. -/
def pmul (u v : Fin 3 → Fin 3 → H) (a i : Fin 3) : H := ∑ l, u a l * v l i

theorem act3_pmul (u v : Fin 3 → Fin 3 → H) (huv : ∀ a l m i, Commute (v l i) (u a m))
    (T : Fin 3 → Fin 3 → Fin 3 → R) (a b c : Fin 3) :
    act3 (pmul u v) T a b c =
      ∑ l, ∑ m, ∑ n, u a l * u b m * u c n * act3 v T l m n := by
  have key : ∀ i j k l m n, (u a l * v l i) * (u b m * v m j) * (u c n * v n k) =
      u a l * u b m * u c n * (v l i * v m j * v n k) := by
    intro i j k l m n
    have h1 := (huv b l m i).eq
    have h2 := (huv c m n j).eq
    have h3 := (huv c l n i).eq
    calc (u a l * v l i) * (u b m * v m j) * (u c n * v n k)
        = u a l * (v l i * u b m) * (v m j * u c n) * v n k := by simp only [mul_assoc]
      _ = u a l * u b m * (v l i * u c n) * v m j * v n k := by
          rw [h1, h2]; simp only [mul_assoc]
      _ = u a l * u b m * u c n * (v l i * v m j * v n k) := by
          rw [h3]; simp only [mul_assoc]
  have lhs : act3 (pmul u v) T a b c = ∑ i, ∑ j, ∑ k, ∑ l, ∑ m, ∑ n,
      T i j k • (u a l * u b m * u c n * (v l i * v m j * v n k)) := by
    simp only [act3, pmul]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
      Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.sum_mul_sum, Finset.sum_mul, Finset.smul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [Finset.sum_mul, Finset.smul_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [Finset.mul_sum, Finset.smul_sum]
    exact Finset.sum_congr rfl fun n _ => by rw [key]
  have rhs : ∑ l, ∑ m, ∑ n, u a l * u b m * u c n * act3 v T l m n = ∑ l, ∑ m, ∑ n, ∑ i, ∑ j, ∑ k,
      T i j k • (u a l * u b m * u c n * (v l i * v m j * v n k)) := by
    simp only [act3, Finset.mul_sum, mul_smul_comm]
  rw [lhs, rhs, sum_swap3]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [sum_swap3]
  exact Finset.sum_congr rfl fun m _ => sum_swap3 _

/-- **The determinant is group-like**: on a pair whose entries commute with each other, such as the
two copies `u ⊗ 1`, `1 ⊗ u` inside `H ⊗ H`, it is multiplicative. -/
theorem qdet_pmul (q : R) (u v : Fin 3 → Fin 3 → H) (hv : Preserves q v)
    (huv : ∀ a l m i, Commute (v l i) (u a m)) :
    qdet q (pmul u v) = qdet q u * qdet q v := by
  rw [qdet, act3_pmul u v huv, qdet, act3]
  simp only [act3_vol q v hv, Finset.sum_mul, mul_smul_comm, smul_mul_assoc]

/-- The diagonal array with entries `d 0, d 1, d 2` in `H`. -/
def diag (d : Fin 3 → H) (a i : Fin 3) : H := if a = i then d i else 0

/-- **Diagonal symmetries**: any three commuting elements act, with determinant their product. -/
theorem diag_preserves (q : R) (d : Fin 3 → H) (hd : ∀ i j, Commute (d i) (d j)) :
    Preserves q (diag d) := by
  have e : ∀ (t : Fin 3 → Fin 3 → R) a b, act2 (diag d) t a b = t a b • (d a * d b) := by
    intro t a b
    simp [act2, diag, Finset.sum_ite_eq, ite_mul, mul_ite, smul_ite]
  refine fun t ht => ⟨fun i => by rw [e, ht.1 i, zero_smul], fun i j hij => ?_⟩
  rw [e, e, ht.2 i j hij, (hd j i).eq, smul_smul, smul_eq_mul]

theorem qdet_diag (q : R) (d : Fin 3 → H) : qdet q (diag d) = d 0 * d 1 * d 2 := by
  simp [qdet, act3, diag, vol]

/-- `W` twisted by the central character `z`. -/
def twist (u : Fin 3 → Fin 3 → H) (z : H) (a i : Fin 3) : H := u a i * z

/-- **Twisting keeps every relation of the colour vacuum ring.** -/
theorem twist_preserves (q : R) (u : Fin 3 → Fin 3 → H) (hu : Preserves q u) (z : H)
    (hz : ∀ a i, Commute z (u a i)) : Preserves q (twist u z) := by
  have e : ∀ (t : Fin 3 → Fin 3 → R) a b, act2 (twist u z) t a b = act2 u t a b * (z * z) := by
    intro t a b
    simp only [act2, twist, Finset.sum_mul, smul_mul_assoc]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    congr 1
    calc u a i * z * (u b j * z) = u a i * (z * u b j) * z := by simp only [mul_assoc]
      _ = u a i * u b j * (z * z) := by rw [(hz b j).eq]; simp only [mul_assoc]
  intro t ht
  have := rel2_mul_right q (hu t ht) (z * z)
  exact ⟨fun i => by rw [e]; exact this.1 i, fun i j hij => by rw [e, e]; exact this.2 i j hij⟩

/-- **Twisting multiplies the determinant by the cube of the character.** -/
theorem qdet_twist (q : R) (u : Fin 3 → Fin 3 → H) (z : H) (hz : ∀ a i, Commute z (u a i)) :
    qdet q (twist u z) = qdet q u * z ^ 3 := by
  simp only [qdet, act3, twist, Finset.sum_mul, smul_mul_assoc]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ =>
    Finset.sum_congr rfl fun k _ => ?_
  congr 1
  calc u 0 i * z * (u 1 j * z) * (u 2 k * z)
      = u 0 i * (z * u 1 j) * (z * u 2 k) * z := by simp only [mul_assoc]
    _ = u 0 i * u 1 j * (z * (z * u 2 k)) * z := by
        rw [(hz 1 j).eq]; simp only [mul_assoc]
    _ = u 0 i * u 1 j * u 2 k * z ^ 3 := by
        rw [(hz 2 k).eq, ← mul_assoc z, (hz 2 k).eq, pow_three]; simp only [mul_assoc]

/-- **Independence on one fibre.** A symmetry with trivial determinant and its twist by a central
`z` both preserve the colour vacuum ring, and the twist has a volume form exactly when `z³ = 1`. -/
theorem twist_volume_iff (q : R) (u : Fin 3 → Fin 3 → H) (hu : Preserves q u) (h1 : qdet q u = 1)
    (z : H) (hz : ∀ a i, Commute z (u a i)) :
    Preserves q (twist u z) ∧
      ((∀ a b c, act3 (twist u z) (vol q) a b c = vol q a b c • (1 : H)) ↔ z ^ 3 = 1) :=
  ⟨twist_preserves q u hu z hz, by
    rw [vol_fixed_iff q _ (twist_preserves q u hu z hz), qdet_twist q u z hz, h1, one_mul]⟩

/-- **A cube root of the inverse determinant restores the volume form.** -/
theorem volume_of_cube_root (q : R) (u : Fin 3 → Fin 3 → H) (z : H)
    (hz : ∀ a i, Commute z (u a i)) (h : qdet q u * z ^ 3 = 1) : qdet q (twist u z) = 1 := by
  rw [qdet_twist q u z hz, h]

end Koszul

section Classical

variable {S : Type*} [CommRing S]

/-- At `q = 1` with commuting entries every array is a symmetry of the polynomial ring. -/
theorem preserves_one (u : Fin 3 → Fin 3 → S) : Preserves (1 : S) u := by
  intro t ht
  have h0 := ht.1 0
  have h1 := ht.1 1
  have h2 := ht.1 2
  have a := ht.2 0 1 (by decide)
  have b := ht.2 0 2 (by decide)
  have c := ht.2 1 2 (by decide)
  constructor
  · intro i
    simp only [act2, Fin.sum_univ_three, h0, h1, h2, a, b, c, smul_eq_mul]; ring
  · intro i j _
    simp only [act2, Fin.sum_univ_three, h0, h1, h2, a, b, c, smul_eq_mul]; ring

/-- At `q = 1` the character is the classical determinant: `GL₃` against `SL₃`. -/
theorem qdet_one_eq (u : Fin 3 → Fin 3 → S) : qdet (1 : S) u =
    u 0 0 * (u 1 1 * u 2 2 - u 1 2 * u 2 1) - u 0 1 * (u 1 0 * u 2 2 - u 1 2 * u 2 0)
      + u 0 2 * (u 1 0 * u 2 1 - u 1 1 * u 2 0) := by
  simp only [qdet, act3, Fin.sum_univ_three, vol, smul_eq_mul]; ring

end Classical

section Graded

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

attribute [local instance] Discrete.addMonoidal

/-- Objects of `C` with an integer degree; degrees add and are kept by morphisms. -/
abbrev Graded (C : Type u) [Category.{v} C] [MonoidalCategory C] := C × Discrete ℤ

/-- `X` placed in degree `m`. -/
abbrev inDegree (X : C) (m : ℤ) : Graded C := (X, Discrete.mk m)

theorem degree_eq {X Y : Graded C} (f : X ⟶ Y) : X.2.as = Y.2.as := Discrete.eq_of_hom f.2

/-- The antisymmetrisation of `W`, lifted to `W` in degree `m`. -/
def liftProj {W L : C} (m : ℤ) (p : (W ⊗ W) ⊗ W ⟶ L) :
    (inDegree W m ⊗ inDegree W m) ⊗ inDegree W m ⟶ inDegree L (3 * m) :=
  (p, eqToHom (Discrete.ext (show m + m + m = 3 * m by ring)))

theorem liftProj_epi {W L : C} (m : ℤ) (p : (W ⊗ W) ⊗ W ⟶ L) [Epi p] : Epi (liftProj m p) := by
  constructor
  intro Z g h e
  exact Prod.ext ((cancel_epi p).1 (congrArg Prod.fst e)) (Subsingleton.elim _ _)

/-- **Independence of the volume form.** Let `W` have an antisymmetrisation and a volume form in
`C`. In degree `m` it keeps the antisymmetrisation on the same underlying object, and it has a
volume form exactly when `m = 0`. -/
theorem labelled_volume_iff {W L : C} (p : (W ⊗ W) ⊗ W ⟶ L) [Epi p] (vol : L ≅ 𝟙_ C) (m : ℤ) :
    Epi (liftProj m p) ∧ (Nonempty (inDegree L (3 * m) ≅ 𝟙_ (Graded C)) ↔ m = 0) := by
  refine ⟨liftProj_epi m p, ?_, ?_⟩
  · rintro ⟨e⟩
    have h : 3 * m = 0 := degree_eq e.hom
    omega
  · rintro rfl
    exact ⟨Iso.prod vol (eqToIso (Discrete.ext (show (3 * 0 : ℤ) = 0 by ring)))⟩

/-- **The other clauses do not see the degree.** For `m ≠ 0` there is no coform on `W` in degree
`m`, so generator observability holds for it with nothing to check. -/
theorem no_coform {W : C} (m : ℤ) (hm : m ≠ 0) :
    IsEmpty (𝟙_ (Graded C) ⟶ inDegree W m ⊗ inDegree W m) :=
  ⟨fun f => by have h : (0 : ℤ) = m + m := degree_eq f; omega⟩

end Graded

section Charge

variable {K : Type*} [CommRing K]

/-- The determinant of `W ⊕ V` is trivial exactly when that of `W` is, once that of `V` is. -/
theorem det_five_iff (dW dV : K) (hV : dV = 1) : dW * dV = 1 ↔ dW = 1 := by rw [hV, mul_one]

/-- **Anomaly route.** `yV`, `yW` are the charges of the lines of `V` and `W*`. If `Λ²V ≅ 1` is
kept (`2 yV = 0`) and the sum of the charges of the weak doublets in the even exterior algebra,
`3 (yV + yW) + (yV + 3 yW)`, vanishes, then twice the colour determinant charge vanishes. -/
theorem charge_of_anomaly (yV yW : K) (hV : 2 * yV = 0)
    (hA : 3 * (yV + yW) + (yV + 3 * yW) = 0) : 2 * (3 * yW) = 0 := by
  linear_combination hA - 2 * hV

/-- **The two separate volume forms exclude the hypercharge.** If an abelian charge keeps both
`Λ²V ≅ 1` and `Λ³W ≅ 1`, then no lepton-doublet member `± h + yV + 3 yW` with `2 h = 1` is
neutral, over any non-zero ring. -/
theorem charge_not_neutral [Nontrivial K] (yV yW h : K) (hV : 2 * yV = 0) (hW : 3 * yW = 0)
    (hh : 2 * h = 1) : h + (yV + 3 * yW) ≠ 0 ∧ -h + (yV + 3 * yW) ≠ 0 := by
  constructor
  · intro hn
    exact one_ne_zero (α := K) (by linear_combination 2 * hn - hV - 2 * hW - hh)
  · intro hn
    exact one_ne_zero (α := K) (by linear_combination -2 * hn + hV + 2 * hW - hh)

/-- With only the product determinant trivial, a neutral member forces the colour determinant charge
to be `1` or `-1`, not `0`. -/
theorem charge_colour_det (yV yW h : K) (hdet : 2 * yV + 3 * yW = 0) (hh : 2 * h = 1) :
    (h + (yV + 3 * yW) = 0 → 3 * yW = -1) ∧ (-h + (yV + 3 * yW) = 0 → 3 * yW = 1) :=
  ⟨fun hn => by linear_combination 2 * hn - hdet - hh,
   fun hn => by linear_combination 2 * hn - hdet + hh⟩

end Charge

end QOU.PreTranscription.T2ColourDeterminantCharacter

