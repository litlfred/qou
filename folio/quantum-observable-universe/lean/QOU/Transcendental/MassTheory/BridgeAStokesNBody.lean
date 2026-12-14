import QOU.Transcendental.MassTheory.BridgeAStokesNBody.LagrangianGaugeToKZOfStokes

/-!
# Bridge A without `hL`: the `n`-body connection of `𝒟_∇`, its local monodromy, colour singlets

Workstream W7 of the L2 1-ppQ plan; bean `qou-x09k`, owner goal `qou-ywyq`.

`BridgeADeligneKZ.lagrangian_gauge_to_KZ` takes as hypothesis `hL`: the monodromy of the
Lagrangian connection on `σ_j` *is* Jimbo's `Ř_{j,j+1}(q)`. That is the conclusion Bridge A is
meant to reach, so the theorem is circular as a derivation. It is also stronger than what holds
for KZ itself: the KZ monodromy is only *conjugate* to Jimbo's, after the scalar `e^{2πiκc}`.

This file replaces `hL` by the three postulates P1–P3 of `LagrangianKZIdentification` plus one
named analytic assumption, and proves the rest.

## What is proved (sorry-free, no new axiom)

* **The `n`-body connection.** Under P1 (fibre `V^{⊗n}` over `Conf_n` with the strand
  permutation action `ρ`), P2 (Arnold class with constant residues `M_ab`) and P3 (pair residue
  `M_ab = α + β·ρ(s_ab)`; `schurWeyl_two` derives this on one pair and
  `LagrangianKZInputs.residue_uniform` spreads it to every pair), the connection form
  of `∇` is `nbodyForm (pairResid ρ α β)`. It is the Arnold form of `LagrangianKZ`
  (`nbodyForm_eq_arnoldForm`) and, for `β ≠ 0`, **equals the KZ form** of `KZHolonomy` with
  coupling `κ = β/2` and shift `c = −α/β` (`nbodyForm_eq_kzForm`). Nothing is chosen: `κ` and
  `c` are read off the residue. It is flat on `Conf_n` (`nbodyForm_isFlatOn`).
* **Its local monodromy.** The transport of that form along the half-turn `γ_j` exchanging
  strands `j, j+1`, composed with `ρ(s_j)`, is the KZ holonomy `kzBraidRep ρ (β/2) (−α/β) (σ_j)`
  (`nbody_generator_monodromy`). For `V = ℂ²` and `q = e^{iπβ}` not a root of unity, one
  invertible `W` conjugates all the rescaled generators to Jimbo's `Ř_{j,j+1}(q)`
  (`nbody_monodromy_conj_jimbo`, by the Drinfeld–Kohno theorem already proved in
  `KohnoAssembly`), so each satisfies the Hecke quadratic `B² = (q − q⁻¹)B + 1`
  (`nbody_monodromy_hecke`).
* **Bridge A, non-circular.** `lagrangian_gauge_to_KZ_of_stokes` gives the algebraic gauge to
  KZ with `hL` removed, and `lagrangian_monodromy_conj_jimbo` *derives* the corrected form of
  `hL` (conjugacy to Jimbo after the scalar).
* **Colour singlets.** With a colour index the strand braid is `X = Ř_colour ⊗ B` and satisfies
  a cubic; on the colour singlet `ε_q ⊗ f` it acts as `−q⁻¹ B` (#9130, `X12_singlet`). Given
  the flavour Hecke quadratic proved above, `X` restricted to singlets satisfies
  `(X + 1)(X − q⁻²) = 0` (`singlet_quadratic_12`, `_23`), and the q-exterior singlets are
  exactly the totally q-symmetric flavour states (`lagrangian_singlet_bridge`, using
  `singlet_exterior_iff`). So `b = −qX` on singlets is the Hecke generator, as the plan asks.

## Named assumptions (not proved here)

1. **`StokesToBraiding`.** The monodromy of the Lagrangian's fundamental solution on `σ_j` is
   `ρ(s_j)` times the transport of the `n`-body connection form along `γ_j`. This is the
   non-abelian Stokes step: holonomy of `𝒟_∇` read as the braid monodromy of a flat connection on
   `Conf_n`. `LagrangianKZ.dirac_eq_zero_iff` already shows `𝒟_∇` and `∇` have the same flat
   sections, so the assumption is about `∇`; what is missing is a continuous multiplicative
   integral in Lean and the packaging of analytic transport as an algebraic
   `FundamentalSolution`.
2. **`ColourTubeBraided`.** The strand monodromy on colour ⊗ flavour is `Ř_colour ⊗ B` with
   `B` the flavour monodromy (`conj:colour-tube-monodromy-braided`, bean `qou-et5f`).
3. P1–P3 themselves (as in `LagrangianKZIdentification`), and, for the gauge statement only,
   Deligne full faithfulness and a KZ `FundamentalSolution` with the KZ monodromy (unchanged
   from `BridgeADeligneKZ`).

No empirical number enters. `q` is a free complex parameter, constrained only to not be a root
of unity.

The pair residue `pairResid` and `quad_of_conj` live in `QOU.Core.BridgeAStokesNBody`, same
namespace, same names, over any commutative ring.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987).
-- Ref: [drinfeld1990] Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).

