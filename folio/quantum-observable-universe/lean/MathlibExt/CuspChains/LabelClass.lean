/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.StraightPrism
import MathlibExt.CuspChains.Prism
import MathlibExt.CuspChains.Lift

/-!
# The labels of a relative cycle depend only on its class

Let `M` be a quotient of `Y` by `Γ`, let `κ : Y → S` commute with `Γ`, and lift each singular simplex of `M` to `Y`. The labels
under `κ` of the vertices of the lifts turn a chain of `M` into a chain of tuples of `S`. Suppose that `κ` is constant on the
lift of each simplex off `K`. Then two chains that differ by a boundary and a chain off `K` have labels that differ by a
boundary modulo `Γ` and orientation (`labels_sub_mem_bd`). The coefficients are in any commutative ring.

**Why.** The lift of a face is a translate of the face of the lift, so taking labels commutes with the boundary modulo `Γ`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp Set MathlibExt.OrbitChains MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SingularAffine
  MathlibExt.StraightDegree MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.LocalHomology

variable {R : Type} [CommRing R] {Γ S Y M : Type} [Group Γ] [MulAction Γ Y] [MulAction Γ S]
  [TopologicalSpace Y] [TopologicalSpace M]

variable (R) in
/-- The labels of the vertices of the lifts `l` of the simplices of a chain. -/
def labels (κ : Y → S) {n : ℕ} (l : C(Δ n, M) → C(Δ n, Y)) : SC (singular M) R n →ₗ[R] C R S (n + 1) :=
  push R κ (n + 1) ∘ₗ lvts R l

theorem labels_eq_mapDomain (κ : Y → S) {n : ℕ} (l : C(Δ n, M) → C(Δ n, Y)) (u : SC (singular M) R n) :
    labels R κ l u = mapDomain (fun σ : C(Δ n, M) => κ ∘ vts (l σ)) u := by
  simp only [labels, lvts, push, LinearMap.comp_apply, lmapDomain_apply]
  exact mapDomain_comp.symm

theorem labels_single (κ : Y → S) {n : ℕ} (l : C(Δ n, M) → C(Δ n, Y)) (σ : C(Δ n, M)) :
    labels R κ l (single (α := (singular M).S n) σ 1) = single (κ ∘ vts (l σ)) 1 := by
  rw [labels_eq_mapDomain]; exact mapDomain_single

/-- A linear map on singular chains takes values in a submodule if it does so on simplices. -/
theorem singular_map_mem {n : ℕ} {V : Type*} [AddCommGroup V] [Module R V] (f : SC (singular M) R n →ₗ[R] V)
    (N : Submodule R V) (h : ∀ σ : C(Δ n, M), f (single (α := (singular M).S n) σ 1) ∈ N) (c : SC (singular M) R n) :
    f c ∈ N := by
  rw [← Finsupp.sum_single c, Finsupp.sum, map_sum]
  refine Submodule.sum_mem _ fun σ _ => ?_
  rw [← smul_single_one, map_smul]
  exact Submodule.smul_mem _ _ (h σ)

