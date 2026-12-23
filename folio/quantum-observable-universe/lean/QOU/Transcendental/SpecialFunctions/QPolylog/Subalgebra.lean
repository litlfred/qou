import QOU.Transcendental.SpecialFunctions.QPolylog.NestedSumMul
import Mathlib.Algebra.Algebra.Operations

/-!
# The span of the `q`-deformed multiple polylogarithms is a subalgebra

The depth-one summands are closed under products, so `exists_nestedSum_mul` applies.

Archimedean step: T3 exists_subalgebra_span_qLi
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QPolylog

open Finset Filter Topology MathlibExt.NestedSum

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- **The span of the multiple polylogarithms is a subalgebra**, over every commutative Banach ring
and every ring of scalars `S`, for any set `D` of pairs `(n, z)` that is closed under
`(n, z)(n', z') = (n + n', z z')` and for which the depth-one series converge absolutely. There is
no condition on `q`. -/
theorem exists_subalgebra_span_qLi (S : Type*) [CommRing S] [Algebra S A] (q : A)
    (D : Set (ℕ × A)) (hD : ∀ d ∈ D, ∀ e ∈ D, (d.1 + e.1, d.2 * e.2) ∈ D)
    (hs : ∀ d ∈ D, Summable fun k => ‖qTerm q d.1 d.2 k‖) :
    ∃ B : Subalgebra S A, Subalgebra.toSubmodule B = Submodule.span S
      {a | ∃ (m : ℕ) (n : Fin m → ℕ) (z : Fin m → A), (∀ i, (n i, z i) ∈ D) ∧ HasQLi q n z a} := by
  set G := {a : A | ∃ (m : ℕ) (n : Fin m → ℕ) (z : Fin m → A),
    (∀ i, (n i, z i) ∈ D) ∧ HasQLi q n z a}
  let F : Set (ℕ → A) := (fun d => qTerm q d.1 d.2) '' D
  have hF : ∀ f ∈ F, ∀ g ∈ F, f * g ∈ F := by
    rintro _ ⟨d, hd, rfl⟩ _ ⟨e, he, rfl⟩
    exact ⟨_, hD d hd e he, (qTerm_mul _ _ _ _ _).symm⟩
  have hG : {a : A | ∃ (p : ℕ) (h : Fin p → ℕ → A), (∀ i, h i ∈ F) ∧ HasNestedSum h a} ⊆ G := by
    rintro a ⟨p, h, hh, ha⟩
    choose d hd hd' using hh
    refine ⟨p, fun i => (d i).1, fun i => (d i).2, hd, ?_⟩
    rw [hasQLi_iff]; convert ha using 1; funext i; exact hd' i
  have h1 : (1 : A) ∈ Submodule.span S G := Submodule.subset_span
    ⟨0, fun i => i.elim0, fun i => i.elim0, fun i => i.elim0, by
      haveI : Unique {k : Fin 0 → ℕ // StrictMono k ∧ ∀ i, 0 < k i} :=
        ⟨⟨⟨fun i => i.elim0, fun i => i.elim0, fun i => i.elim0⟩⟩,
          fun a => Subtype.ext (funext fun i => i.elim0)⟩
      simpa [HasQLi] using hasSum_unique
        (fun _ : {k : Fin 0 → ℕ // StrictMono k ∧ ∀ i, 0 < k i} => (1 : A))⟩
  have hmul : ∀ a ∈ G, ∀ b ∈ G, a * b ∈ Submodule.span S G := by
    rintro s ⟨m, n, z, h, h1⟩ t ⟨m', n', z', h', h1'⟩
    have := exists_nestedSum_mul hF (by rintro _ ⟨d, hd, rfl⟩; exact hs d hd)
      (fun i => qTerm q (n i) (z i)) (fun i => qTerm q (n' i) (z' i))
      (fun i => ⟨_, h i, rfl⟩) (fun i => ⟨_, h' i, rfl⟩)
      ((hasQLi_iff _ _ _ _).mp h1) ((hasQLi_iff _ _ _ _).mp h1')
    exact (AddSubmonoid.closure_le (S := (Submodule.span S G).toAddSubmonoid)).mpr
      (hG.trans Submodule.subset_span) this
  refine ⟨(Submodule.span S G).toSubalgebra h1 fun a b ha hb => ?_, by simp⟩
  have := Submodule.mul_mem_mul ha hb
  rw [Submodule.span_mul_span] at this
  refine Submodule.span_le.mpr ?_ this
  rintro _ ⟨a, ha, b, hb, rfl⟩
  exact hmul a ha b hb

end QOU.SpecialFunctions.QPolylog
