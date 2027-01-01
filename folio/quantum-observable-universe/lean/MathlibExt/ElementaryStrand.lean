import MathlibExt.StrandsSplit

/-!
# Elementary strands

A strand is *elementary* when its only endomorphisms are the scalars and its full turn around itself, the double
braiding `M` of the strand with itself, has infinite order: `Mⁿ ≠ 𝟙` for every `n ≥ 1`.

* `acts_on_itself`: an elementary strand with a volume form does not meet itself by a phase.
* `InfiniteOrder.chiral`: infinite order implies the one-turn condition `M ≠ 𝟙`.
* `not_infiniteOrder_of_finite`, `not_infiniteOrder_of_roots`: what the stronger condition excludes, namely
  finite models and crossings whose two eigenvalues are roots of unity.
* `idempotent_iff`: `M` is idempotent only if it is the identity.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.StrandsSplit

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.MugerCentre
open MathlibExt.ForceOfAStrand

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- Only the scalars are endomorphisms. -/
def OnlyScalars (R : Type w) [CommRing R] [Linear R C] (Y : C) : Prop :=
  ∀ f : Y ⟶ Y, ∃ r : R, f = r • 𝟙 Y

/-- `n` full turns of `Y` around itself. -/
def turns (Y : C) : ℕ → (Y ⊗ Y ⟶ Y ⊗ Y)
  | 0 => 𝟙 _
  | n + 1 => turns Y n ≫ doubleBraiding Y Y

/-- **The full turn has infinite order.** -/
def InfiniteOrder (Y : C) : Prop := ∀ n : ℕ, 0 < n → turns Y n ≠ 𝟙 _

/-- **Elementary strand**: its only endomorphisms are the scalars, and the full turn around itself has infinite
order. -/
def Elementary (R : Type w) [CommRing R] [Linear R C] (Y : C) : Prop := OnlyScalars R Y ∧ InfiniteOrder Y

/-- **Infinite order gives chirality**: one full turn is not the identity. -/
theorem InfiniteOrder.chiral {Y : C} (h : InfiniteOrder Y) : doubleBraiding Y Y ≠ 𝟙 _ := by
  simpa [turns] using h 1 one_pos

/-- An invertible turn that is idempotent is the identity, so "not idempotent" says no more than one turn. -/
theorem idempotent_iff {Y : C} :
    doubleBraiding Y Y ≫ doubleBraiding Y Y = doubleBraiding Y Y ↔ doubleBraiding Y Y = 𝟙 _ := by
  have : IsIso (doubleBraiding Y Y) := by unfold doubleBraiding; infer_instance
  constructor
  · intro h
    rw [← cancel_epi (doubleBraiding Y Y), h, Category.comp_id]
  · intro h; rw [h, Category.comp_id]

theorem turns_add (Y : C) (m n : ℕ) : turns Y (m + n) = turns Y m ≫ turns Y n := by
  induction n with
  | zero => simp [turns]
  | succ n ih => rw [← add_assoc, turns, ih, turns, Category.assoc]

