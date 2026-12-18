import MathlibExt.Electrical.Pushforward

/-!
# Free and wired exhaustions of an infinite network, and their limits as Dedekind cuts

An *infinite network* is a symmetric nonnegative conductance function on an arbitrary vertex type
`W`. An *exhaustion* is an increasing sequence of finite vertex sets `F n` such that every edge
leaving `F n` lands in `F (n+1)` (balls in a locally finite graph, or the first `n` levels of a
graded graph such as a Bratteli diagram, are exhaustions).

* The **free** level `free n` is the subnetwork induced on `F n`.
* The **wired** level `wired n` is the network on `F n ∪ {∞}` obtained by identifying every vertex
  outside `F n` with one vertex `∞` (`none`); the conductance from `x` to `∞` is the total
  conductance from `x` out of `F n`.

## Results

* `free_step`: `R^F_{n+1}(a,b) ≤ R^F_n(a,b)` (embedding, `effRes_embed_le`).
* `wired_step`: `R^W_n(a,b) ≤ R^W_{n+1}(a,b)` (shorting, `effRes_map_le`).
* `wired_le_free`: `R^W_n(a,b) ≤ R^F_n(a,b)`.
* `wired_le_free_all`: `R^W_n(a,b) ≤ R^F_m(a,b)` for all `n, m`.
* Over `ℚ`: the two limits are **exact Dedekind cuts** `cutUp` (wired, from below) and
  `cutDown` (free, from above), with `cutUp ⊆ cutDown`, i.e. `R^W_∞ ≤ R^F_∞`. These are sets of
  rationals defined by quantifiers over `ℕ`; no real number is used.

Whether `R^W_∞ = R^F_∞` is the free-versus-wired question; on a network of bounded degree it is
equivalent to the absence of non-constant harmonic functions of finite Dirichlet energy
(Lyons–Peres, Ch. 9, §9.1; Soardi, Ch. III). That infinite-dimensional statement is not
formalised here; the finite-level gap `R^F_n − R^W_n ≥ 0` is what these files control.

## References

* Lyons–Peres, *Probability on Trees and Networks*, CUP 2016, §2.5 (free and wired effective
  resistance), §9.1–9.3 (free and wired currents; `HD`).
* P. M. Soardi, *Potential Theory on Infinite Networks*, Lecture Notes in Math. 1590, Springer,
  1994, Ch. III.
* R. Dedekind, *Stetigkeit und irrationale Zahlen*, Vieweg, Braunschweig, 1872.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {W : Type*} [DecidableEq W]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A network on an arbitrary (possibly infinite) vertex type. -/
structure InfNetwork (W K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  c : W → W → K
  symm : ∀ x y, c x y = c y x
  nonneg : ∀ x y, 0 ≤ c x y

/-- An exhaustion by finite sets, each containing every neighbour of the previous one. -/
structure Exhaustion (G : InfNetwork W K) where
  F : ℕ → Finset W
  mono : ∀ n, F n ⊆ F (n + 1)
  nbr : ∀ n, ∀ x ∈ F n, ∀ y, G.c x y ≠ 0 → y ∈ F (n + 1)

namespace Exhaustion

variable {G : InfNetwork W K} (E : Exhaustion G)

theorem mono_le {m n : ℕ} (h : m ≤ n) : E.F m ⊆ E.F n := by
  induction h with
  | refl => exact Finset.Subset.refl _
  | step _ ih => exact ih.trans (E.mono _)

/-- The free level: the subnetwork induced on `F n`. -/
def free (n : ℕ) : Network (E.F n) K where
  c a b := if a = b then 0 else G.c a b
  symm a b := by
    by_cases h : a = b
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h), G.symm]
  nonneg a b := by split_ifs <;> simp [G.nonneg]

/-- The wired conductances on `F n ∪ {∞}`. -/
def wiredC (n : ℕ) : Option (E.F n) → Option (E.F n) → K
  | some a, some b => if a = b then 0 else G.c a b
  | some a, none => ∑ y : E.F (n + 1), if (y : W) ∉ E.F n then G.c a y else 0
  | none, some b => ∑ y : E.F (n + 1), if (y : W) ∉ E.F n then G.c b y else 0
  | none, none => 0

