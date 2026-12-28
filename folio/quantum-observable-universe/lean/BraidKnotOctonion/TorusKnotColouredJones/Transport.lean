import BraidKnotOctonion.BorromeanClosedBraidTrace
import BraidKnotOctonion.ColouredJonesClosedBraid
import BraidKnotOctonion.TorusKnotColouredJones.BraidFullTwist
import BraidKnotOctonion.TorusKnotColouredJones.FullTwist

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The braid operators in the basis of words

The enhanced Yang–Baxter operator of colour `d` acts on the free module on the words of length `n + 1` in the letters `0, …, d`,
and `V_d^{⊗(n+1)}` has the basis `v_{w_0} ⊗ ⋯ ⊗ v_{w_n}`. This file identifies the two (`wb`, `op`).

* `op_up`, `op_lastX`: the operators on the first strands, and the crossing of the last two, correspond.
* **`op_full`**: the full twist `D_n` corresponds to the braid `X_1 ⋯ X_n = (σ_0 ⋯ σ_{n-1})^{n+1}`.
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.Alg

open Finset LaurentPolynomial QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance MathlibExt.KashaevJones
open Finsupp (single mapDomain linearCombination)
open QOU.Mass.QuantumSl2.StateSumHolonomic
open scoped TensorProduct

theorem gen_sq : UnitGeneric sq := fun n hn => by
  refine (sub_ne_zero.2 fun h => nr_sq.2 ((2 * n : ℕ) : ℤ) (by omega) ?_).isUnit
  rw [zpow_natCast, pow_mul]; exact h

/-- The words of length `n + 1`. -/
abbrev Wrd (d n : ℕ) := Strand (Fin (d + 1)) (n + 1)

/-- `V_d^{⊗(n+1)}` over `ℚ(T)`. -/
noncomputable abbrev pwQ (d n : ℕ) : WtMod sq_mul_inv := pw sq_mul_inv d n

/-- The basis of words. -/
noncomputable def wb (d : ℕ) : (n : ℕ) → Module.Basis (Wrd d n) Qs (pwQ d n).M
  | 0 => (Pi.basisFun Qs (Fin (d + 1))).reindex (Equiv.punitProd (Fin (d + 1))).symm
  | n + 1 => (wb d n).tensorProduct (Pi.basisFun Qs (Fin (d + 1)))

theorem wb_zero (d : ℕ) (u : PUnit) (x : Fin (d + 1)) : wb d 0 (u, x) = vb d x :=
  (Module.Basis.reindex_apply _ _ _).trans (Pi.basisFun_apply _ _ _)

theorem wb_succ (d n : ℕ) (a : Wrd d n) (x : Fin (d + 1)) : wb d (n + 1) (a, x) = wb d n a ⊗ₜ[Qs] vb d x := by
  refine (Module.Basis.tensorProduct_apply _ _ _ _).trans ?_
  rw [Pi.basisFun_apply]

/-- Operators on `V_d^{⊗(n+1)}` as operators on words. -/
noncomputable def op (d n : ℕ) : Module.End Qs (pwQ d n).M ≃ₐ[Qs] Op Qs (Wrd d n) := (wb d n).repr.conjAlgEquiv Qs

theorem op_single (d n : ℕ) (f : Module.End Qs (pwQ d n).M) (w : Wrd d n) : op d n f (single w 1) = (wb d n).repr (f (wb d n w)) := by
  change (wb d n).repr (f ((wb d n).repr.symm (single w 1))) = _
  rw [Module.Basis.repr_symm_single_one]

theorem repr_tmul (d n : ℕ) (m : (pwQ d n).M) (x : Fin (d + 1)) :
    (wb d (n + 1)).repr (m ⊗ₜ[Qs] vb d x) = mapDomain (fun b => (b, x)) ((wb d n).repr m) := by
  suffices h : (wb d (n + 1)).repr.toLinearMap ∘ₗ (TensorProduct.mk Qs (pwQ d n).M (V Qs d)).flip (vb d x) =
      Finsupp.lmapDomain Qs Qs (fun b => (b, x)) ∘ₗ (wb d n).repr.toLinearMap from LinearMap.congr_fun h m
  refine (wb d n).ext fun a => ?_
  change (wb d (n + 1)).repr (wb d n a ⊗ₜ[Qs] vb d x) = mapDomain (fun b => (b, x)) ((wb d n).repr (wb d n a))
  rw [← wb_succ, Module.Basis.repr_self, Module.Basis.repr_self, Finsupp.mapDomain_single]

