import BraidKnotOctonion.ArikiKoike.StandardElements
import BraidKnotOctonion.ArikiKoike.SimpleModules
import Mathlib.LinearAlgebra.Trace

/-!
# Halverson–Ram, Theorem 2.15: the characters on the standard elements

`skewDelta q u i s t` is the scalar (2.14) of the skew shape `t / s`: the sum of the scalars (2.11) over its
standard fillings.

`halverson_ram_theorem_2_15`: the trace of a standard element on the seminormal module of `s` is the
sum, over the chains `∅ = v 0 ⊆ v 1 ⊆ … ⊆ v m = s` with as many new boxes in each step as the blocks of the
element have strands, of the product of the scalars of the steps. It holds over every commutative ring in
which the parameters are separated.

A set `v j` in a chain need not be a shape in the statement. If one is not, the term of the chain is zero,
because a step from a shape to a set that is not a shape has no standard filling
(`isLowerSet_of_mem_fillings`).
-/

set_option autoImplicit false

namespace ArikiKoike

open Polynomial

variable {ι : Type*} [DecidableEq ι] {R : Type*} [CommRing R] {q : Rˣ} {u : ι → Rˣ} {n : ℕ}

/-- **The scalar (2.14)** of the skew shape `t / s`. -/
noncomputable def skewDelta (q : Rˣ) (u : ι → Rˣ) (i : ℕ) (s t : Finset (Box ι)) : R :=
  ∑ l ∈ fillings s t, delta q u i l

/-- The words of the standard tableaux of shape `s` are the standard fillings of `s / ∅`. -/
theorem ofFn_wd_mem {s : Finset (Box ι)} (hs : s.card = n + 1) (L : Tab s n) :
    List.ofFn L.wd ∈ fillings ∅ s := by
  refine mem_fillings.2 ⟨List.nodup_ofFn.2 L.std.inj, ?_, (good_iff _ _).2 fun k hk => ?_⟩
  · rw [Finset.sdiff_empty]
    conv_rhs => rw [← L.shape_eq hs]
    ext b
    rw [List.mem_toFinset, List.mem_ofFn, mem_shape]
  · have hk' : k < n + 1 := by simpa using hk
    simp only [List.getElem_ofFn]
    refine ⟨fun h => Or.inr ?_, fun h => Or.inr ?_⟩
    · obtain ⟨j, hj, e⟩ := L.std.2.1 ⟨k, hk'⟩ h
      exact ⟨j, hj, e⟩
    · obtain ⟨j, hj, e⟩ := L.std.2.2 ⟨k, hk'⟩ h
      exact ⟨j, hj, e⟩

theorem sum_tab {s : Finset (Box ι)} (hs : s.card = n + 1) (F : List (Box ι) → R) :
    ∑ L : Tab s n, F (List.ofFn L.wd) = ∑ l ∈ fillings ∅ s, F l := by
  refine Finset.sum_bij (fun L _ => List.ofFn L.wd) (fun L _ => ofFn_wd_mem hs L)
    (fun L _ M _ h => Tab.wd_injective (List.ofFn_injective h)) (fun l hl => ?_) fun _ _ => rfl
  obtain ⟨h1, h2, h3⟩ := mem_fillings.1 hl
  have hlen : l.length = n + 1 := by rw [length_of_mem_fillings hl, Finset.sdiff_empty, hs]
  rw [Finset.sdiff_empty] at h2
  rw [good_iff] at h3
  let w : Fin (n + 1) → Box ι := fun k => l[k]
  have hw : List.ofFn w = l := List.ext_getElem (by simp [hlen]) fun i _ _ => by
    simp [-List.ofFn_succ, w]
  refine ⟨⟨fun k => ⟨w k, by rw [← h2, List.mem_toFinset]; exact List.getElem_mem _⟩, ?_⟩,
    Finset.mem_univ _, hw⟩
  refine ⟨fun i j h => Fin.ext ((h1.getElem_inj_iff).1 h), fun k h => ?_, fun k h => ?_⟩
  · obtain h | ⟨j, hj, e⟩ := (h3 k (by omega)).1 h
    · simp at h
    · exact ⟨⟨j, by omega⟩, hj, e⟩
  · obtain h | ⟨j, hj, e⟩ := (h3 k (by omega)).2 h
    · simp at h
    · exact ⟨⟨j, by omega⟩, hj, e⟩

