/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.Orbits
import MathlibExt.Smearing.Smear

/-!
# Smearing a tuple of points into the cusps

Let `G` and `Γ` act on `Y`, each element of `Γ` acting as an element of `G`, and let `κ : Y → S` be an
equivariant map to a set of cusps (`Rounding`). An element `g` of `G` moves a tuple `v` of points of `Y`
to a tuple that rounds to the cusps `κ (g v i)`. The weight of a tuple `s` of cusps is the size of the
set of all `g` that round `v` to `s`, for an additive function on subsets of `G`, with values in any
commutative ring, that is invariant under both translations.

Tuples in which all cusps are equal are left out: their weights would be infinite, as a cusp has an
infinite stabiliser. On the other tuples the weights behave as for a cocompact group: they are
invariant under `Γ`, and the sum over one entry is the weight of the remaining points
(`Rounding.finsum_weight`). A tuple of at least two equal cusps is zero modulo the relations, so the
difference of two tuples with congruent faces gives a cycle modulo `Γ` (`Rounding.d_smear`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp MathlibExt.OrbitChains MathlibExt.Smearing

variable {G Γ S Y : Type} [Group G] [Group Γ] [MulAction G Y] [MulAction Γ Y] [MulAction Γ S]
  {R : Type} [CommRing R]

/-- An equivariant map from points to cusps, such that the sets of `g` that round a tuple to given
cusps, not all equal, have a size, and only finitely many such tuples occur up to `Γ`. -/
structure Rounding (Γ S Y : Type) [Group Γ] [MulAction G Y] [MulAction Γ Y] [MulAction Γ S]
    (M : InvariantMean G R) where
  /-- The map. -/
  κ : Y → S
  equi : ∀ (h : Γ) y, κ (h • y) = h • κ y
  cell : ∀ {n : ℕ} (v : Fin n → Y) (s : Fin n → S), NC s → M.P {g : G | ∀ i, κ (g • v i) = s i}
  fin : ∀ {n : ℕ} (v : Fin n → Y),
    {x : Tup Γ S n | ∃ g : G, NC (fun i => κ (g • v i)) ∧ x = otup Γ fun i => κ (g • v i)}.Finite
  lift : ∀ h : Γ, ∃ g : G, ∀ y : Y, g • y = h • y
  free : Free2 Γ S

namespace Rounding

variable {M : InvariantMean G R} (K : Rounding Γ S Y M) {n : ℕ}

/-- The elements that round `v` to `s`. -/
def cells (v : Fin n → Y) (s : Fin n → S) : Set G := {g | ∀ i, K.κ (g • v i) = s i}

theorem P_cells (v : Fin n → Y) {s : Fin n → S} (h : NC s) : M.P (K.cells v s) := K.cell v s h

/-- The weight of a tuple of cusps, zero if they are all equal. -/
def weight (v : Fin n → Y) (s : Fin n → S) : R := M.m {g | NC s ∧ g ∈ K.cells v s}

theorem weight_eq {v : Fin n → Y} {s : Fin n → S} (h : NC s) : K.weight v s = M.m (K.cells v s) := by
  simp [weight, h]

theorem weight_eq_zero {v : Fin n → Y} {s : Fin n → S} (h : ¬ NC s) : K.weight v s = 0 := by
  simp [weight, h, M.m_empty]

theorem weight_smul (v : Fin n → Y) (h : Γ) (s : Fin n → S) : K.weight v (h • s) = K.weight v s := by
  by_cases hs : NC s
  · obtain ⟨g₀, hg₀⟩ := K.lift h⁻¹
    rw [K.weight_eq hs, K.weight_eq (hs.smul h), ← M.left g₀ (K.P_cells v hs)]
    congr 1
    ext g
    simp only [cells, Set.mem_setOf_eq, Set.mem_preimage, mul_smul, hg₀, K.equi,
      Pi.smul_apply, inv_smul_eq_iff]
  · rw [K.weight_eq_zero hs, K.weight_eq_zero fun h' => hs ((nc_smul_iff h).1 h')]

