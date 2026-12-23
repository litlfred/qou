import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.JointPoint
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.UnitDisc
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.GenericPoints
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ParameterSeries
import BraidKnotOctonion.TensorBaseChange

/-!
# One operator over `ℂ⟦h⟧` with nonzero determinant, for the strands and the colours

Let `q = e^{4πih} ∈ ℂ⟦h⟧`.

* **`tensor_formal_det`**: there is an operator over `ℂ⟦h⟧` on `V^{⊗(n+1)}`, `V = ℂ^{k+1}`, with nonzero determinant, that carries the formal monodromy of the strands for
  the coupling `2h` to the braidings, and the formal monodromy of the Casimir connection to Lusztig's operators.

*Proof.* Both families have coefficients in the ring of convergent power series on a small disc. At each `h` in the disc with `q` not a root of unity
`joint_point` gives an invertible operator. So there is one over the ring (`exists_intertwiner`). ∎

Archimedean step: T3 `tensor_formal_det`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.Mass.KohnoAssemblyGL QOU.Mass.KohnoAssembly KZHolonomy.Cabling QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2

variable {k n : ℕ}

/-- `q = e^{4πih}` as a unit of the convergent power series. -/
noncomputable def qConv {r : ℝ} (hr : 0 < r) : (Conv r hr.le)ˣ := ⟨sS r hr.le ^ 2, siS r hr.le ^ 2, by rw [← mul_pow, sS_mul hr, one_pow], by
  rw [← mul_pow, mul_comm, sS_mul hr, one_pow]⟩

/-- The formal monodromy of the strands for the coupling `2h` and of the Casimir connection for the coupling `h`: coefficients. -/
noncomputable def jointCoeff (k n : ℕ) : Fin n ⊕ Fin k → ℕ → Module.End ℂ ((Fin (n + 1) → Fin (k + 1)) → ℂ) :=
  Sum.elim (scaledCoeff (strandResidues ℂ (k + 1) n) 2) (scaledCoeff (casimirEnd (vecX_relations (A := ℂ) (r := k) (n := n + 1))) 1)

theorem tensor_formal_det {N : ℕ} (hN : ∀ {A : Type} [CommRing A] (q : Aˣ) (j : Fin k), (tensRev k q (n + 1)).E j ^ N = 0) :
    ∃ T : Module.End ℂ⟦X⟧ ((Fin (n + 1) → Fin (k + 1)) → ℂ⟦X⟧), LinearMap.det T ≠ 0 ∧ ∀ j, T * expand (jointCoeff k n j) = braidWeyl qO k n N j * T := by
  obtain ⟨b, hb⟩ := exists_weyl_bound k n N
  obtain ⟨r, hr, hu⟩ := exists_unit_disc b
  haveI : Infinite (Conv r hr.le) := Infinite.of_injective _ (algebraMap ℂ (Conv r hr.le)).injective
  have hev : ∀ {κ : ℂ} (hκ : ‖κ‖ ≤ r), Units.map (ev hr.le hκ : Conv r hr.le →+* ℂ).toMonoidHom (qConv hr) = qU (2 * κ) := fun {κ} hκ => Units.ext (by
    change ev hr.le hκ (sS r hr.le ^ 2) = qC (2 * κ)
    rw [map_pow, (ev_sS _ _).1, sC, qC, ← Complex.exp_nat_mul]
    congr 1
    push_cast
    ring)
  have hser : ∀ j, mapEnd (Conv r hr.le).val.toRingHom (jointConv k n r hr.le j) = expand (jointCoeff k n j) := by
    rintro (j | j)
    · refine ext_ent fun a b => ?_
      rw [ent_mapEnd, ent_expand]
      exact congrArg Subtype.val (ent_ofEnt _ a b)
    · refine ext_ent fun a b => ?_
      rw [ent_mapEnd, ent_expand]
      exact congrArg Subtype.val (ent_ofEnt _ a b)
  obtain ⟨Y, hY, hYA⟩ := exists_intertwiner (fun z : {κ : ℂ // ‖κ‖ ≤ r ∧ GenericParameter.NotRootOfUnity (qC (2 * κ))} =>
    (ev hr.le z.2.1 : Conv r hr.le →+* ℂ)) (exists_generic_ne hr) (jointConv k n r hr.le) (braidWeyl (qConv hr) k n N) fun ⟨κ, h1, h2⟩ => by
      obtain ⟨U, hU, hUA⟩ := joint_point h2 (hN (qU (2 * κ))) hr.le h1
      exact ⟨U, hU, fun j => by rw [hUA, hb _ (qConv hr) hu, hev]⟩
  refine ⟨mapEnd (Conv r hr.le).val.toRingHom Y, ?_, fun j => ?_⟩
  · rw [det_mapEnd]
    exact fun h => hY (Subtype.val_injective h)
  · have h := mapEnd_intertwine (Conv r hr.le).val.toRingHom (hYA j)
    rw [hser, hb _ (qConv hr) hu, show Units.map (Conv r hr.le).val.toRingHom.toMonoidHom (qConv hr) = qO from Units.ext rfl] at h
    exact h

end KZHolonomy
