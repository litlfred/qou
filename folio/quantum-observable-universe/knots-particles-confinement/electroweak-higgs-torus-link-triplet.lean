import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic

/-!
# QOU.ParticleInteractions.EWHiggsTorusLinkTriplet — the electroweak triplet on actual links

LaTeX label: `conj:electroweak-higgs-torus-link-triplet`.

Re-encoded 2026-12-11 (owner ruling "Re-encode 3 Lean files"): the earlier classes
`EWSelectionPrinciple`, `EWSectorAssignment`, `EWHiggsTorusLinkTriplet` were built from free
fields (a free carrier predicate, free sector and charge labels, a free `crossings`
function set to `(4, 6, 8)` by its own field), so they stated nothing that could fail.
Everything below is a statement about actual braid words.

## Objects

* `PosBraid n`: a positive braid word on `n + 1` strands (a list of generators `σᵢ₊₁`).
  `braidPerm`, `numComponents` (cycles of the permutation, fixed points included) and
  `IsCanonicalGenus` (the genus of the Seifert-algorithm surface: `s` discs and `c` bands,
  `χ = s − c = 2 − 2g − μ`, connected when every generator occurs) are computed from the
  word. For a positive braid that surface has minimal genus (Stallings 1978; Cromwell 1989),
  so `IsCanonicalGenus` is the Seifert genus; that identification is cited and not used in
  any proof below.
* `torusLink c = σ₁ᶜ ∈ B₂`, whose closure is `T(2, c)`. Every positive 2-strand word is one
  (`eq_torusLink`).
* **The selection rule** `IsEWCarrier w`: the closure of `w` has two components and its
  canonical genus `g` satisfies `0 < g < 4 = g(Σ₄)`.

## What is proved

* `isEWCarrier_iff`: the selection rule holds exactly for `T(2,4), T(2,6), T(2,8)`.
* For a carrier assignment `L : EWBoson → PosBraid 1` (which link each of `W, Z, H` is):
  `EWSelectionPrinciple L` (every carrier passes the rule; distinct bosons get distinct
  links) forces the image of `L` to be the three links (`ew_enumeration`, the former C2),
  and together with the crossing order `W < Z < H` it is **equivalent** to the triplet
  `EWHiggsTorusLinkTriplet L` (`ewTriplet_iff`).
* Without the crossing order the triplet is **not** forced: the mirror assignment
  `W ↦ T(2,6), Z ↦ T(2,4)` passes the selection rule (`mirror_selection`,
  `mirror_not_triplet`). This is the free `W/Z` label of the block, now a theorem.
* Sector: each carrier `T(2, 2k)` spans the sym/alt block with eigenvalues `(q^{2k}, q^{-2k})`
  (`carrierBlock`, `q` a unit of a commutative ring). Its bar-even part `p + σp` and bar-odd
  part `p − σp` (denominator cleared, no `½`) are **both nonzero** whenever
  `q^{4k} ≠ ±1` (`sector_not_forced_by_link`). So the link does not choose the sector:
  `ewSectorAssignment` (`H` singlet, `W, Z` doublet) is a labelling choice, recorded as a
  definition, and `sectorState_*` prove that each chosen state lies in its sector.

## What is not mathematics here

The block's claim that the *physical* `W±, Z, H` are these links has no mathematical object
to be false about: once the selection rule and the crossing order are imposed on an
assignment `L`, the triplet is a theorem (`ewTriplet_iff`), and which physical particle `L`
describes is a naming. The crossing order `W < Z < H` mirrors the mass ordering
`m_W < m_Z < m_H`; it enters as a stated hypothesis on `L`, never as a measured value.

## References

- [leitner2026] particle-interactions/electroweak-higgs-torus-link-triplet
- `prop:electroweak-triplet-bring-embedding` (the same genus computation for `T(2,2k)`)
- `thm:ew-triplet-charge-spin-from-involution` (charge and spin from the sector)
- [seifert1935] Seifert's algorithm; [stallings1978] Stallings, "Constructions of fibred knots
  and links" (positive braids: Seifert-algorithm surface is minimal);
  [cromwell1989] Cromwell, "Homogeneous links".
-/

set_option autoImplicit false

namespace QOU.ParticleInteractions

/-! ## Positive braids and their closures -/

