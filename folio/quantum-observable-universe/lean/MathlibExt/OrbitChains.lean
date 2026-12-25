import MathlibExt.GromovChains
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# Ordered simplices on a set with a group action, up to orbits and orientation

For a group `G` acting on a set `X` and a commutative ring `R`, `C R X n` is the free module on
`n`-tuples of points of `X`. `rel` is the submodule that identifies a tuple with its translates and
with its permutations up to sign, and kills tuples with a repeated point; `bd` adds the boundaries of
`(n+1)`-tuples. So `C R X n ⧸ bd` contains the homology of the ordered simplices of `X` modulo `G`, in
degree `n - 1`. The ℓ¹ norm of a class is the infimum of `l1` over its representatives.

* `d_J`: adding a last vertex is a cone operator, `d (J x c) = J x (d c) ± c`.
* `push_bd`, `l1_push_le`: an equivariant map of sets sends `bd` to `bd` and does not increase `l1`.
* `abs_pairing_le`: a bounded invariant alternating cocycle bounds the norm of a class from below;
  for a hyperbolic link this is how the volume of ideal tetrahedra enters.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.OrbitChains

open GromovNorm Finsupp

variable (R : Type) [CommRing R] (G : Type) [Group G] (X : Type) [MulAction G X]

/-- Chains of `n`-tuples of points. -/
abbrev C (n : ℕ) : Type := (Fin n → X) →₀ R

/-- Translates and permutations are identified, tuples with a repeated point are zero. -/
def rel (n : ℕ) : Submodule R (C R X n) := Submodule.span R
  ({c | ∃ s : Fin n → X, ¬ Function.Injective s ∧ c = single s 1} ∪
   {c | ∃ (s : Fin n → X) (g : G), c = single (g • s) 1 - single s 1} ∪
   {c | ∃ (s : Fin n → X) (π : Equiv.Perm (Fin n)),
      c = single (s ∘ π) 1 - ((Equiv.Perm.sign π : ℤ) : R) • single s 1})

variable {X}

/-- The boundary of a tuple: the alternating sum of the tuples with one point left out. -/
def dS {n : ℕ} (s : Fin (n + 1) → X) : C R X n :=
  ∑ i : Fin (n + 1), (-1 : R) ^ (i : ℕ) • single (s ∘ i.succAbove) 1

variable (X)

/-- The boundary map. -/
def d (n : ℕ) : C R X (n + 1) →ₗ[R] C R X n := Finsupp.linearCombination R (dS R)

/-- Relations and boundaries. -/
def bd (n : ℕ) : Submodule R (C R X n) := rel R G X n ⊔ LinearMap.range (d R X n)

variable {R G X}

@[simp] theorem d_single {n : ℕ} (s : Fin (n + 1) → X) : d R X n (single s 1) = dS R s := by
  simp [d]

theorem single_mem_rel {n : ℕ} {s : Fin n → X} (hs : ¬ Function.Injective s) :
    single s 1 ∈ rel R G X n := Submodule.subset_span (Or.inl (Or.inl ⟨s, hs, rfl⟩))

theorem smul_mem_rel {n : ℕ} (s : Fin n → X) (g : G) :
    single (g • s) 1 - single s 1 ∈ rel R G X n :=
  Submodule.subset_span (Or.inl (Or.inr ⟨s, g, rfl⟩))

theorem perm_mem_rel {n : ℕ} (s : Fin n → X) (π : Equiv.Perm (Fin n)) :
    single (s ∘ π) 1 - ((Equiv.Perm.sign π : ℤ) : R) • single s 1 ∈ rel R G X n :=
  Submodule.subset_span (Or.inr ⟨s, π, rfl⟩)

theorem rel_le_bd (n : ℕ) : rel R G X n ≤ bd R G X n := le_sup_left

theorem d_mem_bd {n : ℕ} (c : C R X (n + 1)) : d R X n c ∈ bd R G X n :=
  Submodule.mem_sup_right ⟨c, rfl⟩

/-- A linear map that respects the generators of `bd` sends `bd` into a submodule. -/
theorem bd_le_comap {n : ℕ} {V : Type*} [AddCommGroup V] [Module R V] (f : C R X n →ₗ[R] V)
    (S : Submodule R V) (h1 : ∀ s : Fin n → X, ¬ Function.Injective s → f (single s 1) ∈ S)
    (h2 : ∀ (s : Fin n → X) (g : G), f (single (g • s) 1) - f (single s 1) ∈ S)
    (h3 : ∀ (s : Fin n → X) (π : Equiv.Perm (Fin n)),
      f (single (s ∘ π) 1) - ((Equiv.Perm.sign π : ℤ) : R) • f (single s 1) ∈ S)
    (h4 : ∀ s : Fin (n + 1) → X, f (dS R s) ∈ S) : bd R G X n ≤ S.comap f := by
  refine sup_le (Submodule.span_le.2 ?_) ?_
  · rintro _ ((⟨s, hs, rfl⟩ | ⟨s, g, rfl⟩) | ⟨s, π, rfl⟩)
    · exact h1 s hs
    · simpa using h2 s g
    · simpa only [SetLike.mem_coe, Submodule.mem_comap, map_sub, map_smul] using h3 s π
  · rintro _ ⟨c, rfl⟩
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add]; exact Submodule.add_mem _ ha hb
    | single s a =>
      have : (single s a : C R X (n + 1)) = a • single s 1 := by simp
      rw [this, map_smul, d_single]
      exact Submodule.smul_mem _ a (h4 s)

