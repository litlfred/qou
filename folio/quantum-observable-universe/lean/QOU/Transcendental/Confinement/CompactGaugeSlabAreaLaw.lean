import QOU.StandardModel.SlabCentralFlux
import QOU.Transcendental.Confinement.CompactGaugeHaarModel

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The area law on a lattice of fixed width, for every plaquette weight

`G` is a compact group with a central copy of `ZMod p`. The lattice is `(ℤ × ℤ) × T`, in any
dimension, and `Λ` is a finite set of plaquettes whose members parallel to the first two directions
sit at heights in a finite set `S ⊆ T`. The plaquette weight `f` is continuous and nonnegative, and
a central rotation of a plaquette costs at most a factor `δ`: `δ f(g) ≤ f(z g)`.

`slab_area_law`: a Wilson loop of nonzero central charge along the `Rt × Rx` rectangle is at most
`D (1 - δ ^ #S) ^ (Rt Rx)` times the partition function. There is no smallness condition on `f`,
and no constant that grows with the perimeter. The rate depends on the width `#S` and tends to zero
as the width grows, so nothing follows for the lattice that is infinite in all directions.

Archimedean step: T3 `slab_area_law`
-/

namespace QOU.Transcendental.Confinement.CompactGaugeSlabAreaLaw

open Finset CentralFluxSum
open PeelingAreaBound hiding star
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.StandardModel.SlabCentralFlux
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
  {p : ℕ} [Fact p.Prime]
variable {T D : Type*} [AddCommGroup T] [DecidableEq T] [Fintype D] [LinearOrder D]

/-- **Area law on a lattice of fixed width, with no condition on the coupling.** -/
theorem slab_area_law (z : CentralHom p G) (ε : D → T) {Λ : Finset (Plaq T D)} {S : Finset T}
    (hS : ∀ x t, Plaq.par x t ∈ Λ → t ∈ S) (Rt Rx : ℕ) (f χ : C(G, ℝ)) {δ B : ℝ}
    (h0 : 0 ≤ δ) (h1 : δ ≤ 1) (hf : ∀ g, 0 ≤ f g)
    (hδ : ∀ v v' g, δ * f (z.φ v * g) ≤ f (z.φ v' * g)) (hB : ∀ g, |χ g| ≤ B)
    (hsum : ∀ g, ∑ v : ZMod p, χ (z.φ v * g) = 0) :
    |linkIntegral (Edge T D) G ((∏ q : Λ, ofHol f (pword ε q.1)) *
        ofHol χ (rword T D Rt Rx))| ≤
      B * (1 - δ ^ S.card) ^ (Rt * Rx) *
        linkIntegral (Edge T D) G (∏ q : Λ, ofHol f (pword ε q.1)) := by
  have hs (f' : C(G, ℝ)) (w : List (Edge T D × Bool)) (c : Edge T D → ZMod p)
      (U : Edge T D → G) : shift (fun e => z.φ (c e)) (ofHol f' w) U =
        f' (z.φ (pair c (wch p w)) * hol w U) := by
    rw [← hol_central]; rfl
  have hm : FluxModel (K := ℝ) (fun q : Λ => under Rt Rx q.1) (linkIntegral (Edge T D) G)
      (fun U => (ContinuousMap.evalAlgHom ℝ ℝ U : C(Edge T D → G, ℝ) →ₐ[ℝ] ℝ).toRingHom)
      (fun q : Λ => ofHol f (pword ε q.1)) (ofHol χ (rword T D Rt Rx))
      (fun U q v => f (z.φ v * hol (pword ε q.1) U))
      (fun U v => χ (z.φ v * hol (rword T D Rt Rx) U))
      (fun k => shift fun e => z.φ (fluxLinks k e)) δ B :=
    { ev_const := fun _ _ => rfl
      I_nonneg := fun g hg => (linkMean (Edge T D) G).nonneg g hg
      I_smul := (linkMean (Edge T D) G).smul
      I_τ := fun _ _ => (linkMean (Edge T D) G).shift_eq _ _
      ev_w := fun U k q => (hs _ _ _ U).trans (by rw [wch_pword, pair_fluxLinks_bd])
      ev_W := fun U k => (hs _ _ _ U).trans (by rw [wch_rword, pair_fluxLinks_loop ε])
      f_nonneg := fun _ _ _ => hf _
      δ_nonneg := h0
      δ_le_one := h1
      f_change := fun _ _ v v' => hδ v v' _
      χ_le := fun _ _ => hB _
      χ_sum := fun _ => hsum _ }
  have h := flux_area_bound hm (card_above_le hS)
  rwa [card_square] at h

end QOU.Transcendental.Confinement.CompactGaugeSlabAreaLaw
