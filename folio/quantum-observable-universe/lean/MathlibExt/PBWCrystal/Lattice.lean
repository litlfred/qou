import Mathlib.Algebra.Module.Submodule.Pointwise
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.RingTheory.Nakayama
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# Lattices at `q = 0` and congruence of bases

`K` is a commutative ring, `q` a unit of `K`, and `S` a subring of `K` containing `q` in which
every element of `1 + qS` is invertible (`AtZero`): `q` lies in the Jacobson radical of `S`. The model
cases are the rational functions regular at `q = 0` inside `ℚ(q)`, and `R⟦q⟧` inside `R((q))` for any
commutative ring `R`.

`U` is a `K`-module, `B : ι → U` a family and `wt : ι → W` a weight with finite fibres.

* `Lh B wt μ`: the `S`-span of the `B c` of weight `μ`; `latt B`: the `S`-span of all `B c`.
* `Lead B wt θ c`: `θ = B c + q y` with `y` in the `S`-span of the `B d` of the weight of `c`.
* `Lh_eq_of_lead`: if every `B c` is the leading term of some `θ c`, the `θ c` span the same lattice
  (Nakayama).
* `compare`: let `B'` be a second family, and suppose that for every `c` there is one element with leading
  term `B c` for the first family and `B' (M c)` for the second, `M` onto. Then both families span the
  same lattice, and `B c ≡ B' (M c)` modulo `q`.
* `lead_injective`: if `B` is independent, its elements are distinct modulo `q`.
-/

namespace QuantumWeight.PBWCrystal

open Submodule

variable {K : Type*} [CommRing K]

/-- `q` lies in `S`, and `1 + qS` consists of units of `S`. -/
structure AtZero (S : Subring K) (q : Kˣ) : Prop where
  mem : (q : K) ∈ S
  inv : ∀ a ∈ S, ∃ b ∈ S, (1 + (q : K) * a) * b = 1

variable {S : Subring K} {q : Kˣ} {U : Type*} [AddCommGroup U] [Module K U]
  {ι W : Type*}

/-- The `S`-span of the `B c` of weight `μ`. -/
def Lh (S : Subring K) (B : ι → U) (wt : ι → W) (μ : W) : Submodule S U :=
  span S (B '' {c | wt c = μ})

/-- The `S`-span of all `B c`. -/
def latt (S : Subring K) (B : ι → U) : Submodule S U := span S (Set.range B)

/-- `x ≡ y` modulo `q L`. -/
def Cong (q : Kˣ) (L : Submodule S U) (x y : U) : Prop := ∃ z ∈ L, x = y + (q : K) • z

/-- `B c` is the leading term of `θ` at `q = 0`. -/
def Lead (S : Subring K) (q : Kˣ) (B : ι → U) (wt : ι → W) (θ : U) (c : ι) : Prop :=
  Cong q (Lh S B wt (wt c)) θ (B c)

theorem smul_mem' (L : Submodule S U) {a : K} (ha : a ∈ S) {x : U} (hx : x ∈ L) : a • x ∈ L :=
  L.smul_mem (⟨a, ha⟩ : S) hx

namespace Cong

variable {L : Submodule S U} {x y z : U}

theorem refl (L : Submodule S U) (x : U) : Cong q L x x := ⟨0, L.zero_mem, by simp⟩

theorem symm (h : Cong q L x y) : Cong q L y x := by
  obtain ⟨z, hz, rfl⟩ := h
  exact ⟨-z, L.neg_mem hz, by module⟩

