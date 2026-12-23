import QOU.Transcendental.HyperbolicVolume.Angled.ExistsParallel
import QOU.Transcendental.HyperbolicVolume.Angled.Potential

/-!
# A flat surface has no rotational holonomy

Along a closed normal curve on a flat triangulated surface with total angle `2π` at every vertex,
the signed sum of the angles cut off is a multiple of `2π`. This is where the vertex links are seen
to be Euclidean tori.

The proof takes the part of the surface that the curve can reach, finds a parallel vector field on
it and compares the direction of the side of entry with that field along the curve.

Archimedean step: T3 rotation_trivial
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.AngledGluing

/-- Minimal periods do not change under an injective change of names. -/
theorem minimalPeriod_eq_of_injective {A B : Type*} {f : A → A} {g : B → B} {φ : A → B}
    (hφ : Function.Injective φ) (h : ∀ a, φ (f a) = g (φ a)) (a : A) :
    Function.minimalPeriod f a = Function.minimalPeriod g (φ a) :=
  Function.minimalPeriod_eq_minimalPeriod_iff.2 fun n => by
    have : φ (f^[n] a) = g^[n] (φ a) := (Function.Semiconj.iterate_right h n) a
    rw [Function.IsPeriodicPt, Function.IsFixedPt, Function.IsPeriodicPt, Function.IsFixedPt,
      ← this, hφ.eq_iff]

namespace FlatLink

variable {D : Type*} (F : FlatLink D)

/-- The side of exit of a normal curve that enters through `d` and turns by `b`. -/
def exit (b : Bool) (d : D) : D := if b then F.rot d else F.rot (F.rot d)

/-- The next side of entry. -/
def move (b : Bool) (d : D) : D := F.cross (F.exit b d)

theorem move_injective (b : Bool) : Function.Injective (F.move b) := by
  have h1 : Function.Injective F.rot := fun a b h => by
    rw [← F.rot_rot_rot a, h, F.rot_rot_rot]
  have h2 : Function.Injective F.cross := fun a b h => by rw [← F.cross_cross a, h, F.cross_cross]
  cases b
  · exact h2.comp (h1.comp h1)
  · exact h2.comp h1

theorem ν_move (b : Bool) (d : D) : F.ν (F.move b d) * Complex.exp
    ((sgn b * F.p (F.exit (!b) d) : ℝ) * Complex.I) = F.c (F.exit b d) * F.ν d := by
  cases b
  · have h := F.ν_rot (F.rot (F.rot d))
    rw [F.rot_rot_rot] at h
    simp only [move, exit, sgn, F.ν_cross, Bool.not_false, if_true, Bool.false_eq_true, if_false]
    rw [h]
    push_cast
    rw [neg_one_mul, neg_mul]
    ring_nf
  · have h := F.ν_rot d
    simp only [move, exit, sgn, F.ν_cross, Bool.not_true, if_true, Bool.false_eq_true, if_false]
    rw [h, Complex.exp_neg]
    push_cast
    rw [one_mul]
    have := Complex.exp_ne_zero (F.p (F.rot (F.rot d)) * Complex.I)
    field_simp

variable {F}

theorem Parallel.move {g : D → ℂ} (hg : F.Parallel g) (b : Bool) (d : D) :
    g (F.move b d) = F.c (F.exit b d) * g d := by
  rw [FlatLink.move, hg.2]
  cases b
  · simp only [exit, Bool.false_eq_true, if_false, hg.1]
  · simp only [exit, if_true, hg.1]

/-- The direction of the side of entry, compared with a parallel vector field. -/
theorem Parallel.along {g : D → ℂ} (hg : F.Parallel g) (d : D) (b : ℕ → Bool) (N : ℕ) :
    F.ν (walk F.move d b N) * Complex.exp ((∑ j ∈ Finset.range N,
      sgn (b j) * F.p (F.exit (!b j) (walk F.move d b j)) : ℝ) * Complex.I) * g d =
      F.ν d * g (walk F.move d b N) := by
  induction N with
  | zero => simp [walk]
  | succ N ih =>
    rw [Finset.sum_range_succ, Complex.ofReal_add, add_mul, Complex.exp_add, walk,
      hg.move]
    linear_combination F.c (F.exit (b N) (walk F.move d b N)) * ih +
      Complex.exp ((∑ j ∈ Finset.range N, sgn (b j) *
        F.p (F.exit (!b j) (walk F.move d b j)) : ℝ) * Complex.I) * g d *
        F.ν_move (b N) (walk F.move d b N)

variable (F)

