/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.PuncturedHomotopy
import QOU.Transcendental.MathlibExt.PuncturedLebesgue

/-!
# The class of a punctured simplex is the class of a shrunk simplex

Let `σ : Δⁿ⁺¹ → Option M` be a punctured simplex and `w` a linear map of `Δⁿ⁺¹` into the part where `σ` is defined and
continuous. Let `A ⊆ M` contain the values of `σ` near the missing points and near the faces. Then a fine subdivision of `σ`
without the simplices at the missing points is homologous to `σ ∘ w` relative to `A`. The coefficients are in any
commutative ring.

Archimedean step: T3 drop_sS_pow_homologous
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.PuncturedChains

open Finsupp Set MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.LabelledSubdivision
  MathlibExt.SingularAffine MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.SubdivisionDetection

theorem drop_sS_pow_homologous (R : Type) [CommRing R] {M : Type} [TopologicalSpace M] {n : ℕ} {A : Set M}
    {σ : (lab (Option M)).S (n + 1)} {w : Fin (n + 2) → Δ (n + 1)} {f : (singular M).S (n + 1)}
    (hf : (lab (Option M)).act w σ = inc (n + 1) f) (hloc : (loc (near A)).P σ) (B : Fin (n + 2) → Set (Δ (n + 1)))
    (h1 : ∀ k j, vert (n + 1) (k.succAbove j) ∈ B k) (h2 : ∀ k, ∀ x ∈ B k, lin w x ∈ B k)
    (h3 : ∀ (k) (v : Fin (n + 2) → Δ (n + 1)), (∀ i, v i ∈ B k) → (valuesIn A).P ((lab (Option M)).act v σ))
    (hbd : sbd n (single f (1 : R)) ∈ (onSetCpx R (inS A)).N n) :
    ∃ r₁, ∀ r ≥ r₁, ∃ b, drop (n + 1) ((sS (n + 1) ^ r) (single σ (1 : R))) - single f 1 - sbd (n + 1) b ∈
      (onSetCpx R (inS A)).N (n + 1) := by
  obtain ⟨P, hP⟩ := single_act_sub_mem (R := R) (valuesIn A) σ w B h1 h2 h3
  obtain ⟨r₁, hr₁⟩ := exists_sS_pow_mem (fun σ hσ => exists_leb σ hσ) (ev_mem_Csm (k := R) hloc P)
  have hcomm : ∀ (r : ℕ) (z : SC (lab (Option M)) R (n + 2)),
      sbd (n + 1) ((sS (n + 2) ^ r) z) = (sS (n + 1) ^ r) (sbd (n + 1) z) := fun r => by
    induction r with
    | zero => intro z; rfl
    | succ r ih => intro z; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, sbd_sS]
  refine ⟨r₁, fun r hr => ?_⟩
  obtain ⟨b, hb⟩ := sub_sS_pow_mem (R := R) (V := inS A) (c := single f (1 : R)) hbd r
  have e1 := drop_mem (sS_pow_mem_Csm r hP)
  have e2 := sbd_drop_sub_mem (hr₁ r hr)
  rw [map_sub, map_sub, map_sub, map_sub, hf, drop_sS_pow_inc, ← hcomm] at e1
  refine ⟨-drop (n + 2) ((sS (n + 2) ^ r) (ev σ (n + 2) P)) - b, ?_⟩
  have e3 := Submodule.neg_mem _ (Submodule.add_mem _ (Submodule.sub_mem _ e1 e2) hb)
  rw [map_sub, map_neg]
  convert e3 using 1
  abel

end MathlibExt.PuncturedChains

end