omit [DecidableEq ι] in
/-- The trace of an operator on a free module, by its diagonal coefficients. -/
theorem trace_eq_sum_coeff {X : Type*} [Fintype X] [DecidableEq X] (F : Module.End R (X →₀ R)) :
    LinearMap.trace R (X →₀ R) F = ∑ x, F (Finsupp.single x 1) x := by
  rw [LinearMap.trace_eq_matrix_trace R Finsupp.basisSingleOne]
  exact Finset.sum_congr rfl fun x _ => by simp [LinearMap.toMatrix_apply]

/-- **Halverson–Ram, Theorem 2.15**, for the operators (2.3). -/
theorem trace_elt [Fintype ι] (S : Sep q u n) {s : Finset (Box ι)} (hs : s.card = n + 1) {m : ℕ}
    (a e : Fin m → ℕ) (h : ∑ j, (a j + 1) = n + 1) :
    LinearMap.trace R (Tab s n →₀ R) ((seminormalGens (s := s) S).elt a e 0) =
      ∑ v ∈ chains ∅ s fun j => a j + 1, ∏ j, skewDelta q u (e j) (v j.castSucc) (v j.succ) := by
  rw [trace_eq_sum_coeff]
  have h1 : ∀ L : Tab s n, (seminormalGens (s := s) S).elt a e 0 (Finsupp.single L 1) L =
      cutProd (fun j => a j + 1) (fun j => delta q u (e j)) (List.ofFn L.wd) := fun L => by
    rw [elt_coeff S a e L (by omega), List.drop_zero]
  rw [Finset.sum_congr rfl fun L _ => h1 L, sum_tab hs,
    sum_fillings_cut _ _ (Finset.empty_subset s) (by rw [h, Finset.sdiff_empty, hs])]
  rfl

variable [Fintype ι]

/-- **The character** of the seminormal module `V S s` of the `r`-partition `s`: the trace of `v ↦ x • v`
(`smul_V`) on the free module with basis the standard tableaux of `s`. -/
noncomputable def character (S : Sep q u (n + 1)) (s : Shp ι n) :
    Alg q (∏ c, (X - C (u c : R))) n →ₗ[R] R :=
  LinearMap.trace R (Tab s.1 n →₀ R) ∘ₗ
    (Alg.lift (seminormalGens (s := s.1) (S.mono (Nat.le_succ n)))).toLinearMap

/-- **Halverson–Ram, Theorem 2.15** (the analogue of the Murnaghan–Nakayama rule), over every commutative
ring in which the parameters are separated. Let `T` be the standard element (2.10) of the
Ariki–Koike algebra on `n + 1` strands for blocks of `a j + 1` strands, `j < m`, and exponents `e j`. Its
character on the seminormal module of the `r`-partition `s` is the sum over the chains
`∅ = v 0 ⊆ v 1 ⊆ … ⊆ v m = s`, with `a j + 1` boxes in `v (j + 1) / v j`, of the products of the scalars (2.14) of
the steps. Cited result: 9511222v1#theorem:2.15 -/
theorem halverson_ram_theorem_2_15 (S : Sep q u (n + 1)) (s : Shp ι n) {m : ℕ} (a e : Fin m → ℕ)
    (h : ∑ j, (a j + 1) = n + 1) :
    character S s ((Alg.gens q (∏ c, (X - C (u c : R))) n).elt a e 0) =
      ∑ v ∈ chains ∅ s.1 fun j => a j + 1, ∏ j, skewDelta q u (e j) (v j.castSucc) (v j.succ) := by
  rw [character, LinearMap.comp_apply, AlgHom.toLinearMap_apply, Alg.lift_elt _ _ _ _ (by omega)]
  exact trace_elt _ s.2.2 a e h

end ArikiKoike
