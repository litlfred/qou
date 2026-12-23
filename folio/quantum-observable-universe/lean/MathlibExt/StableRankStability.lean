import Mathlib.RingTheory.LocalRing.Basic
import MathlibExt.GeneralLinearStability
import MathlibExt.SplitFrames

/-!
# Homological stability for `GL_n` over a ring of finite stable rank

* `KTheory.homologyMap_levelGL_bijective_of_stableRange`: if `R` has stable range `s ≥ 1` then
  `H_q(GL_n(R); k) → H_q(GL_{n+1}(R); k)` is bijective for `n ≥ 2 q + s + 1`, for every
  commutative ring `k`.  The ring `R` need not be commutative.
* `KTheory.homologyMap_levelGL_stableGL_bijective_of_stableRange`: the same for `GL_n → GL`.
* `stableRange_one_of_isLocalRing`: local rings, so also division rings, have stable range `1`.

Dedekind domains are treated in `MathlibExt.DedekindStability`.

Stability for rings of finite stable rank, with a bound of the same slope, is due to W. van der
Kallen, *Homology stability for linear groups*, Invent. Math. 60 (1980).
-/

open UnimodularPair OrderedClique

/-! ### Examples of stable range -/

theorem StableRange.one_of_right_inv {R : Type*} [Ring R]
    (h : ∀ a b : R, a + b = 1 → (∃ c, a * c = 1) ∨ ∃ c, b * c = 1) : StableRange 1 R := by
  rintro x y ⟨r, r₀, hr⟩
  rw [Fin.sum_univ_one] at hr
  rcases h _ _ hr with ⟨c, hc⟩ | ⟨c, hc⟩
  · refine ⟨fun _ => 0, fun _ => r 0 * c, ?_⟩
    rw [Fin.sum_univ_one, mul_zero, add_zero, ← mul_assoc, hc]
  · refine ⟨fun _ => r₀ * c * (1 - x 0), fun _ => 1, ?_⟩
    rw [Fin.sum_univ_one, ← mul_assoc, ← mul_assoc, hc]
    noncomm_ring

theorem stableRange_one_of_isLocalRing (R : Type*) [Ring R] [IsLocalRing R] : StableRange 1 R :=
  .one_of_right_inv fun _ _ h => (IsLocalRing.isUnit_or_isUnit_of_add_one h).imp
    (fun h => h.exists_right_inv) fun h => h.exists_right_inv

namespace KTheory

universe u

variable {R : Type u} [Ring R]

theorem hasFrame_level {l N : ℕ} (h : l ≤ N) : HasFrame (levelVec R N) (levelForm R N) l := by
  refine ⟨fun i => (stdPair R i).1, fun i => (stdPair R i).2, fun i => (stdPair_mem (by omega)).1,
    fun i => (stdPair_mem (by omega)).2.1, fun i j => ?_⟩
  split_ifs with hij
  · subst hij; exact stdPair_unimodular _
  · exact (stdPair_orth fun h => hij (Fin.ext h)).1

variable [DecidableEq R] (k : Type u) [CommRing k]

/-- **Homological stability for `GL_n(R)`** over a ring of stable range `s ≥ 1`:
`H_q(GL_n(R); k) → H_q(GL_{n+1}(R); k)` is bijective for `n ≥ 2 q + s + 1`. -/
theorem homologyMap_levelGL_bijective_of_stableRange {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R)
    {q n : ℕ} (hn : 2 * q + s + 1 ≤ n) : Function.Bijective
      (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ n))) q) := by
  haveI : ∀ N, DecidableEq ((frames R).G N) := fun N => decidableEqLevelGL N
  have key := (frames R).homologyMap_bijective k (fun q => 2 * q + s + 1) ?_ ?_ ?_ q n hn
  · exact key
  · intro q
    change 2 * q + s + 1 + 2 ≤ 2 * (q + 1) + s + 1
    omega
  · intro q n l _ hn hl
    have hn : 2 * q + s + 1 ≤ n := hn
    exact acyclic_pairs_of_stableRange k hs hR (hasFrame_level (by omega))
  · intro q n l hq hn hl σ hl'
    have hn : 2 * q + s + 1 ≤ n := hn
    obtain ⟨g, hg, hgσ⟩ := exists_swaps_map_eq_of_stableRange hs hR l
      (hasFrame_level (by omega)) ((frames R).std_mem hl') σ.2
    exact ⟨⟨g, swaps_le_levelGL _ hg⟩, Subtype.ext hgσ⟩

/-- The same for `GL_m(R) → GL_n(R)`, `m ≤ n`. -/
theorem homologyMap_levelGL_bijective_of_stableRange_of_le {s : ℕ} (hs : 1 ≤ s)
    (hR : StableRange s R) {q m n : ℕ} (hm : 2 * q + s + 1 ≤ m) (hmn : m ≤ n) :
    Function.Bijective (homologyMap k (Subgroup.inclusion (levelGL_mono R hmn)) q) :=
  bijective_of_steps k (fun _ hn => homologyMap_levelGL_bijective_of_stableRange k hs hR hn) hm hmn

/-- `H_q(GL_n(R); k) → H_q(GL(R); k)` is bijective for `n ≥ 2 q + s + 1`. -/
theorem homologyMap_levelGL_stableGL_bijective_of_stableRange {s : ℕ} (hs : 1 ≤ s)
    (hR : StableRange s R) {q n : ℕ} (hn : 2 * q + s + 1 ≤ n) :
    Function.Bijective (homologyMap k (Subgroup.inclusion (levelGL_le_stableGL R n)) q) :=
  stableGL_bijective_of_steps k
    (fun _ hn => homologyMap_levelGL_bijective_of_stableRange k hs hR hn) hn

end KTheory