/-- **No finite models.** If `Y ⊗ Y` has finitely many endomorphisms, the full turn has finite order. -/
theorem not_infiniteOrder_of_finite {Y : C} [Finite (Y ⊗ Y ⟶ Y ⊗ Y)] : ¬ InfiniteOrder Y := by
  intro h
  have iso : ∀ n, IsIso (turns Y n) := fun n => by
    induction n with
    | zero => unfold turns; infer_instance
    | succ n ih => unfold turns doubleBraiding; infer_instance
  obtain ⟨m, n, e, hne⟩ : ∃ m n, turns Y m = turns Y n ∧ m ≠ n := by
    simpa [Function.Injective] using not_injective_infinite_finite (turns Y)
  have key : ∀ {m n : ℕ}, m < n → turns Y m = turns Y n → False := fun {m n} hlt e => by
    have := iso m
    apply h (n - m) (by omega)
    rw [← cancel_epi (turns Y m), ← turns_add, Category.comp_id, Nat.add_sub_cancel' hlt.le, e]
  rcases lt_or_gt_of_ne hne with l | l
  · exact key l e
  · exact key l e.symm

/-- **Roots of unity.** If the crossing has two eigenvalues `a` and `c` whose difference is a unit and which are
both roots of unity, the full turn has finite order. -/
theorem not_infiniteOrder_of_roots {Y : C} {a c : R} (u : IsUnit (a - c))
    (h : (β_ Y Y).hom ≫ (β_ Y Y).hom = (a + c) • (β_ Y Y).hom - (a * c) • 𝟙 _) {m : ℕ} (hm : 0 < m)
    (ha : a ^ m = 1) (hc : c ^ m = 1) : ¬ InfiniteOrder Y := by
  intro t
  have p : ∀ n, (a - c) • turns Y n = ((a ^ 2) ^ n * (a - c)) • 𝟙 _ +
      ((a ^ 2) ^ n - (c ^ 2) ^ n) • ((β_ Y Y).hom - a • 𝟙 _) := fun n => by
    induction n with
    | zero => simp [turns]
    | succ n ih =>
      rw [turns, ← Linear.smul_comp, ih]
      simp only [doubleBraiding, h, Preadditive.add_comp, Preadditive.sub_comp, Linear.smul_comp,
        Category.id_comp, Preadditive.comp_sub, Linear.comp_smul, Category.comp_id]
      module
  apply t m hm
  obtain ⟨v, hv⟩ := u
  have q := p m
  rw [← pow_mul, ← pow_mul, mul_comm 2 m, pow_mul, pow_mul, ha, hc] at q
  simp only [one_pow, one_mul, sub_self, zero_smul, add_zero, ← hv] at q
  simpa [smul_smul] using congrArg (fun f => ((v⁻¹ : Rˣ) : R) • f) q

theorem turns_scalar {Y : C} {r : R} (h : doubleBraiding Y Y = r • 𝟙 _) (n : ℕ) :
    turns Y n = r ^ n • 𝟙 _ := by
  induction n with
  | zero => simp [turns]
  | succ n ih => rw [turns, ih, h]; simp [smul_smul, pow_succ, mul_comm]

theorem doubleBraiding_copies {Y : C} {r : R} (h : doubleBraiding Y Y = r • 𝟙 _) (n : ℕ) :
    doubleBraiding Y (copies Y n) = r ^ n • 𝟙 _ := by
  induction n with
  | zero => simpa using doubleBraiding_unit Y
  | succ n ih => rw [pow_succ']; exact scalar_tensor h ih

/-- **A strand with a volume form acts on itself** if it is elementary. -/
theorem acts_on_itself {Y : C} (y : Elementary R Y) {n : ℕ} (hn : 0 < n)
    (π : copies Y n ⟶ 𝟙_ C) [Epi (Y ◁ π)] : ¬ ∃ χ : Y ⟶ Y, doubleBraiding Y Y = Y ◁ χ := by
  rintro ⟨χ, h⟩
  obtain ⟨r, rfl⟩ := y.1 χ
  have h' : doubleBraiding Y Y = r • 𝟙 _ := by rw [h]; simp
  have e : r ^ n • 𝟙 Y = 𝟙 Y := scalar_of_volume (doubleBraiding_copies h' n) π
  apply y.2 n hn
  rw [turns_scalar h']
  have := congrArg (· ▷ Y) e
  simpa using this

/-- The volume form of a strand with trivial determinant stays epi after `Y ◁ -`. -/
theorem volume_epi {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ} (E : ExteriorPower c Y k)
    (i : E.obj ≅ 𝟙_ C) : Epi (Y ◁ (E.π ≫ i.hom)) := by
  let _ : ExactPairing D Y := exactPairing_swap Y D
  have : Epi E.π := ⟨fun g h e => E.uniq g h e⟩
  have := Functor.preservesEpimorphisms_of_adjunction (tensorLeftAdjunction D Y)
  exact inferInstanceAs (Epi ((tensorLeft Y).map (E.π ≫ i.hom)))

/-- **What elementary strands do, and what infinite order excludes.** With a volume form and a carrier the
strand exerts a force on itself. No power of an elementary line is the vacuum. Infinite order implies the one-turn
condition. It fails if `Y ⊗ Y` has finitely many endomorphisms, and if the crossing has two eigenvalues that are roots
of unity with invertible difference. -/
theorem elementary_strand {Y D : C} [ExactPairing Y D] :
    (∀ {c : R} {k : ℕ}, Elementary R Y → HasTrivialDet c Y k → 0 < k → ∀ G : Carrier Y D, force G Y ≠ 0) ∧
    (Elementary R Y → IsLine Y → ∀ {n : ℕ}, 0 < n → IsEmpty (copies Y n ≅ 𝟙_ C)) ∧
    (InfiniteOrder Y → doubleBraiding Y Y ≠ 𝟙 _) ∧
    (Finite (Y ⊗ Y ⟶ Y ⊗ Y) → ¬ InfiniteOrder Y) ∧
    (∀ {a c : R}, IsUnit (a - c) →
      (β_ Y Y).hom ≫ (β_ Y Y).hom = (a + c) • (β_ Y Y).hom - (a * c) • 𝟙 _ →
      ∀ {m : ℕ}, 0 < m → a ^ m = 1 → c ^ m = 1 → ¬ InfiniteOrder Y) := by
  refine ⟨fun y d hk G => ?_, fun y l n hn => ⟨fun i => ?_⟩, fun h => h.chiral,
    fun _ => not_infiniteOrder_of_finite, fun u h _ hm => not_infiniteOrder_of_roots u h hm⟩
  · obtain ⟨E, ⟨i⟩⟩ := d.det
    have := volume_epi (D := D) E i
    exact fun e => acts_on_itself y hk (E.π ≫ i.hom) ((force_eq_zero_iff G Y).1 e)
  · obtain ⟨D, _, _⟩ := l
    have : Epi (Y ◁ i.hom) := inferInstance
    exact acts_on_itself y hn i.hom (line_meets_by_phase Y D Y)

end MathlibExt.StrandsSplit