/-! ### Adding a last vertex -/

/-- The tuple `s` followed by `x`. -/
abbrev sn {n : ℕ} (s : Fin n → X) (x : X) : Fin (n + 1) → X := Fin.snoc (α := fun _ => X) s x

theorem sn_succAbove {n : ℕ} (s : Fin (n + 1) → X) (x : X) (i : Fin (n + 1)) :
    sn s x ∘ (Fin.castSucc i).succAbove = sn (s ∘ i.succAbove) x := by
  funext k
  refine Fin.lastCases ?_ (fun k => ?_) k
  · simp [sn]
  · simp [sn]

theorem sn_last {n : ℕ} (s : Fin n → X) (x : X) : sn s x ∘ (Fin.last n).succAbove = s := by
  funext k; simp [sn]

variable (R) in
/-- Adding the last vertex `x`. -/
def J {n : ℕ} (x : X) : C R X n →ₗ[R] C R X (n + 1) := Finsupp.lmapDomain R R fun s => sn s x

@[simp] theorem J_single {n : ℕ} (x : X) (s : Fin n → X) (a : R) :
    J R x (single s a) = single (sn s x) a := by simp [J]

theorem dS_sn {n : ℕ} (s : Fin (n + 1) → X) (x : X) :
    dS R (sn s x) = J R x (dS R s) + (-1 : R) ^ (n + 1) • single s 1 := by
  rw [dS, Fin.sum_univ_castSucc]
  congr 1
  · rw [dS, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [sn_succAbove, map_smul, J_single]; rfl
  · rw [sn_last]; simp

/-! ### Maps -/

variable {G' : Type} [Group G'] {X' : Type} [MulAction G' X']

variable (R) in
/-- The map of chains given by a map of points. -/
def push (f : X → X') (n : ℕ) : C R X n →ₗ[R] C R X' n := Finsupp.lmapDomain R R fun s => f ∘ s

@[simp] theorem push_single (f : X → X') {n : ℕ} (s : Fin n → X) (a : R) :
    push R f n (single s a) = single (f ∘ s) a := by simp [push]

theorem push_dS (f : X → X') {n : ℕ} (s : Fin (n + 1) → X) :
    push R f n (dS R s) = dS R (f ∘ s) := by
  simp only [dS, map_sum, map_smul, push_single]; rfl

theorem push_bd (f : X → X') (φ : G → G') (hf : ∀ g x, f (g • x) = φ g • f x) {n : ℕ}
    {c : C R X n} (hc : c ∈ bd R G X n) : push R f n c ∈ bd R G' X' n := by
  refine bd_le_comap (push R f n) (bd R G' X' n) (fun s hs => ?_) (fun s g => ?_) (fun s π => ?_)
    (fun s => ?_) hc
  · rw [push_single]
    exact rel_le_bd _ (single_mem_rel fun h => hs h.of_comp)
  · have : f ∘ (g • s) = φ g • (f ∘ s) := funext fun k => hf g (s k)
    rw [push_single, push_single, this]
    exact rel_le_bd _ (smul_mem_rel _ _)
  · rw [push_single, push_single]
    exact rel_le_bd _ (perm_mem_rel (f ∘ s) π)
  · rw [push_dS, ← d_single]; exact d_mem_bd _

theorem l1_push_le [LinearOrder R] [IsStrictOrderedRing R] (f : X → X') {n : ℕ} (c : C R X n) :
    l1 (push R f n c) ≤ l1 c := l1_mapDomain_le _ c

/-- **Cocycles bound the norm from below.** Let `f` be a function on `n`-tuples that is invariant
under `G`, changes sign under odd permutations, vanishes on tuples with a repeated point and on
boundaries, and is bounded by `v`. Then its value on a chain `z` is at most `v` times the norm of any
representative of the class of `z`. -/
theorem abs_pairing_le [LinearOrder R] [IsStrictOrderedRing R] {n : ℕ} (f : (Fin n → X) → R)
    (h1 : ∀ s : Fin n → X, ¬ Function.Injective s → f s = 0) (h2 : ∀ (g : G) s, f (g • s) = f s)
    (h3 : ∀ (s : Fin n → X) (π : Equiv.Perm (Fin n)),
      f (s ∘ π) = ((Equiv.Perm.sign π : ℤ) : R) * f s)
    (h4 : ∀ s : Fin (n + 1) → X, ∑ i : Fin (n + 1), (-1 : R) ^ (i : ℕ) * f (s ∘ i.succAbove) = 0)
    {v : R} (hv : ∀ s, |f s| ≤ v) {z c : C R X n} (hc : c - z ∈ bd R G X n) :
    |Finsupp.linearCombination R f z| ≤ v * l1 c := by
  have key : bd R G X n ≤ (⊥ : Submodule R R).comap (Finsupp.linearCombination R f) := by
    refine bd_le_comap _ ⊥ (fun s hs => ?_) (fun s g => ?_) (fun s π => ?_) fun s => ?_
    · simp [h1 s hs]
    · simp [h2]
    · simp [h3]
    · simpa [dS] using h4 s
  have h := key hc
  rw [Submodule.mem_comap, Submodule.mem_bot, map_sub, sub_eq_zero] at h
  rw [← h, Finsupp.linearCombination_apply, Finsupp.sum, l1, Finsupp.sum, Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun s _ => ?_)
  rw [smul_eq_mul, abs_mul, mul_comm]
  exact mul_le_mul_of_nonneg_right (hv s) (abs_nonneg _)

end MathlibExt.OrbitChains