/-- A positive braid word on `n + 1` strands: generator `i` is `σᵢ₊₁`. -/
abbrev PosBraid (n : ℕ) := List (Fin n)

/-- The permutation of `σᵢ₊₁`: the transposition of strands `i, i + 1`. -/
def genPerm {n : ℕ} (i : Fin n) : Equiv.Perm (Fin (n + 1)) := Equiv.swap i.castSucc i.succ

/-- The permutation of a braid word. -/
def braidPerm {n : ℕ} (w : PosBraid n) : Equiv.Perm (Fin (n + 1)) := (w.map genPerm).prod

/-- The number of components of the closure: one per cycle of the permutation, fixed
points included. -/
def numComponents {n : ℕ} (w : PosBraid n) : ℕ :=
  (Finset.univ.filter (fun i => braidPerm w i = i)).card + (braidPerm w).cycleType.card

/-- The Seifert-algorithm surface of the closure is connected: every generator occurs. -/
def SeifertConnected {n : ℕ} (w : PosBraid n) : Prop := ∀ i : Fin n, i ∈ w

/-- `g` is the genus of the Seifert-algorithm surface of the closure of `w`: the surface is
connected and `χ = (n + 1) − c = 2 − 2g − μ`, with `c` crossings and `μ` components. -/
def IsCanonicalGenus {n : ℕ} (w : PosBraid n) (g : ℤ) : Prop :=
  SeifertConnected w ∧ ((n + 1 : ℕ) : ℤ) - w.length = 2 - 2 * g - (numComponents w : ℤ)

/-- `σ₁ᶜ ∈ B₂`, whose closure is the torus link `T(2, c)`. -/
def torusLink (c : ℕ) : PosBraid 1 := List.replicate c 0

/-- Every positive 2-strand word is `σ₁ᶜ`, `c` its length. -/
theorem eq_torusLink (w : PosBraid 1) : w = torusLink w.length := by
  unfold torusLink
  rw [List.eq_replicate_iff]
  exact ⟨rfl, fun i _ => Subsingleton.elim i 0⟩

@[simp] theorem torusLink_length (c : ℕ) : (torusLink c).length = c := by
  simp [torusLink]

theorem braidPerm_torusLink (c : ℕ) : braidPerm (torusLink c) = (Equiv.swap 0 1) ^ c := by
  simp [braidPerm, torusLink, genPerm, List.map_replicate, List.prod_replicate]

theorem braidPerm_torusLink_even (k : ℕ) : braidPerm (torusLink (2 * k)) = 1 := by
  rw [braidPerm_torusLink, pow_mul, sq, Equiv.swap_mul_self, one_pow]

theorem braidPerm_torusLink_odd (k : ℕ) :
    braidPerm (torusLink (2 * k + 1)) = Equiv.swap 0 1 := by
  rw [braidPerm_torusLink, pow_succ, pow_mul, sq, Equiv.swap_mul_self, one_pow, one_mul]

/-- `T(2, 2k)` has two components. -/
theorem numComponents_even (k : ℕ) : numComponents (torusLink (2 * k)) = 2 := by
  unfold numComponents
  rw [braidPerm_torusLink_even]
  simp

/-- `T(2, 2k+1)` is a knot. -/
theorem numComponents_odd (k : ℕ) : numComponents (torusLink (2 * k + 1)) = 1 := by
  unfold numComponents
  rw [braidPerm_torusLink_odd]
  decide

theorem seifertConnected_torusLink_iff (c : ℕ) :
    SeifertConnected (torusLink c) ↔ 0 < c := by
  unfold SeifertConnected torusLink
  constructor
  · intro h
    have := h 0
    rw [List.mem_replicate] at this
    omega
  · intro hc i
    rw [List.mem_replicate]
    exact ⟨by omega, Subsingleton.elim i 0⟩

/-- **The canonical genus of `T(2, 2k)` is `k − 1`** (for `k ≥ 1`). -/
theorem isCanonicalGenus_even_iff (k : ℕ) (g : ℤ) :
    IsCanonicalGenus (torusLink (2 * k)) g ↔ 0 < k ∧ g = (k : ℤ) - 1 := by
  unfold IsCanonicalGenus
  rw [seifertConnected_torusLink_iff, numComponents_even, torusLink_length]
  push_cast
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by omega, by omega⟩
  · rintro ⟨h1, h2⟩; exact ⟨by omega, by omega⟩

