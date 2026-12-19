/-
The Coxeter-length filtration on a group algebra (bean qou-skf0).

Groundwork for `prf:curvature-rank-gb-stratification-sketch` and
`prf:unified-curvature-rank-mass-formula-sketch`. Those sketches need a
filtration on the Hecke algebra; the audit
(docs/audits/2026-12-19-conjecture-sketch-narrowing.md) records that the
ideal-power reading of `J^•` vanishes above degree 0, and names the Coxeter
length filtration on the `T_w` basis as a candidate. This file defines that
filtration on the group algebra `R[W]` of any Coxeter system, the `q = 1`
specialisation of the Hecke algebra on the same basis, and proves it is an
exhaustive multiplicative filtration.

Adopting it as the filtration of the sketches is an owner decision; nothing
here asserts that it is the right one.
-/
import Mathlib.GroupTheory.Coxeter.Length
import Mathlib.Algebra.MonoidAlgebra.Support
import Mathlib.Algebra.Group.Pointwise.Finset.Basic

namespace QOU.MassTheory.CoxeterLengthFiltration

open MonoidAlgebra

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)
variable (R : Type*) [CommRing R]

/-- `F_k`: the elements of `R[W]` supported on group elements of length at most `k`. -/
noncomputable def lengthFiltration (k : ℕ) : Submodule R (MonoidAlgebra R W) :=
  Finsupp.supported R R {w | cs.length w ≤ k}

variable {cs R}

theorem mem_lengthFiltration {k : ℕ} {f : MonoidAlgebra R W} :
    f ∈ lengthFiltration cs R k ↔ ∀ w ∈ f.support, cs.length w ≤ k := by
  rw [lengthFiltration, Finsupp.mem_supported]
  exact ⟨fun h w hw => h (Finset.mem_coe.mpr hw), fun h w hw => h w (Finset.mem_coe.mp hw)⟩

theorem lengthFiltration_mono {j k : ℕ} (h : j ≤ k) :
    lengthFiltration cs R j ≤ lengthFiltration cs R k :=
  Finsupp.supported_mono fun _ hw => le_trans hw h

theorem single_mem_lengthFiltration (w : W) (r : R) :
    single w r ∈ lengthFiltration cs R (cs.length w) := by
  classical
  rw [mem_lengthFiltration]
  intro v hv
  rw [Finset.mem_singleton.mp (Finsupp.support_single_subset hv)]

theorem one_mem_lengthFiltration_zero : (1 : MonoidAlgebra R W) ∈ lengthFiltration cs R 0 := by
  have := single_mem_lengthFiltration (cs := cs) (1 : W) (1 : R)
  simpa [MonoidAlgebra.one_def] using this

/-- Multiplicativity: `F_a · F_b ⊆ F_(a+b)`, from `ℓ(vw) ≤ ℓ(v) + ℓ(w)`. -/
theorem mul_mem_lengthFiltration {a b : ℕ} {f g : MonoidAlgebra R W}
    (hf : f ∈ lengthFiltration cs R a) (hg : g ∈ lengthFiltration cs R b) :
    f * g ∈ lengthFiltration cs R (a + b) := by
  classical
  rw [mem_lengthFiltration] at hf hg ⊢
  intro w hw
  obtain ⟨u, hu, v, hv, rfl⟩ := Finset.mem_mul.mp (MonoidAlgebra.support_mul f g hw)
  exact le_trans (cs.length_mul_le u v) (add_le_add (hf u hu) (hg v hv))

/-- Exhaustive: every element lies in some `F_k`. -/
theorem exists_mem_lengthFiltration (f : MonoidAlgebra R W) :
    ∃ k, f ∈ lengthFiltration cs R k := by
  classical
  refine ⟨f.support.sup cs.length, ?_⟩
  rw [mem_lengthFiltration]
  intro w hw
  exact Finset.le_sup (f := cs.length) hw

theorem iSup_lengthFiltration : ⨆ k, lengthFiltration cs R k = ⊤ := by
  refine eq_top_iff.mpr fun f _ => ?_
  obtain ⟨k, hk⟩ := exists_mem_lengthFiltration (cs := cs) f
  exact Submodule.mem_iSup_of_mem k hk

/-- `F_0` is the line spanned by the identity: only `w = 1` has length `0`. -/
theorem mem_lengthFiltration_zero {f : MonoidAlgebra R W} :
    f ∈ lengthFiltration cs R 0 ↔ ∀ w ∈ f.support, w = 1 := by
  rw [mem_lengthFiltration]
  simp [cs.length_eq_zero_iff]

end QOU.MassTheory.CoxeterLengthFiltration
