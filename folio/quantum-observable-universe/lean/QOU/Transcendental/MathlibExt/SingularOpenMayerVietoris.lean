import MathlibExt.MayerVietorisFinite
import QOU.Transcendental.MathlibExt.SingularMayerVietorisEuler
import QOU.Transcendental.MathlibExt.SingularSubspace

/-!
# Mayer–Vietoris for two open sets

For open sets `A`, `B` of a space whose singular homologies (as subspaces, coefficients in any
ring `k`, lengths of modules) are finite and vanish above degree `N`, so are those of `A ∪ B`,
above `N + 1`, and `χ(A ∪ B) = χ(A) + χ(B) − χ(A ∩ B)` (`open_mayerVietoris`).

The algebra is `MathlibExt.MayerVietorisFinite.mayerVietoris_finite`, applied to the singular
simplices of `A ∪ B`, with the sets read as subspaces of `A ∪ B` through
`MathlibExt.SingularSubspace.subspaceIso`; the one topological input is the Lebesgue number lemma
(`MathlibExt.SingularLebesgue.exists_leb`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularOpenMayerVietoris

open Set CategoryTheory Topology MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.SingularLebesgue
  MathlibExt.EulerCharFinite MathlibExt.SingularSubspace MathlibExt.SingularMayerVietorisEuler
  MathlibExt.MayerVietorisEuler

universe u

variable (k : Type u) [CommRing k] {X : Type u} [TopologicalSpace X]

/-- The singular chain complex of a subset, as a subspace. -/
abbrev cpx (A : Set X) : ChainComplex (ModuleCat.{u} k) ℕ := fullCpx k (singular A)

/-- The points of `A ∪ B` in `A`. -/
abbrev inU (A B C : Set X) : Set ↥(A ∪ B) := {x | (x : X) ∈ C}

/-- The inclusion of `C ⊆ A ∪ B` into `A ∪ B`. -/
def incl {A B C : Set X} (h : C ⊆ A ∪ B) : C(C, ↥(A ∪ B)) := ⟨inclusion h, continuous_inclusion h⟩

/-- `A` as a subspace of `A ∪ B`, against the chains of `A ∪ B` lying in `A`. -/
def isoL (A B : Set X) : cpx k A ≅ (onSetCpx k (inSet (inU A B A))).cpx :=
  have H : A ⊆ A ∪ B := subset_union_left
  subspaceIso k (ι := incl H) (IsEmbedding.inclusion H) _ fun σ => by
    change (∃ _ : Unit, range σ ⊆ inU A B A) ↔ range σ ⊆ range (inclusion H)
    rw [range_inclusion]
    exact ⟨fun ⟨_, h⟩ => h, fun h => ⟨(), h⟩⟩

/-- `B` as a subspace of `A ∪ B`. -/
def isoR (A B : Set X) : cpx k B ≅ (onSetCpx k (inSet (inU A B B))).cpx :=
  have H : B ⊆ A ∪ B := subset_union_right
  subspaceIso k (ι := incl H) (IsEmbedding.inclusion H) _ fun σ => by
    change (∃ _ : Unit, range σ ⊆ inU A B B) ↔ range σ ⊆ range (inclusion H)
    rw [range_inclusion]
    exact ⟨fun ⟨_, h⟩ => h, fun h => ⟨(), h⟩⟩

/-- `A ∩ B` as a subspace of `A ∪ B`. -/
def isoI (A B : Set X) :
    cpx k (A ∩ B) ≅ (onSetCpx k ((inSet (inU A B A)).inf (inSet (inU A B B)))).cpx :=
  have H : A ∩ B ⊆ A ∪ B := inter_subset_left.trans subset_union_left
  subspaceIso k (ι := incl H)
    (IsEmbedding.inclusion H) _ fun σ => by
    change ((∃ _ : Unit, range σ ⊆ inU A B A) ∧ ∃ _ : Unit, range σ ⊆ inU A B B) ↔
      range σ ⊆ range (inclusion H)
    rw [range_inclusion]
    exact ⟨fun ⟨⟨_, h⟩, ⟨_, h'⟩⟩ x hx => ⟨h hx, h' hx⟩,
      fun h => ⟨⟨(), fun x hx => (h hx).1⟩, ⟨(), fun x hx => (h hx).2⟩⟩⟩

/-- **Mayer–Vietoris for two open sets, with finite homology.** -/
theorem open_mayerVietoris {A B : Set X} (hA : IsOpen A) (hB : IsOpen B)
    (fA : FinLen (cpx k A)) (fB : FinLen (cpx k B)) (fAB : FinLen (cpx k (A ∩ B))) {N : ℕ}
    (bA : Bdd (cpx k A) N) (bB : Bdd (cpx k B) N) (bAB : Bdd (cpx k (A ∩ B)) N) :
    FinLen (cpx k (A ∪ B)) ∧ Bdd (cpx k (A ∪ B)) (N + 1) ∧ ∀ M, N + 1 ≤ M →
      EulerCharExactSequence.eulerChar (cpx k (A ∪ B)) M =
        EulerCharExactSequence.eulerChar (cpx k A) M +
          EulerCharExactSequence.eulerChar (cpx k B) M -
            EulerCharExactSequence.eulerChar (cpx k (A ∩ B)) M := by
  let eA := HomotopyEquiv.ofIso (isoL k A B)
  let eB := HomotopyEquiv.ofIso (isoR k A B)
  let eI := HomotopyEquiv.ofIso (isoI k A B)
  have hL : ∀ {n : ℕ} (σ : (singular ↥(A ∪ B)).S n),
      ∃ r, Leb ((inSet (inU A B A)).sup (inSet (inU A B B))) σ r := fun σ => by
    have hU : ∀ x : ↥(A ∪ B), ∃ b, cond b (inU A B A) (inU A B B) ∈ nhds x := fun x =>
      x.2.elim (fun h => ⟨true, (hA.preimage continuous_subtype_val).mem_nhds h⟩)
        (fun h => ⟨false, (hB.preimage continuous_subtype_val).mem_nhds h⟩)
    obtain ⟨r, hr⟩ := exists_leb hU σ
    refine ⟨r, Leb.of_le (fun τ hτ => ?_) hr⟩
    obtain ⟨b, hb⟩ := hτ
    cases b
    · exact Or.inr ⟨(), hb⟩
    · exact Or.inl ⟨(), hb⟩
  obtain ⟨hY, bY, hχ⟩ := MathlibExt.MayerVietorisFinite.mayerVietoris_finite _ _ hL
    (fA.of_homotopyEquiv eA) (fB.of_homotopyEquiv eB) (fAB.of_homotopyEquiv eI)
    (bA.of_homotopyEquiv eA) (bB.of_homotopyEquiv eB) (bAB.of_homotopyEquiv eI)
  refine ⟨hY, bY, fun M hM => ?_⟩
  rw [hχ M hM, ← eulerChar_eq eA, ← eulerChar_eq eB, ← eulerChar_eq eI]

end MathlibExt.SingularOpenMayerVietoris

end