/-! ## The selection rule -/

/-- **The electroweak selection rule.** The closure of `w` is a 2-component link whose
canonical genus `g` lies in the sub-saturating window `0 < g < 4 = g(Σ₄)`. -/
def IsEWCarrier (w : PosBraid 1) : Prop :=
  numComponents w = 2 ∧ ∃ g : ℤ, IsCanonicalGenus w g ∧ 0 < g ∧ g < 4

/-- **The selection rule picks exactly `T(2,4), T(2,6), T(2,8)`.** -/
theorem isEWCarrier_torusLink_iff (c : ℕ) :
    IsEWCarrier (torusLink c) ↔ c = 4 ∨ c = 6 ∨ c = 8 := by
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' c
  · unfold IsEWCarrier
    rw [numComponents_even]
    simp only [isCanonicalGenus_even_iff, true_and]
    constructor
    · rintro ⟨g, ⟨hk, rfl⟩, h0, h4⟩; omega
    · intro h
      exact ⟨(k : ℤ) - 1, ⟨by omega, rfl⟩, by omega, by omega⟩
  · unfold IsEWCarrier
    rw [numComponents_odd]
    constructor
    · rintro ⟨h, -⟩; omega
    · intro h; omega

theorem isEWCarrier_iff (w : PosBraid 1) :
    IsEWCarrier w ↔ w = torusLink 4 ∨ w = torusLink 6 ∨ w = torusLink 8 := by
  conv_lhs => rw [eq_torusLink w]
  rw [isEWCarrier_torusLink_iff]
  constructor
  · rintro (h | h | h)
    · left; rw [eq_torusLink w, h]
    · right; left; rw [eq_torusLink w, h]
    · right; right; rw [eq_torusLink w, h]
  · rintro (h | h | h) <;> rw [h] <;> simp

/-! ## Carrier assignments and the triplet -/

/-- The three electroweak bosons. -/
inductive EWBoson
  | W
  | Z
  | H
  deriving DecidableEq, Fintype

open EWBoson

/-- **C1 — the selection principle, on an assignment `L` of a link to each boson.**
Every carrier passes the selection rule, and distinct bosons are carried by distinct
links. `L` is the object the principle is about; the class is a hypothesis on it. -/
class EWSelectionPrinciple (L : EWBoson → PosBraid 1) : Prop where
  /-- Every carrier passes the selection rule. -/
  selected : ∀ b, IsEWCarrier (L b)
  /-- Distinct bosons, distinct links. -/
  injective : Function.Injective L

/-- The crossing order `W < Z < H` (the paper's labelling choice, mirroring
`m_W < m_Z < m_H`; a hypothesis on `L`, not a measured value). -/
def CrossingOrdered (L : EWBoson → PosBraid 1) : Prop :=
  (L W).length < (L Z).length ∧ (L Z).length < (L H).length

/-- **The triplet**: `W ↔ T(2,4)`, `Z ↔ T(2,6)`, `H ↔ T(2,8)`, as braid words. -/
def EWHiggsTorusLinkTriplet (L : EWBoson → PosBraid 1) : Prop :=
  L W = torusLink 4 ∧ L Z = torusLink 6 ∧ L H = torusLink 8

/-- The canonical assignment. -/
def ewLink : EWBoson → PosBraid 1
  | W => torusLink 4
  | Z => torusLink 6
  | H => torusLink 8

private theorem length_mem (L : EWBoson → PosBraid 1) [h : EWSelectionPrinciple L]
    (b : EWBoson) : (L b).length = 4 ∨ (L b).length = 6 ∨ (L b).length = 8 := by
  have := h.selected b
  rw [eq_torusLink (L b), isEWCarrier_torusLink_iff] at this
  exact this

private theorem length_injective (L : EWBoson → PosBraid 1) [h : EWSelectionPrinciple L]
    {a b : EWBoson} (hab : (L a).length = (L b).length) : a = b :=
  h.injective (by rw [eq_torusLink (L a), eq_torusLink (L b), hab])

