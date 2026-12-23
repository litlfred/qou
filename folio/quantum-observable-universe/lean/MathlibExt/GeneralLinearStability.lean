import Mathlib.RingTheory.PrincipalIdealDomain
import MathlibExt.HomologicalStability
import MathlibExt.PrimitiveHomologyUnion
import MathlibExt.UnimodularPairs

/-!
# Homological stability for the general linear groups

For a ring `R` such that every linear form on `R ^ (s + 1)` vanishes on some unimodular vector
(`KillsUnimodular s R`, with `s ≥ 1`), the map `H_q(GL_n(R); k) → H_q(GL_{n+1}(R); k)` is bijective
for `n ≥ 2 s (q + 1)`, for any commutative ring `k` of coefficients.

* `KTheory.homologyMap_levelGL_bijective`: this theorem.
* `KTheory.homologyMap_levelGL_bijective_of_le`: the same for `GL_m → GL_n`, `m ≤ n`.
* `KTheory.homologyMap_levelGL_stableGL_bijective`: the same for `GL_n → GL`.
* `killsUnimodular_of_chain`, `killsUnimodular_bezout`: the condition holds with `s = 1` for left
  chain rings (division rings, valuation rings) and Bézout domains, so for fields, Euclidean
  domains and principal ideal domains.

The group `GL_n(R)` is `KTheory.levelGL R n`, inside the units of the endomorphisms of `ℕ →₀ R`.
-/

open OrderedClique UnimodularPair

/-! ### Rings with the vector condition for `s = 1` -/

theorem killsUnimodular_one {R : Type*} [Ring R] (h : ∀ a b : R, ∃ p₀ p₁ q₀ q₁ : R,
    p₀ * a + p₁ * b = 0 ∧ p₀ * q₀ + p₁ * q₁ = 1) : KillsUnimodular 1 R := by
  intro x
  obtain ⟨p₀, p₁, q₀, q₁, h0, h1⟩ := h (x 0) (x 1)
  refine ⟨Fin.cons p₀ fun _ => p₁, Fin.cons q₀ fun _ => q₁, ?_, ?_⟩
  · exact (Fin.sum_univ_two _).trans h0
  · exact (Fin.sum_univ_two _).trans h1

/-- Left chain rings: of any two elements one is a left multiple of the other.  Division rings and
valuation rings are examples. -/
theorem killsUnimodular_of_chain {R : Type*} [Ring R]
    (h : ∀ a b : R, (∃ t, a = t * b) ∨ ∃ t, b = t * a) : KillsUnimodular 1 R := by
  refine killsUnimodular_one fun a b => ?_
  rcases h a b with ⟨t, rfl⟩ | ⟨t, rfl⟩
  · exact ⟨1, -t, 1, 0, by simp, by simp⟩
  · exact ⟨-t, 1, 0, 1, by simp, by simp⟩

theorem killsUnimodular_bezout (R : Type*) [CommRing R] [IsDomain R] [IsBezout R] :
    KillsUnimodular 1 R := by
  refine killsUnimodular_one fun x y => ?_
  obtain ⟨d, hd⟩ := IsBezout.span_pair_isPrincipal x y
  rw [Ideal.submodule_span_eq] at hd
  obtain ⟨a, rfl⟩ : ∃ a, a * d = x :=
    Ideal.mem_span_singleton'.1 (hd ▸ Ideal.subset_span (by simp))
  obtain ⟨b, rfl⟩ : ∃ b, b * d = y :=
    Ideal.mem_span_singleton'.1 (hd ▸ Ideal.subset_span (by simp))
  obtain ⟨u, v, huv⟩ := Ideal.mem_span_pair.1 (hd ▸ Ideal.mem_span_singleton_self d)
  by_cases h0 : d = 0
  · exact ⟨1, 0, 1, 0, by simp [h0], by simp⟩
  · have h1 : u * a + v * b = 1 := mul_right_cancel₀ h0 (by linear_combination huv)
    exact ⟨b, -a, v, -u, by ring, by linear_combination h1⟩

