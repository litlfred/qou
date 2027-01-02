/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.Lift
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Algebra.BigOperators.Finprod

/-!
# Chains from functions on orbits of cusp tuples

Let `Γ` act on a set `S` so that only the identity fixes two different elements. A finitely supported
function on the orbits of `n`-tuples of `S` gives a chain, by one tuple from each orbit (`sec`). If the
function `c` on `(n + 1)`-tuples has, for each `i`, the sums `e i` over the entry at place `i`, for all
tuples that are not constant, then the boundary of the chain of `c` is the alternating sum of the
chains of the `e i`, up to translates and tuples with a repeated entry (`d_sec`). Constant tuples have
infinite stabilisers, and this is why they are left out. This holds over any commutative ring.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp MathlibExt.OrbitChains

variable {R : Type} [CommRing R] {Γ S : Type} [Group Γ] [MulAction Γ S]

/-- The tuple is not constant. -/
def NC {X : Type} {n : ℕ} (s : Fin n → X) : Prop := ∃ i j, s i ≠ s j

variable (Γ S) in
/-- The orbits of tuples. -/
abbrev Tup (n : ℕ) : Type := MulAction.orbitRel.Quotient Γ (Fin n → S)

variable (Γ) in
/-- The orbit of a tuple. -/
def otup {n : ℕ} (s : Fin n → S) : Tup Γ S n := Quotient.mk'' s

theorem otup_eq_iff {n : ℕ} {s t : Fin n → S} : otup Γ s = otup Γ t ↔ ∃ g : Γ, g • t = s := Quotient.eq''

theorem otup_smul {n : ℕ} (g : Γ) (s : Fin n → S) : otup Γ (g • s) = otup Γ s :=
  otup_eq_iff.2 ⟨g, rfl⟩

theorem otup_out {n : ℕ} (x : Tup Γ S n) : otup Γ x.out = x := Quotient.out_eq' x

theorem exists_out {n : ℕ} (s : Fin n → S) : ∃ g : Γ, g • s = (otup Γ s).out :=
  otup_eq_iff.1 (otup_out _)

theorem NC.smul {n : ℕ} {s : Fin n → S} (h : NC s) (g : Γ) : NC (g • s) := by
  obtain ⟨i, j, h⟩ := h
  exact ⟨i, j, fun e => h (MulAction.injective g e)⟩

theorem nc_smul_iff {n : ℕ} {s : Fin n → S} (g : Γ) : NC (g • s) ↔ NC s :=
  ⟨fun h => by simpa using h.smul g⁻¹, fun h => h.smul g⟩

theorem NC.of_comp {X : Type} {m n : ℕ} {s : Fin n → X} {f : Fin m → Fin n} (h : NC (s ∘ f)) : NC s := by
  obtain ⟨i, j, h⟩ := h; exact ⟨_, _, h⟩

