/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.HadjiMortonGenerate
import BraidKnotOctonion.OS.HadjiMortonRing
import MathlibExt.MixedJacobiTrudiSpan

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Hadji–Morton: the elements `Q_{λ,μ}` are a basis of the Homfly skein of the annulus

* `span_Q`: over every commutative ring with units `s`, `v`, in which the quantum integers are
  invertible, the elements `Q_{λ,μ}` span the skein.
* `hadji_morton_basis`: over the ring of the paper they are a basis, and every one of them is an
  eigenvector of both meridian maps.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus,
Theorem 3.4
-/

namespace QOU.OrientedSkein.OS

open Polynomial _root_.MathlibExt _root_.MathlibExt.MeridianDeterminant QOU.SchurWeyl
  QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow

noncomputable section

universe r

section Span

variable {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
  (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)
  {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n}
  (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H)

theorem h_zero : h hδ H 0 = 1 := by
  letI := Letters.braided (good hδ)
  unfold h hZ
  exact (ext0_nat _ 0).trans (CategoryTheory.End.ext (hh_zero (rowM_zero (skein_E (good hδ)))))

theorem h'_zero : h' hδ H 0 = 1 := by
  letI := Letters.braided (good hδ)
  unfold h' hZ
  exact (ext0_nat _ 0).trans (CategoryTheory.End.ext (hh_zero (rowM_zero (skein_F (good hδ)))))

theorem h_neg (n : ℤ) (hn : n < 0) : h hδ H n = 0 := by
  unfold h hZ
  exact ext0_neg _ hn

theorem h'_neg (n : ℤ) (hn : n < 0) : h' hδ H n = 0 := by
  unfold h' hZ
  exact ext0_neg _ hn

include hH

/-- **The elements `Q_{λ,μ}` span the skein of the annulus.** -/
theorem span_Q : Submodule.span R (Set.range fun p : YoungDiagram × YoungDiagram => Q hδ H p.1 p.2) = ⊤ := by
  letI := Letters.braided (good hδ)
  have key := span_pairDet (R := R) (h := h hδ H) (hs := h' hδ H) (h_zero hδ) (h'_zero hδ) (h_neg hδ) (h'_neg hδ)
  rw [adjoin_rows hδ hH, Algebra.top_toSubmodule] at key
  exact top_le_iff.1 key

end Span

variable {k : Type r} [CommRing k] [CharZero k] [IsDomain k] {R : Type r} [CommRing R] [Algebra k[X][X] R]
  [IsLocalization (den k) R] {s v : Rˣ} {δ : R}

/-- **Hadji–Morton, Theorem 3.4**: the elements `Q_{λ,μ}` are a basis of the skein of the annulus of
eigenvectors of the two meridian maps. -/
theorem hadji_morton_basis
    (hs : (s : R) = algebraMap k[X][X] R (C X)) (hv : (v : R) = algebraMap k[X][X] R X)
    (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v) :
    ∃ H, RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H ∧
      ∃ b : Module.Basis (YoungDiagram × YoungDiagram) R (Annulus hδ), ∀ lam mu, b (lam, mu) = Q hδ H lam mu ∧
        merF hδ (b (lam, mu)) = contentValue s v δ lam mu • b (lam, mu) ∧
        merE hδ (b (lam, mu)) = contentValue s v δ mu lam • b (lam, mu) := by
  obtain ⟨H, hH, h1, h2, h3⟩ := hadji_morton_independent (k := k) hs hv hδ
  refine ⟨H, hH, Module.Basis.mk h3 (span_Q hδ hH).ge, fun lam mu => ?_⟩
  rw [Module.Basis.mk_apply]
  exact ⟨rfl, h1 lam mu, h2 lam mu⟩

end

end QOU.OrientedSkein.OS