namespace KTheory

universe u

variable (R : Type u) [Ring R]

/-! ### The groups `GL_n(R)` as a system of stable frames -/

variable {R}

theorem proj_apply_eq_ite (A : Finset ℕ) (v : ℕ →₀ R) (j : ℕ) :
    (proj A : StableEnd R) v j = if j ∈ A then v j else 0 := by
  simp [proj, LinearMap.sum_apply, Finsupp.finset_sum_apply, Finsupp.single_apply]

/-- `g` lies in `GL_N(R)` when it changes only the first `N` coordinates and fixes the basis
vectors after them. -/
theorem mem_levelGL_iff {N : ℕ} {g : (StableEnd R)ˣ} : g ∈ levelGL R N ↔
    (∀ (v : ℕ →₀ R) (i : ℕ), N ≤ i → (g : StableEnd R) v i = v i) ∧
      ∀ i, N ≤ i → (g : StableEnd R) (Finsupp.single i 1) = Finsupp.single i 1 := by
  have h1 : proj (Finset.range N) * ((g : StableEnd R) - 1) = (g : StableEnd R) - 1 ↔
      ∀ (v : ℕ →₀ R) (i : ℕ), N ≤ i → (g : StableEnd R) v i = v i := by
    constructor
    · intro h v i hi
      have := DFunLike.congr_fun (LinearMap.congr_fun h v) i
      have e := proj_apply_eq_ite (Finset.range N) (((g : StableEnd R) - 1) v) i
      rw [if_neg (by simpa using hi)] at e
      exact sub_eq_zero.1 (this.symm.trans e)
    · intro h
      refine LinearMap.ext fun v => Finsupp.ext fun i => ?_
      refine (proj_apply_eq_ite (Finset.range N) (((g : StableEnd R) - 1) v) i).trans ?_
      split_ifs with hi
      · rfl
      · exact (sub_eq_zero.2 (h v i (by simpa using hi))).symm
  have h2 : ((g : StableEnd R) - 1) * proj (Finset.range N) =
      (g : StableEnd R) - 1 ↔
      ∀ i, N ≤ i → (g : StableEnd R) (Finsupp.single i 1) = Finsupp.single i 1 := by
    have hp : ∀ i, (proj (Finset.range N) : StableEnd R) (Finsupp.single i 1) =
        if i < N then Finsupp.single i 1 else 0 := by
      intro i
      ext j
      refine (proj_apply_eq_ite (Finset.range N) (Finsupp.single i (1 : R)) j).trans ?_
      by_cases hij : i = j
      · subst hij; split_ifs <;> simp_all
      · split_ifs <;> simp [hij]
    constructor
    · intro h i hi
      have := LinearMap.congr_fun h (Finsupp.single i 1)
      rw [Module.End.mul_apply, hp, if_neg (by omega), map_zero] at this
      exact sub_eq_zero.1 this.symm
    · intro h
      refine Finsupp.lhom_ext' fun i => LinearMap.ext_ring ?_
      change ((g : StableEnd R) - 1) (proj (Finset.range N) (Finsupp.single i 1)) =
        ((g : StableEnd R) - 1) (Finsupp.single i 1)
      rw [hp]
      split_ifs with hi
      · rfl
      · rw [map_zero]; exact (sub_eq_zero.2 (h i (by omega))).symm
  exact and_congr h1 h2

/-- Two elements of `GL_N(R)` are equal when they agree on the first `N` basis vectors. -/
noncomputable instance decidableEqLevelGL [DecidableEq R] (N : ℕ) : DecidableEq (levelGL R N) := fun g h =>
  decidable_of_iff (∀ i ∈ Finset.range N, (g : (StableEnd R)ˣ).1 (Finsupp.single i 1) =
      (h : (StableEnd R)ˣ).1 (Finsupp.single i 1)) <| by
    refine ⟨fun H => Subtype.ext <| Units.ext <| Finsupp.lhom_ext' fun i =>
      LinearMap.ext_ring ?_, fun H i _ => by rw [H]⟩
    by_cases hi : i < N
    · exact H i (Finset.mem_range.2 hi)
    · exact ((mem_levelGL_iff.1 g.2).2 i (by omega)).trans
        ((mem_levelGL_iff.1 h.2).2 i (by omega)).symm

