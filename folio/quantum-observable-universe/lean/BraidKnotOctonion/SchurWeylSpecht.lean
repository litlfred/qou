import BraidKnotOctonion.SchurWeylUniform.Theorem
import BraidKnotOctonion.SeminormalCouplingFree
import BraidKnotOctonion.MurphySpechtSeminormal

/-!
# Quantum Schur–Weyl duality in Specht form

The Hecke-core plan on issue #20185 (beans `qou-sfms`, `qou-img9`), after
`UniformDuality.quantum_schur_weyl_uniform` (arxiv-2001.11372v1, Theorem 4.4).

That theorem decomposes `(K^d)^{⊗(m+1)}` as `⊕_λ M_λ ⊗ S_λ`, where `S_λ` is the seminormal
module `UniformSplitting.rep h λ` on functions of the standard tableaux. This file identifies
`S_λ` with a Murphy cell module, over a field of characteristic zero with `q` not a root of
unity (`exists_rep_equiv_cellModule`):

    S_λ  ≅  S^{λ'}   (the Murphy cell module of the transposed shape, in `H(q⁻²)`),

through `C = Hecke K q q⁻¹ m ≃ H(q⁻²)`.

**Proof.**

* Here every `[x]_Q` is a unit, so the scalars of `rep` satisfy every seminormal identity at
  every axial distance, not only up to `m + 1`. They form a `SeminormalData` (`data`), and
  `rep h μ` is `seminormalRep (data q) μ m` (`rep_eq_seminormalRep`).
* `SeminormalGeneral.seminormalRepEndOf_eq_conj_seminormalRep` conjugates any coupling to the
  canonical seminormal form `seminormalRepEndOf`, which is how `C` acts on the module
  `HeckeSimpleModules.SeminormalModule λ` and of `MurphySpechtSeminormal.Pulled λ`.
* Brick 4, `MurphySpechtSeminormal.nonempty_cellModule_equiv`, identifies that module with the
  Murphy cell module of `λ'`.
-/

namespace QOU.BraidKnot.SchurWeylSpecht

open QOU.SchurWeyl QOU.SchurWeyl.UniformSplitting QOU.BraidKnot.SeminormalGeneral
open QOU.Mathlib (partitionShape)
open QOU.BraidKnot.CentralIdempotentInvolution (conjPart)
open QOU.BraidKnot.MurphySpechtSeminormal (Pulled toSN toSN_smul toSq)

variable {K : Type*} [Field K] [CharZero K] (q : K) (hq0 : q ≠ 0)
  (hq : GenericParameter.NotRootOfUnity q)

/-- `q` as a unit. -/
noncomputable abbrev qU : Kˣ := Units.mk0 q hq0

include hq in
/-- Every `[k]_Q` is a unit when `q` is not a root of unity. -/
theorem qIntUnits (N : ℕ) : QIntUnits (R := K) (qU q hq0) N :=
  UniformDuality.qIntUnits_of_isField (Field.toIsField K) fun k hk _ hpow =>
    absurd (by rwa [← pow_mul] at hpow) (hq (2 * k) (by omega))

/-! ### The scalars of `rep` form a seminormal datum -/

/-- The scalars of `rep`, with every identity at every axial distance. -/
noncomputable def data : SeminormalData K where
  toSeminormalScalars := scal (qU q hq0)
  q_mul_qi := (qIntUnits q hq0 hq 1).bounded.q_mul_qi
  a_one := by
    show ((qU q hq0)⁻¹ : Kˣ) * qpow2 (qU q hq0) 1 * Ring.inverse (qz (qU q hq0) 1) = q
    rw [qpow2_one, qz_one, Ring.inverse_one, mul_one, ← mul_assoc, inv_mul_q, one_mul]
    rfl
  a_add_neg x hx := (qIntUnits q hq0 hq (x.natAbs + 1)).bounded.a_add_neg x hx (by omega)
  c_one := (qIntUnits q hq0 hq 1).bounded.c_one
  c_neg_one := (qIntUnits q hq0 hq 1).bounded.c_neg_one
  c_mul x hx := (qIntUnits q hq0 hq (x.natAbs + 1)).bounded.c_mul x hx (by omega)
  yb x y hx hy hxy := by
    have h := Int.natAbs_add_le x y
    exact (qIntUnits q hq0 hq (x.natAbs + y.natAbs + 1)).bounded.yb x y hx hy hxy
      (by omega) (by omega) (by omega)
  e_zero := (qIntUnits q hq0 hq 1).bounded.e_zero
  e_add x y := qpow2_add (qU q hq0) x y
  a_e x y hxy := (qIntUnits q hq0 hq ((y - x).natAbs + 1)).bounded.a_e x y hxy (by omega)

/-- **`rep` is the seminormal representation of `data`.** -/
theorem rep_eq_seminormalRep (m : ℕ) (μ : YoungDiagram) :
    rep (qIntUnits q hq0 hq (m + 1)) μ = seminormalRep (data q hq0 hq) μ m :=
  Hecke.hom_ext K _ _ m fun i => by
    rw [rep_σ]
    exact (seminormalRep_σ (data q hq0 hq) μ m i).symm

/-! ### The canonical seminormal form -/

/-- **`S_λ` of quantum Schur–Weyl duality is the canonical seminormal form**: an isomorphism that
carries `rep h λ` to `seminormalRepEndOf`. -/
theorem exists_rep_equiv_canonical {m : ℕ} (lam : Nat.Partition (m + 1)) :
    ∃ E : (SYT (partitionShape lam) (m + 1) → K) ≃ₗ[K]
        (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → K),
      ∀ (a : Hecke K q q⁻¹ m) (v : SYT (partitionShape lam) (m + 1) → K),
        E (rep (qIntUnits q hq0 hq (m + 1)) (partitionShape lam) a v)
          = SeminormalRep.seminormalRepEndOf q q⁻¹ (mul_inv_cancel₀ hq0)
              (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq) m
              (partitionShape_card_succ lam) a (E v) := by
  have hq2 := GenericParameter.notRootOfUnity_iff_genericUnits.mp hq
  have hN := partitionShape_card_succ lam
  refine ⟨(scaleEquiv _ (isUnit_pairScale (data q hq0 hq) hq2)).trans
    (LinearEquiv.funCongrLeft K K (SeminormalBridge.sytEquivFilling hN)), fun a v => ?_⟩
  have key := seminormalRepEndOf_eq_conj_seminormalRep (data q hq0 hq) hq2 m hN
  rw [rep_eq_seminormalRep q hq0 hq]
  have h2 : ((scaleEquiv _ (isUnit_pairScale (data q hq0 hq) hq2)).trans
      (LinearEquiv.funCongrLeft K K (SeminormalBridge.sytEquivFilling hN)))
        (seminormalRep (data q hq0 hq) (partitionShape lam) m a v)
      = SeminormalRep.seminormalRepEndOf (data q hq0 hq).q (data q hq0 hq).qi
          (data q hq0 hq).q_mul_qi hq2 m hN a
          (((scaleEquiv _ (isUnit_pairScale (data q hq0 hq) hq2)).trans
            (LinearEquiv.funCongrLeft K K (SeminormalBridge.sytEquivFilling hN))) v) := by
    rw [key]
    set E := (scaleEquiv _ (isUnit_pairScale (data q hq0 hq) hq2)).trans
      (LinearEquiv.funCongrLeft K K (SeminormalBridge.sytEquivFilling hN))
    show E (seminormalRep (data q hq0 hq) (partitionShape lam) m a v)
      = E (seminormalRep (data q hq0 hq) (partitionShape lam) m a (E.symm (E v)))
    rw [LinearEquiv.symm_apply_apply]
  exact h2

/-! ### The Specht form -/

/-- **Quantum Schur–Weyl duality in Specht form.** Over a field of characteristic zero, at `q`
not a root of unity, the module `S_λ` of `UniformDuality.quantum_schur_weyl_uniform` (functions
of the standard tableaux, with `C` acting by `rep`) is isomorphic to the Murphy cell module of the
transposed shape `λ'`, with `C` acting through `C ≃ H(q⁻²)`. -/
theorem exists_rep_equiv_cellModule [DecidableEq K] [Invertible (q⁻¹ ^ 2)] {m : ℕ}
    (lam : Nat.Partition (m + 1)) :
    ∃ Ψ : (SYT (partitionShape lam) (m + 1) → K) ≃ₗ[K]
        MurphyCellular.cellModule K (q⁻¹ ^ 2) (conjPart m lam),
      ∀ (a : Hecke K q q⁻¹ m) (v : SYT (partitionShape lam) (m + 1) → K),
        Ψ (rep (qIntUnits q hq0 hq (m + 1)) (partitionShape lam) a v) = toSq q hq0 m a • Ψ v := by
  obtain ⟨E, hE⟩ := exists_rep_equiv_canonical q hq0 hq lam
  obtain ⟨F⟩ := MurphySpechtSeminormal.nonempty_cellModule_equiv q hq0 hq m (conjPart m lam)
  rw [MurphyBlockSum.conjPart_conjPart] at F
  let G : (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → K) ≃ₗ[K]
      Pulled q hq0 hq m lam :=
    LinearEquiv.refl K (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → K)
  refine ⟨(E.trans G).trans (F.symm.restrictScalars K), fun a v => ?_⟩
  simp only [LinearEquiv.trans_apply, LinearEquiv.restrictScalars_apply, hE]
  rw [← F.symm.map_smul]
  congr 1
  apply MurphySpechtSeminormal.toSN_injective q hq0 hq m
  rw [toSN_smul, AlgEquiv.symm_apply_apply]
  rfl

end QOU.BraidKnot.SchurWeylSpecht
