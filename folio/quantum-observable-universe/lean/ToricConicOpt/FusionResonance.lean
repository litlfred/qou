import ToricConicOpt.CollisionBarrier
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith

/-!
# Fusion as a collision between confined states: resonances, branching, Q-values

Owner request (2026-11-28, thread "Derive light-nucleus fusion resonances", not for
paper): set up theoretical calculations for fusion and derive what can be derived,
building on the collision-barrier (tunnelling / local-minimum) layer.

Two parts, both scale-free (no energy unit appears; no measured number appears).

## Part 1: resonances and branching on the abstract collision layer

Built on `QOU.Optimization.CollisionBarrier` (`ToricConicOpt/CollisionBarrier.lean`).
An entrance channel `a`, a compound state `c` and exit channels `b` are confined
states; interior states may be unconfined (tunnelling reading).

* `gap_formation_eq`: **formation excess equals the compound's barrier.** For a
  compound above the entrance, the energy needed to form it is its level
  `h c - h a` plus the gap it must cross to decay back, `gap c a`.  This is
  `allowed_reverse` (detailed balance) turned into an equality.
* `allowed_self`: the elastic channel is always open.
* `allowed_map`, `branch_symm`, `gap_branch_symm`: **branching symmetry.** A map of
  the landscape that preserves moves, height and confinement carries allowed
  transitions to allowed transitions.  If it fixes the compound and swaps two exit
  channels, the two channels open at the same energy and have the same gap.  With
  the ruled p/n-symmetric confinement (reading 3) the mirror channels
  `d + d → ³He + n` and `d + d → t + p` are swapped by such a map, so any branching
  difference has to come from a term outside this layer (Coulomb).

## Part 2: bond-count Q-values

A nucleus is a bond graph; with an attractive additive bond the binding is the bond
count times one bond value `b` (`QOU.MassTheory.NucleusBondValence`).  Three counts:
the production chain `A - 1`, and the ruled T3 cap (proper 3-edge colouring,
`card_le_of_proper_colouring`) `min (A choose 2) (3 ⌊A/2⌋)`.  A reaction's Q-value in
bond units is (bonds of products) − (bonds of reactants).

* `chainQ_eq`: **the chain count gives Q = (number of reactant fragments) − (number of
  product fragments)** whenever mass number is conserved.  So every two-body to
  two-body reaction has chain Q = 0: the production chain cannot produce any fusion
  energy release at all.  The fusion Q-values are entirely non-chain binding.
* `tait_five_gap`, `tait_eight_gap`, `tait_twelve`: under the T3 cap, `A = 5` has no
  more bonds than `⁴He + N`, `A = 8` no more than `2 ⁴He`, and `A = 12` no more than
  `3 ⁴He`.  These are the mass-5 and mass-8 gaps (no bound ⁵He, ⁵Li, ⁸Be) and a
  ¹²C that is only degenerate with three alphas.
* `taitQ_table`: the Q-values, in bond units, of twelve preregistered fuel reactions.

Nothing here fixes the bond value `b` in MeV: that is the open energy map
(bean `qou-91w7`).  Ratios and signs of the Q-values do not need it.
-/

namespace QOU.Optimization.FusionResonance

open Relation QOU.Optimization.CollisionBarrier

section Resonance

variable {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop}

/-- The elastic channel is always open. -/
theorem allowed_self {a : S} (ha : Confined a) (E : ℕ) : Allowed Adj h Confined E a a :=
  ⟨ha, ha, ReflTransGen.refl⟩

/-- **Formation excess equals the compound's barrier.** If the compound `c` lies at
least as high as the entrance `a`, then forming it costs exactly its level above the
entrance plus the gap it must cross to decay back to the entrance. -/
theorem gap_formation_eq (hsymm : ∀ x y, Adj x y → Adj y x) {a c : S}
    (hac : ∃ E, Allowed Adj h Confined E a c) (hca : ∃ E, Allowed Adj h Confined E c a)
    (hle : h a ≤ h c) :
    gap a c hac = (h c - h a) + gap c a hca := by
  have f1 := (allowed_iff_gap_le hac _).2 le_rfl
  have f2 := (allowed_iff_gap_le hca _).2 le_rfl
  have r1 := allowed_reverse hsymm f1
  have r2 := allowed_reverse hsymm f2
  have t1 := allowed_threshold f1
  have t2 := allowed_threshold f2
  have i1 := (allowed_iff_gap_le hca _).1 r1
  have i2 := (allowed_iff_gap_le hac _).1 r2
  omega

