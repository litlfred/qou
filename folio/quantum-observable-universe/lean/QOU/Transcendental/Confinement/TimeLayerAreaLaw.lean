import QOU.StandardModel.CubicalTimeLayers
import QOU.Transcendental.Confinement.LayersBound

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The area law from the time links alone

A lattice gauge theory on `(ℤ × ℤ) × T` with a compact gauge group that has a central `ZMod p`, and
plaquette weights `f (hol q)` that form a `Coupling` with constant `c`. A link lies in at most
`m = 2 #D + 2` plaquettes. If `α = c m < 1`, a Wilson loop of nonzero central charge along the
`Rt × Rx` rectangle is at most

  `B (2 α ^ (Rx - 1) / (1 - α)) ^ Rt`

times the partition function, on every finite set `Λ` of plaquettes (`time_layer_area_law`).

The condition is `c m < 1` and not `3 c m < 1`, because in a layer of time links each plaquette joins
a link to one other link and not to three.

Archimedean step: T3 `time_layer_area_law`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset LocalWeightRatio
open PeelingAreaBound hiding star
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.StandardModel.CubicalTimeLayers
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

/-- **Area law from the decay in a layer of time links.** -/
theorem time_layer_area_law {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [FirstCountableTopology G] {p : ℕ} [Fact p.Prime] (z : CentralHom p G)
    {T D : Type*} [AddCommGroup T] [DecidableEq T] [Countable T] [Fintype D] [LinearOrder D]
    {ε : D → T} {f χ : C(G, ℝ)} {c : ℝ}
    (C : Coupling (linkAverage (Edge T D) G) (links ε) (fun q => ofHol f (pword ε q.1)) c)
    (hα : c * (2 * Fintype.card D + 2 : ℕ) < 1) {B : ℝ} (hB : ∀ g, |χ g| ≤ B)
    (hsum : ∀ g, ∑ v : ZMod p, χ (z.φ v * g) = 0) (Λ : Finset (Cell T D)) (Rt : ℕ) {Rx : ℕ}
    (hR : 1 ≤ Rx) :
    |linkIntegral (Edge T D) G ((∏ q ∈ Λ, ofHol f (pword ε q.1)) * ofHol χ (rword T D Rt Rx))| ≤
      B * (2 * ((c * (2 * Fintype.card D + 2 : ℕ)) ^ (Rx - 1) /
        (1 - c * (2 * Fintype.card D + 2 : ℕ)))) ^ Rt *
        linkIntegral (Edge T D) G (∏ q ∈ Λ, ofHol f (pword ε q.1)) := by
  haveI : Countable D := Finite.to_countable
  have hs (f' : C(G, ℝ)) (w : List (Edge T D × Bool)) (a : Edge T D → ZMod p)
      (U : Edge T D → G) : ofHol f' w ((fun e => z.φ (a e)) * U) =
        f' (z.φ (pair a (wch p w)) * hol w U) := by
    rw [← hol_central]; rfl
  have main := layers_bound (linkAverage (Edge T D) G) (fun S => layerAverage S)
    (edges := links ε) (star := around ε) (mem_around ε) (card_around_le ε) C hα (Λ := Λ)
    (layer ε Λ Rx) (fun i q _ => card_inter_layer_le ε Λ Rx i q) dist (Rx - 1)
    (fun i q _ k hk l hl hk' hl' => dist_le_succ ε Λ Rx i q hk hl hk' hl')
    (fun i j hij => disjoint_layer ε Λ Rx hij) (fun q _ i j hij => one_layer ε Λ Rx q hij)
    (fun i (v : ZMod p) e => z.φ (twist ε Λ Rx i v e)) (fun i v e g => z.central _ g)
    (fun i v e he => by
      change z.φ (twist ε Λ Rx i v e) = 1
      rw [show twist ε Λ Rx i v e = 0 from if_neg he, z.map_zero])
    (fun i v q hq l hl hl' hd U => by
      rw [hs, wch_pword, pair_twist_plaquette ε v hq hl hl' hd, z.map_zero, one_mul]; rfl)
    (near T D) (fun i => rfl) (range Rt) (K := ofHol χ (rword T D Rt Rx)) (D := B)
    (fun U => hB _)
    (fun i _ U U' hU => congrArg χ (hol_congr fun e he => hU e (rword_layer ε Λ Rt Rx i he)))
    (fun i hi U => by
      rw [← hsum (hol (rword T D Rt Rx) U)]
      exact sum_congr rfl fun v _ => by
        rw [hs, pair_twist_loop ε Λ (mem_range.1 hi) hR])
  rwa [card_range] at main

end QOU.Transcendental.Confinement.HeatBath
