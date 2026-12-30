import BraidKnotOctonion.JimboClassicalLimit
import Mathlib.Algebra.Lie.Matrix
import BraidKnotOctonion.TensorEmbeddingGL
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.StandardModel.ColourBridge — the colour bridge at generic `q`

`ColourStabilizerAction g V` (`QOU.StandardModel.ColourStabilizerAction`) asks only for an
injective linear map `g → End V`, and is equivalent to `finrank g ≤ (finrank V)²`
(`ColourBridgeObstructions.colourStabilizerAction_of_finrank_le`). An instance of it is therefore
no evidence of a bridge. The colour bridge class of this file is `ColourBridgeQ` (Part 2): a faithful
Lie action of the colour algebra `g` on the tower triplet whose image contains the Chevalley vectors,
paired with the tower crossing through Jimbo's coproduct.

**Why not the primitive coproduct (Part 1).** Asking instead that the primitive coproduct
`x ⊗ 1 + 1 ⊗ x` of every image matrix commute with Jimbo's crossing `Ř(q, qi)` on `K³ ⊗ K³` forces
`(q − 1)⁅x, y⁆ = 0` for every bracket in `g` (`smul_lie_eq_zero_of_primDelta_commute`). The colour
algebra is not abelian, so that requirement holds for it only at `q = 1`
(`q_eq_one_of_primDelta_commute`).

The `q`-free form `ColourBridgeQ` **is** instantiated by the octonion colour algebra
(`FureyIdeal.colourBridgeQ_octonion`, in `QOU.EightfoldWay.FureyIdealTowerTest`). Over any field `K ∋ i` with `i² = −1`
(characteristic zero), `su3 e₁` acts on the Furey level-1 triplet `span_K(f₁, f₂, f₃) ≅ K³`
(`FureyIdeal.psi`). The action is `ℚ`-linear, bracket-preserving and injective
(`psi_bracket`, `psi_add`, `psi_smul`, `psi_injective`); its image is traceless
(`colourSpan_le_slEnd`); and the `K`-Lie span of the image, `colourSpan i`, contains all four
Chevalley vectors (`chevE0_mem` … `chevF1_mem`), each obtained as a root projection of one
derivation under the adjoint action of a diagonal one. The span is all of `sl₃(K)`
(`colourSpan_eq_slEnd`), and the `K`-extension of the action is faithful
(`psi_basis_linearIndependent`).

**Matching with the tower triplet.** The tower's 3-strand colour space is `Fin 3 → K`, the space
`Ř(q, qi)` and the Chevalley vectors act on. Furey's triplet is matched to it by `tCoord`, under which
the action contains those Chevalley vectors. The matching is unique up to a scalar: an endomorphism
commuting with the four Chevalley vectors is scalar (`eq_smul_one_of_commute_chev`), so one commuting
with every `psi i D` is scalar (`FureyIdeal.eq_smul_one_of_commute_psi`). The two complex structures
`i` and `-i` (`+L_e`, `−L_e`) give inequivalent triplets: the only map intertwining them on the two
Cartan derivations is `0` (`FureyIdeal.intertwine_conj_eq_zero`). The `-i` triplet is Furey's level-2
triplet (`FureyIdeal.fock_neg_tIdx`, `FureyIdeal.extD_level2_expand`). So naming the tower triplet
leaves exactly one choice: Furey's level-1 triplet (anti-down quarks, sign `+i`) or her level-2 triplet
(up quarks, sign `-i`), arXiv:1611.09182 §6.8. That choice is an identification, not a theorem.

Proved here (Part 1, over any commutative ring `K`):
* `offdiag_of_primDelta_commute_rCheckN` — if the primitive coproduct of a `3 × 3` kernel commutes
  with `Ř(q, qi)`, then `q − 1` and `qi − 1` kill each of its off-diagonal entries.
* `smul_commutator_entry_eq_of_offdiag` — kernels whose off-diagonal part is killed by `c` commute
  up to `c`.
* `smul_lie_eq_zero_of_primDelta_commute` — for an injective Lie hom `Φ : g → gl₃(K)` whose image
  passes the primitive test, `(q − 1) • ⁅x, y⁆ = 0`.
* `q_eq_one_of_primDelta_commute` — with no zero divisors on `g`, one nonzero bracket forces `q = 1`.

-- Ref: [furey2016] Furey (2016), Standard model physics from an algebra?, arXiv:1611.09182v1, §§6.2, 6.7–6.8 — SU(3)_c × U(1)_em as the C ⊗ O minimal-left-ideal symmetry subgroup of G₂ fixing an imaginary octonionic unit
-- Ref: [dubois-violette-todorov2018] Dubois-Violette & Todorov (2018), Exceptional quantum geometry and particle physics II, Nucl. Phys. B 938, 751–761 — 1 ⊕ 3 decomposition of O under su(3) = ker(ev_e)
-/

-- Lean v4.35 port: `LieRing.ofAssociativeRing` is no longer a global instance.
attribute [local instance 100] LieRing.ofAssociativeRing

namespace QOU.StandardModel

open QOU.IwahoriHecke.TensorEmbedGL QOU.IwahoriHecke.JimboClassicalLimit Matrix

