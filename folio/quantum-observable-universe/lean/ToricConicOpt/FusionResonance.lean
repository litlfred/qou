/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.CollisionBarrier
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Compound Collision Resonances, Branching Symmetry, and 3-Edge-Colourable Bond Gaps

Scale-free combinatorial and minimax-barrier theorems over `ℕ` and `ℤ`, built on
`ToricConicOpt.CollisionBarrier` with zero transcendental imports and zero empirical constants:

1. **Compound Formation Barrier & Branching Symmetry (`gap_formation_eq`, `branch_symm`,
   `gap_branch_symm`):**
   - For any compound state `c` at or above an entrance `a` (`h a ≤ h c`), the formation threshold
     `gap a c` equals the level rise `(h c - h a)` plus the decay barrier `gap c a`.
   - Any automorphism of `(Adj, h, Confined)` fixing `c` and swapping two exit channels `b₁ ↔ b₂`
     forces identical opening thresholds and equal collision gaps (`gap c b₁ = gap c b₂`).

2. **Chain vs. Proper 3-Edge-Colouring Bond Q-Values (`chainQ_eq`, `chainQ_two_two`,
   `tait_five_gap`, `tait_eight_gap`, `tait_six`, `tait_twelve`, `taitQ_table`):**
   - Under the open-chain bond count `nChain(A) = A - 1`, `bondQ nChain reac prod` equals
     `reac.length - prod.length` whenever total vertex count is conserved, so every `2 → 2`
     rearrangement has `bondQ nChain [a, b] [c, d] = 0`.
   - Under the proper 3-edge-colouring cap `nTait(A) = min (A.choose 2) (3 * (A / 2))`,
     `nTait 5 = nTait 4 + nTait 1` (size-5 stability gap), `nTait 8 = nTait 4 + nTait 4`
     (size-8 stability gap), `nTait 6 = nTait 4 + nTait 2 + 2`, and
     `nTait 12 = nTait 4 + nTait 4 + nTait 4` (size-12 three-clique degeneracy in uniform bond
     units).
-/

set_option autoImplicit false

namespace ToricConicOpt.FusionResonance

open Relation QOU.Optimization.CollisionBarrier

/-! ## §1. Compound Formation Thresholds and Branching Symmetry -/

section Resonance

variable {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop}

/-- The elastic self-transition is open at every energy `E : ℕ`. -/
theorem allowed_self {a : S} (ha : Confined a) (E : ℕ) : Allowed Adj h Confined E a a :=
  ⟨ha, ha, ReflTransGen.refl⟩

/-- **Formation excess equals the compound's decay barrier (`gap_formation_eq`):**
If `h a ≤ h c`, forming `c` from `a` costs `(h c - h a) + gap c a`. -/
theorem gap_formation_eq (hsymm : ∀ x y, Adj x y → Adj y x) {a c : S}
    (hac : ∃ E, Allowed Adj h Confined E a c) (hca : ∃ E, Allowed Adj h Confined E c a)
    (hle : h a ≤ h c) :
    gap a c hac = (h c - h a) + gap c a hca := by
  have f1 := (allowed_iff_gap_le hac _).2 le_rfl
  have f2 := (allowed_iff_gap_le hca _).2 le_rfl
  have r1 := allowed_reverse hsymm f1
  have r2 := allowed_reverse hsymm f2
  have _t1 := allowed_threshold f1
  have _t2 := allowed_threshold f2
  have _i1 := (allowed_iff_gap_le hca _).1 r1
  have _i2 := (allowed_iff_gap_le hac _).1 r2
  omega

/-- A morphism of the discrete collision landscape preserving adjacency, height, and feasibility. -/
structure LandscapeMap (Adj : S → S → Prop) (h : S → ℕ) (Confined : S → Prop) where
  /-- Underlying state map. -/
  toFun : S → S
  /-- Move preservation. -/
  map_adj : ∀ x y, Adj x y → Adj (toFun x) (toFun y)
  /-- Height preservation. -/
  map_h : ∀ x, h (toFun x) = h x
  /-- Feasibility preservation. -/
  map_conf : ∀ x, Confined x → Confined (toFun x)

/-- Every `LandscapeMap` carries allowed transitions to allowed transitions at the same energy. -/
theorem allowed_map (σ : LandscapeMap Adj h Confined) {E : ℕ} {a b : S}
    (hab : Allowed Adj h Confined E a b) :
    Allowed Adj h Confined E (σ.toFun a) (σ.toFun b) := by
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

/-- **Branching symmetry (`branch_symm`):** a landscape map fixing `c` and sending `b₁ ↦ b₂` opens
`c → b₂` at every energy where `c → b₁` is open. -/
theorem branch_symm (σ : LandscapeMap Adj h Confined) {c b₁ b₂ : S}
    (hc : σ.toFun c = c) (hb : σ.toFun b₁ = b₂) {E : ℕ}
    (h1 : Allowed Adj h Confined E c b₁) :
    Allowed Adj h Confined E c b₂ := by
  have hmap := allowed_map σ h1
  rwa [hc, hb] at hmap