omit [MulAction Γ Y] in
/-- **A chain off `K` has labels that are relations**, if a simplex off `K` has one label. -/
theorem labels_mem_rel {p : C(Y, M)} {κ : Y → S} {n : ℕ} {K : Set M}
    (hK : ∀ τ : C(Δ (n + 1), Y), (∀ t, p (τ t) ∉ K) → ∀ t t', κ (τ t) = κ (τ t'))
    {l : C(Δ (n + 1), M) → C(Δ (n + 1), Y)} (hl : ∀ σ, p.comp (l σ) = σ) {u : SC (singular M) R (n + 1)}
    (hu : u ∈ (onSetCpx R (inS Kᶜ)).N (n + 1)) : labels R κ l u ∈ rel R Γ S (n + 2) := by
  have h1 : (onSetCpx R (inS (Kᶜ : Set M))).N (n + 1) ≤ (rel R Γ S (n + 2)).comap (labels R κ l) := by
    refine le_trans (le_of_eq (Finsupp.supported_eq_span_single R {σ : (singular M).S (n + 1) | (inS (Kᶜ : Set M)).P σ})) (Submodule.span_le.2 ?_)
    rintro _ ⟨σ, ⟨_, hσ⟩, rfl⟩
    rw [SetLike.mem_coe, Submodule.mem_comap]
    refine Eq.mpr (congrArg (· ∈ rel R Γ S (n + 2)) (labels_single (R := R) κ l σ)) (single_mem_rel fun hi => ?_)
    have h0 : (0 : Fin (n + 2)) = 1 := hi (hK (l σ) (fun t => by
      rw [show p (l σ t) = (show C(Δ (n + 1), M) from σ) t from DFunLike.congr_fun (hl σ) t]
      exact hσ ⟨t, rfl⟩) _ _)
    exact absurd h0 (by simp)
  exact h1 hu

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- **Labels commute with the boundary**, up to translates. -/
theorem labels_sbd_sub_mem_rel {p : C(Y, M)} {κ : Y → S} (hκ : ∀ (γ : Γ) y, κ (γ • y) = γ • κ y) {n : ℕ}
    (hlift : ∀ τ τ' : C(Δ n, Y), p.comp τ = p.comp τ' → ∃ γ : Γ, ∀ t, τ' t = γ • τ t)
    {l : C(Δ n, M) → C(Δ n, Y)} (hl : ∀ σ, p.comp (l σ) = σ)
    {l' : C(Δ (n + 1), M) → C(Δ (n + 1), Y)} (hl' : ∀ σ, p.comp (l' σ) = σ) (b : SC (singular M) R (n + 1)) :
    labels R κ l (sbd n b) - d R S (n + 1) (labels R κ l' b) ∈ rel R Γ S (n + 1) := by
  refine singular_map_mem (labels R κ l ∘ₗ sbd n - d R S (n + 1) ∘ₗ labels R κ l') _ (fun σ => ?_) b
  rw [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.comp_apply, labels_single, d_single, dS, show sbd n (single (α := (singular M).S (n + 1)) σ (1 : R)) = _ from sbd_single n _, map_sum,
    ← Finset.sum_sub_distrib]
  refine Submodule.sum_mem _ fun i _ => ?_
  rw [map_smul, ← smul_sub]
  refine Submodule.smul_mem _ _ ?_
  obtain ⟨γ, hγ⟩ := hlift ((l' σ).comp (linC (fv n i))) (l ((singular M).act (fv n i) σ)) (by
    rw [hl, ← ContinuousMap.comp_assoc, hl']; rfl)
  have e : κ ∘ vts (l ((singular M).act (fv n i) σ)) = γ • ((κ ∘ vts (l' σ)) ∘ i.succAbove) := by
    funext j
    have e1 : vts ((l' σ).comp (linC (fv n i))) j = vts (l' σ) (i.succAbove j) := vts_act (l' σ) (fv n i) j
    show κ (l ((singular M).act (fv n i) σ) (vert n j)) = γ • κ (vts (l' σ) (i.succAbove j))
    rw [hγ, hκ, ← e1]; rfl
  rw [labels_single, e]
  exact smul_mem_rel _ γ

/-- **The labels of a relative cycle are a cycle** modulo the group. -/
theorem d_labels_mem_rel {p : C(Y, M)} {κ : Y → S} (hκ : ∀ (γ : Γ) y, κ (γ • y) = γ • κ y) {n : ℕ}
    (hlift : ∀ τ τ' : C(Δ (n + 1), Y), p.comp τ = p.comp τ' → ∃ γ : Γ, ∀ t, τ' t = γ • τ t) {K : Set M}
    (hK : ∀ τ : C(Δ (n + 1), Y), (∀ t, p (τ t) ∉ K) → ∀ t t', κ (τ t) = κ (τ t'))
    {l : C(Δ (n + 1), M) → C(Δ (n + 1), Y)} (hl : ∀ σ, p.comp (l σ) = σ)
    {l' : C(Δ (n + 2), M) → C(Δ (n + 2), Y)} (hl' : ∀ σ, p.comp (l' σ) = σ) {u : SC (singular M) R (n + 2)}
    (hu : sbd (n + 1) u ∈ (onSetCpx R (inS Kᶜ)).N (n + 1)) : d R S (n + 2) (labels R κ l' u) ∈ rel R Γ S (n + 2) := by
  have h := Submodule.sub_mem _ (labels_mem_rel (Γ := Γ) hK hl hu) (labels_sbd_sub_mem_rel hκ hlift hl hl' u)
  rwa [sub_sub_cancel] at h

/-- **The labels of two relative cycles in the same class differ by a boundary.** -/
theorem labels_sub_mem_bd {p : C(Y, M)} {κ : Y → S} (hκ : ∀ (γ : Γ) y, κ (γ • y) = γ • κ y) {n : ℕ}
    (hlift : ∀ τ τ' : C(Δ (n + 1), Y), p.comp τ = p.comp τ' → ∃ γ : Γ, ∀ t, τ' t = γ • τ t) {K : Set M}
    (hK : ∀ τ : C(Δ (n + 1), Y), (∀ t, p (τ t) ∉ K) → ∀ t t', κ (τ t) = κ (τ t'))
    {l : C(Δ (n + 1), M) → C(Δ (n + 1), Y)} (hl : ∀ σ, p.comp (l σ) = σ)
    {l' : C(Δ (n + 2), M) → C(Δ (n + 2), Y)} (hl' : ∀ σ, p.comp (l' σ) = σ)
    {u u' : SC (singular M) R (n + 1)} {b : SC (singular M) R (n + 2)}
    (h : u - u' - sbd (n + 1) b ∈ (onSetCpx R (inS Kᶜ)).N (n + 1)) :
    labels R κ l u - labels R κ l u' ∈ bd R Γ S (n + 2) := by
  have e : labels R κ l u - labels R κ l u' = labels R κ l (u - u' - sbd (n + 1) b) +
      (labels R κ l (sbd (n + 1) b) - d R S (n + 2) (labels R κ l' b)) + d R S (n + 2) (labels R κ l' b) := by
    rw [map_sub, map_sub]; abel
  rw [e]
  exact Submodule.add_mem _ (rel_le_bd _ (Submodule.add_mem _ (labels_mem_rel hK hl h) (labels_sbd_sub_mem_rel hκ hlift hl hl' b))) (d_mem_bd _)

end MathlibExt.CuspChains

end
