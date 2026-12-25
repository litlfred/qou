/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Determinant
import Mathlib.RingTheory.Ideal.Maps
import Mathlib.Tactic.NoncommRing

/-!
# Traceless endomorphisms: submodules stable under conjugation are ideals

Let `V` be a module over a commutative ring `R` with a finite basis `b : ι → V`, and let
`unit b i j` be the endomorphism `b j ↦ b i`, zero on the other basis vectors. Assume that the
rank `n = card ι` is a unit of `R`.

* `stable_eq` : a submodule `N` of the traceless endomorphisms that is stable under conjugation by
  the elements `1 ± unit b i j` (`i ≠ j`) is `I • ⊤ ⊓ ker tr` for an ideal `I` of `R`. So the
  stable submodules of the traceless part are exactly the ones that come from ideals.
* `eq_bot_or_eq_of_isField` : when `R` is a field, the traceless part is irreducible.
* `special_stable_iff`, `special_irreducible` : the same without a basis, for a finite free module
  and conjugation by the automorphisms of determinant one, with the converse.

Every hypothesis is used. If `n` is not a unit, the scalars `r • 1` with `n r = 0` are a stable
submodule of the traceless part that is not of this form.

Ref: [fulton-harris1991] §12 and §13 (the adjoint representation of `sl₃`, over `ℂ`).
-/

set_option autoImplicit false

open Module

namespace MathlibExt.Adjoint

variable {R V ι : Type*} [CommRing R] [AddCommGroup V] [Module R V]
  (b : Basis ι R V)

/-- The endomorphism `b j ↦ b i`, zero on the other basis vectors. -/
noncomputable def unit (i j : ι) : End R V := (b.coord j).smulRight (b i)

/-- The coordinates of an endomorphism: `x (b j) = ∑ i, coord x i j • b i`. -/
noncomputable def coord (x : End R V) (i j : ι) : R := b.repr (x (b j)) i

theorem unit_apply (i j : ι) (v : V) : unit b i j v = b.repr v j • b i := rfl

section Dec

variable [DecidableEq ι]

@[simp] theorem coord_unit (i j k l : ι) :
    coord b (unit b i j) k l = if k = i ∧ l = j then 1 else 0 := by
  simp only [coord, unit_apply, Basis.repr_self, map_smul, Finsupp.smul_apply, smul_eq_mul,
    Finsupp.single_apply]
  simp only [eq_comm (a := i)]
  by_cases h1 : l = j <;> by_cases h2 : k = i <;> simp [h1, h2]

omit [DecidableEq ι] in
@[simp] theorem coord_add (x y : End R V) (i j : ι) :
    coord b (x + y) i j = coord b x i j + coord b y i j := by simp [coord]

omit [DecidableEq ι] in
@[simp] theorem coord_sub (x y : End R V) (i j : ι) :
    coord b (x - y) i j = coord b x i j - coord b y i j := by simp [coord]

omit [DecidableEq ι] in
@[simp] theorem coord_neg (x : End R V) (i j : ι) : coord b (-x) i j = -coord b x i j := by
  simp [coord]

omit [DecidableEq ι] in
@[simp] theorem coord_smul (r : R) (x : End R V) (i j : ι) :
    coord b (r • x) i j = r * coord b x i j := by simp [coord]

omit [DecidableEq ι] in
theorem coord_sum {κ : Type*} (s : Finset κ) (f : κ → End R V) (i j : ι) :
    coord b (∑ k ∈ s, f k) i j = ∑ k ∈ s, coord b (f k) i j := by
  simp [coord, Finsupp.finset_sum_apply]

@[simp] theorem coord_one (i j : ι) : coord b (1 : End R V) i j = if i = j then 1 else 0 := by
  simp [coord, Finsupp.single_apply, eq_comm]

omit [DecidableEq ι] in
theorem coord_ext {x y : End R V} (h : ∀ i j, coord b x i j = coord b y i j) : x = y :=
  b.ext fun j => b.repr.injective (Finsupp.ext fun i => h i j)

theorem unit_mul_unit (i j k l : ι) :
    unit b i j * unit b k l = if j = k then unit b i l else 0 := by
  refine LinearMap.ext fun v => ?_
  by_cases h : j = k
  · subst h; simp [unit_apply]
  · simp [unit_apply, h]