/-- A map of the landscape preserving moves, height and confinement. -/
structure LandscapeMap (Adj : S → S → Prop) (h : S → ℕ) (Confined : S → Prop) where
  toFun : S → S
  map_adj : ∀ x y, Adj x y → Adj (toFun x) (toFun y)
  map_h : ∀ x, h (toFun x) = h x
  map_conf : ∀ x, Confined x → Confined (toFun x)

/-- Such a map carries every allowed transition to an allowed transition. -/
theorem allowed_map (σ : LandscapeMap Adj h Confined) {E : ℕ} {a b : S}
    (hab : Allowed Adj h Confined E a b) : Allowed Adj h Confined E (σ.toFun a) (σ.toFun b) := by
  refine ⟨σ.map_conf _ hab.1, σ.map_conf _ hab.2.1, ?_⟩
  rw [σ.map_h]
  have key : ∀ x y, Reach Adj h (h a + E) x y →
      Reach Adj h (h a + E) (σ.toFun x) (σ.toFun y) := by
    intro x y hxy
    induction hxy with
    | refl => exact ReflTransGen.refl
    | tail _ hyz ih =>
      exact ReflTransGen.tail ih
        ⟨σ.map_adj _ _ hyz.1, (σ.map_h _).symm ▸ hyz.2.1, (σ.map_h _).symm ▸ hyz.2.2⟩
  exact key _ _ hab.2.2

/-- **Branching symmetry.** A landscape map that fixes the compound `c` and sends the
exit `b₁` to `b₂` opens `b₂` whenever it opens `b₁`. -/
theorem branch_symm (σ : LandscapeMap Adj h Confined) {c b₁ b₂ : S} (hc : σ.toFun c = c)
    (hb : σ.toFun b₁ = b₂) {E : ℕ} (h1 : Allowed Adj h Confined E c b₁) :
    Allowed Adj h Confined E c b₂ := by
  have := allowed_map σ h1
  rwa [hc, hb] at this

/-- **Equal gaps for swapped channels.** If one landscape map fixes `c` and sends `b₁`
to `b₂`, and another fixes `c` and sends `b₂` back to `b₁` (for a swap, the same map),
the two exit channels have the same gap. -/
theorem gap_branch_symm (σ τ : LandscapeMap Adj h Confined) {c b₁ b₂ : S}
    (hσc : σ.toFun c = c) (hσb : σ.toFun b₁ = b₂) (hτc : τ.toFun c = c) (hτb : τ.toFun b₂ = b₁)
    (h1 : ∃ E, Allowed Adj h Confined E c b₁) (h2 : ∃ E, Allowed Adj h Confined E c b₂) :
    gap c b₁ h1 = gap c b₂ h2 := by
  apply le_antisymm
  · exact (allowed_iff_gap_le h1 _).1
      (branch_symm τ hτc hτb ((allowed_iff_gap_le h2 _).2 le_rfl))
  · exact (allowed_iff_gap_le h2 _).1
      (branch_symm σ hσc hσb ((allowed_iff_gap_le h1 _).2 le_rfl))

end Resonance

section BondCount

/-- Bonds of the production chain on `A` nucleons. -/
def nChain (A : ℕ) : ℕ := A - 1

/-- The ruled T3 cap: a proper 3-edge colouring of a simple bond graph on `A` nucleons
has at most `min (A choose 2) (3 ⌊A/2⌋)` bonds (`A choose 2` written `A (A - 1) / 2`). -/
def nTait (A : ℕ) : ℕ := min (A * (A - 1) / 2) (3 * (A / 2))

theorem nTait_eq_choose (A : ℕ) : nTait A = min (A.choose 2) (3 * (A / 2)) := by
  rw [nTait, Nat.choose_two_right]