variable (Γ S) in
/-- Only the identity fixes two different elements. -/
def Free2 : Prop := ∀ (g : Γ) (c c' : S), c ≠ c' → g • c = c → g • c' = c' → g = 1

theorem Free2.eq_one (hf : Free2 Γ S) {n : ℕ} {s : Fin n → S} (h : NC s) {g : Γ} (hg : g • s = s) :
    g = 1 := by
  obtain ⟨i, j, h⟩ := h
  exact hf g _ _ h (congrFun hg i) (congrFun hg j)

/-- Leaving out the `i`-th entry. -/
def oface {n : ℕ} (i : Fin (n + 1)) : Tup Γ S (n + 1) → Tup Γ S n :=
  Quotient.lift (fun s => otup Γ (s ∘ i.succAbove)) (by
    rintro _ _ ⟨g, rfl⟩; exact otup_smul g _)

@[simp] theorem oface_otup {n : ℕ} (i : Fin (n + 1)) (s : Fin (n + 1) → S) :
    oface i (otup Γ s) = otup Γ (s ∘ i.succAbove) := rfl

/-- The tuple `η` with `a` inserted at place `i`. -/
abbrev ins {n : ℕ} (i : Fin (n + 1)) (a : S) (η : Fin n → S) : Fin (n + 1) → S :=
  i.insertNth (α := fun _ => S) a η

theorem ins_comp {n : ℕ} (i : Fin (n + 1)) (a : S) (η : Fin n → S) : ins i a η ∘ i.succAbove = η :=
  funext fun k => by simp

theorem Free2.ins_injective (hf : Free2 Γ S) {n : ℕ} (i : Fin (n + 1)) {η : Fin n → S} (h : NC η) :
    Function.Injective fun a : S => otup Γ (ins i a η) := by
  intro a b hab
  obtain ⟨g, hg⟩ := otup_eq_iff.1 hab
  have h1 : g = 1 := hf.eq_one h (funext fun k => by simpa using congrFun hg (i.succAbove k))
  simpa [h1] using (congrFun hg i).symm

theorem oface_eq_iff {n : ℕ} (i : Fin (n + 1)) (η : Fin n → S) (x : Tup Γ S (n + 1)) :
    oface i x = otup Γ η ↔ ∃ a : S, otup Γ (ins i a η) = x := by
  constructor
  · obtain ⟨s, rfl⟩ := Quotient.mk''_surjective x
    intro hx
    obtain ⟨g, hg⟩ := otup_eq_iff.1 (hx : otup Γ (s ∘ i.succAbove) = otup Γ η)
    refine ⟨g⁻¹ • s i, otup_eq_iff.2 ⟨g⁻¹, funext fun j => ?_⟩⟩
    rcases Fin.eq_self_or_eq_succAbove i j with rfl | ⟨a, rfl⟩
    · simp
    · have := congrFun hg a
      simp only [Pi.smul_apply, Function.comp_apply] at this
      simp [← this]
  · rintro ⟨a, rfl⟩
    rw [oface_otup, ins_comp]

/-- **Pushing forward along a face sums over the entry left out.** -/
theorem mapDomain_oface (hf : Free2 Γ S) {n : ℕ} (i : Fin (n + 1)) (c : Tup Γ S (n + 1) →₀ R)
    {η : Fin n → S} (h : NC η) :
    mapDomain (oface i) c (otup Γ η) = ∑ᶠ a : S, c (otup Γ (ins i a η)) := by
  have hfin : ∀ c : Tup Γ S (n + 1) →₀ R, (Function.support fun a : S =>
      c (otup Γ (ins i a η))).Finite := fun c =>
    (c.hasFiniteSupport : (Function.support c).Finite).preimage (hf.ins_injective i h).injOn
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add c d hc hd =>
    simp only [mapDomain_add, Finsupp.add_apply, hc, hd]
    exact (finsum_add_distrib (hfin c) (hfin d)).symm
  | single x r =>
    rw [mapDomain_single]
    by_cases hx : oface i x = otup Γ η
    · obtain ⟨a, rfl⟩ := (oface_eq_iff i η x).1 hx
      rw [hx, single_eq_same, finsum_eq_single _ a, single_eq_same]
      exact fun b hb => single_eq_of_ne ((hf.ins_injective i h).ne hb)
    · rw [single_eq_of_ne (Ne.symm hx), finsum_eq_zero_of_forall_eq_zero]
      exact fun a => single_eq_of_ne fun h => hx ((oface_eq_iff i η x).2 ⟨a, h⟩)

variable (R Γ S) in
/-- The chain of a function on orbits. -/
def sec (n : ℕ) : (Tup Γ S n →₀ R) →ₗ[R] C R S n := lmapDomain R R Quotient.out

theorem sec_single {n : ℕ} (x : Tup Γ S n) (r : R) : sec R Γ S n (single x r) = single x.out r := by
  simp [sec]

/-- A function that is zero on the orbits of tuples that are not constant gives relations. -/
theorem sec_mem_rel {n : ℕ} {c : Tup Γ S (n + 2) →₀ R}
    (h : ∀ s : Fin (n + 2) → S, NC s → c (otup Γ s) = 0) : sec R Γ S (n + 2) c ∈ rel R Γ S (n + 2) := by
  rw [← Finsupp.sum_single c, Finsupp.sum, map_sum]
  refine Submodule.sum_mem _ fun x hx => ?_
  rw [sec_single, ← smul_single_one]
  refine Submodule.smul_mem _ _ (single_mem_rel fun hi => ?_)
  exact (Finsupp.mem_support_iff.1 hx) (by
    have := h x.out ⟨0, 1, fun e => zero_ne_one (hi e)⟩
    rwa [otup_out] at this)

/-- **The boundary is the alternating sum over the faces.** -/
theorem d_sec (hf : Free2 Γ S) {n : ℕ} (c : Tup Γ S (n + 3) →₀ R) (e : Fin (n + 3) → Tup Γ S (n + 2) →₀ R)
    (h : ∀ i (η : Fin (n + 2) → S), NC η → ∑ᶠ a : S, c (otup Γ (ins i a η)) = e i (otup Γ η)) :
    d R S (n + 2) (sec R Γ S (n + 3) c) - ∑ i : Fin (n + 3), (-1 : R) ^ (i : ℕ) • sec R Γ S (n + 2) (e i) ∈
      rel R Γ S (n + 2) := by
  have h1 : d R S (n + 2) (sec R Γ S (n + 3) c) -
      ∑ i : Fin (n + 3), (-1 : R) ^ (i : ℕ) • sec R Γ S (n + 2) (mapDomain (oface i) c) ∈
        rel R Γ S (n + 2) := by
    let f : (Tup Γ S (n + 3) →₀ R) →ₗ[R] C R S (n + 2) := d R S (n + 2) ∘ₗ sec R Γ S (n + 3) -
      ∑ i : Fin (n + 3), (-1 : R) ^ (i : ℕ) • (sec R Γ S (n + 2) ∘ₗ lmapDomain R R (oface i))
    have hs : ∀ x, f (single x 1) ∈ rel R Γ S (n + 2) := fun x => by
      have : f (single x 1) = ∑ i : Fin (n + 3), (-1 : R) ^ (i : ℕ) •
          (single (x.out ∘ i.succAbove) (1 : R) - single (oface i x).out 1) := by
        simp [f, sec_single, dS, smul_sub, Finset.sum_sub_distrib, mapDomain_single]
      rw [this]
      refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ ?_
      obtain ⟨g, hg⟩ := exists_out (Γ := Γ) (x.out ∘ i.succAbove)
      rw [← oface_otup, otup_out] at hg
      rw [← hg, ← neg_sub]
      exact Submodule.neg_mem _ (smul_mem_rel _ g)
    have : f c ∈ rel R Γ S (n + 2) := by
      rw [← Finsupp.sum_single c, Finsupp.sum, map_sum]
      refine Submodule.sum_mem _ fun x _ => ?_
      rw [← smul_single_one, map_smul]
      exact Submodule.smul_mem _ _ (hs x)
    simpa [f] using this
  have h2 : ∑ i : Fin (n + 3), (-1 : R) ^ (i : ℕ) • sec R Γ S (n + 2) (mapDomain (oface i) c) -
      ∑ i : Fin (n + 3), (-1 : R) ^ (i : ℕ) • sec R Γ S (n + 2) (e i) ∈ rel R Γ S (n + 2) := by
    rw [← Finset.sum_sub_distrib]
    refine Submodule.sum_mem _ fun i _ => ?_
    rw [← smul_sub, ← map_sub]
    refine Submodule.smul_mem _ _ (sec_mem_rel fun η hη => ?_)
    rw [Finsupp.sub_apply, mapDomain_oface hf i c hη, h i η hη, sub_self]
  simpa using Submodule.add_mem _ h1 h2

end MathlibExt.CuspChains