theorem weight_congr {v v' : Fin n → Y} {g₀ : G} (h : ∀ i, g₀ • v i = v' i) :
    K.weight v' = K.weight v := by
  funext s
  by_cases hs : NC s
  · rw [K.weight_eq hs, K.weight_eq hs, ← M.right g₀ (K.P_cells v hs)]
    congr 1
    ext g
    simp only [cells, Set.mem_setOf_eq, Set.mem_preimage, mul_smul, h]
  · rw [K.weight_eq_zero hs, K.weight_eq_zero hs]

theorem exists_of_weight_ne_zero {v : Fin n → Y} {s : Fin n → S} (h : K.weight v s ≠ 0) :
    NC s ∧ ∃ g : G, ∀ i, K.κ (g • v i) = s i := by
  have hs : NC s := by_contra fun hs => h (K.weight_eq_zero hs)
  refine ⟨hs, by_contra fun hn => h ?_⟩
  have : K.cells v s = ∅ := Set.eq_empty_iff_forall_notMem.2 fun g hg => hn ⟨g, hg⟩
  rw [K.weight_eq hs, this, M.m_empty]

/-- **The weights, as a finitely supported function on the orbits of tuples of cusps.** -/
def coeff (v : Fin n → Y) : Tup Γ S n →₀ R :=
  Finsupp.ofSupportFinite (Quotient.lift (K.weight v) (by
    rintro _ _ ⟨h, rfl⟩; exact K.weight_smul v h _)) <| by
    refine (K.fin v).subset fun x hx => ?_
    obtain ⟨s, rfl⟩ := Quotient.mk''_surjective x
    obtain ⟨hs, g, hg⟩ := K.exists_of_weight_ne_zero (show K.weight v s ≠ 0 from hx)
    have e : (fun i => K.κ (g • v i)) = s := funext hg
    exact ⟨g, e.symm ▸ hs, congrArg (otup Γ) e.symm⟩

@[simp] theorem coeff_otup (v : Fin n → Y) (s : Fin n → S) : K.coeff v (otup Γ s) = K.weight v s := rfl

theorem coeff_congr {v v' : Fin n → Y} {g₀ : G} (h : ∀ i, g₀ • v i = v' i) :
    K.coeff v' = K.coeff v := by
  ext x
  obtain ⟨s, rfl⟩ := Quotient.mk''_surjective x
  exact congrFun (K.weight_congr h) s

