import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TensorMonodromyRev
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.StrandMonodromy
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ConvMonodromy
import BraidKnotOctonion.TensorBaseChange

/-!
# The strands and the colours, over convergent power series, at one number `h`

`jointConv` is the monodromy of the strands for the coupling `2h` together with the monodromy of the Casimir connection for the coupling `h`, over the power series in `h` that
converge on a disc.

* **`joint_point`**: at a number `h = κ` in the disc with `q = e^{4πiκ}` not a root of unity, an invertible operator carries its values to the braidings and to Lusztig's
  operators.

*Proof.* The value at `κ` is the monodromy for the number `κ` (`ev_convRep`), and `tensor_monodromy_rev` applies. ∎

Archimedean step: T3 `joint_point`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.Mass.KohnoAssemblyGL QOU.Mass.KohnoAssembly KZHolonomy.Cabling QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2

variable {k n : ℕ}

/-- The same over the convergent power series. -/
noncomputable def jointConv (k n : ℕ) (r : ℝ) (hr : 0 ≤ r) : Fin n ⊕ Fin k → Module.End (Conv r hr) ((Fin (n + 1) → Fin (k + 1)) → Conv r hr) :=
  Sum.elim (fun j => convRep (strandResidues ℂ (k + 1) n) 2 j r hr) fun j => convRep (casimirEnd (vecX_relations (A := ℂ) (r := k) (n := n + 1))) 1 j r hr

theorem joint_point {κ : ℂ} (h2 : GenericParameter.NotRootOfUnity (qC (2 * κ))) {N : ℕ} (hN : ∀ j : Fin k, (tensRev k (qU (2 * κ)) (n + 1)).E j ^ N = 0) {r : ℝ} (hr : 0 ≤ r)
    (h1 : ‖κ‖ ≤ r) : ∃ U : Module.End ℂ ((Fin (n + 1) → Fin (k + 1)) → ℂ), LinearMap.det U ≠ 0 ∧
      ∀ j, U * mapEnd (ev hr h1 : Conv r hr →+* ℂ) (jointConv k n r hr j) = braidWeyl (qU (2 * κ)) k n N j * U := by
  obtain ⟨U, hU1, hU2⟩ := tensor_monodromy_rev (k := k) (n := n) (h := 2 * κ) (fun l hl e => h2 l hl (by rw [← e, qC]; congr 2; ring)) hN
  refine ⟨U.toLinearMap, U.isUnit_det'.ne_zero, ?_⟩
  rintro (j | j)
  · refine (congrArg (_ * ·) (ev_convRep _ _ _ hr h1)).trans (LinearMap.ext fun v => ?_)
    exact (congrArg (fun T : Module.End ℂ (Tensor ℂ (k + 1) (n + 1)) => U (T v)) (strand_monodromy (2 * κ) j)).trans (hU1 j v)
  · refine (congrArg (_ * ·) (ev_convRep _ _ _ hr h1)).trans (LinearMap.ext fun v => ?_)
    have h := hU2 j v
    rw [mul_div_cancel_left₀ _ (two_ne_zero' ℂ)] at h
    rw [one_mul]
    exact h

end KZHolonomy
