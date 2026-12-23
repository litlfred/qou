import MathlibExt.MayerVietorisEuler
import QOU.Transcendental.MathlibExt.SingularLebesgue

/-!
# The Mayer–Vietoris formula for singular homology

For subsets `A`, `B` of a topological space `X` whose interiors cover `X`, and singular homology
with coefficients in any ring `k` (Euler characteristics by module length; dimension over a
field), `χ(X) = χ(A) + χ(B) − χ(A ∩ B)` (`singular_eulerChar_mayerVietoris`), when the singular
homologies of `A`, `B`, `A ∩ B` and `X` have finite length and those of `B` and `X` vanish above
degree `N`. Here the chains of a subset are the singular chains of `X` with image in it.

The algebra is `MathlibExt.MayerVietorisEuler.eulerChar_mayerVietoris`, for any affine
simplicial set; the one archimedean input is the Lebesgue number lemma
(`MathlibExt.SingularLebesgue.exists_leb`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularMayerVietorisEuler

open Set MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.SingularLebesgue MathlibExt.MayerVietorisChains MathlibExt.MayerVietorisEuler
  MathlibExt.EulerCharExactSequence

universe u

variable {k : Type u} [CommRing k] {X : Type u} [TopologicalSpace X]

/-- The singular simplices with image in `A`. -/
def inSet (A : Set X) : Sieve (singular X) := inSets fun _ : Unit => A

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **Mayer–Vietoris for Euler characteristics of singular homology.** -/
theorem singular_eulerChar_mayerVietoris (A B : Set X) (hAB : ∀ x, A ∈ nhds x ∨ B ∈ nhds x)
    [∀ n, IsNoetherian k ((onSetCpx k (inSet A)).cpx.homology n)]
    [∀ n, IsArtinian k ((onSetCpx k (inSet A)).cpx.homology n)]
    [∀ n, IsNoetherian k ((onSetCpx k (inSet B)).cpx.homology n)]
    [∀ n, IsArtinian k ((onSetCpx k (inSet B)).cpx.homology n)]
    [∀ n, IsNoetherian k ((onSetCpx k ((inSet A).inf (inSet B))).cpx.homology n)]
    [∀ n, IsArtinian k ((onSetCpx k ((inSet A).inf (inSet B))).cpx.homology n)]
    [∀ n, IsNoetherian k ((fullCpx k (singular X)).homology n)]
    [∀ n, IsArtinian k ((fullCpx k (singular X)).homology n)] (N : ℕ)
    (hB : ∀ n, N < n → len (k := k) ((onSetCpx k (inSet B)).cpx.homology n) = 0)
    (hX : ∀ n, N < n → len (k := k) ((fullCpx k (singular X)).homology n) = 0) :
    χ (fullCpx k (singular X)) N = χ (onSetCpx k (inSet A)).cpx N +
      χ (onSetCpx k (inSet B)).cpx N - χ (onSetCpx k ((inSet A).inf (inSet B))).cpx N := by
  refine eulerChar_mayerVietoris (inSet A) (inSet B) (fun σ => ?_) N hB hX
  have hU : ∀ x, ∃ b, cond b A B ∈ nhds x := fun x =>
    (hAB x).elim (fun h => ⟨true, h⟩) (fun h => ⟨false, h⟩)
  obtain ⟨r, hr⟩ := exists_leb hU σ
  refine ⟨r, Leb.of_le (fun τ hτ => ?_) hr⟩
  obtain ⟨b, hb⟩ := hτ
  cases b
  · exact Or.inr ⟨(), hb⟩
  · exact Or.inl ⟨(), hb⟩

end MathlibExt.SingularMayerVietorisEuler

end