/-- **Summing the weights over one entry gives the weights of the remaining points.** -/
theorem finsum_weight (v : Fin (n + 1) → Y) (i : Fin (n + 1)) {η : Fin n → S} (h : NC η) :
    ∑ᶠ a : S, K.weight v (ins i a η) = K.weight (v ∘ i.succAbove) η := by
  have hnc : ∀ a, NC (ins i a η) := fun a =>
    NC.of_comp (f := i.succAbove) (by rw [ins_comp]; exact h)
  let A : S → Set G := fun a => K.cells v (ins i a η)
  have hmem : ∀ a g, g ∈ A a ↔ K.κ (g • v i) = a ∧ g ∈ K.cells (v ∘ i.succAbove) η := by
    intro a g
    simp only [A, cells, Set.mem_setOf_eq, Fin.forall_iff_succAbove i, ins, Fin.insertNth_apply_same,
      Fin.insertNth_apply_succAbove, Function.comp_apply]
  have hfin : {a | (A a).Nonempty}.Finite := by
    refine ((K.fin v).preimage (K.free.ins_injective i h).injOn).subset ?_
    rintro a ⟨g, hg⟩
    have e : (fun j => K.κ (g • v j)) = ins i a η := funext hg
    exact ⟨g, e.symm ▸ hnc a, congrArg (otup Γ) e.symm⟩
  have hsupp : (Function.support fun a => K.weight v (ins i a η)) ⊆ hfin.toFinset := fun a ha => by
    obtain ⟨-, g, hg⟩ := K.exists_of_weight_ne_zero ha
    exact hfin.mem_toFinset.2 ⟨g, hg⟩
  rw [finsum_eq_sum_of_support_subset _ hsupp]
  have hU : K.cells (v ∘ i.succAbove) η = ⋃ a ∈ hfin.toFinset, A a := by
    ext g
    simp only [Set.mem_iUnion, Set.Finite.mem_toFinset, Set.mem_setOf_eq, exists_prop]
    constructor
    · intro hg
      have := (hmem _ g).2 ⟨rfl, hg⟩
      exact ⟨_, ⟨g, this⟩, this⟩
    · rintro ⟨a, -, hg⟩
      exact ((hmem a g).1 hg).2
  rw [K.weight_eq h, hU, Finset.sum_congr rfl fun a _ => K.weight_eq (v := v) (hnc a)]
  rcases hfin.toFinset.eq_empty_or_nonempty with he | hne
  · simp [he, M.m_empty]
  · refine (M.biUnion _ A hne (fun a _ => K.cell _ _ (hnc a)) fun a _ b _ hab => ?_).2.symm
    rw [Set.disjoint_left]
    exact fun g hg hg' => hab (((hmem a g).1 hg).1.symm.trans ((hmem b g).1 hg').1)

/-- The smeared chain of two tuples: the weights of `v` minus those of `v'`. -/
def smear (v v' : Fin n → Y) : C R S n := sec R Γ S n (K.coeff v - K.coeff v')

/-- **If the faces of `v` and `v'` are congruent, the smeared chain is a cycle modulo `Γ`.** -/
theorem d_smear {v v' : Fin (n + 3) → Y}
    (h : ∀ i : Fin (n + 3), ∃ g₀ : G, ∀ j, g₀ • v (i.succAbove j) = v' (i.succAbove j)) :
    d R S (n + 2) (K.smear v v') ∈ rel R Γ S (n + 2) := by
  have key : ∀ v : Fin (n + 3) → Y, d R S (n + 2) (sec R Γ S (n + 3) (K.coeff v)) -
      ∑ i : Fin (n + 3), (-1 : R) ^ (i : ℕ) • sec R Γ S (n + 2) (K.coeff (v ∘ i.succAbove)) ∈
        rel R Γ S (n + 2) := fun v =>
    d_sec K.free _ (fun i => K.coeff (v ∘ i.succAbove)) fun i η hη => by
      simpa only [coeff_otup] using K.finsum_weight v i hη
  have e : ∀ i : Fin (n + 3), K.coeff (v' ∘ i.succAbove) = K.coeff (v ∘ i.succAbove) := fun i => by
    obtain ⟨g₀, hg⟩ := h i
    exact K.coeff_congr (v := v ∘ i.succAbove) (v' := v' ∘ i.succAbove) hg
  have h1 := Submodule.sub_mem _ (key v) (key v')
  simp only [e] at h1
  rw [smear, map_sub, map_sub]
  simpa using h1

/-- **Permuting the points permutes the weights.** -/
theorem weight_perm (v : Fin n → Y) (σ : Equiv.Perm (Fin n)) (s : Fin n → S) :
    K.weight (v ∘ σ) (s ∘ σ) = K.weight v s := by
  have h : NC (s ∘ σ) ↔ NC s := ⟨NC.of_comp, fun h => NC.of_comp (f := σ.symm) (by
    rwa [Function.comp_assoc, σ.self_comp_symm])⟩
  rw [weight, weight]
  congr 1
  ext g
  simp only [Set.mem_setOf_eq, h, cells, Function.comp_apply]
  exact and_congr_right fun _ => ⟨fun H i => by simpa using H (σ.symm i), fun H i => H _⟩

end Rounding

end MathlibExt.CuspChains