@[simp] theorem unit_mul_same (i j l : ι) : unit b i j * unit b j l = unit b i l := by
  simp [unit_mul_unit]

theorem unit_mul_ne (i l : ι) {j k : ι} (h : j ≠ k) : unit b i j * unit b k l = 0 := by
  simp [unit_mul_unit, h]

omit [DecidableEq ι] in
theorem unit_mul_mul_unit (x : End R V) (i j k l : ι) :
    unit b i j * x * unit b k l = coord b x j k • unit b i l := by
  refine LinearMap.ext fun v => ?_
  simp [unit_apply, coord, smul_smul, mul_comm]

theorem coord_unit_mul (x : End R V) (i j k l : ι) :
    coord b (unit b i j * x) k l = if k = i then coord b x j l else 0 := by
  simp only [coord, Module.End.mul_apply, unit_apply, map_smul, Finsupp.smul_apply, smul_eq_mul,
    Basis.repr_self, Finsupp.single_apply]
  simp only [eq_comm (a := i)]
  by_cases h : k = i <;> simp [h]

theorem coord_mul_unit (x : End R V) (i j k l : ι) :
    coord b (x * unit b i j) k l = if l = j then coord b x k i else 0 := by
  simp only [coord, Module.End.mul_apply, unit_apply, map_smul, Finsupp.smul_apply, smul_eq_mul,
    Basis.repr_self, Finsupp.single_apply]
  by_cases h : l = j <;> simp [h]

variable [Fintype ι]

theorem eq_sum_unit (x : End R V) : x = ∑ i, ∑ j, coord b x i j • unit b i j := by
  refine coord_ext b fun k l => ?_
  simp only [coord_sum, coord_smul, coord_unit]
  rw [Finset.sum_eq_single k, Finset.sum_eq_single l]
  · simp
  · intro j _ hj; simp [Ne.symm hj]
  · simp
  · intro i _ hi; simp [Ne.symm hi]
  · simp

theorem trace_unit (i j : ι) :
    LinearMap.trace R V (unit b i j) = if i = j then 1 else 0 := by
  have : unit b i j = dualTensorHom R V V (b.coord j ⊗ₜ[R] b i) := by
    ext; simp [unit_apply, dualTensorHom_apply]
  have := Module.Finite.of_basis b
  have := Module.Free.of_basis b
  rw [‹unit b i j = _›, LinearMap.trace_eq_contract_apply]
  simp [Finsupp.single_apply]

theorem trace_eq_sum (x : End R V) : LinearMap.trace R V x = ∑ i, coord b x i i := by
  conv_lhs => rw [eq_sum_unit b x]
  simp [trace_unit]

/-- `x ∈ I • ⊤` when the coordinates of `x` lie in `I`. -/
theorem mem_smul_top_iff (I : Ideal R) (x : End R V) :
    x ∈ I • (⊤ : Submodule R (End R V)) ↔ ∀ i j, coord b x i j ∈ I := by
  constructor
  · intro hx i j
    refine Submodule.smul_induction_on hx (fun r hr y _ => ?_) fun y z hy hz => ?_
    · rw [coord_smul]; exact I.mul_mem_right _ hr
    · rw [coord_add]; exact I.add_mem hy hz
  · intro h
    rw [eq_sum_unit b x]
    exact Submodule.sum_mem _ fun i _ => Submodule.sum_mem _ fun j _ =>
      Submodule.smul_mem_smul (h i j) trivial

