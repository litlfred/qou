import QOU.Core.IdealGluingCombinatorics
import MathlibExt.LabelledSubdivision

/-!
# The faces of glued labelled tetrahedra cancel

Let `L i` be labels of the points of the tetrahedra of an oriented gluing, such that the labels of glued points differ by an
element of a group, one element for each face. Then the boundary of `∑ i, L i` is zero up to translates by the group and
signed permutations of the vertices. The coefficients are in any commutative ring; in particular `2` may be zero.

**Why.** The gluing map of the face `k` of the tetrahedron `i` is an odd permutation of the vertices, so it takes the face
to its partner with the opposite sign. The faces are glued in pairs.

Archimedean step: T1 sbd_sum_mem_glue
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Finsupp Equiv QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.PermSubdivision MathlibExt.LabelledSubdivision

theorem sbd_sum_mem_glue {R : Type} [CommRing R] {Γ X : Type} [Group Γ] [MulAction Γ X] {n : ℕ} {G : Gluing n}
    (hG : G.WellFormed) (L : Fin n → (lab X).S 3)
    (h : ∀ i k, ∃ g : Γ, ∀ x y : Δ 3, x.1 k = 0 → (∀ m, y.1 (G.perm i k m) = x.1 m) →
      (show Δ 3 → X from L i) x = g • (show Δ 3 → X from L (G.partner i k).1) y) :
    sbd 2 (∑ i, single (L i) (1 : R)) ∈ glue R Γ X 2 := by
  obtain ⟨h1, hpp, hopp, hinv, hodd⟩ := hG
  have hsign : ∀ π : Perm (Fin 4), inversions π % 2 = 1 → Perm.sign π = -1 := by decide
  let F : Fin n × Fin 4 → SC (lab X) R 2 := fun a => (-1 : R) ^ (a.2 : ℕ) • single ((lab X).act (fv 2 a.2) (L a.1)) 1
  have key : ∀ a : Fin n × Fin 4, F a + F (G.partner a.1 a.2) ∈ glue R Γ X 2 := by
    rintro ⟨i, k⟩
    have hinv' : ∀ m, G.perm i k (G.perm (G.partner i k).1 (G.partner i k).2 m) = m := fun m => by
      have h := hinv (G.partner i k).1 (G.partner i k).2 m
      rwa [hpp i k] at h
    let π : Perm (Fin 4) := ⟨G.perm i k, G.perm (G.partner i k).1 (G.partner i k).2, hinv i k, hinv'⟩
    obtain ⟨ρ, hρ, hs⟩ := exists_face_perm π k
    have hπk : π k = (G.partner i k).2 := hopp i k
    rw [hsign π (hodd i k), hπk] at hs
    obtain ⟨g, hg⟩ := h i k
    -- the face `k` of `i` is a translate of the permuted face `l` of `j`
    have hface : (lab X).act (fv 2 k) (L i) = fun t =>
        g • (show Δ 2 → X from (lab X).act (vert 2 ∘ ρ) ((lab X).act (fv 2 (G.partner i k).2) (L (G.partner i k).1))) t := by
      funext t
      refine hg _ _ ?_ fun m => ?_
      · simp [lin_apply, fv, vert]
      · rw [lin_lin]
        change (lin (fun a => lin (fv 2 (G.partner i k).2) (vert 2 (ρ a))) t).1 (π m) = _
        simp only [lin_vert_apply]
        refine Fin.succAboveCases k ?_ (fun a => ?_) m
        · rw [hπk]
          simp [lin_apply, fv, vert]
        · rw [hρ, hπk]
          simp [lin_apply, fv, vert, Pi.single_apply]
    have hsg : (-1 : R) ^ (k : ℕ) * sg R ρ = -(-1) ^ ((G.partner i k).2 : ℕ) := by
      have := congrArg (fun u : ℤˣ => ((u : ℤ) : R)) hs
      simpa using this
    set τ : (lab X).S 2 := (lab X).act (fv 2 (G.partner i k).2) (L (G.partner i k).1) with hτ
    have e : F (i, k) + F (G.partner i k) = (-1 : R) ^ (k : ℕ) •
        (single ((lab X).act (fv 2 k) (L i)) 1 - single ((lab X).act (vert 2 ∘ ρ) τ) 1) +
        (-1 : R) ^ (k : ℕ) • (single ((lab X).act (vert 2 ∘ ρ) τ) 1 - sg R ρ • single τ 1) := by
      rw [smul_sub, smul_sub, smul_smul, hsg, neg_smul]
      simp only [F, hτ]
      abel
    rw [e]
    refine Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (.inr ⟨(lab X).act (vert 2 ∘ ρ) τ, g, ?_⟩)))
      (Submodule.smul_mem _ _ (Submodule.subset_span (.inl ⟨τ, ρ, rfl⟩)))
    rw [hface]
  have hsum : sbd 2 (∑ i, single (L i) (1 : R)) = ∑ a, F a := by
    rw [map_sum, Fintype.sum_prod_type]
    exact Finset.sum_congr rfl fun i _ => sbd_single 2 (L i)
  rw [hsum, ← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, map_sum]
  refine Finset.sum_involution (fun a _ => G.partner a.1 a.2) (fun a _ => ?_) (fun a _ _ => h1 a.1 a.2)
    (fun _ _ => Finset.mem_univ _) fun a _ => hpp a.1 a.2
  rw [← map_add, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
  exact key a

end QOU.HyperbolicVolume.TopologicalGluing

end