theorem op_up (d n : ℕ) (f : Module.End Qs (pwQ d n).M) : op d (n + 1) (upM f) = up (op d n f) := by
  refine op_ext fun ⟨a, x⟩ => ?_
  rw [op_single, wb_succ]
  change (wb d (n + 1)).repr (f (wb d n a) ⊗ₜ[Qs] vb d x) = ampL (op d n f) (single (a, x) 1)
  rw [repr_tmul, ampL_single, op_single]

/-- The crossing `Ř` of the two last strands. -/
noncomputable def X (d : ℕ) : (Op Qs (Fin (d + 1) × Fin (d + 1)))ˣ := (slEnh d).br

theorem toOp_single (d : ℕ) (f : Module.End Qs (V Qs d ⊗[Qs] V Qs d)) (x y : Fin (d + 1)) :
    toOp d f (single (x, y) 1) = (tbasis d d).repr (f (vb d x ⊗ₜ[Qs] vb d y)) := by
  change (tbasis d d).repr (f ((tbasis d d).repr.symm (single (x, y) 1))) = _
  rw [Module.Basis.repr_symm_single_one, tbasis_apply]

theorem X_single (d : ℕ) (x y : Fin (d + 1)) :
    (X d).1 (single (x, y) 1) = (tbasis d d).repr (Rc (irrepWt sq_mul_inv d) (irrepWt sq_mul_inv d) (vb d x ⊗ₜ[Qs] vb d y)) := by
  rw [X, ← toOp_rCheck, toOp_single, ← FigureEightClosure.Rc_irrepWt]; rfl

theorem op_Rc (d : ℕ) : op d 1 (Rc (irrepWt sq_mul_inv d) (irrepWt sq_mul_inv d)).toLinearMap = lst2 (n := 0) (X d).1 := by
  refine op_ext fun ⟨⟨u, x⟩, y⟩ => ?_
  rw [op_single, wb_succ, wb_zero]
  refine Eq.trans ?_ (last2_single _ _ _ _).symm
  rw [X_single]
  change (wb d 1).repr (Rc (irrepWt sq_mul_inv d) (irrepWt sq_mul_inv d) (vb d x ⊗ₜ[Qs] vb d y)) = _
  generalize Rc (irrepWt sq_mul_inv d) (irrepWt sq_mul_inv d) (vb d x ⊗ₜ[Qs] vb d y) = v
  suffices h : (wb d 1).repr.toLinearMap = Finsupp.lmapDomain Qs Qs (fun b : Fin (d + 1) × Fin (d + 1) => ((u, b.1), b.2)) ∘ₗ
      (tbasis d d).repr.toLinearMap from LinearMap.congr_fun h v
  refine (tbasis d d).ext fun ⟨p, r⟩ => ?_
  change (wb d 1).repr (tbasis d d (p, r)) = mapDomain _ ((tbasis d d).repr (tbasis d d (p, r)))
  rw [Module.Basis.repr_self, Finsupp.mapDomain_single, tbasis_apply, ← wb_zero d u p]
  exact (congrArg _ (wb_succ d 0 (u, p) r).symm).trans (Module.Basis.repr_self _ _)

