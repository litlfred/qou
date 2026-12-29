import MathlibExt.SubdivisionDetection
import MathlibExt.AffineSimplicialEmbedding

/-!
# From a local formula to a global one, for a cocycle on a space with cone points

Let `I` be a cochain that vanishes on boundaries, and `K` a cochain on simplices in the base of a cone (for instance the pairs of a cone point
and a simplex) with `K ∘ ∂ = I ∘ π`, where `π` forgets the cone point. Suppose that on small simplices `I = Λ ∘ ∂` and `K = Λ ∘ π - Λ' ∘ ∂`.
Let `e` and `t` be chains such that `∂e + πt` and `∂t` lie in submodules on which the invariant cochains vanish. Then `I e + K t` is
`-Λ'` of the subdivided boundary of `t` (`local_to_global`).

So a cocycle of a group that is locally a coboundary takes on a cycle a value that only depends on the cone points. No triangulation has to be
subdivided by hand.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SubdivisionCone

open Finsupp MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SubdivisionDetection
  MathlibExt.AffineSimplicialEmbedding

universe u

variable {k : Type*} [CommRing k] {A A' : AffineSimplicial.{u}} {G : Type*} [AddCommGroup G] [Module k G]

/-- Push the simplices of a chain forward. -/
def fwd (k : Type*) [CommRing k] (h : Hom A' A) (n : ℕ) : SC A' k n →ₗ[k] SC A k n := lmapDomain k k (h.f (n := n))

theorem fwd_ev (h : Hom A' A) {n p : ℕ} (σ : A'.S p) (y : MathlibExt.ConeSubdivisionChains.Ch k (MathlibExt.LinearSimplices.Δ p) n) :
    fwd k h n (ev σ n y) = ev (h.f σ) n y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single w c => rw [← mul_one c, ← smul_eq_mul, ← smul_single, map_smul, map_smul, map_smul, ev_single, ev_single, fwd, lmapDomain_apply,
      mapDomain_single, h.f_act]

theorem fwd_sS (h : Hom A' A) (n : ℕ) (y : SC A' k n) : fwd k h n (sS n y) = sS n (fwd k h n y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single σ c => rw [← mul_one c, ← smul_eq_mul, ← smul_single, map_smul, map_smul, map_smul, map_smul, sS_single, fwd_ev, fwd,
      lmapDomain_apply, mapDomain_single, sS_single]

theorem fwd_sT (h : Hom A' A) (n : ℕ) (y : SC A' k n) : fwd k h (n + 1) (sT n y) = sT n (fwd k h n y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single σ c => rw [← mul_one c, ← smul_eq_mul, ← smul_single, map_smul, map_smul, map_smul, map_smul, sT_single, fwd_ev, fwd,
      lmapDomain_apply, mapDomain_single, sT_single]

variable {m : ℕ} {I : SC A k (m + 2) →ₗ[k] G} {K : SC A' k (m + 1) →ₗ[k] G}

/-- **The value on a relative cycle does not change under subdivision.** -/
theorem value_sS_pow (h : Hom A' A) (hI : ∀ y, I (sbd (m + 2) y) = 0) (hK : ∀ y, K (sbd (m + 1) y) = I (fwd k h (m + 2) y))
    {D : Submodule k (SC A k (m + 1))} {D' : Submodule k (SC A' k m)} (hD : ∀ y ∈ D, sS (m + 1) y ∈ D ∧ I (sT (m + 1) y) = 0)
    (hD' : ∀ y ∈ D', sS m y ∈ D' ∧ K (sT m y) = 0) (r : ℕ) {e : SC A k (m + 2)} {t : SC A' k (m + 1)}
    (he : sbd (m + 1) e + fwd k h (m + 1) t ∈ D) (ht : sbd m t ∈ D') :
    I ((sS (m + 2) ^ r) e) + K ((sS (m + 1) ^ r) t) = I e + K t := by
  induction r generalizing e t with
  | zero => simp
  | succ r ih =>
    have h1 := congrArg I (sbd_sT_add_sT_sbd (m + 1) e)
    have h2 := congrArg K (sbd_sT_add_sT_sbd m t)
    have h3 := (hD _ he).2
    rw [map_add, hI, zero_add, map_sub] at h1
    rw [map_add, (hD' _ ht).2, add_zero, map_sub, hK, fwd_sT] at h2
    rw [map_add, map_add, h1, h2] at h3
    rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih]
    · refine (sub_eq_zero.1 (Eq.trans ?_ h3)).symm; abel
    · rw [sbd_sS, fwd_sS, ← map_add]; exact (hD _ he).1
    · rw [sbd_sS]; exact (hD' _ ht).1

/-- **From a local formula to a global one.** -/
theorem local_to_global (h : Hom A' A) (hI : ∀ y, I (sbd (m + 2) y) = 0) (hK : ∀ y, K (sbd (m + 1) y) = I (fwd k h (m + 2) y))
    {D : Submodule k (SC A k (m + 1))} {D' : Submodule k (SC A' k m)} (hD : ∀ y ∈ D, sS (m + 1) y ∈ D ∧ I (sT (m + 1) y) = 0)
    (hD' : ∀ y ∈ D', sS m y ∈ D' ∧ K (sT m y) = 0) {Λ : SC A k (m + 1) →ₗ[k] G} {Λ' : SC A' k m →ₗ[k] G} (hΛ : ∀ y ∈ D, Λ y = 0)
    {V : Sieve A} {W : Sieve A'} (hV : ∀ σ : A.S (m + 2), V.P σ → I (single σ 1) = Λ (sbd (m + 1) (single σ 1)))
    (hW : ∀ τ : A'.S (m + 1), W.P τ → K (single τ 1) = Λ (fwd k h (m + 1) (single τ 1)) - Λ' (sbd m (single τ 1)))
    {e : SC A k (m + 2)} {t : SC A' k (m + 1)} (hVe : ∃ R, ∀ r, R ≤ r → (sS (m + 2) ^ r) e ∈ Csm V k (m + 2))
    (hWt : ∃ R, ∀ r, R ≤ r → (sS (m + 1) ^ r) t ∈ Csm W k (m + 1)) (he : sbd (m + 1) e + fwd k h (m + 1) t ∈ D) (ht : sbd m t ∈ D') :
    ∃ R, ∀ r, R ≤ r → I e + K t = -Λ' ((sS m ^ r) (sbd m t)) := by
  obtain ⟨R, hR⟩ := hVe
  obtain ⟨R', hR'⟩ := hWt
  have sbdp : ∀ {X : AffineSimplicial.{u}} (n r : ℕ) (y : SC X k (n + 1)), sbd n ((sS (n + 1) ^ r) y) = (sS n ^ r) (sbd n y) := fun n r => by
    induction r with
    | zero => intro y; simp
    | succ r ih => intro y; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, sbd_sS]
  have fp : ∀ (r : ℕ) (y : SC A' k (m + 1)), fwd k h (m + 1) ((sS (m + 1) ^ r) y) = (sS (m + 1) ^ r) (fwd k h (m + 1) y) := fun r => by
    induction r with
    | zero => intro y; simp
    | succ r ih => intro y; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, fwd_sS]
  have Dp : ∀ (r : ℕ), ∀ y ∈ D, (sS (m + 1) ^ r) y ∈ D := fun r => by
    induction r with
    | zero => intro y hy; simpa using hy
    | succ r ih => intro y hy; rw [pow_succ, Module.End.mul_apply]; exact ih _ (hD y hy).1
  refine ⟨max R R', fun r hr => ?_⟩
  have a1 : I ((sS (m + 2) ^ r) e) = Λ (sbd (m + 1) ((sS (m + 2) ^ r) e)) := by
    have := apply_of_mem (I := I - Λ.comp (sbd (m + 1))) (V := V) (fun σ hσ => sub_eq_zero.2 (hV σ hσ)) (hR r ((le_max_left _ _).trans hr))
    exact sub_eq_zero.1 this
  have a2 : K ((sS (m + 1) ^ r) t) = Λ (fwd k h (m + 1) ((sS (m + 1) ^ r) t)) - Λ' (sbd m ((sS (m + 1) ^ r) t)) := by
    have := apply_of_mem (I := K - (Λ.comp (fwd k h (m + 1)) - Λ'.comp (sbd m))) (V := W) (fun σ hσ => sub_eq_zero.2 (hW σ hσ))
      (hR' r ((le_max_right _ _).trans hr))
    exact sub_eq_zero.1 this
  have a3 := hΛ _ (Dp r _ he)
  rw [← value_sS_pow h hI hK hD hD' r he ht, a1, a2, sbdp, sbdp, fp, ← add_sub_assoc, ← map_add, ← map_add, a3, zero_sub]

end MathlibExt.SubdivisionCone
