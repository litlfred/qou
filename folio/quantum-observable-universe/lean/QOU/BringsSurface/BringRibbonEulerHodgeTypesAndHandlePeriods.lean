import QOU.BringsSurface.BringHodgeOneForms
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Finset.Max
import Mathlib.Data.Nat.Find

/-!
# Bring-Map Ribbon-Subgraph Euler & Partial-Dual Identities (`fx2l`), `S₅`-Typed `1`-Form Hodge Spectrum (`qou-02zy`), and `8`-Handle Homology Period Pairing (`qou-1881`)

Pure combinatorial and discrete Hodge-theory theorems on the regular `{5,4}` Bring map
(`30` vertices, `60` edges, `24` pentagonal faces, `120` darts) under Epic `qou-tpzf`,
strictly in constructive ring-first form (`[CommRing R]`, zero empirical constants,
zero physical modelling parameters, zero coordinate array imports, zero division-ring binders):

1. **Section 1 (`fx2l` — Universal Partial-Dual Face Theorem & Ribbon-Subgraph Euler/Genus Bounds for All `2⁶⁰` Edge Subsets):**
   - **General partial-dual face identity** (`partial_dual_perm_general` on arbitrary involution
     types and `partial_dual_faces_all_subsets` directly on `QOU.Brings.DartRibbon.comp`, `s0T`,
     `s1T`, `restr`): proves `(σ₀ ∘ σ₁|_W) ∘ σ₁ = σ₀ ∘ σ₁|_{E \setminus W}` for *every*
     edge/dart subset `W : List ℕ`, recovering `DartRibbon.partial_dual_faces` (`W = treeT`)
     as a special case without subset enumeration.
   - **Constructive permutation transposition cycle-surgery theorem**
     (`permCycles_mul_swap_dichotomy`): for any bijection `σ : Equiv.Perm (Fin n)` and `a ≠ b`,
     right-multiplying by `Equiv.swap a b` splits the cycle (`permCycles (σ * swap a b) =
     permCycles σ + 1`) when `b ∈ orbitFinset σ a` and merges two cycles
     (`permCycles (σ * swap a b) + 1 = permCycles σ`) when `b ∉ orbitFinset σ a`.
   - **Universal ribbon Euler identity & genus monotonicity across all `2⁶⁰` subsets**
     (`bring_ribbon_euler_and_genus_bounds_all_subsets`): proves constructively by `Finset`
     induction on `F : Finset (Fin 60)` (connected directly to `DartRibbon.bc (edgeRepList F)`)
     that for *every* edge subset `F ⊆ E`:
     `bc(F) + 2 · g(F) = k(F) + n(F)` (`n(F) + 30 = |F| + k(F)`),
     `g(F₁) ≤ g(F₂)` whenever `F₁ ⊆ F₂`, and `0 ≤ g(F) ≤ g(univ) = 4`.

2. **Section 2 (`qou-02zy` — `S₅`-Typed Spectral Decomposition of the Bring `1`-Form Hodge Laplacian `Δ₁`):**
   - Constructs the exact `S₅` left representation on the `60` oriented edges directly from the
     `120` dart permutations `permsT` (via verified `O(1)` Lehmer indexing) and proves `Δ₁`
     commutes with the `S₅` generators `(0 1)` and `(0 1 2 3 4)`.
   - Exhibits a complete `60`-cochain block-orthogonal integer eigenbasis `typedBasisT` partitioned
     into `11` pairwise-orthogonal `S₅`-invariant Hodge blocks (`1 + 4 + 8 + 4 + 5 + 5 + 5 + 5 + 5 + 6 + 12 = 60`),
     certifies full rank `60` via small-integer reduced Gram inverses, verifies exact `S₅` characters
     across all `7` conjugacy classes (`C¹ = sgn ⊕ 4 ⊕ 3·4' ⊕ 2·5 ⊕ 3·5' ⊕ 3·6`), proves the
     `8`-dimensional harmonic subspace `H¹ = ker Δ₁` transforms as `4' ⊕ 4'`, decomposes the
     `12`-dimensional type-`6` golden block over the quadratic ring `QuadSqrt5` (`ℤ[√5]`) into `6`
     independent `(5 + √5)`-eigencochains and `6` independent `(5 - √5)`-eigencochains (orthogonal
     between `5 + √5` and `5 - √5`), and establishes the exact Hodge split `60 = 29 + 23 + 8`
     (`nonzero spec Δ₁ = nonzero spec Δ₀ ∪ nonzero spec Δ₂`).

3. **Section 3 (`qou-1881` — `8`-Handle Homology Cycles, Harmonic Period Pairing, and Ampère Dual-Distance Balls):**
   - Exhibits `8` explicit hexagonal `{-1, 0, +1}` integer `1`-cycles `C₀, …, C₇` (`d₀ᵀ C_a = 0`)
     and the `8` integer-cleared harmonic `1`-cochains `h₀, …, h₇` (`d₁ h_b = 0`, `d₀ᵀ h_b = 0`,
     `Δ₁ h_b = 0`).
   - Proves over every `[CommRing R]` that harmonic periods `⟨C, h⟩` are invariant under shifting
     `C` by any `2`-chain boundary `d₁ᵀ w`, certifies the `8 × 8` period pairing
     `Π_{a,b} = ⟨C_a, h_b⟩` via `Π · adjRed = 210 · I₈ = adjRed · Π` (`det Π = 583686101250 ≠ 0`),
     proves every Biot–Savart wire field `B = d₁ᵀ G I` has identically zero harmonic handle
     periods over every `[CommRing R]`, and proves the exact cleared Ampère integral-form
     enclosed-current table `{23, 18, 8, 1, 0}` (`24 × {23/24, 3/4, 1/3, 1/24, 0}`) across all
     `24` base pentagons and dual-distance radii `r = 0, 1, 2, 3, 4`.
-/

namespace QOU.Brings.RibbonEulerHodgePeriods

open QOU.Brings.DartRibbon QOU.Brings.AmpereWire QOU.Brings.HodgeOneForms

/-! ## Section 1 — `fx2l`: Universal Partial-Dual Face Theorem & Ribbon-Subgraph Euler/Genus Bounds -/

section GeneralRibbonEulerAndPartialDual

/-- **Abstract partial-dual face permutation theorem (`fx2l` Part A):**
For any vertex rotation `σ₀ : D → D`, fixed-point-free edge involution `σ₁ : D → D`
(`∀ d, σ₁ (σ₁ d) = d`), and `σ₁`-symmetric dart subset `inW : D → Bool`
(`∀ d, inW (σ₁ d) = inW d`), the Chmutov partial-dual face permutation `(σ₀ ∘ σ₁|_W) ∘ σ₁`
equals `σ₀ ∘ σ₁|_{D \setminus W}` pointwise on every dart `d`. -/
theorem partial_dual_perm_general {D : Type*} (σ₀ σ₁ : D → D)
    (hInvol : ∀ d, σ₁ (σ₁ d) = d) (inW : D → Bool) (hSymm : ∀ d, inW (σ₁ d) = inW d) (d : D) :
    σ₀ (if inW (σ₁ d) then σ₁ (σ₁ d) else σ₁ d) =
      σ₀ (if !(inW d) then σ₁ d else d) := by
  rw [hSymm d, hInvol d]
  cases inW d <;> rfl

/-- Complementary edge-representative subset on Bring's `60` edges for an arbitrary dart/edge list
`W : List ℕ`: selects every representative `r ∈ edgeReps` whose `{r, σ₁(r)}` edge does not touch `W`. -/
def coEdgeSet (W : List ℕ) : List ℕ :=
  edgeReps.filter fun r => !(W.contains r || W.contains (s1T.getD r 0))

private theorem s0_s1_tables_props :
    s0T.length = 120 ∧ s1T.length = 120 ∧
    (∀ i : Fin 120,
      let s0i := s0T.getD i 0
      let s0_2 := s0T.getD s0i 0
      let s0_3 := s0T.getD s0_2 0
      s0i < 120 ∧ s0_3 < 120 ∧ s0T.getD s0_3 0 = (i : ℕ)) ∧
    (∀ i : Fin 120, s1T.getD i 0 < 120 ∧ s1T.getD (s1T.getD i 0) 0 = (i : ℕ)) := by
  decide +kernel

private theorem edgeReps_orbit_cover :
    ∀ i : Fin 120,
      let j := s1T.getD i 0
      ∃ r ∈ edgeReps,
        ((i : ℕ) = r ∧ s1T.getD r 0 = j ∨ j = r ∧ s1T.getD r 0 = (i : ℕ)) ∧
        ∀ r' ∈ edgeReps, (r' = (i : ℕ) ∨ r' = j) → r' = r := by
  decide +kernel

private lemma list_contains_iff_mem (L : List ℕ) (x : ℕ) :
    L.contains x = true ↔ x ∈ L := by
  simp

private lemma coEdgeSet_hit_iff (W : List ℕ) (i : Fin 120) :
    ((coEdgeSet W).contains (i : ℕ) || (coEdgeSet W).contains (s1T.getD i 0)) =
      !(W.contains (i : ℕ) || W.contains (s1T.getD i 0)) := by
  obtain ⟨r, hrMem, hPair, hUniq⟩ := edgeReps_orbit_cover i
  have hLHS : ((coEdgeSet W).contains (i : ℕ) || (coEdgeSet W).contains (s1T.getD i 0)) = true ↔
      r ∈ coEdgeSet W := by
    simp only [Bool.or_eq_true, list_contains_iff_mem, coEdgeSet, List.mem_filter]
    constructor
    · rintro (⟨hiE, hiF⟩ | ⟨hjE, hjF⟩)
      · have hri := hUniq (i : ℕ) hiE (Or.inl rfl)
        subst hri; exact ⟨hiE, hiF⟩
      · have hrj := hUniq (s1T.getD i 0) hjE (Or.inr rfl)
        subst hrj; exact ⟨hjE, hjF⟩
    · rintro ⟨_, hrF⟩
      rcases hPair with ⟨rfl, _⟩ | ⟨hjr, _⟩
      · exact Or.inl ⟨hrMem, hrF⟩
      · subst hjr; exact Or.inr ⟨hrMem, hrF⟩
  have hRHS : r ∈ coEdgeSet W ↔
      (!(W.contains (i : ℕ) || W.contains (s1T.getD i 0))) = true := by
    simp only [coEdgeSet, List.mem_filter, hrMem, true_and]
    rcases hPair with ⟨rfl, _⟩ | ⟨hjr, hsr⟩
    · rfl
    · subst hjr
      rw [hsr, Bool.or_comm]
  have hIff : ((coEdgeSet W).contains (i : ℕ) || (coEdgeSet W).contains (s1T.getD i 0)) = true ↔
      (!(W.contains (i : ℕ) || W.contains (s1T.getD i 0))) = true := hLHS.trans hRHS
  cases h1 : ((coEdgeSet W).contains (i : ℕ) || (coEdgeSet W).contains (s1T.getD i 0)) <;>
    cases h2 : (!(W.contains (i : ℕ) || W.contains (s1T.getD i 0))) <;> simp_all

/-- **Universal Partial-Dual Face Theorem on Bring's Map (`fx2l` Part A, all `2⁶⁰` subsets):**
For *every* edge/dart subset `W : List ℕ`, Chmutov's partial-dual face permutation
`(σ₀ ∘ σ₁|_W) ∘ σ₁` equals `σ₀ ∘ σ₁|_{E \setminus W}` (`comp s0T (restr (coEdgeSet W))`). -/
theorem partial_dual_faces_all_subsets (W : List ℕ) :
    comp (comp s0T (restr W)) s1T = comp s0T (restr (coEdgeSet W)) := by
  unfold comp
  apply List.map_congr_left
  intro i hi
  rw [List.mem_range] at hi
  let fi : Fin 120 := ⟨i, hi⟩
  have hjLt : s1T.getD i 0 < 120 := (s0_s1_tables_props.2.2.2 fi).1
  have hjInv : s1T.getD (s1T.getD i 0) 0 = i := (s0_s1_tables_props.2.2.2 fi).2
  have hMapGet : ∀ (f : ℕ → ℕ) (k : ℕ), k < 120 → ((List.range 120).map f).getD k 0 = f k := by
    intro f k hk
    rw [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hk]
    rfl
  rw [hMapGet _ (s1T.getD i 0) hjLt]
  unfold restr
  rw [hMapGet _ (s1T.getD i 0) hjLt, hMapGet _ i hi]
  have hCo := coEdgeSet_hit_iff W fi
  change s0T.getD (if (W.contains (s1T.getD i 0) || W.contains (s1T.getD (s1T.getD i 0) 0)) = true
      then s1T.getD (s1T.getD i 0) 0 else s1T.getD i 0) 0 =
    s0T.getD (if ((coEdgeSet W).contains i || (coEdgeSet W).contains (s1T.getD i 0)) = true
      then s1T.getD i 0 else i) 0
  rw [hjInv, hCo, Bool.or_comm (W.contains (s1T.getD i 0)) (W.contains i)]
  cases (W.contains i || W.contains (s1T.getD i 0)) <;> rfl

/-- When `W = treeT`, `coEdgeSet treeT = coTree`, recovering `DartRibbon.partial_dual_faces`
directly from `partial_dual_faces_all_subsets`. -/
theorem coEdgeSet_treeT_eq_coTree : coEdgeSet treeT = coTree := by decide +kernel

/-! ### Constructive Permutation Orbit & Transposition Cycle-Surgery Theory -/

/-- The computable orbit `Finset` of `x : Fin n` under `σ : Equiv.Perm (Fin n)`:
the first `n` iterates `{σ^k(x) | 0 ≤ k < n}`. -/
@[irreducible]
def orbitFinset {n : ℕ} (σ : Equiv.Perm (Fin n)) (x : Fin n) : Finset (Fin n) :=
  (Finset.range n).image (fun k => (σ ^ k) x)

/-- The `Finset` of all distinct `σ`-cycles (orbits) on `Fin n`. -/
def orbitsOf {n : ℕ} (σ : Equiv.Perm (Fin n)) : Finset (Finset (Fin n)) :=
  Finset.univ.image (orbitFinset σ)

/-- Number of disjoint cycles of `σ : Equiv.Perm (Fin n)` (including `1`-cycles). -/
def permCycles {n : ℕ} (σ : Equiv.Perm (Fin n)) : ℕ :=
  (orbitsOf σ).card

lemma exists_pos_period_le {n : ℕ} (σ : Equiv.Perm (Fin n)) (x : Fin n) :
    ∃ m : ℕ, 1 ≤ m ∧ m ≤ n ∧ (σ ^ m) x = x := by
  have hCard : Fintype.card (Fin n) < Fintype.card (Fin (n + 1)) := by
    simp
  obtain ⟨i, j, hij, hEq⟩ :=
    Fintype.exists_ne_map_eq_of_card_lt (fun k : Fin (n + 1) => (σ ^ (k : ℕ)) x) hCard
  have hijVal : (i : ℕ) ≠ (j : ℕ) := fun h => hij (Fin.ext h)
  rcases lt_trichotomy (i : ℕ) (j : ℕ) with hlt | hsame | hgt
  · refine ⟨(j : ℕ) - (i : ℕ), by omega, by omega, ?_⟩
    have hSplit : (j : ℕ) = (i : ℕ) + ((j : ℕ) - (i : ℕ)) := by omega
    have hEq' : (σ ^ (i : ℕ)) ((σ ^ ((j : ℕ) - (i : ℕ))) x) = (σ ^ (i : ℕ)) x := by
      rw [← Equiv.Perm.mul_apply, ← pow_add, ← hSplit]
      exact hEq.symm
    exact (σ ^ (i : ℕ)).injective hEq'
  · exact absurd hsame hijVal
  · refine ⟨(i : ℕ) - (j : ℕ), by omega, by omega, ?_⟩
    have hSplit : (i : ℕ) = (j : ℕ) + ((i : ℕ) - (j : ℕ)) := by omega
    have hEq' : (σ ^ (j : ℕ)) ((σ ^ ((i : ℕ) - (j : ℕ))) x) = (σ ^ (j : ℕ)) x := by
      rw [← Equiv.Perm.mul_apply, ← pow_add, ← hSplit]
      exact hEq
    exact (σ ^ (j : ℕ)).injective hEq'

lemma pow_period_mul {n : ℕ} (σ : Equiv.Perm (Fin n)) (x : Fin n) {m : ℕ}
    (hm : (σ ^ m) x = x) (q : ℕ) : (σ ^ (m * q)) x = x := by
  induction q with
  | zero => simp
  | succ q ih =>
      rw [Nat.mul_succ, pow_add, Equiv.Perm.mul_apply, hm, ih]

lemma pow_mod_of_period {n : ℕ} (σ : Equiv.Perm (Fin n)) (x : Fin n) {m : ℕ}
    (hm : (σ ^ m) x = x) (k : ℕ) : (σ ^ k) x = (σ ^ (k % m)) x := by
  conv_lhs => rw [← Nat.mod_add_div k m]
  rw [pow_add, Equiv.Perm.mul_apply, pow_period_mul σ x hm (k / m)]

lemma mem_orbitFinset_iff {n : ℕ} (σ : Equiv.Perm (Fin n)) (x y : Fin n) :
    y ∈ orbitFinset σ x ↔ ∃ k : ℕ, (σ ^ k) x = y := by
  unfold orbitFinset
  constructor
  · intro hy
    simp only [Finset.mem_image, Finset.mem_range] at hy
    rcases hy with ⟨k, _, hk⟩
    exact ⟨k, hk⟩
  · rintro ⟨k, rfl⟩
    obtain ⟨m, hm1, hmn, hmEq⟩ := exists_pos_period_le σ x
    rw [pow_mod_of_period σ x hmEq k]
    simp only [Finset.mem_image, Finset.mem_range]
    exact ⟨k % m, Nat.lt_of_lt_of_le (Nat.mod_lt k (by omega)) hmn, rfl⟩

lemma self_mem_orbitFinset {n : ℕ} (σ : Equiv.Perm (Fin n)) (x : Fin n) :
    x ∈ orbitFinset σ x := by
  rw [mem_orbitFinset_iff]; exact ⟨0, rfl⟩

lemma orbitFinset_trans {n : ℕ} (σ : Equiv.Perm (Fin n)) {x y z : Fin n}
    (hxy : y ∈ orbitFinset σ x) (hyz : z ∈ orbitFinset σ y) : z ∈ orbitFinset σ x := by
  rw [mem_orbitFinset_iff] at hxy hyz ⊢
  rcases hxy with ⟨k1, rfl⟩
  rcases hyz with ⟨k2, rfl⟩
  exact ⟨k2 + k1, by rw [pow_add, Equiv.Perm.mul_apply]⟩

lemma orbitFinset_symm {n : ℕ} (σ : Equiv.Perm (Fin n)) {x y : Fin n}
    (hxy : y ∈ orbitFinset σ x) : x ∈ orbitFinset σ y := by
  rw [mem_orbitFinset_iff] at hxy ⊢
  rcases hxy with ⟨k, rfl⟩
  obtain ⟨m, hm1, _, hmEq⟩ := exists_pos_period_le σ x
  refine ⟨m * (k + 1) - k, ?_⟩
  have hSum : m * (k + 1) - k + k = m * (k + 1) := by
    have : 1 * (k + 1) ≤ m * (k + 1) := Nat.mul_le_mul_right (k + 1) hm1
    omega
  rw [← Equiv.Perm.mul_apply, ← pow_add, hSum]
  exact pow_period_mul σ x hmEq (k + 1)

lemma orbitFinset_eq_iff {n : ℕ} (σ : Equiv.Perm (Fin n)) (x y : Fin n) :
    orbitFinset σ x = orbitFinset σ y ↔ y ∈ orbitFinset σ x := by
  constructor
  · intro h; rw [h]; exact self_mem_orbitFinset σ y
  · intro hxy
    ext z
    constructor
    · intro hzx; exact orbitFinset_trans σ (orbitFinset_symm σ hxy) hzx
    · intro hzy; exact orbitFinset_trans σ hxy hzy

/-- Every orbit has a unique minimum element, giving the exact bijection between `orbitsOf σ`
and `{x : Fin n | ∀ y ∈ orbitFinset σ x, x ≤ y}` (matching `DartRibbon.cycles`). -/
theorem permCycles_eq_min_filter_card {n : ℕ} (σ : Equiv.Perm (Fin n)) :
    permCycles σ =
      ((Finset.univ : Finset (Fin n)).filter (fun x => ∀ y ∈ orbitFinset σ x, x ≤ y)).card := by
  unfold permCycles orbitsOf
  symm
  refine Finset.card_bij (fun x _ => orbitFinset σ x) ?_ ?_ ?_
  · intro x _
    exact Finset.mem_image_of_mem _ (Finset.mem_univ x)
  · intro x1 hx1 x2 hx2 hEq
    try dsimp only at hEq
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx1 hx2
    have h12 : x1 ≤ x2 := hx1 x2 (by rw [hEq]; exact self_mem_orbitFinset σ x2)
    have h21 : x2 ≤ x1 := hx2 x1 (by rw [← hEq]; exact self_mem_orbitFinset σ x1)
    exact le_antisymm h12 h21
  · intro O hO
    simp only [Finset.mem_image, Finset.mem_univ, true_and] at hO
    rcases hO with ⟨w, rfl⟩
    have hNonempty : (orbitFinset σ w).Nonempty := ⟨w, self_mem_orbitFinset σ w⟩
    let m := (orbitFinset σ w).min' hNonempty
    have hmMem : m ∈ orbitFinset σ w := Finset.min'_mem (orbitFinset σ w) hNonempty
    have hOrbEq : orbitFinset σ m = orbitFinset σ w :=
      ((orbitFinset_eq_iff σ w m).mpr hmMem).symm
    refine ⟨m, ?_, hOrbEq⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    intro y hy
    rw [hOrbEq] at hy
    exact Finset.min'_le (orbitFinset σ w) y hy

private lemma first_hit_other {n : ℕ} (σ : Equiv.Perm (Fin n)) {a b : Fin n}
    (hab : a ≠ b) (hb : b ∈ orbitFinset σ a) :
    ∃ r : ℕ, 1 ≤ r ∧ (σ ^ r) a = b ∧ ∀ k : ℕ, 1 ≤ k → k < r → (σ ^ k) a ≠ a ∧ (σ ^ k) a ≠ b := by
  rw [mem_orbitFinset_iff] at hb
  rcases hb with ⟨k0, hk0⟩
  have hk0Pos : 1 ≤ k0 := by
    rcases Nat.eq_zero_or_pos k0 with rfl | hpos
    · simp only [pow_zero, Equiv.Perm.coe_one, id_eq] at hk0
      exact absurd hk0 hab
    · exact hpos
  have hEx : ∃ k : ℕ, 1 ≤ k ∧ ((σ ^ k) a = a ∨ (σ ^ k) a = b) := ⟨k0, hk0Pos, Or.inr hk0⟩
  set r := Nat.find hEx
  obtain ⟨hr1, hrOr⟩ := Nat.find_spec hEx
  have hMin : ∀ k : ℕ, 1 ≤ k → k < r → (σ ^ k) a ≠ a ∧ (σ ^ k) a ≠ b := by
    intro k hk1 hkr
    have hNot := Nat.find_min hEx hkr
    exact ⟨fun ha => hNot ⟨hk1, Or.inl ha⟩, fun hb' => hNot ⟨hk1, Or.inr hb'⟩⟩
  rcases hrOr with hrA | hrB
  · exfalso
    have hNever : ∀ m : ℕ, (σ ^ m) a ≠ b := by
      intro m
      rw [pow_mod_of_period σ a hrA m]
      rcases Nat.eq_zero_or_pos (m % r) with h0 | hpos
      · rw [h0]; simpa using hab
      · exact (hMin (m % r) hpos (Nat.mod_lt m (by omega))).2
    exact hNever k0 hk0
  · exact ⟨r, hr1, hrB, hMin⟩