variable (R) in
/-- The vectors supported on the first `N` coordinates. -/
def levelVec (N : ℕ) : Submodule R (ℕ →₀ R) where
  carrier := {v | ∀ i, N ≤ i → v i = 0}
  add_mem' h h' i hi := by rw [Finsupp.add_apply, h i hi, h' i hi, add_zero]
  zero_mem' _ _ := rfl
  smul_mem' c v h i hi := by rw [Finsupp.smul_apply, h i hi, smul_zero]

variable (R) in
/-- The linear forms in the first `N` coordinates. -/
def levelForm (N : ℕ) : Submodule Rᵐᵒᵖ ((ℕ →₀ R) →ₗ[R] R) where
  carrier := {φ | ∀ i, N ≤ i → φ (Finsupp.single i 1) = 0}
  add_mem' h h' i hi := by rw [LinearMap.add_apply, h i hi, h' i hi, add_zero]
  zero_mem' _ _ := rfl
  smul_mem' c φ h i hi := by rw [LinearMap.smul_apply, h i hi, smul_zero]

variable (R) in
/-- The standard pair: a basis vector with its coordinate form. -/
noncomputable def stdPair (n : ℕ) : (ℕ →₀ R) × ((ℕ →₀ R) →ₗ[R] R) :=
  (Finsupp.single n 1, Finsupp.lapply n)

theorem stdPair_unimodular (n : ℕ) : (stdPair R n).2 (stdPair R n).1 = 1 := by simp [stdPair]

theorem stdPair_orth {m n : ℕ} (h : m ≠ n) : Orth (stdPair R m) (stdPair R n) := by
  simp [Orth, stdPair, h, h.symm]

theorem stdPair_mem {m N : ℕ} (h : m < N) :
    stdPair R m ∈ pairs (levelVec R N) (levelForm R N) := by
  refine ⟨fun i hi => ?_, fun i hi => ?_, stdPair_unimodular m⟩
  · simp [stdPair, show m ≠ i by omega]
  · simp [stdPair, show i ≠ m by omega]

theorem smul_stdPair {n m : ℕ} (h : n ≤ m) {g : (StableEnd R)ˣ} (hg : g ∈ levelGL R n) :
    g • stdPair R m = stdPair R m := by
  refine Prod.ext ((mem_levelGL_iff.1 hg).2 m h) (LinearMap.ext fun v => ?_)
  exact (mem_levelGL_iff.1 (inv_mem hg)).1 v m h

theorem swap_mem_levelGL {N : ℕ} {x y : (ℕ →₀ R) × ((ℕ →₀ R) →ₗ[R] R)}
    (hx : x ∈ pairs (levelVec R N) (levelForm R N)) (hy : y ∈ pairs (levelVec R N) (levelForm R N))
    (h : Orth x y) : swap x y hx.2.2 hy.2.2 h ∈ levelGL R N := by
  refine mem_levelGL_iff.2 ⟨fun v i hi => ?_, fun i hi => ?_⟩
  · change swapEnd x y v i = v i
    rw [swapEnd_apply]
    simp [hx.1 i hi, hy.1 i hi]
  · change swapEnd x y _ = _
    rw [swapEnd_apply, hx.2.1 i hi, hy.2.1 i hi]
    simp

/-- A unit that fixes two orthogonal pairs commutes with their swap. -/
theorem swap_commute {x y : (ℕ →₀ R) × ((ℕ →₀ R) →ₗ[R] R)} (hx : x.2 x.1 = 1) (hy : y.2 y.1 = 1)
    (h : Orth x y) {g : (StableEnd R)ˣ} (h1 : g • x = x) (h2 : g • y = y) :
    swap x y hx hy h * g = g * swap x y hx hy h := by
  refine Units.ext (LinearMap.ext fun m => ?_)
  change swapEnd x y ((g : StableEnd R) m) = (g : StableEnd R) (swapEnd x y m)
  have key : ∀ z : (ℕ →₀ R) × ((ℕ →₀ R) →ₗ[R] R), g • z = z →
      z.2 ((g : StableEnd R) m) = z.2 m ∧ (g : StableEnd R) z.1 = z.1 := by
    intro z hz
    refine ⟨?_, congrArg Prod.fst hz⟩
    have := LinearMap.congr_fun (congrArg Prod.snd hz) ((g : StableEnd R) m)
    rw [smul_snd, ← Module.End.mul_apply, Units.inv_mul] at this
    exact this.symm
  rw [swapEnd_apply, swapEnd_apply, map_sub, map_smul, map_sub, (key x h1).1, (key x h1).2,
    (key y h2).1, (key y h2).2]

variable (R) in
/-- The groups `GL_n(R)` acting on the split unimodular vectors of `ℕ →₀ R`. -/
noncomputable def frames : StableFrames (StableEnd R)ˣ ((ℕ →₀ R) × ((ℕ →₀ R) →ₗ[R] R)) where
  G := levelGL R
  mono := levelGL_mono R
  r := Orth
  r_smul g _ _ h := h.smul g
  Y N := pairs (levelVec R N) (levelForm R N)
  smul_mem N g hg x hx := by
    refine ⟨fun i hi => ?_, fun i hi => ?_, by rw [smul_snd_smul_fst]; exact hx.2.2⟩
    · exact ((mem_levelGL_iff.1 hg).1 x.1 i hi).trans (hx.1 i hi)
    · rw [smul_snd, (mem_levelGL_iff.1 (inv_mem hg)).2 i hi]
      exact hx.2.1 i hi
  e := stdPair R
  e_mem := stdPair_mem
  e_rel h := stdPair_orth h.ne'
  fix h _ hg := smul_stdPair h hg
  stab {n} g hg h := by
    have h1 := mem_levelGL_iff.1 hg
    refine mem_levelGL_iff.2 ⟨fun v i hi => ?_, fun i hi => ?_⟩
    · rcases hi.eq_or_lt with rfl | hi
      · have := LinearMap.congr_fun (congrArg Prod.snd h) ((g : StableEnd R) v)
        rw [smul_snd, ← Module.End.mul_apply, Units.inv_mul] at this
        exact this.symm
      · exact h1.1 v i hi
    · rcases hi.eq_or_lt with rfl | hi
      · exact congrArg Prod.fst h
      · exact h1.2 i hi
  exists_swap n := by
    have ho : Orth (stdPair R (n + 1)) (stdPair R n) := stdPair_orth (by omega)
    refine ⟨swap (stdPair R (n + 1)) (stdPair R n) (stdPair_unimodular _) (stdPair_unimodular _) ho,
      swap_mem_levelGL (stdPair_mem (by omega)) (stdPair_mem (by omega)) ho, swap_smul_left _ _ _,
      fun h hh => swap_commute _ _ _ (smul_stdPair (by omega) hh) (smul_stdPair le_rfl hh),
      fun m hm => swap_smul_of_orth _ _ _ (stdPair_orth (by omega)) (stdPair_orth (by omega))⟩

theorem swaps_le_levelGL (N : ℕ) :
    swaps (pairs (levelVec R N) (levelForm R N)) ≤ levelGL R N := by
  rw [swaps, Subgroup.closure_le]
  rintro _ ⟨x, hx, y, hy, _, _, h, rfl⟩
  exact swap_mem_levelGL hx hy h

/-- There are simplices of every length up to `N` at level `N`. -/
theorem simplices_nonempty {l N : ℕ} (h : l ≤ N) :
    (simplices Orth (pairs (levelVec R N) (levelForm R N)) l).Nonempty :=
  ⟨_, (frames R).std_mem h⟩

theorem frames_transitive {s : ℕ} (hR : KillsUnimodular s R) {N l : ℕ}
    (h : s * (l + 1) + 1 ≤ N) : (frames R).Transitive N l := by
  intro σ hl
  obtain ⟨g, hg, hgσ⟩ := exists_swaps_map_eq hR l (simplices_nonempty h)
    ((frames R).std_mem hl) σ.2
  exact ⟨⟨g, swaps_le_levelGL N hg⟩, Subtype.ext hgσ⟩

/-! ### Stability -/

variable [DecidableEq R]

variable (k : Type u) [CommRing k]

/-- **Homological stability for `GL_n(R)`.**  Suppose `s ≥ 1` and every linear form on `R ^ (s + 1)`
vanishes on some unimodular vector.  Then `H_q(GL_n(R); k) → H_q(GL_{n+1}(R); k)` is bijective for
`n ≥ 2 s (q + 1)`, for every commutative ring `k`. -/
theorem homologyMap_levelGL_bijective {s : ℕ} (hs : 1 ≤ s) (hR : KillsUnimodular s R) {q n : ℕ}
    (hn : 2 * s * (q + 1) ≤ n) : Function.Bijective
      (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ n))) q) := by
  haveI : ∀ N, DecidableEq ((frames R).G N) := fun N => decidableEqLevelGL N
  have key := (frames R).homologyMap_bijective k (fun q => 2 * s * (q + 1)) ?_ ?_ ?_ q n hn
  · exact key
  · intro q
    change 2 * s * (q + 1) + 2 ≤ 2 * s * (q + 1 + 1)
    rw [mul_add (2 * s) (q + 1) 1]; omega
  · intro q n l _ hn hl
    refine acyclic_pairs k hR l (simplices_nonempty ?_)
    have := (Nat.mul_le_mul_left (2 * s) hl).trans hn
    omega
  · intro q n l hq hn hl
    refine frames_transitive hR ?_
    have h1 : s * (l + 1) ≤ s * (2 * (q + 1)) := Nat.mul_le_mul_left s (by omega)
    have h2 : s * (2 * (q + 1)) = 2 * s * (q + 1) := by ring
    have h3 : 2 * s * (q + 1) ≤ n := hn
    omega