/-- The wired level: everything outside `F n` identified to one vertex `∞ = none`. -/
def wired (n : ℕ) : Network (Option (E.F n)) K where
  c := E.wiredC n
  symm x y := by
    rcases x with _ | a <;> rcases y with _ | b <;> simp only [wiredC]
    by_cases h : a = b
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h), G.symm]
  nonneg x y := by
    rcases x with _ | a <;> rcases y with _ | b <;> simp only [wiredC] <;>
      first
      | exact le_rfl
      | exact sum_nonneg fun y _ => by split_ifs <;> simp [G.nonneg]
      | (split_ifs <;> simp [G.nonneg])

/-- The inclusion `F n → F (n+1)`. -/
def incl (n : ℕ) (a : E.F n) : E.F (n + 1) := ⟨a, E.mono n a.2⟩

/-- The shorting map `F (n+1) ∪ {∞} → F n ∪ {∞}`. -/
def short (n : ℕ) : Option (E.F (n + 1)) → Option (E.F n)
  | none => none
  | some y => if h : (y : W) ∈ E.F n then some ⟨y, h⟩ else none

/-- **The free step.** -/
theorem free_step (n : ℕ) (hL : (E.free n).Liouville) (hL' : (E.free (n + 1)).Liouville)
    (a b : E.F n) [Nonempty (E.F n)] :
    (E.free (n + 1)).effRes (E.incl n a) (E.incl n b) ≤ (E.free n).effRes a b := by
  refine Network.effRes_embed_le _ _ _ (fun x y h => ?_) (fun x y h => ?_) hL hL' a b
  · exact Subtype.ext (by simpa [incl] using congrArg Subtype.val h)
  · have hxy : (x : W) ≠ y := fun h' => h (Subtype.ext h')
    simp [free, h, hxy, incl]

/-- Outer conductance of a vertex two levels down vanishes. -/
theorem wiredC_out_zero (n : ℕ) (a : E.F (n + 1)) (ha : (a : W) ∈ E.F n) :
    E.wiredC (n + 1) (some a) none = 0 := by
  simp only [wiredC]
  refine sum_eq_zero fun y _ => ?_
  split_ifs with hy <;> first | rfl | (by_contra hne; exact hy (E.nbr n a ha y hne))

theorem sum_attach_eq (n : ℕ) (x : E.F n) (f : E.F (n + 1) → K) :
    ∑ y ∈ (E.F (n + 1)).attach, (if (y : W) = x then f y else 0) = f (E.incl n x) := by
  rw [sum_eq_single (E.incl n x)]
  · simp [incl]
  · intro y _ hy; rw [if_neg]; intro h; exact hy (Subtype.ext h)
  · simp

theorem out_zero (n : ℕ) (w : W) (hw : w ∈ E.F n) :
    ∑ y ∈ (E.F (n + 1 + 1)).attach, (if (y : W) ∈ E.F (n + 1) then 0 else G.c w y) = 0 := by
  refine sum_eq_zero fun y _ => ?_
  split_ifs with hy
  · rfl
  · by_contra hne; exact hy (E.nbr n w hw y hne)

