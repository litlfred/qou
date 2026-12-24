import QOU.Transcendental.MassTheory.BridgeAP2Regular.KzOfRegularSingular
import QOU.Transcendental.MassTheory.BridgeAStokesNBody

/-!
# Bridge A, gap 4: two-body locality (P2) from regular singularity, and where Deligne enters

Workstream W7 of the L2 1-ppQ plan (gap 4 of the Stokes-to-Hecke bridge); bean `qou-x09k`.
Companion to `BridgeAStokesNBody`, which takes P1–P3 as hypotheses.

## 1. The triple-collision gap in P2 (`n ≥ 4`)

The written P2 argument (audit `qou-derivation-chain/bridge-a/a2-lagrangian-kz.md`, §P2) assumes

* (a) logarithmic poles along the diagonals (Saito's condition),
* (b) Reeb (Euler-dilation) invariance,
* (c) *regular residues*: the residue along `z_m = z_j` has no pole when a third point arrives.

From (a)–(c) the residues are constant (`LagrangianKZ.eval_const_of_dilation_invariant`). For
`n = 3`, (c) follows from translation invariance; for `n ≥ 4` it does not. Measured exactly
(rational arithmetic, `computations/bridge_a/p2_triple_collision_probe.py`): at `n = 4` the
scalar forms satisfying (a), (b), translation invariance and `ι_T ω = 0` form a 10-dimensional
space, of which the Arnold forms `Σ c_ij dlog(z_i − z_j)` are 6 dimensions. The 4 extra
directions have residues with poles at triple collisions: the probe's element with
`P₁ = −(z₁ − z₄)²` has residue `−(z₂ − z₄)/(z₂ − z₃)` along `z₁ = z₂`, with a pole at the
triple collision `z₁ = z₂ = z₃`. So (c) is a genuine extra condition on the class, not a
consequence of (a)–(b).

In the same probe, flatness removes the 4 extra directions in every case tried: closed scalar
forms, abelian twists `dη + λ ∧ η = 0` (generic and one resonant `λ`), and first-order flat
deformations of KZ on the 2-dimensional irreducible representation of `S₄` at
`κ ∈ {3/7, 1/3, 1/2, 1}` (the last three resonant). This is evidence that flatness implies (c).
It is not a proof (it is first order, one representation, `n = 4`), and it is not used below.

## 2. What replaces (c): log poles on the collision compactification (one cited input)

Write `Conf_n⁰ = Conf_n / translations ≅ ℂ^* × M_{0,n+1}` (scale `t = z₁ − z₂`, and the
projective class of the configuration). It has the normal-crossings compactification
`P¹ × M̄_{0,n+1}`, whose boundary divisors are: total collision (`t = 0`), points flying apart
(`t = ∞`), and one divisor for every sub-collision `S ⊆ {1, …, n}`, `|S| ≥ 2`. The triple
collisions are among these divisors.

**Cited theorem** (`ArnoldSpan` below). Every global logarithmic 1-form on
`P¹ × M̄_{0,n+1}` pulls back to `Conf_n` as a constant combination of the forms
`dlog(z_i − z_j)`. Proof outline, from the literature:

* global logarithmic forms on a smooth compactification with normal-crossings boundary are
  closed, and the space of global logarithmic 1-forms is `F¹H¹` of the open variety
  (Deligne, *Théorie de Hodge II*, §3.2);
* `H¹(Conf_n, ℂ)` is spanned by the classes of `dlog(z_i − z_j)`, which are logarithmic on the
  compactification (Arnold 1969), so `F¹H¹ = H¹` and the dlog forms already fill the space;
* on `P¹`, the only global logarithmic form with poles at `0, ∞` is `c·dt/t`, and
  `dt/t = dlog(z₁ − z₂)`.

What the citation asks of the Lagrangian connection is a **modelling input**, stated plainly:
*the trivialisation of P1 extends over `P¹ × M̄_{0,n+1}` with logarithmic poles along every
boundary divisor.* That is regular singularity at all collisions, including triple ones, and at
infinity. The corpus does not state it. It is the same regularity that Deligne's
Riemann–Hilbert correspondence needs, so P2 and the Riemann–Hilbert step now rest on one input
instead of two. Reeb invariance (b) is no longer assumed: it follows, because every form in the
span is dilation invariant.

## What is proved here (sorry-free, no new axiom)

* `nbody_of_components`: if every scalar component `φ ∘ Ω` (`φ` a linear functional) of an
  `A`-valued form lies in a class with the Arnold-span property, then `Ω` is an `n`-body form
  `nbodyForm M` with **constant** residues `M_ab ∈ A`. This holds for every `n`: the cited
  input is about scalar forms, and the vector-valued step is a basis expansion.
* `nbodyForm_congr_offDiag`, `nbodyForm_residue_unique`: the residues are determined by the
  form off the diagonal, so P3 can be imposed on them without ambiguity.
* `kz_of_regular_singular`: Arnold span on components plus P3 on the residues gives
  `Ω = kzForm ρ (β/2) (−α/β)` on `Conf_n`. This is P2 + P3 ⇒ KZ, with P2 replaced by the
  regularity input.
* `gauge_one_of_form_eq`: in the algebraic setting of `BridgeADeligneGauge`, if the two
  connection matrices are equal then `g = 1` is an algebraic gauge between them.

## Where Deligne full faithfulness is needed, and where it is not

On the route through P1–P3 the Lagrangian connection form **is** the KZ form
(`BridgeAStokes.nbodyForm_eq_kzForm`, and `kz_of_regular_singular` here), so the gauge to KZ is
the identity (`gauge_one_of_form_eq`). `DeligneFullyFaithful` is not used. It enters only on
route B (`BridgeADeligneGauge.gauge_of_conj_monodromy`), which assumes nothing about the form
and only that the monodromy is conjugate to KZ's.

On route B, a Lean proof of full faithfulness is not feasible with current Mathlib: it needs
moderate-growth estimates for flat sections near a normal-crossings divisor, the Riemann
extension theorem in several variables, and algebraicity of meromorphic functions on a
projective variety (GAGA). The statement to cite is Deligne, *Équations différentielles à
points singuliers réguliers*, LNM 163 (1970), Ch. II, Théorème 5.9: on a smooth complex
algebraic variety, `(E, ∇) ↦ E^∇` is an equivalence between algebraic vector bundles with
regular-singular integrable connection and local systems. Full faithfulness of that functor,
applied to `Hom(∇₁, ∇₂)`, is exactly `DeligneFullyFaithful`. Both connections must be
regular singular; for the Lagrangian one that is again the modelling input of §2.

No empirical number enters. `q`, `α`, `β` are free complex parameters.

-- Ref: [deligne1970] Deligne, Équations différentielles à points singuliers réguliers, LNM 163.
-- Ref: [deligne1971] Deligne, Théorie de Hodge II, Publ. Math. IHÉS 40 (1971), §3.2.
-- Ref: [arnold1969] Arnold, The cohomology ring of the colored braid group, Mat. Zametki 5.

This file is split into a chain under `BridgeAP2Regular/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/

namespace QOU.Mass.BridgeAP2
open QOU.Mass.BridgeAStokes _root_.KZHolonomy
section Scalar
variable {n : ℕ}

/-- The Arnold forms themselves have the span property: the hypothesis is satisfiable. -/
theorem arnoldSpan_range :
    ArnoldSpan (Set.range (scalarArnold (n := n))) := by
  rintro _ ⟨c, rfl⟩
  exact ⟨c, fun _ _ _ => rfl⟩
end Scalar
section Vector
variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

end Vector

/-! ## On the P1–P3 route the gauge to KZ is the identity: no Deligne -/

section Gauge

open QOU.Mass.BridgeADeligneGauge

variable {S : Type*} [CommRing S] {N : Type*} [Fintype N] [DecidableEq N] {ι : Type*}

/-- If the two connection matrices agree, `g = 1` is an algebraic gauge between them, over any
`R`. This is what P1–P3 give for the Lagrangian connection and KZ; `DeligneFullyFaithful` is
not needed on that route. -/
theorem gauge_one_of_form_eq (D : ι → Derivation ℤ S S) (R : Type*) [CommRing R] [Algebra R S]
    {ωKZ ωL : ι → Matrix N N S} (h : ωL = ωKZ) :
    ∃ g gInv : Matrix N N R, g * gInv = 1 ∧ gInv * g = 1 ∧
      ∀ j, (g.map (algebraMap R S)).map (D j)
        = ωL j * g.map (algebraMap R S) - g.map (algebraMap R S) * ωKZ j := by
  refine ⟨1, 1, Matrix.mul_one 1, Matrix.mul_one 1, fun j => ?_⟩
  rw [Matrix.map_one _ (map_zero _) (map_one _), map_one_der, Matrix.mul_one, Matrix.one_mul, h,
    sub_self]

end Gauge

end QOU.Mass.BridgeAP2