omit [DecidableEq R] in
/-- Stability in steps gives stability for `GL_m(R) → GL_n(R)`, `m ≤ n`. -/
theorem bijective_of_steps {q N : ℕ} (h : ∀ n, N ≤ n → Function.Bijective
      (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ n))) q))
    {m n : ℕ} (hm : N ≤ m) (hmn : m ≤ n) :
    Function.Bijective (homologyMap k (Subgroup.inclusion (levelGL_mono R hmn)) q) := by
  induction n, hmn using Nat.le_induction with
  | base =>
    convert Function.bijective_id using 1
    exact funext fun x => homologyMap_id k q x
  | succ n hmn ih =>
    convert (h n (hm.trans hmn)).comp ih using 1
    exact funext fun x => homologyMap_comp k (Subgroup.inclusion (levelGL_mono R hmn))
      (Subgroup.inclusion (levelGL_mono R (Nat.le_succ n))) q x

/-- Stability for `GL_m(R) → GL_n(R)`, `m ≤ n`. -/
theorem homologyMap_levelGL_bijective_of_le {s : ℕ} (hs : 1 ≤ s) (hR : KillsUnimodular s R)
    {q m n : ℕ} (hm : 2 * s * (q + 1) ≤ m) (hmn : m ≤ n) :
    Function.Bijective (homologyMap k (Subgroup.inclusion (levelGL_mono R hmn)) q) :=
  bijective_of_steps k (fun _ hn => homologyMap_levelGL_bijective k hs hR hn) hm hmn