The earlier steps of this file are a chain of modules under `BridgeAStokesNBody/`, one
archimedean step each (issue #12834).

Archimedean step: T1 lagrangian_singlet_bridge
-/

namespace QOU.Mass.BridgeAStokes
open _root_.KZHolonomy QOU.Mass.KohnoAssembly QOU.Mass.BridgeADeligneGauge
open QOU.Mass.BridgeADeligneKZ
open QOU.IwahoriHecke.TensorEmbed QOU.MathlibExt.Braid QOU.SchurWeyl
open Complex Set

/-! ## Colour singlets: the Hecke quadratic survives as `(X + 1)(X − q⁻²) = 0` -/

section Singlet

open QOU.Braiding.ColourFlavourMirror QOU.Braiding.JimboGl3Singlet

variable {K : Type*} [Field K] {M : Type*} [AddCommGroup M] [Module K M]

theorem pure_add (e : T3 K) (f g : M) : Braiding.ColourFlavourMirror.pure e (f + g) = Braiding.ColourFlavourMirror.pure e f + Braiding.ColourFlavourMirror.pure e g := by
  funext a b c; simp [Braiding.ColourFlavourMirror.pure, smul_add]

theorem pure_smul (e : T3 K) (r : K) (f : M) : Braiding.ColourFlavourMirror.pure e (r • f) = r • Braiding.ColourFlavourMirror.pure e f := by
  funext a b c; simp [Braiding.ColourFlavourMirror.pure, smul_comm (e a b c) r f]

theorem singlet_sq_aux (q : K) (hq : q ≠ 0) (B : M →ₗ[K] M) (hB : FlavourHecke q B) (f : M) :
    (-q⁻¹) • B ((-q⁻¹) • B f) = (-(1 - q⁻¹ ^ 2)) • ((-q⁻¹) • B f) + (q⁻¹ ^ 2) • f := by
  rw [map_smul, hB f, Ring.inverse_eq_inv']
  match_scalars <;> field_simp

/-- **On the colour singlet, `X₁₂` satisfies `(X + 1)(X − q⁻²) = 0`** once the flavour
operator satisfies the Hecke quadratic. -/
theorem singlet_quadratic_12 (q : K) (hq : q ≠ 0) (B : M →ₗ[K] M) (hB : FlavourHecke q B)
    (f : M) :
    X12 q B (X12 q B (Braiding.ColourFlavourMirror.pure (eps q) f)) =
      (-(1 - q⁻¹ ^ 2)) • X12 q B (Braiding.ColourFlavourMirror.pure (eps q) f) + (q⁻¹ ^ 2) • Braiding.ColourFlavourMirror.pure (eps q) f := by
  rw [X12_singlet q hq, X12_singlet q hq, ← pure_smul, ← pure_smul, ← pure_add,
    singlet_sq_aux q hq B hB f]

theorem singlet_quadratic_23 (q : K) (hq : q ≠ 0) (B : M →ₗ[K] M) (hB : FlavourHecke q B)
    (f : M) :
    X23 q B (X23 q B (Braiding.ColourFlavourMirror.pure (eps q) f)) =
      (-(1 - q⁻¹ ^ 2)) • X23 q B (Braiding.ColourFlavourMirror.pure (eps q) f) + (q⁻¹ ^ 2) • Braiding.ColourFlavourMirror.pure (eps q) f := by
  rw [X23_singlet q hq, X23_singlet q hq, ← pure_smul, ← pure_smul, ← pure_add,
    singlet_sq_aux q hq B hB f]

/-- **Named assumption: the colour tube is braided.** The strand monodromies `T₁, T₂` on
colour ⊗ flavour are `Ř_colour ⊗ B₁` and `Ř_colour ⊗ B₂`, with `B_i` the flavour monodromy
(`conj:colour-tube-monodromy-braided`, bean `qou-et5f`). A hypothesis, not a theorem. -/
def ColourTubeBraided (q : K) (B₁ B₂ : M →ₗ[K] M) (T₁ T₂ : St M → St M) : Prop :=
  T₁ = X12 q B₁ ∧ T₂ = X23 q B₂

end Singlet

section SingletBridge

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

open QOU.Braiding.ColourFlavourMirror QOU.Braiding.JimboGl3Singlet

variable {α β : ℂ}

/-- **Bridge A on colour singlets (three strands).** Under P1–P3 for flavour, the named
assumption `ColourTubeBraided` for colour, and `q = e^{iπβ}` not a root of unity:
* each strand monodromy, restricted to colour singlets, satisfies `(X + 1)(X − q⁻²) = 0`;
* a singlet `ε_q ⊗ f` is q-exterior iff `f` is totally q-symmetric for the derived flavour
  monodromies.
The flavour monodromies are the Jimbo-normalised transports of the `n`-body form; their Hecke
quadratic is proved above (`nbody_monodromy_hecke`), not assumed. -/
theorem lagrangian_singlet_bridge (hβ : β ≠ 0)
    (hκ : GenericParameter.NotRootOfUnity (qC (β / 2))) (U : Fin 2 → ℝ → Mat 2)
    (hU : ∀ j, IsTransport (nbodyForm (pairResid permRep α β)) (genPath j) (genPath' j) (U j))
    (T₁ T₂ : St ((Fin 3 → Fin 2) → ℂ) → St ((Fin 3 → Fin 2) → ℂ))
    (hCT : ColourTubeBraided (qC (β / 2))
      (flav (jimboNormalised α β (genMonodromy permRep (U 0) 0)))
      (flav (jimboNormalised α β (genMonodromy permRep (U 1) 1))) T₁ T₂)
    (f : (Fin 3 → Fin 2) → ℂ) :
    T₁ (T₁ (Braiding.ColourFlavourMirror.pure (eps (qC (β / 2))) f)) =
        (-(1 - (qC (β / 2))⁻¹ ^ 2)) • T₁ (Braiding.ColourFlavourMirror.pure (eps (qC (β / 2))) f) +
          ((qC (β / 2))⁻¹ ^ 2) • Braiding.ColourFlavourMirror.pure (eps (qC (β / 2))) f ∧
      T₂ (T₂ (Braiding.ColourFlavourMirror.pure (eps (qC (β / 2))) f)) =
        (-(1 - (qC (β / 2))⁻¹ ^ 2)) • T₂ (Braiding.ColourFlavourMirror.pure (eps (qC (β / 2))) f) +
          ((qC (β / 2))⁻¹ ^ 2) • Braiding.ColourFlavourMirror.pure (eps (qC (β / 2))) f ∧
      ((T₁ (Braiding.ColourFlavourMirror.pure (eps (qC (β / 2))) f) = -Braiding.ColourFlavourMirror.pure (eps (qC (β / 2))) f ∧
          T₂ (Braiding.ColourFlavourMirror.pure (eps (qC (β / 2))) f) = -Braiding.ColourFlavourMirror.pure (eps (qC (β / 2))) f) ↔
        (flav (jimboNormalised α β (genMonodromy permRep (U 0) 0)) f = qC (β / 2) • f ∧
          flav (jimboNormalised α β (genMonodromy permRep (U 1) 1)) f = qC (β / 2) • f)) := by
  have hq := qC_ne_zero (β / 2)
  obtain ⟨h1, h2⟩ := hCT
  subst h1 h2
  have H : ∀ j : Fin 2, FlavourHecke (qC (β / 2))
      (flav (jimboNormalised α β (genMonodromy permRep (U j) j))) := fun j =>
    flavourHecke_of_matrix (by rw [Ring.inverse_eq_inv']; exact nbody_monodromy_hecke hβ hκ U hU j)
  exact ⟨singlet_quadratic_12 _ hq _ (H 0) f, singlet_quadratic_23 _ hq _ (H 1) f,
    singlet_exterior_iff _ hq _ _ f⟩

end SingletBridge

end QOU.Mass.BridgeAStokes