theorem op_lastX (d n : ℕ) : op d (n + 2) (lastX sq_mul_inv d n) = lst2 (n := n + 1) (X d).1 := by
  refine op_ext fun ⟨⟨a, x⟩, y⟩ => ?_
  rw [op_single, wb_succ, wb_succ]
  refine Eq.trans ?_ (last2_single _ _ _ _).symm
  rw [X_single]
  change (wb d (n + 2)).repr ((TensorProduct.assoc Qs (pwQ d n).M (V Qs d) (V Qs d)).symm
    (wb d n a ⊗ₜ[Qs] Rc (irrepWt sq_mul_inv d) (irrepWt sq_mul_inv d) (vb d x ⊗ₜ[Qs] vb d y))) = _
  generalize Rc (irrepWt sq_mul_inv d) (irrepWt sq_mul_inv d) (vb d x ⊗ₜ[Qs] vb d y) = v
  suffices h : (wb d (n + 2)).repr.toLinearMap ∘ₗ (TensorProduct.assoc Qs (pwQ d n).M (V Qs d) (V Qs d)).symm.toLinearMap ∘ₗ
      TensorProduct.mk Qs (pwQ d n).M (V Qs d ⊗[Qs] V Qs d) (wb d n a) =
      Finsupp.lmapDomain Qs Qs (fun b : Fin (d + 1) × Fin (d + 1) => ((a, b.1), b.2)) ∘ₗ (tbasis d d).repr.toLinearMap from
    LinearMap.congr_fun h v
  refine (tbasis d d).ext fun ⟨p, r⟩ => ?_
  change (wb d (n + 2)).repr ((TensorProduct.assoc Qs (pwQ d n).M (V Qs d) (V Qs d)).symm (wb d n a ⊗ₜ[Qs] tbasis d d (p, r))) =
    mapDomain _ ((tbasis d d).repr (tbasis d d (p, r)))
  rw [Module.Basis.repr_self, Finsupp.mapDomain_single, tbasis_apply]
  change (wb d (n + 2)).repr ((wb d n a ⊗ₜ[Qs] vb d p) ⊗ₜ[Qs] vb d r) = _
  rw [← wb_succ]
  exact (congrArg _ (wb_succ d (n + 1) (a, p) r).symm).trans (Module.Basis.repr_self _ _)

/-! ### The braids -/

/-- The representation of the braid group on words. -/
noncomputable abbrev rp (d n : ℕ) : BraidGroup n →* (Op Qs (Wrd d n))ˣ := (slEnh d).rep n

theorem rp_sg_last (d n : ℕ) : (rp d (n + 1) (sg (n + 1) n)).1 = lst2 (n := n) (X d).1 := by
  rw [sg, dif_pos n.lt_succ_self]
  change (braidRep (slEnh d).br (slEnh d).yb (n + 1) (σ ⟨n, n.lt_succ_self⟩)).1 = _
  rw [braidRep_σ]; exact gen_last _ n

theorem rp_incl (d n : ℕ) (b : BraidGroup n) : (rp d (n + 1) (incl n b)).1 = up (rp d n b).1 := (slEnh d).rep_incl n b

theorem op_round (d : ℕ) : ∀ n, op d (n + 1) (round sq_mul_inv d n) = (rp d (n + 1) (jm (n + 1) (n + 1))).1
  | 0 => by
    have h : round (R := Qs) sq_mul_inv d 0 = (Rc (irrepWt sq_mul_inv d) (irrepWt sq_mul_inv d)).toLinearMap *
        (Rc (irrepWt sq_mul_inv d) (irrepWt sq_mul_inv d)).toLinearMap := rfl
    rw [h]
    refine (map_mul (op d 1) _ _).trans ?_
    rw [op_Rc, jm, jm, mul_one, map_mul, Units.val_mul, rp_sg_last]
  | n + 1 => by
    have h : jm (n + 1 + 1) (n + 1 + 1) = sg (n + 1 + 1) (n + 1) * jm (n + 1 + 1) (n + 1) * sg (n + 1 + 1) (n + 1) := rfl
    rw [round_succ gen_sq, map_mul, map_mul, op_lastX, op_up, op_round d n, h, map_mul, map_mul, Units.val_mul, Units.val_mul,
      rp_sg_last, ← incl_jm (n + 1) le_rfl, rp_incl]

/-- **The full twist on words.** -/
theorem op_full (d : ℕ) : ∀ n, op d n (full sq_mul_inv d n) = (rp d n (jp n n)).1
  | 0 => by rw [full, map_one, jp, map_one]; rfl
  | n + 1 => by
    rw [full, map_mul, op_up, op_round, op_full d n, jp, map_mul, Units.val_mul, ← incl_jp n le_rfl, rp_incl]

end QOU.Mass.QuantumSl2.Alg