/-- An element `x` of trace zero with coordinates in an ideal `I` is in `N` as soon as `N` contains
`a • unit i j` and `a • (unit i i - unit j j)` for `a ∈ I` and `i ≠ j`. -/
theorem mem_of_coord_mem (N : Submodule R (End R V)) (I : Ideal R)
    (h1 : ∀ a ∈ I, ∀ i j, i ≠ j → a • unit b i j ∈ N)
    (h2 : ∀ a ∈ I, ∀ i j, i ≠ j → a • (unit b i i - unit b j j) ∈ N)
    (x : End R V) (hx : ∀ i j, coord b x i j ∈ I) (ht : LinearMap.trace R V x = 0) : x ∈ N := by
  by_cases hι : Nonempty ι
  swap
  · have : x = 0 := coord_ext b fun i => (hι ⟨i⟩).elim
    rw [this]; exact N.zero_mem
  obtain ⟨o⟩ := hι
  have e : x = ∑ i, ∑ j, coord b x i j • (unit b i j - if i = j then unit b o o else 0) := by
    simp only [smul_sub, Finset.sum_sub_distrib]
    rw [← eq_sum_unit b x]
    have : ∑ i, ∑ j, coord b x i j • (if i = j then unit b o o else 0)
        = (∑ i, coord b x i i) • unit b o o := by
      rw [Finset.sum_smul]
      exact Finset.sum_congr rfl fun i _ => by simp
    rw [this, ← trace_eq_sum, ht, zero_smul, sub_zero]
  rw [e]
  refine Submodule.sum_mem _ fun i _ => Submodule.sum_mem _ fun j _ => ?_
  by_cases hij : i = j
  · subst hij
    by_cases hio : i = o
    · subst hio; simp
    · simpa using h2 _ (hx i i) i o hio
  · simpa [hij] using h1 _ (hx i j) i j hij

section Stable

variable (N : Submodule R (End R V))

/-- `N` is stable under conjugation by the elementary automorphisms `1 ± unit i j`, `i ≠ j`
(`1 - unit i j` is the inverse of `1 + unit i j`). -/
def Stable : Prop := ∀ i j, i ≠ j → ∀ x ∈ N,
  (1 + unit b i j) * x * (1 - unit b i j) ∈ N ∧ (1 - unit b i j) * x * (1 + unit b i j) ∈ N

variable {N} {b}

theorem Stable.step (h : Stable b N) {i j : ι} (hij : i ≠ j) {x : End R V} (hx : x ∈ N) :
    unit b i j * x - x * unit b i j - coord b x j i • unit b i j ∈ N := by
  have := N.sub_mem (h i j hij x hx).1 hx
  rw [← unit_mul_mul_unit]
  convert this using 1
  noncomm_ring

theorem Stable.step' (h : Stable b N) {i j : ι} (hij : i ≠ j) {x : End R V} (hx : x ∈ N) :
    x * unit b i j - unit b i j * x - coord b x j i • unit b i j ∈ N := by
  have := N.sub_mem (h i j hij x hx).2 hx
  rw [← unit_mul_mul_unit]
  convert this using 1
  noncomm_ring