/-- Q-value in bond units of a reaction, reactant and product mass numbers listed. -/
def bondQ (n : ℕ → ℕ) (reac prod : List ℕ) : ℤ :=
  ((prod.map fun A => (n A : ℤ)).sum) - ((reac.map fun A => (n A : ℤ)).sum)

lemma sum_chain (l : List ℕ) (hl : ∀ A ∈ l, 1 ≤ A) :
    (l.map fun A => (nChain A : ℤ)).sum = (l.sum : ℤ) - l.length := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx : 1 ≤ x := hl x (by simp)
    have := ih (fun A hA => hl A (by simp [hA]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, nChain] at this ⊢
    rw [this, Nat.cast_sub hx]
    push_cast
    ring

/-- **The chain count gives Q = (#reactant fragments) − (#product fragments)** whenever
mass number is conserved. -/
theorem chainQ_eq (reac prod : List ℕ) (hr : ∀ A ∈ reac, 1 ≤ A) (hp : ∀ A ∈ prod, 1 ≤ A)
    (hA : reac.sum = prod.sum) :
    bondQ nChain reac prod = reac.length - prod.length := by
  unfold bondQ
  rw [sum_chain prod hp, sum_chain reac hr, hA]
  ring

/-- Every two-body to two-body reaction has chain Q-value zero. -/
theorem chainQ_two_two (a b c d : ℕ) (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) (hd : 1 ≤ d)
    (hA : a + b = c + d) : bondQ nChain [a, b] [c, d] = 0 := by
  rw [chainQ_eq [a, b] [c, d] (by simp [ha, hb]) (by simp [hc, hd]) (by simp; omega)]
  simp

/-- The T3 cap for `A = 1, …, 12`. -/
theorem nTait_values :
    [nTait 1, nTait 2, nTait 3, nTait 4, nTait 5, nTait 6, nTait 7, nTait 8, nTait 9,
      nTait 10, nTait 11, nTait 12] = [0, 1, 3, 6, 6, 9, 9, 12, 12, 15, 15, 18] := by
  decide

/-- **Mass-5 gap.** Under the T3 cap, five nucleons hold no more bonds than ⁴He + N. -/
theorem tait_five_gap : nTait 5 = nTait 4 + nTait 1 := by decide

/-- **Mass-8 gap.** Eight nucleons hold no more bonds than two ⁴He. -/
theorem tait_eight_gap : nTait 8 = nTait 4 + nTait 4 := by decide

/-- Twelve nucleons hold no more bonds than three ⁴He: ¹²C is only degenerate with
the three-alpha threshold in bond units. -/
theorem tait_twelve : nTait 12 = nTait 4 + nTait 4 + nTait 4 := by decide

/-- ⁶Li holds two bonds more than ⁴He + d. -/
theorem tait_six : nTait 6 = nTait 4 + nTait 2 + 2 := by decide

/-- **Q-values in bond units of the twelve preregistered fuel reactions** (T3 cap),
in the order of `fusion_bond_landscape_probe.REACTIONS`:
d+t→⁴He+n, d+d→t+p, d+d→³He+n, d+³He→⁴He+p, t+t→⁴He+2n, ³He+³He→⁴He+2p,
p+⁶Li→³He+⁴He, d+⁶Li→2⁴He, p+⁷Li→2⁴He, p+¹¹B→3⁴He, p+d→³He, d+d→⁴He. -/
theorem taitQ_table :
    [bondQ nTait [2, 3] [4, 1], bondQ nTait [2, 2] [3, 1], bondQ nTait [2, 2] [3, 1],
      bondQ nTait [2, 3] [4, 1], bondQ nTait [3, 3] [4, 1, 1], bondQ nTait [3, 3] [4, 1, 1],
      bondQ nTait [1, 6] [3, 4], bondQ nTait [2, 6] [4, 4], bondQ nTait [1, 7] [4, 4],
      bondQ nTait [1, 11] [4, 4, 4], bondQ nTait [1, 2] [3], bondQ nTait [2, 2] [4]] =
    [2, 1, 1, 2, 0, 0, 0, 2, 3, 3, 2, 4] := by
  decide

end BondCount

end QOU.Optimization.FusionResonance
