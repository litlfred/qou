import CompactQuantumMetrics.UniverseModels
import MathlibExt.NoetherAxioms

/-!
# Quantum observable universes with the Noether axioms on the strand

`NoetherUniverse` is the definition of the paper: a model of a quantum universe with W0 and W1 and a
fundamental strand of degree two, where a fundamental strand satisfies N0, N1, N2, W2 and W3
(`MathlibExt.Noether.FundamentalStrand`). `ObservableUniverse.toNoether` builds one from an
`ObservableUniverse` whose strand satisfies N0, N1 and N2.
-/

set_option autoImplicit false

universe u v u' v' w

open CategoryTheory MonoidalCategory MonObj ComonObj MathlibExt.TimeSymmetric

namespace QOU.Core.FunctorialModels

/-- **Quantum observable universe**: a model of a quantum universe with W0 and W1, and a fundamental strand of
degree two. The axioms N0, N1, N2, W2 and W3 are about the strand. -/
structure NoetherUniverse (R : Type w) [CommRing R] extends UniverseModel.{u, v, u', v', w} R where
  /-- **W0 (Antiparticles)**: every object with finitely generated projective fibre has duals. -/
  rigid : ∀ W : D, Module.Finite R (fibre.obj W) → Module.Projective R (fibre.obj W) →
    Nonempty (HasLeftDual W) ∧ Nonempty (HasRightDual W)
  /-- An antiparticle keeps the time of its particle, `T_{X^∨} = (T_X)^∨`. -/
  time_dual : DualsKeepTime base.C
  /-- **W1 (Detectability)**: the integral. -/
  integral : base.A ⟶ 𝟙_ base.C
  integral_left : LeftInvariant integral
  integral_right : RightInvariant integral
  /-- The integral detects every element: if `∫ab = 0` for every `b`, then `a = 0`. -/
  detects : ∀ a, (∀ b, toUniverseModel.pair integral a b = 0) → a = 0
  /-- The strand `V`. -/
  fundamental : base.C
  /-- **`V` is a fundamental strand**: a volume form with N0, N1, N2, W2 and W3. -/
  strand : MathlibExt.Noether.FundamentalStrand transcribe fibre fundamental
  /-- Its degree is two. -/
  strand_degree : strand.degree = 2

variable {R : Type w} [CommRing R]

/-- An observable universe whose strand satisfies N0, N1 and N2. -/
def ObservableUniverse.toNoether (M : ObservableUniverse.{u, v, u', v', w} R)
    (h : MathlibExt.Noether.NoetherAxioms M.fibre M.strand.form)
    (h1 : MathlibExt.Noether.HiddenFree (M.transcribe.obj M.fundamental)) : NoetherUniverse.{u, v, u', v', w} R :=
  { M.toUniverseModel with
    rigid := M.rigid
    time_dual := M.time_dual
    integral := M.integral
    integral_left := M.integral_left
    integral_right := M.integral_right
    detects := M.detects
    fundamental := M.fundamental
    strand :=
      { form := M.strand.form
        turn := M.strand.turn
        crossing := M.strand.crossing
        noether := h
        hidden := h1
        antisymmetric := M.strand.antisymmetric
        chirality := M.strand.chirality }
    strand_degree := M.strand_degree }

/-- The fibre of `V` has rank two. -/
theorem NoetherUniverse.rank_eq_two (M : NoetherUniverse.{u, v, u', v', w} R) {n : ℕ}
    (b : Module.Basis (Fin n) R (M.fibre.obj (M.transcribe.obj M.fundamental))) : n = 2 :=
  (M.strand.degree_and_size b).2.2.1 M.strand_degree

end QOU.Core.FunctorialModels
