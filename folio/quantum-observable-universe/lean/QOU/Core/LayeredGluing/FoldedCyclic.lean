import QOU.Core.LayeredGluing.FlatLayers
import QOU.Core.LayeredGluing.FoldedBend
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Tactic.Positivity

/-!
# The word of a 2-bridge link as a cyclic word with one fold

The two folds of the layered triangulation of a 2-bridge link have the same number, a quarter turn `h`. So the layers in a row have the same angles as
the layers of a cyclic word with one more layer, if this layer `0` has the number `h` (`foldAngle_eq`). The angles of the layer `0` are `0`, `y` and
`2 h - y`, so its volume is zero.

If the word has both letters, then some numbers give positive angles to all other layers (`exists_pos_foldAngle`). Let `k` be a layer between two
different letters of a word of length `n + 1`. The numbers `h - δ (i (n + 1 - k))²` for `i ≤ k` and `h - δ ((n + 1 - i) k)²` for `i ≥ k` are strictly
concave away from `k`, and for small `δ` they differ little from each other.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

/-- **The layers in a row have the angles of a cyclic word** with one more layer, whose number is the quarter turn. -/
theorem foldAngle_eq {R : Type*} [CommRing R] {m : ℕ} (w : Fin (m + 1) → Bool) {h : R} {W : Fin (m + 1) → R} (hW : W 0 = h) (i : Fin m) :
    foldAngle w h (fun i => W i.succ) i = layerAngle (finRotate (m + 1)) w (h + h) W i.succ := by
  have e0 : (finRotate (m + 1)).symm i.succ = i.castSucc := by
    rw [Equiv.symm_apply_eq, finRotate_succ_apply, Fin.coeSucc_eq_succ]
  have e1 : letterAt w i = w i.castSucc := by rw [letterAt, dif_pos (by omega)]; rfl
  have e2 : letterAt w (i + 1) = w i.succ := by rw [letterAt, dif_pos (by omega)]; rfl
  have e3 : ∀ j : Fin (m + 1), bends h (fun i => W i.succ) j = W j := fun j => by
    refine Fin.cases ?_ (fun j => ?_) j
    · exact hW.symm
    · show (if hn : (j : ℕ) < m then W (Fin.succ ⟨j, hn⟩) else h) = _
      rw [dif_pos j.2]
  have e4 : bends h (fun i => W i.succ) (i + 2) = W (finRotate (m + 1) i.succ) := by
    show (if hn : (i : ℕ) + 1 < m then W (Fin.succ ⟨i + 1, hn⟩) else h) = _
    split_ifs with hn
    · congr 1
      rw [show i.succ = ⟨i + 1, by omega⟩ from rfl, finRotate_of_lt hn]
      rfl
    · rw [show i.succ = Fin.last m from Fin.ext (by simp; omega), finRotate_last, hW]
  rw [layerAngle, foldAngle, e0, e1, e2, e4, ← e3 i.castSucc, ← e3 i.succ]
  rfl