/-- **The wired step.** -/
theorem wired_step (n : ℕ) (hL : (E.wired (n + 1)).Liouville) (hL' : (E.wired n).Liouville)
    (a b : E.F n) :
    (E.wired n).effRes (some a) (some b)
      ≤ (E.wired (n + 1)).effRes (some (E.incl n a)) (some (E.incl n b)) := by
  have hπ : ∀ x : E.F n, E.short n (some (E.incl n x)) = some x := by
    intro x; simp [short, incl, x.2]
  rw [← hπ a, ← hπ b]
  refine Network.effRes_map_le (E.wired (n + 1)) (E.wired n) (E.short n) ?_ hL hL' _ _
  intro u v huv
  simp only [sum_filter, Fintype.sum_option]
  rcases u with _ | x <;> rcases v with _ | z
  · exact absurd rfl huv
  · simp [short, wired, wiredC]
    rw [E.sum_attach_eq n z]
    simp only [incl]
    rw [E.out_zero n z z.2, zero_add]
    simp_rw [E.sum_attach_eq n z]
    refine le_of_eq (sum_congr rfl fun y _ => ?_)
    by_cases hy : (y : W) ∈ E.F n
    · simp [hy]
    · simp only [hy, if_false]
      rw [if_neg, G.symm]
      · simp [incl]
      · intro h; apply hy; rw [h]; exact z.2
  · simp [short, wired, wiredC]
    rw [E.sum_attach_eq n x]
    simp only [incl]
    rw [E.out_zero n x x.2, zero_add]
    refine le_of_eq (sum_congr rfl fun y _ => ?_)
    by_cases hy : (y : W) ∈ E.F n
    · simp [hy]
    · simp only [hy, if_false]
      refine if_neg ?_
      intro h; apply hy; rw [← h]; exact x.2
  · have hxz : x ≠ z := fun h => huv (h ▸ rfl)
    simp [short, wired, wiredC]
    rw [E.sum_attach_eq n x]
    rw [E.sum_attach_eq n z]
    simp [incl]
    try rw [if_neg hxz, if_neg (fun h => hxz (Subtype.ext h))]

/-- A vertex of `F 0`, seen in `F n`. -/
def pt (n : ℕ) {a : W} (ha : a ∈ E.F 0) : E.F n := ⟨a, E.mono_le (Nat.zero_le n) ha⟩

/-- **Wired below free.** -/
theorem wired_le_free (n : ℕ) [Nonempty (E.F n)] (hF : (E.free n).Liouville)
    (hW : (E.wired n).Liouville) (a b : E.F n) :
    (E.wired n).effRes (some a) (some b) ≤ (E.free n).effRes a b := by
  refine Network.effRes_embed_le (E.free n) (E.wired n) some (Option.some_injective _)
    (fun x y h => ?_) hF hW a b
  simp [free, wired, wiredC, h]

variable {a b : W} (ha : a ∈ E.F 0) (hb : b ∈ E.F 0)

/-- The free effective resistance between `a` and `b` at level `n`. -/
noncomputable def RF (n : ℕ) : K := (E.free n).effRes (E.pt n ha) (E.pt n hb)

/-- The wired effective resistance between `a` and `b` at level `n`. -/
noncomputable def RW (n : ℕ) : K := (E.wired n).effRes (some (E.pt n ha)) (some (E.pt n hb))

variable (hF : ∀ n, (E.free n).Liouville) (hW : ∀ n, (E.wired n).Liouville)
include hF hW

theorem RF_antitone : Antitone (E.RF ha hb) := by
  refine antitone_nat_of_succ_le fun n => ?_
  haveI : Nonempty (E.F n) := ⟨E.pt n ha⟩
  have := E.free_step n (hF n) (hF (n + 1)) (E.pt n ha) (E.pt n hb)
  exact this

theorem RW_monotone : Monotone (E.RW ha hb) := by
  refine monotone_nat_of_le_succ fun n => ?_
  exact E.wired_step n (hW (n + 1)) (hW n) (E.pt n ha) (E.pt n hb)

theorem RW_le_RF (n : ℕ) : E.RW ha hb n ≤ E.RF ha hb n := by
  haveI : Nonempty (E.F n) := ⟨E.pt n ha⟩
  exact E.wired_le_free n (hF n) (hW n) _ _

/-- **Every wired level is below every free level.** -/
theorem RW_le_RF_all (n m : ℕ) : E.RW ha hb n ≤ E.RF ha hb m :=
  calc E.RW ha hb n ≤ E.RW ha hb (max n m) := E.RW_monotone ha hb hF hW (le_max_left n m)
    _ ≤ E.RF ha hb (max n m) := E.RW_le_RF ha hb hF hW _
    _ ≤ E.RF ha hb m := E.RF_antitone ha hb hF hW (le_max_right n m)

theorem RW_nonneg (n : ℕ) : 0 ≤ E.RW ha hb n := by
  haveI : Nonempty (E.F n) := ⟨E.pt n ha⟩
  exact (E.wired n).effRes_nonneg (hW n) _ _

end Exhaustion

/-! ## Dedekind cuts in `ℚ` -/

/-- A Dedekind cut, given by its lower set: inhabited, bounded, downward closed, no maximum. -/
def IsCut (L : Set ℚ) : Prop :=
  (∃ q, q ∈ L) ∧ (∃ q, q ∉ L) ∧ (∀ q ∈ L, ∀ p, p < q → p ∈ L) ∧ (∀ q ∈ L, ∃ p ∈ L, q < p)

/-- The limit from below of a sequence of rationals: `{q | ∃ n, q < r n}`. -/
def cutUp (r : ℕ → ℚ) : Set ℚ := {q | ∃ n, q < r n}

/-- The limit from above: `{q | ∃ q' > q, ∀ n, q' ≤ r n}`. -/
def cutDown (r : ℕ → ℚ) : Set ℚ := {q | ∃ q', q < q' ∧ ∀ n, q' ≤ r n}

theorem cutUp_isCut (r : ℕ → ℚ) {B : ℚ} (hB : ∀ n, r n ≤ B) : IsCut (cutUp r) := by
  refine ⟨⟨r 0 - 1, 0, by linarith⟩, ⟨B, fun ⟨n, hn⟩ => by linarith [hB n]⟩,
    fun q ⟨n, hn⟩ p hp => ⟨n, by linarith⟩, fun q ⟨n, hn⟩ => ⟨(q + r n) / 2, ⟨n, by linarith⟩,
      by linarith⟩⟩

theorem cutDown_isCut (r : ℕ → ℚ) {L : ℚ} (hL : ∀ n, L ≤ r n) : IsCut (cutDown r) := by
  refine ⟨⟨L - 1, L, by linarith, hL⟩, ⟨r 0, fun ⟨q', hq, h⟩ => by linarith [h 0]⟩,
    fun q ⟨q', hq, h⟩ p hp => ⟨q', by linarith, h⟩,
    fun q ⟨q', hq, h⟩ => ⟨(q + q') / 2, ⟨q', by linarith, h⟩, by linarith⟩⟩

/-- If every term of `s` is below every term of `t`, the cut from below of `s` lies inside the
cut from above of `t`. -/
theorem cutUp_subset_cutDown {s t : ℕ → ℚ} (h : ∀ n m, s n ≤ t m) : cutUp s ⊆ cutDown t :=
  fun q ⟨n, hn⟩ => ⟨s n, hn, fun m => h n m⟩

/-- For a monotone sequence the cut from below is its supremum: `q` is in it iff `q` is
eventually exceeded. For an antitone sequence the cut from above is its infimum. -/
theorem mem_cutUp_iff_eventually {r : ℕ → ℚ} (hr : Monotone r) (q : ℚ) :
    q ∈ cutUp r ↔ ∃ N, ∀ n ≥ N, q < r n :=
  ⟨fun ⟨N, hN⟩ => ⟨N, fun n hn => lt_of_lt_of_le hN (hr hn)⟩, fun ⟨N, hN⟩ => ⟨N, hN N le_rfl⟩⟩

namespace Exhaustion

variable {W : Type*} [DecidableEq W] {G : InfNetwork W ℚ} (E : Exhaustion G)
variable {a b : W} (ha : a ∈ E.F 0) (hb : b ∈ E.F 0)
variable (hF : ∀ n, (E.free n).Liouville) (hW : ∀ n, (E.wired n).Liouville)

/-- **The wired limit resistance**, as an exact Dedekind cut in `ℚ` (from below). -/
def wiredLimit : Set ℚ := cutUp (E.RW ha hb)

/-- **The free limit resistance**, as an exact Dedekind cut in `ℚ` (from above). -/
def freeLimit : Set ℚ := cutDown (E.RF ha hb)

include hF hW

theorem wiredLimit_isCut : IsCut (E.wiredLimit ha hb) :=
  cutUp_isCut _ (B := E.RF ha hb 0) fun n => E.RW_le_RF_all ha hb hF hW n 0

theorem freeLimit_isCut : IsCut (E.freeLimit ha hb) :=
  cutDown_isCut _ (L := 0) fun n =>
    (E.RW_nonneg ha hb hF hW n).trans (E.RW_le_RF ha hb hF hW n)

/-- **`R^W_∞ ≤ R^F_∞`**, as cuts. -/
theorem wiredLimit_le_freeLimit : E.wiredLimit ha hb ⊆ E.freeLimit ha hb :=
  cutUp_subset_cutDown (E.RW_le_RF_all ha hb hF hW)

end Exhaustion

end MathlibExt.Electrical
