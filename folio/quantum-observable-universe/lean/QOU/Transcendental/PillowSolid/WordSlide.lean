import QOU.Transcendental.PillowSolid.CornerPath
import QOU.Transcendental.SimplexGluing.BridgeIsotopy
import QOU.Transcendental.SimplexGluing.WordDrawing

/-!
# The drawn link of a word with straight edges

`Word.slideLink` is the link of a word drawn in the pillowcase times `[0, 1]` with the paths of `slideStrand` in place of the round half turns.

* `Word.exists_link_slide`: a homeomorphism of the bridge space takes `Word.drawnLink` to `Word.slideLink`, for any choice of the half twists.

Archimedean step: T3 `Word.exists_link_slide`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.OctahedralGluing.Word

open QOU.Core.SimplexGluing

variable {n : ℕ}

/-- **The link of a word with straight edges.** -/
def slideLink (w : Word n) : Set (Bridge ℝ 0 1 w.cupSlope.1 w.cupSlope.2) :=
  {y | ∃ (i : Fin (n + 1)) (j : Fin 4) (x : Under fun _ : Pillowcase ℝ => (1 : ℝ)),
    (i.val : ℝ) ≤ (n + 1) * x.1.2 ∧ (n + 1) * x.1.2 ≤ i.val + 1 ∧
      x.1.1 = slideStrand (w.letter i) (4 * i.val + 1) ((n + 1) * x.1.2 - i.val) j ∧ Quotient.mk _ x = y}

/-- **The drawn link can be moved to straight edges.** -/
theorem exists_link_slide (w : Word n) {Ψ : Bool → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ} (hΨ : HalfTwists Ψ) :
    ∃ e : Bridge ℝ 0 1 w.cupSlope.1 w.cupSlope.2 ≃ₜ Bridge ℝ 0 1 w.cupSlope.1 w.cupSlope.2, e '' w.drawnLink Ψ = w.slideLink := by
  choose Θ c1 c2 h1 h2 using fun i : ℕ => exists_corner_slide hΨ (w.letter (Fin.ofNat (n + 1) i)) (show (0 : ℝ) < 4 * i + 1 by positivity)
  -- one isotopy after the other
  let G : ℕ → ℝ → Pillowcase ℝ ≃ Pillowcase ℝ := fun m t => Nat.rec (Equiv.refl _) (fun i e => e.trans (Θ i (t - i))) m
  have Gs : ∀ (m : ℕ) (t : ℝ), G (m + 1) t = (G m t).trans (Θ m (t - m)) := fun _ _ => rfl
  have cG : ∀ m, Continuous (fun p : ℝ × Pillowcase ℝ => G m p.1 p.2) ∧ Continuous (fun p : ℝ × Pillowcase ℝ => (G m p.1).symm p.2) := by
    intro m
    induction m with
    | zero => exact ⟨continuous_snd, continuous_snd⟩
    | succ m ih =>
      have ct : Continuous fun p : ℝ × Pillowcase ℝ => p.1 - (m : ℝ) := continuous_fst.sub continuous_const
      exact ⟨(c1 m).comp (ct.prodMk ih.1), ih.2.comp (continuous_fst.prodMk ((c2 m).comp (ct.prodMk continuous_snd)))⟩
  have G0 : ∀ (m : ℕ) (t : ℝ), (t ≤ 0 ∨ (m : ℝ) ≤ t) → G m t = Equiv.refl _ := by
    intro m
    induction m with
    | zero => intro t _; rfl
    | succ m ih =>
      intro t ht
      push_cast at ht
      rw [Gs, ih t (ht.imp_right fun h => by linarith), h1 m _ (ht.imp (fun h => by have := Nat.cast_nonneg (α := ℝ) m; linarith) fun h => by linarith)]
      rfl
  have Gi : ∀ (m i : ℕ), i < m → ∀ t : ℝ, i ≤ t → t ≤ i + 1 → G m t = Θ i (t - i) := by
    intro m i hi
    induction m, hi using Nat.le_induction with
    | base =>
      intro t t0 t1
      rw [Gs, G0 i t (.inr t0)]; rfl
    | succ m hm ih =>
      intro t t0 t1
      have : ((i + 1 : ℕ) : ℝ) ≤ m := Nat.cast_le.2 hm
      push_cast at this
      rw [Gs, ih t t0 t1, h1 m _ (.inl (by linarith))]; rfl
  have n0 : (0 : ℝ) < n + 1 := by positivity
  have ct : Continuous fun a : ℝ × Pillowcase ℝ => ((n : ℝ) + 1) * a.1 := continuous_const.mul continuous_fst
  obtain ⟨e, ce, ce', he⟩ := exists_bridge_isotopy (fun s => G (n + 1) ((n + 1) * s))
    ((cG (n + 1)).1.comp (ct.prodMk continuous_snd)) ((cG (n + 1)).2.comp (ct.prodMk continuous_snd))
    (j := (0, 1)) (j' := (0, 1)) (k := w.cupSlope) (k' := w.cupSlope)
    (fun z z' => by
      have e : G (n + 1) (((n : ℝ) + 1) * 0) = Equiv.refl _ := G0 (n + 1) _ (.inl (mul_zero _).le)
      dsimp only
      rw [e]; rfl)
    (fun z z' => by
      have e : G (n + 1) (((n : ℝ) + 1) * 1) = Equiv.refl _ := G0 (n + 1) _ (.inr (by push_cast; rw [mul_one]))
      dsimp only
      rw [e]; rfl)
  refine ⟨⟨e, ce, ce'⟩, ?_⟩
  have key : ∀ (i : Fin (n + 1)) (t : ℝ), (i.val : ℝ) ≤ t → t ≤ i.val + 1 → ∀ z,
      (∃ q, G (n + 1) t (Ψ (w.letter i) (t - i.val) (strandCorner q)) = z) ↔ ∃ j, slideStrand (w.letter i) (4 * i.val + 1) (t - i.val) j = z := by
    intro i t t0 t1 z
    have := h2 i.val (t - i.val) ⟨by linarith, by linarith⟩ z
    rw [show Fin.ofNat (n + 1) i.val = i from Fin.ext (Nat.mod_eq_of_lt i.isLt)] at this
    rw [Gi (n + 1) i.val i.isLt t t0 t1]
    exact this
  ext y
  constructor
  · rintro ⟨_, ⟨i, q, x, h0, h1, hx, rfl⟩, rfl⟩
    obtain ⟨j, hj⟩ := (key i _ h0 h1 _).1 ⟨q, rfl⟩
    refine ⟨i, j, underMap (fun s => G (n + 1) ((n + 1) * s)) x, h0, h1, ?_, (he x).symm⟩
    refine Eq.trans ?_ hj.symm
    change G (n + 1) ((n + 1) * x.1.2) x.1.1 = _
    rw [hx]
  · rintro ⟨i, j, x, h0, h1, hx, rfl⟩
    obtain ⟨q, hq⟩ := (key i _ h0 h1 _).2 ⟨j, rfl⟩
    let x' : Under fun _ : Pillowcase ℝ => (1 : ℝ) := ⟨(Ψ (w.letter i) ((n + 1) * x.1.2 - i.val) (strandCorner q), x.1.2), x.2⟩
    refine ⟨Quotient.mk _ x', ⟨i, q, x', h0, h1, rfl, rfl⟩, (he x').trans (congrArg _ (Subtype.ext (Prod.ext ?_ rfl)))⟩
    exact hq.trans hx.symm

end QOU.Core.OctahedralGluing.Word
