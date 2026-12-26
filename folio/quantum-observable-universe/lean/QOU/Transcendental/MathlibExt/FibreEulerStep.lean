import QOU.Transcendental.MathlibExt.SingularOpenMayerVietoris

/-!
# Multiplicativity of the Euler characteristic: the Mayer–Vietoris step

For a map `p : E → B` and a space `F`, call an open set `V ⊆ B` *good* (`Good`) when `V` and
`p⁻¹(V)` have finite singular homology, bounded in some degree, and
`ℓ(k) · χ(p⁻¹(V)) = χ(F) · χ(V)` from that degree on, where `ℓ(k)` is the length of the
coefficient ring (`1` over a field). If `A`, `B` and `A ∩ B` are good and `A`, `B`
are open, then `A ∪ B` is good (`Good.union`): apply Mayer–Vietoris
(`MathlibExt.SingularOpenMayerVietoris.open_mayerVietoris`) in the base and, to the preimages,
in the total space, and compare the two formulas term by term.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEulerStep

open Set MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine

universe u

variable (k : Type u) [CommRing k] {E B F : Type u} [TopologicalSpace E] [TopologicalSpace B]
  [TopologicalSpace F]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- `V` and `p⁻¹(V)` have finite homology, bounded in degree `M`, and
`χ(p⁻¹(V)) = χ(F) · χ(V)` from degree `M` on, with `χ(F)` read in degree `N`. -/
def Good (p : C(E, B)) (F : Type u) [TopologicalSpace F] (N : ℕ) (V : Set B) : Prop :=
  FinLen (cpx k V) ∧ FinLen (cpx k (p ⁻¹' V)) ∧ ∃ M, Bdd (cpx k V) M ∧
    Bdd (cpx k (p ⁻¹' V)) M ∧ ∀ M', M ≤ M' →
      EulerCharExactSequence.len (k := k) k * χ (cpx k (p ⁻¹' V)) M' =
        χ (fullCpx k (singular F)) N * χ (cpx k V) M'

/-- **The union of two good open sets with good intersection is good.** -/
theorem Good.union {p : C(E, B)} {N : ℕ} {A B' : Set B} (hA : IsOpen A) (hB : IsOpen B')
    (gA : Good k p F N A) (gB : Good k p F N B') (gI : Good k p F N (A ∩ B')) :
    Good k p F N (A ∪ B') := by
  obtain ⟨fA, fEA, MA, bA, bEA, hχA⟩ := gA
  obtain ⟨fB, fEB, MB, bB, bEB, hχB⟩ := gB
  obtain ⟨fI, fEI, MI, bI, bEI, hχI⟩ := gI
  set M₀ := max MA (max MB MI)
  have h1 : MA ≤ M₀ := le_max_left _ _
  have h2 : MB ≤ M₀ := (le_max_left _ _).trans (le_max_right _ _)
  have h3 : MI ≤ M₀ := (le_max_right _ _).trans (le_max_right _ _)
  obtain ⟨f, b, hχ⟩ := open_mayerVietoris k hA hB fA fB fI (bA.mono h1) (bB.mono h2)
    (bI.mono h3)
  rw [preimage_inter] at fEI bEI hχI
  obtain ⟨fE, bE, hχE⟩ := open_mayerVietoris k (hA.preimage p.continuous)
    (hB.preimage p.continuous) fEA fEB fEI (bEA.mono h1) (bEB.mono h2) (bEI.mono h3)
  refine ⟨f, by rw [preimage_union]; exact fE, M₀ + 1, b, by rw [preimage_union]; exact bE,
    fun M' hM' => ?_⟩
  rw [preimage_union, hχE M' hM', hχ M' hM']
  linear_combination hχA M' (by omega) + hχB M' (by omega) - hχI M' (by omega)

end MathlibExt.FibreEulerStep

end