/-- **Equal collision gaps for symmetry-swapped exit channels (`gap_branch_symm`):**
if `σ` and `τ` fix `c` and exchange `b₁` and `b₂`, then `gap c b₁ = gap c b₂`. -/
theorem gap_branch_symm (σ τ : LandscapeMap Adj h Confined) {c b₁ b₂ : S}
    (hσc : σ.toFun c = c) (hσb : σ.toFun b₁ = b₂)
    (hτc : τ.toFun c = c) (hτb : τ.toFun b₂ = b₁)
    (h1 : ∃ E, Allowed Adj h Confined E c b₁)
    (h2 : ∃ E, Allowed Adj h Confined E c b₂) :
    gap c b₁ h1 = gap c b₂ h2 := by
  apply le_antisymm
  · exact (allowed_iff_gap_le h1 _).1
      (branch_symm τ hτc hτb ((allowed_iff_gap_le h2 _).2 le_rfl))
  · exact (allowed_iff_gap_le h2 _).1
      (branch_symm σ hσc hσb ((allowed_iff_gap_le h1 _).2 le_rfl))

end Resonance

/-! ## §2. Scale-Free Bond-Count Q-Values and Stability Gaps -/

section BondCount

/-- Open-chain bond count `A - 1` on `A` vertices. -/
def nChain (A : ℕ) : ℕ := A - 1

/-- Proper 3-edge-colouring bond cap `min (A * (A - 1) / 2) (3 * (A / 2))` on `A` vertices. -/
def nTait (A : ℕ) : ℕ := min (A * (A - 1) / 2) (3 * (A / 2))

/-- `nTait` written with `Nat.choose`. -/
theorem nTait_eq_choose (A : ℕ) : nTait A = min (A.choose 2) (3 * (A / 2)) := by
  rw [nTait, Nat.choose_two_right]

/-- Net bond-count balance `(∑_{B ∈ prod} n(B)) - (∑_{A ∈ reac} n(A))` in `ℤ`. -/
def bondQ (n : ℕ → ℕ) (reac prod : List ℕ) : ℤ :=
  ((prod.map fun A => (n A : ℤ)).sum) - ((reac.map fun A => (n A : ℤ)).sum)

lemma sum_chain (l : List ℕ) (hl : ∀ A ∈ l, 1 ≤ A) :
    (l.map fun A => (nChain A : ℤ)).sum = (l.sum : ℤ) - l.length := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx : 1 ≤ x := hl x (by simp)
    have hxs := ih (fun A hA => hl A (by simp [hA]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, nChain] at hxs ⊢
    rw [hxs, Nat.cast_sub hx]
    push_cast
    ring

/-- **Chain fragment-count formula (`chainQ_eq`):** whenever total vertex count is conserved
(`reac.sum = prod.sum`) and all fragments are non-empty (`1 ≤ A`),
`bondQ nChain reac prod = reac.length - prod.length`. -/
theorem chainQ_eq (reac prod : List ℕ) (hr : ∀ A ∈ reac, 1 ≤ A) (hp : ∀ A ∈ prod, 1 ≤ A)
    (hA : reac.sum = prod.sum) :
    bondQ nChain reac prod = reac.length - prod.length := by
  unfold bondQ
  rw [sum_chain prod hp, sum_chain reac hr, hA]
  ring

/-- **Zero chain Q-value for all `2 → 2` channels (`chainQ_two_two`):** every two-fragment to
two-fragment rearrangement conserving total size has `bondQ nChain [a, b] [c, d] = 0`. -/
theorem chainQ_two_two (a b c d : ℕ) (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) (hd : 1 ≤ d)
    (hA : a + b = c + d) : bondQ nChain [a, b] [c, d] = 0 := by
  rw [chainQ_eq [a, b] [c, d] (by simp [ha, hb]) (by simp [hc, hd]) (by simp; omega)]
  simp

/-- Values of `nTait A` for `A = 1, …, 12`. -/
theorem nTait_values :
    [nTait 1, nTait 2, nTait 3, nTait 4, nTait 5, nTait 6, nTait 7, nTait 8, nTait 9,
      nTait 10, nTait 11, nTait 12] = [0, 1, 3, 6, 6, 9, 9, 12, 12, 15, 15, 18] := by
  decide

/-- **Size-5 stability gap (`tait_five_gap`):** five vertices hold no more bonds than `4 + 1`. -/
theorem tait_five_gap : nTait 5 = nTait 4 + nTait 1 := by decide

/-- **Size-8 stability gap (`tait_eight_gap`):** eight vertices hold no more bonds than `4 + 4`. -/
theorem tait_eight_gap : nTait 8 = nTait 4 + nTait 4 := by decide

/-- **Size-12 three-clique degeneracy (`tait_twelve`):** twelve vertices hold the same bond count
as `4 + 4 + 4` in uniform bond units. -/
theorem tait_twelve : nTait 12 = nTait 4 + nTait 4 + nTait 4 := by decide

/-- **Size-6 surplus (`tait_six`):** six vertices hold two bonds more than `4 + 2`. -/
theorem tait_six : nTait 6 = nTait 4 + nTait 2 + 2 := by decide

/-- Scale-free bond-unit balances across twelve benchmark `[a, b] → prod` partitions. -/
theorem taitQ_table :
    [bondQ nTait [2, 3] [4, 1], bondQ nTait [2, 2] [3, 1], bondQ nTait [2, 2] [3, 1],
      bondQ nTait [2, 3] [4, 1], bondQ nTait [3, 3] [4, 1, 1], bondQ nTait [3, 3] [4, 1, 1],
      bondQ nTait [1, 6] [3, 4], bondQ nTait [2, 6] [4, 4], bondQ nTait [1, 7] [4, 4],
      bondQ nTait [1, 11] [4, 4, 4], bondQ nTait [1, 2] [3], bondQ nTait [2, 2] [4]] =
    [2, 1, 1, 2, 0, 0, 0, 2, 3, 3, 2, 4] := by
  decide

end BondCount

end ToricConicOpt.FusionResonance