/-- **Every off-diagonal entry is killed by `q - 1` and `qi - 1`.** If the primitive coproduct of a
`3 × 3` kernel `x` commutes with Jimbo's crossing `Ř(q, qi)`, then `(q - 1) x_ab = 0` and
`(qi - 1) x_ab = 0` for every `a ≠ b`. The `((a,a),(b,a))` and `((a,a),(a,b))` entries of the
commutator carry these factors; `comm_entry_q`, `comm_entry_qi` are the case `x = E₀₁`. -/
theorem offdiag_of_primDelta_commute_rCheckN {R : Type*} [CommRing R] (q qi : R)
    (x : Fin 3 → Fin 3 → R)
    (h : rCheckN q qi * primDelta x = primDelta x * rCheckN q qi) (a b : Fin 3) (hab : a ≠ b) :
    (q - 1) * x a b = 0 ∧ (qi - 1) * x a b = 0 := by
  have e1 := congrArg (fun M => M (a, a) (b, a)) h
  have e2 := congrArg (fun M => M (a, a) (a, b)) h
  fin_cases a <;> fin_cases b <;> simp at hab <;>
  simp [mul_apply, Fintype.sum_prod_type, Fin.sum_univ_three, primDelta,
    rCheckN_apply, Prod.ext_iff] at e1 e2 <;>
  simp only [Fin.isValue, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;>
  constructor <;> first
    | linear_combination e1 | linear_combination -e1
    | linear_combination e2

/-- **Kernels whose off-diagonal part is killed by `c` commute up to `c`.** Each term
`X_ak Y_kb - Y_ak X_kb` of the commutator has an off-diagonal factor, or is `X_aa Y_aa - Y_aa X_aa`. -/
theorem smul_commutator_entry_eq_of_offdiag {R : Type*} [CommRing R] {ι : Type*} [Fintype ι]
    [DecidableEq ι] (c : R) (X Y : ι → ι → R)
    (hX : ∀ a b, a ≠ b → c * X a b = 0) (hY : ∀ a b, a ≠ b → c * Y a b = 0) (a b : ι) :
    c * ∑ k, X a k * Y k b = c * ∑ k, Y a k * X k b := by
  rw [← sub_eq_zero, ← mul_sub, ← Finset.sum_sub_distrib, Finset.mul_sum]
  refine Finset.sum_eq_zero fun k _ => ?_
  by_cases hak : a = k
  · subst hak
    by_cases hab : a = b
    · subst hab; ring
    · linear_combination X a a * hY a b hab - Y a a * hX a b hab
  · linear_combination Y k b * hX a k hak - X k b * hY a k hak

/-- **The primitive test kills `(q - 1)` times every bracket.** For an injective Lie hom
`Φ : g → gl₃(K)` whose image matrices have primitive coproducts commuting with `Ř(q, qi)`, every
image matrix has its off-diagonal part killed by `q - 1`, so `(q - 1)` times a commutator of image
matrices vanishes, and injectivity of `Φ` pulls this back to `g`. -/
theorem smul_lie_eq_zero_of_primDelta_commute {K : Type*} [CommRing K] {g : Type*} [LieRing g]
    [LieAlgebra K g] (q qi : K) (Φ : g →ₗ⁅K⁆ Matrix (Fin 3) (Fin 3) K) (hinj : Function.Injective Φ)
    (hΦ : ∀ x, rCheckN q qi * primDelta (Φ x) = primDelta (Φ x) * rCheckN q qi) (x y : g) :
    (q - 1) • ⁅x, y⁆ = 0 := by
  apply hinj
  rw [map_smul, LieHom.map_lie, map_zero, Ring.lie_def]
  ext a b
  rw [smul_apply (A := _), sub_apply (A := _), zero_apply (m := _)]
  simp only [mul_apply, smul_eq_mul, mul_sub]
  exact sub_eq_zero.mpr (smul_commutator_entry_eq_of_offdiag _ _ _
    (fun a b hab => (offdiag_of_primDelta_commute_rCheckN q qi _ (hΦ x) a b hab).1)
    (fun a b hab => (offdiag_of_primDelta_commute_rCheckN q qi _ (hΦ y) a b hab).1) a b)

/-- **The `q = 1` obstruction.** One nonzero bracket in `g` forces `q = 1` for any injective Lie hom
into `gl₃(K)` whose image passes the primitive test. The colour algebra `su3 e ⊗ ℚ(i)` is not
abelian, so the primitive test holds for it at `q = 1` or not at all. -/
theorem q_eq_one_of_primDelta_commute {K : Type*} [CommRing K] {g : Type*} [LieRing g]
    [LieAlgebra K g] [NoZeroSMulDivisors K g] (q qi : K) (Φ : g →ₗ⁅K⁆ Matrix (Fin 3) (Fin 3) K)
    (hinj : Function.Injective Φ)
    (hΦ : ∀ x, rCheckN q qi * primDelta (Φ x) = primDelta (Φ x) * rCheckN q qi)
    {x y : g} (hxy : ⁅x, y⁆ ≠ 0) : q = 1 :=
  sub_eq_zero.mp ((NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero
    (smul_lie_eq_zero_of_primDelta_commute q qi Φ hinj hΦ x y)).resolve_right hxy)

end QOU.StandardModel

/-!
## Part 2 — `ColourBridgeQ` — the colour bridge through Jimbo's `U_q(sl₃)` coproduct

Bean `qou-z4wf` (parent: SM closure epic `qou-4iop`). Asking the **primitive** coproduct
`x ⊗ 1 + 1 ⊗ x` of every image matrix to commute with Jimbo's crossing `Ř(q, q⁻¹)` forces `q = 1`
for any non-abelian colour algebra (`q_eq_one_of_primDelta_commute`, Part 1).

The tower's colour channel is a `U_q(sl₃)`-module, not a Lie-module: Jimbo (1986). This file states
the bridge through the deformed coproduct instead and proves the deformed half:

* `chevE i`, `chevF i` (`i : Fin 2`) are the Chevalley root vectors `E_{i,i+1}`, `E_{i+1,i}` on the
  colour triplet `Fin 3 → R`; `cartanK q qi i = diag(…, q, qi, …)` is the Cartan generator `K_i`.
  In the vector representation `E_i`, `F_i` do not depend on `q`; only `K_i` and the coproduct do.
* `qDeltaE`, `qDeltaF`, `qDeltaK`: Jimbo's coproduct `Δ E = E ⊗ 1 + K ⊗ E`, `Δ F = F ⊗ K⁻¹ + 1 ⊗ F`,
  `Δ K = K ⊗ K`, acting on `Fin 3 × Fin 3 → R`.
* `rCheckEnd q qi` is the tower's crossing `rCheckN q qi` (`TensorEmbedGL`) as an endomorphism.

Proved here (sorry-free, generic `CommRing R`, the only arithmetic input `q * qi = 1`):

* `jimbo_coproduct_commutes_rCheck`: for every `i`, `Ř` commutes with `Δ E_i`, `Δ F_i`, `Δ K_i`.
  This is the statement the old class asked of the primitive coproduct, true at every `q`.
* `uq_sl3_vector_relations`: `K_i K_i⁻¹ = 1`, `K_i E_i K_i⁻¹ = q² E_i`, `K_i F_i K_i⁻¹ = qi² F_i`,
  and `(q - qi)(E_i F_i - F_i E_i) = K_i - K_i⁻¹` (division-free form), so the four operators are a
  `U_q(sl₃)` vector representation.
* `qDeltaE_classical`: at `q = qi = 1`, `K_i = 1` and `Δ E_i` is the primitive coproduct. The
  `q = 1` face of the new statement is the old one.

The conjectural content left in `ColourBridgeQ K g` is `q`-free: the colour Lie algebra `g` acts
faithfully and bracket-preservingly on the triplet, and its image contains the Chevalley root vectors,
which are the `q = 1` shadows of the `U_q` generators above. The intended instance is
`g = su3 e ⊗ ℚ(i)`; it is **not provided** (complexification of `su3 e` is not formalised). The
calibration `colourBridgeQ_gl3` shows the class holds for `gl₃` itself, so it is not vacuous, and,
unlike the old class, it does not force `q = 1` anywhere.

-- Ref: [jimbo1986] Jimbo (1986), A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang-Baxter equation, Lett. Math. Phys. 11, 247-252
-- Ref: [furey2016] Furey (2016), Standard model physics from an algebra?, arXiv:1611.09182v1, §§6.2, 6.7–6.8
-- Ref: [dubois-violette-todorov2018] Dubois-Violette & Todorov (2018), Nucl. Phys. B 938, 751–761
-/

namespace QOU.StandardModel.JimboColour

open QOU.IwahoriHecke.TensorEmbedGL

variable {R : Type*} [CommRing R]

/-! ## Kernels and the endomorphism they define -/

/-- The endomorphism `v ↦ (a ↦ ∑ b, k a b * v b)` of `ι → R` with kernel `k`. -/
def kerEnd {ι : Type*} [Fintype ι] (k : ι → ι → R) : Module.End R (ι → R) where
  toFun v a := ∑ b, k a b * v b
  map_add' v w := by funext a; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c v := by funext a; simp [Finset.mul_sum, mul_left_comm]

/-- Kernel product. -/
def kerMul {ι : Type*} [Fintype ι] (k l : ι → ι → R) : ι → ι → R :=
  fun a b => ∑ c, k a c * l c b

theorem kerEnd_comp {ι : Type*} [Fintype ι] (k l : ι → ι → R) :
    kerEnd k ∘ₗ kerEnd l = kerEnd (kerMul k l) := by
  ext v a
  simp only [LinearMap.comp_apply, kerEnd, LinearMap.coe_mk, AddHom.coe_mk, kerMul]
  simp only [Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun c _ => by ring

theorem kerEnd_one {ι : Type*} [Fintype ι] [DecidableEq ι] :
    kerEnd (fun a b : ι => if a = b then (1 : R) else 0) = 1 := by
  ext v a
  simp [kerEnd]

/-- Tensor product of two `3 × 3` kernels, a kernel on `Fin 3 × Fin 3`. -/
def kronK (k l : Fin 3 → Fin 3 → R) : Fin 3 × Fin 3 → Fin 3 × Fin 3 → R :=
  fun a b => k a.1 b.1 * l a.2 b.2

/-! ## The `U_q(sl₃)` vector representation and Jimbo's coproduct -/

/-- Identity kernel. -/
def idK : Fin 3 → Fin 3 → R := fun a b => if a = b then 1 else 0

/-- Kernel of the Chevalley raising vector `E_i = E_{i,i+1}`. -/
def eK (i : Fin 2) : Fin 3 → Fin 3 → R :=
  fun a b => if a = i.castSucc ∧ b = i.succ then 1 else 0

/-- Kernel of the Chevalley lowering vector `F_i = E_{i+1,i}`. -/
def fK (i : Fin 2) : Fin 3 → Fin 3 → R :=
  fun a b => if a = i.succ ∧ b = i.castSucc then 1 else 0

/-- Kernel of the Cartan generator `K_i = diag(…, q, qi, …)` (`q` at `i`, `qi` at `i + 1`). -/
def kK (q qi : R) (i : Fin 2) : Fin 3 → Fin 3 → R :=
  fun a b => if a = b then (if a = i.castSucc then q else if a = i.succ then qi else 1) else 0

/-- Chevalley raising vector `E_i` on the colour triplet. -/
def chevE (i : Fin 2) : Module.End R (Fin 3 → R) := kerEnd (eK i)

/-- Chevalley lowering vector `F_i` on the colour triplet. -/
def chevF (i : Fin 2) : Module.End R (Fin 3 → R) := kerEnd (fK i)

/-- Cartan generator `K_i`. -/
def cartanK (q qi : R) (i : Fin 2) : Module.End R (Fin 3 → R) := kerEnd (kK q qi i)

/-- Jimbo's coproduct of `E_i`: `E_i ⊗ 1 + K_i ⊗ E_i`. -/
def qDeltaE (q qi : R) (i : Fin 2) : Module.End R (Fin 3 × Fin 3 → R) :=
  kerEnd (kronK (eK i) idK + kronK (kK q qi i) (eK i))

/-- Jimbo's coproduct of `F_i`: `F_i ⊗ K_i⁻¹ + 1 ⊗ F_i`. -/
def qDeltaF (q qi : R) (i : Fin 2) : Module.End R (Fin 3 × Fin 3 → R) :=
  kerEnd (kronK (fK i) (kK qi q i) + kronK idK (fK i))

/-- Jimbo's coproduct of `K_i`: `K_i ⊗ K_i`. -/
def qDeltaK (q qi : R) (i : Fin 2) : Module.End R (Fin 3 × Fin 3 → R) :=
  kerEnd (kronK (kK q qi i) (kK q qi i))

/-- The tower's crossing `rCheckN q qi` (`TensorEmbedGL`) as an endomorphism of
`Fin 3 × Fin 3 → R`. -/
def rCheckEnd (q qi : R) : Module.End R (Fin 3 × Fin 3 → R) :=
  kerEnd (fun a b => rCheckN (d := 3) q qi a b)

/-! ## The deformed coproduct commutes with the tower crossing at every `q` -/

/-- Kernel form of the commutation: for a kernel `D` on `Fin 3 × Fin 3`, `Ř D = D Ř` as kernels.
Each entry is a polynomial identity in `q, qi`, true modulo `q * qi = 1`. -/
private abbrev RK (q qi : R) : Fin 3 × Fin 3 → Fin 3 × Fin 3 → R :=
  fun a b => rCheckN (d := 3) q qi a b

set_option maxHeartbeats 4000000 in
private theorem commE (q qi : R) (hq : q * qi = 1) (i : Fin 2) :
    kerMul (RK q qi) (kronK (eK i) idK + kronK (kK q qi i) (eK i)) =
      kerMul (kronK (eK i) idK + kronK (kK q qi i) (eK i)) (RK q qi) := by
  funext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [kerMul, Fintype.sum_prod_type, Fin.sum_univ_three, Pi.add_apply]
  fin_cases i <;> fin_cases a1 <;> fin_cases a2 <;> fin_cases b1 <;> fin_cases b2 <;>
    simp [RK, rCheckN_apply, kronK, eK, kK, idK] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

set_option maxHeartbeats 4000000 in
private theorem commF (q qi : R) (hq : q * qi = 1) (i : Fin 2) :
    kerMul (RK q qi) (kronK (fK i) (kK qi q i) + kronK idK (fK i)) =
      kerMul (kronK (fK i) (kK qi q i) + kronK idK (fK i)) (RK q qi) := by
  funext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [kerMul, Fintype.sum_prod_type, Fin.sum_univ_three, Pi.add_apply]
  fin_cases i <;> fin_cases a1 <;> fin_cases a2 <;> fin_cases b1 <;> fin_cases b2 <;>
    simp [RK, rCheckN_apply, kronK, fK, kK, idK] <;>
    first | ring1 | linear_combination hq | linear_combination -hq

set_option maxHeartbeats 4000000 in
private theorem commK (q qi : R) (i : Fin 2) :
    kerMul (RK q qi) (kronK (kK q qi i) (kK q qi i)) =
      kerMul (kronK (kK q qi i) (kK q qi i)) (RK q qi) := by
  funext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [kerMul, Fintype.sum_prod_type, Fin.sum_univ_three]
  fin_cases i <;> fin_cases a1 <;> fin_cases a2 <;> fin_cases b1 <;> fin_cases b2 <;>
    simp [RK, rCheckN_apply, kronK, kK] <;> ring

/-- **Jimbo's coproduct commutes with the tower crossing (`jimbo_coproduct_commutes_rCheck`).**
For `q * qi = 1` and each `i : Fin 2`, `Ř(q, qi)` commutes with `Δ E_i`, `Δ F_i` and `Δ K_i`.
Compare `JimboClassicalLimit.primitive_commute_rCheckN_iff`: the primitive coproduct commutes only
at `q = qi = 1`. -/
theorem jimbo_coproduct_commutes_rCheck (q qi : R) (hq : q * qi = 1) (i : Fin 2) :
    rCheckEnd q qi ∘ₗ qDeltaE q qi i = qDeltaE q qi i ∘ₗ rCheckEnd q qi ∧
    rCheckEnd q qi ∘ₗ qDeltaF q qi i = qDeltaF q qi i ∘ₗ rCheckEnd q qi ∧
    rCheckEnd q qi ∘ₗ qDeltaK q qi i = qDeltaK q qi i ∘ₗ rCheckEnd q qi := by
  unfold rCheckEnd qDeltaE qDeltaF qDeltaK
  simp only [kerEnd_comp]
  exact ⟨congrArg kerEnd (commE q qi hq i), congrArg kerEnd (commF q qi hq i),
    congrArg kerEnd (commK q qi i)⟩

/-! ## The four operators are a `U_q(sl₃)` vector representation -/

/-- **`U_q(sl₃)` relations in the vector representation (`uq_sl3_vector_relations`)**, division-free:
`K_i K_i⁻¹ = 1`, `K_i E_i K_i⁻¹ = q² E_i`, `K_i F_i K_i⁻¹ = qi² F_i`, and
`(q - qi)(E_i F_i - F_i E_i) = K_i - K_i⁻¹`. -/
theorem uq_sl3_vector_relations (q qi : R) (hq : q * qi = 1) (i : Fin 2) :
    cartanK q qi i * cartanK qi q i = 1 ∧
    cartanK q qi i * chevE i * cartanK qi q i = (q ^ 2) • chevE (R := R) i ∧
    cartanK q qi i * chevF i * cartanK qi q i = (qi ^ 2) • chevF (R := R) i ∧
    (q - qi) • (chevE (R := R) i * chevF i - chevF i * chevE i) =
      cartanK q qi i - cartanK qi q i := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · apply LinearMap.ext
    intro v
    funext a
    simp only [cartanK, chevE, chevF, Module.End.mul_apply, LinearMap.smul_apply,
      LinearMap.sub_apply, Module.End.one_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul,
      kerEnd, LinearMap.coe_mk, AddHom.coe_mk, Fin.sum_univ_three]
    fin_cases i <;> fin_cases a <;> simp [kK, eK, fK] <;>
      first | ring1 | linear_combination v 0 * hq | linear_combination v 1 * hq | linear_combination v 2 * hq

/-- **Classical face (`qDeltaE_classical`).** At `q = qi = 1`, `K_i = 1` and Jimbo's coproduct of
`E_i` is the primitive coproduct `E_i ⊗ 1 + 1 ⊗ E_i` of `JimboClassicalLimit`. -/
theorem qDeltaE_classical (i : Fin 2) :
    cartanK (1 : R) 1 i = 1 ∧
    qDeltaE (1 : R) 1 i = kerEnd (kronK (eK i) idK + kronK idK (eK i)) := by
  have hk : kK (1 : R) 1 i = idK := by
    funext a b; simp only [kK, idK]; split_ifs <;> rfl
  refine ⟨?_, ?_⟩
  · rw [cartanK, hk]; exact kerEnd_one
  · rw [qDeltaE, hk]

/-! ## The bridge, stated through the `q = 1` shadows of the `U_q` generators -/

/-- **Conjecture (colour bridge, `U_q` form).** The colour Lie algebra `g` (intended:
`su3 e ⊗ ℚ(i)`) maps injectively and bracket-preservingly into `End(K³)`, and its image contains the
Chevalley root vectors `E_i`, `F_i`, the `q = 1` shadows of the `U_q(sl₃)` generators whose Jimbo
coproduct commutes with the tower crossing at every `q` (`jimbo_coproduct_commutes_rCheck`).
`q` does not appear: the deformation lives in the coproduct, not in the colour action. -/
class ColourBridgeQ (K : Type*) [CommRing K] (g : Type*) [LieRing g] [LieAlgebra K g] :
    Prop where
  /-- A faithful Lie action on the tower triplet whose image contains the Chevalley vectors. -/
  bridge : ∃ Φ : g →ₗ⁅K⁆ Module.End K (Fin 3 → K), Function.Injective Φ ∧
    ∀ i : Fin 2, (∃ x, Φ x = chevE i) ∧ (∃ y, Φ y = chevF i)

/-- **Tower compatibility from the class.** Under `ColourBridgeQ K g`, for every `q` with
`q * qi = 1`, each Chevalley vector in the image of `Φ` has a Jimbo coproduct commuting with
`Ř(q, qi)`. -/
theorem ColourBridgeQ.tower_compatible (K : Type*) [CommRing K] (g : Type*) [LieRing g]
    [LieAlgebra K g] [h : ColourBridgeQ K g] (q qi : K) (hq : q * qi = 1) :
    ∃ Φ : g →ₗ⁅K⁆ Module.End K (Fin 3 → K), Function.Injective Φ ∧
      ∀ i : Fin 2, (∃ x, Φ x = chevE i) ∧ (∃ y, Φ y = chevF i) ∧
        rCheckEnd q qi ∘ₗ qDeltaE q qi i = qDeltaE q qi i ∘ₗ rCheckEnd q qi ∧
        rCheckEnd q qi ∘ₗ qDeltaF q qi i = qDeltaF q qi i ∘ₗ rCheckEnd q qi := by
  obtain ⟨Φ, hinj, hgen⟩ := h.bridge
  refine ⟨Φ, hinj, fun i => ⟨(hgen i).1, (hgen i).2, ?_, ?_⟩⟩
  · exact (jimbo_coproduct_commutes_rCheck q qi hq i).1
  · exact (jimbo_coproduct_commutes_rCheck q qi hq i).2.1

/-- **Calibration: `gl₃` satisfies the class**, with `Φ = id`. The class carries no `q` and pairs
with the tower crossing at every `q` through `ColourBridgeQ.tower_compatible`. -/
theorem colourBridgeQ_gl3 (K : Type*) [CommRing K] :
    ColourBridgeQ K (Module.End K (Fin 3 → K)) :=
  ⟨⟨LieHom.id, Function.injective_id, fun i => ⟨⟨chevE i, rfl⟩, ⟨chevF i, rfl⟩⟩⟩⟩

/-! ## `sl₃` satisfies the class -/

/-- Diagonal unit kernel `E_{jj}`. -/
def dK (j : Fin 3) : Fin 3 → Fin 3 → R := fun a b => if a = j ∧ b = j then 1 else 0

/-- **Traceless endomorphisms of the triplet** (`slEnd`), the Lie subalgebra `sl₃(K)`, stated
without coordinates: `f` with `trace f = 0`. -/
def slEnd (K : Type*) [CommRing K] : LieSubalgebra K (Module.End K (Fin 3 → K)) where
  carrier := {f | LinearMap.trace K (Fin 3 → K) f = 0}
  add_mem' ha hb := by
    simp only [Set.mem_setOf_eq, map_add] at *
    rw [ha, hb, add_zero]
  zero_mem' := by simp
  smul_mem' c f hf := by
    simp only [Set.mem_setOf_eq, map_smul] at *
    rw [hf, smul_zero]
  lie_mem' {f g} _ _ := by
    simp only [Set.mem_setOf_eq, Ring.lie_def, map_sub, LinearMap.trace_mul_comm, sub_self]

private theorem eK_comm (i : Fin 2) :
    eK (R := R) i = fun a b => kerMul (dK i.castSucc) (eK i) a b - kerMul (eK i) (dK i.castSucc) a b := by
  funext a b
  simp only [kerMul, Fin.sum_univ_three]
  fin_cases i <;> fin_cases a <;> fin_cases b <;> simp [eK, dK]

private theorem fK_comm (i : Fin 2) :
    fK (R := R) i = fun a b => kerMul (dK i.succ) (fK i) a b - kerMul (fK i) (dK i.succ) a b := by
  funext a b
  simp only [kerMul, Fin.sum_univ_three]
  fin_cases i <;> fin_cases a <;> fin_cases b <;> simp [fK, dK]

private theorem kerEnd_sub {ι : Type*} [Fintype ι] (k l : ι → ι → R) :
    kerEnd (fun a b => k a b - l a b) = kerEnd k - kerEnd l := by
  ext v a
  simp [kerEnd, sub_mul, Finset.sum_sub_distrib]

private theorem trace_kerEnd_commutator (k l : Fin 3 → Fin 3 → R) :
    LinearMap.trace R (Fin 3 → R) (kerEnd (fun a b => kerMul k l a b - kerMul l k a b)) = 0 := by
  rw [kerEnd_sub, ← kerEnd_comp, ← kerEnd_comp, map_sub, ← Module.End.mul_eq_comp,
    ← Module.End.mul_eq_comp, LinearMap.trace_mul_comm, sub_self]

/-- `E_i` and `F_i` are traceless: each is a commutator with a diagonal unit. -/
theorem chevE_mem_slEnd (i : Fin 2) : chevE (R := R) i ∈ slEnd R := by
  show LinearMap.trace R (Fin 3 → R) (kerEnd (eK i)) = 0
  rw [eK_comm]
  exact trace_kerEnd_commutator _ _

theorem chevF_mem_slEnd (i : Fin 2) : chevF (R := R) i ∈ slEnd R := by
  show LinearMap.trace R (Fin 3 → R) (kerEnd (fK i)) = 0
  rw [fK_comm]
  exact trace_kerEnd_commutator _ _

/-- **`sl₃(K)` is a colour bridge (`colourBridgeQ_sl3`).** The inclusion of the traceless
endomorphisms is an injective Lie hom whose image contains every Chevalley vector. Through
`ColourBridgeQ.tower_compatible`, `sl₃(K)` therefore pairs with the tower crossing `Ř(q, qi)` at every
`q` with `q * qi = 1`. This is an instance of the class, not an identification of the octonion
stabilizer `su3 e` with `sl₃`; the octonion instance is `FureyIdeal.colourBridgeQ_octonion`. -/
instance colourBridgeQ_sl3 (K : Type*) [CommRing K] : ColourBridgeQ K (slEnd K) :=
  ⟨⟨(slEnd K).incl, fun _ _ h => Subtype.ext h,
    fun i => ⟨⟨⟨chevE i, chevE_mem_slEnd i⟩, rfl⟩, ⟨⟨chevF i, chevF_mem_slEnd i⟩, rfl⟩⟩⟩⟩

/-! ## Kernel calculus for the octonion bridge

Brackets, sums, scalars and traces of kernel endomorphisms, and the root projection
`kerEnd_poly_mem` used by `FureyIdeal.colourBridgeQ_octonion`. -/
theorem kerEnd_apply {ι : Type*} [Fintype ι] (k : ι → ι → R) (v : ι → R) (a : ι) :
    kerEnd k v a = ∑ b, k a b * v b := rfl

theorem kerEnd_injective {ι : Type*} [Fintype ι] [DecidableEq ι] {k l : ι → ι → R}
    (h : kerEnd k = kerEnd l) : k = l := by
  funext a b
  have := congrFun (LinearMap.congr_fun h (Pi.single b 1)) a
  simpa [kerEnd_apply, Pi.single_apply] using this

theorem kerEnd_lie (k l : Fin 3 → Fin 3 → R) :
    ⁅kerEnd k, kerEnd l⁆ = kerEnd (fun a b => kerMul k l a b - kerMul l k a b) := by
  rw [Ring.lie_def, Module.End.mul_eq_comp, Module.End.mul_eq_comp, kerEnd_comp, kerEnd_comp]
  ext v a
  simp [kerEnd_apply, sub_mul, Finset.sum_sub_distrib]

theorem kerEnd_add (k l : Fin 3 → Fin 3 → R) :
    kerEnd k + kerEnd l = kerEnd (fun a b => k a b + l a b) := by
  ext v a
  simp [kerEnd_apply, add_mul, Finset.sum_add_distrib]

theorem kerEnd_smul (c : R) (k : Fin 3 → Fin 3 → R) :
    c • kerEnd k = kerEnd (fun a b => c * k a b) := by
  ext v a
  simp [kerEnd_apply, Finset.mul_sum, mul_assoc]

theorem trace_kerEnd (k : Fin 3 → Fin 3 → R) :
    LinearMap.trace R (Fin 3 → R) (kerEnd k) = ∑ a, k a a := by
  have h : kerEnd k = ∑ a, ∑ b, k a b •
      (LinearMap.proj (R := R) (φ := fun _ : Fin 3 => R) b).smulRight (Pi.single a (1 : R)) := by
    ext v c
    fin_cases v <;> fin_cases c <;> simp [kerEnd_apply, Pi.single_apply, Fin.sum_univ_three]
  rw [h]
  simp [LinearMap.trace_smulRight, Fin.sum_univ_three]

/-- Diagonal kernel. -/
def dgK (d : Fin 3 → R) : Fin 3 → Fin 3 → R := fun a b => if a = b then d a else 0

theorem kerEnd_lie_dgK (d : Fin 3 → R) (Y : Fin 3 → Fin 3 → R) :
    ⁅kerEnd (dgK d), kerEnd Y⁆ = kerEnd (fun a b => (d a - d b) * Y a b) := by
  rw [kerEnd_lie]
  congr 1
  funext a b
  fin_cases a <;> fin_cases b <;> simp [kerMul, dgK, Fin.sum_univ_three] <;> ring

theorem kerEnd_poly_mem (S : LieSubalgebra R (Module.End R (Fin 3 → R))) (d : Fin 3 → R)
    (Y : Fin 3 → Fin 3 → R) (hA : kerEnd (dgK d) ∈ S) (hY : kerEnd Y ∈ S) (c₁ c₂ c₃ c₄ : R) :
    kerEnd (fun a b => (c₁ * (d a - d b) + c₂ * (d a - d b) ^ 2 + c₃ * (d a - d b) ^ 3 +
      c₄ * (d a - d b) ^ 4) * Y a b) ∈ S := by
  have h1 := S.lie_mem hA hY
  have h2 := S.lie_mem hA h1
  have h3 := S.lie_mem hA h2
  have h4 := S.lie_mem hA h3
  have := S.add_mem (S.add_mem (S.add_mem (S.smul_mem c₁ h1) (S.smul_mem c₂ h2))
    (S.smul_mem c₃ h3)) (S.smul_mem c₄ h4)
  simp only [kerEnd_lie_dgK, kerEnd_smul, kerEnd_add] at this
  convert this using 2
  funext a b
  ring

/-- Every endomorphism of `R³` is the kernel endomorphism of its own matrix entries. -/
theorem eq_kerEnd_self (f : Module.End R (Fin 3 → R)) :
    f = kerEnd (fun a b => f (Pi.single b 1) a) := by
  ext v c
  fin_cases v <;> fin_cases c <;> simp [kerEnd_apply, Fin.sum_univ_three, Pi.single_apply]

/-- **The Chevalley vectors generate `sl₃`.** A Lie subalgebra containing `E_i`, `F_i` contains
every traceless endomorphism of `R³`. -/
theorem slEnd_le_of_chev (S : LieSubalgebra R (Module.End R (Fin 3 → R)))
    (hE : ∀ j, chevE j ∈ S) (hF : ∀ j, chevF j ∈ S) : slEnd R ≤ S := by
  intro f hf
  have ht : LinearMap.trace R (Fin 3 → R) f = 0 := hf
  set k : Fin 3 → Fin 3 → R := fun a b => f (Pi.single b 1) a with hk
  have hf' := eq_kerEnd_self f
  rw [← hk] at hf'
  rw [hf', trace_kerEnd, Fin.sum_univ_three] at ht
  have hmem := S.add_mem (S.add_mem (S.add_mem (S.add_mem (S.add_mem (S.add_mem (S.add_mem
    (S.smul_mem (k 0 1) (hE 0)) (S.smul_mem (k 1 0) (hF 0)))
    (S.smul_mem (k 1 2) (hE 1))) (S.smul_mem (k 2 1) (hF 1)))
    (S.smul_mem (k 0 2) (S.lie_mem (hE 0) (hE 1))))
    (S.smul_mem (k 2 0) (S.lie_mem (hF 1) (hF 0))))
    (S.smul_mem (k 0 0) (S.lie_mem (hE 0) (hF 0))))
    (S.smul_mem (k 0 0 + k 1 1) (S.lie_mem (hE 1) (hF 1)))
  simp only [chevE, chevF, kerEnd_lie, kerEnd_smul, kerEnd_add] at hmem
  rw [hf']
  convert hmem using 2
  funext a b
  have h22 : k 2 2 = -(k 0 0) - k 1 1 := by linear_combination ht
  fin_cases a <;> fin_cases b <;> simp [eK, fK, kerMul, Fin.sum_univ_three, h22] <;> ring

/-- **Schur's lemma for the vector representation.** An endomorphism of `R³` that commutes with
the four Chevalley vectors `E₀, E₁, F₀, F₁` is the scalar `A e₀₀`. So a coordinatisation of a
triplet in which a Lie action becomes the tower's Chevalley vectors is unique up to a scalar. -/
theorem eq_smul_one_of_commute_chev (A : Module.End R (Fin 3 → R))
    (hE : ∀ j, A ∘ₗ chevE j = chevE j ∘ₗ A) (hF : ∀ j, A ∘ₗ chevF j = chevF j ∘ₗ A) :
    A = A (Pi.single 0 1) 0 • 1 := by
  have hA := eq_kerEnd_self A
  set k : Fin 3 → Fin 3 → R := fun a b => A (Pi.single b 1) a with hk
  have key : ∀ l : Fin 3 → Fin 3 → R, A ∘ₗ kerEnd l = kerEnd l ∘ₗ A →
      ∀ a b, kerMul k l a b = kerMul l k a b := by
    intro l h a b
    rw [hA, kerEnd_comp, kerEnd_comp] at h
    exact congrFun (congrFun (kerEnd_injective h) a) b
  have e0 := key _ (hE 0)
  have e1 := key _ (hE 1)
  have f0 := key _ (hF 0)
  have f1 := key _ (hF 1)
  have r : ∀ a b, k a b = if a = b then k 0 0 else 0 := by
    have := fun a b => And.intro (e0 a b) (And.intro (e1 a b) (And.intro (f0 a b) (f1 a b)))
    intro a b
    have h01 := this 0 1
    have h02 := this 0 2
    have h12 := this 1 2
    have h10 := this 1 0
    have h00 := this 0 0
    have h11 := this 1 1
    have h21 := this 2 1
    have h20 := this 2 0
    have h22 := this 2 2
    simp [kerMul, eK, fK] at h01 h02 h12 h10 h00 h11 h21 h20 h22
    have d11 : k 1 1 = k 0 0 := h10.2
    have d22 : k 2 2 = k 0 0 := h21.2.trans h10.2
    fin_cases a <;> fin_cases b <;>
      simp [h00.2, h01.2, h11.1, h11.2.2.2, h21.1, h20.1, d11, d22]
  calc A = kerEnd k := hA
    _ = k 0 0 • kerEnd (fun a b : Fin 3 => if a = b then (1 : R) else 0) := by
      rw [kerEnd_smul]; congr 1; funext a b; rw [r a b]; split_ifs <;> simp
    _ = A (Pi.single 0 1) 0 • 1 := by rw [kerEnd_one]
/-!
## Part 3 — the colour action on the three-strand state space

Bean `qou-z4wf`, owner "work it" (2026-12-13). The tower's Hecke action `H₃(q)` on the three-strand
space `(K³)^{⊗3}` is generated by the two strand crossings `Ř₁ = Ř ⊗ 1` (`rc1N`) and `Ř₂ = 1 ⊗ Ř`
(`rc2N`) of `TensorEmbedGL`. Proved here (generic `CommRing R`, only input `q * qi = 1`):

* `jimbo_three_strand_commutes`: the iterated Jimbo coproducts `Δ² E_i`, `Δ² F_i`, `Δ² K_i` commute
  with `Ř₁` and `Ř₂`. Coassociativity (`dE2_eq_reK` and its twins) reduces both to
  `jimbo_coproduct_commutes_rCheck`. This is the three-strand half of Jimbo's quantum Schur–Weyl
  duality.
* `qDelta2_classical`: at `q = qi = 1` these are the primitive coproducts of the Chevalley vectors.
* `lie3End`: the primitive coproduct `x ↦ x ⊗ 1 ⊗ 1 + 1 ⊗ x ⊗ 1 + 1 ⊗ 1 ⊗ x` is a Lie hom
  `End(R³) → End((R³)^{⊗3})`, injective when `3` is not a zero divisor (`lie3End_injective`).
* `lie3End_commutes_of_mem_slEnd`: on all of `sl₃`, the `q = 1` action commutes with both crossings.

The general `n`-strand statement, in any monoidal preadditive category, is
`QOU.StandardModel.BraidedColour.sig_comm_skewPow` below.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

section ThreeStrand

/-- Identity kernel on any finite index type. -/
def idG {ι : Type*} [DecidableEq ι] : ι → ι → R := fun a b => if a = b then 1 else 0

/-- Tensor product of kernels on arbitrary index types. -/
def kronG {ι κ : Type*} (k : ι → ι → R) (l : κ → κ → R) : ι × κ → ι × κ → R :=
  fun a b => k a.1 b.1 * l a.2 b.2

/-- Reindex a kernel along an equivalence. -/
def reK {α β : Type*} (e : α ≃ β) (k : β → β → R) : α → α → R := fun a b => k (e a) (e b)

variable {ι κ α β : Type*} [Fintype ι] [Fintype κ] [Fintype α] [Fintype β]

theorem kerMul_kronG (k k' : ι → ι → R) (l l' : κ → κ → R) :
    kerMul (kronG k l) (kronG k' l') = kronG (kerMul k k') (kerMul l l') := by
  funext a b
  simp only [kerMul, kronG, Fintype.sum_prod_type, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => by ring

theorem kerMul_add_left (k l m : ι → ι → R) :
    kerMul (k + l) m = kerMul k m + kerMul l m := by
  funext a b; simp [kerMul, add_mul, Finset.sum_add_distrib]

theorem kerMul_add_right (k l m : ι → ι → R) :
    kerMul k (l + m) = kerMul k l + kerMul k m := by
  funext a b; simp [kerMul, mul_add, Finset.sum_add_distrib]

theorem kerMul_idG_left [DecidableEq ι] (k : ι → ι → R) : kerMul idG k = k := by
  funext a b; simp [kerMul, idG]

theorem kerMul_idG_right [DecidableEq ι] (k : ι → ι → R) : kerMul k idG = k := by
  funext a b; simp [kerMul, idG]

omit [Fintype ι] [Fintype κ] in
theorem kronG_idG [DecidableEq ι] [DecidableEq κ] :
    kronG (idG (R := R) (ι := ι)) (idG (ι := κ)) = idG := by
  funext a b
  simp only [kronG, idG, Prod.ext_iff]
  by_cases h1 : a.1 = b.1 <;> by_cases h2 : a.2 = b.2 <;> simp [h1, h2]

theorem kerMul_reK (e : α ≃ β) (k l : β → β → R) :
    kerMul (reK e k) (reK e l) = reK e (kerMul k l) := by
  funext a b
  simp only [kerMul, reK]
  exact Fintype.sum_equiv e _ _ (fun _ => rfl)


section Iterated

/-- The tower crossing kernel `Ř(q, qi)` on `Fin 3 × Fin 3`. -/
abbrev rK (q qi : R) : Fin 3 × Fin 3 → Fin 3 × Fin 3 → R := fun a b => rCheckN (d := 3) q qi a b

/-- Kernel of Jimbo's coproduct `Δ E_i`. -/
abbrev dEk (q qi : R) (i : Fin 2) : Fin 3 × Fin 3 → Fin 3 × Fin 3 → R :=
  kronK (eK i) idK + kronK (kK q qi i) (eK i)
/-- Kernel of `Δ F_i`. -/
abbrev dFk (q qi : R) (i : Fin 2) : Fin 3 × Fin 3 → Fin 3 × Fin 3 → R :=
  kronK (fK i) (kK qi q i) + kronK idK (fK i)
/-- Kernel of `Δ K_i`. -/
abbrev dKk (q qi : R) (i : Fin 2) : Fin 3 × Fin 3 → Fin 3 × Fin 3 → R :=
  kronK (kK q qi i) (kK q qi i)

theorem rK_comm_dEk (q qi : R) (hq : q * qi = 1) (i : Fin 2) :
    kerMul (rK q qi) (dEk q qi i) = kerMul (dEk q qi i) (rK q qi) := by
  have h := (jimbo_coproduct_commutes_rCheck q qi hq i).1
  simp only [rCheckEnd, qDeltaE, kerEnd_comp] at h
  exact kerEnd_injective h

theorem rK_comm_dFk (q qi : R) (hq : q * qi = 1) (i : Fin 2) :
    kerMul (rK q qi) (dFk q qi i) = kerMul (dFk q qi i) (rK q qi) := by
  have h := (jimbo_coproduct_commutes_rCheck q qi hq i).2.1
  simp only [rCheckEnd, qDeltaF, kerEnd_comp] at h
  exact kerEnd_injective h

theorem rK_comm_dKk (q qi : R) (hq : q * qi = 1) (i : Fin 2) :
    kerMul (rK q qi) (dKk q qi i) = kerMul (dKk q qi i) (rK q qi) := by
  have h := (jimbo_coproduct_commutes_rCheck q qi hq i).2.2
  simp only [rCheckEnd, qDeltaK, kerEnd_comp] at h
  exact kerEnd_injective h

/-- The reassociation `(V ⊗ V) ⊗ V ≃ V ⊗ (V ⊗ V)` of the three-strand index. -/
abbrev assoc3 : (Fin 3 × Fin 3) × Fin 3 ≃ Fin 3 × Fin 3 × Fin 3 := Equiv.prodAssoc _ _ _

/-- `Δ² E_i = E ⊗ 1 ⊗ 1 + K ⊗ E ⊗ 1 + K ⊗ K ⊗ E`, as `E ⊗ (1 ⊗ 1) + K ⊗ Δ E`. -/
def dE2 (q qi : R) (i : Fin 2) : Fin 3 × Fin 3 × Fin 3 → Fin 3 × Fin 3 × Fin 3 → R :=
  kronG (eK i) (kronG idG idG) + kronG (kK q qi i) (dEk q qi i)
/-- `Δ² F_i = F ⊗ K⁻¹ ⊗ K⁻¹ + 1 ⊗ F ⊗ K⁻¹ + 1 ⊗ 1 ⊗ F`, as `F ⊗ (K⁻¹ ⊗ K⁻¹) + 1 ⊗ Δ F`. -/
def dF2 (q qi : R) (i : Fin 2) : Fin 3 × Fin 3 × Fin 3 → Fin 3 × Fin 3 × Fin 3 → R :=
  kronG (fK i) (kronG (kK qi q i) (kK qi q i)) + kronG idG (dFk q qi i)
/-- `Δ² K_i = K ⊗ K ⊗ K`. -/
def dK2 (q qi : R) (i : Fin 2) : Fin 3 × Fin 3 × Fin 3 → Fin 3 × Fin 3 × Fin 3 → R :=
  kronG (kK q qi i) (dKk q qi i)

/-- Coassociativity: the same kernels, written as `(Δ ⊗ 1) Δ`. -/
theorem dE2_eq_reK (q qi : R) (i : Fin 2) :
    dE2 q qi i = reK assoc3.symm (kronG (dEk q qi i) idG + kronG (dKk q qi i) (eK i)) := by
  funext a b; simp only [dE2, reK, kronG, kronK, idG, idK, Pi.add_apply, Equiv.prodAssoc_symm_apply]; ring

theorem dF2_eq_reK (q qi : R) (i : Fin 2) :
    dF2 q qi i = reK assoc3.symm (kronG (dFk q qi i) (kK qi q i) + kronG (kronK idK idK) (fK i)) := by
  funext a b; simp only [dF2, reK, kronG, kronK, idG, idK, Pi.add_apply, Equiv.prodAssoc_symm_apply]; ring

theorem dK2_eq_reK (q qi : R) (i : Fin 2) :
    dK2 q qi i = reK assoc3.symm (kronG (dKk q qi i) (kK q qi i)) := by
  funext a b; simp only [dK2, reK, kronG, kronK, Equiv.prodAssoc_symm_apply]; ring

/-- The first strand crossing `Ř ⊗ 1` (`rc1N`) in reassociated form. -/
theorem rc1N_eq_reK (q qi : R) :
    (fun a b => rc1N (d := 3) q qi a b) = reK assoc3.symm (kronG (rK q qi) idG) := by
  funext a b; simp [rc1N, reK, kronG, idG]

/-- The second strand crossing `1 ⊗ Ř` (`rc2N`). -/
theorem rc2N_eq (q qi : R) :
    (fun a b => rc2N (d := 3) q qi a b) = kronG idG (rK q qi) := by
  funext a b; simp [rc2N, kronG, idG]


theorem kronK_idK : kronK (idK (R := R)) idK = idG := kronG_idG

set_option maxHeartbeats 4000000 in
/-- `Ř` commutes with `K ⊗ K` for any diagonal Cartan kernel `diag(…, a, b, …)`; in particular
with `K_i⁻¹ ⊗ K_i⁻¹`. -/
theorem rK_comm_kK2 (q qi a b : R) (i : Fin 2) :
    kerMul (rK q qi) (kronK (kK a b i) (kK a b i)) =
      kerMul (kronK (kK a b i) (kK a b i)) (rK q qi) := by
  funext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [kerMul, Fintype.sum_prod_type, Fin.sum_univ_three]
  fin_cases i <;> fin_cases a1 <;> fin_cases a2 <;> fin_cases b1 <;> fin_cases b2 <;>
    simp [rK, rCheckN_apply, kronK, kK] <;> ring

/-- `Δ² E_i` on the three-strand state space `(K³)^{⊗3}`. -/
def qDelta2E (q qi : R) (i : Fin 2) : Module.End R (Fin 3 × Fin 3 × Fin 3 → R) := kerEnd (dE2 q qi i)
/-- `Δ² F_i` on `(K³)^{⊗3}`. -/
def qDelta2F (q qi : R) (i : Fin 2) : Module.End R (Fin 3 × Fin 3 × Fin 3 → R) := kerEnd (dF2 q qi i)
/-- `Δ² K_i` on `(K³)^{⊗3}`. -/
def qDelta2K (q qi : R) (i : Fin 2) : Module.End R (Fin 3 × Fin 3 × Fin 3 → R) := kerEnd (dK2 q qi i)
/-- The first strand crossing `Ř₁ = Ř ⊗ 1` (`rc1N`) as an endomorphism. -/
def rc1End (q qi : R) : Module.End R (Fin 3 × Fin 3 × Fin 3 → R) :=
  kerEnd (fun a b => rc1N (d := 3) q qi a b)
/-- The second strand crossing `Ř₂ = 1 ⊗ Ř` (`rc2N`) as an endomorphism. -/
def rc2End (q qi : R) : Module.End R (Fin 3 × Fin 3 × Fin 3 → R) :=
  kerEnd (fun a b => rc2N (d := 3) q qi a b)

/-- **The colour action on the three-strand state space commutes with both strand crossings
(`jimbo_three_strand_commutes`).** For `q * qi = 1` and each `i : Fin 2`, the iterated Jimbo
coproducts `Δ² E_i`, `Δ² F_i`, `Δ² K_i` on `(K³)^{⊗3}` commute with `Ř₁` and with `Ř₂`, the two
generators of the tower's Hecke action `H₃(q)` on that space. -/
theorem jimbo_three_strand_commutes (q qi : R) (hq : q * qi = 1) (i : Fin 2) :
    (rc1End q qi ∘ₗ qDelta2E q qi i = qDelta2E q qi i ∘ₗ rc1End q qi ∧
     rc1End q qi ∘ₗ qDelta2F q qi i = qDelta2F q qi i ∘ₗ rc1End q qi ∧
     rc1End q qi ∘ₗ qDelta2K q qi i = qDelta2K q qi i ∘ₗ rc1End q qi) ∧
    (rc2End q qi ∘ₗ qDelta2E q qi i = qDelta2E q qi i ∘ₗ rc2End q qi ∧
     rc2End q qi ∘ₗ qDelta2F q qi i = qDelta2F q qi i ∘ₗ rc2End q qi ∧
     rc2End q qi ∘ₗ qDelta2K q qi i = qDelta2K q qi i ∘ₗ rc2End q qi) := by
  simp only [rc1End, rc2End, qDelta2E, qDelta2F, qDelta2K, kerEnd_comp]
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩ <;> congr 1
  · rw [rc1N_eq_reK, dE2_eq_reK, kerMul_reK, kerMul_reK]
    simp only [kerMul_add_left, kerMul_add_right, kerMul_kronG, kerMul_idG_left,
      kerMul_idG_right, rK_comm_dEk q qi hq, rK_comm_dKk q qi hq]
  · rw [rc1N_eq_reK, dF2_eq_reK, kerMul_reK, kerMul_reK]
    simp only [kerMul_add_left, kerMul_add_right, kerMul_kronG, kerMul_idG_left,
      kerMul_idG_right, kronK_idK, rK_comm_dFk q qi hq]
  · rw [rc1N_eq_reK, dK2_eq_reK, kerMul_reK, kerMul_reK]
    simp only [kerMul_kronG, kerMul_idG_left, kerMul_idG_right, rK_comm_dKk q qi hq]
  · rw [rc2N_eq]
    simp only [dE2, kerMul_add_left, kerMul_add_right, kerMul_kronG, kronG_idG, kerMul_idG_left,
      kerMul_idG_right, rK_comm_dEk q qi hq]
  · rw [rc2N_eq]
    simp only [dF2, kerMul_add_left, kerMul_add_right, kerMul_kronG, kerMul_idG_left,
      kerMul_idG_right, rK_comm_dFk q qi hq]
    rw [show kronG (kK qi q i) (kK qi q i) = kronK (kK qi q i) (kK (R := R) qi q i) from rfl,
      rK_comm_kK2]
  · rw [rc2N_eq]
    simp only [dK2, kerMul_kronG, kerMul_idG_left, kerMul_idG_right, rK_comm_dKk q qi hq]

end Iterated


section LieFace

/-- The primitive (Lie) coproduct `x ⊗ 1 ⊗ 1 + 1 ⊗ x ⊗ 1 + 1 ⊗ 1 ⊗ x` of a kernel on `Fin 3`. -/
def lie3 (k : Fin 3 → Fin 3 → R) : Fin 3 × Fin 3 × Fin 3 → Fin 3 × Fin 3 × Fin 3 → R :=
  kronG k (kronG idG idG) + kronG idG (kronG k idG) + kronG idG (kronG idG k)

/-- **Classical face (`qDelta2_classical`).** At `q = qi = 1` the iterated Jimbo coproducts are the
primitive coproducts of the Chevalley vectors, and `Δ² K_i = 1`. -/
theorem qDelta2_classical (i : Fin 2) :
    dE2 (1 : R) 1 i = lie3 (eK i) ∧ dF2 (1 : R) 1 i = lie3 (fK i) ∧ dK2 (1 : R) 1 i = idG := by
  have hk : kK (1 : R) 1 i = idG := by
    funext a b; simp only [kK, idG]; split_ifs <;> rfl
  refine ⟨?_, ?_, ?_⟩
  · funext a b
    simp only [dE2, lie3, dEk, hk, kronK, kronG, idK, idG, Pi.add_apply]; ring
  · funext a b
    simp only [dF2, lie3, dFk, hk, kronK, kronG, idK, idG, Pi.add_apply]; ring
  · funext a b
    simp only [dK2, dKk, hk, kronK, kronG, idG, Prod.ext_iff]
    by_cases h1 : a.1 = b.1 <;> by_cases h2 : a.2.1 = b.2.1 <;> by_cases h3 : a.2.2 = b.2.2 <;>
      simp [h1, h2, h3]

theorem kronG_add_left {ι κ : Type*} (k l : ι → ι → R) (m : κ → κ → R) :
    kronG (k + l) m = kronG k m + kronG l m := by
  funext a b; simp [kronG, add_mul]

theorem kronG_add_right {ι κ : Type*} (k : ι → ι → R) (l m : κ → κ → R) :
    kronG k (l + m) = kronG k l + kronG k m := by
  funext a b; simp [kronG, mul_add]

theorem kronG_sub_left {ι κ : Type*} (k l : ι → ι → R) (m : κ → κ → R) :
    kronG (k - l) m = kronG k m - kronG l m := by
  funext a b; simp [kronG, sub_mul]

theorem kronG_sub_right {ι κ : Type*} (k : ι → ι → R) (l m : κ → κ → R) :
    kronG k (l - m) = kronG k l - kronG k m := by
  funext a b; simp [kronG, mul_sub]

theorem kronG_smul_left {ι κ : Type*} (c : R) (k : ι → ι → R) (m : κ → κ → R) :
    kronG (c • k) m = c • kronG k m := by
  funext a b; simp [kronG, mul_assoc]

theorem kronG_smul_right {ι κ : Type*} (c : R) (k : ι → ι → R) (m : κ → κ → R) :
    kronG k (c • m) = c • kronG k m := by
  funext a b; simp [kronG, mul_left_comm]

theorem lie3_add (k l : Fin 3 → Fin 3 → R) : lie3 (k + l) = lie3 k + lie3 l := by
  simp only [lie3, kronG_add_left, kronG_add_right]; abel

theorem lie3_smul (c : R) (k : Fin 3 → Fin 3 → R) : lie3 (c • k) = c • lie3 k := by
  simp only [lie3, kronG_smul_left, kronG_smul_right, smul_add]

theorem lie3_sub (k l : Fin 3 → Fin 3 → R) : lie3 (k - l) = lie3 k - lie3 l := by
  simp only [lie3, kronG_sub_left, kronG_sub_right]; abel

/-- The primitive coproduct preserves commutators. -/
theorem lie3_bracket (k l : Fin 3 → Fin 3 → R) :
    kerMul (lie3 k) (lie3 l) - kerMul (lie3 l) (lie3 k) = lie3 (kerMul k l - kerMul l k) := by
  rw [lie3_sub]
  simp only [lie3, kerMul_add_left, kerMul_add_right, kerMul_kronG, kerMul_idG_left,
    kerMul_idG_right]
  abel

/-- **Faithfulness of the three-strand Lie face (`lie3_injective`).** When `3` is not a zero divisor
in `R`, the primitive coproduct determines the kernel. -/
theorem lie3_injective (h3 : ∀ r : R, (3 : R) * r = 0 → r = 0) {k l : Fin 3 → Fin 3 → R}
    (h : lie3 k = lie3 l) : k = l := by
  funext x y
  have e := congrFun (congrFun h (x, x, x)) (y, x, x)
  simp only [lie3, Pi.add_apply, kronG, idG] at e
  by_cases hxy : x = y
  · subst hxy
    simp only [if_true, mul_one, one_mul] at e
    exact sub_eq_zero.mp (h3 _ (by linear_combination e))
  · simpa [hxy] using e


/-- Kernel endomorphisms of any finite index type: `kerEnd` of a difference. -/
theorem kerEnd_subG {ι : Type*} [Fintype ι] (k l : ι → ι → R) :
    kerEnd (k - l) = kerEnd k - kerEnd l := by
  ext v a; simp [kerEnd_apply, sub_mul, Finset.sum_sub_distrib]

theorem kerEnd_addG {ι : Type*} [Fintype ι] (k l : ι → ι → R) :
    kerEnd (k + l) = kerEnd k + kerEnd l := by
  ext v a; simp [kerEnd_apply, add_mul, Finset.sum_add_distrib]

theorem kerEnd_smulG {ι : Type*} [Fintype ι] (c : R) (k : ι → ι → R) :
    kerEnd (c • k) = c • kerEnd k := by
  ext v a; simp [kerEnd_apply, Finset.mul_sum, mul_assoc]

theorem comp_comm_of_comm {M : Type*} [AddCommGroup M] [Module R M] {T A B : Module.End R M}
    (hA : T ∘ₗ A = A ∘ₗ T) (hB : T ∘ₗ B = B ∘ₗ T) : T ∘ₗ (A ∘ₗ B) = (A ∘ₗ B) ∘ₗ T := by
  rw [← LinearMap.comp_assoc, hA, LinearMap.comp_assoc, hB, ← LinearMap.comp_assoc]

/-- The matrix entries of an endomorphism of `R³`. -/
def kerOf (f : Module.End R (Fin 3 → R)) : Fin 3 → Fin 3 → R := fun a b => f (Pi.single b 1) a

theorem kerOf_kerEnd (k : Fin 3 → Fin 3 → R) : kerOf (kerEnd k) = k :=
  (kerEnd_injective (eq_kerEnd_self (kerEnd k))).symm

/-- **The three-strand Lie face as a Lie hom (`lie3End`).** `x ↦ x ⊗ 1 ⊗ 1 + 1 ⊗ x ⊗ 1 + 1 ⊗ 1 ⊗ x`,
from `End(R³)` to `End((R³)^{⊗3})`. -/
def lie3End : Module.End R (Fin 3 → R) →ₗ⁅R⁆ Module.End R (Fin 3 × Fin 3 × Fin 3 → R) where
  toFun f := kerEnd (lie3 (kerOf f))
  map_add' f g := by
    have : kerOf (f + g) = kerOf f + kerOf g := rfl
    rw [this, lie3_add, kerEnd_addG]
  map_smul' c f := by
    have : kerOf (c • f) = c • kerOf f := rfl
    rw [this, lie3_smul, kerEnd_smulG]; rfl
  map_lie' {f g} := by
    rw [eq_kerEnd_self f, eq_kerEnd_self g, kerEnd_lie]
    simp only [kerOf_kerEnd]
    rw [Ring.lie_def, Module.End.mul_eq_comp, Module.End.mul_eq_comp, kerEnd_comp, kerEnd_comp,
      ← kerEnd_subG, lie3_bracket]
    rfl

theorem lie3End_injective (h3 : ∀ r : R, (3 : R) * r = 0 → r = 0) :
    Function.Injective (lie3End (R := R)) := by
  intro f g h
  have h' := lie3_injective h3 (kerEnd_injective h)
  rw [eq_kerEnd_self f, eq_kerEnd_self g]
  exact congrArg kerEnd h'

theorem lie3End_chevE (i : Fin 2) : lie3End (chevE (R := R) i) = qDelta2E 1 1 i := by
  show kerEnd (lie3 (kerOf (kerEnd (eK i)))) = _
  rw [kerOf_kerEnd, qDelta2E, (qDelta2_classical i).1]

theorem lie3End_chevF (i : Fin 2) : lie3End (chevF (R := R) i) = qDelta2F 1 1 i := by
  show kerEnd (lie3 (kerOf (kerEnd (fK i)))) = _
  rw [kerOf_kerEnd, qDelta2F, (qDelta2_classical i).2.1]

/-- **The `q = 1` colour action on the three-strand space commutes with the strand crossings on all
of `sl₃` (`lie3End_commutes_of_mem_slEnd`).** -/
theorem lie3End_commutes_of_mem_slEnd {x : Module.End R (Fin 3 → R)} (hx : x ∈ slEnd R) :
    rc1End 1 1 ∘ₗ lie3End x = lie3End x ∘ₗ rc1End 1 1 ∧
    rc2End 1 1 ∘ₗ lie3End x = lie3End x ∘ₗ rc2End 1 1 := by
  let S : LieSubalgebra R (Module.End R (Fin 3 → R)) :=
    { carrier := {x | rc1End 1 1 ∘ₗ lie3End x = lie3End x ∘ₗ rc1End 1 1 ∧
        rc2End 1 1 ∘ₗ lie3End x = lie3End x ∘ₗ rc2End 1 1}
      add_mem' := by
        rintro a b ⟨ha1, ha2⟩ ⟨hb1, hb2⟩
        show _ ∧ _
        rw [map_add, LinearMap.comp_add, LinearMap.add_comp, LinearMap.comp_add,
          LinearMap.add_comp, ha1, hb1, ha2, hb2]
        exact ⟨rfl, rfl⟩
      zero_mem' := by
        show _ ∧ _
        rw [map_zero]
        exact ⟨by rw [LinearMap.comp_zero, LinearMap.zero_comp],
          by rw [LinearMap.comp_zero, LinearMap.zero_comp]⟩
      smul_mem' := by
        rintro c a ⟨ha1, ha2⟩
        show _ ∧ _
        rw [map_smul, LinearMap.comp_smul, LinearMap.smul_comp, LinearMap.comp_smul,
          LinearMap.smul_comp, ha1, ha2]
        exact ⟨rfl, rfl⟩
      lie_mem' := by
        rintro a b ⟨ha1, ha2⟩ ⟨hb1, hb2⟩
        show _ ∧ _
        rw [LieHom.map_lie, Ring.lie_def, Module.End.mul_eq_comp, Module.End.mul_eq_comp,
          LinearMap.comp_sub, LinearMap.sub_comp, LinearMap.comp_sub, LinearMap.sub_comp,
          comp_comm_of_comm ha1 hb1, comp_comm_of_comm hb1 ha1, comp_comm_of_comm ha2 hb2,
          comp_comm_of_comm hb2 ha2]
        exact ⟨rfl, rfl⟩ }
  have hE : ∀ j, chevE j ∈ S := fun j => by
    show _ ∧ _
    rw [lie3End_chevE]
    have h := jimbo_three_strand_commutes (1 : R) 1 (mul_one 1) j
    exact ⟨h.1.1, h.2.1⟩
  have hF : ∀ j, chevF j ∈ S := fun j => by
    show _ ∧ _
    rw [lie3End_chevF]
    have h := jimbo_three_strand_commutes (1 : R) 1 (mul_one 1) j
    exact ⟨h.1.2.1, h.2.2.1⟩
  exact slEnd_le_of_chev S hE hF hx

end LieFace

end ThreeStrand

end QOU.StandardModel.JimboColour

/-!
## Part 4 — skew-primitive coproducts against braid generators on `n` strands

Owner direction 2026-12-13 ("braided monoidal for many"): the three-strand computation of Part 3 is
one case of a statement about any monoidal preadditive category. Let `X` be an object with a crossing
`c : X ⊗ X ⟶ X ⊗ X`. The braid generators `σ_i` (`sig`) on the right-nested power `X^{⊗(n+2)}`
(`tpow`) put `c` at position `i`. Let `P` be skew-primitive, `Δ P = P ⊗ r + l ⊗ P`, with iterated
coproduct `Δ^{(m+1)} P = P ⊗ r^{⊗m} + l ⊗ Δ^{(m)} P` (`skewPow`). Jimbo's generators are of this
shape: `E_i` with `(l, r) = (K_i, 1)`, `F_i` with `(1, K_i⁻¹)`, and the grouplike `K_i` with `(0, K_i)`.

* `sig_comm_gpow`: if `c` commutes with `g ⊗ g`, every `σ_i` commutes with `g^{⊗(n+2)}`.
* `sig_comm_skewPow`: if `c` commutes with `Δ P`, `l ⊗ l` and `r ⊗ r`, every `σ_i` commutes with
  `Δ^{(n+2)} P`, for every `n`.
* `sig_comm_skewPow_braided`: when `c` is the braiding of a braided category, the grouplike
  hypotheses are naturality, and only `Δ P` is left.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-- Ref: [kassel1995] Kassel (1995), Quantum Groups, GTM 155, Springer, §XIII
-/

open CategoryTheory MonoidalCategory MonoidalPreadditive

namespace QOU.StandardModel.BraidedColour

variable {C : Type*} [Category C] [Preadditive C] [MonoidalCategory C] [MonoidalPreadditive C]
variable (X : C)

/-- Right-nested tensor powers `X^{⊗n}`. -/
def tpow : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => X ⊗ tpow n

variable {X}

/-- `g^{⊗n}`, the iterated coproduct of a grouplike `g`. -/
def gpow (g : X ⟶ X) : (n : ℕ) → (tpow X n ⟶ tpow X n)
  | 0 => 𝟙 _
  | n + 1 => g ⊗ₘ gpow g n

/-- Iterated coproduct of a skew-primitive `P` with `Δ P = P ⊗ r + l ⊗ P`. -/
def skewPow (l r P : X ⟶ X) : (n : ℕ) → (tpow X n ⟶ tpow X n)
  | 0 => 0
  | n + 1 => P ⊗ₘ gpow r n + l ⊗ₘ skewPow l r P n

/-- The braid generator `σ_i` on `X^{⊗(n+2)}` built from a crossing `c` on `X ⊗ X`. -/
def sig (c : X ⊗ X ⟶ X ⊗ X) : ℕ → (n : ℕ) → (tpow X (n + 2) ⟶ tpow X (n + 2))
  | 0, n => (α_ X X (tpow X n)).inv ≫ (c ▷ tpow X n) ≫ (α_ X X (tpow X n)).hom
  | _ + 1, 0 => 𝟙 _
  | i + 1, n + 1 => X ◁ sig c i n

omit [Preadditive C] [MonoidalPreadditive C] in
/-- Position-0 commutation: `σ₀` commutes with `α⁻¹ ≫ (A ⊗ B) ≫ α` when `c` commutes with `A`. -/
theorem sig0_comm {c A : X ⊗ X ⟶ X ⊗ X} {Y : C} (B : Y ⟶ Y) (h : c ≫ A = A ≫ c) :
    ((α_ X X Y).inv ≫ (c ▷ Y) ≫ (α_ X X Y).hom) ≫ ((α_ X X Y).inv ≫ (A ⊗ₘ B) ≫ (α_ X X Y).hom) =
      ((α_ X X Y).inv ≫ (A ⊗ₘ B) ≫ (α_ X X Y).hom) ≫
        ((α_ X X Y).inv ≫ (c ▷ Y) ≫ (α_ X X Y).hom) := by
  simp only [Category.assoc, Iso.hom_inv_id_assoc]
  congr 1
  rw [← Category.assoc, ← Category.assoc]
  congr 1
  rw [← tensorHom_id, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, h, Category.id_comp,
    Category.comp_id]

omit [Preadditive C] [MonoidalPreadditive C] in
theorem gpow_two_conj (g : X ⟶ X) (n : ℕ) :
    gpow g (n + 2) = (α_ X X (tpow X n)).inv ≫ ((g ⊗ₘ g) ⊗ₘ gpow g n) ≫ (α_ X X (tpow X n)).hom := by
  rw [associator_naturality, Iso.inv_hom_id_assoc]; rfl

omit [Preadditive C] [MonoidalPreadditive C] in
/-- **Grouplikes (`sig_comm_gpow`).** If `c` commutes with `g ⊗ g`, every braid generator commutes
with `g^{⊗(n+2)}`. -/
theorem sig_comm_gpow {c : X ⊗ X ⟶ X ⊗ X} {g : X ⟶ X} (hg : c ≫ (g ⊗ₘ g) = (g ⊗ₘ g) ≫ c) :
    ∀ i n, sig c i n ≫ gpow g (n + 2) = gpow g (n + 2) ≫ sig c i n
  | 0, n => by rw [gpow_two_conj]; exact sig0_comm _ hg
  | _ + 1, 0 => by simp [sig]
  | i + 1, n + 1 => by
      have ih := sig_comm_gpow hg i n
      show (X ◁ sig c i n) ≫ (g ⊗ₘ gpow g (n + 2)) = (g ⊗ₘ gpow g (n + 2)) ≫ (X ◁ sig c i n)
      rw [← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, ih,
        Category.id_comp, Category.comp_id]

theorem skewPow_two_conj (l r P : X ⟶ X) (n : ℕ) :
    skewPow l r P (n + 2) = (α_ X X (tpow X n)).inv ≫
      ((P ⊗ₘ r + l ⊗ₘ P) ⊗ₘ gpow r n + (l ⊗ₘ l) ⊗ₘ skewPow l r P n) ≫ (α_ X X (tpow X n)).hom := by
  rw [add_tensor, Preadditive.add_comp, Preadditive.add_comp, associator_naturality,
    associator_naturality, associator_naturality]
  simp only [Iso.inv_hom_id_assoc, Preadditive.comp_add]
  show P ⊗ₘ (r ⊗ₘ gpow r n) + l ⊗ₘ (P ⊗ₘ gpow r n + l ⊗ₘ skewPow l r P n) = _
  rw [tensor_add, add_assoc]

/-- **Skew-primitives on `n` strands (`sig_comm_skewPow`).** Let `P` be skew-primitive,
`Δ P = P ⊗ r + l ⊗ P`. If the crossing `c` commutes with `Δ P`, with `l ⊗ l` and with `r ⊗ r`, then
every braid generator `σ_i` on `X^{⊗(n+2)}` commutes with the iterated coproduct `Δ^{(n+2)} P`. -/
theorem sig_comm_skewPow {c : X ⊗ X ⟶ X ⊗ X} {l r P : X ⟶ X}
    (hP : c ≫ (P ⊗ₘ r + l ⊗ₘ P) = (P ⊗ₘ r + l ⊗ₘ P) ≫ c)
    (hl : c ≫ (l ⊗ₘ l) = (l ⊗ₘ l) ≫ c) (hr : c ≫ (r ⊗ₘ r) = (r ⊗ₘ r) ≫ c) :
    ∀ i n, sig c i n ≫ skewPow l r P (n + 2) = skewPow l r P (n + 2) ≫ sig c i n
  | 0, n => by
      have h1 := sig0_comm (gpow r n) hP
      have h2 := sig0_comm (skewPow l r P n) hl
      have e : ∀ (M₁ M₂ : (X ⊗ X) ⊗ tpow X n ⟶ (X ⊗ X) ⊗ tpow X n),
          (α_ X X (tpow X n)).inv ≫ (M₁ + M₂) ≫ (α_ X X (tpow X n)).hom =
            ((α_ X X (tpow X n)).inv ≫ M₁ ≫ (α_ X X (tpow X n)).hom) +
              ((α_ X X (tpow X n)).inv ≫ M₂ ≫ (α_ X X (tpow X n)).hom) := by
        intro M₁ M₂; rw [Preadditive.add_comp, Preadditive.comp_add]
      rw [skewPow_two_conj, e, sig, Preadditive.comp_add, Preadditive.add_comp, h1, h2]
  | _ + 1, 0 => by simp [sig]
  | i + 1, n + 1 => by
      have ih := sig_comm_skewPow hP hl hr i n
      have hg := sig_comm_gpow hr i n
      show (X ◁ sig c i n) ≫ (P ⊗ₘ gpow r (n + 2) + l ⊗ₘ skewPow l r P (n + 2)) =
        (P ⊗ₘ gpow r (n + 2) + l ⊗ₘ skewPow l r P (n + 2)) ≫ (X ◁ sig c i n)
      rw [← id_tensorHom, Preadditive.comp_add, Preadditive.add_comp, tensorHom_comp_tensorHom,
        tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, ih, hg]
      simp

/-- **Braided case (`sig_comm_skewPow_braided`).** In a braided monoidal category with the crossing
taken to be the braiding `β_{X,X}`, the grouplike hypotheses hold by naturality of the braiding, so
the only input is that `β_{X,X}` commutes with the two-strand coproduct `Δ P`. -/
theorem sig_comm_skewPow_braided [BraidedCategory C] {l r P : X ⟶ X}
    (hP : (β_ X X).hom ≫ (P ⊗ₘ r + l ⊗ₘ P) = (P ⊗ₘ r + l ⊗ₘ P) ≫ (β_ X X).hom) :
    ∀ i n, sig (β_ X X).hom i n ≫ skewPow l r P (n + 2) =
      skewPow l r P (n + 2) ≫ sig (β_ X X).hom i n :=
  sig_comm_skewPow hP (BraidedCategory.braiding_naturality l l).symm
    (BraidedCategory.braiding_naturality r r).symm

variable (X) in
/-- **Every item of the proposition on skew-primitives and braids.** The iterated coproduct of `P`
has the stated recursion, is `P` on one strand and `P ⊗ r + l ⊗ P` on two strands up to the unitor.
If a crossing commutes with `P ⊗ r + l ⊗ P`, `l ⊗ l` and `r ⊗ r`, every braid generator commutes
with the iterated coproduct on `n + 2` strands. For the braiding of a braided category, the
commutation with `P ⊗ r + l ⊗ P` alone is enough. -/
theorem skew_every_item (l r P : X ⟶ X) :
    skewPow l r P 0 = 0 ∧
    (∀ m, skewPow l r P (m + 1) = P ⊗ₘ gpow r m + l ⊗ₘ skewPow l r P m) ∧
    skewPow l r P 1 = (ρ_ X).hom ≫ P ≫ (ρ_ X).inv ∧
    skewPow l r P 2 = X ◁ (ρ_ X).hom ≫ (P ⊗ₘ r + l ⊗ₘ P) ≫ X ◁ (ρ_ X).inv ∧
    (∀ c : X ⊗ X ⟶ X ⊗ X,
      c ≫ (P ⊗ₘ r + l ⊗ₘ P) = (P ⊗ₘ r + l ⊗ₘ P) ≫ c →
      c ≫ (l ⊗ₘ l) = (l ⊗ₘ l) ≫ c → c ≫ (r ⊗ₘ r) = (r ⊗ₘ r) ≫ c →
      ∀ i n, sig c i n ≫ skewPow l r P (n + 2) = skewPow l r P (n + 2) ≫ sig c i n) ∧
    (∀ [BraidedCategory C],
      (β_ X X).hom ≫ (P ⊗ₘ r + l ⊗ₘ P) = (P ⊗ₘ r + l ⊗ₘ P) ≫ (β_ X X).hom →
      ∀ i n, sig (β_ X X).hom i n ≫ skewPow l r P (n + 2) =
        skewPow l r P (n + 2) ≫ sig (β_ X X).hom i n) := by
  have one : ∀ f g : X ⟶ X, skewPow g f P 1 = (ρ_ X).hom ≫ P ≫ (ρ_ X).inv := by
    intro f g
    change P ⊗ₘ 𝟙 (𝟙_ C) + g ⊗ₘ (0 : 𝟙_ C ⟶ 𝟙_ C) = _
    rw [tensor_zero, add_zero, tensorHom_id, ← rightUnitor_naturality_assoc, Iso.hom_inv_id,
      Category.comp_id]
  have grp : ∀ f : X ⟶ X, gpow f 1 = (ρ_ X).hom ≫ f ≫ (ρ_ X).inv := by
    intro f
    change f ⊗ₘ 𝟙 (𝟙_ C) = _
    rw [tensorHom_id, ← rightUnitor_naturality_assoc, Iso.hom_inv_id, Category.comp_id]
  have conj : ∀ f g : X ⟶ X, f ⊗ₘ ((ρ_ X).hom ≫ g ≫ (ρ_ X).inv) =
      X ◁ (ρ_ X).hom ≫ (f ⊗ₘ g) ≫ X ◁ (ρ_ X).inv := by
    intro f g
    rw [← id_tensorHom, ← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom,
      Category.id_comp, Category.comp_id]
  refine ⟨rfl, fun _ => rfl, one r l, ?_, fun c h hl hr i n => sig_comm_skewPow h hl hr i n,
    fun h i n => sig_comm_skewPow_braided h i n⟩
  change P ⊗ₘ gpow r 1 + l ⊗ₘ skewPow l r P 1 = _
  rw [grp, one, conj, conj, Preadditive.add_comp, Preadditive.comp_add]

end QOU.StandardModel.BraidedColour

/-!
# Part 5. The commutant half, as a class

Part 3 proves one half of Schur–Weyl duality on three strands at `q = 1`: every operator of
the colour action commutes with the two strand crossings. The other half, that every operator
commuting with the whole colour action is a combination of products of the crossings, is the
classical Schur–Weyl theorem (Schur 1927, Weyl) and, for generic `q`, Jimbo's q-analogue
\cite{jimbo1986}. `SchurWeylCommutant K` carries it as a class; `commutant_iff_mem_adjoin`
derives the full characterisation from it, the converse direction being Part 3. Instances are
proved in `QOU/StandardModel/SchurWeylCommutantQ.lean` (every commutative ring in which `2` and
`3` are non-zero-divisors, so `ℚ` and `ℤ`); the generic-`q` statement is
`QOU/StandardModel/SchurWeylCommutantJimbo.lean`.
-/

namespace QOU.StandardModel.JimboColour

/-- **Schur–Weyl, three strands, `q = 1`.** Every endomorphism of `V ⊗ V ⊗ V` that
commutes with the primitive-coproduct action of every traceless `x` lies in the algebra generated
by the two strand crossings. Instances: `SchurWeylCommutantQ.lean`. -/
class SchurWeylCommutant (K : Type*) [CommRing K] : Prop where
  commutant : ∀ T : Module.End K (Fin 3 × Fin 3 × Fin 3 → K),
    (∀ x ∈ slEnd K, T ∘ₗ lie3End x = lie3End x ∘ₗ T) →
      T ∈ Algebra.adjoin K {rc1End (1 : K) 1, rc2End (1 : K) 1}

/-- Under the commutant theorem, the commutant of the three-strand colour action at
`q = 1` is exactly the algebra generated by the two crossings. The direction from the algebra to
the commutant is proved (Part 3); the other direction is the hypothesis. -/
theorem commutant_iff_mem_adjoin {K : Type*} [CommRing K] [SchurWeylCommutant K]
    (T : Module.End K (Fin 3 × Fin 3 × Fin 3 → K)) :
    (∀ x ∈ slEnd K, T ∘ₗ lie3End x = lie3End x ∘ₗ T) ↔
      T ∈ Algebra.adjoin K {rc1End (1 : K) 1, rc2End (1 : K) 1} := by
  refine ⟨SchurWeylCommutant.commutant T, fun hT x hx => ?_⟩
  have hle : Algebra.adjoin K {rc1End (1 : K) 1, rc2End (1 : K) 1} ≤
      Subalgebra.centralizer K {lie3End x} := by
    rw [Algebra.adjoin_le_iff]
    rintro y (rfl | rfl) <;> rw [SetLike.mem_coe, Subalgebra.mem_centralizer_iff] <;>
      rintro g rfl
    · exact ((lie3End_commutes_of_mem_slEnd hx).1).symm
    · exact ((lie3End_commutes_of_mem_slEnd hx).2).symm
  have := (Subalgebra.mem_centralizer_iff K).mp (hle hT) _ rfl
  exact this.symm

/-! ## The restated colour conjecture (owner cards 2026-12-15)

`conj:sm-colour-stabilizer-action` asks for an injective Lie map from the colour algebra into
the endomorphisms of the model's three-strand state space that commutes with both strand
crossings and with the fibre gauge algebra. `CrossingGaugeCompatible` is that property over a
caller-supplied state space `V`, crossings `c₁`, `c₂` and gauge operators `G`; the class
`ColourCrossingGaugeAction` is the conjecture (no instance for the model's own state space).
The rank-3 case is `FureyIdeal.colourCrossingGauge_rank_three`; the rank-2 single-fibre
exclusion is `ColourOnSingleFibre.no_colour_action_commuting_with_braiding_and_su2`. -/

/-- An injective Lie map `g → End V` whose image commutes with the crossings `c₁`, `c₂` and
with every gauge operator `G i`. -/
def CrossingGaugeCompatible (K : Type*) [CommRing K] (g : Type*) [LieRing g] [LieAlgebra K g]
    (V : Type*) [AddCommGroup V] [Module K V] (c₁ c₂ : Module.End K V) {ι : Type*}
    (G : ι → Module.End K V) : Prop :=
  ∃ Φ : g →ₗ⁅K⁆ Module.End K V, Function.Injective Φ ∧
    ∀ x, c₁ * Φ x = Φ x * c₁ ∧ c₂ * Φ x = Φ x * c₂ ∧ ∀ i, G i * Φ x = Φ x * G i

/-- **`conj:sm-colour-stabilizer-action`** on a caller-supplied three-strand state space. No
instance is provided for the model's own state space: the class is the conjecture. -/
class ColourCrossingGaugeAction (K : Type*) [CommRing K] (g : Type*) [LieRing g]
    [LieAlgebra K g] (V : Type*) [AddCommGroup V] [Module K V] (c₁ c₂ : Module.End K V)
    {ι : Type*} (G : ι → Module.End K V) : Prop where
  action : CrossingGaugeCompatible K g V c₁ c₂ G

end QOU.StandardModel.JimboColour