omit [DecidableEq R] in
theorem levelInStable_bijective_of_steps {q N : ℕ} (hN : ∀ n, N ≤ n → Function.Bijective
      (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ n))) q))
    {n : ℕ} (hn : N ≤ n) :
    Function.Bijective (homologyMap k (levelInStable R n).subtype q) := by
  have key : ∀ N (h : n ≤ N) (h' : levelInStable R n ≤ levelInStable R N),
      Function.Bijective (homologyMap k (Subgroup.inclusion h') q) := fun N h h' =>
    homologyMap_subgroupOf_bijective k (levelGL_mono R h)
      (fun g hg => mem_stableGL.2 ⟨N, hg⟩) h' q (bijective_of_steps k hN hn h)
  have hle : ∀ {a b}, a ≤ b → levelInStable R a ≤ levelInStable R b :=
    fun h _ hg => levelGL_mono R h hg
  constructor
  · refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
    obtain ⟨N, h, hN⟩ := exists_levelGL_eq_zero k x hx
    refine (injective_iff_map_eq_zero _).1 (key (max n N) (le_max_left _ _)
      (hle (le_max_left _ _))).1 x ?_
    have e := homologyMap_comp k (Subgroup.inclusion h)
      (Subgroup.inclusion (hle (le_max_right n N))) q x
    rw [hN, map_zero] at e
    exact e
  · intro x
    obtain ⟨N, y, rfl⟩ := exists_homologyMap_subtype_eq k (levelInStable_directed R)
      (iSup_levelInStable R) q x
    obtain ⟨z, hz⟩ := (key (max n N) (le_max_left _ _) (hle (le_max_left _ _))).2
      (homologyMap k (Subgroup.inclusion (hle (le_max_right n N))) q y)
    refine ⟨z, ?_⟩
    have e1 := homologyMap_comp k (Subgroup.inclusion (hle (le_max_left n N)))
      (levelInStable R (max n N)).subtype q z
    have e2 := homologyMap_comp k (Subgroup.inclusion (hle (le_max_right n N)))
      (levelInStable R (max n N)).subtype q y
    rw [hz, ← e2] at e1
    exact e1

omit [DecidableEq R] in
variable (R) in
theorem levelGL_le_stableGL (n : ℕ) : levelGL R n ≤ stableGL R :=
  fun _ hg => mem_stableGL.2 ⟨n, hg⟩

omit [DecidableEq R] in
/-- Stability in steps gives stability for `GL_n(R) → GL(R)`. -/
theorem stableGL_bijective_of_steps {q N : ℕ} (hN : ∀ n, N ≤ n → Function.Bijective
      (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ n))) q))
    {n : ℕ} (hn : N ≤ n) :
    Function.Bijective (homologyMap k (Subgroup.inclusion (levelGL_le_stableGL R n)) q) := by
  refine (Function.Bijective.of_comp_iff _ (homologyMap_equiv_bijective k
    (Subgroup.subgroupOfEquivOfLe (levelGL_le_stableGL R n)) q)).1 ?_
  convert levelInStable_bijective_of_steps k hN hn using 1
  exact funext fun x => (homologyMap_comp k _ _ q x).symm

/-- **The homology of `GL(R)` is reached at a finite level.**  Under the same conditions
`H_q(GL_n(R); k) → H_q(GL(R); k)` is bijective for `n ≥ 2 s (q + 1)`. -/
theorem homologyMap_levelGL_stableGL_bijective {s : ℕ} (hs : 1 ≤ s) (hR : KillsUnimodular s R)
    {q n : ℕ} (hn : 2 * s * (q + 1) ≤ n) :
    Function.Bijective (homologyMap k (Subgroup.inclusion (levelGL_le_stableGL R n)) q) :=
  stableGL_bijective_of_steps k (fun _ hn => homologyMap_levelGL_bijective k hs hR hn) hn

end KTheory
