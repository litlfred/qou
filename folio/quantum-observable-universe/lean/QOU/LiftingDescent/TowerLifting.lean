import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finite.Prod
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Tactic.Choose

/-!
# Lifting through a tower, and what the obstructions decide

A tower is a sequence of types `X n` with maps `π n : X (n + 1) → X n`; think of the objects of
level `n` and of the projection. An obstruction is a map `κ n : X n → B` to a type with a zero such
that `κ n x = 0` exactly when `x` lifts to level `n + 1`. An element `v` of `X 0` lifts through the
tower if it is the start of a compatible sequence.

The obstruction `κ n` is a function of an element of level `n`, that is, of `v` *and* of the lifts
chosen below. So:

* `liftsThrough_iff`: `v` lifts through the tower iff some compatible sequence has all its
  obstructions zero;
* `liftsThrough_iff_of_independent`: if `κ n` has the same value `k n` on all elements of level `n`
  over `v`, then `v` lifts through the tower iff all `k n` are zero;
* `exists_choice_dependent`: without that hypothesis the obstruction may be nonzero on one element
  over `v` although `v` lifts through the tower. The example is the tower of the homomorphisms from
  `ℤ/2` to `ℤ/2^n`, a tower of central extensions by `ℤ/2`;
* `liftsThrough_of_finite`: if every element has finitely many lifts, then `v` lifts through the
  tower as soon as it lifts to every finite level;
* `exists_finite_levels_only`: without that hypothesis this fails.

## References
- [yekutieli2010] obstruction classes of central extensions of gerbes
- [leitner2026] def:blowup-yekutieli
-/

set_option autoImplicit false

universe u v

namespace QOU.LiftingDescent.TowerLifting

variable {X : ℕ → Type u} (π : ∀ n, X (n + 1) → X n)

/-- The element of level zero below an element of level `n`. -/
def down : ∀ n, X n → X 0
  | 0, x => x
  | n + 1, x => down n (π n x)

/-- **Smooth through the tower**: `v` is the start of a compatible sequence of lifts. -/
-- Ref: [leitner2026] def:blowup-yekutieli
def LiftsThrough (v : X 0) : Prop :=
  ∃ s : ∀ n, X n, s 0 = v ∧ ∀ n, π n (s (n + 1)) = s n

variable {π}

/-- The members of a compatible sequence lie over its start. -/
theorem down_seq {s : ∀ n, X n} (hs : ∀ n, π n (s (n + 1)) = s n) (n : ℕ) :
    down π n (s n) = s 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [down, hs, ih]