theorem Stable.two_smul (h : Stable b N) {i j : ι} (hij : i ≠ j) {x : End R V} (hx : x ∈ N) :
    (2 : R) • coord b x j i • unit b i j ∈ N := by
  have := N.neg_mem (N.add_mem (h.step hij hx) (h.step' hij hx))
  convert this using 1
  rw [_root_.two_smul]; abel

/-- `x_{ji} (E_{ij'}) + x_{j'i} E_{ij} ∈ N`: the cross term of two commuting unipotents. -/
theorem Stable.cross (h : Stable b N) {i j k : ι} (hij : i ≠ j) (hik : i ≠ k)
    {x : End R V} (hx : x ∈ N) :
    coord b x j i • unit b i k + coord b x k i • unit b i j ∈ N := by
  have h1 := h.step hij (h.step hik hx)
  have e1 := unit_mul_ne b i k (Ne.symm hij)
  have e2 := unit_mul_ne b i j (Ne.symm hik)
  have e3 := unit_mul_mul_unit b x i j i k
  have e4 := unit_mul_mul_unit b x i k i j
  have c0 : coord b (unit b i k * x - x * unit b i k - coord b x k i • unit b i k) j i = 0 := by
    simp [coord_unit_mul, coord_mul_unit, Ne.symm hij, hik]
  rw [c0, zero_smul, sub_zero] at h1
  have := N.neg_mem h1
  convert this using 1
  rw [← e3, ← e4]
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, ← mul_assoc, e1, e2]
  rw [mul_assoc x, e2]
  simp only [smul_zero, zero_mul, mul_zero]
  abel

/-- The main step: `x_{ji} E_{ij} ∈ N` for `x ∈ N` and `i ≠ j`. -/
theorem Stable.coord_smul_unit (h : Stable b N)
    (h2 : IsUnit (2 : R) ∨ ∀ i j : ι, i ≠ j → ∃ k, k ≠ i ∧ k ≠ j)
    {i j : ι} (hij : i ≠ j) {x : End R V} (hx : x ∈ N) : coord b x j i • unit b i j ∈ N := by
  rcases h2 with h2 | h2
  · obtain ⟨u, hu⟩ := h2
    have := N.smul_mem (↑u⁻¹ : R) (h.two_smul hij hx)
    rwa [← hu, smul_smul, Units.inv_mul, one_smul] at this
  · obtain ⟨k, hki, hkj⟩ := h2 i j hij
    have hc := h.cross hij (Ne.symm hki) hx
    have := N.neg_mem (h.step hkj hc)
    convert this using 1
    simp only [coord_add, coord_smul, coord_unit, mul_add, add_mul, mul_smul_comm, smul_mul_assoc,
      unit_mul_same, unit_mul_ne b k k (Ne.symm hij), unit_mul_ne b k j (Ne.symm hij),
      unit_mul_ne b i j (Ne.symm hkj)]
    simp [Ne.symm hij]

theorem Stable.unit_left (h : Stable b N) {a : R} {i j k : ι} (hij : i ≠ j) (hki : k ≠ i)
    (hkj : k ≠ j) (hx : a • unit b i j ∈ N) : a • unit b k j ∈ N := by
  have := h.step hki hx
  simpa [unit_mul_ne b i i (Ne.symm hkj), hkj, Ne.symm hkj, hki, Ne.symm hki, hij] using this

theorem Stable.unit_right (h : Stable b N) {a : R} {i j k : ι} (hij : i ≠ j) (hki : k ≠ i)
    (hkj : k ≠ j) (hx : a • unit b i j ∈ N) : a • unit b i k ∈ N := by
  have := N.neg_mem (h.step (Ne.symm hkj) hx)
  simpa [unit_mul_ne b j j hki, hkj, Ne.symm hkj, hki, Ne.symm hki, hij] using this

theorem Stable.unit_swap (h : Stable b N)
    (h2 : IsUnit (2 : R) ∨ ∀ i j : ι, i ≠ j → ∃ k, k ≠ i ∧ k ≠ j)
    {a : R} {i j : ι} (hij : i ≠ j) (hx : a • unit b i j ∈ N) : a • unit b j i ∈ N := by
  rcases h2 with h2 | h2
  · obtain ⟨u, hu⟩ := h2
    have := N.smul_mem (↑u⁻¹ : R) (h.two_smul (Ne.symm hij) hx)
    rw [← hu, smul_smul, Units.inv_mul, one_smul] at this
    simpa using this
  · obtain ⟨k, hki, hkj⟩ := h2 i j hij
    exact h.unit_right (Ne.symm hkj) hij (Ne.symm hki)
      (h.unit_left (Ne.symm hki) (Ne.symm hij) (Ne.symm hkj) (h.unit_right hij hki hkj hx))

/-- If `N` contains one `a • unit i j` with `i ≠ j`, it contains all of them. -/
theorem Stable.unit_all (h : Stable b N)
    (h2 : IsUnit (2 : R) ∨ ∀ i j : ι, i ≠ j → ∃ k, k ≠ i ∧ k ≠ j)
    {a : R} {i j : ι} (hij : i ≠ j) (hx : a • unit b i j ∈ N) {k l : ι} (hkl : k ≠ l) :
    a • unit b k l ∈ N := by
  by_cases hkj : k = j
  · subst hkj
    have h1 := h.unit_swap h2 hij hx
    by_cases hli : l = i
    · subst hli; exact h1
    · exact h.unit_right (Ne.symm hij) (Ne.symm hkl) hli h1
  · have h1 : a • unit b k j ∈ N := by
      by_cases hki : k = i
      · subst hki; exact hx
      · exact h.unit_left hij hki hkj hx
    by_cases hlj : l = j
    · subst hlj; exact h1
    · exact h.unit_right hkj (Ne.symm hkl) hlj h1

/-- When the rank is a unit, either `2` is a unit or there is a third index. -/
theorem two_or_third (hn : IsUnit (Fintype.card ι : R)) :
    IsUnit (2 : R) ∨ ∀ i j : ι, i ≠ j → ∃ k, k ≠ i ∧ k ≠ j := by
  by_cases h : Fintype.card ι = 2
  · left; rw [h] at hn; exact_mod_cast hn
  · right
    intro i j hij
    by_contra hk
    push_neg at hk
    apply h
    have : (Finset.univ : Finset ι) = {i, j} := by
      ext k
      by_cases hki : k = i
      · simp [hki]
      · simp [hk k hki]
    rw [← Finset.card_univ, this, Finset.card_pair hij]

/-- The ideal of the `a` with `a • unit i j ∈ N` for all `i ≠ j`. -/
def offIdeal (b : Basis ι R V) (N : Submodule R (End R V)) : Ideal R where
  carrier := {a | ∀ i j, i ≠ j → a • unit b i j ∈ N}
  add_mem' ha hb i j hij := by rw [add_smul]; exact N.add_mem (ha i j hij) (hb i j hij)
  zero_mem' i j _ := by rw [zero_smul]; exact N.zero_mem
  smul_mem' r a ha i j hij := by rw [smul_eq_mul, mul_smul]; exact N.smul_mem r (ha i j hij)

/-- `a • (unit i i - unit j j) ∈ N` for `a` in the ideal. -/
theorem Stable.diag_mem (h : Stable b N) {a : R} (ha : a ∈ offIdeal b N) {i j : ι} (hij : i ≠ j) :
    a • (unit b i i - unit b j j) ∈ N := by
  have h1 := N.add_mem (h.step hij (ha j i (Ne.symm hij))) (ha i j hij)
  convert h1 using 1
  simp [smul_sub]

/-- **Submodules of the traceless endomorphisms stable under conjugation come from ideals.**
If the rank is a unit of `R`, a submodule of the traceless endomorphisms that is stable under
conjugation by `1 ± unit i j`, `i ≠ j`, is `I • ⊤ ⊓ ker tr` for an ideal `I`. -/
theorem stable_eq (h : Stable b N) (hn : IsUnit (Fintype.card ι : R))
    (hN : N ≤ LinearMap.ker (LinearMap.trace R V)) :
    N = offIdeal b N • (⊤ : Submodule R (End R V)) ⊓ LinearMap.ker (LinearMap.trace R V) := by
  have h2 := two_or_third hn
  have off : ∀ x ∈ N, ∀ i j, i ≠ j → coord b x i j ∈ offIdeal b N := fun x hx i j hij k l hkl =>
    h.unit_all h2 (Ne.symm hij) (h.coord_smul_unit h2 (Ne.symm hij) hx) hkl
  refine le_antisymm (fun x hx => ⟨(mem_smul_top_iff b _ x).2 fun i j => ?_, hN hx⟩) fun x hx =>
    mem_of_coord_mem b N (offIdeal b N) (fun a ha => ha) (fun a ha i j hij => h.diag_mem ha hij) x
      ((mem_smul_top_iff b _ x).1 hx.1) hx.2
  by_cases hij : i = j
  swap
  · exact off x hx i j hij
  subst hij
  have hd : ∀ j, coord b x i i - coord b x j j ∈ offIdeal b N := fun j => by
    by_cases hji : j = i
    · subst hji; simp
    · have h1 := off _ (h.step hji hx) j i hji
      have h3 := off x hx i j (Ne.symm hji)
      have := (offIdeal b N).add_mem h1 h3
      simpa [coord_unit_mul, coord_mul_unit] using this
  have hs := (offIdeal b N).sum_mem (t := Finset.univ) fun j _ => hd j
  have ht : LinearMap.trace R V x = 0 := hN hx
  rw [Finset.sum_sub_distrib, ← trace_eq_sum, ht, sub_zero, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul] at hs
  exact (Ideal.unit_mul_mem_iff_mem _ hn).1 hs

/-- **The traceless part is irreducible over a field** in which the rank is not zero: a stable
submodule of it is zero or everything. -/
theorem eq_bot_or_eq_of_isField (hR : IsField R) (h : Stable b N)
    (hn : (Fintype.card ι : R) ≠ 0) (hN : N ≤ LinearMap.ker (LinearMap.trace R V)) :
    N = ⊥ ∨ N = LinearMap.ker (LinearMap.trace R V) := by
  letI := hR.toField
  have e := stable_eq h (Ne.isUnit hn) hN
  rcases Ideal.eq_bot_or_top (offIdeal b N) with hI | hI
  · left; rw [e, hI]; simp
  · right; rw [e, hI]; simp

omit [Fintype ι] in
/-- `1 + unit i j` and `1 - unit i j` are inverse to each other for `i ≠ j`. -/
theorem one_add_mul_one_sub {i j : ι} (hij : i ≠ j) :
    (1 + unit b i j) * (1 - unit b i j) = 1 ∧ (1 - unit b i j) * (1 + unit b i j) = 1 := by
  have := unit_mul_ne b i j (Ne.symm hij)
  constructor <;> simp [mul_add, add_mul, mul_sub, sub_mul, this]

/-- `1 + unit i j` has determinant one for `i ≠ j`. -/
theorem det_one_add_unit {i j : ι} (hij : i ≠ j) : LinearMap.det (1 + unit b i j) = 1 := by
  have h := b.det_comp (1 + unit b i j) b
  rw [b.det_self, mul_one] at h
  rw [← h]
  have e : (⇑(1 + unit b i j) ∘ ⇑b) = Function.update (⇑b) j (b j + (1 : R) • b i) := by
    funext k
    by_cases hk : k = j
    · subst hk; simp [unit_apply]
    · simp [unit_apply, hk]
  rw [e, AlternatingMap.map_update_add, AlternatingMap.map_update_smul,
    AlternatingMap.map_update_self _ _ (Ne.symm hij), Function.update_eq_self, b.det_self, smul_zero,
    add_zero]

/-- A submodule stable under conjugation by every automorphism of determinant one is stable. -/
theorem stable_special (h : ∀ g g' : End R V, g * g' = 1 → g' * g = 1 → LinearMap.det g = 1 →
      ∀ x ∈ N, g * x * g' ∈ N) : Stable b N := fun i j hij x hx => by
  obtain ⟨h1, h2⟩ := one_add_mul_one_sub (b := b) hij
  have hd := det_one_add_unit (b := b) hij
  refine ⟨h _ _ h1 h2 hd x hx, h _ _ h2 h1 ?_ x hx⟩
  have := congrArg LinearMap.det h1
  rwa [map_mul, hd, one_mul, map_one] at this

end Stable

end Dec

section Free

variable [Module.Free R V] [Module.Finite R V] (N : Submodule R (End R V))

/-- **Submodules of the adjoint representation of `SL(V)`.** Let `V` be a finite free module over a
commutative ring `R` whose rank is a unit of `R`. The submodules of the traceless endomorphisms
that are stable under conjugation by the automorphisms of determinant one are exactly the
`I • ⊤ ⊓ ker tr`, `I` an ideal of `R`. -/
theorem special_stable_iff (hn : IsUnit (finrank R V : R)) :
    (N ≤ LinearMap.ker (LinearMap.trace R V) ∧
      ∀ g g' : End R V, g * g' = 1 → g' * g = 1 → LinearMap.det g = 1 → ∀ x ∈ N, g * x * g' ∈ N) ↔
    ∃ I : Ideal R, N = I • (⊤ : Submodule R (End R V)) ⊓ LinearMap.ker (LinearMap.trace R V) := by
  constructor
  · rintro ⟨hN, h⟩
    rcases subsingleton_or_nontrivial R with hR | hR
    · have := Module.subsingleton R (End R V)
      exact ⟨⊥, Subsingleton.elim _ _⟩
    · rw [finrank_eq_card_chooseBasisIndex] at hn
      exact ⟨_, stable_eq (b := Free.chooseBasis R V) (stable_special h) hn hN⟩
  · rintro ⟨I, rfl⟩
    refine ⟨inf_le_right, fun g g' _ hg _ x hx => ⟨?_, ?_⟩⟩
    · refine Submodule.smul_induction_on
        (p := fun x => g * x * g' ∈ I • (⊤ : Submodule R (End R V))) hx.1
        (fun r hr y _ => ?_) fun y z hy hz => ?_
      · beta_reduce; rw [mul_smul_comm, smul_mul_assoc]; exact Submodule.smul_mem_smul hr trivial
      · beta_reduce; rw [mul_add, add_mul]; exact Submodule.add_mem _ hy hz
    · have hx2 : LinearMap.trace R V x = 0 := hx.2
      change LinearMap.trace R V (g * x * g') = 0
      rw [LinearMap.trace_mul_comm, ← mul_assoc, hg, one_mul, hx2]

/-- **The adjoint representation of `SL(V)` is irreducible** over a field in which the dimension of
`V` is not zero. -/
theorem special_irreducible (hR : IsField R) (hn : (finrank R V : R) ≠ 0)
    (hN : N ≤ LinearMap.ker (LinearMap.trace R V))
    (h : ∀ g g' : End R V, g * g' = 1 → g' * g = 1 → LinearMap.det g = 1 → ∀ x ∈ N,
      g * x * g' ∈ N) :
    N = ⊥ ∨ N = LinearMap.ker (LinearMap.trace R V) := by
  letI := hR.toField
  rw [finrank_eq_card_chooseBasisIndex] at hn
  exact eq_bot_or_eq_of_isField (b := Free.chooseBasis R V) hR (stable_special h) hn hN

/-- **The traceless endomorphisms have rank `n² - 1`**, for a finite free module of rank `n ≥ 1`
over any nonzero commutative ring. -/
theorem finrank_ker_trace [Nontrivial R] (hn : finrank R V ≠ 0) :
    finrank R (LinearMap.ker (LinearMap.trace R V)) + 1 = finrank R V ^ 2 := by
  let b := Free.chooseBasis R V
  rw [finrank_eq_card_chooseBasisIndex R V] at hn ⊢
  obtain ⟨o⟩ := Fintype.card_pos_iff.1 (Nat.pos_of_ne_zero hn)
  let φ : LinearMap.ker (LinearMap.trace R V) →ₗ[R]
      ({p : Free.ChooseBasisIndex R V × Free.ChooseBasisIndex R V // p ≠ (o, o)} → R) :=
    { toFun := fun x p => coord b x.1 p.1.1 p.1.2
      map_add' := fun x y => funext fun p => coord_add b _ _ _ _
      map_smul' := fun r x => funext fun p => coord_smul b _ _ _ _ }
  have hφ : Function.Bijective φ := by
    constructor
    · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro x hx
      have h0 : ∀ i j, (i, j) ≠ (o, o) → coord b x.1 i j = 0 := fun i j h => congrFun hx ⟨(i, j), h⟩
      have ht : LinearMap.trace R V x.1 = 0 := x.2
      rw [trace_eq_sum b, Finset.sum_eq_single o (fun i _ hi => h0 i i (by simp [hi])) (by simp)]
        at ht
      refine Subtype.ext (coord_ext b fun i j => ?_)
      have hz : coord b (0 : End R V) i j = 0 := by simp [coord]
      rw [Submodule.coe_zero, hz]
      by_cases h : (i, j) = (o, o)
      · rw [Prod.mk.injEq] at h; rw [h.1, h.2, ht]
      · exact h0 i j h
    · intro f
      let y : End R V := ∑ i, ∑ j, (if h : (i, j) ≠ (o, o) then f ⟨(i, j), h⟩ else 0) • unit b i j
      have hy : ∀ i j, coord b y i j = if h : (i, j) ≠ (o, o) then f ⟨(i, j), h⟩ else 0 := by
        intro k l
        simp only [y, coord_sum, coord_smul, coord_unit]
        rw [Finset.sum_eq_single k, Finset.sum_eq_single l]
        · simp
        · intro j _ hj; simp [Ne.symm hj]
        · simp
        · intro i _ hi; simp [Ne.symm hi]
        · simp
      refine ⟨⟨y - LinearMap.trace R V y • unit b o o, ?_⟩, funext fun p => ?_⟩
      · rw [LinearMap.mem_ker, map_sub, map_smul, trace_unit]; simp
      · obtain ⟨⟨i, j⟩, h⟩ := p
        have h' : ¬(i = o ∧ j = o) := fun e => h (by rw [e.1, e.2])
        change coord b (y - LinearMap.trace R V y • unit b o o) i j = f ⟨(i, j), h⟩
        rw [coord_sub, coord_smul, coord_unit, hy, dif_pos h, if_neg h', mul_zero, sub_zero]
  rw [(LinearEquiv.ofBijective φ hφ).finrank_eq, Module.finrank_pi, Fintype.card_subtype_compl,
    Fintype.card_subtype_eq, Fintype.card_prod, ← pow_two]
  exact Nat.sub_add_cancel (Nat.one_le_pow _ _ (Nat.pos_of_ne_zero hn))

end Free

end MathlibExt.Adjoint