/-- The part of the surface that is closed under the moves. -/
def restrict (P : D → Prop) (h1 : ∀ d, P d → P (F.rot d)) (h2 : ∀ d, P d → P (F.cross d)) :
    FlatLink {d // P d} where
  rot d := ⟨F.rot d, h1 _ d.2⟩
  cross d := ⟨F.cross d, h2 _ d.2⟩
  p d := F.p d
  r d := F.r d
  ν d := F.ν d
  rot_rot_rot d := Subtype.ext (F.rot_rot_rot d)
  rot_ne d h := F.rot_ne d (congrArg Subtype.val h)
  cross_cross d := Subtype.ext (F.cross_cross d)
  cross_ne d h := F.cross_ne d (congrArg Subtype.val h)
  p_pos d := F.p_pos d
  p_sum d := F.p_sum d
  r_pos d := F.r_pos d
  r_cross d := F.r_cross d
  ν_norm d := F.ν_norm d
  ν_rot d := F.ν_rot d
  closed d := F.closed d
  angle e := by
    rw [minimalPeriod_eq_of_injective (g := F.around) Subtype.val_injective (fun _ => rfl) e,
      ← F.sum_angle e]
    refine Finset.sum_congr rfl fun j _ => congrArg F.p ?_
    exact (Function.Semiconj.iterate_right (f := Subtype.val) (ga := fun e : {d // P d} =>
      (⟨F.rot (F.cross (F.rot e)), h1 _ (h2 _ (h1 _ e.2))⟩ : {d // P d})) (gb := F.around)
      (fun _ => rfl) j) e

/-- **The rotational holonomy of a closed normal curve is trivial.** -/
theorem rotation_trivial [Finite D] {d : D} {b : ℕ → Bool} {N : ℕ}
    (hc : walk F.move d b N = d) : Complex.exp ((∑ j ∈ Finset.range N,
      sgn (b j) * F.p (F.exit (!b j) (walk F.move d b j)) : ℝ) * Complex.I) = 1 := by
  let P : D → Prop := fun e => ∃ W, Reach F.move (fun _ _ => 0) d e W
  have hP : ∀ b e, P (F.move b e) → P e := fun b e ⟨W, h⟩ => by
    obtain ⟨V, hV⟩ := Reach.back F.move_injective
      ((Reach.refl (a := F.move) (f := fun _ _ => 0) (d := e)).step b)
    exact ⟨_, h.trans hV⟩
  have h1 : ∀ e, P e → P (F.rot e) := fun e ⟨W, h⟩ => hP true _ ⟨_, h.step false⟩
  have h2 : ∀ e, P e → P (F.cross e) := fun e h => by
    obtain ⟨W, h⟩ := h1 _ (h1 _ h)
    have := h.step true
    simp only [move, exit, if_true, F.rot_rot_rot] at this
    exact ⟨_, this⟩
  let G := F.restrict P h1 h2
  have hm : ∀ b (e : {e // P e}), (G.move b e).1 = F.move b e := fun b e => by cases b <;> rfl
  have he : ∀ b (e : {e // P e}), (G.exit b e).1 = F.exit b e := fun b e => by cases b <;> rfl
  let d' : {e // P e} := ⟨d, 0, .refl⟩
  have hw : ∀ j, (walk G.move d' b j).1 = walk F.move d b j := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih => rw [walk, walk, hm, ih]
  haveI : Nonempty {e // P e} := ⟨d'⟩
  obtain ⟨g, g0, hg⟩ := G.exists_parallel
  have hn : ∀ e W, Reach F.move (fun _ _ => 0) d e W → ∀ h : P e, ‖g ⟨e, h⟩‖ = ‖g d'‖ := by
    intro e W h
    induction h with
    | refl => exact fun _ => rfl
    | @step e W b h ih =>
      intro h'
      have : (⟨F.move b e, h'⟩ : {e // P e}) = G.move b ⟨e, _, h⟩ :=
        Subtype.ext (hm b ⟨e, _, h⟩).symm
      rw [this, hg.move, norm_mul, G.c_norm, one_mul, ih]
  have hd : g d' ≠ 0 := fun h => g0 (by
    ext ⟨e, W, he⟩
    rw [Pi.zero_apply, ← norm_eq_zero, hn e W he, h, norm_zero])
  have k := hg.along d' b N
  have hc' : walk G.move d' b N = d' := Subtype.ext ((hw N).trans hc)
  rw [hc'] at k
  have hs : ∀ j, G.p (G.exit (!b j) (walk G.move d' b j)) =
      F.p (F.exit (!b j) (walk F.move d b j)) := fun j =>
    congrArg F.p ((he _ _).trans (congrArg _ (hw j)))
  simp only [hs] at k
  have hν := G.ν_ne d'
  exact mul_left_cancel₀ (mul_ne_zero hν hd) (by linear_combination k)

end FlatLink

end QOU.HyperbolicVolume.Angled