/-- If a property of elements holds at `v` and passes from every element over `v` to one of its
lifts, then `v` lifts through the tower by elements with the property. -/
theorem exists_seq {P : ∀ n, X n → Prop} {v : X 0} (h0 : P 0 v)
    (hP : ∀ n x, down π n x = v → P n x → ∃ y, π n y = x ∧ P (n + 1) y) :
    ∃ s : ∀ n, X n, s 0 = v ∧ (∀ n, π n (s (n + 1)) = s n) ∧ ∀ n, P n (s n) := by
  let T : ℕ → Type u := fun n => {x : X n // down π n x = v ∧ P n x}
  have hT : ∀ n (x : T n), ∃ y : T (n + 1), π n y.1 = x.1 := fun n x => by
    obtain ⟨y, hy, hPy⟩ := hP n x.1 x.2.1 x.2.2
    exact ⟨⟨y, by rw [down, hy]; exact x.2.1, hPy⟩, hy⟩
  choose f hf using hT
  let s : ∀ n, T n := fun n => Nat.rec ⟨v, rfl, h0⟩ (fun n x => f n x) n
  exact ⟨fun n => (s n).1, rfl, fun n => hf n (s n), fun n => (s n).2.2⟩

section Obstruction

variable {B : Type v} [Zero B] {κ : ∀ n, X n → B}

/-- `v` lifts through the tower iff the obstructions vanish along some compatible sequence. -/
-- Ref: [leitner2026] prop:tower-lifting-obstruction
theorem liftsThrough_iff (hκ : ∀ n x, κ n x = 0 ↔ ∃ y, π n y = x) (v : X 0) :
    LiftsThrough π v ↔
      ∃ s : ∀ n, X n, s 0 = v ∧ (∀ n, π n (s (n + 1)) = s n) ∧ ∀ n, κ n (s n) = 0 :=
  ⟨fun ⟨s, h0, hs⟩ => ⟨s, h0, hs, fun n => (hκ n _).mpr ⟨_, hs n⟩⟩,
    fun ⟨s, h0, hs, _⟩ => ⟨s, h0, hs⟩⟩

/-- **Obstructions that do not depend on the choice.** If the obstruction of level `n` takes the
value `k n` on every element over `v`, then `v` lifts through the tower iff all `k n` vanish. -/
-- Ref: [leitner2026] prop:tower-lifting-obstruction
theorem liftsThrough_iff_of_independent (hκ : ∀ n x, κ n x = 0 ↔ ∃ y, π n y = x) {v : X 0}
    {k : ℕ → B} (hk : ∀ n x, down π n x = v → κ n x = k n) :
    LiftsThrough π v ↔ ∀ n, k n = 0 := by
  constructor
  · rintro ⟨s, h0, hs⟩ n
    rw [← hk n (s n) ((down_seq hs n).trans h0)]
    exact (hκ n _).mpr ⟨_, hs n⟩
  · intro h
    obtain ⟨s, h0, hs, _⟩ := exists_seq (π := π) (P := fun _ _ => True) (v := v) trivial
      fun n x hx _ => by
        obtain ⟨y, hy⟩ := (hκ n x).mp ((hk n x hx).trans (h n))
        exact ⟨y, hy, trivial⟩
    exact ⟨s, h0, hs⟩

end Obstruction

/-- `x` has a chain of `m` successive lifts. -/
def Reaches (π : ∀ n, X (n + 1) → X n) : ℕ → ∀ n, X n → Prop
  | 0, _, _ => True
  | m + 1, n, x => ∃ y, π n y = x ∧ Reaches π m (n + 1) y

/-- A longer chain of lifts contains a shorter one. -/
theorem Reaches.mono {m m' : ℕ} (hm : m ≤ m') {n : ℕ} {x : X n} (h : Reaches π m' n x) :
    Reaches π m n x := by
  induction m generalizing m' n with
  | zero => trivial
  | succ m ih =>
    cases m' with
    | zero => omega
    | succ m' =>
      obtain ⟨y, hy, h⟩ := h
      exact ⟨y, hy, ih (by omega) h⟩

/-- The element of level zero below `x` has a chain of lifts that passes through `x`. -/
theorem Reaches.down {m : ℕ} : ∀ {n : ℕ} {x : X n}, Reaches π m n x →
    Reaches π (m + n) 0 (down π n x)
  | 0, _, h => h
  | n + 1, x, h => by
    have h1 : Reaches π (m + 1) n (π n x) := ⟨x, rfl, h⟩
    have h2 := Reaches.down h1
    rwa [show m + 1 + n = m + (n + 1) by omega] at h2

/-- **Finitely many lifts.** If every element has only finitely many lifts, and `v` lifts to every
finite level, then `v` lifts through the tower. -/
-- Ref: [leitner2026] prop:tower-lifting-obstruction
theorem liftsThrough_of_finite (hfin : ∀ n x, {y | π n y = x}.Finite) {v : X 0}
    (h : ∀ n, ∃ x, down π n x = v) : LiftsThrough π v := by
  have h0 : ∀ m, Reaches π m 0 v := fun m => by
    obtain ⟨x, rfl⟩ := h m
    exact Reaches.mono (Nat.le_add_left m 0) (Reaches.down (m := 0) trivial)
  obtain ⟨s, hs0, hs, _⟩ := exists_seq (π := π) (P := fun n x => ∀ m, Reaches π m n x) h0
    fun n x _ hx => by
      by_contra hno
      push_neg at hno
      -- every lift of `x` stops at some level; take a level above all of them
      have hall : ∃ M, ∀ y ∈ {y | π n y = x}, ¬ Reaches π M (n + 1) y := by
        refine (hfin n x).induction_on_subset (motive := fun S _ => ∃ M, ∀ y ∈ S,
          ¬ Reaches π M (n + 1) y) _ ⟨0, fun _ hy => absurd hy (Set.notMem_empty _)⟩ ?_
        rintro a S ha _ _ ⟨M, hM⟩
        obtain ⟨m, hm⟩ := not_forall.mp (hno a ha)
        refine ⟨max m M, fun y hy hr => ?_⟩
        rcases Set.mem_insert_iff.mp hy with rfl | hy
        · exact hm (hr.mono (le_max_left _ _))
        · exact hM y hy (hr.mono (le_max_right _ _))
      obtain ⟨M, hM⟩ := hall
      obtain ⟨y, hy, hr⟩ := hx (M + 1)
      exact hM y hy hr
  exact ⟨s, hs0, hs⟩

/-- **The obstruction depends on the choice of the lift.** In the tower of the homomorphisms from
`ℤ/2` to `ℤ/2^n`, written as the elements `x` of `ℤ/2^n` with `2 x = 0`, the trivial homomorphism
lifts through the tower, but one of its lifts to level one does not lift to level two. -/
-- Ref: [leitner2026] prop:tower-lifting-obstruction
theorem exists_choice_dependent :
    ∃ (X : ℕ → Type) (π : ∀ n, X (n + 1) → X n) (v : X 0), LiftsThrough π v ∧
      ∃ x : X 1, down π 1 x = v ∧ ¬ ∃ y, π 1 y = x := by
  let X : ℕ → Type := fun n => {x : ZMod (2 ^ n) // 2 * x = 0}
  let c : ∀ n, ZMod (2 ^ (n + 1)) →+* ZMod (2 ^ n) := fun n =>
    ZMod.castHom (pow_dvd_pow 2 n.le_succ) _
  let π : ∀ n, X (n + 1) → X n := fun n x =>
    ⟨c n x.1, by rw [← map_ofNat (c n) 2, ← map_mul, x.2, map_zero]⟩
  refine ⟨X, π, ⟨0, mul_zero _⟩, ⟨fun n => ⟨0, mul_zero _⟩, rfl, fun n => Subtype.ext
    (map_zero (c n))⟩, ⟨(1 : ZMod 2), by decide⟩, Subtype.ext (Subsingleton.elim (α := ZMod 1) _ _),
    ?_⟩
  rintro ⟨⟨y, hy⟩, h⟩
  have key : ∀ y : ZMod 4, 2 * y = 0 →
      ZMod.castHom (show 2 ∣ 4 by decide) (ZMod 2) y ≠ 1 := by decide
  exact key y hy (congrArg Subtype.val h)

/-- **Every finite level is not enough.** There is a tower with an element that lifts to every
finite level and not through the tower. -/
-- Ref: [leitner2026] prop:tower-lifting-obstruction
theorem exists_finite_levels_only :
    ∃ (X : ℕ → Type) (π : ∀ n, X (n + 1) → X n) (v : X 0),
      (∀ n, ∃ x, down π n x = v) ∧ ¬ LiftsThrough π v := by
  -- level `0` is a point, and level `n + 1` is the set of numbers `m ≥ n`
  let X : ℕ → Type := fun n => Nat.rec Unit (fun n _ => {m : ℕ // n ≤ m}) n
  let π : ∀ n, X (n + 1) → X n := fun n =>
    Nat.rec (motive := fun n => X (n + 1) → X n) (fun _ => ())
      (fun n _ x => (⟨x.1, (Nat.le_succ n).trans x.2⟩ : {m : ℕ // n ≤ m})) n
  refine ⟨X, π, (), fun n => ?_, ?_⟩
  · cases n with
    | zero => exact ⟨(), rfl⟩
    | succ n => exact ⟨(⟨n, le_rfl⟩ : {m : ℕ // n ≤ m}), rfl⟩
  · rintro ⟨s, -, hs⟩
    let t : ∀ n, {m : ℕ // n ≤ m} := fun n => s (n + 1)
    have ht : ∀ n, (t (n + 1)).1 = (t n).1 := fun n => congrArg Subtype.val (hs (n + 1))
    have hc : ∀ n, (t n).1 = (t 0).1 := fun n => by
      induction n with
      | zero => rfl
      | succ n ih => rw [ht, ih]
    have := (t ((t 0).1 + 1)).2
    rw [hc ((t 0).1 + 1)] at this
    omega

/-- **Lifting through a tower and its obstructions.** The statements above in one: the obstructions
along a compatible sequence decide; one sequence `k` of obstructions of `v` decides if they do not
depend on the choice; that hypothesis can fail; finite levels are enough if every element has
finitely many lifts; and that hypothesis cannot be left out. -/
-- Ref: [leitner2026] prop:tower-lifting-obstruction
theorem tower_lifting_obstruction :
    (∀ {X : ℕ → Type u} {π : ∀ n, X (n + 1) → X n} {B : Type v} [Zero B] {κ : ∀ n, X n → B},
      (∀ n x, κ n x = 0 ↔ ∃ y, π n y = x) → ∀ v : X 0,
        (LiftsThrough π v ↔
          ∃ s : ∀ n, X n, s 0 = v ∧ (∀ n, π n (s (n + 1)) = s n) ∧ ∀ n, κ n (s n) = 0) ∧
        ∀ k : ℕ → B, (∀ n x, down π n x = v → κ n x = k n) →
          (LiftsThrough π v ↔ ∀ n, k n = 0)) ∧
    (∃ (X : ℕ → Type) (π : ∀ n, X (n + 1) → X n) (v : X 0), LiftsThrough π v ∧
      ∃ x : X 1, down π 1 x = v ∧ ¬ ∃ y, π 1 y = x) ∧
    (∀ {X : ℕ → Type u} {π : ∀ n, X (n + 1) → X n}, (∀ n x, {y | π n y = x}.Finite) →
      ∀ v : X 0, (∀ n, ∃ x, down π n x = v) → LiftsThrough π v) ∧
    ∃ (X : ℕ → Type) (π : ∀ n, X (n + 1) → X n) (v : X 0),
      (∀ n, ∃ x, down π n x = v) ∧ ¬ LiftsThrough π v :=
  ⟨fun hκ v => ⟨liftsThrough_iff hκ v, fun _ hk => liftsThrough_iff_of_independent hκ hk⟩,
    exists_choice_dependent, fun hfin _ h => liftsThrough_of_finite hfin h,
    exists_finite_levels_only⟩

end QOU.LiftingDescent.TowerLifting
