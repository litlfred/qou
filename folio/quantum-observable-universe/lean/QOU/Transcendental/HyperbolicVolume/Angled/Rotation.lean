import QOU.Transcendental.HyperbolicVolume.Angled.ExistsParallel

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

/-- **The rotational holonomy of a closed normal curve is trivial.** -/
theorem FlatLink.rotation_trivial {D : Type*} (F : FlatLink D) [Finite D] {d : D} {b : ℕ → Bool}
    {N : ℕ} (hc : walk F.move d b N = d) : Complex.exp ((∑ j ∈ Finset.range N,
      sgn (b j) * F.p (F.exit (!b j) (walk F.move d b j)) : ℝ) * Complex.I) = 1 := by
  let P : D → Prop := fun e => ∃ W : ℂ, Reach F.move (fun _ _ => 0) d e W
  have hP : ∀ b e, P (F.move b e) → P e := fun b e ⟨W, h⟩ => by
    obtain ⟨V, hV⟩ := Reach.back F.move_injective
      ((Reach.refl (a := F.move) (f := fun _ _ => (0 : ℂ)) (d := e)).step b)
    exact ⟨_, h.trans hV⟩
  have h1 : ∀ e, P e → P (F.rot e) := fun e ⟨W, h⟩ => hP true _ ⟨_, h.step false⟩
  have h2 : ∀ e, P e → P (F.cross e) := fun e h => by
    obtain ⟨W, h⟩ := h1 _ (h1 _ h)
    have := h.step true
    simp only [Sides.move, Sides.exit, if_true, F.rot_rot_rot] at this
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
  have hn : ∀ (e : D) (W : ℂ), Reach F.move (fun _ _ => 0) d e W → ∀ h : P e,
      Reach G.move (fun _ _ => (0 : ℂ)) d' ⟨e, h⟩ W := by
    intro e W h
    induction h with
    | refl => exact fun _ => .refl
    | @step e W b h ih =>
      intro h'
      have : (⟨F.move b e, h'⟩ : {e // P e}) = G.move b ⟨e, _, h⟩ :=
        Subtype.ext (hm b ⟨e, _, h⟩).symm
      rw [this]
      exact (ih ⟨_, h⟩).step b
  have hd : g d' ≠ 0 := fun h => g0 (by
    ext ⟨e, W, he⟩
    exact hg.eq_zero (hn e W he _) h)
  have k := LinkFrame.rotation_trivial hg hd (b := b) (N := N) (Subtype.ext ((hw N).trans hc))
  have k' := congrArg Units.val k
  rw [Units.coe_prod, Units.val_one] at k'
  rw [← k', Complex.ofReal_sum, Finset.sum_mul, Complex.exp_sum]
  refine Finset.prod_congr rfl fun j _ => ?_
  have e1 : (G.E (G.exit (!b j) (walk G.move d' b j)) : ℂ) =
      Complex.exp (F.p (F.exit (!b j) (walk F.move d b j)) * Complex.I) := by
    rw [G.E_eq, ← hw j, ← he]
    rfl
  rw [Units.val_zpow_eq_zpow_val, e1, ← Complex.exp_int_mul]
  push_cast
  ring_nf

end QOU.HyperbolicVolume.Angled
