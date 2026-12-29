import QOU.Transcendental.MathlibExt.StokesLie.Lie.ZpowEqOne

/-!
# The sheaf of Lie algebras of the Stokes sheaf

Its sections, the holomorphic sections of the bundle, and the fact that flatness is automatic.

-- Ref: [sauloy2004] https://arxiv.org/abs/math/0409393 (sections 2.1 and 2.2)

Archimedean step: T2 lieSection_iff
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

/-- `s` is a holomorphic section over `D ⊆ E_q` of the bundle associated with
`⊕_{S i j} Hom(P_j, P_i)`: it lifts to a holomorphic `X` on the preimage of `D` in `ℂ*`. -/
def IsSection (q : ℂˣ) (S : ι → ι → Prop) (D : Set (ℂˣ ⧸ Subgroup.zpowers q))
    (s : ℂˣ ⧸ Subgroup.zpowers q → M.Total q S) : Prop :=
  (∀ v ∈ D, M.proj q S (s v) = v) ∧
    ∃ X : ℂˣ → M.Fib S, (∀ p, HoloOn (QuotientGroup.mk ⁻¹' D) fun z => X z p) ∧
      ∀ z : ℂˣ, (z : ℂˣ ⧸ Subgroup.zpowers q) ∈ D → s z = M.cls q S z (X z)

/-- The sections over the sector `U` of the sheaf of nilpotent Lie algebras with blocks in `S`:
holomorphic, infinitely flat, supported on the blocks of `S`, and with `(σ_q f) A₀ = A₀ f`.
For `S = (<)` this is the sheaf `λ_I(M₀)`: `I + f` is a section of the Stokes sheaf. -/
structure LieSection (q : ℂˣ) (S : ι → ι → Prop) (U : Set ℂˣ)
    (f : ℂˣ → ∀ i j : ι, V j →L[ℂ] V i) : Prop where
  support : ∀ z ∈ U, ∀ i j, ¬ S i j → f z i j = 0
  holo : ∀ i j, HoloOn U fun z => f z i j
  flat : ∀ i j, InfFlat q U fun z => f z i j
  shift : ∀ z ∈ U, q * z ∈ U → ∀ i j,
    (f (q * z) i j).comp (M.phi z j : V j →L[ℂ] V j) = (M.phi z i : V i →L[ℂ] V i).comp (f z i j)

/-- Flatness is automatic: only the equation, holomorphy and the support are needed. -/
theorem lieSection_iff {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) {S : ι → ι → Prop}
    (hS : ∀ i j, S i j → i < j) {U : Set ℂˣ} (hU : Inv q U)
    (f : ℂˣ → ∀ i j : ι, V j →L[ℂ] V i) :
    M.LieSection q S U f ↔ (∀ z ∈ U, ∀ i j, ¬ S i j → f z i j = 0) ∧
      (∀ i j, HoloOn U fun z => f z i j) ∧
      ∀ i j, Solves q U (M.slope i - M.slope j) (M.homConst i j) fun z => f z i j := by
  refine ⟨fun h => ⟨h.support, h.holo, fun i j => (M.solves_iff q U f i j).2 fun z hz hq =>
    h.shift z hz hq i j⟩, fun ⟨h1, h2, h3⟩ => ⟨h1, h2, fun i j => ?_, fun z hz hq i j =>
    (M.solves_iff q U f i j).1 (h3 i j) z hz hq⟩⟩
  by_cases hij : S i j
  · have h4 := h3 i j
    rw [← M.homConstL_eq] at h4
    exact h4.infFlat hq hU (sub_pos.2 (M.slope_anti (hS i j hij))) (h2 i j).continuousOn
  · intro K hK _ N
    refine ⟨0, fun z hz m => ?_⟩
    change ‖f (back q m z) i j‖ ≤ _
    rw [h1 _ (hU.back (hK hz) m) i j hij]
    simp

end Graded

end MathlibExt.StokesLie
