/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.HadjiMortonBasis
import BraidKnotOctonion.MixedSchurProduct

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Hadji–Morton: products of the elements `Q_{λ,μ}`

The product of two of the elements `Q_{λ,μ}` is a combination of such elements with coefficients in `ℕ`.
The coefficients are the same over every commutative ring with units `s`, `v` in which the quantum integers
are invertible.

Over the ring of the paper the skein is the polynomial algebra in `h_n`, `h*_n`, `n ≥ 1`
(`annulus_polynomial`, Turaev's theorem in the form that the paper uses).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus,
Theorem 3.5
-/

namespace QOU.OrientedSkein.OS

open Polynomial _root_.MathlibExt _root_.MathlibExt.MeridianDeterminant QOU.SchurWeyl
  QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow Finset

universe r

/-- **Hadji–Morton, Theorem 3.5.**

Cited result: arxiv-math-0408078v2#theorem:3.5 -/
theorem hadji_morton_product : ∃ d : YoungDiagram × YoungDiagram → YoungDiagram × YoungDiagram →
      (YoungDiagram × YoungDiagram) →₀ ℕ,
    ∀ {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
      (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)
      (H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n),
      ∀ p q, Q hδ H p.1 p.2 * Q hδ H q.1 q.2 = (d p q).sum fun r n => n • Q hδ H r.1 r.2 := by
  obtain ⟨d, hd⟩ := mixed_product.{r}
  refine ⟨d, fun {R} _ {s v δ} hδ H p q => ?_⟩
  letI := Letters.braided (good hδ)
  exact hd (h hδ H) (h' hδ H) ((ext0_nat _ 0).trans (hh_zero (rowM_zero (skein_E (good hδ)))))
    ((ext0_nat _ 0).trans (hh_zero (rowM_zero (skein_F (good hδ))))) (fun n hn => ext0_neg _ hn)
    (fun n hn => ext0_neg _ hn) p q

/-- If the elements `Q_{λ,μ}` are linearly independent, the skein is the polynomial algebra in `h_n`, `h*_n`, `n ≥ 1`. -/
theorem polynomial_of_independent {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
    (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)
    {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n} (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H)
    (h3 : LinearIndependent R fun p : YoungDiagram × YoungDiagram => Q hδ H p.1 p.2) :
    Function.Bijective (MvPolynomial.aeval (Sum.elim (fun n : ℕ => h hδ H (n + 1)) fun n : ℕ => h' hδ H (n + 1)) :
      MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] Annulus hδ) := by
  letI := Letters.braided (good hδ)
  let φ : MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] Annulus hδ :=
    MvPolynomial.aeval (Sum.elim (fun n : ℕ => h hδ H (n + 1)) fun n : ℕ => h' hδ H (n + 1))
  have e1 : (fun n => φ (uh R n)) = h hδ H := by
    refine (funext fun n => ?_).trans (ser_eq (h := h hδ H)
      ((ext0_nat _ 0).trans (hh_zero (rowM_zero (skein_E (good hδ))))) (fun n hn => ext0_neg _ hn))
    refine (map_ser φ.toRingHom _ n).trans ?_
    exact congrArg (fun f => ser f n) (funext fun n => MvPolynomial.aeval_X _ _)
  have e2 : (fun n => φ (us R n)) = h' hδ H := by
    refine (funext fun n => ?_).trans (ser_eq (h := h' hδ H)
      ((ext0_nat _ 0).trans (hh_zero (rowM_zero (skein_F (good hδ))))) (fun n hn => ext0_neg _ hn))
    refine (map_ser φ.toRingHom _ n).trans ?_
    exact congrArg (fun f => ser f n) (funext fun n => MvPolynomial.aeval_X _ _)
  have key : ∀ p, φ (pairDet (uh R) (us R) p) = Q hδ H p.1 p.2 := fun p => by
    refine (map_pairDet φ.toRingHom _ _ p).trans ?_
    exact congrArg₂ (fun f g => pairDet f g p) e1 e2
  have hlin : ∀ c : (YoungDiagram × YoungDiagram) →₀ R,
      φ (Finsupp.linearCombination R (pairDet (uh R) (us R)) c) =
        Finsupp.linearCombination R (fun p : YoungDiagram × YoungDiagram => Q hδ H p.1 p.2) c := fun c => by
    rw [Finsupp.linearCombination_apply, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.sum, map_sum]
    exact sum_congr rfl fun p _ => by rw [map_smul, key]
  constructor
  · refine (injective_iff_map_eq_zero φ).2 fun x hx => ?_
    obtain ⟨c, rfl⟩ := (Finsupp.mem_span_range_iff_exists_finsupp (R := R)).1
      (show x ∈ Submodule.span R (Set.range (pairDet (uh R) (us R))) by rw [span_two R]; trivial)
    have h4 : c = 0 := h3 (((hlin c).symm.trans hx).trans (map_zero _).symm)
    rw [h4, Finsupp.sum_zero_index]
  · intro y
    obtain ⟨c, hc⟩ := (Finsupp.mem_span_range_iff_exists_finsupp (R := R)).1
      (show y ∈ Submodule.span R (Set.range fun p : YoungDiagram × YoungDiagram => Q hδ H p.1 p.2) by
        rw [span_Q hδ hH]; trivial)
    exact ⟨_, (hlin c).trans hc⟩

variable {k : Type r} [CommRing k] [CharZero k] [IsDomain k] {R : Type r} [CommRing R] [Algebra k[X][X] R]
  [IsLocalization (den k) R] {s v : Rˣ} {δ : R}

/-- **The skein of the annulus is the polynomial algebra** in the closed rows `h_n`, `h*_n`, `n ≥ 1`. -/
theorem annulus_polynomial
    (hs : (s : R) = algebraMap k[X][X] R (C X)) (hv : (v : R) = algebraMap k[X][X] R X)
    (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v) :
    ∃ H, RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H ∧
      Function.Bijective (MvPolynomial.aeval (Sum.elim (fun n : ℕ => h hδ H (n + 1)) fun n : ℕ => h' hδ H (n + 1)) :
        MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] Annulus hδ) := by
  obtain ⟨H, hH, -, -, h3⟩ := hadji_morton_independent (k := k) hs hv hδ
  exact ⟨H, hH, polynomial_of_independent hδ hH h3⟩

end QOU.OrientedSkein.OS
