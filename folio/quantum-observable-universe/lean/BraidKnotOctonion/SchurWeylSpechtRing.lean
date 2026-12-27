/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.SchurWeylUniform.Theorem
import BraidKnotOctonion.SeminormalCouplingFree
import BraidKnotOctonion.MurphySpechtRing

/-!
# Quantum Schur–Weyl duality in Specht form, over a ring

Step 4 of the ring-level Specht form (issue #20185), after
`UniformDuality.quantum_schur_weyl_uniform` (arxiv-2001.11372v1, Theorem 4.4).

That theorem decomposes `(R^d)^{⊗(m+1)}` as `⊕_λ M_λ ⊗ S_λ`, where `S_λ` is the seminormal
module `UniformSplitting.rep h λ` on functions of the standard tableaux. Here `R` is a commutative
ring, `q` a unit, and every `1 − q^k`, `k ≠ 0`, a unit. Then (`exists_rep_equiv_cellModule`)

    S_{ν'}  ≅  S^ν   (the Murphy cell module of `ν`, in `H(q⁻²)`),

through `C = Hecke R q q⁻¹ m ≃ H(q⁻²)`, for every partition `ν` of `m + 1`.

**Proof.**

* Every `[k]_Q` is a unit (`qIntUnits`), so the scalars of `rep` satisfy every seminormal identity
  at every axial distance: they form a `SeminormalData` (`data`), and `rep h μ` is
  `seminormalRep (data q) μ m` (`rep_eq_seminormalRep`).
* `SeminormalGeneral.seminormalRepEndOf_eq_conj_seminormalRep` conjugates any coupling to the
  canonical seminormal form `seminormalRepEndOf` (`exists_rep_equiv_canonical`).
* `MurphySpechtRing.cellModuleEquiv` identifies the canonical form of `ν'` with the Murphy cell
  module of `ν`.

No field anywhere.
-/

namespace QOU.BraidKnot.SchurWeylSpechtRing

open QOU.SchurWeyl QOU.SchurWeyl.UniformSplitting QOU.BraidKnot.SeminormalGeneral
open QOU.Mathlib (partitionShape)
open QOU.BraidKnot.MurphyCellular (cellModule)
open QOU.BraidKnot.MurphySpechtRing (SN cellModuleEquiv card_transpose_shape smul_def)

-- One `Fintype` instance on standard tableaux: the one `seminormalRepEndOf` is stated with.
attribute [-instance] QOU.BraidKnot.SeminormalCharacterConnector.instFintypeSYT

variable {R : Type*} [CommRing R] (q : Rˣ) (hgu : GenericParameter.GenericUnits (q : R))

include hgu in
/-- Every `[k]_Q` is a unit: `(1 − Q) [k]_Q = 1 − Q^k`. -/
theorem qIntUnits (N : ℕ) : QIntUnits q N := fun k hk _ => by
  have hu : IsUnit (1 - ((q : R) ^ 2) ^ k) := by
    have := hgu ((2 * k : ℕ) : ℤ) (by omega)
    rwa [GenericParameter.rzpow_natCast, pow_mul] at this
  rw [← mul_neg_geom_sum] at hu
  exact isUnit_of_mul_isUnit_right hu

/-! ### The scalars of `rep` form a seminormal datum -/

/-- The scalars of `rep`, with every identity at every axial distance. -/
noncomputable def data : SeminormalData R where
  toSeminormalScalars := scal q
  q_mul_qi := (qIntUnits q hgu 1).bounded.q_mul_qi
  a_one := by
    show ((q⁻¹ : Rˣ) : R) * qpow2 q 1 * Ring.inverse (qz q 1) = q
    rw [qpow2_one, qz_one, Ring.inverse_one, mul_one, ← mul_assoc, inv_mul_q, one_mul]
  a_add_neg x hx := (qIntUnits q hgu (x.natAbs + 1)).bounded.a_add_neg x hx (by omega)
  c_one := (qIntUnits q hgu 1).bounded.c_one
  c_neg_one := (qIntUnits q hgu 1).bounded.c_neg_one
  c_mul x hx := (qIntUnits q hgu (x.natAbs + 1)).bounded.c_mul x hx (by omega)
  yb x y hx hy hxy := by
    have h := Int.natAbs_add_le x y
    exact (qIntUnits q hgu (x.natAbs + y.natAbs + 1)).bounded.yb x y hx hy hxy
      (by omega) (by omega) (by omega)
  e_zero := (qIntUnits q hgu 1).bounded.e_zero
  e_add x y := qpow2_add q x y
  a_e x y hxy := (qIntUnits q hgu ((y - x).natAbs + 1)).bounded.a_e x y hxy (by omega)

/-- **`rep` is the seminormal representation of `data`.** -/
theorem rep_eq_seminormalRep (m : ℕ) (μ : YoungDiagram) :
    rep (qIntUnits q hgu (m + 1)) μ = seminormalRep (data q hgu) μ m :=
  Hecke.hom_ext R _ _ m fun i => by
    rw [rep_σ]
    exact (seminormalRep_σ (data q hgu) μ m i).symm

/-! ### The canonical seminormal form -/

/-- **`S_μ` of quantum Schur–Weyl duality is the canonical seminormal form.** -/
theorem exists_rep_equiv_canonical {m : ℕ} (μ : YoungDiagram) (hN : μ.cells.card = m + 1) :
    ∃ E : (SYT μ (m + 1) → R) ≃ₗ[R] (QOU.Mathlib.StandardYoungTableau μ → R),
      ∀ (a : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) (v : SYT μ (m + 1) → R),
        E (rep (qIntUnits q hgu (m + 1)) μ a v)
          = SeminormalRep.seminormalRepEndOf (q : R) ((q⁻¹ : Rˣ) : R) (Units.mul_inv q) hgu m hN
              a (E v) := by
  refine ⟨(scaleEquiv _ (isUnit_pairScale (data q hgu) hgu)).trans
    (LinearEquiv.funCongrLeft R R (SeminormalBridge.sytEquivFilling hN)), fun a v => ?_⟩
  have key := seminormalRepEndOf_eq_conj_seminormalRep (data q hgu) hgu m hN
  rw [rep_eq_seminormalRep q hgu]
  set E := (scaleEquiv _ (isUnit_pairScale (data q hgu) hgu)).trans
    (LinearEquiv.funCongrLeft R R (SeminormalBridge.sytEquivFilling hN))
  have h2 : E (seminormalRep (data q hgu) μ m a v)
      = SeminormalRep.seminormalRepEndOf (data q hgu).q (data q hgu).qi
          (data q hgu).q_mul_qi hgu m hN a (E v) := by
    rw [key]
    show E (seminormalRep (data q hgu) μ m a v)
      = E (seminormalRep (data q hgu) μ m a (E.symm (E v)))
    rw [LinearEquiv.symm_apply_apply]
  exact h2

/-! ### The Specht form -/

/-- **Quantum Schur–Weyl duality in Specht form, over a ring.** For every partition `ν` of
`m + 1`, the module `S_{ν'}` of the duality is isomorphic to the Murphy cell module `S^ν` of
`H(q⁻²)`, intertwining `a ∈ C` with its image under `C ≃ H(q⁻²)`. -/
theorem exists_rep_equiv_cellModule [DecidableEq R] [Invertible (((q⁻¹ : Rˣ) : R) ^ 2)] {m : ℕ}
    (p : Nat.Partition (m + 1)) :
    ∃ Ψ : (SYT (partitionShape p).transpose (m + 1) → R) ≃ₗ[R]
        cellModule R (((q⁻¹ : Rˣ) : R) ^ 2) p,
      ∀ (a : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) (v : SYT (partitionShape p).transpose (m + 1) → R),
        Ψ (rep (qIntUnits q hgu (m + 1)) (partitionShape p).transpose a v)
          = Sl3AltIwahori.toIwahoriSq R m (Units.mul_inv q) a • Ψ v := by
  have hN := card_transpose_shape p
  obtain ⟨E, hE⟩ := exists_rep_equiv_canonical q hgu (partitionShape p).transpose hN
  let F := cellModuleEquiv (q : R) ((q⁻¹ : Rˣ) : R) (Units.mul_inv q) hgu p
  let G : (QOU.Mathlib.StandardYoungTableau (partitionShape p).transpose → R) ≃ₗ[R]
      SN (q : R) ((q⁻¹ : Rˣ) : R) (Units.mul_inv q) hgu p :=
    LinearEquiv.refl R _
  refine ⟨(E.trans G).trans (F.symm.restrictScalars R), fun a v => ?_⟩
  simp only [LinearEquiv.trans_apply, LinearEquiv.restrictScalars_apply]
  rw [hE, ← F.symm.map_smul]
  congr 1
  show _ = Sl3AltIwahori.toIwahoriSq R m (Units.mul_inv q) a • G (E v)
  rw [smul_def]
  change _ = SeminormalRep.seminormalRepEndOf (q : R) ((q⁻¹ : Rˣ) : R) (Units.mul_inv q) hgu m _
    ((Sl3AltIwahori.toIwahoriSq R m (Units.mul_inv q)).symm
      (Sl3AltIwahori.toIwahoriSq R m (Units.mul_inv q) a)) (E v)
  rw [AlgEquiv.symm_apply_apply]
  rfl

end QOU.BraidKnot.SchurWeylSpechtRing