private lemma mul_swap_pow_along_segment {n : ℕ} (σ : Equiv.Perm (Fin n)) {a b u v : Fin n}
    (huSwap : Equiv.swap a b u = v) {r : ℕ}
    (hAvoid : ∀ k : ℕ, 1 ≤ k → k < r → (σ ^ k) v ≠ a ∧ (σ ^ k) v ≠ b) :
    ∀ k : ℕ, 1 ≤ k → k ≤ r → ((σ * Equiv.swap a b) ^ k) u = (σ ^ k) v := by
  intro k hk1 hkr
  induction k with
  | zero => omega
  | succ m ih =>
      rcases Nat.eq_zero_or_pos m with rfl | hmPos
      · simp [Equiv.Perm.mul_apply, huSwap]
      · have hmLt : m < r := by omega
        have hPrev := ih hmPos (by omega)
        have hAv := hAvoid m hmPos hmLt
        rw [pow_succ', Equiv.Perm.mul_apply, hPrev, Equiv.Perm.mul_apply,
          Equiv.swap_apply_of_ne_of_ne hAv.1 hAv.2, ← Equiv.Perm.mul_apply, ← pow_succ']

private lemma orbitFinset_mul_swap_off {n : ℕ} (σ : Equiv.Perm (Fin n)) {a b x : Fin n}
    (hxa : a ∉ orbitFinset σ x) (hxb : b ∉ orbitFinset σ x) :
    orbitFinset (σ * Equiv.swap a b) x = orbitFinset σ x := by
  have hPow : ∀ k : ℕ, ((σ * Equiv.swap a b) ^ k) x = (σ ^ k) x := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
        have hMem : (σ ^ k) x ∈ orbitFinset σ x := (mem_orbitFinset_iff σ x _).mpr ⟨k, rfl⟩
        have hNeA : (σ ^ k) x ≠ a := fun h => hxa (h ▸ hMem)
        have hNeB : (σ ^ k) x ≠ b := fun h => hxb (h ▸ hMem)
        rw [pow_succ', Equiv.Perm.mul_apply, ih, Equiv.Perm.mul_apply,
          Equiv.swap_apply_of_ne_of_ne hNeA hNeB, ← Equiv.Perm.mul_apply, ← pow_succ']
  ext y
  simp only [mem_orbitFinset_iff, hPow]

/-- **Split Case of Permutation Transposition Surgery:**
If `a ≠ b` and `b ∈ orbitFinset σ a`, right-multiplying `σ` by `Equiv.swap a b` splits the joint
cycle into two distinct cycles (`a` and `b` become separated) and increments `permCycles` by `+1`. -/
theorem permCycles_mul_swap_of_mem_orbit {n : ℕ} (σ : Equiv.Perm (Fin n)) {a b : Fin n}
    (hab : a ≠ b) (hb : b ∈ orbitFinset σ a) :
    permCycles (σ * Equiv.swap a b) = permCycles σ + 1 ∧
      b ∉ orbitFinset (σ * Equiv.swap a b) a := by
  set τ := σ * Equiv.swap a b
  have haInB : a ∈ orbitFinset σ b := orbitFinset_symm σ hb
  obtain ⟨r, hr1, hrEq, hrMin⟩ := first_hit_other σ hab hb
  obtain ⟨s, hs1, hsEq, hsMin⟩ := first_hit_other σ hab.symm haInB
  have hsMin' : ∀ k : ℕ, 1 ≤ k → k < s → (σ ^ k) b ≠ a ∧ (σ ^ k) b ≠ b :=
    fun k hk1 hks => (hsMin k hk1 hks).symm
  have hTauB : ∀ k : ℕ, 1 ≤ k → k ≤ r → (τ ^ k) b = (σ ^ k) a :=
    mul_swap_pow_along_segment σ (Equiv.swap_apply_right a b) hrMin
  have hTauA : ∀ k : ℕ, 1 ≤ k → k ≤ s → (τ ^ k) a = (σ ^ k) b :=
    mul_swap_pow_along_segment σ (Equiv.swap_apply_left a b) hsMin'
  have hPeriodB : (τ ^ r) b = b := by rw [hTauB r hr1 (le_refl r), hrEq]
  have hPeriodA : (τ ^ s) a = a := by rw [hTauA s hs1 (le_refl s), hsEq]
  have hbNotOrbA : b ∉ orbitFinset τ a := by
    rw [mem_orbitFinset_iff]
    rintro ⟨k, hk⟩
    rw [pow_mod_of_period τ a hPeriodA k] at hk
    rcases Nat.eq_zero_or_pos (k % s) with h0 | hpos
    · rw [h0] at hk; exact hab hk
    · have hLt : k % s < s := Nat.mod_lt k (by omega)
      rw [hTauA (k % s) hpos (le_of_lt hLt)] at hk
      exact (hsMin (k % s) hpos hLt).1 hk
  have hUnion : orbitFinset σ a = orbitFinset τ a ∪ orbitFinset τ b := by
    ext y
    simp only [Finset.mem_union]
    constructor
    · intro hy
      rw [mem_orbitFinset_iff] at hy
      rcases hy with ⟨k, rfl⟩
      have hPerSigma : (σ ^ (r + s)) a = a := by
        rw [add_comm, pow_add, Equiv.Perm.mul_apply, hrEq, hsEq]
      rw [pow_mod_of_period σ a hPerSigma k]
      set m := k % (r + s)
      have hmLt : m < r + s := Nat.mod_lt k (by omega)
      rcases Nat.eq_zero_or_pos m with hm0 | hmPos
      · left; rw [hm0]; simpa using self_mem_orbitFinset τ a
      · by_cases hmr : m ≤ r
        · right
          rw [mem_orbitFinset_iff]
          exact ⟨m, hTauB m hmPos hmr⟩
        · left
          have hms1 : 1 ≤ m - r := by omega
          have hmsLe : m - r ≤ s := by omega
          have hSplitM : m = (m - r) + r := by omega
          rw [hSplitM, pow_add, Equiv.Perm.mul_apply, hrEq, mem_orbitFinset_iff]
          exact ⟨m - r, hTauA (m - r) hms1 hmsLe⟩
    · rintro (hyA | hyB)
      · rw [mem_orbitFinset_iff] at hyA
        rcases hyA with ⟨k, rfl⟩
        rw [pow_mod_of_period τ a hPeriodA k]
        rcases Nat.eq_zero_or_pos (k % s) with h0 | hpos
        · rw [h0]; simpa using self_mem_orbitFinset σ a
        · have hLt : k % s < s := Nat.mod_lt k (by omega)
          rw [hTauA (k % s) hpos (le_of_lt hLt)]
          exact orbitFinset_trans σ hb ((mem_orbitFinset_iff σ b _).mpr ⟨k % s, rfl⟩)
      · rw [mem_orbitFinset_iff] at hyB
        rcases hyB with ⟨k, rfl⟩
        rw [pow_mod_of_period τ b hPeriodB k]
        rcases Nat.eq_zero_or_pos (k % r) with h0 | hpos
        · rw [h0]; simpa using hb
        · have hLt : k % r < r := Nat.mod_lt k (by omega)
          rw [hTauB (k % r) hpos (le_of_lt hLt)]
          exact (mem_orbitFinset_iff σ a _).mpr ⟨k % r, rfl⟩
  let S_off : Finset (Finset (Fin n)) :=
    ((Finset.univ : Finset (Fin n)).filter (fun x => x ∉ orbitFinset σ a)).image (orbitFinset σ)
  have hSigmaDecomp : orbitsOf σ = insert (orbitFinset σ a) S_off := by
    ext O
    simp only [orbitsOf, S_off, Finset.mem_insert, Finset.mem_image, Finset.mem_filter,
      Finset.mem_univ, true_and]
    constructor
    · rintro ⟨x, rfl⟩
      by_cases hx : x ∈ orbitFinset σ a
      · left; exact ((orbitFinset_eq_iff σ a x).mpr hx).symm
      · right; exact ⟨x, hx, rfl⟩
    · rintro (rfl | ⟨x, _, rfl⟩)
      · exact ⟨a, rfl⟩
      · exact ⟨x, rfl⟩
  have hTauDecomp : orbitsOf τ = insert (orbitFinset τ a) (insert (orbitFinset τ b) S_off) := by
    ext O
    simp only [orbitsOf, S_off, Finset.mem_insert, Finset.mem_image, Finset.mem_filter,
      Finset.mem_univ, true_and]
    constructor
    · rintro ⟨x, rfl⟩
      by_cases hx : x ∈ orbitFinset σ a
      · rw [hUnion, Finset.mem_union] at hx
        rcases hx with hxA | hxB
        · left; exact ((orbitFinset_eq_iff τ a x).mpr hxA).symm
        · right; left; exact ((orbitFinset_eq_iff τ b x).mpr hxB).symm
      · right; right
        have hxa : a ∉ orbitFinset σ x := fun h => hx (orbitFinset_symm σ h)
        have hxb : b ∉ orbitFinset σ x := fun h => hx (orbitFinset_trans σ hb (orbitFinset_symm σ h))
        exact ⟨x, hx, (orbitFinset_mul_swap_off σ hxa hxb).symm⟩
    · rintro (rfl | rfl | ⟨x, hx, rfl⟩)
      · exact ⟨a, rfl⟩
      · exact ⟨b, rfl⟩
      · have hxa : a ∉ orbitFinset σ x := fun h => hx (orbitFinset_symm σ h)
        have hxb : b ∉ orbitFinset σ x := fun h => hx (orbitFinset_trans σ hb (orbitFinset_symm σ h))
        exact ⟨x, orbitFinset_mul_swap_off σ hxa hxb⟩
  have hNotMemSigma : orbitFinset σ a ∉ S_off := by
    simp only [S_off, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
    rintro ⟨x, hx, hEq⟩
    exact hx (by rw [← hEq]; exact self_mem_orbitFinset σ x)
  have hNotMemTauB : orbitFinset τ b ∉ S_off := by
    simp only [S_off, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
    rintro ⟨x, hx, hEq⟩
    have hbInX : b ∈ orbitFinset σ x := by rw [hEq]; exact self_mem_orbitFinset τ b
    exact hx (orbitFinset_trans σ hb (orbitFinset_symm σ hbInX))
  have hNotMemTauA : orbitFinset τ a ∉ insert (orbitFinset τ b) S_off := by
    simp only [Finset.mem_insert]
    rintro (hEqAB | hInOff)
    · exact hbNotOrbA (by rw [hEqAB]; exact self_mem_orbitFinset τ b)
    · simp only [S_off, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and] at hInOff
      rcases hInOff with ⟨x, hx, hEq⟩
      have haInX : a ∈ orbitFinset σ x := by rw [hEq]; exact self_mem_orbitFinset τ a
      exact hx (orbitFinset_symm σ haInX)
  have hCardSigma : permCycles σ = S_off.card + 1 := by
    unfold permCycles
    rw [hSigmaDecomp, Finset.card_insert_of_notMem hNotMemSigma]
  have hCardTau : permCycles τ = S_off.card + 2 := by
    unfold permCycles
    rw [hTauDecomp, Finset.card_insert_of_notMem hNotMemTauA,
      Finset.card_insert_of_notMem hNotMemTauB]
  exact ⟨by rw [hCardTau, hCardSigma], hbNotOrbA⟩

/-- **Merge Case & Full Transposition Cycle-Surgery Dichotomy (`fx2l` Core Engine):**
For any `σ : Equiv.Perm (Fin n)` and `a ≠ b`:
- if `b ∈ orbitFinset σ a`, `permCycles (σ * swap a b) = permCycles σ + 1`;
- if `b ∉ orbitFinset σ a`, `permCycles (σ * swap a b) + 1 = permCycles σ`. -/
theorem permCycles_mul_swap_dichotomy {n : ℕ} (σ : Equiv.Perm (Fin n)) {a b : Fin n}
    (hab : a ≠ b) :
    (b ∈ orbitFinset σ a → permCycles (σ * Equiv.swap a b) = permCycles σ + 1) ∧
    (b ∉ orbitFinset σ a → permCycles (σ * Equiv.swap a b) + 1 = permCycles σ) := by
  refine ⟨fun hb => (permCycles_mul_swap_of_mem_orbit σ hab hb).1, fun hnb => ?_⟩
  set τ := σ * Equiv.swap a b
  obtain ⟨m0, hm0Pos, _, hm0Eq⟩ := exists_pos_period_le σ b
  have hEx : ∃ m : ℕ, 1 ≤ m ∧ (σ ^ m) b = b := ⟨m0, hm0Pos, hm0Eq⟩
  set m := Nat.find hEx
  obtain ⟨hm1, hmEq⟩ := Nat.find_spec hEx
  have hAvoid : ∀ k : ℕ, 1 ≤ k → k < m → (σ ^ k) b ≠ a ∧ (σ ^ k) b ≠ b := by
    intro k hk1 hkm
    refine ⟨?_, fun hb' => Nat.find_min hEx hkm ⟨hk1, hb'⟩⟩
    intro ha'
    apply hnb
    exact orbitFinset_symm σ ((mem_orbitFinset_iff σ b a).mpr ⟨k, ha'⟩)
  have hTauPow : (τ ^ m) a = b := by
    rw [mul_swap_pow_along_segment σ (Equiv.swap_apply_left a b) hAvoid m hm1 (le_refl m), hmEq]
  have hbInTau : b ∈ orbitFinset τ a := (mem_orbitFinset_iff τ a b).mpr ⟨m, hTauPow⟩
  have hInv : τ * Equiv.swap a b = σ := by
    rw [mul_assoc, Equiv.swap_mul_self, mul_one]
  have hBack := (permCycles_mul_swap_of_mem_orbit τ hab hbInTau).1
  rw [hInv] at hBack
  exact hBack.symm

/-! ### Specialisation to Bring's `120`-Dart Ribbon Graph & Connected Components on `30` Vertices -/

/-- Canonical ordered list of representative darts for an edge subset `F : Finset (Fin 60)`. -/
def edgeRepList (F : Finset (Fin 60)) : List ℕ :=
  (List.finRange 60).filterMap fun e =>
    if e ∈ F then some (edgeReps.getD (e : ℕ) 0) else none

/-- Encoding a permutation `σ : Equiv.Perm (Fin 120)` as its `120`-entry image list. -/
def listOfPerm120 (σ : Equiv.Perm (Fin 120)) : List ℕ :=
  (List.range 120).map fun i => if h : i < 120 then (σ ⟨i, h⟩ : ℕ) else 0

/-- Computable `σ₀ : Equiv.Perm (Fin 120)` using `σ₀⁻¹ = σ₀³` (`σ₀⁴ = 1`). -/
def s0Perm : Equiv.Perm (Fin 120) where
  toFun i := ⟨s0T.getD i 0, (s0_s1_tables_props.2.2.1 i).1⟩
  invFun i := ⟨s0T.getD (s0T.getD (s0T.getD i 0) 0) 0, (s0_s1_tables_props.2.2.1 i).2.1⟩
  left_inv i := by revert i; decide +kernel
  right_inv i := by revert i; decide +kernel

/-- Computable `σ₁ : Equiv.Perm (Fin 120)` (`σ₁² = 1`). -/
def s1Perm : Equiv.Perm (Fin 120) where
  toFun i := ⟨s1T.getD i 0, (s0_s1_tables_props.2.2.2 i).1⟩
  invFun i := ⟨s1T.getD i 0, (s0_s1_tables_props.2.2.2 i).1⟩
  left_inv i := by ext; exact (s0_s1_tables_props.2.2.2 i).2
  right_inv i := by ext; exact (s0_s1_tables_props.2.2.2 i).2

private lemma s1Perm_invol (d : Fin 120) : s1Perm (s1Perm d) = d :=
  s1Perm.left_inv d

private lemma s1Perm_eq_of_eq_s1Perm {x y : Fin 120} (h : x = s1Perm y) : s1Perm x = y := by
  rw [h, s1Perm_invol]

private theorem edgeReps_lt120 : ∀ e : Fin 60, edgeReps.getD e 0 < 120 := by decide +kernel

/-- Representative dart `r_e ∈ Fin 120` of edge `e : Fin 60`. -/
def repDart (e : Fin 60) : Fin 120 := ⟨edgeReps.getD e 0, edgeReps_lt120 e⟩

/-- Edge index `0..59` of a dart `d : Fin 120`. -/
def dartEdge (d : Fin 120) : Fin 60 :=
  ⟨AmpereWire.eIdx d, by revert d; decide +kernel⟩

private theorem dartEdge_props :
    (∀ d : Fin 120, dartEdge (s1Perm d) = dartEdge d) ∧
    (∀ e : Fin 60, dartEdge (repDart e) = e ∧ s1Perm (repDart e) ≠ repDart e) ∧
    (∀ d : Fin 120, d = repDart (dartEdge d) ∨ d = s1Perm (repDart (dartEdge d))) := by
  decide +kernel

/-- Restricted edge involution `σ₁|_F : Equiv.Perm (Fin 120)` for `F : Finset (Fin 60)`. -/
def restrPerm (F : Finset (Fin 60)) : Equiv.Perm (Fin 120) where
  toFun d := if dartEdge d ∈ F then s1Perm d else d
  invFun d := if dartEdge d ∈ F then s1Perm d else d
  left_inv d := by
    by_cases h : dartEdge d ∈ F
    · simp [h, dartEdge_props.1 d, s1Perm_invol]
    · simp [h]
  right_inv d := by
    by_cases h : dartEdge d ∈ F
    · simp [h, dartEdge_props.1 d, s1Perm_invol]
    · simp [h]

/-- Boundary permutation `φ_F = σ₀ ∘ σ₁|_F : Equiv.Perm (Fin 120)`. -/
def phiPerm (F : Finset (Fin 60)) : Equiv.Perm (Fin 120) :=
  s0Perm * restrPerm F

lemma phiPerm_insert (F : Finset (Fin 60)) {e : Fin 60} (he : e ∉ F) :
    phiPerm (insert e F) = phiPerm F * Equiv.swap (repDart e) (s1Perm (repDart e)) := by
  ext d
  simp only [phiPerm, Equiv.Perm.mul_apply, restrPerm, Equiv.coe_fn_mk, Finset.mem_insert]
  congr 1
  by_cases hde : dartEdge d = e
  · have hEdgeRep : dartEdge (repDart e) = e := (dartEdge_props.2.1 e).1
    have hEdgeS1 : dartEdge (s1Perm (repDart e)) = e := by
      rw [dartEdge_props.1, hEdgeRep]
    rcases dartEdge_props.2.2 d with hdRep | hdS1
    · rw [hdRep, hde]
      simp [hEdgeRep, hEdgeS1, he, Equiv.swap_apply_left]
    · rw [hdS1, hde]
      simp [hEdgeRep, hEdgeS1, he, Equiv.swap_apply_right, s1Perm_invol]
  · have hNe1 : d ≠ repDart e := fun h => hde (by rw [h, (dartEdge_props.2.1 e).1])
    have hNe2 : d ≠ s1Perm (repDart e) := fun h =>
      hde (by rw [h, dartEdge_props.1, (dartEdge_props.2.1 e).1])
    rw [Equiv.swap_apply_of_ne_of_ne hNe1 hNe2]
    simp [hde]

private lemma listOfPerm120_getD (σ : Equiv.Perm (Fin 120)) (d : Fin 120) :
    (listOfPerm120 σ).getD (d : ℕ) 0 = (σ d : ℕ) := by
  unfold listOfPerm120
  rw [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range d.isLt]
  simp [d.isLt]

private lemma orbitList_foldl_spec (σ : Equiv.Perm (Fin 120)) (d : Fin 120) :
    ∀ (m : ℕ) (acc : List ℕ) (k0 : ℕ),
      let step := fun (st : List ℕ × ℕ) (_ : ℕ) =>
        (st.2 :: st.1, (listOfPerm120 σ).getD st.2 0)
      let res := (List.range m).foldl step (acc, ((σ ^ k0) d : ℕ))
      res.2 = ((σ ^ (k0 + m)) d : ℕ) ∧
      ∀ z : ℕ, z ∈ res.1 ↔ z ∈ acc ∨ ∃ j < m, z = ((σ ^ (k0 + j)) d : ℕ) := by
  intro m
  induction m with
  | zero =>
      intro acc k0
      simp
  | succ m ih =>
      intro acc k0
      simp only [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil]
      obtain ⟨hSnd, hFst⟩ := ih acc k0
      rw [hSnd, listOfPerm120_getD σ ((σ ^ (k0 + m)) d)]
      have hNext : (σ ((σ ^ (k0 + m)) d) : ℕ) = ((σ ^ (k0 + (m + 1))) d : ℕ) := by
        rw [← Nat.add_assoc, pow_succ', Equiv.Perm.mul_apply]
      refine ⟨hNext, fun z => ?_⟩
      simp only [List.mem_cons, hFst]
      constructor
      · rintro (rfl | hAcc | ⟨j, hjm, rfl⟩)
        · exact Or.inr ⟨m, Nat.lt_succ_self m, rfl⟩
        · exact Or.inl hAcc
        · exact Or.inr ⟨j, Nat.lt_succ_of_lt hjm, rfl⟩
      · rintro (hAcc | ⟨j, hjSucc, rfl⟩)
        · exact Or.inr (Or.inl hAcc)
        · rcases Nat.lt_succ_iff_lt_or_eq.mp hjSucc with hjm | rfl
          · exact Or.inr (Or.inr ⟨j, hjm, rfl⟩)
          · exact Or.inl rfl

/-- Exact equality between `DartRibbon.cycles (listOfPerm120 σ)` and `permCycles σ`. -/
theorem cycles_listOfPerm120_eq_permCycles (σ : Equiv.Perm (Fin 120)) :
    DartRibbon.cycles (listOfPerm120 σ) = permCycles σ := by
  rw [permCycles_eq_min_filter_card]
  unfold DartRibbon.cycles DartRibbon.orbitList
  have hPred : ∀ d : Fin 120,
      ((((List.range 120).foldl
        (fun (acc : List ℕ × ℕ) _ => (acc.2 :: acc.1, (listOfPerm120 σ).getD acc.2 0))
        ([], (d : ℕ))).1).all ((d : ℕ) ≤ ·) = true) ↔
      (∀ y ∈ orbitFinset σ d, d ≤ y) := by
    intro d
    have hSpec := (orbitList_foldl_spec σ d 120 [] 0).2
    simp only [pow_zero, Equiv.Perm.coe_one, id_eq, zero_add, List.not_mem_nil, false_or] at hSpec
    have hMemOrb : ∀ y : Fin 120, y ∈ orbitFinset σ d ↔ ∃ j < 120, (σ ^ j) d = y := by
      intro y; unfold orbitFinset; simp
    simp only [List.all_eq_true, decide_eq_true_eq, hSpec, hMemOrb, Fin.le_iff_val_le_val]
    constructor
    · intro h y ⟨j, hj, hy⟩
      subst hy
      exact h ((σ ^ j) d : ℕ) ⟨j, hj, rfl⟩
    · intro h z ⟨j, hj, hz⟩
      subst hz
      exact h ((σ ^ j) d) ⟨j, hj, rfl⟩
  have hRange : List.range 120 = (List.finRange 120).map Fin.val := by
    exact (List.map_coe_finRange_eq_range).symm
  rw [hRange, List.filter_map, List.length_map]
  have hFinUniv : (Finset.univ : Finset (Fin 120)).filter (fun d => ∀ y ∈ orbitFinset σ d, d ≤ y) =
      ((List.finRange 120).filter (fun d => decide (∀ y ∈ orbitFinset σ d, d ≤ y))).toFinset := by
    ext d
    simp
  rw [hFinUniv, List.card_toFinset, List.dedup_eq_self.mpr ((List.nodup_finRange 120).filter _)]
  refine congrArg List.length (List.filter_congr fun d _ => ?_)
  dsimp only [Function.comp_apply]
  rw [Bool.eq_iff_iff, decide_eq_true_eq]
  exact hPred d

/-- Exact equality between `DartRibbon.bc (edgeRepList F)` and `permCycles (phiPerm F)` for every
subset `F : Finset (Fin 60)` of the `60` Bring edges. -/
theorem bc_edgeRepList_eq_permCycles (F : Finset (Fin 60)) :
    DartRibbon.bc (edgeRepList F) = permCycles (phiPerm F) := by
  suffices hList : comp s0T (restr (edgeRepList F)) = listOfPerm120 (phiPerm F) by
    unfold DartRibbon.bc
    rw [hList, cycles_listOfPerm120_eq_permCycles]
  unfold comp listOfPerm120
  apply List.map_congr_left
  intro i hi
  rw [List.mem_range] at hi
  let d : Fin 120 := ⟨i, hi⟩
  have hMemRep : ∀ r : ℕ, r ∈ edgeRepList F ↔ ∃ e ∈ F, r = (repDart e : ℕ) := by
    intro r
    simp only [edgeRepList, List.mem_filterMap, List.mem_finRange, true_and]
    constructor
    · rintro ⟨e, hOpt⟩
      split_ifs at hOpt with heF
      · simp only [Option.some.injEq] at hOpt
        exact ⟨e, heF, hOpt.symm⟩
    · rintro ⟨e, heF, rfl⟩
      exact ⟨e, by simp [heF, repDart]⟩
  have hHitIff : ((edgeRepList F).contains i || (edgeRepList F).contains (s1T.getD i 0)) = true ↔
      dartEdge d ∈ F := by
    simp only [Bool.or_eq_true, list_contains_iff_mem, hMemRep]
    constructor
    · rintro (⟨e, heF, hiEq⟩ | ⟨e, heF, hjEq⟩)
      · have hdEq : d = repDart e := Fin.ext hiEq
        rw [hdEq, (dartEdge_props.2.1 e).1]; exact heF
      · have hsEq : s1Perm d = repDart e := Fin.ext hjEq
        have : dartEdge (s1Perm d) = e := by rw [hsEq, (dartEdge_props.2.1 e).1]
        rw [dartEdge_props.1 d] at this
        rw [this]; exact heF
    · intro hdF
      rcases dartEdge_props.2.2 d with hdRep | hdS1
      · left; exact ⟨dartEdge d, hdF, congrArg Fin.val hdRep⟩
      · right
        have hs1 : s1Perm d = repDart (dartEdge d) := s1Perm_eq_of_eq_s1Perm hdS1
        exact ⟨dartEdge d, hdF, congrArg Fin.val hs1⟩
  have hRestrGet : (restr (edgeRepList F)).getD i 0 = (restrPerm F d : ℕ) := by
    unfold restr
    rw [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hi]
    dsimp only [Option.map_some, Option.getD_some]
    unfold restrPerm
    dsimp only [Equiv.coe_fn_mk]
    by_cases hdF : dartEdge d ∈ F
    · have hTrue : ((edgeRepList F).contains i || (edgeRepList F).contains (s1T.getD i 0)) = true :=
        hHitIff.mpr hdF
      rw [hTrue]
      simp [hdF, s1Perm, d]
    · have hFalse : ((edgeRepList F).contains i || (edgeRepList F).contains (s1T.getD i 0)) = false := by
        cases hB : ((edgeRepList F).contains i || (edgeRepList F).contains (s1T.getD i 0))
        · rfl
        · exact absurd (hHitIff.mp hB) hdF
      rw [hFalse]
      simp [hdF, d]
  simp only [hi, ↓reduceDIte, hRestrGet]
  rfl

/-! ### Constructive Vertex Connected Components on `Fin 30` -/

private theorem vOf_lt30 : ∀ d : Fin 120, DartRibbon.vOf d < 30 := by decide +kernel

/-- Vertex projection `vOfFin : Fin 120 → Fin 30`. -/
def vOfFin (d : Fin 120) : Fin 30 := ⟨DartRibbon.vOf d, vOf_lt30 d⟩

private theorem vOfFin_s0Perm (d : Fin 120) : vOfFin (s0Perm d) = vOfFin d := by
  revert d; decide +kernel

/-- Undirected edge incidence between two vertices `u, v : Fin 30` along an edge `e : Fin 60`. -/
def edgeJoins (e : Fin 60) (u v : Fin 30) : Prop :=
  (vOfFin (repDart e) = u ∧ vOfFin (s1Perm (repDart e)) = v) ∨
  (vOfFin (repDart e) = v ∧ vOfFin (s1Perm (repDart e)) = u)

instance instDecidableEdgeJoins (e : Fin 60) (u v : Fin 30) : Decidable (edgeJoins e u v) := by
  unfold edgeJoins; infer_instance

lemma edgeJoins_symm (e : Fin 60) {u v : Fin 30} (h : edgeJoins e u v) : edgeJoins e v u :=
  h.symm

/-- Single-step BFS neighbourhood expansion of `S : Finset (Fin 30)` along edges in `F`. -/
def stepVertices (F : Finset (Fin 60)) (S : Finset (Fin 30)) : Finset (Fin 30) :=
  S ∪ Finset.univ.filter (fun v => ∃ u ∈ S, ∃ e ∈ F, edgeJoins e u v)

/-- Constructive connected component of `u : Fin 30` in the spanning subgraph `(V, F)`
(`30` rounds of `stepVertices F` from `{u}`). -/
@[irreducible]
def compFinset (F : Finset (Fin 60)) (u : Fin 30) : Finset (Fin 30) :=
  (stepVertices F)^[30] {u}

/-- Number of connected components `k(F)` of the spanning subgraph `(V, F)` on Bring's `30` vertices. -/
def numComps (F : Finset (Fin 60)) : ℕ :=
  (Finset.univ.image (compFinset F)).card

lemma subset_stepVertices (F : Finset (Fin 60)) (S : Finset (Fin 30)) :
    S ⊆ stepVertices F S := Finset.subset_union_left

lemma stepVertices_mono (F : Finset (Fin 60)) {S T : Finset (Fin 30)} (hST : S ⊆ T) :
    stepVertices F S ⊆ stepVertices F T := by
  intro v hv
  simp only [stepVertices, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and] at hv ⊢
  rcases hv with hvS | ⟨u, huS, e, heF, hJoin⟩
  · exact Or.inl (hST hvS)
  · exact Or.inr ⟨u, hST huS, e, heF, hJoin⟩

lemma stepVertices_iterate_stabilises (F : Finset (Fin 60)) (u : Fin 30) :
    stepVertices F (compFinset F u) = compFinset F u := by
  unfold compFinset
  let seq : ℕ → Finset (Fin 30) := fun k => (stepVertices F)^[k] {u}
  have hSeqSucc : ∀ k, seq (k + 1) = stepVertices F (seq k) :=
    fun k => Function.iterate_succ_apply' (stepVertices F) k {u}
  have hSub : ∀ k, seq k ⊆ seq (k + 1) := by
    intro k; rw [hSeqSucc k]; exact subset_stepVertices F _
  have hCardPos : 1 ≤ (seq 0).card := by simp [seq]
  have hCardTop : (seq 30).card ≤ 30 := by
    calc (seq 30).card ≤ (Finset.univ : Finset (Fin 30)).card := Finset.card_le_univ _
      _ = 30 := by simp
  by_contra hNotEq
  have hStrictAll : ∀ k < 30, (seq k).card < (seq (k + 1)).card := by
    intro k hk
    by_contra hNotLt
    have hLe : (seq k).card ≤ (seq (k + 1)).card := Finset.card_le_card (hSub k)
    have hEqSet : seq (k + 1) = seq k :=
      (Finset.eq_of_subset_of_card_le (hSub k) (by omega)).symm
    have hFixStep : stepVertices F (seq k) = seq k := by
      rw [← hSeqSucc k, hEqSet]
    have hStay : ∀ d : ℕ, seq (k + d) = seq k := by
      intro d
      induction d with
      | zero => rfl
      | succ d ih =>
          rw [← Nat.add_assoc, hSeqSucc (k + d), ih, hFixStep]
    have hEq30 : seq 30 = seq k := by
      have hkSplit : k + (30 - k) = 30 := by omega
      have := hStay (30 - k)
      rwa [hkSplit] at this
    apply hNotEq
    change stepVertices F (seq 30) = seq 30
    rw [hEq30, hFixStep]
  have hBound : ∀ k ≤ 30, 1 + k ≤ (seq k).card := by
    intro k hk
    induction k with
    | zero => simpa using hCardPos
    | succ k ih =>
        have ih' := ih (by omega)
        have hLt := hStrictAll k (by omega)
        omega
  have := hBound 30 (le_refl 30)
  omega

lemma self_mem_compFinset (F : Finset (Fin 60)) (u : Fin 30) : u ∈ compFinset F u := by
  unfold compFinset
  have hSub : ∀ k, ({u} : Finset (Fin 30)) ⊆ (stepVertices F)^[k] {u} := by
    intro k
    induction k with
    | zero => exact Finset.Subset.refl _
    | succ k ih =>
        rw [Function.iterate_succ_apply']
        exact ih.trans (subset_stepVertices F _)
  exact hSub 30 (Finset.mem_singleton_self u)

lemma compFinset_closed (F : Finset (Fin 60)) {u x y : Fin 30} {e : Fin 60}
    (hx : x ∈ compFinset F u) (he : e ∈ F) (hJoin : edgeJoins e x y) :
    y ∈ compFinset F u := by
  rw [← stepVertices_iterate_stabilises F u]
  simp only [stepVertices, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
  exact Or.inr ⟨x, hx, e, he, hJoin⟩

lemma compFinset_subset_closed (F : Finset (Fin 60)) {u : Fin 30} {T : Finset (Fin 30)}
    (huT : u ∈ T) (hClosed : ∀ x ∈ T, ∀ y : Fin 30, ∀ e ∈ F, edgeJoins e x y → y ∈ T) :
    compFinset F u ⊆ T := by
  unfold compFinset
  have hStepT : stepVertices F T ⊆ T := by
    intro v hv
    simp only [stepVertices, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and] at hv
    rcases hv with hvT | ⟨x, hxT, e, heF, hJoin⟩
    · exact hvT
    · exact hClosed x hxT v e heF hJoin
  have hIter : ∀ k, (stepVertices F)^[k] {u} ⊆ T := by
    intro k
    induction k with
    | zero => simpa using huT
    | succ k ih =>
        rw [Function.iterate_succ_apply']
        exact (stepVertices_mono F ih).trans hStepT
  exact hIter 30

lemma compFinset_trans (F : Finset (Fin 60)) {u v w : Fin 30}
    (huv : v ∈ compFinset F u) (hvw : w ∈ compFinset F v) : w ∈ compFinset F u :=
  compFinset_subset_closed F huv (fun _ hx _ _ he hJ => compFinset_closed F hx he hJ) hvw

lemma compFinset_symm (F : Finset (Fin 60)) {u v : Fin 30}
    (huv : v ∈ compFinset F u) : u ∈ compFinset F v := by
  let Back : Finset (Fin 30) := Finset.univ.filter (fun x => u ∈ compFinset F x)
  have huBack : u ∈ Back := by
    simp [Back, self_mem_compFinset]
  have hBackClosed : ∀ x ∈ Back, ∀ y : Fin 30, ∀ e ∈ F, edgeJoins e x y → y ∈ Back := by
    intro x hx y e he hJoin
    simp only [Back, Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
    have hxInY : x ∈ compFinset F y :=
      compFinset_closed F (self_mem_compFinset F y) he (edgeJoins_symm e hJoin)
    exact compFinset_trans F hxInY hx
  have hvBack : v ∈ Back := compFinset_subset_closed F huBack hBackClosed huv
  simpa [Back] using hvBack

lemma compFinset_eq_iff (F : Finset (Fin 60)) (u v : Fin 30) :
    compFinset F u = compFinset F v ↔ v ∈ compFinset F u := by
  constructor
  · intro h; rw [h]; exact self_mem_compFinset F v
  · intro huv
    ext w
    exact ⟨fun hwu => compFinset_trans F (compFinset_symm F huv) hwu,
      fun hwv => compFinset_trans F huv hwv⟩

/-- **Topological Bridge Lemma:** If two darts lie in the same boundary cycle of `φ_F = σ₀ ∘ σ₁|_F`,
their vertices MUST lie in the same connected component of `(V, F)`. -/
lemma vOfFin_mem_compFinset_of_mem_orbit (F : Finset (Fin 60)) {d d' : Fin 120}
    (hOrb : d' ∈ orbitFinset (phiPerm F) d) :
    vOfFin d' ∈ compFinset F (vOfFin d) := by
  rw [mem_orbitFinset_iff] at hOrb
  rcases hOrb with ⟨k, rfl⟩
  induction k with
  | zero => simpa using self_mem_compFinset F (vOfFin d)
  | succ k ih =>
      rw [pow_succ', Equiv.Perm.mul_apply]
      let x := (phiPerm F ^ k) d
      change vOfFin (s0Perm (restrPerm F x)) ∈ compFinset F (vOfFin d)
      rw [vOfFin_s0Perm]
      unfold restrPerm
      dsimp only [Equiv.coe_fn_mk]
      by_cases hxF : dartEdge x ∈ F
      · simp only [hxF, ↓reduceIte]
        have hJoin : edgeJoins (dartEdge x) (vOfFin x) (vOfFin (s1Perm x)) := by
          rcases dartEdge_props.2.2 x with hxRep | hxS1
          · left; exact ⟨congrArg vOfFin hxRep.symm, congrArg (vOfFin ∘ s1Perm) hxRep.symm⟩
          · right
            have hs1x : s1Perm x = repDart (dartEdge x) := s1Perm_eq_of_eq_s1Perm hxS1
            exact ⟨congrArg vOfFin hs1x.symm, congrArg vOfFin hxS1.symm⟩
        exact compFinset_closed F ih hxF hJoin
      · simp only [hxF, ↓reduceIte]
        exact ih

private lemma card_univ_image_eq_of_forall_eq {V α : Type*} [Fintype V] [DecidableEq α]
    (c c' : V → α) (hEq : ∀ x : V, c' x = c x) :
    ((Finset.univ : Finset V).image c').card = ((Finset.univ : Finset V).image c).card := by
  have hFun : c' = c := funext hEq
  rw [hFun]

private lemma card_univ_image_const {V α : Type*} [Fintype V] [DecidableEq α]
    (v₀ : V) (c₀ : α) :
    ((Finset.univ : Finset V).image (fun _ => c₀)).card = 1 := by
  have hImg : (Finset.univ : Finset V).image (fun _ => c₀) = {c₀} := by
    ext C
    simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_singleton]
    exact ⟨fun ⟨_, h⟩ => h.symm, fun h => ⟨v₀, h.symm⟩⟩
  rw [hImg, Finset.card_singleton]

private lemma card_univ_image_merge_two {V : Type*} [Fintype V] [DecidableEq V]
    (c c' : V → Finset V) (u₀ v₀ : V)
    (hRefl : ∀ x : V, x ∈ c x)
    (hSymm : ∀ {x y : V}, y ∈ c x → x ∈ c y)
    (hEqIff : ∀ x y : V, c x = c y ↔ y ∈ c x)
    (hDiff : v₀ ∉ c u₀)
    (hOff : ∀ x : V, u₀ ∉ c x → v₀ ∉ c x → c' x = c x)
    (hMerged : ∀ x : V, x ∈ c u₀ ∪ c v₀ → c' x = c u₀ ∪ c v₀) :
    ((Finset.univ : Finset V).image c').card + 1 = ((Finset.univ : Finset V).image c).card := by
  let C_off : Finset (Finset V) :=
    ((Finset.univ : Finset V).filter (fun x : V => x ∉ c u₀ ∪ c v₀)).image c
  have hDecompF : (Finset.univ : Finset V).image c = insert (c u₀) (insert (c v₀) C_off) := by
    ext C
    simp only [C_off, Finset.mem_insert, Finset.mem_image, Finset.mem_filter,
      Finset.mem_univ, true_and, Finset.mem_union]
    constructor
    · rintro ⟨x, rfl⟩
      by_cases hxU : x ∈ c u₀
      · left; exact ((hEqIff u₀ x).mpr hxU).symm
      · by_cases hxV : x ∈ c v₀
        · right; left; exact ((hEqIff v₀ x).mpr hxV).symm
        · right; right; exact ⟨x, fun h => h.elim hxU hxV, rfl⟩
    · rintro (rfl | rfl | ⟨x, _, rfl⟩)
      · exact ⟨u₀, rfl⟩
      · exact ⟨v₀, rfl⟩
      · exact ⟨x, rfl⟩
  have hDecompIns : (Finset.univ : Finset V).image c' = insert (c u₀ ∪ c v₀) C_off := by
    ext C
    simp only [C_off, Finset.mem_insert, Finset.mem_image, Finset.mem_filter,
      Finset.mem_univ, true_and]
    constructor
    · rintro ⟨x, rfl⟩
      by_cases hxUV : x ∈ c u₀ ∪ c v₀
      · left; exact hMerged x hxUV
      · right
        have hxu : u₀ ∉ c x := fun h => hxUV (Finset.mem_union_left _ (hSymm h))
        have hxv : v₀ ∉ c x := fun h => hxUV (Finset.mem_union_right _ (hSymm h))
        exact ⟨x, hxUV, (hOff x hxu hxv).symm⟩
    · rintro (rfl | ⟨x, hxUV, rfl⟩)
      · exact ⟨u₀, hMerged u₀ (Finset.mem_union_left _ (hRefl u₀))⟩
      · have hxu : u₀ ∉ c x := fun h => hxUV (Finset.mem_union_left _ (hSymm h))
        have hxv : v₀ ∉ c x := fun h => hxUV (Finset.mem_union_right _ (hSymm h))
        exact ⟨x, hOff x hxu hxv⟩
  have hNotV : c v₀ ∉ C_off := by
    simp only [C_off, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
    rintro ⟨x, hxUV, hEq⟩
    exact hxUV (Finset.mem_union_right _ (hSymm (by rw [hEq]; exact hRefl v₀)))
  have hNotU : c u₀ ∉ insert (c v₀) C_off := by
    simp only [Finset.mem_insert]
    rintro (hEqUV | hInOff)
    · exact hDiff (by rw [hEqUV]; exact hRefl v₀)
    · simp only [C_off, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and] at hInOff
      rcases hInOff with ⟨x, hxUV, hEq⟩
      exact hxUV (Finset.mem_union_left _ (hSymm (by rw [hEq]; exact hRefl u₀)))
  have hNotMerge : c u₀ ∪ c v₀ ∉ C_off := by
    simp only [C_off, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
    rintro ⟨x, hxUV, hEq⟩
    have huX : u₀ ∈ c x := by
      rw [hEq]; exact Finset.mem_union_left _ (hRefl u₀)
    exact hxUV (Finset.mem_union_left _ (hSymm huX))
  rw [hDecompF, hDecompIns, Finset.card_insert_of_notMem hNotU,
    Finset.card_insert_of_notMem hNotV, Finset.card_insert_of_notMem hNotMerge]

/-- Single-edge component surgery dichotomy on `(V, F)`:
adding `e ∉ F` preserves `numComps` if `e`'s endpoints already lie in the same component of `F`,
and decrements `numComps` by `1` if `e` bridges two distinct components. -/
theorem numComps_insert_dichotomy (F : Finset (Fin 60)) {e : Fin 60} (he : e ∉ F) :
    let u₀ := vOfFin (repDart e)
    let v₀ := vOfFin (s1Perm (repDart e))
    (v₀ ∈ compFinset F u₀ → numComps (insert e F) = numComps F) ∧
    (v₀ ∉ compFinset F u₀ → numComps (insert e F) + 1 = numComps F) := by
  intro u₀ v₀
  have hSubAll : ∀ x : Fin 30, compFinset F x ⊆ compFinset (insert e F) x := by
    intro x
    refine compFinset_subset_closed F (self_mem_compFinset (insert e F) x) ?_
    intro a ha b e' he' hJ
    exact compFinset_closed (insert e F) ha (Finset.mem_insert_of_mem he') hJ
  have hOff : ∀ x : Fin 30, u₀ ∉ compFinset F x → v₀ ∉ compFinset F x →
      compFinset (insert e F) x = compFinset F x := by
    intro x hxu hxv
    apply Finset.Subset.antisymm _ (hSubAll x)
    refine compFinset_subset_closed (insert e F) (self_mem_compFinset F x) ?_
    intro a ha b e' he' hJ
    rw [Finset.mem_insert] at he'
    rcases he' with rfl | heF
    · rcases hJ with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact absurd ha hxu
      · exact absurd ha hxv
    · exact compFinset_closed F ha heF hJ
  refine ⟨fun hSame => ?_, fun hDiff => ?_⟩
  · have hAllEq : ∀ x : Fin 30, compFinset (insert e F) x = compFinset F x := by
      intro x
      by_cases hxu : u₀ ∈ compFinset F x
      · apply Finset.Subset.antisymm _ (hSubAll x)
        refine compFinset_subset_closed (insert e F) (self_mem_compFinset F x) ?_
        intro a ha b e' he' hJ
        rw [Finset.mem_insert] at he'
        rcases he' with rfl | heF
        · rcases hJ with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact compFinset_trans F hxu hSame
          · exact hxu
        · exact compFinset_closed F ha heF hJ
      · have hxv : v₀ ∉ compFinset F x := fun hvx =>
          hxu (compFinset_trans F hvx (compFinset_symm F hSame))
        exact hOff x hxu hxv
    exact card_univ_image_eq_of_forall_eq (compFinset F) (compFinset (insert e F)) hAllEq
  · have hJoinUV : edgeJoins e u₀ v₀ := Or.inl ⟨rfl, rfl⟩
    have hMerged : ∀ x : Fin 30, x ∈ compFinset F u₀ ∪ compFinset F v₀ →
        compFinset (insert e F) x = compFinset F u₀ ∪ compFinset F v₀ := by
      intro x hx
      apply Finset.Subset.antisymm
      · refine compFinset_subset_closed (insert e F) hx ?_
        intro a ha b e' he' hJ
        rw [Finset.mem_insert] at he'
        simp only [Finset.mem_union] at ha ⊢
        rcases he' with rfl | heF
        · rcases hJ with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · exact Or.inr (self_mem_compFinset F v₀)
          · exact Or.inl (self_mem_compFinset F u₀)
        · rcases ha with haU | haV
          · exact Or.inl (compFinset_closed F haU heF hJ)
          · exact Or.inr (compFinset_closed F haV heF hJ)
      · have hvInU' : v₀ ∈ compFinset (insert e F) u₀ :=
          compFinset_closed (insert e F) (self_mem_compFinset (insert e F) u₀)
            (Finset.mem_insert_self e F) hJoinUV
        have huInV' : u₀ ∈ compFinset (insert e F) v₀ := compFinset_symm (insert e F) hvInU'
        intro y hy
        simp only [Finset.mem_union] at hx hy
        rcases hx with hxU | hxV
        · have huInX' : u₀ ∈ compFinset (insert e F) x :=
            hSubAll x (compFinset_symm F hxU)
          rcases hy with hyU | hyV
          · exact compFinset_trans (insert e F) huInX' (hSubAll u₀ hyU)
          · exact compFinset_trans (insert e F)
              (compFinset_trans (insert e F) huInX' hvInU') (hSubAll v₀ hyV)
        · have hvInX' : v₀ ∈ compFinset (insert e F) x :=
            hSubAll x (compFinset_symm F hxV)
          rcases hy with hyU | hyV
          · exact compFinset_trans (insert e F)
              (compFinset_trans (insert e F) hvInX' huInV') (hSubAll u₀ hyU)
          · exact compFinset_trans (insert e F) hvInX' (hSubAll v₀ hyV)
    exact card_univ_image_merge_two (compFinset F) (compFinset (insert e F)) u₀ v₀
      (self_mem_compFinset F) (fun h => compFinset_symm F h) (compFinset_eq_iff F)
      hDiff hOff hMerged

/-- Cycle rank (first Betti number / nullity) `n(F) = |F| + k(F) - 30` of the spanning subgraph
`(V, F)` on Bring's `30` vertices. -/
def cycleRank (F : Finset (Fin 60)) : ℕ :=
  F.card + numComps F - 30

/-- Ribbon genus `g(F) : ℕ` of the spanning ribbon subgraph `(V, F)` on Bring's map:
`g(F) = (2 · k(F) + |F| - 30 - bc(F)) / 2`. -/
def ribbonGenus (F : Finset (Fin 60)) : ℕ :=
  (2 * numComps F + F.card - 30 - DartRibbon.bc (edgeRepList F)) / 2

private lemma edgeRepList_empty : edgeRepList ∅ = [] := by
  simp [edgeRepList]

private lemma finRange60_map_edgeReps :
    List.map (fun e : Fin 60 => edgeReps.getD e.val 0) (List.finRange 60) = edgeReps := by
  decide +kernel

private lemma filterMap_some_eq_map {α β : Type*} (f : α → β) :
    ∀ l : List α, l.filterMap (fun x => some (f x)) = l.map f
  | [] => rfl
  | _ :: tl => congrArg (_ :: ·) (filterMap_some_eq_map f tl)

private lemma edgeRepList_univ : edgeRepList Finset.univ = edgeReps := by
  have hEq : edgeRepList Finset.univ =
      List.map (fun e : Fin 60 => edgeReps.getD e.val 0) (List.finRange 60) := by
    unfold edgeRepList
    have hFn : (fun e : Fin 60 => if e ∈ (Finset.univ : Finset (Fin 60))
        then some (edgeReps.getD e.val 0) else none) =
        (fun e : Fin 60 => some (edgeReps.getD e.val 0)) := by
      funext e; simp
    rw [hFn, filterMap_some_eq_map (fun e : Fin 60 => edgeReps.getD e.val 0)]
  rw [hEq, finRange60_map_edgeReps]

private lemma compFinset_empty (u : Fin 30) : compFinset ∅ u = {u} := by
  unfold compFinset
  exact Function.iterate_fixed (by ext v; simp [stepVertices]) 30

private lemma numComps_empty : numComps ∅ = 30 := by
  unfold numComps
  rw [card_univ_image_eq_of_forall_eq (fun u : Fin 30 => ({u} : Finset (Fin 30)))
    (compFinset ∅) compFinset_empty]
  rw [Finset.card_image_of_injective _ Finset.singleton_injective]
  simp

/-- Depth-`3` BFS spanning-tree parent & edge tables on `Fin 30` toward vertex `0`, avoiding any
`Finset` kernel evaluation! -/
private def bfsParentT : List ℕ := [0, 28, 21, 12, 27, 20, 0, 21, 29, 15, 24, 22, 6, 24, 20, 0, 22, 27, 24, 9, 6, 15, 0, 29, 0, 12, 20, 6, 22, 15]
private def bfsEdgeT   : List ℕ := [0, 58, 48, 24, 57, 46, 0, 19, 20, 21, 1, 5, 9, 33, 27, 32, 41, 31, 52, 13, 16, 35, 50, 47, 54, 38, 53, 18, 43, 28]

private theorem bfsParent_valid :
    ∀ v : Fin 30,
      bfsParentT.getD v 0 < 30 ∧ bfsEdgeT.getD v 0 < 60 ∧
      let p : Fin 30 := ⟨bfsParentT.getD v 0, by revert v; decide +kernel⟩
      let e : Fin 60 := ⟨bfsEdgeT.getD v 0, by revert v; decide +kernel⟩
      (v = 0 ∨ edgeJoins e p v) ∧
      bfsParentT.getD (bfsParentT.getD (bfsParentT.getD v 0) 0) 0 = 0 := by
  decide +kernel

private lemma bfsParent_step_mem_zero (v : Fin 30) :
    let p : Fin 30 := ⟨bfsParentT.getD v 0, (bfsParent_valid v).1⟩
    p ∈ compFinset Finset.univ 0 → v ∈ compFinset Finset.univ 0 := by
  intro p hp
  rcases (bfsParent_valid v).2.2.1 with rfl | hJoin
  · exact self_mem_compFinset Finset.univ 0
  · exact compFinset_closed Finset.univ hp (Finset.mem_univ _) hJoin

private lemma numComps_univ : numComps Finset.univ = 1 := by
  have hAllIn0 : ∀ v : Fin 30, v ∈ compFinset Finset.univ 0 := by
    intro v
    let p1 : Fin 30 := ⟨bfsParentT.getD v 0, (bfsParent_valid v).1⟩
    let p2 : Fin 30 := ⟨bfsParentT.getD p1 0, (bfsParent_valid p1).1⟩
    let p3 : Fin 30 := ⟨bfsParentT.getD p2 0, (bfsParent_valid p2).1⟩
    have hp3Eq0 : p3 = 0 := Fin.ext (bfsParent_valid v).2.2.2
    have hp3 : p3 ∈ compFinset Finset.univ 0 := hp3Eq0 ▸ self_mem_compFinset Finset.univ 0
    have hp2 : p2 ∈ compFinset Finset.univ 0 := bfsParent_step_mem_zero p2 hp3
    have hp1 : p1 ∈ compFinset Finset.univ 0 := bfsParent_step_mem_zero p1 hp2
    exact bfsParent_step_mem_zero v hp1
  have hCompUniv : ∀ u : Fin 30, compFinset Finset.univ u = Finset.univ := by
    intro u
    have huEq0 : compFinset Finset.univ u = compFinset Finset.univ 0 :=
      ((compFinset_eq_iff Finset.univ 0 u).mpr (hAllIn0 u)).symm
    rw [huEq0]
    ext v
    simp [hAllIn0 v]
  unfold numComps
  rw [card_univ_image_eq_of_forall_eq (fun _ : Fin 30 => (Finset.univ : Finset (Fin 30)))
    (compFinset Finset.univ) hCompUniv]
  exact card_univ_image_const (0 : Fin 30) (Finset.univ : Finset (Fin 30))

private lemma ribbonGenus_eq_of_vals {F : Finset (Fin 60)} {k c b g : ℕ}
    (hk : numComps F = k) (hc : F.card = c) (hb : DartRibbon.bc (edgeRepList F) = b)
    (hg : (2 * k + c - 30 - b) / 2 = g) : ribbonGenus F = g := by
  unfold ribbonGenus; rw [hk, hc, hb, hg]

private lemma cycleRank_eq_of_vals {F : Finset (Fin 60)} {k c n : ℕ}
    (hk : numComps F = k) (hc : F.card = c) (hn : c + k - 30 = n) : cycleRank F = n := by
  unfold cycleRank; rw [hk, hc, hn]

private lemma ribbonGenus_empty : ribbonGenus ∅ = 0 :=
  ribbonGenus_eq_of_vals numComps_empty Finset.card_empty
    ((congrArg DartRibbon.bc edgeRepList_empty).trans DartRibbon.bc_examples.1) rfl

private lemma cycleRank_empty : cycleRank ∅ = 0 :=
  cycleRank_eq_of_vals numComps_empty Finset.card_empty rfl

private lemma ribbonGenus_univ : ribbonGenus Finset.univ = 4 :=
  ribbonGenus_eq_of_vals numComps_univ ((by simp) : (Finset.univ : Finset (Fin 60)).card = 60)
    ((congrArg DartRibbon.bc edgeRepList_univ).trans DartRibbon.bc_examples.2.2.2.2.1) rfl

private lemma ribbon_surgery_arith
    (cF cIns kF kIns bcF bcIns pF pIns : ℕ)
    (hCard : cIns = cF + 1)
    (hBcF : bcF = pF)
    (hBcIns : bcIns = pIns)
    (hRankF : 30 ≤ cF + kF)
    (hEulerF : bcF + 2 * ((2 * kF + cF - 30 - bcF) / 2) = kF + (cF + kF - 30))
    (hCase : (kIns = kF ∧ pIns = pF + 1) ∨
             (kIns = kF ∧ pIns + 1 = pF) ∨
             (kIns + 1 = kF ∧ pIns + 1 = pF)) :
    30 ≤ cIns + kIns ∧
    bcIns + 2 * ((2 * kIns + cIns - 30 - bcIns) / 2) = kIns + (cIns + kIns - 30) ∧
    (((2 * kIns + cIns - 30 - bcIns) / 2 = (2 * kF + cF - 30 - bcF) / 2) ∨
     ((2 * kIns + cIns - 30 - bcIns) / 2 = (2 * kF + cF - 30 - bcF) / 2 + 1)) := by
  rcases hCase with ⟨hk, hp⟩ | ⟨hk, hp⟩ | ⟨hk, hp⟩ <;> omega

private lemma ribbon_euler_int_arith (cF kF bcF gF nF : ℕ)
    (hRank : 30 ≤ cF + kF)
    (hN : nF = cF + kF - 30)
    (hEuler : bcF + 2 * gF = kF + nF) :
    (30 : ℤ) - (cF : ℤ) + (bcF : ℤ) = 2 * (kF : ℤ) - 2 * (gF : ℤ) := by
  omega

/-- **Single-Edge Ribbon Surgery Theorem (`fx2l`):**
For every `F : Finset (Fin 60)` and `e ∉ F`:
1. `F.card + numComps F ≥ 30` (`cycleRank F + 30 = F.card + numComps F`);
2. `DartRibbon.bc (edgeRepList F) + 2 * ribbonGenus F = numComps F + cycleRank F`;
3. `ribbonGenus (insert e F) = ribbonGenus F` or `ribbonGenus (insert e F) = ribbonGenus F + 1`. -/
theorem bring_ribbon_euler_and_insert_step :
    (∀ F : Finset (Fin 60),
      30 ≤ F.card + numComps F ∧
      DartRibbon.bc (edgeRepList F) + 2 * ribbonGenus F = numComps F + cycleRank F) ∧
    (∀ (F : Finset (Fin 60)) (e : Fin 60), e ∉ F →
      ribbonGenus (insert e F) = ribbonGenus F ∨ ribbonGenus (insert e F) = ribbonGenus F + 1) := by
  have hStep : ∀ (F : Finset (Fin 60)) (e : Fin 60), e ∉ F →
      30 ≤ F.card + numComps F →
      DartRibbon.bc (edgeRepList F) + 2 * ribbonGenus F = numComps F + cycleRank F →
      30 ≤ (insert e F).card + numComps (insert e F) ∧
      DartRibbon.bc (edgeRepList (insert e F)) + 2 * ribbonGenus (insert e F) =
        numComps (insert e F) + cycleRank (insert e F) ∧
      (ribbonGenus (insert e F) = ribbonGenus F ∨ ribbonGenus (insert e F) = ribbonGenus F + 1) := by
    intro F e he hRankF hEulerF
    have hCardIns : (insert e F).card = F.card + 1 := Finset.card_insert_of_notMem he
    have hBcF := bc_edgeRepList_eq_permCycles F
    have hBcIns : DartRibbon.bc (edgeRepList (insert e F)) =
        permCycles (phiPerm F * Equiv.swap (repDart e) (s1Perm (repDart e))) := by
      rw [bc_edgeRepList_eq_permCycles, phiPerm_insert F he]
    have hDartNe : repDart e ≠ s1Perm (repDart e) := (dartEdge_props.2.1 e).2.symm
    obtain ⟨hSplitCyc, hMergeCyc⟩ := permCycles_mul_swap_dichotomy (phiPerm F) hDartNe
    obtain ⟨hSameComp, hDiffComp⟩ := numComps_insert_dichotomy F he
    have hDisj :
        (numComps (insert e F) = numComps F ∧
          permCycles (phiPerm F * Equiv.swap (repDart e) (s1Perm (repDart e))) =
            permCycles (phiPerm F) + 1) ∨
        (numComps (insert e F) = numComps F ∧
          permCycles (phiPerm F * Equiv.swap (repDart e) (s1Perm (repDart e))) + 1 =
            permCycles (phiPerm F)) ∨
        (numComps (insert e F) + 1 = numComps F ∧
          permCycles (phiPerm F * Equiv.swap (repDart e) (s1Perm (repDart e))) + 1 =
            permCycles (phiPerm F)) := by
      by_cases hComp : vOfFin (s1Perm (repDart e)) ∈ compFinset F (vOfFin (repDart e))
      · by_cases hOrb : s1Perm (repDart e) ∈ orbitFinset (phiPerm F) (repDart e)
        · exact Or.inl ⟨hSameComp hComp, hSplitCyc hOrb⟩
        · exact Or.inr (Or.inl ⟨hSameComp hComp, hMergeCyc hOrb⟩)
      · have hNotOrb : s1Perm (repDart e) ∉ orbitFinset (phiPerm F) (repDart e) := fun hOrb =>
          hComp (vOfFin_mem_compFinset_of_mem_orbit F hOrb)
        exact Or.inr (Or.inr ⟨hDiffComp hComp, hMergeCyc hNotOrb⟩)
    exact ribbon_surgery_arith F.card (insert e F).card (numComps F) (numComps (insert e F))
      (DartRibbon.bc (edgeRepList F)) (DartRibbon.bc (edgeRepList (insert e F)))
      (permCycles (phiPerm F))
      (permCycles (phiPerm F * Equiv.swap (repDart e) (s1Perm (repDart e))))
      hCardIns hBcF hBcIns hRankF hEulerF hDisj
  have hMain : ∀ F : Finset (Fin 60),
      30 ≤ F.card + numComps F ∧
      DartRibbon.bc (edgeRepList F) + 2 * ribbonGenus F = numComps F + cycleRank F := by
    intro F
    induction F using Finset.cons_induction with
    | empty =>
        have hBc0 : DartRibbon.bc (edgeRepList ∅) = 30 :=
          (congrArg DartRibbon.bc edgeRepList_empty).trans DartRibbon.bc_examples.1
        rw [numComps_empty, Finset.card_empty, hBc0, ribbonGenus_empty, cycleRank_empty]
        exact ⟨Nat.le_refl 30, rfl⟩
    | cons e S he ih =>
        rw [Finset.cons_eq_insert]
        obtain ⟨h1, h2, _⟩ := hStep S e he ih.1 ih.2
        exact ⟨h1, h2⟩
  refine ⟨hMain, fun F e he => (hStep F e he (hMain F).1 (hMain F).2).2.2⟩

/-- **Genus Monotonicity Across Arbitrary Subsets (`fx2l`):**
Whenever `F₁ ⊆ F₂ ⊆ E`, `ribbonGenus F₁ ≤ ribbonGenus F₂`. -/
theorem ribbonGenus_mono {F₁ F₂ : Finset (Fin 60)} (hSub : F₁ ⊆ F₂) :
    ribbonGenus F₁ ≤ ribbonGenus F₂ := by
  obtain ⟨D, hDisj, rfl⟩ : ∃ D : Finset (Fin 60), Disjoint F₁ D ∧ F₁ ∪ D = F₂ :=
    ⟨F₂ \ F₁, Finset.disjoint_sdiff, Finset.union_sdiff_of_subset hSub⟩
  clear hSub
  induction D using Finset.cons_induction with
  | empty => simp
  | cons e S he ih =>
      rw [Finset.cons_eq_insert] at hDisj ⊢
      have heNotF1 : e ∉ F₁ := fun he1 =>
        Finset.disjoint_left.mp hDisj he1 (Finset.mem_insert_self e S)
      have hDisjS : Disjoint F₁ S := Finset.disjoint_left.mpr fun _ hx1 hxS =>
        Finset.disjoint_left.mp hDisj hx1 (Finset.mem_insert_of_mem hxS)
      have hPrev := ih hDisjS
      rw [Finset.union_insert]
      have heNot : e ∉ F₁ ∪ S := by
        simp only [Finset.mem_union, not_or]
        exact ⟨heNotF1, he⟩
      rcases bring_ribbon_euler_and_insert_step.2 (F₁ ∪ S) e heNot with hEq | hSucc
      · rw [hEq]; exact hPrev
      · rw [hSucc]; exact Nat.le_succ_of_le hPrev

/-- **Universal Ribbon Euler & Genus Bound Theorem for All `2⁶⁰` Bring Edge Subsets (`fx2l`):**
For *every* edge subset `F : Finset (Fin 60)` of the Bring `{5,4}` ribbon graph:
1. `DartRibbon.bc (edgeRepList F) + 2 * ribbonGenus F = numComps F + cycleRank F`;
2. `(30 : ℤ) - F.card + DartRibbon.bc (edgeRepList F) = 2 * numComps F - 2 * ribbonGenus F`;
3. `0 ≤ ribbonGenus F ∧ ribbonGenus F ≤ 4` (with `ribbonGenus ∅ = 0` and `ribbonGenus univ = 4`). -/
theorem bring_ribbon_euler_and_genus_bounds_all_subsets (F : Finset (Fin 60)) :
    DartRibbon.bc (edgeRepList F) + 2 * ribbonGenus F = numComps F + cycleRank F ∧
    ((30 : ℤ) - (F.card : ℤ) + (DartRibbon.bc (edgeRepList F) : ℤ) =
      2 * (numComps F : ℤ) - 2 * (ribbonGenus F : ℤ)) ∧
    0 ≤ ribbonGenus F ∧ ribbonGenus F ≤ 4 ∧
    ribbonGenus ∅ = 0 ∧ ribbonGenus Finset.univ = 4 := by
  obtain ⟨hRank, hEuler⟩ := bring_ribbon_euler_and_insert_step.1 F
  have hLe4 : ribbonGenus F ≤ 4 := by
    calc ribbonGenus F ≤ ribbonGenus Finset.univ := ribbonGenus_mono (Finset.subset_univ F)
      _ = 4 := ribbonGenus_univ
  exact ⟨hEuler,
    ribbon_euler_int_arith F.card (numComps F) (DartRibbon.bc (edgeRepList F))
      (ribbonGenus F) (cycleRank F) hRank rfl hEuler,
    Nat.zero_le _, hLe4, ribbonGenus_empty, ribbonGenus_univ⟩

end GeneralRibbonEulerAndPartialDual

/-! ## Section 2 — `qou-02zy`: `S₅`-Typed Spectral Decomposition of `Δ₁` (`60 = 29 + 23 + 8`) & `ℤ[√5]` Golden Eigenspaces -/

section S5TypedOneFormHodgeSpectrum

/-- `O(1)` Lehmer lexicographic index `0..119` of a permutation of `{0, 1, 2, 3, 4}`. -/
def lehmerIdx (p : List ℕ) : ℕ :=
  let a0 := p.getD 0 0
  let a1 := p.getD 1 0
  let a2 := p.getD 2 0
  let a3 := p.getD 3 0
  let r0 := a0
  let r1 := a1 - (if a0 < a1 then 1 else 0)
  let r2 := a2 - (if a0 < a2 then 1 else 0) - (if a1 < a2 then 1 else 0)
  let r3 := a3 - (if a0 < a3 then 1 else 0) - (if a1 < a3 then 1 else 0) - (if a2 < a3 then 1 else 0)
  24 * r0 + 6 * r1 + 2 * r2 + r3

theorem lehmerIdx_matches_permsT :
    ∀ g : Fin 120, lehmerIdx (permsT.getD g []) = (g : ℕ) := by decide +kernel

/-- Conjugacy-class index `0..6` of a permutation `p` of `{0..4}` in `QOU.Brings.S5Char` order:
`0: 1⁵`, `1: 2·1³`, `2: 2²·1`, `3: 3·1²`, `4: 3·2`, `5: 4·1`, `6: 5`. -/
def permClassIdx (p : List ℕ) : Fin 7 :=
  let fix := ((List.range 5).filter fun x => p.getD x 0 = x).length
  let p2 := DartRibbon.mulImg p p
  let fix2 := ((List.range 5).filter fun x => p2.getD x 0 = x).length
  if fix == 5 then 0
  else if fix == 3 then 1
  else if fix == 1 && fix2 == 5 then 2
  else if fix == 2 then 3
  else if fix == 0 && fix2 == 2 then 4
  else if fix == 1 && fix2 == 1 then 5
  else 6

/-- Seven conjugacy-class representatives in `permsT` matching `[1⁵, 2·1³, 2²·1, 3·1², 3·2, 4·1, 5]`. -/
def s5ClassReps : List ℕ := [0, 1, 7, 3, 27, 9, 33]

theorem s5ClassReps_valid :
    (s5ClassReps.map fun g => (permClassIdx (permsT.getD g []) : ℕ)) = [0, 1, 2, 3, 4, 5, 6] := by
  decide +kernel

/-- Signed edge permutation `[(eIdx₀, eSgn₀), …, (eIdx₅₉, eSgn₅₉)]` for `g ∈ S₅` (`0..119`). -/
def edgeActSpec (g : ℕ) : List (ℕ × ℤ) :=
  let pg := permsT.getD g []
  (List.range 60).map fun e =>
    let r := edgeReps.getD e 0
    let d2 := lehmerIdx (DartRibbon.mulImg pg (permsT.getD r []))
    (AmpereWire.eIdx d2, AmpereWire.eSgn d2)

def applyEdgeSpec (spec : List (ℕ × ℤ)) (v : List ℤ) : List ℤ :=
  spec.map fun (idx, sgn) => sgn * v.getD idx 0

/-- Signed edge action of `g ∈ S₅` (`0..119`) on a `60`-cochain row `v` (`(R(g)ᵀ v)(e) = sgn · v(e')`). -/
def actEdgeRow (g : ℕ) (v : List ℤ) : List ℤ :=
  applyEdgeSpec (edgeActSpec g) v

def eyeN (n : ℕ) (c : ℤ) : List (List ℤ) :=
  (List.range n).map fun i => (List.range n).map fun j => if i = j then c else 0

/-- `O(1)` balanced binary-tree quotient `⌊code / 100⌋` for `code < 6000` (`6` native-GMP
comparisons, `0` arithmetic, `0` `let`-duplication in call-by-name WHNF). -/
def div100Fast (code : ℕ) : ℕ :=
  if code < 3000 then
    if code < 1500 then
      if code < 700 then
        if code < 300 then
          (if code < 100 then 0 else if code < 200 then 1 else 2)
        else
          if code < 500 then
            (if code < 400 then 3 else 4)
          else
            (if code < 600 then 5 else 6)
      else
        if code < 1100 then
          if code < 900 then
            (if code < 800 then 7 else 8)
          else
            (if code < 1000 then 9 else 10)
        else
          if code < 1300 then
            (if code < 1200 then 11 else 12)
          else
            (if code < 1400 then 13 else 14)
    else
      if code < 2200 then
        if code < 1800 then
          (if code < 1600 then 15 else if code < 1700 then 16 else 17)
        else
          if code < 2000 then
            (if code < 1900 then 18 else 19)
          else
            (if code < 2100 then 20 else 21)
      else
        if code < 2600 then
          if code < 2400 then
            (if code < 2300 then 22 else 23)
          else
            (if code < 2500 then 24 else 25)
        else
          if code < 2800 then
            (if code < 2700 then 26 else 27)
          else
            (if code < 2900 then 28 else 29)
  else
    if code < 4500 then
      if code < 3700 then
        if code < 3300 then
          (if code < 3100 then 30 else if code < 3200 then 31 else 32)
        else
          if code < 3500 then
            (if code < 3400 then 33 else 34)
          else
            (if code < 3600 then 35 else 36)
      else
        if code < 4100 then
          if code < 3900 then
            (if code < 3800 then 37 else 38)
          else
            (if code < 4000 then 39 else 40)
        else
          if code < 4300 then
            (if code < 4200 then 41 else 42)
          else
            (if code < 4400 then 43 else 44)
    else
      if code < 5200 then
        if code < 4800 then
          (if code < 4600 then 45 else if code < 4700 then 46 else 47)
        else
          if code < 5000 then
            (if code < 4900 then 48 else 49)
          else
            (if code < 5100 then 50 else 51)
      else
        if code < 5600 then
          if code < 5400 then
            (if code < 5300 then 52 else 53)
          else
            (if code < 5500 then 54 else 55)
        else
          if code < 5800 then
            (if code < 5700 then 56 else 57)
          else
            (if code < 5900 then 58 else 59)

/-- `O(1)` native-GMP remainder `code mod 100` for `code < 6400`. -/
def mod100Fast (code : ℕ) : ℕ :=
  code - 100 * div100Fast code

/-- Unpack `ℕ`-encoded sparse `(idx, coeff)` rows (`code = 100 * idx + (coeff + 10)`). -/
def unpackSparse10 (rowsN : List (List ℕ)) : List (List (ℕ × ℤ)) :=
  rowsN.map (·.map fun code => (div100Fast code, Int.ofNat (mod100Fast code) - 10))

/-- Unpack `ℕ`-offset integer table (`entry = Int.ofNat n - off`). -/
def unpackMatOffset (off : ℤ) (M : List (List ℕ)) : List (List ℤ) :=
  M.map (·.map fun n => Int.ofNat n - off)

/-- Packed `ℕ` signed edge-action specifications for `[0, 1, 7, 3, 27, 9, 33, 24]`. -/
def s5RepEdgeSpecsN : List (List ℕ) := [
  [11, 111, 211, 311, 411, 511, 611, 711, 811, 911, 1011, 1111, 1211, 1311, 1411, 1511, 1611, 1711, 1811, 1911, 2011, 2111, 2211, 2311, 2411, 2511, 2611, 2711, 2811, 2911, 3011, 3111, 3211, 3311, 3411, 3511, 3611, 3711, 3811, 3911, 4011, 4111, 4211, 4311, 4411, 4511, 4611, 4711, 4811, 4911, 5011, 5111, 5211, 5311, 5411, 5511, 5611, 5711, 5811, 5911],
  [111, 11, 411, 511, 211, 311, 711, 611, 1011, 1111, 811, 911, 1811, 1911, 2011, 2111, 2211, 2311, 1211, 1311, 1411, 1511, 1611, 1711, 2511, 2411, 2811, 2911, 2611, 2711, 3111, 3011, 3311, 3211, 3811, 3911, 4011, 4111, 3411, 3511, 3611, 3711, 4311, 4211, 4511, 4411, 4711, 4611, 4911, 4811, 5211, 5311, 5011, 5111, 5409, 5509, 5609, 5709, 5809, 5909],
  [711, 611, 1011, 1111, 811, 911, 111, 11, 411, 511, 211, 311, 2011, 2111, 1811, 1911, 2311, 2211, 1411, 1511, 1211, 1311, 1711, 1611, 4311, 4211, 4511, 2909, 4411, 2709, 4711, 4611, 4911, 4811, 5211, 3909, 5311, 4109, 5011, 3509, 5111, 3709, 2511, 2411, 2811, 2611, 3111, 3011, 3311, 3211, 3811, 4011, 3411, 3611, 5509, 5409, 5809, 5909, 5609, 5709],
  [311, 211, 511, 411, 11, 111, 1311, 1211, 1611, 1711, 1411, 1511, 1911, 1811, 2211, 2311, 2011, 2111, 611, 711, 811, 911, 1011, 1111, 2711, 2611, 2911, 2811, 2411, 2511, 3511, 3411, 3711, 3611, 3911, 3811, 4111, 4011, 3011, 3111, 3211, 3311, 4309, 5411, 4509, 5511, 4709, 5611, 4909, 5711, 5209, 5309, 5811, 5911, 4209, 4409, 4609, 4809, 5009, 5109],
  [2711, 2611, 2911, 2811, 2411, 2511, 3511, 3411, 3711, 1709, 3611, 1509, 3911, 3811, 4111, 2309, 4011, 2109, 3011, 3111, 3211, 909, 3311, 1109, 311, 211, 511, 411, 11, 111, 1311, 1211, 1611, 1411, 1911, 1811, 2211, 2011, 611, 711, 811, 1011, 4709, 5611, 4909, 5711, 4309, 5411, 4509, 5511, 5309, 5209, 5911, 5811, 4609, 4809, 4209, 4409, 5109, 5009],
  [911, 811, 1111, 1011, 611, 711, 1511, 1411, 1711, 1611, 1211, 1311, 2111, 2011, 2311, 2211, 1811, 1911, 11, 111, 211, 311, 411, 511, 2709, 4411, 2909, 4511, 4211, 4311, 3509, 5011, 3709, 5111, 3909, 5211, 4109, 5311, 4611, 4711, 4811, 4911, 2509, 5511, 2809, 5411, 3109, 5811, 3309, 5911, 3809, 4009, 5611, 5711, 2409, 2609, 3009, 3209, 3409, 3609],
  [909, 3211, 1109, 3311, 3011, 3111, 1509, 3611, 1709, 3711, 3411, 3511, 2109, 4011, 2309, 4111, 3811, 3911, 2411, 2511, 2611, 2711, 2811, 2911, 309, 4811, 509, 4911, 4611, 4711, 1309, 5111, 1609, 5011, 1909, 5311, 2209, 5211, 4211, 4311, 4411, 4511, 109, 5711, 409, 5611, 709, 5911, 1009, 5811, 1809, 2009, 5411, 5511, 9, 209, 609, 809, 1209, 1409],
  [2411, 2511, 2611, 2711, 2811, 2911, 3011, 3111, 3211, 909, 3311, 1109, 3411, 3511, 3611, 1509, 3711, 1709, 3811, 3911, 4011, 2109, 4111, 2309, 11, 111, 211, 311, 411, 511, 611, 711, 811, 1011, 1211, 1311, 1411, 1611, 1811, 1911, 2011, 2211, 4611, 4711, 4811, 4911, 4211, 4311, 4411, 4511, 5111, 5011, 5311, 5211, 5611, 5711, 5411, 5511, 5911, 5811]]

def s5RepEdgeSpecs : List (List (ℕ × ℤ)) := unpackSparse10 s5RepEdgeSpecsN

theorem s5RepEdgeSpecs_eq :
    s5RepEdgeSpecs = [0, 1, 7, 3, 27, 9, 33, 24].map edgeActSpec := by decide +kernel

private lemma s5RepEdgeSpecs_24 : s5RepEdgeSpecs.getD 7 [] = edgeActSpec 24 := by
  rw [s5RepEdgeSpecs_eq]; rfl

private lemma s5RepEdgeSpecs_33 : s5RepEdgeSpecs.getD 6 [] = edgeActSpec 33 := by
  rw [s5RepEdgeSpecs_eq]; rfl

private lemma s5RepEdgeSpecs_class (c : Fin 7) :
    s5RepEdgeSpecs.getD (c : ℕ) [] = edgeActSpec (s5ClassReps.getD (c : ℕ) 0) := by
  rw [s5RepEdgeSpecs_eq]
  fin_cases c <;> rfl

/-- Packed `ℕ` `24 × 5` sparse coboundary rows `d1Row 0 .. d1Row 23`. -/
def d1RowsN : List (List ℕ) := [
  [11, 909, 3709, 5209, 5409],
  [111, 1109, 4109, 5009, 5411],
  [211, 1509, 3309, 5211, 4209],
  [311, 1709, 4009, 5809, 4211],
  [411, 2109, 3209, 5011, 4309],
  [511, 2309, 3609, 5811, 4311],
  [611, 309, 3711, 3809, 5509],
  [711, 509, 4111, 3409, 5511],
  [811, 1309, 4909, 3811, 2409],
  [911, 1609, 5309, 5609, 2411],
  [1011, 1909, 4809, 3411, 2509],
  [1111, 2209, 5109, 5611, 2511],
  [1211, 109, 3311, 3909, 4409],
  [1311, 409, 4011, 3009, 4411],
  [1411, 709, 4911, 3911, 2609],
  [1511, 1009, 5311, 4609, 2611],
  [1611, 1809, 5709, 3011, 2709],
  [1711, 2009, 5909, 4611, 2711],
  [1811, 9, 3211, 3509, 4509],
  [1911, 209, 3611, 3109, 4511],
  [2011, 609, 4811, 3511, 2809],
  [2111, 809, 5111, 4709, 2811],
  [2211, 1209, 5711, 3111, 2909],
  [2311, 1409, 5911, 4711, 2911]]

def d1RowsLit : List (List (ℕ × ℤ)) := unpackSparse10 d1RowsN

theorem d1RowsLit_eq : d1RowsLit = (List.range 24).map d1Row := by decide +kernel

/-- Certified `24 × 60` dense coboundary table `d₁` (`+ 1` `ℕ` offset). -/
def d1DenseN : List (List ℕ) := [
  [2, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 1, 1, 1, 1, 1],
  [1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 2, 1, 1, 1, 1, 1],
  [1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1],
  [1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1],
  [1, 1, 1, 0, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 0, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 2, 1, 1, 1],
  [1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 0, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0],
  [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 0, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2]]

def d1DenseLit : List (List ℤ) := unpackMatOffset 1 d1DenseN

private lemma d1DenseLit_eq_sparse : d1DenseLit = d1RowsLit.map (dense 60) := by decide +kernel

theorem d1DenseLit_eq_d1M : d1DenseLit = d1M := by
  rw [d1DenseLit_eq_sparse, d1RowsLit_eq, List.map_map]
  exact HodgeOneForms.d1Row_eq

/-- Packed `ℕ` `30 × 4` sparse divergence rows `d0tRow 0 .. d0tRow 29`. -/
def d0tRowsN : List (List ℕ) := [
  [9, 3209, 5009, 5409],
  [209, 3609, 4209, 5809],
  [609, 3409, 4809, 5509],
  [809, 2409, 5109, 5609],
  [1209, 3009, 4409, 5709],
  [1409, 2609, 4609, 5909],
  [11, 911, 1611, 1811],
  [211, 1011, 1511, 1911],
  [311, 611, 1711, 2011],
  [411, 811, 1311, 2111],
  [111, 1111, 1211, 2211],
  [511, 711, 1411, 2311],
  [909, 2411, 3711, 3811],
  [1509, 2611, 3311, 3911],
  [1709, 2711, 3011, 4011],
  [2109, 2811, 3211, 3511],
  [1109, 2511, 3411, 4111],
  [2309, 2911, 3111, 3611],
  [309, 3709, 4211, 5211],
  [1309, 3909, 4411, 4911],
  [1609, 2709, 4611, 5311],
  [1909, 3509, 4511, 4811],
  [509, 4109, 4311, 5011],
  [2209, 2909, 4711, 5111],
  [109, 3309, 5209, 5411],
  [709, 3809, 4909, 5511],
  [1009, 2509, 5309, 5611],
  [1809, 3109, 4509, 5711],
  [409, 4009, 4309, 5811],
  [2009, 2809, 4709, 5911]]

def d0tRowsLit : List (List (ℕ × ℤ)) := unpackSparse10 d0tRowsN

theorem d0tRowsLit_eq : d0tRowsLit = (List.range 30).map d0tRow := by decide +kernel

/-- Packed `ℕ` uncondensed `60 × 18` sparse `Δ₁` rows `lap1Row 0 .. lap1Row 59`. -/
private def lap1RawN : List (List ℕ) := [
  [11, 3211, 5011, 5411, 11, 911, 1611, 1811, 11, 909, 3709, 5209, 5409, 1809, 11, 3209, 3511, 4511],
  [111, 3311, 5211, 5409, 111, 1111, 1211, 2211, 111, 1109, 4109, 5009, 5411, 1209, 111, 3309, 3911, 4411],
  [211, 3611, 4211, 5811, 211, 1011, 1511, 1911, 211, 1509, 3309, 5211, 4209, 1909, 211, 3609, 3111, 4509],
  [311, 3711, 4209, 5209, 311, 611, 1711, 2011, 311, 1709, 4009, 5809, 4211, 609, 311, 3709, 3811, 5511],
  [411, 4011, 4311, 5809, 411, 811, 1311, 2111, 411, 2109, 3209, 5011, 4309, 1309, 411, 4009, 3011, 4409],
  [511, 4111, 4309, 5009, 511, 711, 1411, 2311, 511, 2309, 3609, 5811, 4311, 709, 511, 4109, 3411, 5509],
  [611, 3411, 4811, 5511, 311, 611, 1711, 2011, 611, 309, 3711, 3809, 5509, 2009, 611, 4809, 3509, 2811],
  [711, 3811, 4911, 5509, 511, 711, 1411, 2311, 711, 509, 4111, 3409, 5511, 1409, 711, 4909, 3909, 2611],
  [811, 2411, 5111, 5611, 411, 811, 1311, 2111, 811, 1309, 4909, 3811, 2409, 2109, 811, 5109, 4711, 2809],
  [911, 2409, 3709, 3809, 11, 911, 1611, 1811, 911, 1609, 5309, 5609, 2411, 9, 911, 3711, 5211, 5411],
  [1011, 2511, 5311, 5609, 211, 1011, 1511, 1911, 1011, 1909, 4809, 3411, 2509, 1509, 1011, 5309, 4611, 2609],
  [1111, 2509, 3409, 4109, 111, 1111, 1211, 2211, 1111, 2209, 5109, 5611, 2511, 109, 1111, 4111, 5011, 5409],
  [1211, 3011, 4411, 5711, 111, 1111, 1211, 2211, 1211, 109, 3311, 3909, 4409, 2209, 1211, 5709, 3109, 2911],
  [1311, 3911, 4409, 4909, 411, 811, 1311, 2111, 1311, 409, 4011, 3009, 4411, 809, 1311, 4911, 3809, 2411],
  [1411, 2611, 4611, 5911, 511, 711, 1411, 2311, 1411, 709, 4911, 3911, 2609, 2309, 1411, 5909, 4709, 2909],
  [1511, 2609, 3309, 3909, 211, 1011, 1511, 1911, 1511, 1009, 5311, 4609, 2611, 209, 1511, 3311, 5209, 4211],
  [1611, 2711, 4609, 5309, 11, 911, 1611, 1811, 1611, 1809, 5709, 3011, 2709, 909, 1611, 5311, 5611, 2409],
  [1711, 2709, 3009, 4009, 311, 611, 1711, 2011, 1711, 2009, 5909, 4611, 2711, 309, 1711, 4011, 5811, 4209],
  [1811, 3111, 4511, 5709, 11, 911, 1611, 1811, 1811, 9, 3211, 3509, 4509, 1609, 1811, 5711, 3009, 2711],
  [1911, 3511, 4509, 4809, 211, 1011, 1511, 1911, 1911, 209, 3611, 3109, 4511, 1009, 1911, 4811, 3409, 2511],
  [2011, 2811, 4711, 5909, 311, 611, 1711, 2011, 2011, 609, 4811, 3511, 2809, 1709, 2011, 5911, 4609, 2709],
  [2111, 2809, 3209, 3509, 411, 811, 1311, 2111, 2111, 809, 5111, 4709, 2811, 409, 2111, 3211, 5009, 4311],
  [2211, 2911, 4709, 5109, 111, 1111, 1211, 2211, 2211, 1209, 5711, 3111, 2909, 1109, 2211, 5111, 5609, 2509],
  [2311, 2909, 3109, 3609, 511, 711, 1411, 2311, 2311, 1409, 5911, 4711, 2911, 509, 2311, 3611, 5809, 4309],
  [811, 2411, 5111, 5611, 909, 2411, 3711, 3811, 911, 1609, 5309, 5609, 2411, 809, 1311, 4911, 3809, 2411],
  [1011, 2511, 5311, 5609, 1109, 2511, 3411, 4111, 1111, 2209, 5109, 5611, 2511, 1009, 1911, 4811, 3409, 2511],
  [1411, 2611, 4611, 5911, 1509, 2611, 3311, 3911, 1511, 1009, 5311, 4609, 2611, 1409, 711, 4909, 3909, 2611],
  [1611, 2711, 4609, 5309, 1709, 2711, 3011, 4011, 1711, 2009, 5909, 4611, 2711, 1609, 1811, 5711, 3009, 2711],
  [2011, 2811, 4711, 5909, 2109, 2811, 3211, 3511, 2111, 809, 5111, 4709, 2811, 2009, 611, 4809, 3509, 2811],
  [2211, 2911, 4709, 5109, 2309, 2911, 3111, 3611, 2311, 1409, 5911, 4711, 2911, 2209, 1211, 5709, 3109, 2911],
  [1211, 3011, 4411, 5711, 1709, 2711, 3011, 4011, 1611, 1809, 5709, 3011, 2709, 1309, 411, 4009, 3011, 4409],
  [1811, 3111, 4511, 5709, 2309, 2911, 3111, 3611, 2211, 1209, 5711, 3111, 2909, 1909, 211, 3609, 3111, 4509],
  [11, 3211, 5011, 5411, 2109, 2811, 3211, 3511, 1811, 9, 3211, 3509, 4509, 409, 2111, 3211, 5009, 4311],
  [111, 3311, 5211, 5409, 1509, 2611, 3311, 3911, 1211, 109, 3311, 3909, 4409, 209, 1511, 3311, 5209, 4211],
  [611, 3411, 4811, 5511, 1109, 2511, 3411, 4111, 1011, 1909, 4809, 3411, 2509, 709, 511, 4109, 3411, 5509],
  [1911, 3511, 4509, 4809, 2109, 2811, 3211, 3511, 2011, 609, 4811, 3511, 2809, 1809, 11, 3209, 3511, 4511],
  [211, 3611, 4211, 5811, 2309, 2911, 3111, 3611, 1911, 209, 3611, 3109, 4511, 509, 2311, 3611, 5809, 4309],
  [311, 3711, 4209, 5209, 909, 2411, 3711, 3811, 611, 309, 3711, 3809, 5509, 9, 911, 3711, 5211, 5411],
  [711, 3811, 4911, 5509, 909, 2411, 3711, 3811, 811, 1309, 4909, 3811, 2409, 609, 311, 3709, 3811, 5511],
  [1311, 3911, 4409, 4909, 1509, 2611, 3311, 3911, 1411, 709, 4911, 3911, 2609, 1209, 111, 3309, 3911, 4411],
  [411, 4011, 4311, 5809, 1709, 2711, 3011, 4011, 1311, 409, 4011, 3009, 4411, 309, 1711, 4011, 5811, 4209],
  [511, 4111, 4309, 5009, 1109, 2511, 3411, 4111, 711, 509, 4111, 3409, 5511, 109, 1111, 4111, 5011, 5409],
  [211, 3611, 4211, 5811, 309, 3709, 4211, 5211, 311, 1709, 4009, 5809, 4211, 209, 1511, 3311, 5209, 4211],
  [411, 4011, 4311, 5809, 509, 4109, 4311, 5011, 511, 2309, 3609, 5811, 4311, 409, 2111, 3211, 5009, 4311],
  [1211, 3011, 4411, 5711, 1309, 3909, 4411, 4911, 1311, 409, 4011, 3009, 4411, 1209, 111, 3309, 3911, 4411],
  [1811, 3111, 4511, 5709, 1909, 3509, 4511, 4811, 1911, 209, 3611, 3109, 4511, 1809, 11, 3209, 3511, 4511],
  [1411, 2611, 4611, 5911, 1609, 2709, 4611, 5311, 1711, 2009, 5909, 4611, 2711, 1509, 1011, 5309, 4611, 2609],
  [2011, 2811, 4711, 5909, 2209, 2909, 4711, 5111, 2311, 1409, 5911, 4711, 2911, 2109, 811, 5109, 4711, 2809],
  [611, 3411, 4811, 5511, 1909, 3509, 4511, 4811, 2011, 609, 4811, 3511, 2809, 1009, 1911, 4811, 3409, 2511],
  [711, 3811, 4911, 5509, 1309, 3909, 4411, 4911, 1411, 709, 4911, 3911, 2609, 809, 1311, 4911, 3809, 2411],
  [11, 3211, 5011, 5411, 509, 4109, 4311, 5011, 411, 2109, 3209, 5011, 4309, 109, 1111, 4111, 5011, 5409],
  [811, 2411, 5111, 5611, 2209, 2909, 4711, 5111, 2111, 809, 5111, 4709, 2811, 1109, 2211, 5111, 5609, 2509],
  [111, 3311, 5211, 5409, 309, 3709, 4211, 5211, 211, 1509, 3309, 5211, 4209, 9, 911, 3711, 5211, 5411],
  [1011, 2511, 5311, 5609, 1609, 2709, 4611, 5311, 1511, 1009, 5311, 4609, 2611, 909, 1611, 5311, 5611, 2409],
  [11, 3211, 5011, 5411, 109, 3309, 5209, 5411, 111, 1109, 4109, 5009, 5411, 9, 911, 3711, 5211, 5411],
  [611, 3411, 4811, 5511, 709, 3809, 4909, 5511, 711, 509, 4111, 3409, 5511, 609, 311, 3709, 3811, 5511],
  [811, 2411, 5111, 5611, 1009, 2509, 5309, 5611, 1111, 2209, 5109, 5611, 2511, 909, 1611, 5311, 5611, 2409],
  [1211, 3011, 4411, 5711, 1809, 3109, 4509, 5711, 2211, 1209, 5711, 3111, 2909, 1609, 1811, 5711, 3009, 2711],
  [211, 3611, 4211, 5811, 409, 4009, 4309, 5811, 511, 2309, 3609, 5811, 4311, 309, 1711, 4011, 5811, 4209],
  [1411, 2611, 4611, 5911, 2009, 2809, 4709, 5911, 2311, 1409, 5911, 4711, 2911, 1709, 2011, 5911, 4609, 2709]]

private def lap1RawLit : List (List (ℕ × ℤ)) := unpackSparse10 lap1RawN

private lemma lap1RawLit_eq : lap1RawLit = (List.range 60).map lap1Row := by decide +kernel

/-- Packed `ℕ` condensed `60 × (≤ 7)` sparse `Δ₁` rows (`360` nonzeros total). -/
def lap1CondN : List (List ℕ) := [
  [14, 1611, 3511, 3709, 4511, 5011, 5209],
  [114, 2211, 3911, 4109, 4411, 5009, 5211],
  [214, 1011, 3111, 3309, 4509, 5211, 5811],
  [314, 2011, 3811, 4009, 5209, 5511, 5809],
  [414, 811, 3011, 3209, 4409, 5011, 5809],
  [514, 1411, 3411, 3609, 5009, 5509, 5811],
  [614, 1711, 2811, 3411, 3509, 3711, 3809],
  [714, 2311, 2611, 3409, 3811, 3909, 4111],
  [411, 814, 2809, 3811, 4711, 4909, 5611],
  [914, 1811, 3809, 5211, 5309, 5411, 5609],
  [211, 1014, 2609, 3411, 4611, 4809, 5609],
  [1114, 1211, 3409, 5011, 5109, 5409, 5611],
  [1111, 1214, 2911, 3011, 3109, 3311, 3909],
  [1314, 2111, 2411, 3009, 3809, 3911, 4011],
  [511, 1414, 2909, 3911, 4611, 4709, 4911],
  [1514, 1911, 3909, 4211, 4609, 5209, 5311],
  [11, 1614, 2409, 3011, 4609, 5611, 5709],
  [611, 1714, 3009, 4209, 4611, 5811, 5909],
  [911, 1814, 2711, 3009, 3111, 3211, 3509],
  [1511, 1914, 2511, 3109, 3409, 3511, 3611],
  [311, 2014, 2709, 3511, 4609, 4711, 4811],
  [1311, 2114, 3509, 4311, 4709, 5009, 5111],
  [111, 2214, 2509, 3111, 4709, 5609, 5711],
  [711, 2314, 3109, 4309, 4711, 5809, 5911],
  [1311, 1609, 2414, 3711, 4911, 5111, 5309],
  [1911, 2209, 2514, 4111, 4811, 5109, 5311],
  [711, 1009, 2614, 3311, 4909, 5311, 5911],
  [1811, 2009, 2714, 4011, 5309, 5711, 5909],
  [611, 809, 2814, 3211, 4809, 5111, 5909],
  [1211, 1409, 2914, 3611, 5109, 5709, 5911],
  [411, 1211, 1309, 1611, 1709, 1809, 3014],
  [211, 1209, 1811, 1909, 2211, 2309, 3114],
  [409, 1811, 2811, 3214, 4311, 4509, 5411],
  [209, 1211, 2611, 3314, 4211, 4409, 5409],
  [511, 611, 709, 1011, 1109, 1909, 3414],
  [11, 609, 1809, 1911, 2011, 2109, 3514],
  [509, 1911, 2911, 3614, 4211, 4309, 4511],
  [9, 611, 2411, 3714, 4209, 5411, 5509],
  [311, 609, 711, 811, 909, 1309, 3814],
  [111, 709, 1209, 1311, 1411, 1509, 3914],
  [309, 1311, 2711, 4014, 4209, 4311, 4411],
  [109, 711, 2511, 4114, 4309, 5409, 5511],
  [1511, 1709, 3311, 3611, 3709, 4009, 4214],
  [2111, 2309, 3211, 3609, 4011, 4109, 4314],
  [111, 409, 3309, 4011, 4414, 4911, 5711],
  [11, 209, 3209, 3611, 4514, 4811, 5709],
  [1011, 1411, 1509, 1609, 1711, 2009, 4614],
  [811, 1409, 2011, 2109, 2209, 2311, 4714],
  [1009, 2011, 2511, 2809, 4511, 4814, 5511],
  [809, 1411, 2411, 2609, 4411, 4914, 5509],
  [11, 109, 411, 509, 1111, 2109, 5014],
  [1109, 2111, 2411, 2509, 2811, 2909, 5114],
  [9, 111, 211, 309, 911, 1509, 5214],
  [909, 1511, 2409, 2511, 2611, 2709, 5314],
  [911, 1109, 3211, 3309, 3711, 4109, 5414],
  [311, 509, 3709, 4111, 4811, 4909, 5514],
  [811, 909, 1009, 1111, 1611, 2209, 5614],
  [1609, 2211, 2711, 2909, 4411, 4509, 5714],
  [211, 309, 409, 511, 1711, 2309, 5814],
  [1709, 2311, 2611, 2709, 2809, 2911, 5914]]

def lap1CondLit : List (List (ℕ × ℤ)) := unpackSparse10 lap1CondN

/-- Certified `60 × 60` dense `Δ₁` table (`+ 10` `ℕ` offset). -/
def lap1DenseN : List (List ℕ) := [
  [14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10],
  [10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 11, 10, 10, 10, 10, 10, 9, 10, 11, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 11, 10],
  [10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 11, 10, 10, 9, 10],
  [10, 10, 10, 10, 14, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 9, 10],
  [10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 9, 10, 10, 11, 10],
  [10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 11, 9, 10, 11, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 11, 9, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 11, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 9, 11, 10, 9, 10, 10, 10],
  [10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 9, 10, 10, 9, 10, 11, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 11, 9, 10, 11, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 11, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 9, 11, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 11, 9, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 11, 10, 10, 10, 9, 10, 10, 10, 10, 10, 9, 11, 10, 10, 10, 10, 10, 10],
  [11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 9, 10, 10],
  [10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 9],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 9, 11, 11, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 14, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 9, 10, 10, 9, 11, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 11, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 9, 10, 10, 9, 11, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 9, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 9, 11, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 11],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 9, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 11, 10, 10, 9, 10, 11, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 11, 10, 10, 10, 10, 10, 11],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 11, 10, 9],
  [10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 9],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 9, 10, 11],
  [10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 11, 9, 10, 10, 11, 9, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 11, 9, 10, 10, 11, 9, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10],
  [10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 11, 11, 9, 10, 10, 11, 9, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [11, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 11, 11, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 11, 9, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [9, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 9, 10, 10, 10, 10],
  [10, 10, 10, 11, 10, 10, 9, 11, 11, 9, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 11, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 9, 11, 11, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 9, 11, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 9, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 11, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 11, 9, 10, 10, 9, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 9, 10, 10, 10, 11, 9, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 11, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 14, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10],
  [11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 11, 9, 9, 11, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 11, 9, 9, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 11, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 14, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10],
  [11, 9, 10, 10, 11, 9, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 11, 9, 10, 10, 11, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10, 10],
  [9, 11, 11, 9, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 10, 10, 9, 11, 11, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 9, 10, 10, 10, 11, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10, 10],
  [10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 11, 10, 10, 10, 10, 10, 10, 11, 9, 10, 10, 10, 10, 10, 14, 10, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 11, 9, 9, 11, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 11, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10, 10],
  [10, 10, 11, 9, 9, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14, 10],
  [10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 10, 10, 10, 10, 10, 11, 10, 10, 11, 9, 9, 11, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 14]]

def lap1DenseLit : List (List ℤ) := unpackMatOffset 10 lap1DenseN

private lemma lap1DenseLit_eq_raw : lap1DenseLit = lap1RawLit.map (dense 60) := by decide +kernel

theorem lap1DenseLit_eq_lap1 : lap1DenseLit = lap1 := by
  rw [lap1DenseLit_eq_raw, lap1RawLit_eq, List.map_map]
  rfl

/-- Single-pass `O(rows · n)` structural transpose. -/
def fastTranspose (n : ℕ) : List (List ℤ) → List (List ℤ)
  | [] => (List.range n).map fun _ => []
  | row :: rows => List.zipWith (· :: ·) row (fastTranspose n rows)

/-- Gram product `M · Nᵀ`. -/
def mulGram (M N : List (List ℤ)) : List (List ℤ) :=
  M.map fun r1 => N.map fun r2 => (List.zipWith (· * ·) r1 r2).sum

/-- Table product `M · N` (`N` having `nCols` columns). -/
def fastMulMat (nCols : ℕ) (M N : List (List ℤ)) : List (List ℤ) :=
  mulGram M (fastTranspose nCols N)

/-- Sparse pairing `∑_{(idx, c) ∈ sp} c · v[idx]` evaluating `v` lazily only at support indices. -/
def evalSparseVec (v : List ℤ) (sp : List (ℕ × ℤ)) : ℤ :=
  (sp.map fun (idx, c) => c * v.getD idx 0).sum

/-- Direct `ℕ`-packed sparse pairing `∑_{code ∈ spN} ((mod100Fast code) - 10) · v[div100Fast code]`. -/
def evalPacked10Vec (v : List ℤ) (spN : List ℕ) : ℤ :=
  (spN.map fun code => (Int.ofNat (mod100Fast code) - 10) * v.getD (div100Fast code) 0).sum

/-- Row-first sparse product `rows · spRowsNᵀ` using `ℕ`-packed sparse rows. -/
def evalPacked10Mat (rows : List (List ℤ)) (spRowsN : List (List ℕ)) : List (List ℤ) :=
  rows.map fun v => spRowsN.map (evalPacked10Vec v)

/-- 1-pass `8`-element chunk splitter with `3`-comparison `O(1)` lookup, eliminating unary
`List.getD` list walks inside kernel evaluations. -/
def withChunk8 {α : Type*} (k : (ℕ → ℕ) → List ℕ → α) : List ℕ → α
  | x0 :: x1 :: x2 :: x3 :: x4 :: x5 :: x6 :: x7 :: rest =>
      k (fun i =>
          if i < 4 then
            if i < 2 then (if i < 1 then x0 else x1) else (if i < 3 then x2 else x3)
          else
            if i < 6 then (if i < 5 then x4 else x5)
            else if i < 7 then x6 else if i < 8 then x7 else rest.getD (i - 8) 0)
        rest
  | v => k (fun i => v.getD i 0) (v.drop 8)

private lemma chunk8_lookup_eq (x0 x1 x2 x3 x4 x5 x6 x7 : ℕ) (rest : List ℕ) (i : ℕ) :
    (if i < 4 then
      if i < 2 then (if i < 1 then x0 else x1) else (if i < 3 then x2 else x3)
    else
      if i < 6 then (if i < 5 then x4 else x5)
      else if i < 7 then x6 else if i < 8 then x7 else rest.getD (i - 8) 0) =
    (x0 :: x1 :: x2 :: x3 :: x4 :: x5 :: x6 :: x7 :: rest).getD i 0 := by
  match i with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 => rfl
  | n + 8 =>
      have h4 : ¬(n + 8 < 4) := by omega
      have h6 : ¬(n + 8 < 6) := by omega
      have h7 : ¬(n + 8 < 7) := by omega
      have h8 : ¬(n + 8 < 8) := by omega
      rw [if_neg h4, if_neg h6, if_neg h7, if_neg h8, Nat.add_sub_cancel]
      rfl

private lemma withChunk8_eq {α : Type*} (k : (ℕ → ℕ) → List ℕ → α) :
    ∀ v : List ℕ, withChunk8 k v = k (fun i => v.getD i 0) (v.drop 8)
  | x0 :: x1 :: x2 :: x3 :: x4 :: x5 :: x6 :: x7 :: rest => by
      dsimp only [withChunk8, List.drop_succ_cons, List.drop_zero]
      congr 1
      funext i
      exact chunk8_lookup_eq x0 x1 x2 x3 x4 x5 x6 x7 rest i
  | [] | [_] | [_, _] | [_, _, _] | [_, _, _, _] | [_, _, _, _, _]
  | [_, _, _, _, _, _] | [_, _, _, _, _, _, _] => rfl

/-- 1-pass `64`-element row unpacker providing `6`-comparison `O(1)` random access across `0..59`. -/
def withRow64 {α : Type*} (f : (ℕ → ℕ) → α) (v : List ℕ) : α :=
  withChunk8 (fun g0 r1 =>
  withChunk8 (fun g1 r2 =>
  withChunk8 (fun g2 r3 =>
  withChunk8 (fun g3 r4 =>
  withChunk8 (fun g4 r5 =>
  withChunk8 (fun g5 r6 =>
  withChunk8 (fun g6 r7 =>
  withChunk8 (fun g7 _ =>
    f (fun i =>
      if i < 32 then
        if i < 16 then (if i < 8 then g0 i else g1 (i - 8))
        else (if i < 24 then g2 (i - 16) else g3 (i - 24))
      else
        if i < 48 then (if i < 40 then g4 (i - 32) else g5 (i - 40))
        else (if i < 56 then g6 (i - 48) else g7 (i - 56)))
  ) r7) r6) r5) r4) r3) r2) r1) v

private lemma getD_drop_nat :
    ∀ (k : ℕ) (v : List ℕ) (j : ℕ), (v.drop k).getD j 0 = v.getD (j + k) 0
  | 0, _, _ => rfl
  | _ + 1, [], _ => by simp
  | k + 1, _ :: xs, j => by
      simp only [List.drop_succ_cons]
      rw [getD_drop_nat k xs j]
      have hAdd : j + (k + 1) = (j + k) + 1 := by omega
      rw [hAdd]
      rfl

private lemma withRow64_eq {α : Type*} (f : (ℕ → ℕ) → α) (v : List ℕ) :
    withRow64 f v = f (fun i => v.getD i 0) := by
  unfold withRow64
  simp only [withChunk8_eq, List.drop_drop]
  congr 1
  funext i
  simp only [getD_drop_nat]
  split_ifs <;> congr 1 <;> omega

/-- Direct `ℕ`-packed sparse pairing on an `ℕ`-offset row `vN` (`entry = vN[idx] - off`),
operating directly on `List ℕ` literals via `O(1)` `withRow64` lookup. -/
def evalPacked10NatOffsetMat (off : ℤ) (rowsN spRowsN : List (List ℕ)) : List (List ℤ) :=
  rowsN.map fun vN =>
    withRow64 (fun get =>
      spRowsN.map fun spN =>
        (spN.map fun code =>
          (Int.ofNat (mod100Fast code) - 10) * (Int.ofNat (get (div100Fast code)) - off)).sum) vN

private lemma getD_map_of_lt_aux {α β : Type*} (f : α → β) (d1 : α) (d2 : β) :
    ∀ (l : List α) (i : ℕ), i < l.length → (l.map f).getD i d2 = f (l.getD i d1)
  | [], _, hi => absurd hi (Nat.not_lt_zero _)
  | _ :: _, 0, _ => rfl
  | _ :: xs, i + 1, hi => getD_map_of_lt_aux f d1 d2 xs i (Nat.lt_of_succ_lt_succ hi)

private def permuteRow10 (sp : List (ℕ × ℤ)) (sgn : ℤ) (r : List ℕ) : List ℤ :=
  withRow64 (fun get => sp.map fun (j, s2) => s2 * (sgn * (Int.ofNat (get j) - 10))) r

private lemma permuteRow10_eq_of_ne_nil (sp : List (ℕ × ℤ)) (sgn : ℤ)
    (r : List ℕ) (_ : 0 < r.length) :
    permuteRow10 sp sgn r =
      sp.map fun (j, s2) => s2 * (sgn * (Int.ofNat (r.getD j 0) - 10)) :=
  withRow64_eq _ r

/-- **`S₅`-Equivariance of `Δ₁` on `1`-Cochains (`qou-02zy` Prediction `P1`):**
`permsT[24] = [1,0,2,3,4]` (`(0 1)`) and `permsT[33] = [1,2,3,4,0]` (`(0 1 2 3 4)`) generate `S₅`,
their signed edge actions `edgeActSpec 24` and `edgeActSpec 33` are orthogonal signed permutations
of `0..59`, and conjugating `Δ₁ = lap1` by `R(g)` fixes `Δ₁` (`R(g)ᵀ · Δ₁ · R(g) = Δ₁`). -/
theorem lap1_commutes_with_s5_generators :
    permsT.getD 24 [] = [1, 0, 2, 3, 4] ∧
    permsT.getD 33 [] = [1, 2, 3, 4, 0] ∧
    ((edgeActSpec 24).map Prod.fst).isPerm (List.range 60) = true ∧
    ((edgeActSpec 24).all fun p => p.2 * p.2 == 1) = true ∧
    ((edgeActSpec 33).map Prod.fst).isPerm (List.range 60) = true ∧
    ((edgeActSpec 33).all fun p => p.2 * p.2 == 1) = true ∧
    (edgeActSpec 24).map (fun (idx, sgn) => actEdgeRow 24 ((lap1.getD idx []).map (sgn * ·))) = lap1 ∧
    (edgeActSpec 33).map (fun (idx, sgn) => actEdgeRow 33 ((lap1.getD idx []).map (sgn * ·))) = lap1 := by
  have hG24 : permsT.getD 24 [] = [1, 0, 2, 3, 4] := by decide +kernel
  have hG33 : permsT.getD 33 [] = [1, 2, 3, 4, 0] := by decide +kernel
  have hPerm24 : ((s5RepEdgeSpecs.getD 7 []).map Prod.fst).isPerm (List.range 60) = true := by
    decide +kernel
  have hSgn24 : ((s5RepEdgeSpecs.getD 7 []).all fun p => p.2 * p.2 == 1) = true := by
    decide +kernel
  have hPerm33 : ((s5RepEdgeSpecs.getD 6 []).map Prod.fst).isPerm (List.range 60) = true := by
    decide +kernel
  have hSgn33 : ((s5RepEdgeSpecs.getD 6 []).all fun p => p.2 * p.2 == 1) = true := by
    decide +kernel
  have hConjFast : ∀ k ∈ ([7, 6] : List ℕ),
      let sp := s5RepEdgeSpecs.getD k []
      (sp.all fun p => decide (p.1 < 60)) = true ∧
      (sp.map fun (idx, sgn) => permuteRow10 sp sgn (lap1DenseN.getD idx [])) =
        lap1DenseLit := by decide +kernel
  have hLapShape : lap1DenseN.length = 60 ∧ (lap1DenseN.all fun r => decide (r.length = 60)) = true := by
    decide +kernel
  have hBridge : ∀ k ∈ ([7, 6] : List ℕ),
      let sp := s5RepEdgeSpecs.getD k []
      sp.map (fun (idx, sgn) => applyEdgeSpec sp ((lap1DenseLit.getD idx []).map (sgn * ·))) =
        lap1DenseLit := by
    intro k hk
    obtain ⟨hSpB, hEq⟩ := hConjFast k hk
    refine Eq.trans ?_ hEq
    refine List.map_congr_left fun (idx, sgn) hMem => ?_
    rw [List.all_eq_true] at hSpB
    have hIdx : idx < 60 := of_decide_eq_true (hSpB (idx, sgn) hMem)
    have hIdxLen : idx < lap1DenseN.length := hLapShape.1.symm ▸ hIdx
    have hRowLen : (lap1DenseN.getD idx []).length = 60 := by
      have hAll := hLapShape.2
      rw [List.all_eq_true] at hAll
      have hRMem : lap1DenseN.getD idx [] ∈ lap1DenseN := by
        rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hIdxLen]
        exact List.getElem_mem hIdxLen
      exact of_decide_eq_true (hAll _ hRMem)
    dsimp only
    rw [permuteRow10_eq_of_ne_nil (s5RepEdgeSpecs.getD k []) sgn (lap1DenseN.getD idx [])
      (by rw [hRowLen]; decide)]
    unfold applyEdgeSpec
    refine List.map_congr_left fun p2 hMem2 => ?_
    rcases p2 with ⟨j, s2⟩
    have hj : j < 60 := of_decide_eq_true (hSpB (j, s2) hMem2)
    have hRowEq : lap1DenseLit.getD idx [] =
        (lap1DenseN.getD idx []).map (fun n => Int.ofNat n - 10) := by
      unfold lap1DenseLit unpackMatOffset
      exact getD_map_of_lt_aux _ [] [] lap1DenseN idx hIdxLen
    dsimp only
    rw [hRowEq, List.map_map,
      getD_map_of_lt_aux ((fun x => sgn * x) ∘ fun n => Int.ofNat n - 10) 0 0
        (lap1DenseN.getD idx []) j (hRowLen.symm ▸ hj)]
    rfl
  have hConj24 := hBridge 7 (by simp)
  have hConj33 := hBridge 6 (by simp)
  dsimp only at hConj24 hConj33
  rw [s5RepEdgeSpecs_24] at hPerm24 hSgn24 hConj24
  rw [s5RepEdgeSpecs_33] at hPerm33 hSgn33 hConj33
  rw [lap1DenseLit_eq_lap1] at hConj24 hConj33
  exact ⟨hG24, hG33, hPerm24, hSgn24, hPerm33, hSgn33, hConj24, hConj33⟩

/-- The `60 × 60` LLL-reduced `S₅`-typed Hodge eigenbasis (`+ 20` offset to `ℕ` for fast elaboration),
partitioned into `11` pairwise-orthogonal `S₅`-invariant blocks (`1+4+8+4+5+5+5+5+5+6+12 = 60`):
- Block `0` (`0..0`, dim `1`): `sgn`, `λ = 10` (co-exact)
- Block `1` (`1..4`, dim `4`): `4`,   `λ = 5`  (exact)
- Block `2` (`5..12`, dim `8`): `4'`, `λ = 0`  (harmonic `H¹ = 4' ⊕ 4'`)
- Block `3` (`13..16`, dim `4`): `4'`, `λ = 7` (exact)
- Block `4` (`17..21`, dim `5`): `5`,  `λ = 2` (exact)
- Block `5` (`22..26`, dim `5`): `5`,  `λ = 4` (co-exact)
- Block `6` (`27..31`, dim `5`): `5'`, `λ = 4` (exact)
- Block `7` (`32..36`, dim `5`): `5'`, `λ = 6` (exact half)
- Block `8` (`37..41`, dim `5`): `5'`, `λ = 6` (co-exact half)
- Block `9` (`42..47`, dim `6`): `6`,  `λ = 2` (exact)
- Block `10` (`48..59`, dim `12`): `6`, golden `[U₆; V₆]` with `(Δ₁ - 5) U₆ = V₆`, `(Δ₁ - 5) V₆ = 5 U₆` (co-exact). -/
def typedBasisN : List (List ℕ) := [
  [21, 19, 19, 21, 21, 19, 19, 21, 21, 19, 19, 21, 21, 19, 19, 21, 21, 19, 19, 21, 21, 19, 19, 21, 19, 21, 21, 19, 19, 21, 21, 19, 19, 21, 19, 21, 21, 19, 21, 19, 19, 21, 21, 19, 19, 21, 19, 21, 21, 19, 21, 19, 19, 21, 19, 21, 21, 19, 19, 21],
  [21, 20, 21, 20, 20, 20, 21, 20, 21, 20, 20, 20, 21, 20, 21, 20, 20, 20, 20, 20, 20, 20, 20, 20, 21, 20, 21, 20, 20, 20, 21, 20, 21, 20, 21, 20, 21, 20, 20, 20, 20, 20, 21, 20, 21, 20, 21, 20, 21, 20, 21, 21, 20, 20, 21, 21, 21, 21, 21, 21],
  [20, 21, 20, 20, 21, 20, 20, 21, 20, 20, 21, 20, 20, 20, 20, 20, 20, 20, 21, 20, 21, 20, 20, 20, 20, 21, 20, 20, 21, 20, 20, 21, 20, 21, 20, 20, 20, 20, 21, 20, 21, 20, 20, 21, 20, 21, 20, 21, 20, 21, 20, 20, 21, 21, 19, 19, 19, 19, 19, 19],
  [20, 20, 20, 21, 20, 21, 20, 20, 20, 20, 20, 20, 20, 21, 20, 20, 21, 20, 20, 21, 20, 20, 21, 20, 20, 20, 20, 21, 20, 21, 20, 20, 20, 20, 20, 21, 20, 21, 20, 21, 20, 21, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 20, 20, 20, 20, 20, 20],
  [20, 20, 20, 20, 20, 20, 20, 20, 20, 21, 20, 21, 20, 20, 20, 21, 20, 21, 20, 20, 20, 21, 20, 21, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 19, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20],
  [20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 21, 19, 19, 21, 21, 19, 20, 20, 19, 21, 20, 20, 21, 19, 20, 20, 19, 21, 19, 21, 21, 19, 20, 20, 21, 19, 20, 19, 20, 21, 21, 19, 20, 19, 20, 21],
  [20, 20, 20, 20, 21, 19, 20, 20, 20, 20, 19, 21, 20, 20, 20, 20, 21, 19, 19, 21, 21, 19, 19, 21, 20, 20, 20, 20, 19, 21, 19, 21, 21, 20, 21, 19, 19, 20, 20, 20, 20, 20, 20, 20, 20, 21, 21, 19, 19, 20, 19, 21, 20, 20, 20, 20, 19, 21, 21, 19],
  [20, 20, 21, 20, 20, 19, 20, 20, 20, 19, 19, 22, 18, 21, 21, 20, 20, 20, 21, 20, 20, 19, 20, 20, 20, 20, 19, 20, 20, 21, 21, 19, 19, 22, 21, 20, 20, 19, 20, 19, 19, 21, 19, 21, 21, 20, 20, 20, 20, 19, 19, 21, 20, 20, 22, 19, 19, 20, 20, 20],
  [20, 20, 19, 22, 20, 19, 20, 20, 20, 19, 21, 20, 20, 19, 21, 20, 20, 20, 21, 20, 18, 21, 20, 20, 20, 20, 21, 18, 20, 21, 20, 20, 20, 19, 20, 21, 19, 20, 19, 20, 22, 20, 21, 19, 19, 20, 19, 21, 21, 20, 20, 20, 21, 19, 20, 19, 20, 21, 21, 19],
  [20, 22, 19, 20, 19, 20, 20, 18, 20, 21, 22, 19, 20, 21, 21, 18, 19, 21, 20, 21, 19, 20, 19, 21, 20, 18, 21, 20, 21, 20, 21, 21, 19, 19, 19, 20, 20, 20, 21, 18, 20, 22, 21, 21, 19, 19, 18, 20, 22, 20, 21, 19, 19, 21, 20, 19, 21, 20, 20, 20],
  [18, 22, 20, 20, 19, 21, 22, 18, 20, 20, 21, 19, 20, 20, 20, 20, 21, 19, 21, 19, 19, 21, 19, 21, 21, 19, 21, 19, 20, 20, 20, 20, 19, 20, 18, 22, 21, 18, 21, 19, 20, 22, 19, 21, 19, 20, 20, 20, 21, 20, 22, 19, 19, 20, 21, 19, 20, 21, 20, 19],
  [20, 20, 21, 20, 19, 20, 18, 22, 22, 19, 18, 21, 20, 19, 19, 20, 21, 21, 20, 21, 21, 20, 19, 19, 20, 20, 19, 20, 21, 20, 20, 20, 20, 20, 22, 19, 19, 21, 18, 21, 21, 19, 21, 19, 19, 21, 21, 19, 19, 21, 20, 20, 20, 20, 20, 21, 18, 21, 19, 21],
  [20, 20, 20, 20, 19, 21, 20, 20, 22, 18, 19, 21, 20, 20, 18, 22, 21, 19, 21, 19, 21, 19, 19, 21, 19, 21, 21, 19, 20, 20, 20, 20, 19, 20, 20, 20, 21, 20, 19, 21, 20, 20, 19, 21, 19, 20, 22, 18, 19, 22, 20, 21, 21, 18, 21, 21, 18, 21, 20, 19],
  [20, 20, 24, 19, 16, 21, 20, 20, 16, 21, 24, 19, 20, 17, 20, 23, 19, 21, 20, 23, 20, 17, 21, 19, 17, 23, 19, 18, 21, 22, 19, 21, 21, 19, 21, 22, 23, 18, 19, 18, 17, 22, 23, 17, 21, 19, 21, 19, 19, 21, 19, 17, 21, 23, 20, 20, 16, 20, 24, 20],
  [20, 17, 20, 23, 19, 21, 24, 19, 20, 20, 21, 16, 16, 21, 20, 20, 19, 24, 21, 19, 23, 20, 17, 20, 20, 23, 20, 17, 21, 19, 16, 21, 20, 19, 24, 19, 20, 21, 19, 21, 17, 23, 19, 18, 17, 22, 21, 22, 23, 18, 19, 21, 18, 22, 21, 23, 19, 17, 21, 19],
  [20, 23, 20, 17, 21, 19, 20, 17, 20, 23, 19, 21, 20, 23, 20, 17, 21, 19, 23, 17, 17, 23, 23, 17, 17, 20, 23, 20, 16, 24, 19, 24, 17, 24, 21, 16, 23, 16, 16, 24, 20, 20, 23, 20, 17, 24, 21, 16, 23, 16, 19, 17, 24, 20, 17, 23, 19, 17, 21, 23],
  [32, 17, 20, 20, 23, 8, 20, 11, 20, 29, 17, 23, 20, 20, 8, 23, 32, 17, 29, 20, 23, 17, 20, 11, 17, 14, 11, 29, 26, 23, 23, 26, 29, 14, 17, 23, 23, 17, 14, 17, 26, 11, 20, 29, 20, 23, 8, 23, 20, 17, 32, 20, 17, 11, 29, 23, 23, 17, 17, 11],
  [20, 20, 20, 21, 20, 21, 20, 20, 20, 21, 20, 21, 20, 18, 20, 18, 21, 21, 20, 18, 20, 18, 21, 21, 22, 22, 19, 20, 19, 20, 19, 19, 19, 19, 19, 20, 22, 20, 19, 20, 22, 20, 22, 22, 19, 19, 19, 19, 19, 19, 19, 22, 19, 22, 20, 20, 20, 20, 20, 20],
  [23, 20, 20, 19, 20, 22, 17, 20, 20, 21, 20, 18, 17, 19, 23, 21, 22, 18, 20, 19, 20, 21, 19, 21, 22, 19, 19, 18, 22, 24, 19, 19, 19, 22, 19, 18, 22, 24, 19, 18, 19, 18, 18, 21, 21, 18, 21, 21, 21, 18, 21, 18, 21, 21, 17, 23, 20, 23, 20, 17],
  [23, 23, 20, 21, 20, 21, 17, 17, 20, 19, 20, 19, 17, 18, 23, 22, 21, 19, 17, 18, 23, 22, 21, 19, 21, 21, 21, 22, 21, 22, 18, 18, 21, 21, 18, 16, 21, 22, 18, 16, 21, 22, 19, 19, 19, 19, 22, 22, 19, 19, 22, 19, 22, 19, 20, 20, 20, 20, 20, 20],
  [20, 20, 23, 22, 20, 19, 17, 20, 23, 23, 20, 17, 17, 19, 20, 20, 19, 17, 20, 19, 20, 20, 22, 23, 20, 20, 20, 19, 23, 22, 20, 17, 20, 23, 20, 19, 20, 22, 17, 19, 20, 19, 18, 21, 21, 21, 21, 18, 21, 21, 21, 18, 18, 21, 17, 20, 23, 20, 23, 17],
  [17, 17, 23, 20, 23, 20, 20, 20, 23, 21, 23, 21, 20, 20, 17, 18, 20, 21, 20, 20, 17, 18, 20, 21, 19, 19, 22, 19, 22, 19, 19, 19, 22, 22, 19, 22, 19, 19, 19, 22, 19, 19, 20, 20, 23, 23, 17, 17, 23, 23, 17, 20, 17, 20, 20, 20, 20, 20, 20, 20],
  [21, 20, 20, 20, 20, 21, 21, 20, 20, 20, 20, 21, 19, 19, 19, 19, 19, 19, 20, 21, 20, 21, 20, 20, 20, 21, 20, 20, 21, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 19, 20, 20, 21, 20, 21, 20, 20, 20, 19, 20, 20, 20, 19, 19, 19, 20, 21, 20, 21],
  [21, 21, 20, 20, 20, 20, 21, 21, 20, 20, 20, 20, 19, 20, 19, 20, 20, 20, 19, 20, 19, 20, 20, 20, 21, 21, 20, 20, 20, 20, 21, 21, 20, 20, 19, 20, 19, 20, 19, 20, 19, 20, 21, 21, 20, 20, 21, 21, 20, 20, 19, 19, 19, 19, 20, 20, 20, 20, 20, 20],
  [20, 20, 20, 21, 20, 21, 20, 20, 20, 21, 20, 21, 20, 20, 20, 20, 19, 19, 20, 20, 20, 20, 19, 19, 20, 20, 21, 20, 21, 20, 19, 19, 19, 19, 21, 20, 20, 20, 21, 20, 20, 20, 20, 20, 21, 21, 19, 19, 19, 19, 21, 20, 21, 20, 20, 20, 20, 20, 20, 20],
  [21, 20, 21, 20, 20, 20, 20, 20, 19, 19, 20, 20, 20, 20, 19, 19, 20, 20, 20, 20, 20, 21, 20, 21, 20, 21, 20, 21, 20, 20, 20, 21, 20, 20, 20, 21, 20, 20, 19, 19, 19, 19, 20, 20, 19, 20, 21, 20, 21, 20, 19, 20, 20, 20, 20, 19, 21, 21, 19, 20],
  [20, 20, 20, 20, 21, 21, 20, 19, 20, 20, 19, 20, 20, 19, 20, 20, 19, 20, 21, 21, 20, 20, 20, 20, 20, 20, 20, 20, 21, 21, 20, 19, 20, 19, 20, 19, 20, 19, 21, 21, 20, 20, 19, 20, 20, 20, 19, 20, 20, 20, 21, 21, 20, 20, 19, 20, 19, 20, 21, 21],
  [20, 20, 20, 20, 21, 19, 22, 21, 20, 20, 19, 18, 18, 19, 20, 20, 21, 22, 19, 21, 20, 20, 20, 20, 20, 20, 20, 20, 19, 21, 18, 19, 20, 21, 22, 21, 20, 19, 21, 19, 20, 20, 21, 22, 20, 18, 19, 18, 20, 22, 21, 19, 22, 18, 19, 20, 21, 20, 19, 21],
  [17, 17, 23, 23, 20, 20, 22, 21, 17, 20, 20, 20, 18, 19, 23, 20, 20, 20, 19, 21, 23, 20, 17, 20, 17, 17, 23, 23, 20, 20, 22, 21, 17, 20, 18, 19, 23, 20, 19, 21, 23, 17, 21, 22, 20, 20, 21, 22, 20, 20, 19, 19, 18, 18, 19, 20, 19, 20, 21, 21],
  [17, 20, 23, 20, 19, 21, 22, 21, 17, 17, 21, 22, 18, 19, 23, 23, 19, 18, 19, 21, 20, 17, 20, 23, 20, 17, 20, 23, 21, 19, 20, 20, 20, 19, 20, 20, 20, 21, 20, 20, 23, 17, 21, 22, 17, 22, 20, 20, 23, 18, 20, 19, 20, 18, 19, 23, 20, 17, 20, 21],
  [23, 20, 20, 20, 19, 18, 19, 21, 20, 20, 21, 19, 21, 22, 17, 17, 22, 21, 19, 18, 20, 23, 20, 20, 20, 23, 20, 20, 18, 19, 20, 17, 20, 22, 20, 17, 20, 21, 23, 23, 17, 20, 21, 19, 20, 19, 17, 20, 20, 21, 23, 19, 20, 21, 22, 17, 17, 23, 23, 18],
  [20, 20, 20, 23, 19, 18, 20, 17, 20, 23, 21, 19, 20, 17, 20, 20, 22, 21, 23, 23, 20, 20, 17, 17, 20, 20, 23, 20, 18, 19, 21, 22, 17, 22, 19, 21, 20, 21, 18, 19, 20, 20, 17, 20, 23, 19, 22, 21, 17, 21, 18, 23, 19, 20, 17, 20, 21, 20, 19, 23],
  [21, 20, 20, 20, 20, 19, 19, 20, 20, 20, 20, 21, 19, 21, 21, 19, 19, 21, 20, 21, 20, 19, 20, 20, 20, 19, 22, 18, 21, 20, 18, 20, 22, 21, 18, 22, 20, 20, 20, 22, 19, 18, 20, 21, 18, 19, 22, 20, 18, 19, 22, 20, 20, 21, 21, 19, 20, 19, 20, 21],
  [18, 23, 20, 20, 20, 19, 22, 17, 20, 20, 20, 21, 22, 21, 18, 19, 19, 21, 17, 21, 23, 19, 20, 20, 19, 20, 20, 20, 23, 18, 21, 17, 20, 23, 21, 22, 19, 18, 17, 22, 20, 20, 21, 20, 20, 17, 19, 23, 20, 17, 19, 21, 23, 20, 17, 23, 20, 23, 20, 17],
  [19, 20, 20, 23, 20, 18, 21, 20, 20, 17, 20, 22, 21, 19, 19, 21, 18, 22, 20, 19, 20, 21, 23, 17, 22, 19, 19, 18, 18, 24, 19, 23, 19, 18, 19, 18, 22, 24, 23, 18, 19, 18, 18, 21, 21, 22, 21, 17, 21, 22, 21, 18, 17, 21, 21, 19, 20, 19, 20, 21],
  [18, 20, 23, 20, 20, 19, 19, 20, 23, 17, 20, 21, 19, 21, 18, 22, 19, 21, 20, 21, 20, 22, 20, 17, 24, 18, 18, 19, 19, 22, 18, 23, 18, 19, 18, 19, 24, 22, 23, 19, 18, 19, 22, 19, 19, 21, 19, 20, 19, 21, 19, 22, 20, 19, 19, 18, 23, 18, 23, 19],
  [19, 20, 20, 20, 23, 18, 21, 17, 20, 20, 23, 19, 21, 22, 19, 21, 18, 19, 17, 22, 20, 21, 20, 20, 18, 23, 20, 20, 20, 19, 22, 17, 20, 20, 22, 21, 18, 19, 17, 21, 23, 20, 19, 23, 20, 17, 21, 20, 20, 17, 21, 19, 20, 23, 20, 23, 17, 23, 17, 20],
  [21, 20, 20, 20, 19, 20, 20, 20, 20, 19, 21, 20, 20, 21, 19, 20, 20, 20, 20, 19, 20, 20, 20, 21, 20, 19, 20, 20, 20, 21, 19, 20, 20, 20, 21, 20, 20, 19, 20, 20, 21, 20, 20, 20, 21, 20, 20, 21, 19, 20, 20, 20, 19, 20, 19, 20, 20, 20, 20, 21],
  [20, 20, 21, 20, 20, 19, 20, 21, 19, 20, 20, 20, 20, 20, 20, 19, 21, 20, 19, 20, 20, 21, 20, 20, 20, 20, 20, 19, 21, 20, 21, 20, 20, 19, 19, 20, 20, 20, 20, 20, 20, 21, 19, 20, 20, 20, 20, 19, 20, 20, 20, 21, 21, 20, 20, 21, 20, 19, 20, 20],
  [20, 21, 19, 20, 20, 20, 20, 20, 21, 20, 20, 19, 20, 19, 20, 20, 20, 21, 20, 21, 19, 20, 20, 20, 19, 20, 20, 21, 20, 20, 20, 19, 20, 20, 20, 20, 21, 20, 21, 20, 20, 19, 20, 20, 20, 21, 21, 20, 20, 19, 19, 20, 20, 20, 21, 20, 20, 20, 20, 19],
  [19, 20, 20, 21, 20, 20, 20, 19, 20, 20, 20, 21, 20, 20, 21, 20, 20, 19, 21, 20, 20, 20, 19, 20, 20, 21, 19, 20, 20, 20, 20, 20, 21, 20, 20, 19, 20, 20, 20, 21, 19, 20, 21, 20, 20, 19, 20, 20, 20, 21, 20, 19, 20, 20, 20, 20, 21, 20, 19, 20],
  [20, 21, 20, 20, 20, 19, 21, 20, 20, 19, 20, 20, 19, 20, 20, 20, 21, 20, 20, 20, 19, 20, 20, 21, 19, 20, 20, 20, 21, 20, 20, 20, 20, 19, 20, 19, 21, 20, 20, 21, 20, 20, 20, 19, 21, 20, 20, 20, 19, 20, 20, 20, 20, 21, 20, 20, 21, 20, 19, 20],
  [21, 20, 20, 20, 20, 20, 21, 20, 20, 21, 20, 21, 19, 20, 19, 20, 20, 19, 20, 20, 20, 20, 20, 19, 20, 19, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 21, 20, 21, 20, 20, 19, 19, 19, 21, 20, 21, 21, 19, 20, 20, 21, 20, 20, 20, 20, 20, 20],
  [20, 21, 20, 20, 20, 20, 20, 21, 20, 21, 20, 21, 20, 20, 20, 20, 20, 19, 19, 20, 19, 20, 20, 19, 19, 20, 20, 20, 20, 20, 19, 20, 20, 20, 21, 20, 21, 20, 20, 20, 20, 20, 19, 20, 19, 19, 20, 21, 21, 21, 20, 21, 19, 20, 20, 20, 20, 20, 20, 20],
  [21, 20, 21, 20, 21, 20, 20, 19, 19, 20, 19, 20, 20, 20, 19, 20, 20, 20, 21, 20, 20, 20, 20, 20, 20, 19, 20, 19, 20, 19, 20, 19, 20, 20, 20, 20, 20, 21, 21, 20, 21, 21, 21, 20, 20, 20, 21, 20, 20, 20, 19, 19, 20, 20, 20, 20, 20, 20, 20, 20],
  [20, 20, 21, 20, 20, 20, 19, 20, 19, 20, 20, 19, 21, 20, 20, 21, 20, 21, 20, 20, 20, 19, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 20, 19, 20, 20, 20, 21, 20, 21, 20, 21, 20, 21, 20, 20, 20, 19, 20, 20, 20, 19, 20, 19, 21, 21, 19, 20],
  [20, 20, 20, 21, 20, 20, 20, 20, 20, 20, 20, 19, 20, 21, 20, 21, 20, 21, 20, 19, 20, 19, 19, 20, 20, 20, 19, 20, 20, 20, 21, 20, 21, 20, 19, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 21, 20, 19, 20, 19, 20, 20, 21, 20, 19, 19, 20, 21, 20, 21],
  [20, 20, 20, 20, 20, 21, 20, 20, 20, 19, 20, 20, 20, 19, 20, 19, 19, 20, 20, 21, 20, 21, 20, 21, 20, 20, 20, 20, 19, 20, 20, 21, 20, 21, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 21, 20, 19, 20, 19, 20, 21, 20, 20, 20, 21, 21, 20, 19, 20, 19],
  [21, 20, 20, 20, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 21, 20, 20, 20, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 19, 20, 19, 20, 20, 20, 20, 19],
  [20, 21, 20, 20, 20, 20, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 19, 20, 20, 21, 20, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 19, 20, 20, 20, 19, 20, 20, 20, 21, 20, 20, 20, 20, 21],
  [20, 20, 20, 20, 21, 20, 20, 20, 20, 20, 21, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 19, 20, 20, 21, 20, 20, 20, 21, 20, 20, 19, 20, 20, 20, 20, 20, 20],
  [20, 19, 20, 20, 20, 20, 21, 20, 20, 20, 20, 20, 21, 20, 20, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 20, 21, 20, 20, 20, 20, 21, 20, 19, 20, 20, 20, 19, 20, 20, 20, 20, 19, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20],
  [20, 20, 20, 21, 20, 20, 19, 20, 20, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 20, 20, 20, 21, 20, 20, 20, 20, 20, 20, 19, 20, 21, 20, 20, 20, 20, 20, 19, 21, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20, 21, 20, 21, 20, 20],
  [19, 20, 20, 20, 20, 20, 20, 21, 20, 20, 20, 20, 20, 20, 19, 20, 20, 20, 21, 20, 20, 20, 20, 20, 20, 20, 21, 20, 20, 20, 20, 20, 21, 20, 20, 19, 20, 20, 20, 19, 20, 20, 20, 20, 20, 19, 20, 20, 20, 19, 20, 20, 20, 20, 20, 20, 20, 20, 20, 20],
  [21, 19, 19, 21, 20, 21, 19, 19, 19, 19, 20, 21, 19, 20, 21, 21, 21, 21, 19, 20, 19, 21, 21, 19, 19, 20, 19, 21, 21, 19, 20, 21, 19, 21, 20, 21, 19, 19, 21, 21, 20, 21, 21, 21, 20, 21, 21, 19, 20, 21, 21, 21, 19, 21, 19, 21, 21, 21, 21, 19],
  [19, 21, 20, 21, 19, 21, 19, 19, 20, 21, 19, 19, 19, 20, 19, 21, 21, 19, 19, 20, 21, 21, 21, 21, 20, 19, 21, 19, 19, 21, 21, 20, 21, 19, 21, 21, 20, 21, 20, 21, 19, 19, 21, 21, 21, 20, 19, 21, 21, 20, 19, 21, 21, 21, 21, 19, 19, 19, 19, 21],
  [21, 19, 21, 20, 21, 19, 20, 19, 21, 21, 21, 21, 20, 19, 21, 19, 19, 21, 19, 19, 19, 19, 20, 21, 21, 19, 19, 21, 19, 20, 21, 20, 19, 19, 21, 21, 21, 20, 20, 21, 19, 21, 19, 19, 19, 21, 21, 21, 19, 21, 21, 19, 21, 19, 19, 20, 19, 20, 19, 19],
  [19, 19, 19, 19, 21, 20, 21, 21, 19, 20, 21, 21, 21, 19, 19, 21, 20, 21, 21, 19, 19, 21, 19, 20, 20, 19, 21, 21, 21, 21, 21, 19, 21, 21, 21, 19, 20, 21, 19, 19, 19, 21, 21, 20, 19, 19, 21, 19, 19, 19, 21, 21, 19, 20, 19, 19, 20, 19, 20, 19],
  [21, 21, 21, 21, 20, 19, 19, 21, 21, 19, 20, 19, 19, 19, 21, 20, 19, 19, 21, 19, 21, 20, 21, 19, 19, 19, 20, 21, 19, 19, 19, 21, 20, 19, 19, 21, 19, 19, 21, 21, 19, 21, 21, 20, 21, 19, 20, 19, 21, 19, 20, 21, 19, 20, 19, 21, 19, 21, 19, 19],
  [19, 19, 21, 20, 19, 19, 21, 21, 21, 21, 19, 20, 21, 19, 19, 21, 19, 20, 21, 19, 19, 21, 20, 21, 19, 20, 21, 21, 21, 21, 19, 21, 21, 21, 19, 19, 19, 21, 21, 19, 20, 21, 20, 21, 19, 19, 19, 21, 19, 19, 19, 20, 21, 21, 21, 21, 20, 21, 20, 21]]

def typedBasisT : List (List ℤ) := unpackMatOffset 20 typedBasisN

/-- Row sums of `typedBasisN` (`60` naturals), enabling pure-`ℕ` GMP kernel inner products. -/
def typedBasisSumsN : List ℕ := [1200, 1224, 1212, 1200, 1188, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1200, 1194, 1198, 1198, 1198, 1202, 1198, 1210, 1206, 1198, 1198, 1194, 1206]

theorem typedBasisSumsN_eq : typedBasisSumsN = typedBasisN.map List.sum := by decide +kernel

/-- Row sums of `pHarmN` (`60` naturals), enabling pure-`ℕ` GMP harmonic projector inner products. -/
def pHarmSumsN : List ℕ := [60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000, 60000]

theorem pHarmSumsN_eq : pHarmSumsN = pHarmN.map List.sum := by decide +kernel

/-- `(startRow, dim)` of each of the `11` typed blocks. -/
def blockSlices : List (ℕ × ℕ) :=
  [(0, 1), (1, 4), (5, 8), (13, 4), (17, 5), (22, 5), (27, 5), (32, 5), (37, 5), (42, 6), (48, 12)]

/-- Block index `0..10` of basis row `r < 60`. -/
def blockOfRow (r : ℕ) : ℕ :=
  if r < 1 then 0 else if r < 5 then 1 else if r < 13 then 2 else if r < 17 then 3
  else if r < 22 then 4 else if r < 27 then 5 else if r < 32 then 6 else if r < 37 then 7
  else if r < 42 then 8 else if r < 48 then 9 else 10

/-- Diagonal block Gram tables (`+ 200` `ℕ` offset). -/
def blockGramsN : List (List (List ℕ)) := [
  [[260]],
  [[224, 194, 194, 194], [194, 224, 194, 194], [194, 194, 224, 194], [194, 194, 194, 224]],
  [[224, 191, 212, 188, 209, 209, 191, 191], [191, 230, 206, 197, 185, 188, 212, 212], [212, 206, 242, 194, 194, 200, 200, 206], [188, 197, 194, 242, 209, 209, 197, 197], [209, 185, 194, 209, 266, 233, 173, 173], [209, 188, 200, 209, 233, 266, 170, 206], [191, 212, 200, 197, 173, 170, 260, 224], [191, 212, 206, 197, 173, 206, 224, 266]],
  [[452, 242, 200, 74], [242, 452, 200, 74], [200, 200, 620, 200], [74, 74, 200, 2468]],
  [[272, 200, 200, 200, 200], [200, 392, 296, 296, 152], [200, 296, 392, 248, 104], [200, 296, 248, 392, 248], [200, 152, 104, 248, 392]],
  [[224, 208, 208, 208, 208], [208, 224, 192, 208, 192], [208, 192, 224, 192, 208], [208, 208, 192, 224, 192], [208, 192, 208, 192, 224]],
  [[272, 200, 200, 200, 200], [200, 392, 296, 152, 248], [200, 296, 392, 104, 152], [200, 152, 104, 392, 152], [200, 248, 152, 152, 392]],
  [[272, 200, 200, 200, 200], [200, 392, 104, 152, 296], [200, 104, 392, 296, 152], [200, 152, 296, 392, 104], [200, 296, 152, 104, 392]],
  [[220, 196, 196, 196, 204], [196, 220, 196, 196, 204], [196, 196, 220, 196, 204], [196, 196, 196, 220, 204], [204, 204, 204, 204, 220]],
  [[220, 208, 208, 192, 196, 192], [208, 220, 196, 196, 192, 196], [208, 196, 220, 204, 200, 196], [192, 196, 204, 220, 208, 196], [196, 192, 200, 208, 220, 192], [192, 196, 196, 196, 192, 220]],
  [[210, 198, 200, 200, 202, 198, 210, 190, 200, 200, 210, 190], [198, 210, 198, 198, 200, 200, 190, 210, 190, 190, 200, 200], [200, 198, 210, 200, 200, 198, 200, 190, 210, 200, 200, 190], [200, 198, 200, 210, 198, 202, 200, 190, 200, 210, 190, 210], [202, 200, 200, 198, 210, 200, 210, 200, 200, 190, 210, 200], [198, 200, 198, 202, 200, 210, 190, 200, 190, 210, 200, 210], [210, 190, 200, 200, 210, 190, 250, 190, 200, 200, 210, 190], [190, 210, 190, 190, 200, 200, 190, 250, 190, 190, 200, 200], [200, 190, 210, 200, 200, 190, 200, 190, 250, 200, 200, 190], [200, 190, 200, 210, 190, 210, 200, 190, 200, 250, 190, 210], [210, 200, 200, 190, 210, 200, 210, 200, 200, 190, 250, 200], [190, 200, 190, 210, 200, 210, 190, 200, 190, 210, 200, 250]]]

def blockGramsLit : List (List (List ℤ)) := blockGramsN.map (unpackMatOffset 200)

/-- Small-integer reduced Gram inverses (`+ 200` `ℕ` offset). -/
def blockGramInvsN : List (List (List ℕ)) := [
  [[201]],
  [[202, 201, 201, 201], [201, 202, 201, 201], [201, 201, 202, 201], [201, 201, 201, 202]],
  [[236, 210, 189, 211, 199, 195, 199, 205], [210, 220, 195, 203, 201, 201, 199, 199], [189, 195, 214, 198, 201, 201, 201, 198], [211, 203, 198, 214, 199, 197, 199, 202], [199, 201, 201, 199, 212, 194, 200, 205], [195, 201, 201, 197, 194, 214, 206, 193], [199, 199, 201, 199, 200, 206, 212, 195], [205, 199, 198, 202, 205, 193, 195, 212]],
  [[263, 191, 200, 203], [191, 263, 200, 203], [200, 200, 236, 200], [203, 203, 200, 207]],
  [[206, 200, 200, 200, 200], [200, 204, 199, 198, 201], [200, 199, 204, 199, 202], [200, 198, 199, 204, 198], [200, 201, 202, 198, 204]],
  [[206, 197, 197, 197, 197], [197, 204, 202, 201, 202], [197, 202, 204, 202, 201], [197, 201, 202, 204, 202], [197, 202, 201, 202, 204]],
  [[206, 200, 200, 200, 200], [200, 204, 197, 199, 198], [200, 197, 206, 203, 203], [200, 199, 203, 204, 202], [200, 198, 203, 202, 204]],
  [[206, 200, 200, 200, 200], [200, 204, 202, 199, 198], [200, 202, 204, 198, 199], [200, 199, 198, 204, 202], [200, 198, 199, 202, 204]],
  [[202, 201, 201, 201, 199], [201, 202, 201, 201, 199], [201, 201, 202, 201, 199], [201, 201, 201, 202, 199], [199, 199, 199, 199, 202]],
  [[206, 198, 197, 203, 200, 202], [198, 204, 202, 199, 202, 201], [197, 202, 204, 198, 201, 200], [203, 199, 198, 204, 199, 201], [200, 202, 201, 199, 204, 202], [202, 201, 200, 201, 202, 204]],
  [[350, 165, 300, 125, 245, 135, 170, 235, 180, 215, 155, 265], [165, 250, 175, 215, 150, 275, 235, 190, 225, 185, 210, 185], [300, 175, 275, 150, 230, 155, 180, 225, 185, 210, 170, 245], [125, 215, 150, 250, 175, 235, 215, 185, 210, 190, 225, 165], [245, 150, 230, 175, 275, 100, 155, 210, 170, 225, 185, 220], [135, 275, 155, 235, 100, 350, 265, 185, 245, 165, 220, 170], [170, 235, 180, 215, 155, 265, 230, 193, 220, 185, 209, 187], [235, 190, 225, 185, 210, 185, 193, 210, 195, 203, 190, 215], [180, 225, 185, 210, 170, 245, 220, 195, 215, 190, 206, 191], [215, 185, 210, 190, 225, 165, 185, 203, 190, 210, 195, 207], [155, 210, 170, 225, 185, 220, 209, 190, 206, 195, 215, 180], [265, 185, 245, 165, 220, 170, 187, 215, 191, 207, 180, 230]]]

def blockGramInvs : List (List (List ℤ)) := blockGramInvsN.map (unpackMatOffset 200)

def blockGramScales : List ℤ := [60, 30, 420, 15120, 432, 48, 432, 432, 24, 40, 40]

/-- Stacked `60 × 60` dual block basis `W_k = inv_k · B_k` (`+ 300` `ℕ` offset). -/
def dualTypedBasisN : List (List ℕ) := [
  [301, 299, 299, 301, 301, 299, 299, 301, 301, 299, 299, 301, 301, 299, 299, 301, 301, 299, 299, 301, 301, 299, 299, 301, 299, 301, 301, 299, 299, 301, 301, 299, 299, 301, 299, 301, 301, 299, 301, 299, 299, 301, 301, 299, 299, 301, 299, 301, 301, 299, 301, 299, 299, 301, 299, 301, 301, 299, 299, 301],
  [302, 301, 302, 301, 301, 301, 302, 301, 302, 301, 301, 301, 302, 301, 302, 301, 301, 301, 301, 301, 301, 301, 301, 301, 301, 300, 301, 300, 300, 300, 301, 300, 301, 300, 301, 300, 301, 300, 300, 300, 300, 300, 301, 300, 301, 300, 301, 300, 301, 300, 301, 301, 300, 300, 301, 301, 301, 301, 301, 301],
  [301, 302, 301, 301, 302, 301, 301, 302, 301, 301, 302, 301, 301, 301, 301, 301, 301, 301, 302, 301, 302, 301, 301, 301, 300, 301, 300, 300, 301, 300, 300, 301, 300, 301, 300, 300, 300, 300, 301, 300, 301, 300, 300, 301, 300, 301, 300, 301, 300, 301, 300, 300, 301, 301, 299, 299, 299, 299, 299, 299],
  [301, 301, 301, 302, 301, 302, 301, 301, 301, 301, 301, 301, 301, 302, 301, 301, 302, 301, 301, 302, 301, 301, 302, 301, 300, 300, 300, 301, 300, 301, 300, 300, 300, 300, 300, 301, 300, 301, 300, 301, 300, 301, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 300, 300, 300, 300, 300, 300],
  [301, 301, 301, 301, 301, 301, 301, 301, 301, 302, 301, 302, 301, 301, 301, 302, 301, 302, 301, 301, 301, 302, 301, 302, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 299, 300, 300, 300, 300, 300, 300, 300, 300, 300, 300, 300, 300, 300, 300, 300, 300, 300, 300],
  [310, 288, 278, 322, 312, 290, 292, 310, 308, 290, 302, 298, 322, 278, 290, 312, 310, 288, 290, 308, 298, 302, 292, 310, 326, 276, 286, 314, 324, 274, 278, 320, 286, 304, 308, 292, 316, 284, 280, 322, 296, 314, 284, 314, 316, 274, 310, 292, 326, 284, 290, 274, 322, 314, 314, 274, 292, 284, 322, 314],
  [298, 304, 290, 306, 320, 282, 304, 294, 296, 306, 294, 306, 310, 294, 302, 296, 318, 280, 278, 320, 310, 290, 280, 322, 312, 286, 300, 304, 290, 308, 276, 326, 314, 296, 310, 286, 288, 292, 302, 300, 300, 310, 298, 304, 302, 308, 312, 286, 298, 292, 288, 302, 300, 310, 300, 288, 290, 312, 324, 286],
  [298, 304, 316, 296, 294, 292, 300, 298, 298, 292, 292, 320, 272, 316, 316, 294, 294, 308, 316, 298, 296, 292, 304, 294, 292, 306, 294, 294, 296, 318, 320, 282, 292, 318, 308, 304, 294, 296, 304, 282, 294, 306, 298, 304, 304, 306, 292, 306, 296, 294, 294, 316, 294, 296, 316, 296, 294, 304, 292, 298],
  [306, 292, 284, 328, 306, 284, 296, 306, 302, 284, 308, 304, 304, 284, 308, 306, 302, 296, 308, 302, 280, 308, 300, 302, 306, 296, 304, 284, 306, 304, 294, 304, 296, 294, 306, 306, 294, 296, 282, 308, 318, 302, 304, 294, 298, 292, 294, 308, 316, 294, 292, 296, 320, 292, 306, 282, 296, 304, 318, 294],
  [312, 312, 290, 298, 290, 298, 288, 288, 310, 302, 310, 302, 298, 314, 302, 286, 288, 312, 298, 314, 302, 286, 288, 312, 288, 288, 310, 302, 310, 302, 312, 312, 290, 290, 302, 286, 298, 312, 302, 286, 298, 312, 312, 312, 290, 290, 288, 288, 310, 310, 298, 302, 298, 302, 300, 300, 300, 300, 300, 300],
  [272, 316, 316, 294, 294, 308, 316, 296, 298, 304, 292, 294, 298, 292, 300, 298, 320, 292, 304, 294, 298, 316, 292, 296, 316, 296, 296, 294, 294, 304, 294, 294, 304, 306, 292, 318, 298, 282, 306, 296, 304, 306, 294, 294, 292, 318, 308, 304, 294, 296, 320, 292, 282, 306, 304, 298, 294, 316, 292, 296],
  [288, 312, 314, 298, 286, 302, 288, 312, 314, 298, 286, 302, 298, 290, 298, 290, 312, 312, 302, 310, 302, 310, 288, 288, 310, 290, 288, 300, 312, 300, 302, 298, 298, 302, 312, 300, 290, 300, 288, 300, 310, 300, 310, 290, 288, 312, 302, 298, 298, 302, 312, 290, 288, 310, 302, 302, 286, 312, 286, 312],
  [314, 296, 286, 304, 294, 306, 296, 294, 314, 286, 306, 304, 304, 306, 286, 314, 294, 296, 306, 294, 304, 286, 296, 314, 286, 304, 314, 296, 306, 294, 304, 306, 286, 294, 296, 294, 314, 306, 294, 306, 296, 304, 294, 316, 296, 284, 306, 284, 304, 316, 294, 306, 316, 284, 306, 304, 294, 296, 306, 294],
  [336, 318, 552, 210, 66, 318, 264, 282, 48, 390, 534, 282, 336, 102, 264, 498, 282, 318, 318, 498, 282, 102, 390, 210, 102, 444, 210, 228, 372, 444, 282, 372, 390, 228, 318, 444, 498, 156, 228, 156, 156, 372, 498, 156, 390, 228, 318, 228, 210, 372, 282, 102, 372, 444, 318, 282, 66, 318, 534, 282],
  [336, 102, 264, 498, 282, 318, 552, 210, 336, 318, 318, 66, 48, 390, 264, 282, 282, 534, 390, 210, 498, 318, 102, 282, 318, 444, 282, 156, 372, 228, 66, 372, 318, 228, 534, 228, 282, 372, 228, 372, 156, 444, 210, 228, 102, 444, 318, 444, 498, 156, 282, 390, 156, 372, 390, 498, 282, 102, 318, 210],
  [300, 408, 300, 192, 336, 264, 300, 192, 300, 408, 264, 336, 300, 408, 300, 192, 336, 264, 408, 192, 192, 408, 408, 192, 192, 300, 408, 300, 156, 444, 264, 444, 192, 444, 336, 156, 408, 156, 156, 444, 300, 300, 408, 300, 192, 444, 336, 156, 408, 156, 264, 192, 444, 300, 192, 408, 264, 192, 336, 408],
  [384, 270, 312, 306, 306, 222, 312, 234, 288, 366, 294, 306, 288, 294, 216, 330, 378, 294, 366, 306, 330, 270, 294, 234, 270, 276, 234, 348, 348, 324, 306, 348, 366, 252, 294, 324, 330, 276, 252, 276, 324, 252, 306, 348, 294, 324, 222, 324, 306, 276, 378, 294, 276, 252, 366, 330, 306, 270, 294, 234],
  [300, 300, 300, 306, 300, 306, 300, 300, 300, 306, 300, 306, 300, 288, 300, 288, 306, 306, 300, 288, 300, 288, 306, 306, 312, 312, 294, 300, 294, 300, 294, 294, 294, 294, 294, 300, 312, 300, 294, 300, 312, 300, 312, 312, 294, 294, 294, 294, 294, 294, 294, 312, 294, 312, 300, 300, 300, 300, 300, 300],
  [306, 294, 297, 291, 303, 309, 297, 303, 297, 300, 303, 300, 297, 300, 306, 300, 309, 300, 303, 300, 294, 300, 291, 300, 306, 294, 297, 291, 303, 309, 297, 303, 297, 303, 297, 300, 306, 309, 303, 300, 294, 291, 297, 303, 306, 294, 297, 303, 306, 294, 297, 297, 303, 303, 294, 312, 294, 312, 294, 294],
  [303, 306, 303, 303, 306, 303, 294, 288, 303, 294, 306, 303, 294, 294, 303, 303, 303, 303, 288, 294, 306, 303, 303, 294, 300, 303, 309, 309, 303, 300, 291, 294, 309, 303, 291, 291, 300, 300, 294, 291, 303, 309, 300, 294, 300, 303, 300, 303, 300, 303, 300, 300, 303, 294, 306, 297, 297, 297, 297, 306],
  [297, 303, 306, 309, 294, 291, 297, 303, 306, 309, 294, 291, 297, 300, 297, 300, 291, 291, 303, 300, 303, 300, 309, 309, 297, 303, 297, 300, 303, 300, 306, 294, 297, 303, 306, 300, 297, 300, 294, 300, 303, 300, 297, 303, 297, 303, 306, 294, 297, 303, 306, 297, 294, 303, 294, 294, 312, 294, 312, 294],
  [297, 294, 306, 297, 312, 306, 297, 294, 306, 297, 312, 306, 297, 297, 297, 297, 306, 306, 294, 297, 294, 297, 297, 297, 300, 297, 309, 300, 306, 300, 291, 297, 309, 306, 291, 300, 300, 300, 297, 300, 297, 300, 300, 297, 309, 306, 291, 297, 309, 306, 291, 300, 297, 297, 303, 303, 294, 303, 294, 303],
  [300, 297, 297, 297, 297, 300, 303, 300, 303, 300, 303, 303, 297, 297, 300, 297, 300, 297, 300, 303, 303, 303, 303, 300, 297, 300, 297, 297, 300, 297, 300, 300, 303, 300, 300, 300, 303, 303, 300, 300, 300, 303, 300, 303, 300, 303, 300, 300, 300, 297, 300, 300, 300, 297, 297, 297, 300, 303, 300, 303],
  [302, 304, 301, 302, 302, 301, 301, 302, 299, 301, 298, 299, 299, 301, 298, 302, 299, 301, 298, 299, 296, 298, 298, 299, 304, 302, 302, 301, 301, 302, 302, 301, 298, 299, 298, 299, 296, 298, 299, 301, 298, 299, 302, 301, 301, 299, 301, 302, 299, 301, 299, 298, 298, 299, 301, 302, 299, 298, 301, 299],
  [301, 302, 302, 304, 301, 302, 299, 301, 298, 302, 299, 301, 301, 302, 299, 301, 298, 299, 299, 298, 298, 299, 296, 298, 302, 301, 304, 302, 302, 301, 298, 299, 296, 298, 302, 301, 298, 299, 301, 299, 299, 298, 301, 299, 302, 301, 299, 298, 298, 299, 301, 299, 302, 301, 302, 301, 301, 299, 299, 298],
  [302, 301, 304, 302, 302, 301, 298, 299, 296, 298, 298, 299, 302, 301, 298, 299, 299, 301, 301, 299, 299, 301, 298, 302, 301, 302, 302, 304, 301, 302, 299, 301, 298, 299, 301, 302, 299, 298, 299, 298, 298, 296, 299, 298, 298, 299, 301, 299, 302, 301, 299, 301, 301, 302, 301, 299, 302, 301, 298, 299],
  [301, 302, 302, 301, 304, 302, 299, 298, 298, 299, 296, 298, 301, 299, 299, 301, 298, 302, 302, 301, 298, 299, 299, 301, 302, 301, 301, 302, 302, 304, 301, 299, 299, 298, 299, 298, 298, 296, 301, 302, 299, 298, 298, 299, 299, 298, 299, 301, 301, 302, 301, 302, 299, 301, 299, 301, 298, 299, 302, 301],
  [300, 300, 300, 300, 306, 294, 312, 306, 300, 300, 294, 288, 288, 294, 300, 300, 306, 312, 294, 306, 300, 300, 300, 300, 300, 300, 300, 300, 294, 306, 288, 294, 300, 306, 312, 306, 300, 294, 306, 294, 300, 300, 306, 312, 300, 288, 294, 288, 300, 312, 306, 294, 312, 288, 294, 300, 306, 300, 294, 306],
  [294, 288, 303, 306, 306, 303, 303, 306, 297, 303, 294, 297, 297, 303, 306, 294, 297, 303, 294, 297, 312, 306, 294, 297, 288, 294, 306, 303, 303, 306, 306, 303, 294, 297, 294, 297, 312, 294, 297, 303, 306, 297, 306, 303, 303, 297, 303, 306, 297, 303, 297, 294, 294, 297, 303, 294, 297, 306, 303, 297],
  [300, 309, 309, 300, 288, 294, 303, 297, 291, 291, 312, 306, 297, 294, 300, 309, 306, 294, 303, 306, 291, 291, 300, 309, 309, 300, 300, 309, 294, 288, 297, 294, 300, 306, 303, 297, 291, 312, 306, 303, 300, 291, 297, 303, 291, 306, 294, 297, 309, 294, 306, 303, 303, 297, 294, 309, 297, 291, 303, 306],
  [306, 303, 306, 303, 291, 291, 300, 300, 294, 297, 309, 300, 300, 300, 294, 297, 309, 300, 300, 300, 297, 303, 297, 303, 303, 306, 303, 306, 291, 291, 300, 291, 297, 309, 300, 291, 297, 309, 309, 309, 294, 294, 300, 300, 297, 300, 291, 300, 303, 300, 309, 300, 300, 300, 300, 297, 291, 303, 309, 300],
  [303, 306, 303, 306, 291, 291, 300, 291, 297, 303, 309, 300, 300, 291, 297, 303, 309, 300, 309, 309, 294, 297, 294, 297, 306, 303, 306, 303, 291, 291, 300, 300, 294, 309, 300, 300, 294, 309, 300, 300, 297, 297, 291, 300, 303, 300, 300, 300, 297, 300, 300, 309, 300, 300, 291, 303, 300, 297, 300, 309],
  [306, 300, 300, 300, 300, 294, 294, 300, 300, 300, 300, 306, 294, 306, 306, 294, 294, 306, 300, 306, 300, 294, 300, 300, 300, 294, 312, 288, 306, 300, 288, 300, 312, 306, 288, 312, 300, 300, 300, 312, 294, 288, 300, 306, 288, 294, 312, 300, 288, 294, 312, 300, 300, 306, 306, 294, 300, 294, 300, 306],
  [294, 312, 297, 306, 294, 297, 309, 294, 297, 297, 294, 309, 309, 297, 294, 294, 297, 309, 294, 297, 312, 294, 306, 297, 300, 294, 300, 297, 309, 300, 300, 297, 300, 309, 300, 303, 300, 300, 297, 303, 294, 297, 300, 297, 303, 297, 297, 306, 303, 297, 297, 300, 306, 297, 291, 306, 303, 306, 303, 291],
  [297, 306, 294, 312, 297, 294, 309, 297, 294, 294, 297, 309, 309, 294, 297, 297, 294, 309, 297, 294, 306, 297, 312, 294, 300, 297, 300, 294, 300, 309, 300, 303, 300, 300, 300, 297, 300, 309, 303, 297, 297, 294, 291, 303, 306, 303, 303, 294, 306, 303, 303, 291, 294, 303, 300, 303, 297, 303, 297, 300],
  [294, 297, 312, 294, 306, 297, 294, 297, 312, 294, 306, 297, 294, 309, 294, 309, 297, 297, 297, 309, 297, 309, 294, 294, 309, 300, 294, 300, 297, 300, 297, 303, 294, 297, 297, 300, 309, 300, 303, 300, 300, 300, 309, 300, 294, 297, 297, 303, 294, 297, 297, 309, 303, 300, 297, 297, 306, 297, 306, 297],
  [297, 294, 306, 297, 312, 294, 297, 294, 306, 297, 312, 294, 297, 309, 297, 309, 294, 294, 294, 309, 294, 309, 297, 297, 300, 309, 297, 300, 294, 300, 303, 297, 297, 294, 303, 300, 300, 300, 297, 300, 309, 300, 300, 309, 297, 294, 303, 297, 297, 294, 303, 300, 297, 309, 303, 303, 294, 303, 294, 303],
  [301, 300, 300, 301, 298, 300, 299, 300, 300, 299, 302, 300, 301, 301, 299, 299, 300, 300, 300, 299, 300, 301, 299, 301, 300, 299, 299, 300, 300, 302, 299, 299, 301, 300, 301, 300, 300, 298, 301, 300, 301, 300, 300, 301, 301, 300, 301, 301, 299, 300, 299, 300, 299, 299, 299, 301, 300, 299, 300, 301],
  [300, 300, 301, 301, 299, 299, 299, 301, 299, 300, 301, 300, 301, 300, 300, 298, 301, 300, 299, 300, 300, 302, 299, 300, 300, 300, 299, 299, 301, 301, 301, 299, 301, 299, 299, 300, 300, 299, 301, 300, 300, 301, 299, 301, 300, 300, 301, 299, 300, 300, 299, 301, 301, 299, 300, 302, 300, 298, 300, 300],
  [300, 301, 299, 301, 299, 300, 299, 300, 301, 300, 301, 299, 301, 299, 300, 299, 300, 301, 300, 301, 299, 301, 299, 300, 299, 300, 299, 301, 300, 301, 300, 298, 301, 300, 300, 300, 301, 299, 302, 300, 300, 299, 300, 301, 300, 301, 302, 300, 300, 299, 298, 300, 300, 299, 301, 301, 300, 299, 300, 299],
  [299, 300, 300, 302, 299, 300, 299, 299, 300, 300, 301, 301, 301, 300, 301, 299, 300, 299, 301, 300, 300, 301, 298, 300, 300, 301, 298, 300, 300, 301, 300, 299, 302, 300, 300, 299, 300, 299, 301, 301, 299, 300, 301, 301, 300, 299, 301, 300, 300, 301, 299, 299, 300, 299, 300, 301, 301, 299, 299, 300],
  [300, 301, 300, 299, 301, 299, 302, 300, 300, 299, 299, 300, 298, 300, 300, 301, 301, 300, 300, 300, 299, 299, 301, 301, 299, 300, 301, 300, 301, 299, 300, 301, 299, 299, 300, 299, 301, 301, 299, 301, 300, 300, 300, 298, 301, 300, 299, 300, 299, 300, 301, 300, 300, 302, 300, 299, 301, 301, 299, 300],
  [303, 298, 300, 300, 297, 302, 303, 301, 300, 302, 303, 301, 297, 298, 297, 301, 298, 299, 299, 302, 302, 299, 300, 298, 302, 297, 300, 300, 298, 303, 302, 299, 300, 302, 298, 297, 298, 297, 301, 303, 303, 300, 299, 297, 298, 299, 301, 298, 302, 301, 299, 301, 302, 303, 302, 299, 303, 301, 297, 298],
  [300, 304, 301, 302, 302, 301, 299, 302, 299, 301, 298, 301, 301, 301, 300, 300, 299, 299, 298, 299, 296, 300, 298, 299, 296, 300, 298, 299, 299, 298, 298, 301, 302, 301, 302, 301, 304, 302, 299, 299, 300, 301, 298, 301, 299, 299, 299, 302, 301, 301, 301, 302, 298, 299, 299, 300, 299, 300, 301, 301],
  [301, 302, 302, 301, 304, 300, 299, 298, 298, 299, 296, 300, 301, 301, 299, 299, 300, 300, 302, 299, 298, 301, 299, 301, 298, 299, 299, 298, 300, 296, 299, 299, 301, 300, 301, 302, 302, 304, 301, 298, 301, 302, 302, 301, 301, 300, 301, 301, 299, 300, 299, 298, 299, 299, 299, 301, 298, 299, 302, 301],
  [301, 299, 302, 299, 298, 301, 299, 301, 298, 301, 302, 299, 301, 298, 299, 302, 299, 301, 299, 302, 301, 298, 301, 299, 301, 299, 301, 298, 299, 302, 300, 300, 299, 301, 300, 296, 299, 298, 300, 304, 301, 302, 299, 301, 299, 301, 300, 300, 301, 299, 300, 301, 300, 299, 302, 298, 304, 302, 296, 298],
  [301, 302, 300, 304, 301, 302, 301, 301, 300, 300, 299, 299, 299, 302, 299, 301, 298, 301, 299, 298, 298, 299, 296, 300, 298, 299, 296, 300, 298, 299, 302, 301, 304, 302, 298, 301, 302, 301, 299, 299, 301, 300, 299, 299, 300, 301, 299, 298, 300, 299, 301, 301, 302, 301, 298, 299, 299, 301, 301, 302],
  [302, 301, 301, 302, 300, 304, 301, 301, 299, 299, 300, 300, 299, 298, 298, 299, 296, 300, 299, 302, 299, 301, 298, 301, 299, 298, 298, 299, 296, 300, 301, 302, 302, 304, 299, 299, 301, 300, 298, 301, 302, 301, 299, 299, 301, 300, 298, 299, 299, 300, 302, 301, 301, 301, 302, 301, 301, 299, 299, 298],
  [305, 300, 315, 290, 295, 305, 300, 285, 315, 305, 295, 310, 300, 285, 305, 305, 305, 310, 285, 285, 300, 305, 290, 305, 290, 315, 300, 285, 305, 295, 310, 320, 300, 305, 310, 300, 290, 295, 320, 300, 315, 285, 295, 290, 305, 280, 300, 290, 305, 280, 300, 295, 290, 290, 295, 285, 300, 285, 300, 295],
  [300, 305, 300, 300, 310, 305, 300, 305, 300, 290, 310, 295, 300, 295, 300, 295, 305, 295, 305, 295, 305, 295, 300, 290, 295, 290, 300, 300, 295, 300, 305, 295, 300, 295, 305, 300, 295, 300, 295, 300, 290, 300, 295, 310, 290, 305, 295, 305, 290, 305, 295, 295, 305, 310, 305, 305, 310, 305, 310, 305],
  [300, 300, 310, 295, 300, 305, 300, 290, 310, 305, 300, 305, 300, 290, 300, 300, 305, 305, 290, 290, 300, 300, 295, 305, 290, 310, 295, 290, 305, 300, 305, 315, 295, 305, 305, 300, 290, 300, 315, 300, 310, 290, 300, 290, 305, 285, 305, 295, 305, 285, 305, 300, 295, 290, 300, 290, 300, 290, 300, 300],
  [300, 295, 295, 310, 300, 300, 305, 305, 295, 295, 300, 290, 305, 310, 300, 295, 300, 290, 305, 310, 295, 295, 310, 295, 305, 290, 300, 305, 300, 300, 295, 290, 300, 300, 295, 295, 305, 300, 290, 295, 290, 305, 305, 305, 295, 310, 300, 305, 295, 310, 300, 305, 305, 305, 300, 305, 295, 305, 295, 300],
  [300, 300, 295, 300, 295, 290, 295, 295, 295, 315, 295, 305, 295, 300, 300, 310, 290, 305, 295, 300, 300, 310, 300, 315, 310, 310, 300, 295, 310, 295, 300, 310, 300, 310, 300, 300, 310, 295, 310, 300, 310, 295, 305, 285, 305, 295, 300, 290, 305, 295, 300, 305, 290, 285, 300, 300, 290, 300, 290, 300],
  [295, 300, 305, 305, 310, 315, 300, 310, 305, 280, 310, 295, 300, 300, 295, 285, 315, 295, 310, 300, 300, 285, 305, 280, 290, 285, 305, 305, 285, 300, 305, 290, 305, 285, 305, 295, 290, 300, 290, 295, 285, 305, 290, 320, 290, 305, 300, 315, 290, 305, 300, 290, 315, 320, 300, 305, 315, 305, 315, 300],
  [299, 300, 301, 302, 305, 307, 300, 303, 301, 291, 305, 298, 300, 299, 299, 295, 307, 298, 303, 299, 300, 295, 302, 291, 294, 293, 300, 303, 295, 301, 302, 296, 300, 295, 302, 300, 294, 301, 296, 300, 293, 303, 297, 310, 295, 304, 300, 306, 295, 304, 300, 297, 306, 310, 301, 303, 308, 303, 308, 301],
  [300, 299, 304, 300, 298, 303, 300, 295, 304, 302, 298, 301, 300, 297, 300, 301, 303, 301, 295, 297, 299, 301, 300, 302, 297, 302, 300, 296, 301, 300, 303, 305, 300, 301, 303, 300, 297, 300, 305, 300, 302, 296, 301, 298, 302, 295, 301, 299, 302, 295, 301, 301, 299, 298, 299, 295, 298, 295, 298, 299],
  [300, 300, 302, 301, 304, 303, 300, 302, 302, 295, 304, 299, 300, 298, 300, 296, 303, 299, 302, 298, 300, 296, 301, 295, 298, 294, 301, 302, 295, 300, 303, 297, 301, 295, 303, 300, 298, 300, 297, 300, 294, 302, 296, 306, 295, 303, 299, 305, 295, 303, 299, 296, 305, 306, 300, 302, 304, 302, 304, 300],
  [300, 301, 297, 298, 300, 296, 299, 299, 297, 305, 300, 302, 299, 298, 300, 305, 296, 302, 299, 298, 301, 305, 298, 305, 303, 302, 300, 299, 304, 300, 301, 302, 300, 304, 301, 301, 303, 300, 302, 301, 302, 299, 303, 295, 301, 298, 300, 295, 301, 298, 300, 303, 295, 295, 300, 299, 297, 299, 297, 300],
  [300, 300, 297, 304, 301, 298, 301, 305, 297, 297, 301, 295, 301, 304, 300, 298, 298, 295, 305, 304, 300, 298, 304, 297, 302, 294, 300, 305, 298, 301, 296, 294, 300, 298, 296, 300, 302, 301, 294, 300, 294, 305, 303, 303, 299, 305, 300, 302, 299, 305, 300, 303, 302, 303, 300, 304, 298, 304, 298, 300],
  [301, 300, 307, 295, 298, 301, 300, 294, 307, 304, 298, 305, 300, 292, 301, 303, 301, 305, 294, 292, 300, 303, 295, 304, 294, 307, 299, 295, 303, 300, 303, 310, 299, 303, 303, 301, 294, 300, 310, 301, 307, 295, 298, 296, 302, 291, 300, 297, 302, 291, 300, 298, 297, 296, 300, 295, 301, 295, 301, 300]]

def dualTypedBasisLit : List (List ℤ) := unpackMatOffset 300 dualTypedBasisN

/-- Explicit `d_k × d_k` block representation tables for generator `24` (`+ 40000` `ℕ` offset). -/
def s5GenMats24N : List (List (List ℕ)) := [
  [[39940]],
  [[40030, 40000, 40000, 40000], [40000, 40030, 40000, 40000], [40000, 40000, 40030, 40000], [39970, 39970, 39970, 39970]],
  [[40210, 40000, 40000, 40210, 40000, 39790, 39790, 40000], [40000, 39790, 39790, 40000, 40000, 40000, 40210, 40000], [40000, 39790, 39790, 40000, 40000, 40000, 39790, 40000], [40000, 40000, 40000, 39580, 40000, 40000, 40000, 40000], [40000, 39790, 40210, 40000, 39580, 40000, 39790, 40000], [39370, 39580, 40420, 39790, 40000, 39790, 39790, 40000], [40000, 40420, 39580, 40000, 40000, 40000, 40000, 40000], [39370, 40000, 40000, 39790, 40000, 40210, 40210, 39580]],
  [[36220, 36220, 47560, 36220], [40000, 24880, 40000, 40000], [51340, 36220, 32440, 36220], [5980, 51340, 17320, 36220]],
  [[39856, 40000, 40144, 40000, 39856], [40288, 40432, 40144, 39568, 40288], [40576, 40000, 40288, 40000, 40144], [40000, 40000, 40432, 39568, 40432], [39424, 40000, 40144, 40000, 40288]],
  [[39952, 40048, 40000, 40000, 40048], [40000, 40048, 40000, 40000, 40000], [39952, 40000, 40000, 40048, 40048], [39952, 40048, 40048, 40000, 40000], [40000, 40000, 40000, 40000, 40048]],
  [[39568, 40000, 40000, 40000, 40000], [40000, 40432, 40000, 40000, 40000], [40000, 40432, 39568, 40000, 40000], [40000, 39568, 40432, 40000, 40432], [40000, 40000, 40432, 40432, 40000]],
  [[40144, 39856, 39712, 40288, 40144], [40000, 40000, 40000, 40000, 40432], [39712, 39856, 39712, 39856, 39712], [40288, 39712, 39856, 39712, 39856], [40000, 40432, 40000, 40000, 40000]],
  [[40000, 40000, 40000, 40000, 39976], [39976, 39976, 39976, 39976, 40024], [40000, 40000, 40000, 40024, 40000], [40000, 40000, 40024, 40000, 40000], [39976, 40000, 40000, 40000, 40000]],
  [[40000, 39960, 40000, 40000, 40000, 40000], [39960, 40000, 40000, 40000, 40000, 40000], [40000, 39960, 40000, 40000, 39960, 39960], [40000, 40000, 40000, 40000, 39960, 40000], [40000, 40000, 40000, 39960, 40000, 40000], [40040, 40000, 39960, 40040, 40000, 40000]],
  [[40000, 39920, 40000, 40000, 40120, 39840, 39920, 40000, 39960, 40040, 40000, 40000], [40080, 40000, 40040, 39920, 40000, 40000, 40000, 40000, 40000, 40000, 39960, 40040], [40000, 39960, 40000, 40000, 40080, 39880, 39960, 40000, 39960, 40040, 40000, 40000], [40000, 40080, 40000, 40000, 39960, 40080, 40040, 40000, 40040, 40000, 40000, 40000], [39880, 40000, 39920, 40040, 40000, 40000, 40000, 39960, 40000, 40000, 40040, 39960], [40160, 40000, 40120, 39920, 40000, 40000, 40000, 40040, 40000, 40000, 39960, 40080], [39600, 40000, 39800, 40200, 40000, 40000, 40000, 39920, 40000, 40000, 40120, 39840], [40000, 40000, 40000, 40000, 39800, 40200, 40080, 40000, 40040, 39920, 40000, 40000], [39800, 40000, 39800, 40200, 40000, 40000, 40000, 39960, 40000, 40000, 40080, 39880], [40200, 40000, 40200, 40000, 40000, 40000, 40000, 40080, 40000, 40000, 39960, 40080], [40000, 39800, 40000, 40000, 40200, 39800, 39880, 40000, 39920, 40040, 40000, 40000], [40000, 40200, 40000, 40000, 39800, 40400, 40160, 40000, 40120, 39920, 40000, 40000]]]

def s5GenMats24 : List (List (List ℤ)) := s5GenMats24N.map (unpackMatOffset 40000)

/-- Explicit `d_k × d_k` block representation tables for generator `33` (`+ 20000` `ℕ` offset). -/
def s5GenMats33N : List (List (List ℕ)) := [
  [[20060]],
  [[20000, 20030, 20000, 20000], [20000, 20000, 20030, 20000], [20000, 20000, 20000, 20030], [19970, 19970, 19970, 19970]],
  [[20000, 19790, 20000, 20210, 19790, 20000, 20000, 20000], [20210, 20000, 19790, 20000, 20210, 20000, 20000, 20210], [20420, 20210, 19790, 20420, 20000, 19790, 19790, 20210], [19580, 20000, 20210, 19790, 20210, 19790, 19790, 20210], [19790, 20000, 20000, 19790, 19580, 20210, 19790, 20000], [20210, 20000, 20210, 20000, 19790, 20000, 20000, 20210], [20210, 19790, 20000, 20000, 20210, 19790, 19790, 20000], [20630, 20000, 19790, 20000, 20210, 19580, 20000, 20210]],
  [[23780, 8660, 12440, 18740], [35120, 20000, 20000, 20000], [16220, 31340, 12440, 16220], [8660, 8660, 42680, 8660]],
  [[19856, 20000, 19712, 20000, 19856], [20288, 20000, 19712, 20432, 19856], [19712, 20000, 19856, 20432, 19712], [20000, 19568, 20000, 20432, 20000], [20288, 19568, 20144, 20000, 19856]],
  [[20048, 20000, 19952, 19952, 20000], [20000, 20000, 20000, 20000, 20048], [20048, 19952, 19952, 19952, 19952], [20048, 20000, 20000, 20000, 20000], [20000, 20000, 19952, 20000, 20000]],
  [[19856, 20000, 20288, 20288, 20144], [20000, 20432, 19568, 20000, 19568], [19712, 20000, 19712, 20144, 19856], [20576, 20000, 20144, 20144, 20288], [19712, 20432, 19712, 19712, 19856]],
  [[20144, 20288, 20144, 19856, 19712], [20288, 20000, 20432, 19856, 20144], [20000, 19856, 19712, 19712, 19856], [20000, 19712, 19856, 19856, 19712], [20576, 20000, 20000, 20144, 20288]],
  [[20024, 20000, 20000, 20000, 20000], [19976, 19976, 19976, 19976, 20024], [20000, 20024, 20000, 20000, 20000], [20000, 20000, 20024, 20000, 20000], [20000, 20000, 20000, 19976, 20000]],
  [[19960, 20000, 20000, 19960, 20000, 19960], [20000, 20000, 19960, 20000, 20000, 20000], [20000, 20000, 20000, 20000, 20000, 19960], [20000, 20000, 20000, 20040, 20000, 20000], [19960, 20040, 20040, 20000, 20000, 20000], [20040, 20000, 20000, 20000, 20040, 20040]],
  [[20040, 20000, 20000, 20000, 20000, 20000, 20000, 20000, 20000, 20000, 20000, 20000], [20000, 20040, 20000, 20000, 19920, 20120, 20040, 20000, 20040, 19960, 20000, 20000], [20000, 20000, 20000, 20040, 20000, 20000, 20000, 20000, 20000, 20000, 20000, 20000], [19920, 20000, 19960, 20080, 20000, 20000, 20000, 20000, 20000, 20000, 20040, 19960], [20000, 20080, 20000, 20000, 19880, 20160, 20080, 20000, 20040, 19960, 20000, 20000], [20000, 20040, 20000, 20000, 20000, 20000, 20000, 20000, 20000, 20000, 20000, 20000], [20000, 20000, 20000, 20000, 20000, 20000, 20040, 20000, 20000, 20000, 20000, 20000], [20200, 20000, 20200, 19800, 20000, 20000, 20000, 20040, 20000, 20000, 19920, 20120], [20000, 20000, 20000, 20000, 20000, 20000, 20000, 20000, 20000, 20040, 20000, 20000], [20000, 20000, 20000, 20000, 20200, 19800, 19920, 20000, 19960, 20080, 20000, 20000], [20400, 20000, 20200, 19800, 20000, 20000, 20000, 20080, 20000, 20000, 19880, 20160], [20000, 20000, 20000, 20000, 20000, 20000, 20000, 20040, 20000, 20000, 20000, 20000]]]

def s5GenMats33 : List (List (List ℤ)) := s5GenMats33N.map (unpackMatOffset 20000)

/-- Irreducible `S₅` character index (`1..6`) and multiplicity (`1` or `2`) of each of the `11` blocks. -/
def blockCharSpec : List (Fin 7 × ℤ) :=
  [(1, 1), (2, 1), (3, 2), (3, 1), (4, 1), (4, 1), (5, 1), (5, 1), (5, 1), (6, 1), (6, 2)]

def s5CharOf : Fin 7 → (Fin 7 → ℤ)
  | 0 => QOU.Brings.S5Char.chiTriv
  | 1 => QOU.Brings.S5Char.chiSign
  | 2 => QOU.Brings.S5Char.chiStd
  | 3 => QOU.Brings.S5Char.chi2111
  | 4 => QOU.Brings.S5Char.chi32
  | 5 => QOU.Brings.S5Char.chi221
  | 6 => QOU.Brings.S5Char.chi311

def sliceRows {α : Type*} (M : List α) (st len : ℕ) : List α :=
  (M.drop st).take len

/-- Upper-triangular pairwise orthogonality check `<B_k, B_j> = 0` for all `0 ≤ k < j < blocks.length`. -/
def blocksPairwiseOrthogonal : List (List (List ℤ)) → Bool
  | [] => true
  | Bk :: rest =>
      (rest.all fun Bj => Bk.all fun r1 => Bj.all fun r2 => (List.zipWith (· * ·) r1 r2).sum == 0) &&
      blocksPairwiseOrthogonal rest

/-- Pure-`ℕ` `+20`-offset dot product `∑ (a_e - 20)(b_e - 20) = (∑ a_e b_e + 24000) - 20(s_1 + s_2)` for length-`60` rows. -/
def natDot20 (p1 p2 : ℕ × List ℕ) : ℤ :=
  Int.ofNat ((List.zipWith (· * ·) p1.2 p2.2).sum + 24000) - 20 * Int.ofNat (p1.1 + p2.1)

/-- Pure-`ℕ` `(+20, +1000)`-offset dot product `∑ (a_e - 20)(p_e - 1000)` for length-`60` rows. -/
def natDot20_1000 (p1 p2 : ℕ × List ℕ) : ℤ :=
  Int.ofNat ((List.zipWith (· * ·) p1.2 p2.2).sum + 1200000) -
    1000 * Int.ofNat p1.1 - 20 * Int.ofNat p2.1

def blocksPairwiseOrthogonalNat : List (List (ℕ × List ℕ)) → Bool
  | [] => true
  | Bk :: rest =>
      (rest.all fun Bj => Bk.all fun p1 => Bj.all fun p2 =>
        (List.zipWith (· * ·) p1.2 p2.2).sum + 24000 == 20 * (p1.1 + p2.1)) &&
      blocksPairwiseOrthogonalNat rest

private lemma zipWith_sub20_sum :
    ∀ (as bs : List ℕ), as.length = bs.length →
      (List.zipWith (· * ·) (as.map fun a => Int.ofNat a - 20) (bs.map fun b => Int.ofNat b - 20)).sum =
        Int.ofNat ((List.zipWith (· * ·) as bs).sum + 400 * as.length) -
          20 * Int.ofNat (as.sum + bs.sum)
  | [], [], _ => by simp
  | [], _ :: _, h => by cases h
  | _ :: _, [], h => by cases h
  | a :: as, b :: bs, h => by
      change (Int.ofNat a - 20) * (Int.ofNat b - 20) +
          (List.zipWith (· * ·) (as.map fun x => Int.ofNat x - 20) (bs.map fun y => Int.ofNat y - 20)).sum =
        Int.ofNat (a * b + (List.zipWith (· * ·) as bs).sum + 400 * (as.length + 1)) -
          20 * Int.ofNat (a + as.sum + (b + bs.sum))
      rw [zipWith_sub20_sum as bs (Nat.succ.inj h)]
      simp only [Int.ofNat_eq_coe]
      push_cast
      ring

private lemma zipWith_sub20_sub1000_sum :
    ∀ (as bs : List ℕ), as.length = bs.length →
      (List.zipWith (· * ·)
        (as.map fun a => Int.ofNat a - 20)
        (bs.map fun b : ℕ => (b : ℤ) - 1000)).sum =
        Int.ofNat ((List.zipWith (· * ·) as bs).sum + 20000 * as.length) -
          1000 * Int.ofNat as.sum - 20 * Int.ofNat bs.sum
  | [], [], _ => by simp
  | [], _ :: _, h => by cases h
  | _ :: _, [], h => by cases h
  | a :: as, b :: bs, h => by
      change (Int.ofNat a - 20) * ((b : ℤ) - 1000) +
          (List.zipWith (· * ·)
            (as.map fun x => Int.ofNat x - 20)
            (bs.map fun y : ℕ => (y : ℤ) - 1000)).sum =
        Int.ofNat (a * b + (List.zipWith (· * ·) as bs).sum + 20000 * (as.length + 1)) -
          1000 * Int.ofNat (a + as.sum) - 20 * Int.ofNat (b + bs.sum)
      rw [zipWith_sub20_sub1000_sum as bs (Nat.succ.inj h)]
      simp only [Int.ofNat_eq_coe]
      push_cast
      ring

private lemma all_map_iff {α β : Type*} (l : List α) (f : α → β) (p : β → Bool) :
    (l.map f).all p = l.all (fun x => p (f x)) := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp [List.map_cons, List.all_cons, ih]

private lemma blocksPairwiseOrthogonal_of_nat :
    ∀ (nBlocks : List (List (ℕ × List ℕ))),
      (∀ Bk ∈ nBlocks, ∀ p ∈ Bk, p.1 = p.2.sum ∧ p.2.length = 60) →
      blocksPairwiseOrthogonalNat nBlocks = true →
      blocksPairwiseOrthogonal (nBlocks.map fun Bk => Bk.map fun p => p.2.map fun n => Int.ofNat n - 20) = true
  | [], _, _ => rfl
  | Bk :: rest, hInv, hNat => by
      simp only [blocksPairwiseOrthogonalNat, Bool.and_eq_true] at hNat
      simp only [List.map_cons, blocksPairwiseOrthogonal, Bool.and_eq_true]
      refine ⟨?_, blocksPairwiseOrthogonal_of_nat rest (fun B hB => hInv B (List.mem_cons_of_mem _ hB)) hNat.2⟩
      rw [all_map_iff]
      rw [List.all_eq_true] at hNat ⊢
      intro Bj hBj
      have h1 := hNat.1 Bj hBj
      rw [all_map_iff]
      rw [List.all_eq_true] at h1 ⊢
      intro p1 hp1
      have h2 := h1 p1 hp1
      rw [all_map_iff]
      rw [List.all_eq_true] at h2 ⊢
      intro p2 hp2
      have h3 := h2 p2 hp2
      have ⟨hs1, hl1⟩ := hInv Bk List.mem_cons_self p1 hp1
      have ⟨hs2, hl2⟩ := hInv Bj (List.mem_cons_of_mem _ hBj) p2 hp2
      rw [beq_iff_eq] at h3 ⊢
      rw [zipWith_sub20_sum p1.2 p2.2 (hl1.trans hl2.symm), hl1, ← hs1, ← hs2]
      have hCast : Int.ofNat ((List.zipWith (· * ·) p1.2 p2.2).sum + 400 * 60) =
          Int.ofNat (20 * (p1.1 + p2.1)) := congrArg Int.ofNat h3
      simp only [Int.ofNat_eq_coe] at hCast ⊢
      push_cast at hCast ⊢
      linarith

/-- Zero-skipping linear combination `∑_{j : cRow[j] ≠ 0} cRow[j] · B[j]` of length-`n` rows. -/
def denseLinearComb (n : ℕ) : List ℤ → List (List ℤ) → List ℤ
  | [], _ => zeroRow n
  | _, [] => zeroRow n
  | c :: cs, b :: bs =>
      let rest := denseLinearComb n cs bs
      if c == 0 then rest else axpy c b rest

/-- Multiply `Ck` (`r × d`) by `Bk` (`d × 60`) via zero-skipping row combinations. -/
def mulDenseRows60 (Ck Bk : List (List ℤ)) : List (List ℤ) :=
  Ck.map fun cRow => denseLinearComb 60 cRow Bk

/-- Diagonal character trace `∑_r ⟨R(g_c) (B_k)_r, (W_k)_r⟩` (`W_k = inv_k · B_k`), computing
`tr((R(g_c) B_k) · B_kᵀ · inv_k) = scale_k · tr_{B_k}(R(g_c))` in `d_k` single-pass dot products. -/
def pairedEdgeTrace (spec : List (ℕ × ℤ)) (Bk Wk : List (List ℤ)) : ℤ :=
  (List.zipWith (fun bRow wRow =>
    (List.zipWith (fun (idx, sgn) w => sgn * bRow.getD idx 0 * w) spec wRow).sum) Bk Wk).sum

/-- **Full Rank `60`, Mutual Block Orthogonality, & `S₅`-Character Certification (`qou-02zy` `P2, P3, P4`):**
1. All `11` blocks of `typedBasisT` are pairwise orthogonal (`blocksPairwiseOrthogonal`).
2. Every diagonal block `G_k = B_k · B_kᵀ` equals `blockGramsLit[k]` and satisfies
   `G_k · inv_k = scale_k · I` with symmetric `inv_k` and `scale_k > 0`, certifying full rank `60`
   (`1+4+8+4+5+5+5+5+5+6+12 = 60`), with dual block basis `W_k = inv_k · B_k`.
3. Every block `B_k` is closed under the `S₅` generators `(0 1)` (`24`) and `(0 1 2 3 4)` (`33`) via
   the explicit integer representation tables `s5GenMats24[k]` and `s5GenMats33[k]`
   (`C_k(g) · B_k = scale_k · (R(g) B_k)`), and carries the exact `S₅` character `m_k · χ_{ρ_k}`
   across all `7` conjugacy classes (`C¹ = sgn ⊕ 4 ⊕ 3·4' ⊕ 2·5 ⊕ 3·5' ⊕ 3·6`, `H¹ = 4' ⊕ 4'`). -/
def typedBlocks : List (List (List ℤ)) :=
  blockSlices.map fun sl => sliceRows typedBasisT sl.1 sl.2

private def pairedBasisN : List (ℕ × List ℕ) :=
  List.zip typedBasisSumsN typedBasisN

private def pairedBlocksN : List (List (ℕ × List ℕ)) :=
  blockSlices.map fun sl => sliceRows pairedBasisN sl.1 sl.2

private lemma pHarmT_row_fn_eq :
    ∀ (r : List ℕ),
      (List.map (fun n : ℤ => n - 1000) (do let a ← r; pure (a : ℤ))) =
        r.map (fun n : ℕ => (n : ℤ) - 1000)
  | [] => rfl
  | x :: xs => congrArg (((x : ℤ) - 1000) :: ·) (pHarmT_row_fn_eq xs)

private lemma pHarmT_eq_map_sub1000 :
    pHarmT = pHarmN.map (fun r => r.map (fun n : ℕ => (n : ℤ) - 1000)) := by
  unfold pHarmT
  exact List.map_congr_left fun r _ => pHarmT_row_fn_eq r

private theorem c1_pairedBlocksN_inv :
    ∀ Bk ∈ pairedBlocksN, ∀ p ∈ Bk, p.1 = p.2.sum ∧ p.2.length = 60 := by
  decide +kernel

private theorem c1_blocksPairwiseOrthogonalNat :
    blocksPairwiseOrthogonalNat pairedBlocksN = true := by
  decide +kernel

private theorem c1_pairedBlocksN_map :
    (pairedBlocksN.map fun Bk => Bk.map fun p => p.2.map fun n => Int.ofNat n - 20) =
      typedBlocks := by
  decide +kernel

private theorem c1_ortho_aux : blocksPairwiseOrthogonal typedBlocks = true := by
  rw [← c1_pairedBlocksN_map]
  exact blocksPairwiseOrthogonal_of_nat pairedBlocksN
    c1_pairedBlocksN_inv c1_blocksPairwiseOrthogonalNat

private theorem c1_gram_inv_nat :
    ((List.range 11).all fun k =>
      let sl := blockSlices.getD k (0, 0)
      let BkP := sliceRows pairedBasisN sl.1 sl.2
      let Gk := blockGramsLit.getD k []
      let invk := blockGramInvs.getD k []
      let sc := blockGramScales.getD k 0
      decide (0 < sc ∧ Gk = (BkP.map fun p1 => BkP.map fun p2 => natDot20 p1 p2) ∧
        fastTranspose sl.2 invk = invk ∧
        fastMulMat sl.2 Gk invk = eyeN sl.2 sc)) = true := by
  decide +kernel

private theorem c1_dual_wk_nat :
    ((List.range 11).all fun k =>
      let sl := blockSlices.getD k (0, 0)
      let Bk := sliceRows typedBasisT sl.1 sl.2
      let Wk := sliceRows dualTypedBasisLit sl.1 sl.2
      let invk := blockGramInvs.getD k []
      decide (Wk = mulDenseRows60 invk Bk)) = true := by
  decide +kernel

private theorem c1_pairedBasis_slices :
    ∀ k ∈ List.range 11,
      let sl := blockSlices.getD k (0, 0)
      let BkP := sliceRows pairedBasisN sl.1 sl.2
      (BkP.map Prod.snd).map (·.map fun n => Int.ofNat n - 20) =
        sliceRows typedBasisT sl.1 sl.2 ∧
      ∀ p ∈ BkP, p.1 = p.2.sum ∧ p.2.length = 60 := by
  decide +kernel

private theorem c1_part2_aux :
    ((List.range 11).all fun k =>
      let sl := blockSlices.getD k (0, 0)
      let Bk := sliceRows typedBasisT sl.1 sl.2
      let Wk := sliceRows dualTypedBasisLit sl.1 sl.2
      let Gk := blockGramsLit.getD k []
      let invk := blockGramInvs.getD k []
      let sc := blockGramScales.getD k 0
      decide (0 < sc ∧ Gk = mulGram Bk Bk ∧ fastTranspose sl.2 invk = invk ∧
        fastMulMat sl.2 Gk invk = eyeN sl.2 sc ∧ Wk = mulDenseRows60 invk Bk)) = true := by
  have hNatGramEq : ∀ k ∈ List.range 11,
      let sl := blockSlices.getD k (0, 0)
      let BkP := sliceRows pairedBasisN sl.1 sl.2
      let Bk := sliceRows typedBasisT sl.1 sl.2
      (BkP.map fun p1 => BkP.map fun p2 => natDot20 p1 p2) = mulGram Bk Bk := by
    intro k hk
    obtain ⟨hMapB, hP⟩ := c1_pairedBasis_slices k hk
    dsimp only
    rw [← hMapB]
    unfold mulGram
    simp only [List.map_map]
    refine List.map_congr_left fun p1 hp1 => ?_
    refine List.map_congr_left fun p2 hp2 => ?_
    dsimp only [Function.comp_apply, natDot20]
    obtain ⟨hs1, hl1⟩ := hP p1 hp1
    obtain ⟨hs2, hl2⟩ := hP p2 hp2
    rw [zipWith_sub20_sum p1.2 p2.2 (hl1.trans hl2.symm), hl1, ← hs1, ← hs2]
  have hG := c1_gram_inv_nat
  have hW := c1_dual_wk_nat
  rw [List.all_eq_true] at hG hW ⊢
  intro k hk
  have hkG := hG k hk
  have hkW := hW k hk
  rw [decide_eq_true_eq] at hkG hkW ⊢
  rw [← hNatGramEq k hk]
  exact ⟨hkG.1, hkG.2.1, hkG.2.2.1, hkG.2.2.2, hkW⟩

private lemma sliceRows_unpackMatOffset (off : ℤ) (M : List (List ℕ)) (st len : ℕ) :
    sliceRows (unpackMatOffset off M) st len = unpackMatOffset off (sliceRows M st len) := by
  simp [sliceRows, unpackMatOffset]

private def applyEdgeSpecN20 (spec : List (ℕ × ℤ)) (vN : List ℕ) : List ℤ :=
  withRow64 (fun get => spec.map fun (idx, sgn) => sgn * (Int.ofNat (get idx) - 20)) vN

private lemma applyEdgeSpec_unpack20 (spec : List (ℕ × ℤ)) (BkN : List (List ℕ))
    (hSpec : ∀ p ∈ spec, p.1 < 60) (hRows : ∀ r ∈ BkN, r.length = 60) :
    (unpackMatOffset 20 BkN).map (applyEdgeSpec spec) = BkN.map (applyEdgeSpecN20 spec) := by
  unfold unpackMatOffset
  rw [List.map_map]
  refine List.map_congr_left fun rN hrN => ?_
  dsimp only [Function.comp_apply, applyEdgeSpec, applyEdgeSpecN20]
  rw [withRow64_eq]
  refine List.map_congr_left fun p hp => ?_
  rcases p with ⟨idx, sgn⟩
  dsimp only
  have hLt : idx < rN.length := (hRows rN hrN).symm ▸ hSpec (idx, sgn) hp
  rw [getD_map_of_lt_aux (fun n => Int.ofNat n - 20) 0 0 rN idx hLt]

private def pairedEdgeTraceN20_300 (spec : List (ℕ × ℤ)) (BkN WkN : List (List ℕ)) : ℤ :=
  (List.zipWith (fun bRowN wRowN =>
    withRow64 (fun get =>
      (List.zipWith (fun p wN =>
        p.2 * (Int.ofNat (get p.1) - 20) * (Int.ofNat wN - 300)) spec wRowN).sum) bRowN) BkN WkN).sum

private lemma zipWith_spec_unpack300 (bRowN : List ℕ) (hbLen : bRowN.length = 60) :
    ∀ (spec : List (ℕ × ℤ)) (wRowN : List ℕ),
      (∀ p ∈ spec, p.1 < 60) →
      List.zipWith (fun (idx, sgn) w =>
          sgn * (bRowN.map fun n => Int.ofNat n - 20).getD idx 0 * w)
        spec (wRowN.map fun n => Int.ofNat n - 300) =
      List.zipWith (fun p wN =>
          p.2 * (Int.ofNat (bRowN.getD p.1 0) - 20) * (Int.ofNat wN - 300))
        spec wRowN
  | [], _, _ => rfl
  | _ :: _, [], _ => by simp
  | (idx, sgn) :: ps, wN :: ws, hSp => by
      simp only [List.map_cons, List.zipWith_cons_cons]
      have hIdx : idx < bRowN.length := hbLen.symm ▸ hSp (idx, sgn) List.mem_cons_self
      rw [getD_map_of_lt_aux (fun n => Int.ofNat n - 20) 0 0 bRowN idx hIdx,
        zipWith_spec_unpack300 bRowN hbLen ps ws (fun p hp => hSp p (List.mem_cons_of_mem _ hp))]

private lemma zipWith_rows_unpack20_300 (spec : List (ℕ × ℤ)) (hSp : ∀ p ∈ spec, p.1 < 60) :
    ∀ (bs ws : List (List ℕ)), (∀ r ∈ bs, r.length = 60) →
      List.zipWith (fun bRow wRow =>
          (List.zipWith (fun (idx, sgn) w => sgn * bRow.getD idx 0 * w) spec wRow).sum)
        (bs.map (·.map fun n => Int.ofNat n - 20))
        (ws.map (·.map fun n => Int.ofNat n - 300)) =
      List.zipWith (fun bRowN wRowN =>
          withRow64 (fun get =>
            (List.zipWith (fun p wN =>
              p.2 * (Int.ofNat (get p.1) - 20) * (Int.ofNat wN - 300)) spec wRowN).sum) bRowN)
        bs ws
  | [], _, _ => rfl
  | _ :: _, [], _ => by simp
  | bN :: bs, wN :: ws, hR => by
      simp only [List.map_cons, List.zipWith_cons_cons]
      rw [withRow64_eq, zipWith_spec_unpack300 bN (hR bN List.mem_cons_self) spec wN hSp,
        zipWith_rows_unpack20_300 spec hSp bs ws (fun r hr => hR r (List.mem_cons_of_mem _ hr))]

private lemma pairedEdgeTrace_unpack (spec : List (ℕ × ℤ)) (hSp : ∀ p ∈ spec, p.1 < 60)
    (BkN WkN : List (List ℕ)) (hRows : ∀ r ∈ BkN, r.length = 60) :
    pairedEdgeTrace spec (unpackMatOffset 20 BkN) (unpackMatOffset 300 WkN) =
      pairedEdgeTraceN20_300 spec BkN WkN := by
  unfold pairedEdgeTrace pairedEdgeTraceN20_300 unpackMatOffset
  rw [zipWith_rows_unpack20_300 spec hSp BkN WkN hRows]

private theorem c1_specs_lt60 :
    ∀ k ∈ List.range 8, ∀ p ∈ s5RepEdgeSpecs.getD k [], p.1 < 60 := by
  decide +kernel

private theorem c1_basisSlices_len60 :
    ∀ k ∈ List.range 11,
      ∀ r ∈ sliceRows typedBasisN (blockSlices.getD k (0, 0)).1 (blockSlices.getD k (0, 0)).2,
        r.length = 60 := by
  decide +kernel

private theorem c1_gen24_fast :
    ((List.range 11).all fun k =>
      let sl := blockSlices.getD k (0, 0)
      let Bk := sliceRows typedBasisT sl.1 sl.2
      let BkN := sliceRows typedBasisN sl.1 sl.2
      let sc := blockGramScales.getD k 0
      let C24 := s5GenMats24.getD k []
      decide (mulDenseRows60 C24 Bk =
        (BkN.map (applyEdgeSpecN20 (s5RepEdgeSpecs.getD 7 []))).map (·.map (sc * ·)))) =
      true := by
  decide +kernel

private theorem c1_gen33_fast :
    ((List.range 11).all fun k =>
      let sl := blockSlices.getD k (0, 0)
      let Bk := sliceRows typedBasisT sl.1 sl.2
      let BkN := sliceRows typedBasisN sl.1 sl.2
      let sc := blockGramScales.getD k 0
      let C33 := s5GenMats33.getD k []
      decide (mulDenseRows60 C33 Bk =
        (BkN.map (applyEdgeSpecN20 (s5RepEdgeSpecs.getD 6 []))).map (·.map (sc * ·)))) =
      true := by
  decide +kernel

private theorem c1_part3_aux :
    ((List.range 11).all fun k =>
      let sl := blockSlices.getD k (0, 0)
      let Bk := sliceRows typedBasisT sl.1 sl.2
      let sc := blockGramScales.getD k 0
      let C24 := s5GenMats24.getD k []
      let C33 := s5GenMats33.getD k []
      decide (
        mulDenseRows60 C24 Bk = (Bk.map (actEdgeRow 24)).map (·.map (sc * ·)) ∧
        mulDenseRows60 C33 Bk = (Bk.map (actEdgeRow 33)).map (·.map (sc * ·)))) = true := by
  have h24 := c1_gen24_fast
  have h33 := c1_gen33_fast
  rw [List.all_eq_true] at h24 h33 ⊢
  intro k hk
  have hk24 := h24 k hk
  have hk33 := h33 k hk
  rw [decide_eq_true_eq] at hk24 hk33 ⊢
  have hSl : sliceRows typedBasisT (blockSlices.getD k (0, 0)).1 (blockSlices.getD k (0, 0)).2 =
      unpackMatOffset 20
        (sliceRows typedBasisN (blockSlices.getD k (0, 0)).1 (blockSlices.getD k (0, 0)).2) :=
    sliceRows_unpackMatOffset 20 typedBasisN _ _
  have hEq24 :
      (sliceRows typedBasisT (blockSlices.getD k (0, 0)).1 (blockSlices.getD k (0, 0)).2).map
        (actEdgeRow 24) =
      (sliceRows typedBasisN (blockSlices.getD k (0, 0)).1 (blockSlices.getD k (0, 0)).2).map
        (applyEdgeSpecN20 (s5RepEdgeSpecs.getD 7 [])) := by
    unfold actEdgeRow
    rw [← s5RepEdgeSpecs_24, hSl]
    exact applyEdgeSpec_unpack20 _ _ (c1_specs_lt60 7 (by decide)) (c1_basisSlices_len60 k hk)
  have hEq33 :
      (sliceRows typedBasisT (blockSlices.getD k (0, 0)).1 (blockSlices.getD k (0, 0)).2).map
        (actEdgeRow 33) =
      (sliceRows typedBasisN (blockSlices.getD k (0, 0)).1 (blockSlices.getD k (0, 0)).2).map
        (applyEdgeSpecN20 (s5RepEdgeSpecs.getD 6 [])) := by
    unfold actEdgeRow
    rw [← s5RepEdgeSpecs_33, hSl]
    exact applyEdgeSpec_unpack20 _ _ (c1_specs_lt60 6 (by decide)) (c1_basisSlices_len60 k hk)
  rw [hEq24, hEq33]
  exact ⟨hk24, hk33⟩

private def c1CharCheckFast (k : ℕ) : Bool :=
  let sl := blockSlices.getD k (0, 0)
  let BkN := sliceRows typedBasisN sl.1 sl.2
  let WkN := sliceRows dualTypedBasisN sl.1 sl.2
  let spec := blockCharSpec.getD k (0, 0)
  let sc := blockGramScales.getD k 0
  (List.finRange 7).all fun c =>
    decide (pairedEdgeTraceN20_300 (s5RepEdgeSpecs.getD (c : ℕ) []) BkN WkN =
      sc * spec.2 * (s5CharOf spec.1) c)

private theorem c1_char_fast_lo : (List.range 10).all c1CharCheckFast = true := by
  decide +kernel

private theorem c1_char_fast_10 : ([10] : List ℕ).all c1CharCheckFast = true := by
  decide +kernel

private theorem c1_part4_aux :
    ((List.range 11).all fun k =>
      let sl := blockSlices.getD k (0, 0)
      let Bk := sliceRows typedBasisT sl.1 sl.2
      let Wk := sliceRows dualTypedBasisLit sl.1 sl.2
      let spec := blockCharSpec.getD k (0, 0)
      let sc := blockGramScales.getD k 0
      (List.finRange 7).all fun c =>
        let gRep := s5ClassReps.getD c 0
        decide (pairedEdgeTrace (edgeActSpec gRep) Bk Wk =
          sc * spec.2 * (s5CharOf spec.1) c)) = true := by
  have hRange : List.range 11 = List.range 10 ++ [10] := rfl
  have hAll : (List.range 11).all c1CharCheckFast = true := by
    rw [hRange, List.all_append, c1_char_fast_lo, c1_char_fast_10]
    rfl
  rw [List.all_eq_true] at hAll ⊢
  intro k hk
  have hkC := hAll k hk
  unfold c1CharCheckFast at hkC
  rw [List.all_eq_true] at hkC ⊢
  intro c hc
  have hkc := hkC c hc
  rw [decide_eq_true_eq] at hkc ⊢
  rw [← s5RepEdgeSpecs_class c]
  have hcMem : (c : ℕ) ∈ List.range 8 := List.mem_range.mpr (Nat.lt_trans c.isLt (by decide))
  unfold typedBasisT dualTypedBasisLit
  rw [sliceRows_unpackMatOffset 20 typedBasisN, sliceRows_unpackMatOffset 300 dualTypedBasisN,
    pairedEdgeTrace_unpack _ (c1_specs_lt60 (c : ℕ) hcMem) _ _ (c1_basisSlices_len60 k hk)]
  exact hkc

theorem c1_s5_typed_basis_orthogonality_and_characters :
    -- 1. Strict pairwise block orthogonality across all 11 subspaces (upper triangle, 1,607 pairs):
    blocksPairwiseOrthogonal typedBlocks = true ∧
    -- 2. Symmetric positive reduced Gram inverse & dual block basis W_k = inv_k · B_k on all 11 blocks:
    ((List.range 11).all fun k =>
      let sl := blockSlices.getD k (0, 0)
      let Bk := sliceRows typedBasisT sl.1 sl.2
      let Wk := sliceRows dualTypedBasisLit sl.1 sl.2
      let Gk := blockGramsLit.getD k []
      let invk := blockGramInvs.getD k []
      let sc := blockGramScales.getD k 0
      decide (0 < sc ∧ Gk = mulGram Bk Bk ∧ fastTranspose sl.2 invk = invk ∧
        fastMulMat sl.2 Gk invk = eyeN sl.2 sc ∧ Wk = mulDenseRows60 invk Bk)) = true ∧
    -- 3. Explicit S₅-generator subrepresentation closure under (0 1) (24) and (0 1 2 3 4) (33):
    ((List.range 11).all fun k =>
      let sl := blockSlices.getD k (0, 0)
      let Bk := sliceRows typedBasisT sl.1 sl.2
      let sc := blockGramScales.getD k 0
      let C24 := s5GenMats24.getD k []
      let C33 := s5GenMats33.getD k []
      decide (
        mulDenseRows60 C24 Bk = (Bk.map (actEdgeRow 24)).map (·.map (sc * ·)) ∧
        mulDenseRows60 C33 Bk = (Bk.map (actEdgeRow 33)).map (·.map (sc * ·)))) = true ∧
    -- 4. Exact S₅ character traces across all 7 conjugacy classes on all 11 blocks:
    ((List.range 11).all fun k =>
      let sl := blockSlices.getD k (0, 0)
      let Bk := sliceRows typedBasisT sl.1 sl.2
      let Wk := sliceRows dualTypedBasisLit sl.1 sl.2
      let spec := blockCharSpec.getD k (0, 0)
      let sc := blockGramScales.getD k 0
      (List.finRange 7).all fun c =>
        let gRep := s5ClassReps.getD c 0
        decide (pairedEdgeTrace (edgeActSpec gRep) Bk Wk =
          sc * spec.2 * (s5CharOf spec.1) c)) = true :=
  ⟨c1_ortho_aux, c1_part2_aux, c1_part3_aux, c1_part4_aux⟩

/-- Target `Δ₁`-image of each row `r < 60` of `typedBasisT`:
- rational eigenspaces (`r < 48`): `λ_r · b_r` (`λ ∈ {10, 5, 0, 7, 2, 4, 4, 6, 6, 2}`)
- golden type-`6` block (`48 ≤ r < 54`, `u_j`): `5 u_j + v_j` (`(Δ₁ - 5) u_j = v_j`)
- golden type-`6` block (`54 ≤ r < 60`, `v_j`): `5 u_j + 5 v_j` (`(Δ₁ - 5) v_j = 5 u_j`). -/
def expectedLap1OnBasis : List (List ℤ) :=
  (sliceRows typedBasisT 0 1).map (·.map (10 * ·)) ++
  (sliceRows typedBasisT 1 4).map (·.map (5 * ·)) ++
  (sliceRows typedBasisT 5 8).map (·.map (fun _ => 0)) ++
  (sliceRows typedBasisT 13 4).map (·.map (7 * ·)) ++
  (sliceRows typedBasisT 17 5).map (·.map (2 * ·)) ++
  (sliceRows typedBasisT 22 10).map (·.map (4 * ·)) ++
  (sliceRows typedBasisT 32 10).map (·.map (6 * ·)) ++
  (sliceRows typedBasisT 42 6).map (·.map (2 * ·)) ++
  List.zipWith (List.zipWith (fun u v => 5 * u + v))
    (sliceRows typedBasisT 48 6) (sliceRows typedBasisT 54 6) ++
  List.zipWith (List.zipWith (fun u v => 5 * u + 5 * v))
    (sliceRows typedBasisT 48 6) (sliceRows typedBasisT 54 6)

/-- **Complete `Δ₁` Eigenvalue & Hodge `60 = 29 + 23 + 8` Provenance Theorem (`qou-02zy`):**
1. Sparse `Δ₁` action (`lap1CondN`) on all `60` basis cochains equals `expectedLap1OnBasis`
   (`0⁸ 2¹¹ 4¹⁰ 5⁴ 6¹⁰ 7⁴ 10¹ (5±√5)⁶`).
2. The `29` exact cochains (`4_5 [4]`, `4'_7 [4]`, `5_2 [5]`, `5'_4 [5]`, `5'_6_ex [5]`, `6_2 [6]`)
   and `8` harmonic cochains (`4'_0 [8]`) have zero face circulation (`d₁ b_r = 0`).
3. The `23` co-exact cochains (`sgn_10 [1]`, `5_4 [5]`, `5'_6_co [5]`, `6_gold [12]`) and `8`
   harmonic cochains (`4'_0 [8]`) satisfy Gauss's law (`d₀ᵀ b_r = 0`).
4. `105 · P_harm` acts as `105 · id` on the `8`-vector `4'_0` basis (`H¹ = 4' ⊕ 4'`). -/
def exactHarmRows : List (List ℤ) :=
  sliceRows typedBasisT 1 21 ++ sliceRows typedBasisT 27 10 ++ sliceRows typedBasisT 42 6

def coexactHarmRows : List (List ℤ) :=
  sliceRows typedBasisT 0 1 ++ sliceRows typedBasisT 5 8 ++ sliceRows typedBasisT 22 5 ++
  sliceRows typedBasisT 37 5 ++ sliceRows typedBasisT 48 12

def harm4p0Rows : List (List ℤ) := sliceRows typedBasisT 5 8

private def pairedHarm4p0N : List (ℕ × List ℕ) := sliceRows pairedBasisN 5 8
private def pairedPHarmN : List (ℕ × List ℕ) := List.zip pHarmSumsN pHarmN

private def exactHarmRowsN : List (List ℕ) :=
  sliceRows typedBasisN 1 21 ++ sliceRows typedBasisN 27 10 ++ sliceRows typedBasisN 42 6

private def coexactHarmRowsN : List (List ℕ) :=
  sliceRows typedBasisN 0 1 ++ sliceRows typedBasisN 5 8 ++ sliceRows typedBasisN 22 5 ++
  sliceRows typedBasisN 37 5 ++ sliceRows typedBasisN 48 12

private lemma evalPacked10Mat_unpackMatOffset (off : ℤ) (rowsN spRowsN : List (List ℕ))
    (hRows : ∀ r ∈ rowsN, r.length = 60)
    (hSp : ∀ sp ∈ spRowsN, ∀ code ∈ sp, div100Fast code < 60) :
    evalPacked10Mat (unpackMatOffset off rowsN) spRowsN =
      evalPacked10NatOffsetMat off rowsN spRowsN := by
  unfold evalPacked10Mat unpackMatOffset evalPacked10NatOffsetMat evalPacked10Vec
  rw [List.map_map]
  refine List.map_congr_left fun rN hrN => ?_
  dsimp only [Function.comp_apply]
  rw [withRow64_eq]
  refine List.map_congr_left fun spN hspN => ?_
  refine congrArg List.sum (List.map_congr_left fun code hcode => ?_)
  have hcLt : div100Fast code < rN.length := (hRows rN hrN).symm ▸ hSp spN hspN code hcode
  rw [getD_map_of_lt_aux (fun n => Int.ofNat n - off) 0 0 rN (div100Fast code) hcLt]

private theorem delta1_nat_bounds :
    (∀ r ∈ typedBasisN, r.length = 60) ∧
    (∀ r ∈ exactHarmRowsN, r.length = 60) ∧
    (∀ r ∈ coexactHarmRowsN, r.length = 60) ∧
    (∀ sp ∈ lap1CondN, ∀ code ∈ sp, div100Fast code < 60) ∧
    (∀ sp ∈ d1RowsN, ∀ code ∈ sp, div100Fast code < 60) ∧
    (∀ sp ∈ d0tRowsN, ∀ code ∈ sp, div100Fast code < 60) := by
  decide +kernel

private theorem delta1_action_nat :
    evalPacked10NatOffsetMat 20 typedBasisN lap1CondN = expectedLap1OnBasis := by
  decide +kernel

private theorem delta1_action_aux :
    evalPacked10Mat typedBasisT lap1CondN = expectedLap1OnBasis := by
  unfold typedBasisT
  rw [evalPacked10Mat_unpackMatOffset 20 typedBasisN lap1CondN
    delta1_nat_bounds.1 delta1_nat_bounds.2.2.2.1]
  exact delta1_action_nat

private theorem delta1_exact_len_aux : exactHarmRows.length = 29 + 8 := by
  decide +kernel

private theorem delta1_exact_ker_nat :
    evalPacked10NatOffsetMat 20 exactHarmRowsN d1RowsN = zeros 37 24 := by
  decide +kernel

private theorem delta1_exact_ker_aux :
    evalPacked10Mat exactHarmRows d1RowsN = zeros 37 24 := by
  have hUnp : exactHarmRows = unpackMatOffset 20 exactHarmRowsN := by
    simp [exactHarmRows, exactHarmRowsN, typedBasisT, sliceRows, unpackMatOffset]
  rw [hUnp, evalPacked10Mat_unpackMatOffset 20 exactHarmRowsN d1RowsN
    delta1_nat_bounds.2.1 delta1_nat_bounds.2.2.2.2.1]
  exact delta1_exact_ker_nat

private theorem delta1_coexact_len_aux : coexactHarmRows.length = 23 + 8 := by
  decide +kernel

private theorem delta1_coexact_ker_nat :
    evalPacked10NatOffsetMat 20 coexactHarmRowsN d0tRowsN = zeros 31 30 := by
  decide +kernel

private theorem delta1_coexact_ker_aux :
    evalPacked10Mat coexactHarmRows d0tRowsN = zeros 31 30 := by
  have hUnp : coexactHarmRows = unpackMatOffset 20 coexactHarmRowsN := by
    simp [coexactHarmRows, coexactHarmRowsN, typedBasisT, sliceRows, unpackMatOffset]
  rw [hUnp, evalPacked10Mat_unpackMatOffset 20 coexactHarmRowsN d0tRowsN
    delta1_nat_bounds.2.2.1 delta1_nat_bounds.2.2.2.2.2]
  exact delta1_coexact_ker_nat

private theorem delta1_pharm_nat_aux :
    (pairedHarm4p0N.map fun p1 => pairedPHarmN.map fun p2 => natDot20_1000 p1 p2) =
      harm4p0Rows.map (·.map (105 * ·)) := by
  decide +kernel

private theorem delta1_b4_meta_aux :
    (pairedHarm4p0N.map Prod.snd).map (·.map fun a => Int.ofNat a - 20) = harm4p0Rows ∧
    ∀ p ∈ pairedHarm4p0N, p.1 = p.2.sum ∧ p.2.length = 60 := by
  decide +kernel

private theorem delta1_ph_meta_aux :
    (pairedPHarmN.map Prod.snd) = pHarmN ∧
    ∀ p ∈ pairedPHarmN, p.1 = p.2.sum ∧ p.2.length = 60 := by
  decide +kernel

private theorem delta1_pharm_fix_aux :
    mulGram harm4p0Rows pHarmT = harm4p0Rows.map (·.map (105 * ·)) := by
  have hGramEq :
      mulGram harm4p0Rows pHarmT =
        (pairedHarm4p0N.map fun p1 => pairedPHarmN.map fun p2 => natDot20_1000 p1 p2) := by
    rw [pHarmT_eq_map_sub1000, ← delta1_b4_meta_aux.1, ← delta1_ph_meta_aux.1]
    unfold mulGram
    simp only [List.map_map]
    refine List.map_congr_left fun p1 hp1 => ?_
    refine List.map_congr_left fun p2 hp2 => ?_
    dsimp only [Function.comp_apply, natDot20_1000]
    obtain ⟨hs1, hl1⟩ := delta1_b4_meta_aux.2 p1 hp1
    obtain ⟨hs2, hl2⟩ := delta1_ph_meta_aux.2 p2 hp2
    rw [zipWith_sub20_sub1000_sum p1.2 p2.2 (hl1.trans hl2.symm), hl1, ← hs1, ← hs2]
  rw [hGramEq]
  exact delta1_pharm_nat_aux

theorem delta1_eigenvalues_and_hodge_provenance :
    -- 1. Exact Δ₁ action on all 60 basis vectors:
    evalPacked10Mat typedBasisT lap1CondN = expectedLap1OnBasis ∧
    -- 2. Exact + harmonic blocks (37 vectors) satisfy d₁ b_r = 0:
    (exactHarmRows.length = 29 + 8 ∧
     evalPacked10Mat exactHarmRows d1RowsN = zeros 37 24) ∧
    -- 3. Co-exact + harmonic blocks (31 vectors) satisfy d₀ᵀ b_r = 0:
    (coexactHarmRows.length = 23 + 8 ∧
     evalPacked10Mat coexactHarmRows d0tRowsN = zeros 31 30) ∧
    -- 4. 105 · P_harm fixes all 8 vectors of the 4'_0 harmonic block (multiplier 105):
    mulGram harm4p0Rows pHarmT = harm4p0Rows.map (·.map (105 * ·)) :=
  ⟨delta1_action_aux, ⟨delta1_exact_len_aux, delta1_exact_ker_aux⟩,
   ⟨delta1_coexact_len_aux, delta1_coexact_ker_aux⟩, delta1_pharm_fix_aux⟩

/-- **Ring-First Quadratic Ring `QuadSqrt5` (`a + b √5` over `[CommRing R]`):**
Splits the `12`-dimensional type-`6` golden block `[U₆; V₆]` into `6` exact `(5 + √5)`-eigencochains
`5 u_j + √5 v_j` and `6` exact `(5 - √5)`-eigencochains `5 u_j - √5 v_j` without analytic reals
or division rings. -/
@[ext]
structure QuadSqrt5 (R : Type*) where
  re : R
  im5 : R
  deriving DecidableEq, Repr

namespace QuadSqrt5

section RingOps
variable {R : Type*} [CommRing R]

def add (x y : QuadSqrt5 R) : QuadSqrt5 R := ⟨x.re + y.re, x.im5 + y.im5⟩
def sub (x y : QuadSqrt5 R) : QuadSqrt5 R := ⟨x.re - y.re, x.im5 - y.im5⟩
def mul (x y : QuadSqrt5 R) : QuadSqrt5 R :=
  ⟨x.re * y.re + 5 * x.im5 * y.im5, x.re * y.im5 + x.im5 * y.re⟩
def ofBase (a : R) : QuadSqrt5 R := ⟨a, 0⟩

def fivePlusSqrt5 : QuadSqrt5 R := ⟨5, 1⟩
def fiveMinusSqrt5 : QuadSqrt5 R := ⟨5, -1⟩

theorem golden_roots_identities :
    add (fivePlusSqrt5 (R := R)) fiveMinusSqrt5 = ofBase 10 ∧
    mul (fivePlusSqrt5 (R := R)) fiveMinusSqrt5 = ofBase 20 ∧
    add (sub (mul (fivePlusSqrt5 (R := R)) fivePlusSqrt5) (mul (ofBase 10) fivePlusSqrt5))
      (ofBase 20) = ofBase 0 ∧
    add (sub (mul (fiveMinusSqrt5 (R := R)) fiveMinusSqrt5) (mul (ofBase 10) fiveMinusSqrt5))
      (ofBase 20) = ofBase 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp [add, sub, mul, ofBase, fivePlusSqrt5, fiveMinusSqrt5] <;> ring

end RingOps
end QuadSqrt5

def u6GramInvN : List (List ℕ) := [
  [3530, 1527, 1220, 885, 471, 1573],
  [1527, 3510, 1525, 1477, 990, 1115],
  [1220, 1525, 3415, 990, 954, 1529],
  [885, 1477, 990, 3510, 1525, 473],
  [471, 990, 954, 1525, 3415, 780],
  [1573, 1115, 1529, 473, 780, 3530]]

def u6GramInv : List (List ℤ) := unpackMatOffset 1000 u6GramInvN

/-- **Exact `ℤ[√5]` Eigencochain Split of the Type-`6` Golden Block (`qou-02zy`):**
Let `U₆` (`rows 48..53`) and `V₆ = (Δ₁ - 5) U₆` (`rows 54..59`). Defining `W_+ = (5 U₆, V₆)`
(`5 U₆ + √5 V₆`) and `W_- = (5 U₆, -V₆)` (`5 U₆ - √5 V₆`) over `QuadSqrt5 ℤ`:
1. `Δ₁ W_+ = (5 + √5) W_+` and `Δ₁ W_- = (5 - √5) W_-` in `ℤ[√5]`;
2. `W_+` and `W_-` are mutually orthogonal in `ℤ[√5]` (`⟨5 u_i + √5 v_i, 5 u_j - √5 v_j⟩ = (0, 0)`);
3. Both `6`-cochain subspaces have full rank `6` (`(U₆ · U₆ᵀ) · u6GramInv = 22042 · I₆`). -/
def goldenU6 : List (List ℤ) := sliceRows typedBasisT 48 6
def goldenV6 : List (List ℤ) := sliceRows typedBasisT 54 6
def goldenWPlusRe : List (List ℤ) := goldenU6.map (·.map (5 * ·))
def goldenWMinusIm : List (List ℤ) := goldenV6.map (·.map (-1 * ·))

theorem type6_golden_zsqrt5_eigenspace_split :
    -- 1. Exact Δ₁ W_± = (5 ± √5) W_± in QuadSqrt5 ℤ:
    evalPacked10Mat goldenWPlusRe lap1CondN =
      List.zipWith (List.zipWith (fun a b => 5 * a + 5 * b)) goldenWPlusRe goldenV6 ∧
    evalPacked10Mat goldenV6 lap1CondN =
      List.zipWith (List.zipWith (fun a b => 5 * b + a)) goldenWPlusRe goldenV6 ∧
    evalPacked10Mat goldenWPlusRe lap1CondN =
      List.zipWith (List.zipWith (fun a b => 5 * a - 5 * b)) goldenWPlusRe goldenWMinusIm ∧
    evalPacked10Mat goldenWMinusIm lap1CondN =
      List.zipWith (List.zipWith (fun a b => 5 * b - a)) goldenWPlusRe goldenWMinusIm ∧
    -- 2. Mutual orthogonality <W_+, W_-> = 0 + 0 √5 in ℤ[√5]:
    List.zipWith (List.zipWith (fun a b => a + 5 * b))
      (mulGram goldenWPlusRe goldenWPlusRe) (mulGram goldenV6 goldenWMinusIm) = zeros 6 6 ∧
    List.zipWith (List.zipWith (· + ·))
      (mulGram goldenWPlusRe goldenWMinusIm) (mulGram goldenV6 goldenWPlusRe) = zeros 6 6 ∧
    -- 3. Full rank 6 (non-singular 6 × 6 Gram pairing on U₆):
    fastMulMat 6 (mulGram goldenU6 goldenU6) u6GramInv = eyeN 6 22042 := by
  have h1 : evalPacked10Mat goldenWPlusRe lap1CondN =
      List.zipWith (List.zipWith (fun a b => 5 * a + 5 * b)) goldenWPlusRe goldenV6 := by decide +kernel
  have h2 : evalPacked10Mat goldenV6 lap1CondN =
      List.zipWith (List.zipWith (fun a b => 5 * b + a)) goldenWPlusRe goldenV6 := by decide +kernel
  have h3 : evalPacked10Mat goldenWPlusRe lap1CondN =
      List.zipWith (List.zipWith (fun a b => 5 * a - 5 * b)) goldenWPlusRe goldenWMinusIm := by decide +kernel
  have h4 : evalPacked10Mat goldenWMinusIm lap1CondN =
      List.zipWith (List.zipWith (fun a b => 5 * b - a)) goldenWPlusRe goldenWMinusIm := by decide +kernel
  have h5 : List.zipWith (List.zipWith (fun a b => a + 5 * b))
      (mulGram goldenWPlusRe goldenWPlusRe) (mulGram goldenV6 goldenWMinusIm) = zeros 6 6 := by decide +kernel
  have h6 : List.zipWith (List.zipWith (· + ·))
      (mulGram goldenWPlusRe goldenWMinusIm) (mulGram goldenV6 goldenWPlusRe) = zeros 6 6 := by decide +kernel
  have h7 : fastMulMat 6 (mulGram goldenU6 goldenU6) u6GramInv = eyeN 6 22042 := by decide +kernel
  exact ⟨h1, h2, h3, h4, h5, h6, h7⟩

end S5TypedOneFormHodgeSpectrum

/-! ## Section 3 — `qou-1881`: `8`-Handle Homology Cycles, Harmonic Period Pairing, and Ampère Dual-Distance Balls -/

section HarmonicHandleFluxesAndPeriods

/-- Packed `ℕ` sparse encoding of `8` explicit hexagonal `{-1, 0, +1}` fundamental `1`-cycles
`C₀, …, C₇ ∈ (Fin 60 → ℤ)` on Bring's graph (co-tree edges `[3, 7, 8, 12, 14, 15, 22, 23]`). -/
def handleCyclesPackedN : List (List ℕ) :=
  [[311, 2009, 2811, 3209, 5211, 5411],
   [11, 509, 711, 909, 3809, 5009],
   [11, 811, 909, 2109, 2409, 3209],
   [11, 109, 1211, 1809, 5409, 5709],
   [11, 509, 1411, 1609, 4609, 5009],
   [1511, 1909, 3209, 3311, 3511, 5411],
   [109, 2211, 2809, 3211, 4711, 5409],
   [11, 509, 1809, 2311, 3111, 5009]]

def handleCycleSparse (a : Fin 8) : List (ℕ × ℤ) :=
  (unpackSparse10 handleCyclesPackedN).getD (a : ℕ) []

/-- Dense `60`-edge integer `1`-chain `C_a` for handle `a : Fin 8`. -/
def handleCycleVec (a : Fin 8) : List ℤ := dense 60 (handleCycleSparse a)

/-- The `8 × 60` table of the `8` hexagonal `1`-cycles `C₀, …, C₇`. -/
def handleCyclesM : List (List ℤ) := (List.finRange 8).map handleCycleVec

/-- The `8` integer-cleared harmonic `1`-cochains `h₀, …, h₇` (`105 · P_harm` restricted to
`HodgeOneForms.basisEdges = [0, 1, 2, 3, 4, 6, 8, 24]`). -/
def harmBasisN : List (List ℕ) := basisEdges.map fun e => pHarmN.getD e []

def harmBasisM : List (List ℤ) := basisEdges.map fun e => pHarmT.getD e []

/-- The `8 × 8` integer period pairing `Π_{a, b} = ⟨C_a, h_b⟩ = ∑_{e=0}^{59} C_a(e) h_b(e)`. -/
def periodPairing8 : List (List ℤ) := mulGram handleCyclesM harmBasisM

def periodPairing8N : List (List ℕ) := [
  [2014, 1993, 1979, 2042, 1986, 1986, 2021, 2007],
  [2035, 1965, 1986, 2035, 2014, 1965, 2014, 1993],
  [2035, 1993, 1986, 2007, 1979, 1972, 2035, 1965],
  [2035, 1965, 1972, 2000, 2028, 1986, 1986, 1993],
  [2042, 1979, 1979, 2021, 2021, 1979, 1979, 1979],
  [1986, 1993, 2014, 2007, 1986, 2021, 2007, 2007],
  [2007, 1965, 2000, 2000, 2035, 2014, 1958, 1993],
  [2035, 1986, 1965, 2014, 2035, 1986, 1993, 1993]]

def periodPairing8Lit : List (List ℤ) := unpackMatOffset 2000 periodPairing8N

private lemma harmBasisM_eq_harmBasisN :
    harmBasisM = harmBasisN.map (fun r => r.map (fun n : ℕ => (n : ℤ) - 1000)) := by
  have hpLen : pHarmN.length = 60 := by decide +kernel
  have hbBounds : ∀ e ∈ basisEdges, e < 60 := by decide +kernel
  unfold harmBasisM harmBasisN
  rw [pHarmT_eq_map_sub1000, List.map_map]
  refine List.map_congr_left fun e he => ?_
  exact getD_map_of_lt_aux (fun r : List ℕ => r.map (fun n : ℕ => (n : ℤ) - 1000)) [] []
    pHarmN e (hpLen.symm ▸ hbBounds e he)

theorem periodPairing8Lit_eq : periodPairing8Lit = periodPairing8 := by
  have hFast :
      periodPairing8Lit =
        mulGram handleCyclesM (harmBasisN.map (fun r => r.map (fun n : ℕ => (n : ℤ) - 1000))) := by
    decide +kernel
  unfold periodPairing8
  rw [harmBasisM_eq_harmBasisN]
  exact hFast

/-- Small-entry integer scaled inverse (`+ 100` `ℕ` offset) satisfying
`periodPairing8 · periodScaledInv8 = 210 · I₈ = periodScaledInv8 · periodPairing8`. -/
def periodScaledInv8N : List (List ℕ) := [
  [89, 101, 94, 106, 115, 118, 83, 102],
  [97, 99, 98, 96, 105, 102, 95, 104],
  [90, 106, 96, 98, 108, 110, 92, 100],
  [103, 101, 100, 94, 101, 100, 103, 102],
  [96, 104, 100, 94, 96, 100, 102, 108],
  [97, 97, 100, 100, 103, 112, 97, 106],
  [97, 103, 102, 98, 95, 104, 99, 106],
  [96, 102, 92, 108, 106, 108, 88, 98]]

def periodScaledInv8 : List (List ℤ) := unpackMatOffset 100 periodScaledInv8N

/-- Full integer adjugate `2779457625 · periodScaledInv8`, certifying
`det(periodPairing8) = 583686101250 ≠ 0`. -/
def periodAdjugate8 : List (List ℤ) :=
  periodScaledInv8.map (·.map (2779457625 * ·))

private lemma evalPacked10Vec_eq_evalSparseVec (v : List ℤ) (spN : List ℕ) :
    evalPacked10Vec v spN =
      evalSparseVec v (spN.map fun code => (div100Fast code, Int.ofNat (mod100Fast code) - 10)) := by
  unfold evalPacked10Vec evalSparseVec
  rw [List.map_map]
  rfl

/-- **Exact Cycle, Harmonic-Basis, & Non-Singular `8 × 8` Period Pairing Theorem (`qou-1881`):**
1. Every `C_a` (`a : Fin 8`) is a closed hexagonal integer `1`-cycle (`d₀ᵀ C_a = 0`, `∑ |C_a(e)| = 6`).
2. Every `h_b` (`b : Fin 8`) has **zero circulation around all `24` pentagonal faces** (`d₁ h_b = 0`),
   satisfies Gauss's law at all `30` vertices (`d₀ᵀ h_b = 0`), and is harmonic (`Δ₁ h_b = 0`).
3. `periodPairing8 · periodScaledInv8 = 210 · I₈ = periodScaledInv8 · periodPairing8` and
   `periodPairing8 · periodAdjugate8 = 583686101250 · I₈` (`583686101250 ≠ 0`), proving non-degeneracy
   of the `H₁(Σ₄) × H¹(Σ₄)` period pairing.
4. Every column/row of `105 · P_harm` (and hence every `h_b`) annihilates `im(d₁ᵀ)` (`d₁ (105 P_harm) = 0`),
   so every Biot–Savart wire field `B = d₁ᵀ G I` has **identically zero harmonic handle periods**. -/
theorem handle_cycles_harmonic_basis_and_period_pairing :
    -- 1. All 8 C_a are closed 1-cycles (d₀ᵀ C_a = 0) of length 6:
    evalPacked10Mat handleCyclesM d0tRowsN = zeros 8 30 ∧
    (∀ a : Fin 8, ((handleCycleVec a).map Int.natAbs).sum = 6) ∧
    -- 2. All 8 h_b have zero face circulation (d₁ h_b = 0), Gauss (d₀ᵀ h_b = 0), and Δ₁ h_b = 0:
    evalPacked10NatOffsetMat 1000 harmBasisN d1RowsN = zeros 8 24 ∧
    evalPacked10NatOffsetMat 1000 harmBasisN d0tRowsN = zeros 8 30 ∧
    evalPacked10NatOffsetMat 1000 harmBasisN lap1CondN = zeros 8 60 ∧
    -- 3. Non-singular 8 × 8 period pairing <C_a, h_b>:
    fastMulMat 8 periodPairing8 periodScaledInv8 = eyeN 8 210 ∧
    fastMulMat 8 periodScaledInv8 periodPairing8 = eyeN 8 210 ∧
    fastMulMat 8 periodPairing8 periodAdjugate8 = eyeN 8 583686101250 ∧
    (583686101250 : ℤ) ≠ 0 ∧
    -- 4. All 60 rows of 105 · P_harm have zero face circulation across all 24 pentagons:
    evalPacked10NatOffsetMat 1000 pHarmN d1RowsN = zeros 60 24 := by
  have h1 : evalPacked10Mat handleCyclesM d0tRowsN = zeros 8 30 := by decide +kernel
  have h2 : ∀ a : Fin 8, ((handleCycleVec a).map Int.natAbs).sum = 6 := by decide +kernel
  have h3 : evalPacked10NatOffsetMat 1000 harmBasisN d1RowsN = zeros 8 24 := by decide +kernel
  have h4 : evalPacked10NatOffsetMat 1000 harmBasisN d0tRowsN = zeros 8 30 := by decide +kernel
  have h5 : evalPacked10NatOffsetMat 1000 harmBasisN lap1CondN = zeros 8 60 := by decide +kernel
  have h6 : fastMulMat 8 periodPairing8Lit periodScaledInv8 = eyeN 8 210 := by decide +kernel
  have h7 : fastMulMat 8 periodScaledInv8 periodPairing8Lit = eyeN 8 210 := by decide +kernel
  have h8 : fastMulMat 8 periodPairing8Lit periodAdjugate8 = eyeN 8 583686101250 := by decide +kernel
  have h9 : (583686101250 : ℤ) ≠ 0 := by decide +kernel
  have h10 : evalPacked10NatOffsetMat 1000 pHarmN d1RowsN = zeros 60 24 := by decide +kernel
  rw [periodPairing8Lit_eq] at h6 h7 h8
  exact ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

/-! ### Ring-First `[CommRing R]` Cochain Pairing: Homology Invariance & Zero Biot–Savart Handle Fluxes -/

/-- Ring-valued `1`-chain/`1`-cochain pairing `⟨C, B⟩ = ∑_{e : Fin 60} C(e) · B(e)` over `[CommRing R]`. -/
def edgePairing {R : Type*} [CommRing R] (C B : Fin 60 → R) : R :=
  ∑ e : Fin 60, C e * B e

/-- Bring coboundary `d₁ : (Fin 60 → R) → (Fin 24 → R)` over `[CommRing R]`. -/
def d1Eval {R : Type*} [CommRing R] (B : Fin 60 → R) (f : Fin 24) : R :=
  ∑ e : Fin 60, (ent d1M f e : R) * B e

/-- Adjoint `d₁ᵀ : (Fin 24 → R) → (Fin 60 → R)` (co-exact wire/2-chain boundary operator) over `[CommRing R]`. -/
def d1TransEval {R : Type*} [CommRing R] (u : Fin 24 → R) (e : Fin 60) : R :=
  ∑ f : Fin 24, (ent d1M f e : R) * u f

/-- Face Green operator `1440 · G₂ : (Fin 24 → R) → (Fin 24 → R)` over `[CommRing R]`. -/
def gFaceEval1440 {R : Type*} [CommRing R] (I : Fin 24 → R) (f : Fin 24) : R :=
  ∑ f' : Fin 24, (ent gFaceT f f' : R) * I f'

/-- Cleared Biot–Savart wire `1`-cochain `1440 · B_BS(I) = d₁ᵀ (1440 G₂ I)` over `[CommRing R]`. -/
def biotSavartWire1440 {R : Type*} [CommRing R] (I : Fin 24 → R) : Fin 60 → R :=
  d1TransEval (gFaceEval1440 I)

/-- Harmonic `1`-cochain basis element `h_b : Fin 60 → R` (`b : Fin 8`) cast into `[CommRing R]`. -/
def harmBasisCochain {R : Type*} [CommRing R] (b : Fin 8) (e : Fin 60) : R :=
  ((harmBasisM.getD b []).getD e 0 : R)

/-- Polygonal `1`-cycle `C_a : Fin 60 → R` (`a : Fin 8`) cast into `[CommRing R]`. -/
def handleCycleChain {R : Type*} [CommRing R] (a : Fin 8) (e : Fin 60) : R :=
  ((handleCyclesM.getD a []).getD e 0 : R)

/-- Harmonic representative `(105 · P_harm C_a) : Fin 60 → R` of handle cycle `C_a` over `[CommRing R]`. -/
def harmCycleRep105 {R : Type*} [CommRing R] (a : Fin 8) (e : Fin 60) : R :=
  ∑ e' : Fin 60, (ent pHarmT e e' : R) * handleCycleChain a e'

/-- Adjoint identity `⟨d₁ᵀ w, B⟩ = ∑_{f : Fin 24} w(f) · (d₁ B)(f)` over *every* `[CommRing R]`. -/
theorem edgePairing_d1Trans_left {R : Type*} [CommRing R] (w : Fin 24 → R) (B : Fin 60 → R) :
    edgePairing (d1TransEval w) B = ∑ f : Fin 24, w f * d1Eval B f := by
  unfold edgePairing d1TransEval d1Eval
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun f _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun e _ => ?_
  ring

/-- **Homology Invariance of Harmonic Handle Periods (`qou-1881`, `[CommRing R]`):**
For any closed/harmonic `1`-cochain `h` (`d₁ h = 0`), shifting a `1`-cycle `C` across any `2`-chain
`w : Fin 24 → R` (`C ↦ C + d₁ᵀ w`) leaves the period `⟨C, h⟩` strictly invariant, whereas for a
general Ampère field `B` (`d₁ B = I`), shifting `C` across `w` jumps `⟨C, B⟩` by the enclosed
current `∑_f w(f) I(f)` (Aharonov–Bohm puncture jump). -/
theorem harmonic_period_homology_invariant_and_ampere_jump {R : Type*} [CommRing R]
    (C h B : Fin 60 → R) (w : Fin 24 → R) (hh : ∀ f : Fin 24, d1Eval h f = 0) :
    edgePairing (fun e => C e + d1TransEval w e) h = edgePairing C h ∧
    edgePairing (fun e => C e + d1TransEval w e) B =
      edgePairing C B + ∑ f : Fin 24, w f * d1Eval B f := by
  have hSplit : ∀ X : Fin 60 → R,
      edgePairing (fun e => C e + d1TransEval w e) X =
        edgePairing C X + edgePairing (d1TransEval w) X := by
    intro X
    unfold edgePairing
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun e _ => by ring
  refine ⟨?_, ?_⟩
  · rw [hSplit h, edgePairing_d1Trans_left, Finset.sum_eq_zero (fun f _ => by rw [hh f, mul_zero]),
      add_zero]
  · rw [hSplit B, edgePairing_d1Trans_left]

private lemma getD_map_of_lt {α β : Type*} (f : α → β) (d1 : α) (d2 : β) :
    ∀ (l : List α) (i : ℕ), i < l.length → (l.map f).getD i d2 = f (l.getD i d1)
  | [], _, hi => absurd hi (Nat.not_lt_zero _)
  | _ :: _, 0, _ => rfl
  | _ :: xs, i + 1, hi => getD_map_of_lt f d1 d2 xs i (Nat.lt_of_succ_lt_succ hi)

private lemma getD_range_map {α : Type*} (n : ℕ) (f : ℕ → α) (d : α) {i : ℕ} (hi : i < n) :
    ((List.range n).map f).getD i d = f i := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hi]
  rfl

private lemma ent_zeros (m n : ℕ) {i j : ℕ} (hi : i < m) (hj : j < n) :
    ent (zeros m n) i j = 0 := by
  unfold ent zeros zeroRow
  rw [getD_range_map m _ [] hi, getD_range_map n _ 0 hj]

private lemma ent_pHarmT_symm (e e' : Fin 60) (hpLen : pHarmT.length = 60) :
    ent pHarmT e e' = (pHarmT.getD e' []).getD e 0 := by
  have heLt : (e : ℕ) < pHarmT.length := by omega
  have h1 : ((transpose60 pHarmT).getD (e' : ℕ) []).getD (e : ℕ) 0 =
      (pHarmT.getD (e' : ℕ) []).getD (e : ℕ) 0 := by
    rw [HodgeOneForms.harm_symm]
  rw [← h1]
  unfold transpose60 transposeM ent
  rw [getD_range_map 60 _ [] e'.isLt, getD_map_of_lt _ [] 0 pHarmT (e : ℕ) heLt]

private lemma evalSparseVec_eq_fin_sum_dense (v : List ℤ) :
    ∀ (sp : List (ℕ × ℤ)), (sp.all fun p => decide (p.1 < 60)) = true →
      (∑ e : Fin 60, (dense 60 sp).getD (e : ℕ) 0 * v.getD (e : ℕ) 0) = evalSparseVec v sp
  | [], _ => by
      unfold evalSparseVec dense
      refine (Finset.sum_eq_zero fun e _ => ?_)
      rw [getD_range_map 60 _ 0 e.isLt]
      simp
  | (idx, c) :: rest, hAll => by
      simp only [List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at hAll
      obtain ⟨hIdx, hRest⟩ := hAll
      unfold evalSparseVec
      simp only [List.map_cons, List.sum_cons]
      have hStep : ∀ e : Fin 60,
          (dense 60 ((idx, c) :: rest)).getD (e : ℕ) 0 * v.getD (e : ℕ) 0 =
            (if e = ⟨idx, hIdx⟩ then c * v.getD idx 0 else 0) +
              (dense 60 rest).getD (e : ℕ) 0 * v.getD (e : ℕ) 0 := by
        intro e
        unfold dense
        rw [getD_range_map 60 _ 0 e.isLt, getD_range_map 60 _ 0 e.isLt, List.filter_cons]
        by_cases hFin : e = ⟨idx, hIdx⟩
        · have hEq : idx = (e : ℕ) := (congrArg Fin.val hFin).symm
          have hDec : decide (idx = (e : ℕ)) = true := decide_eq_true hEq
          rw [if_pos hDec, if_pos hFin]
          simp only [List.map_cons, List.sum_cons]
          rw [← hEq]
          ring
        · have hDec : ¬(decide (idx = (e : ℕ)) = true) := by
            rw [decide_eq_true_eq]
            exact fun h => hFin (Fin.ext h.symm)
          rw [if_neg hDec, if_neg hFin, zero_add]
      simp_rw [hStep]
      rw [Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ (⟨idx, hIdx⟩ : Fin 60)]
      simp only [Finset.mem_univ, ↓reduceIte]
      rw [evalSparseVec_eq_fin_sum_dense v rest hRest]
      rfl

private theorem d1_pHarmT_row_int_zero :
    ∀ (e' : Fin 60) (f : Fin 24),
      (∑ e : Fin 60, ent d1M f e * (pHarmT.getD e' []).getD e 0) = 0 := by
  have hMeta :
      pHarmN.length = 60 ∧
      (pHarmN.all fun r => decide (r.length = 60)) = true ∧
      d1RowsN.length = 24 ∧
      d1RowsLit.length = 24 ∧
      (d1RowsN.all fun sp => sp.all fun code => decide (div100Fast code < 60)) = true ∧
      (d1RowsLit.all fun sp => sp.all fun p => decide (p.1 < 60)) = true := by decide +kernel
  obtain ⟨hpNLen, hpNRowLen, hdNLen, hdLen, hdNBounds, hdBounds⟩ := hMeta
  have hZeroMat : evalPacked10NatOffsetMat 1000 pHarmN d1RowsN = zeros 60 24 :=
    handle_cycles_harmonic_basis_and_period_pairing.2.2.2.2.2.2.2.2.2
  intro e' f
  have hfLt : (f : ℕ) < d1RowsLit.length := by omega
  have hfNLt : (f : ℕ) < d1RowsN.length := by omega
  have he'NLt : (e' : ℕ) < pHarmN.length := by omega
  have hSpBounds : ((d1RowsLit.getD (f : ℕ) []).all fun p => decide (p.1 < 60)) = true := by
    rw [List.all_eq_true] at hdBounds
    have hMem : d1RowsLit.getD (f : ℕ) [] ∈ d1RowsLit := by
      rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hfLt]
      exact List.getElem_mem hfLt
    exact hdBounds _ hMem
  have hSpNBounds : ((d1RowsN.getD (f : ℕ) []).all fun code => decide (div100Fast code < 60)) = true := by
    rw [List.all_eq_true] at hdNBounds
    have hMem : d1RowsN.getD (f : ℕ) [] ∈ d1RowsN := by
      rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hfNLt]
      exact List.getElem_mem hfNLt
    exact hdNBounds _ hMem
  have hPRowLen : (pHarmN.getD (e' : ℕ) []).length = 60 := by
    rw [List.all_eq_true] at hpNRowLen
    have hMem : pHarmN.getD (e' : ℕ) [] ∈ pHarmN := by
      rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem he'NLt]
      exact List.getElem_mem he'NLt
    exact of_decide_eq_true (hpNRowLen _ hMem)
  have hRowEq : d1M.getD (f : ℕ) [] = dense 60 (d1RowsLit.getD (f : ℕ) []) := by
    rw [← d1DenseLit_eq_d1M, d1DenseLit_eq_sparse,
      getD_map_of_lt (dense 60) [] [] d1RowsLit (f : ℕ) hfLt]
  have hUnpackRow :
      d1RowsLit.getD (f : ℕ) [] =
        (d1RowsN.getD (f : ℕ) []).map (fun code => (div100Fast code, Int.ofNat (mod100Fast code) - 10)) := by
    unfold d1RowsLit unpackSparse10
    exact getD_map_of_lt _ [] [] d1RowsN (f : ℕ) hfNLt
  change (∑ e : Fin 60, (d1M.getD (f : ℕ) []).getD (e : ℕ) 0 *
    (pHarmT.getD (e' : ℕ) []).getD (e : ℕ) 0) = 0
  rw [hRowEq, evalSparseVec_eq_fin_sum_dense _ _ hSpBounds, hUnpackRow,
    ← evalPacked10Vec_eq_evalSparseVec]
  have hVecEq :
      evalPacked10Vec (pHarmT.getD (e' : ℕ) []) (d1RowsN.getD (f : ℕ) []) =
        ent (evalPacked10NatOffsetMat 1000 pHarmN d1RowsN) (e' : ℕ) (f : ℕ) := by
    unfold ent evalPacked10NatOffsetMat evalPacked10Vec
    rw [getD_map_of_lt _ [] [] pHarmN (e' : ℕ) he'NLt, withRow64_eq,
      getD_map_of_lt _ [] 0 d1RowsN (f : ℕ) hfNLt]
    have hPT : pHarmT.getD (e' : ℕ) [] =
        (pHarmN.getD (e' : ℕ) []).map (fun n : ℕ => (n : ℤ) - 1000) := by
      rw [pHarmT_eq_map_sub1000]
      exact getD_map_of_lt (fun r : List ℕ => r.map (fun n : ℕ => (n : ℤ) - 1000)) [] []
        pHarmN (e' : ℕ) he'NLt
    rw [hPT]
    refine congrArg List.sum (List.map_congr_left fun code hCode => ?_)
    rw [List.all_eq_true] at hSpNBounds
    have hcLt : div100Fast code < (pHarmN.getD (e' : ℕ) []).length :=
      hPRowLen.symm ▸ of_decide_eq_true (hSpNBounds code hCode)
    rw [getD_map_of_lt (fun n : ℕ => (n : ℤ) - 1000) 0 0 (pHarmN.getD (e' : ℕ) []) (div100Fast code) hcLt]
    rfl
  rw [hVecEq, hZeroMat, ent_zeros 60 24 e'.isLt f.isLt]

private theorem d1Eval_harmBasis_int_zero (b : Fin 8) (f : Fin 24) :
    (∑ e : Fin 60, ent d1M f e * (harmBasisM.getD b []).getD e 0) = 0 := by
  have hbEdge : ∃ e' : Fin 60, harmBasisM.getD (b : ℕ) [] = pHarmT.getD (e' : ℕ) [] := by
    fin_cases b
    · exact ⟨⟨0, by omega⟩, rfl⟩
    · exact ⟨⟨1, by omega⟩, rfl⟩
    · exact ⟨⟨2, by omega⟩, rfl⟩
    · exact ⟨⟨3, by omega⟩, rfl⟩
    · exact ⟨⟨4, by omega⟩, rfl⟩
    · exact ⟨⟨6, by omega⟩, rfl⟩
    · exact ⟨⟨8, by omega⟩, rfl⟩
    · exact ⟨⟨24, by omega⟩, rfl⟩
  obtain ⟨e', he'⟩ := hbEdge
  rw [he']
  exact d1_pHarmT_row_int_zero e' f

private theorem d1Eval_harmCycleRep_int_zero (a : Fin 8) (f : Fin 24) :
    (∑ e : Fin 60, ent d1M f e *
      (∑ e' : Fin 60, ent pHarmT e e' * (handleCyclesM.getD a []).getD e' 0)) = 0 := by
  have hpLen : pHarmT.length = 60 := by decide +kernel
  simp_rw [Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun e' _ => ?_
  rw [← Finset.sum_mul]
  have hRew : (∑ e : Fin 60, ent d1M f e * ent pHarmT e e') =
      (∑ e : Fin 60, ent d1M f e * (pHarmT.getD e' []).getD e 0) := by
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [ent_pHarmT_symm e e' hpLen]
  rw [hRew, d1_pHarmT_row_int_zero e' f, zero_mul]

/-- **Biot–Savart Wire Fields Have Zero Harmonic Handle Periods Over Every `[CommRing R]` (`qou-1881`):**
For *every* current `2`-cochain `I : Fin 24 → R`, the Biot–Savart wire field `biotSavartWire1440 I`
(`1440 · d₁ᵀ G₂ I`) has **identically zero periods** on all `8` harmonic handle forms `h₀, …, h₇`
and on all `8` harmonic cycle representatives `105 · P_harm C₀, …, 105 · P_harm C₇`. -/
theorem biotSavart_wire_zero_handle_periods {R : Type*} [CommRing R] (I : Fin 24 → R) :
    (∀ b : Fin 8, edgePairing (harmBasisCochain b) (biotSavartWire1440 I) = 0) ∧
    (∀ a : Fin 8, edgePairing (harmCycleRep105 a) (biotSavartWire1440 I) = 0) := by
  have hSymm : ∀ X Y : Fin 60 → R, edgePairing X Y = edgePairing Y X := by
    intro X Y; unfold edgePairing; refine Finset.sum_congr rfl fun e _ => mul_comm _ _
  refine ⟨fun b => ?_, fun a => ?_⟩
  · rw [hSymm, biotSavartWire1440, edgePairing_d1Trans_left]
    refine Finset.sum_eq_zero fun f _ => ?_
    have hZ : d1Eval (harmBasisCochain (R := R) b) f = 0 := by
      unfold d1Eval harmBasisCochain
      have := congrArg (Int.cast (R := R)) (d1Eval_harmBasis_int_zero b f)
      simpa [Int.cast_sum, Int.cast_mul] using this
    rw [hZ, mul_zero]
  · rw [hSymm, biotSavartWire1440, edgePairing_d1Trans_left]
    refine Finset.sum_eq_zero fun f _ => ?_
    have hZ : d1Eval (harmCycleRep105 (R := R) a) f = 0 := by
      unfold d1Eval harmCycleRep105 handleCycleChain
      have := congrArg (Int.cast (R := R)) (d1Eval_harmCycleRep_int_zero a f)
      simpa [Int.cast_sum, Int.cast_mul] using this
    rw [hZ, mul_zero]

/-! ### Ampère Integral-Form Dual-Distance Ball Enclosed-Current Table (`qou-1881`) -/

/-- Face index `0..23` containing dart `d`, read directly from the literal face table `faceT`. -/
def dartFace24 (d : ℕ) : ℕ :=
  (List.range 24).findIdx fun g => (faceT.getD g []).contains d

/-- Dual-graph neighbours of pentagon `f < 24`, read directly from `faceT` and `s1T`. -/
def dualNbrs (f : ℕ) : List ℕ :=
  ((faceT.getD f []).map fun d => dartFace24 (s1T.getD d 0)).filter (· != f)

/-- Certified `24 × 5` literal table of dual pentagon neighbours `dualNbrs 0 .. dualNbrs 23`. -/
def dualNbrsLit : List (List ℕ) := [
  [18, 9, 6, 2, 1],
  [12, 11, 7, 4, 0],
  [19, 15, 12, 0, 3],
  [6, 17, 13, 5, 2],
  [13, 21, 18, 1, 5],
  [7, 23, 19, 3, 4],
  [20, 3, 0, 8, 7],
  [14, 5, 1, 10, 6],
  [21, 13, 14, 6, 9],
  [0, 16, 15, 11, 8],
  [15, 19, 20, 7, 11],
  [1, 22, 21, 9, 10],
  [22, 1, 2, 14, 13],
  [8, 4, 3, 16, 12],
  [23, 7, 8, 12, 15],
  [2, 10, 9, 17, 14],
  [9, 18, 22, 13, 17],
  [3, 20, 23, 15, 16],
  [16, 0, 4, 20, 19],
  [10, 2, 5, 22, 18],
  [17, 6, 10, 18, 21],
  [4, 8, 11, 23, 20],
  [11, 12, 16, 19, 23],
  [5, 14, 17, 21, 22]]

theorem dualNbrsLit_eq : dualNbrsLit = (List.range 24).map dualNbrs := by decide +kernel

/-- Single-pass certification that `dualNbrs f` agrees across all `24 × 24` face pairs with
off-diagonal adjacency in `Δ₂ = d₁ d₁ᵀ` (`mulGram d1M d1M`). -/
theorem dualNbrs_eq_d1_gram_offdiag :
    ((List.range 24).zip (mulGram d1M d1M)).all (fun (f, row) =>
      let nbrs := dualNbrs f
      ((List.range 24).zip row).all (fun (g, v) =>
        nbrs.contains g == decide (g ≠ f ∧ v ≠ 0))) = true := by
  have hFast :
      ((List.range 24).zip (mulGram d1DenseLit d1DenseLit)).all (fun (f, row) =>
        let nbrs := dualNbrsLit.getD f []
        ((List.range 24).zip row).all (fun (g, v) =>
          nbrs.contains g == decide (g ≠ f ∧ v ≠ 0))) = true := by decide +kernel
  have hNbrEq : ∀ f ∈ List.range 24, dualNbrsLit.getD f [] = dualNbrs f := by
    rw [dualNbrsLit_eq]
    intro f hf
    rw [List.mem_range] at hf
    exact getD_range_map 24 dualNbrs [] hf
  rw [d1DenseLit_eq_d1M] at hFast
  rw [List.all_eq_true] at hFast ⊢
  rintro ⟨f, row⟩ hp
  have hpFast := hFast (f, row) hp
  have hfLt : f ∈ List.range 24 := (List.of_mem_zip hp).1
  dsimp only at hpFast ⊢
  rw [← hNbrEq f hfLt]
  exact hpFast

/-- Certified `24 × 5` literal table of dual-distance balls `B_0(f₀) .. B_4(f₀)` (`f₀ = 0..23`),
eliminating depth-`4` call-by-name recursion while certified step-by-step in `dualBall_step_spec`. -/
def dualBallsLit : List (List (List ℕ)) := [
  [[0], [0, 1, 2, 6, 9, 18], [0, 1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 15, 16, 18, 19, 20], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[1], [0, 1, 4, 7, 11, 12], [0, 1, 2, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 18, 21, 22], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[2], [0, 2, 3, 12, 15, 19], [0, 1, 2, 3, 5, 6, 9, 10, 12, 13, 14, 15, 17, 18, 19, 22], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[3], [2, 3, 5, 6, 13, 17], [0, 2, 3, 4, 5, 6, 7, 8, 12, 13, 15, 16, 17, 19, 20, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[4], [1, 4, 5, 13, 18, 21], [0, 1, 3, 4, 5, 7, 8, 11, 12, 13, 16, 18, 19, 20, 21, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[5], [3, 4, 5, 7, 19, 23], [1, 2, 3, 4, 5, 6, 7, 10, 13, 14, 17, 18, 19, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[6], [0, 3, 6, 7, 8, 20], [0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 13, 14, 17, 18, 20, 21], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[7], [1, 5, 6, 7, 10, 14], [0, 1, 3, 4, 5, 6, 7, 8, 10, 11, 12, 14, 15, 19, 20, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[8], [6, 8, 9, 13, 14, 21], [0, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 20, 21, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[9], [0, 8, 9, 11, 15, 16], [0, 1, 2, 6, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 21, 22], [0, 1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[10], [7, 10, 11, 15, 19, 20], [1, 2, 5, 6, 7, 9, 10, 11, 14, 15, 17, 18, 19, 20, 21, 22], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[11], [1, 9, 10, 11, 21, 22], [0, 1, 4, 7, 8, 9, 10, 11, 12, 15, 16, 19, 20, 21, 22, 23], [0, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[12], [1, 2, 12, 13, 14, 22], [0, 1, 2, 3, 4, 7, 8, 11, 12, 13, 14, 15, 16, 19, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[13], [3, 4, 8, 12, 13, 16], [1, 2, 3, 4, 5, 6, 8, 9, 12, 13, 14, 16, 17, 18, 21, 22], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[14], [7, 8, 12, 14, 15, 23], [1, 2, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 17, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[15], [2, 9, 10, 14, 15, 17], [0, 2, 3, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 19, 20, 23], [0, 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[16], [9, 13, 16, 17, 18, 22], [0, 3, 4, 8, 9, 11, 12, 13, 15, 16, 17, 18, 19, 20, 22, 23], [0, 1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[17], [3, 15, 16, 17, 20, 23], [2, 3, 5, 6, 9, 10, 13, 14, 15, 16, 17, 18, 20, 21, 22, 23], [0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[18], [0, 4, 16, 18, 19, 20], [0, 1, 2, 4, 5, 6, 9, 10, 13, 16, 17, 18, 19, 20, 21, 22], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[19], [2, 5, 10, 18, 19, 22], [0, 2, 3, 4, 5, 7, 10, 11, 12, 15, 16, 18, 19, 20, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[20], [6, 10, 17, 18, 20, 21], [0, 3, 4, 6, 7, 8, 10, 11, 15, 16, 17, 18, 19, 20, 21, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[21], [4, 8, 11, 20, 21, 23], [1, 4, 5, 6, 8, 9, 10, 11, 13, 14, 17, 18, 20, 21, 22, 23], [0, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[22], [11, 12, 16, 19, 22, 23], [1, 2, 5, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 21, 22, 23], [0, 1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]],
  [[23], [5, 14, 17, 21, 22, 23], [3, 4, 5, 7, 8, 11, 12, 14, 15, 16, 17, 19, 20, 21, 22, 23], [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]]]

/-- Dual-distance ball `B_r(f₀)` (`r ≤ 4`) as a sorted duplicate-free `List ℕ` of faces at dual distance `≤ r`. -/
def dualBall (f₀ r : ℕ) : List ℕ :=
  (dualBallsLit.getD f₀ []).getD r []

/-- Inductive characterization of `dualBall f₀ r` (`r = 0..4`) from `dualNbrs`:
`B_0(f₀) = [f₀]` and `B_{r+1}(f₀) = {g < 24 | g ∈ B_r(f₀) ∨ ∃ h ∈ dualNbrs(g), h ∈ B_r(f₀)}`. -/
theorem dualBall_step_spec :
    ∀ f₀ : Fin 24,
      dualBall f₀ 0 = [(f₀ : ℕ)] ∧
      ∀ r ∈ ([0, 1, 2, 3] : List ℕ),
        dualBall f₀ (r + 1) =
          ((List.range 24).filter fun g =>
            (dualBall f₀ r).contains g ||
            (dualNbrsLit.getD g []).any fun h => (dualBall f₀ r).contains h) := by
  decide +kernel

/-- Single-wire + uniform-return current `2`-cochain `24 · I_{f₀}(f) = (if f = f₀ then 24 else 0) - 1`
(total current across all `24` faces is `0`). -/
def singleWireReturn24 (f₀ f : ℕ) : ℤ :=
  (if f = f₀ then 24 else 0) - 1

/-- Packed `ℕ` `60`-edge `(f₊, f₋)` face-incidence pairs (`100 * f₊ + f₋`). -/
def edgeFacePairsN : List ℕ := [18, 112, 219, 306, 413, 507, 620, 714, 821, 900, 1015, 1101, 1222, 1308, 1423, 1502, 1609, 1703, 1816, 1910, 2017, 2104, 2211, 2305, 908, 1110, 1514, 1716, 2120, 2322, 1613, 2219, 1804, 1202, 1007, 2018, 1905, 600, 806, 1412, 1303, 701, 302, 504, 1312, 1918, 1715, 2321, 2010, 1408, 401, 2111, 200, 1509, 100, 706, 1109, 2216, 503, 2317]

def edgeFacePairs : List (ℕ × ℕ) := edgeFacePairsN.map fun code => (div100Fast code, mod100Fast code)

theorem edgeFacePairs_eq_d1Col :
    (edgeFacePairs.map fun (fp, fm) => [(fp, (1 : ℤ)), (fm, -1)]) =
      (List.range 60).map d1Col := by decide +kernel

/-- Certified `24 × 24` cleared face Green potentials `1440 · G₂ · (24 · I_{f₀})` (`+ 2000` `ℕ` offset). -/
def wirePotentials34560N : List (List ℕ) := [
  [9464, 2840, 2840, 1544, 1544, 1112, 2840, 1544, 1544, 2840, 1256, 1544, 1544, 1256, 1112, 1544, 1544, 1112, 2840, 1544, 1544, 1112, 1112, 824],
  [2840, 9464, 1544, 1112, 2840, 1544, 1544, 2840, 1256, 1544, 1544, 2840, 2840, 1544, 1544, 1112, 1112, 824, 1544, 1256, 1112, 1544, 1544, 1112],
  [2840, 1544, 9464, 2840, 1112, 1544, 1544, 1256, 1112, 1544, 1544, 1112, 2840, 1544, 1544, 2840, 1256, 1544, 1544, 2840, 1112, 824, 1544, 1112],
  [1544, 1112, 2840, 9464, 1544, 2840, 2840, 1544, 1544, 1112, 1112, 824, 1544, 2840, 1256, 1544, 1544, 2840, 1256, 1544, 1544, 1112, 1112, 1544],
  [1544, 2840, 1112, 1544, 9464, 2840, 1256, 1544, 1544, 1112, 1112, 1544, 1544, 2840, 1112, 824, 1544, 1112, 2840, 1544, 1544, 2840, 1256, 1544],
  [1112, 1544, 1544, 2840, 2840, 9464, 1544, 2840, 1112, 824, 1544, 1112, 1256, 1544, 1544, 1112, 1112, 1544, 1544, 2840, 1256, 1544, 1544, 2840],
  [2840, 1544, 1544, 2840, 1256, 1544, 9464, 2840, 2840, 1544, 1544, 1112, 1112, 1544, 1544, 1256, 1112, 1544, 1544, 1112, 2840, 1544, 824, 1112],
  [1544, 2840, 1256, 1544, 1544, 2840, 2840, 9464, 1544, 1112, 2840, 1544, 1544, 1112, 2840, 1544, 824, 1112, 1112, 1544, 1544, 1256, 1112, 1544],
  [1544, 1256, 1112, 1544, 1544, 1112, 2840, 1544, 9464, 2840, 1112, 1544, 1544, 2840, 2840, 1544, 1544, 1256, 1112, 824, 1544, 2840, 1112, 1544],
  [2840, 1544, 1544, 1112, 1112, 824, 1544, 1112, 2840, 9464, 1544, 2840, 1256, 1544, 1544, 2840, 2840, 1544, 1544, 1112, 1256, 1544, 1544, 1112],
  [1256, 1544, 1544, 1112, 1112, 1544, 1544, 2840, 1112, 1544, 9464, 2840, 1112, 824, 1544, 2840, 1112, 1544, 1544, 2840, 2840, 1544, 1544, 1256],
  [1544, 2840, 1112, 824, 1544, 1112, 1112, 1544, 1544, 2840, 2840, 9464, 1544, 1112, 1256, 1544, 1544, 1112, 1256, 1544, 1544, 2840, 2840, 1544],
  [1544, 2840, 2840, 1544, 1544, 1256, 1112, 1544, 1544, 1256, 1112, 1544, 9464, 2840, 2840, 1544, 1544, 1112, 1112, 1544, 824, 1112, 2840, 1544],
  [1256, 1544, 1544, 2840, 2840, 1544, 1544, 1112, 2840, 1544, 824, 1112, 2840, 9464, 1544, 1112, 2840, 1544, 1544, 1112, 1112, 1544, 1544, 1256],
  [1112, 1544, 1544, 1256, 1112, 1544, 1544, 2840, 2840, 1544, 1544, 1256, 2840, 1544, 9464, 2840, 1112, 1544, 824, 1112, 1112, 1544, 1544, 2840],
  [1544, 1112, 2840, 1544, 824, 1112, 1256, 1544, 1544, 2840, 2840, 1544, 1544, 1112, 2840, 9464, 1544, 2840, 1112, 1544, 1544, 1112, 1256, 1544],
  [1544, 1112, 1256, 1544, 1544, 1112, 1112, 824, 1544, 2840, 1112, 1544, 1544, 2840, 1112, 1544, 9464, 2840, 2840, 1544, 1544, 1256, 2840, 1544],
  [1112, 824, 1544, 2840, 1112, 1544, 1544, 1112, 1256, 1544, 1544, 1112, 1112, 1544, 1544, 2840, 2840, 9464, 1544, 1256, 2840, 1544, 1544, 2840],
  [2840, 1544, 1544, 1256, 2840, 1544, 1544, 1112, 1112, 1544, 1544, 1256, 1112, 1544, 824, 1112, 2840, 1544, 9464, 2840, 2840, 1544, 1544, 1112],
  [1544, 1256, 2840, 1544, 1544, 2840, 1112, 1544, 824, 1112, 2840, 1544, 1544, 1112, 1112, 1544, 1544, 1256, 2840, 9464, 1544, 1112, 2840, 1544],
  [1544, 1112, 1112, 1544, 1544, 1256, 2840, 1544, 1544, 1256, 2840, 1544, 824, 1112, 1112, 1544, 1544, 2840, 2840, 1544, 9464, 2840, 1112, 1544],
  [1112, 1544, 824, 1112, 2840, 1544, 1544, 1256, 2840, 1544, 1544, 2840, 1112, 1544, 1544, 1112, 1256, 1544, 1544, 1112, 2840, 9464, 1544, 2840],
  [1112, 1544, 1544, 1112, 1256, 1544, 824, 1112, 1112, 1544, 1544, 2840, 2840, 1544, 1544, 1256, 2840, 1544, 1544, 2840, 1112, 1544, 9464, 2840],
  [824, 1112, 1112, 1544, 1544, 2840, 1112, 1544, 1544, 1112, 1256, 1544, 1544, 1256, 2840, 1544, 1544, 2840, 1112, 1544, 1544, 2840, 2840, 9464]]

def wirePotentials34560Lit : List (List ℤ) := unpackMatOffset 2000 wirePotentials34560N

theorem wirePotentials34560Lit_eq :
    wirePotentials34560Lit =
      mulGram ((List.range 24).map fun f₀ => (List.range 24).map (singleWireReturn24 f₀)) gFaceT := by
  decide +kernel

/-- Oriented boundary `1`-chain `∂ B` of a face list `B : List ℕ` (`(∂ B)(e) = 1_B(f₊) - 1_B(f₋)`). -/
def faceSetBoundary (B : List ℕ) : List ℤ :=
  edgeFacePairsN.map fun code =>
    (if B.contains (div100Fast code) then (1 : ℤ) else 0) -
    (if B.contains (mod100Fast code) then 1 else 0)

/-- Boundary `1`-chain `∂ B_r(f₀)` of the dual-distance ball `B_r(f₀)` (`{-1, 0, +1}` edge weights). -/
def dualBallBoundary (f₀ r : ℕ) : List ℤ :=
  faceSetBoundary (dualBall f₀ r)

/-- `1440 × 24` cleared Biot–Savart wire field `d₁ᵀ (1440 G₂ (24 I_{f₀}))` on the `60` edges. -/
def singleWireVec34560 (f₀ : ℕ) : List ℤ :=
  let pot := wirePotentials34560Lit.getD f₀ []
  edgeFacePairsN.map fun code => pot.getD (div100Fast code) 0 - pot.getD (mod100Fast code) 0

/-- Consistency of `singleWireVec34560` with `d₁ᵀ (1440 G₂ (24 I_{f₀}))` across all `24` pentagons. -/
theorem singleWireVec34560_eq_d1Trans :
    (List.range 24).map singleWireVec34560 =
      mulGram wirePotentials34560Lit (fastTranspose 60 d1M) := by
  have hFast :
      (List.range 24).map singleWireVec34560 =
        mulGram wirePotentials34560Lit (fastTranspose 60 d1DenseLit) := by
    decide +kernel
  rw [d1DenseLit_eq_d1M] at hFast
  exact hFast

private lemma zipWith_mul_map_map {α : Type*} (g h : α → ℤ) :
    ∀ (xs : List α), List.zipWith (· * ·) (xs.map g) (xs.map h) = xs.map (fun x => g x * h x)
  | [] => rfl
  | x :: xs => congrArg ((g x * h x) :: ·) (zipWith_mul_map_map g h xs)

private lemma mem_zip_getD {α β : Type*} (d1 : α) (d2 : β) :
    ∀ (as : List α) (bs : List β) (i : ℕ), i < as.length → i < bs.length →
      (as.getD i d1, bs.getD i d2) ∈ List.zip as bs
  | [], _, _, ha, _ => absurd ha (Nat.not_lt_zero _)
  | _, [], _, _, hb => absurd hb (Nat.not_lt_zero _)
  | _ :: _, _ :: _, 0, _, _ => List.mem_cons_self
  | _ :: as, _ :: bs, i + 1, ha, hb =>
      List.mem_cons_of_mem _ (mem_zip_getD d1 d2 as bs i
        (Nat.lt_of_succ_lt_succ ha) (Nat.lt_of_succ_lt_succ hb))

private def boundaryCircFast (B potN : List ℕ) : ℤ :=
  withRow64 (fun get =>
    (edgeFacePairsN.map fun code =>
      let fp := div100Fast code
      let fm := mod100Fast code
      ((if B.contains fp then (1 : ℤ) else 0) - (if B.contains fm then 1 else 0)) *
        (Int.ofNat (get fp) - Int.ofNat (get fm))).sum) potN

private theorem ampere_circ_fast_aux :
    dualBallsLit.length = 24 ∧
    wirePotentials34560N.length = 24 ∧
    (∀ potN ∈ wirePotentials34560N, potN.length = 24) ∧
    (∀ code ∈ edgeFacePairsN, div100Fast code < 24 ∧ mod100Fast code < 24) ∧
    ((List.zip dualBallsLit wirePotentials34560N).all fun (balls5, potN) =>
      decide (
        ([0, 1, 2, 3, 4].map fun r => balls5.getD r []) = balls5 ∧
        balls5.map (fun B => boundaryCircFast B potN) =
          [1440 * 23, 1440 * 18, 1440 * 8, 1440 * 1, 0])) = true := by
  decide +kernel

private theorem ampere_h1_aux :
    ∀ f₀ : Fin 24,
      ([0, 1, 2, 3, 4].map fun r => (dualBall f₀ r).length) = [1, 6, 16, 23, 24] := by
  decide +kernel

private theorem ampere_h2_aux :
    ∀ f₀ : Fin 24,
      ([0, 1, 2, 3, 4].map fun r => ((dualBall f₀ r).map (singleWireReturn24 f₀)).sum) =
        [23, 18, 8, 1, 0] := by
  decide +kernel

private lemma mul_sub_offset_cancel (x a b c : ℤ) :
    x * ((a - c) - (b - c)) = x * (a - b) := by
  ring

private theorem ampere_h3_aux :
    ∀ f₀ : Fin 24,
      ([0, 1, 2, 3, 4].map fun r =>
        (List.zipWith (· * ·) (dualBallBoundary f₀ r) (singleWireVec34560 f₀)).sum) =
        [1440 * 23, 1440 * 18, 1440 * 8, 1440 * 1, 0] := by
  obtain ⟨hBLen, hWLen, hRowLen, hCodes, hZipAll⟩ := ampere_circ_fast_aux
  intro f₀
  have hfB : (f₀ : ℕ) < dualBallsLit.length := hBLen.symm ▸ f₀.isLt
  have hfW : (f₀ : ℕ) < wirePotentials34560N.length := hWLen.symm ▸ f₀.isLt
  have hPotMem : wirePotentials34560N.getD (f₀ : ℕ) [] ∈ wirePotentials34560N := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hfW]
    exact List.getElem_mem hfW
  have hPotLen : (wirePotentials34560N.getD (f₀ : ℕ) []).length = 24 := hRowLen _ hPotMem
  have hPotUnp :
      wirePotentials34560Lit.getD (f₀ : ℕ) [] =
        (wirePotentials34560N.getD (f₀ : ℕ) []).map (fun n => Int.ofNat n - 2000) := by
    unfold wirePotentials34560Lit unpackMatOffset
    exact getD_map_of_lt _ [] [] wirePotentials34560N (f₀ : ℕ) hfW
  have hOne : ∀ r : ℕ,
      (List.zipWith (· * ·) (dualBallBoundary f₀ r) (singleWireVec34560 f₀)).sum =
        boundaryCircFast (dualBall f₀ r) (wirePotentials34560N.getD (f₀ : ℕ) []) := by
    intro r
    unfold dualBallBoundary faceSetBoundary singleWireVec34560 boundaryCircFast
    rw [withRow64_eq]
    dsimp only
    rw [zipWith_mul_map_map]
    refine congrArg List.sum (List.map_congr_left fun code hcode => ?_)
    obtain ⟨hfp, hfm⟩ := hCodes code hcode
    rw [hPotUnp,
      getD_map_of_lt (fun n => Int.ofNat n - 2000) 0 0 _ (div100Fast code) (hPotLen.symm ▸ hfp),
      getD_map_of_lt (fun n => Int.ofNat n - 2000) 0 0 _ (mod100Fast code) (hPotLen.symm ▸ hfm)]
    exact mul_sub_offset_cancel _ _ _ _
  have hMapEq :
      ([0, 1, 2, 3, 4].map fun r =>
        (List.zipWith (· * ·) (dualBallBoundary f₀ r) (singleWireVec34560 f₀)).sum) =
      ([0, 1, 2, 3, 4].map fun r =>
        boundaryCircFast (dualBall f₀ r) (wirePotentials34560N.getD (f₀ : ℕ) [])) :=
    List.map_congr_left fun r _ => hOne r
  rw [hMapEq]
  have hMemZ := mem_zip_getD [] [] dualBallsLit wirePotentials34560N (f₀ : ℕ) hfB hfW
  rw [List.all_eq_true] at hZipAll
  have hPair := hZipAll _ hMemZ
  dsimp only at hPair
  rw [decide_eq_true_eq] at hPair
  unfold dualBall
  have hComp :
      ([0, 1, 2, 3, 4].map fun r =>
        boundaryCircFast ((dualBallsLit.getD (f₀ : ℕ) []).getD r [])
          (wirePotentials34560N.getD (f₀ : ℕ) [])) =
      ([0, 1, 2, 3, 4].map fun r => (dualBallsLit.getD (f₀ : ℕ) []).getD r []).map
        (fun B => boundaryCircFast B (wirePotentials34560N.getD (f₀ : ℕ) [])) := by
    rw [List.map_map]; rfl
  rw [hComp, hPair.1]
  exact hPair.2

/-- **Ampère's Integral-Form Enclosed-Current Dual-Distance Ball Theorem (`qou-1881`):**
For *every* base pentagon `f₀ : Fin 24` on the dual map `{4,5}`:
1. The dual-distance balls `B_r(f₀)` (`r = 0, 1, 2, 3, 4`) are strictly sorted, duplicate-free,
   and have exact sizes `[1, 6, 16, 23, 24]` (sphere profile `1 + 5 + 10 + 7 + 1 = 24`, with a
   unique antipodal pentagon at distance `4`).
2. The `24×`-cleared enclosed current `∑_{f ∈ B_r(f₀)} (24 · I_{f₀}(f))` equals
   **`[23, 18, 8, 1, 0]`** (`= 24 × [23/24, 3/4, 1/3, 1/24, 0]`).
3. The boundary circulation `∮_{∂ B_r(f₀)} B_BS` of the Biot–Savart wire field around `∂ B_r(f₀)`
   equals `1440 × [23, 18, 8, 1, 0]` (`= 34560 × [23/24, 3/4, 1/3, 1/24, 0]`) for every `f₀ : Fin 24`. -/
theorem ampere_dual_distance_ball_enclosed_current_table :
    ∀ f₀ : Fin 24,
      -- 1. Dual ball sizes [1, 6, 16, 23, 24]:
      ([0, 1, 2, 3, 4].map fun r => (dualBall f₀ r).length) = [1, 6, 16, 23, 24] ∧
      -- 2. Cleared enclosed currents 24 * [23/24, 3/4, 1/3, 1/24, 0] = [23, 18, 8, 1, 0]:
      ([0, 1, 2, 3, 4].map fun r => ((dualBall f₀ r).map (singleWireReturn24 f₀)).sum) =
        [23, 18, 8, 1, 0] ∧
      -- 3. Biot–Savart boundary circulation around ∂ B_r(f₀) matches enclosed current (× 1440):
      ([0, 1, 2, 3, 4].map fun r =>
        (List.zipWith (· * ·) (dualBallBoundary f₀ r) (singleWireVec34560 f₀)).sum) =
        [1440 * 23, 1440 * 18, 1440 * 8, 1440 * 1, 0] :=
  fun f₀ => ⟨ampere_h1_aux f₀, ampere_h2_aux f₀, ampere_h3_aux f₀⟩

end HarmonicHandleFluxesAndPeriods

end QOU.Brings.RibbonEulerHodgePeriods