/-- **Positive angles for a 2-bridge word with two different letters**, for a quarter turn that is a large multiple of `δ`. -/
theorem exists_pos_foldAngle {n : ℕ} {w : Fin (n + 1) → Bool} {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {δ h : R} (hδ : 0 < δ)
    (hh : h = (2 * (n + 1) ^ 4 + 1) * δ) {k : Fin (n + 1)} (hk0 : k ≠ 0) (hk : w ((finRotate (n + 1)).symm k) ≠ w k) :
    ∃ U : Fin (n + 1) → R, U 0 = h ∧ (∀ i, i ≠ 0 → ∀ j, 0 < layerAngle (finRotate (n + 1)) w (h + h) U i j) ∧
      ∀ i j, 0 ≤ layerAngle (finRotate (n + 1)) w (h + h) U i j := by
  let N : R := n + 1
  let f : ℕ → R := fun i => if i ≤ k.1 then (i * (N - k.1)) ^ 2 else ((N - i) * k.1) ^ 2
  have hN : 0 < N := by positivity
  have hcast : ∀ i : ℕ, i ≤ n + 1 → (i : R) ≤ N := fun i hi => by
    show (i : R) ≤ n + 1
    exact_mod_cast hi
  have hkN : (k.1 : R) + 1 ≤ N := by exact_mod_cast hcast _ k.2
  have hk1 : (1 : R) ≤ k.1 := by exact_mod_cast Nat.one_le_iff_ne_zero.2 fun e => hk0 (Fin.ext e)
  have hle : ∀ i, i ≤ k.1 → f i = (i * (N - k.1)) ^ 2 := fun i hi => if_pos hi
  have hge : ∀ i, k.1 ≤ i → f i = ((N - i) * k.1) ^ 2 := fun i hi => by
    rcases hi.eq_or_lt with e | e
    · rw [hle i e.ge, ← e]; ring
    · exact if_neg (not_le.2 e)
  have f0 : f 0 = 0 := by rw [hle 0 (Nat.zero_le _)]; simp
  have fN : f (n + 1) = 0 := by rw [hge _ k.2.le]; simp [N]
  have hf0 : ∀ i, 0 ≤ f i := fun i => by simp only [f]; split_ifs <;> positivity
  have hf1 : ∀ i, i ≤ n + 1 → f i ≤ N ^ 4 := fun i hi => by
    have hi' : (i : R) ≤ N := hcast i hi
    have hi0 : (0 : R) ≤ i := Nat.cast_nonneg _
    have key : ∀ x y : R, 0 ≤ x → x ≤ N → 0 ≤ y → y ≤ N → (x * y) ^ 2 ≤ N ^ 4 := fun x y a b c d => by
      calc (x * y) ^ 2 ≤ (N * N) ^ 2 := pow_le_pow_left₀ (mul_nonneg a c) (mul_le_mul b d c hN.le) 2
        _ = N ^ 4 := by ring
    simp only [f]
    split_ifs
    · exact key _ _ hi0 hi' (by linarith) (by linarith)
    · exact key _ _ (by linarith) (by linarith) (by linarith) (by linarith)
  have hfpos : ∀ i, 1 ≤ i → i ≤ n → 0 < f i := fun i h1 h2 => by
    have h1' : (1 : R) ≤ i := by exact_mod_cast h1
    have h2' : (i : R) + 1 ≤ N := by exact_mod_cast hcast _ (Nat.succ_le_succ h2)
    simp only [f]
    split_ifs
    · exact pow_pos (mul_pos (by linarith) (by linarith)) 2
    · exact pow_pos (mul_pos (by linarith) (by linarith)) 2
  -- the numbers are concave away from `k`
  have hconc : ∀ i, i + 1 ≠ k.1 → 2 * f (i + 1) < f i + f (i + 2) := fun i hi => by
    rcases lt_or_gt_of_ne hi with e | e
    · rw [hle i (by omega), hle (i + 1) e.le, hle (i + 2) (by omega)]
      have : 0 < (N - k.1) ^ 2 := pow_pos (by linarith) 2
      push_cast; linarith
    · rw [hge i (by omega), hge (i + 1) e.le, hge (i + 2) (by omega)]
      have : 0 < (k.1 : R) ^ 2 := pow_pos (by linarith) 2
      push_cast; linarith
  let U : Fin (n + 1) → R := fun i => h - δ * f i
  have hU0 : U 0 = h := by show h - δ * f 0 = h; rw [f0]; ring
  have hUn : ∀ i : Fin n, U (finRotate (n + 1) i.succ) = h - δ * f (i + 2) := fun i => by
    by_cases hn : i.1 + 1 < n
    · rw [show i.succ = ⟨i + 1, by omega⟩ from rfl, finRotate_of_lt hn]
    · rw [show i.succ = Fin.last n from Fin.ext (by simp; omega), finRotate_last, hU0, show i.1 + 2 = n + 1 by omega, fN]; ring
  have hUp : ∀ i : Fin n, (finRotate (n + 1)).symm i.succ = i.castSucc := fun i => by
    rw [Equiv.symm_apply_eq, finRotate_succ_apply, Fin.coeSucc_eq_succ]
  have pos : ∀ x : R, 0 < x → 0 < δ * x := fun x => mul_pos hδ
  have hpos : ∀ i, i ≠ 0 → ∀ j, 0 < layerAngle (finRotate (n + 1)) w (h + h) U i j := fun i hi => by
    obtain ⟨i, rfl⟩ := Fin.exists_succ_eq.2 hi
    obtain ⟨e0, e1, e2⟩ := layerAngle_eq (σ := finRotate (n + 1)) (w := w) (h + h) U i.succ
    have a0 := hf0 i; have a1 := hf1 i (by omega)
    have b0 := hfpos (i + 1) (by omega) (by omega); have b1 := hf1 (i + 1) (by omega)
    have c0 := hf0 (i + 2); have c1 := hf1 (i + 2) (by omega)
    have hc := hconc i
    have hne : i.1 + 1 = k.1 → w i.castSucc ≠ w i.succ := fun e => by
      rw [← hUp, show i.succ = k from Fin.ext e]; exact hk
    rw [hUn, hUp] at e1 e2
    have u0 : U i.castSucc = h - δ * f i := rfl
    have u1 : U i.succ = h - δ * f (i + 1) := rfl
    rw [u0, u1] at e1 e2
    rw [u1] at e0
    have hh' : h = (2 * N ^ 4 + 1) * δ := hh
    generalize f i = a at *
    generalize f (i + 1) = b at *
    generalize f (i + 2) = c at *
    have h12 : 0 < layerAngle (finRotate (n + 1)) w (h + h) U i.succ 1 ∧ 0 < layerAngle (finRotate (n + 1)) w (h + h) U i.succ 2 := by
      rw [e1, e2, hh']
      cases hp : w i.castSucc <;> cases hq : w i.succ <;> simp only [slopeTerm, cond_true, cond_false]
      · have := hc fun e => hne e (hp.trans hq.symm)
        constructor
        · refine (pos (a + c - 2 * b) (by linarith)).trans_eq (by ring)
        · refine (pos (2 * (2 * N ^ 4 + 1) - a - c) (by linarith)).trans_eq (by ring)
      · constructor
        · refine (pos (2 * N ^ 4 + 1 - b + a - c) (by linarith)).trans_eq (by ring)
        · refine (pos (2 * N ^ 4 + 1 - b - a + c) (by linarith)).trans_eq (by ring)
      · constructor
        · refine (pos (2 * N ^ 4 + 1 - b - a + c) (by linarith)).trans_eq (by ring)
        · refine (pos (2 * N ^ 4 + 1 - b + a - c) (by linarith)).trans_eq (by ring)
      · have := hc fun e => hne e (hp.trans hq.symm)
        constructor
        · refine (pos (2 * (2 * N ^ 4 + 1) - a - c) (by linarith)).trans_eq (by ring)
        · refine (pos (a + c - 2 * b) (by linarith)).trans_eq (by ring)
    intro j
    fin_cases j
    · exact (pos (2 * b) (by linarith)).trans_eq (Eq.trans (by ring) e0.symm)
    · exact h12.1
    · exact h12.2
  refine ⟨U, hU0, hpos, fun i => ?_⟩
  by_cases hi : i = 0
  · subst hi
    have hb : ∀ i, i ≠ 0 → 0 < U i ∧ 2 * U i < h + h := fun i hi => by
      obtain ⟨a, b, c⟩ := layerAngle_eq (σ := finRotate (n + 1)) (w := w) (h + h) U i
      have := hpos i hi 0; have := hpos i hi 1; have := hpos i hi 2
      constructor <;> linarith
    have hfix : finRotate (n + 1) 0 ≠ 0 := fun e => by
      have h1 := finRotate_succ_apply (n := n) 0
      rw [e, zero_add] at h1
      have h2 := k.2
      rcases n with _ | n
      · exact hk0 (Fin.ext (by omega))
      · exact Fin.zero_ne_one h1
    obtain ⟨a, b⟩ := fold_pos (w := w) (show 2 * U 0 = h + h by rw [hU0]; ring) (hb _ hfix) (hb _ fun e => hfix (by rw [Equiv.symm_apply_eq] at e; exact e.symm))
    intro j
    fin_cases j
    · show 0 ≤ h + h - 2 * U 0
      rw [hU0]; exact (show h + h - 2 * h = 0 by ring).ge
    · exact a.le
    · exact b.le
  · exact fun j => (hpos i hi j).le

end QOU.Core.LayeredGluing