/-- **Enumeration (former C2, now derived).** Under the selection principle every one of
`T(2,4), T(2,6), T(2,8)` carries some boson. -/
theorem ew_enumeration (L : EWBoson → PosBraid 1) [EWSelectionPrinciple L] (c : ℕ)
    (hc : c = 4 ∨ c = 6 ∨ c = 8) : ∃ b, L b = torusLink c := by
  have hW := length_mem L W
  have hZ := length_mem L Z
  have hH := length_mem L H
  have dWZ : (L W).length ≠ (L Z).length := fun h => by cases length_injective L h
  have dWH : (L W).length ≠ (L H).length := fun h => by cases length_injective L h
  have dZH : (L Z).length ≠ (L H).length := fun h => by cases length_injective L h
  have : (L W).length = c ∨ (L Z).length = c ∨ (L H).length = c := by omega
  rcases this with h | h | h
  · exact ⟨W, by rw [eq_torusLink (L W), h]⟩
  · exact ⟨Z, by rw [eq_torusLink (L Z), h]⟩
  · exact ⟨H, by rw [eq_torusLink (L H), h]⟩

/-- **Selection + crossing order force the triplet.** -/
theorem ewTriplet_of_selection (L : EWBoson → PosBraid 1) [EWSelectionPrinciple L]
    (ho : CrossingOrdered L) : EWHiggsTorusLinkTriplet L := by
  have hW := length_mem L W
  have hZ := length_mem L Z
  have hH := length_mem L H
  obtain ⟨o1, o2⟩ := ho
  refine ⟨?_, ?_, ?_⟩
  · rw [eq_torusLink (L W)]; congr 1; omega
  · rw [eq_torusLink (L Z)]; congr 1; omega
  · rw [eq_torusLink (L H)]; congr 1; omega

/-- The canonical assignment satisfies the selection principle. -/
theorem ewLink_selection : EWSelectionPrinciple ewLink where
  selected b := by
    cases b <;> simp [ewLink, isEWCarrier_torusLink_iff]
  injective a b h := by
    cases a <;> cases b <;> first
      | rfl
      | (have := congrArg List.length h; simp [ewLink] at this)

/-- **The triplet, as an equivalence.** An assignment is the triplet exactly when it
satisfies the selection principle and the crossing order. -/
theorem ewTriplet_iff (L : EWBoson → PosBraid 1) :
    (EWSelectionPrinciple L ∧ CrossingOrdered L) ↔ EWHiggsTorusLinkTriplet L := by
  constructor
  · rintro ⟨h, ho⟩; exact ewTriplet_of_selection L ho
  · rintro ⟨hW, hZ, hH⟩
    have e : L = ewLink := by funext b; cases b <;> assumption
    subst e
    exact ⟨ewLink_selection, by simp [CrossingOrdered, ewLink]⟩

/-- The mirror assignment `W ↦ T(2,6)`, `Z ↦ T(2,4)`, `H ↦ T(2,8)`. -/
def mirrorLink : EWBoson → PosBraid 1
  | W => torusLink 6
  | Z => torusLink 4
  | H => torusLink 8

/-- The mirror assignment passes the selection rule. -/
theorem mirror_selection : EWSelectionPrinciple mirrorLink where
  selected b := by
    cases b <;> simp [mirrorLink, isEWCarrier_torusLink_iff]
  injective a b h := by
    cases a <;> cases b <;> first
      | rfl
      | (have := congrArg List.length h; simp [mirrorLink] at this)

/-- **The `W/Z` slot is not fixed by the selection rule**: the mirror assignment is
selected but is not the triplet. Only the crossing order picks `W = T(2,4)`. -/
theorem mirror_not_triplet : ¬ EWHiggsTorusLinkTriplet mirrorLink := by
  rintro ⟨h, -, -⟩
  have := congrArg List.length h
  simp [mirrorLink] at this

/-! ## Sectors: the bar involution on a carrier's block

Ring-first: `q` is a unit of a commutative ring `R`; the projections are written with the
denominator `2` cleared (`p + σp`, `p − σp`). -/

section Sector

variable {R : Type*} [CommRing R]

/-- The sym/alt block of the carrier `w = σ₁ᶜ`: eigenvalues `(q^c, q^{-c})`. -/
def carrierBlock (q : Rˣ) (w : PosBraid 1) : R × R :=
  (((q ^ w.length : Rˣ) : R), (((q ^ w.length)⁻¹ : Rˣ) : R))