theorem trans (h : Cong q L x y) (h' : Cong q L y z) : Cong q L x z := by
  obtain ⟨u, hu, rfl⟩ := h
  obtain ⟨v, hv, rfl⟩ := h'
  exact ⟨v + u, L.add_mem hv hu, by module⟩

theorem mono {L' : Submodule S U} (hL : L ≤ L') (h : Cong q L x y) : Cong q L' x y := by
  obtain ⟨u, hu, rfl⟩ := h
  exact ⟨u, hL hu, rfl⟩

theorem mem (hS : AtZero S q) (h : Cong q L x y) (hy : y ∈ L) : x ∈ L := by
  obtain ⟨u, hu, rfl⟩ := h
  exact L.add_mem hy (smul_mem' L hS.mem hu)

/-- A `K`-linear map that sends `L` to `L'` respects congruence. -/
theorem map {U' : Type*} [AddCommGroup U'] [Module K U'] {L' : Submodule S U'} (T : U →ₗ[K] U')
    (hT : ∀ u ∈ L, T u ∈ L') (h : Cong q L x y) : Cong q L' (T x) (T y) := by
  obtain ⟨u, hu, rfl⟩ := h
  exact ⟨T u, hT u hu, by simp⟩

end Cong

/-- A `K`-linear map sends an `S`-span into a submodule when it does so on generators. -/
theorem map_span {U' : Type*} [AddCommGroup U'] [Module K U'] {s : Set U} {L' : Submodule S U'}
    (T : U →ₗ[K] U') (h : ∀ x ∈ s, T x ∈ L') : ∀ u ∈ span S s, T u ∈ L' := by
  intro u hu
  induction hu using Submodule.span_induction with
  | mem x hx => exact h x hx
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact L'.add_mem hx hy
  | smul a x _ hx =>
    have : T (a • x) = (a : K) • T x := T.map_smul (a : K) x
    rw [this]; exact smul_mem' L' a.2 hx

variable {B : ι → U} {wt : ι → W}

theorem B_mem_Lh (S : Subring K) (B : ι → U) (wt : ι → W) (c : ι) : B c ∈ Lh S B wt (wt c) :=
  subset_span ⟨c, rfl, rfl⟩

theorem Lh_le_latt (μ : W) : Lh S B wt μ ≤ latt S B :=
  span_mono (Set.image_subset_range _ _)

theorem B_mem_latt (S : Subring K) (B : ι → U) (c : ι) : B c ∈ latt S B := subset_span ⟨c, rfl⟩

theorem latt_le {L : Submodule S U} (h : ∀ c, B c ∈ L) : latt S B ≤ L := by
  rw [latt, span_le]; rintro _ ⟨c, rfl⟩; exact h c

/-- **Shift.** A `K`-linear map `T` that shifts leading terms of basis vectors shifts all leading
terms. -/
theorem Lead.shift (hS : AtZero S q) (T : U →ₗ[K] U) (s : ι → ι) {θ : U} {c : ι}
    (hs : ∀ d, wt d = wt c → wt (s d) = wt (s c))
    (hT : ∀ d, wt d = wt c → Lead S q B wt (T (B d)) (s d)) (h : Lead S q B wt θ c) :
    Lead S q B wt (T θ) (s c) := by
  refine Cong.trans (Cong.map (L' := Lh S B wt (wt (s c))) T ?_ h) (hT c rfl)
  refine map_span T ?_
  rintro _ ⟨d, hd, rfl⟩
  have h1 := hT d hd
  rw [Lead, hs d hd] at h1
  refine h1.mem hS ?_
  rw [← hs d hd]; exact B_mem_Lh S B wt _

/-- **Nakayama.** If `B c` is the leading term of `θ c` for every `c`, the `θ c` of weight `μ` span
the lattice of weight `μ`. -/
theorem Lh_eq_of_lead (hS : AtZero S q) (hfin : ∀ μ, {c | wt c = μ}.Finite) {θ : ι → U}
    (h : ∀ c, Lead S q B wt (θ c) c) (μ : W) : Lh S θ wt μ = Lh S B wt μ := by
  have hle : Lh S θ wt μ ≤ Lh S B wt μ := by
    rw [Lh, span_le]
    rintro _ ⟨c, hc, rfl⟩
    have := h c
    rw [Set.mem_setOf_eq] at hc
    rw [Lead, hc] at this
    exact this.mem hS (hc ▸ B_mem_Lh S B wt c)
  refine le_antisymm hle ?_
  let Q : S := ⟨q, hS.mem⟩
  have hJ : Ideal.span {Q} ≤ (⊥ : Ideal S).jacobson := by
    rw [Ideal.span_singleton_le_iff_mem, Ideal.mem_jacobson_bot]
    intro y
    obtain ⟨b, hb, h1⟩ := hS.inv y y.2
    refine isUnit_of_mul_eq_one _ ⟨b, hb⟩ (Subtype.ext ?_)
    simp only [Q, Subring.coe_mul, Subring.coe_add, Subring.coe_one]
    linear_combination h1
  refine le_of_le_smul_of_le_jacobson_bot (fg_span ((hfin μ).image B)) hJ ?_
  rw [Lh, span_le]
  rintro _ ⟨c, hc, rfl⟩
  rw [Set.mem_setOf_eq] at hc
  obtain ⟨z, hz, h1⟩ := h c
  rw [hc] at hz
  have : B c = θ c + Q • (-z) := by
    have h2 : Q • (-z) = (q : K) • (-z) := rfl
    rw [h2, h1]; module
  rw [this]
  exact add_mem (mem_sup_left (subset_span ⟨c, hc, rfl⟩))
    (mem_sup_right (smul_mem_smul (Ideal.mem_span_singleton_self Q) (neg_mem hz)))

/-- **Comparison of two families.** If for every `c` one element has leading term `B c` for the first
family and `B' (M c)` for the second, and `M` is onto and keeps the weight, then both families span the
same lattice in every weight, and `B c ≡ B' (M c)` modulo `q`. -/
theorem compare (hS : AtZero S q) (hfin : ∀ μ, {c | wt c = μ}.Finite) {B' : ι → U} {M : ι → ι}
    (hM : Function.Surjective M) (hwt : ∀ c, wt (M c) = wt c)
    (h : ∀ c, ∃ θ, Lead S q B wt θ c ∧ Lead S q B' wt θ (M c)) :
    (∀ μ, Lh S B' wt μ = Lh S B wt μ) ∧ ∀ c, Lead S q B wt (B' (M c)) c := by
  choose θ h1 h2 using h
  have e1 := Lh_eq_of_lead hS hfin h1
  have e2 : ∀ μ, Lh S B' wt μ = Lh S B wt μ := by
    intro μ
    obtain ⟨N, hN⟩ := hM.hasRightInverse
    have h3 : ∀ c, Lead S q B' wt (θ (N c)) c := fun c => by simpa only [hN c] using h2 (N c)
    refine le_antisymm ?_ ?_
    · rw [← Lh_eq_of_lead hS hfin h3 μ, ← e1 μ]
      refine span_mono ?_
      rintro _ ⟨c, hc, rfl⟩
      exact ⟨N c, by rw [Set.mem_setOf_eq, ← hwt, hN c]; exact hc, rfl⟩
    · rw [← e1 μ, Lh, span_le]
      rintro _ ⟨c, hc, rfl⟩
      have h4 := h2 c
      rw [Set.mem_setOf_eq] at hc
      rw [Lead, hwt, hc] at h4
      refine h4.mem hS ?_
      rw [← hc, ← hwt]; exact B_mem_Lh S B' wt _
  refine ⟨e2, fun c => ?_⟩
  have h4 := h2 c
  rw [Lead, e2, hwt] at h4
  exact h4.symm.trans (h1 c)

theorem latt_eq_of_Lh {B' : ι → U} (h : ∀ μ, Lh S B' wt μ = Lh S B wt μ) :
    latt S B' = latt S B :=
  le_antisymm (latt_le fun c => Lh_le_latt _ (h (wt c) ▸ B_mem_Lh S B' wt c))
    (latt_le fun c => Lh_le_latt _ (h (wt c) ▸ B_mem_Lh S B wt c))

/-- Independent families stay distinct modulo `q`. -/
theorem lead_injective [Nontrivial K] (hS : AtZero S q) (hB : LinearIndependent K B) {c d : ι}
    (h : Cong q (latt S B) (B c) (B d)) : c = d := by
  classical
  by_contra hcd
  obtain ⟨z, hz, h1⟩ := h
  have key : ∀ z ∈ latt S B, ∃ f : ι →₀ K, (∀ i, f i ∈ S) ∧ Finsupp.linearCombination K B f = z := by
    intro z hz
    rw [latt, ← Finsupp.range_linearCombination] at hz
    obtain ⟨g, rfl⟩ := hz
    refine ⟨g.mapRange (fun a : S => (a : K)) rfl, fun i => by simp, ?_⟩
    rw [Finsupp.linearCombination_apply, Finsupp.linearCombination_apply,
      Finsupp.sum_mapRange_index (by simp)]
    rfl
  obtain ⟨f, hf, rfl⟩ := key z hz
  have h2 : Finsupp.linearCombination K B (Finsupp.single c 1)
      = Finsupp.linearCombination K B (Finsupp.single d 1 + (q : K) • f) := by
    simpa using h1
  have h3 := DFunLike.congr_fun (hB h2) c
  simp only [Finsupp.single_eq_same, Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul,
    Finsupp.single_apply, if_neg (Ne.symm hcd), zero_add] at h3
  obtain ⟨b, -, hb⟩ := hS.inv (-f c) (S.neg_mem (hf c))
  have : (1 + (q : K) * -f c) = 0 := by linear_combination h3
  rw [this, zero_mul] at hb
  exact zero_ne_one hb

end QuantumWeight.PBWCrystal