/-- The bar involution on the block: `(x, y) ↦ (y, x)`, i.e. `q^c ↔ q^{-c}`. -/
def barSwap (p : R × R) : R × R := (p.2, p.1)

/-- Twice the bar-even projection. -/
def evenPart (p : R × R) : R × R := p + barSwap p

/-- Twice the bar-odd projection. -/
def oddPart (p : R × R) : R × R := p - barSwap p

theorem barSwap_evenPart (p : R × R) : barSwap (evenPart p) = evenPart p := by
  ext <;> simp [barSwap, evenPart, add_comm]

theorem barSwap_oddPart (p : R × R) : barSwap (oddPart p) = - oddPart p := by
  ext <;> simp [barSwap, oddPart]

theorem evenPart_carrierBlock_ne (q : Rˣ) (w : PosBraid 1)
    (h : ((q ^ w.length : Rˣ) : R) ^ 2 ≠ -1) : evenPart (carrierBlock q w) ≠ 0 := by
  intro h0
  have h1 := congrArg Prod.fst h0
  simp only [evenPart, carrierBlock, barSwap, Prod.fst_add, Prod.fst_zero] at h1
  apply h
  set a := q ^ w.length
  have := congrArg (fun x => (a : R) * x) h1
  simp only [mul_add, mul_zero, Units.mul_inv] at this
  linear_combination this

theorem oddPart_carrierBlock_ne (q : Rˣ) (w : PosBraid 1)
    (h : ((q ^ w.length : Rˣ) : R) ^ 2 ≠ 1) : oddPart (carrierBlock q w) ≠ 0 := by
  intro h0
  have h1 := congrArg Prod.fst h0
  simp only [oddPart, carrierBlock, barSwap, Prod.fst_sub, Prod.fst_zero] at h1
  apply h
  set a := q ^ w.length
  have := congrArg (fun x => (a : R) * x) h1
  simp only [mul_sub, mul_zero, Units.mul_inv] at this
  linear_combination this

/-- **The link does not choose the sector.** For every 2-strand word, in particular every
electroweak carrier, both the bar-even and the bar-odd part of its block are nonzero (when
`q^{2c} ≠ ±1`), so either sector is available to it. -/
theorem sector_not_forced_by_link (q : Rˣ) (w : PosBraid 1)
    (h1 : ((q ^ w.length : Rˣ) : R) ^ 2 ≠ 1) (h2 : ((q ^ w.length : Rˣ) : R) ^ 2 ≠ -1) :
    evenPart (carrierBlock q w) ≠ 0 ∧ oddPart (carrierBlock q w) ≠ 0 :=
  ⟨evenPart_carrierBlock_ne q w h2, oddPart_carrierBlock_ne q w h1⟩

/-- The two sectors of the spin involution: `singlet = A₊`, `doublet = A₋`. -/
inductive SpinSector
  | singlet
  | doublet
  deriving DecidableEq

/-- **The sector assignment** (a labelling choice, see `sector_not_forced_by_link`):
`H` in the singlet, `W` and `Z` in the doublet. -/
def ewSectorAssignment : EWBoson → SpinSector
  | H => .singlet
  | _ => .doublet

/-- The state of boson `b` in its assigned sector of its carrier's block. -/
def sectorState (q : Rˣ) (L : EWBoson → PosBraid 1) (b : EWBoson) : R × R :=
  match ewSectorAssignment b with
  | .singlet => evenPart (carrierBlock q (L b))
  | .doublet => oddPart (carrierBlock q (L b))

/-- The Higgs state is bar-even. -/
theorem sectorState_H (q : Rˣ) (L : EWBoson → PosBraid 1) :
    barSwap (sectorState q L H) = sectorState q L H :=
  barSwap_evenPart _

/-- The `W` and `Z` states are bar-odd. -/
theorem sectorState_WZ (q : Rˣ) (L : EWBoson → PosBraid 1) (b : EWBoson) (hb : b ≠ H) :
    barSwap (sectorState q L b) = - sectorState q L b := by
  cases b
  · exact barSwap_oddPart _
  · exact barSwap_oddPart _
  · exact absurd rfl hb

end Sector

end QOU.ParticleInteractions
