import BraidKnotOctonion.JimboClassicalLimit
import Mathlib.Algebra.Lie.Matrix
import BraidKnotOctonion.TensorEmbeddingGL
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import QOU.EightfoldWay.FureyIdealTowerTest

/-!
# QOU.StandardModel.ColourBridge — the strengthened colour-action conjecture (option A)

Bean `qou-cb3r` (option A, owner-approved 2026-11-15). Audit:
`docs/audits/2026-11-15-colour-stabilizer-bridge.md`, §1 and §5.

`ColourStabilizerAction g V` (`QOU.StandardModel.ColourStabilizerAction`) asks only for an
injective linear map `g → End V`, and is equivalent to `finrank g ≤ (finrank V)²`
(`ColourBridgeObstructions.colourStabilizerAction_of_finrank_le`). An instance of it is therefore
no evidence of a bridge. This file states the strengthening the audit proposes:

* **Lie hom.** `Φ : g →ₗ⁅K⁆ gl₃(K)` respects brackets, not only linear structure.
* **Complex structure.** The base field `K` is a parameter. The intended `K` is `ℚ(i)`, with `i`
  acting on the octonion colour triplet as `+L_e` or `−L_e`. Asking `Φ` to be `K`-linear is asking
  it to intertwine that complex structure. The choice `±L_e` is the one 3 vs 3̄ bit (audit §0, item 2);
  the class does not fix it.
* **Crossing compatibility.** For every `x`, the primitive coproduct `x ⊗ 1 + 1 ⊗ x` of `Φ x`
  commutes with Jimbo's crossing `Ř(q, q⁻¹)` on `K³ ⊗ K³`, the tower's level-3 colour channel.

The intended instance of `ColourBridge` is `g = su3 e ⊗ ℚ(i)`, `K = ℚ(i)`. It is **not provided**:
the class carries the crossing field, which forces `q = 1` (`ColourBridge.q_eq_one_of_e01_mem`).
Complexification of `su3 e` is not formalised in the corpus, so the classes are stated over an
abstract `g`.

The `q`-free form `ColourBridgeQ` **is** instantiated by the octonion colour algebra
(`FureyIdeal.colourBridgeQ_octonion`, last section). Over any field `K ∋ i` with `i² = −1`
(characteristic zero), `su3 e₁` acts on the Furey level-1 triplet `span_K(f₁, f₂, f₃) ≅ K³`
(`FureyIdeal.psi`). The action is `ℚ`-linear, bracket-preserving and injective
(`psi_bracket`, `psi_add`, `psi_smul`, `psi_injective`); its image is traceless
(`colourSpan_le_slEnd`); and the `K`-Lie span of the image, `colourSpan i`, contains all four
Chevalley vectors (`chevE0_mem` … `chevF1_mem`), each obtained as a root projection of one
derivation under the adjoint action of a diagonal one. What is not shown: that `K³` here **is** the
tower's 3-strand colour space. That is an identification (a choice of name), not a theorem.

Proved here:
* `ColourBridge.q_eq_one_of_e01_mem` — if the image of `Φ` contains the root vector `E₀₁`, the
  crossing field forces `q = 1`. This is `JimboClassicalLimit.primitive_commute_rCheckN_iff`
  read through the class. By the audit (§0, §8, §8.1) the class is a `q = 1` statement.
* `colourBridge_gl3_one` — calibration: at `q = 1` the class is satisfiable, by `gl₃(K)` itself
  with `Φ = id`. So the class is not vacuous at the classical point.

-- Ref: [furey2016] Furey (2016), Standard model physics from an algebra?, arXiv:1611.09182v1, §§6.2, 6.7–6.8 — SU(3)_c × U(1)_em as the C ⊗ O minimal-left-ideal symmetry subgroup of G₂ fixing an imaginary octonionic unit
-- Ref: [dubois-violette-todorov2018] Dubois-Violette & Todorov (2018), Exceptional quantum geometry and particle physics II, Nucl. Phys. B 938, 751–761 — 1 ⊕ 3 decomposition of O under su(3) = ker(ev_e)
-/

namespace QOU.StandardModel

open QOU.IwahoriHecke.TensorEmbedGL QOU.IwahoriHecke.JimboClassicalLimit Matrix

/-- **Conjecture (colour bridge, strengthened).** Over a field `K` (intended: `ℚ(i)`, carrying the
octonion complex structure `±L_e`), the colour Lie algebra `g` (intended: `su3 e ⊗ ℚ(i)`) maps
injectively and bracket-preservingly into `gl₃(K)`, and every image matrix, acting by the primitive
coproduct, commutes with Jimbo's crossing `Ř(q, q⁻¹)` on `K³ ⊗ K³`. -/
class ColourBridge (K : Type*) [Field K] (g : Type*) [LieRing g] [LieAlgebra K g] (q : K) :
    Prop where
  /-- A faithful Lie action on the tower triplet, compatible with the tower crossing at `q`. -/
  bridge : ∃ Φ : g →ₗ⁅K⁆ Matrix (Fin 3) (Fin 3) K, Function.Injective Φ ∧
    ∀ x, rCheckN q q⁻¹ * primDelta (Φ x) = primDelta (Φ x) * rCheckN q q⁻¹

/-- **The crossing field forces `q = 1` once `E₀₁` is in the image.** -/
theorem ColourBridge.q_eq_one_of_e01_mem {K : Type*} [Field K] {g : Type*} [LieRing g]
    [LieAlgebra K g] {q : K} (Φ : g →ₗ⁅K⁆ Matrix (Fin 3) (Fin 3) K)
    (hΦ : ∀ x, rCheckN q q⁻¹ * primDelta (Φ x) = primDelta (Φ x) * rCheckN q q⁻¹)
    (x : g) (hx : Φ x = e01) : q = 1 :=
  ((primitive_commute_rCheckN_iff q q⁻¹).mp (hx ▸ hΦ x)).1

/-- At `q = 1` Jimbo's crossing is the flip. -/
private theorem rCheckN_one_inv_one {K : Type*} [Field K] :
    rCheckN (d := 3) (1 : K) (1 : K)⁻¹ = Matrix.of fun a b => if a = b.swap then 1 else 0 := by
  ext a b
  rcases a with ⟨a1, a2⟩
  rcases b with ⟨b1, b2⟩
  simp only [rCheckN_apply, inv_one, sub_self, Matrix.of_apply, Prod.swap_prod_mk, Prod.ext_iff]
  by_cases h1 : a1 = b1 <;> by_cases h2 : a2 = b2 <;> by_cases h3 : b1 = b2 <;>
    by_cases h4 : b1 < b2 <;> simp_all

/-- **Calibration: the class is satisfiable at `q = 1`**, by `gl₃(K)` with `Φ = id`. -/
theorem colourBridge_gl3_one (K : Type*) [Field K] :
    ColourBridge K (Matrix (Fin 3) (Fin 3) K) 1 := by
  refine ⟨⟨LieHom.id, Function.injective_id, fun x => ?_⟩⟩
  rw [rCheckN_one_inv_one]
  ext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [Matrix.mul_apply, Matrix.of_apply, Fintype.sum_prod_type, primDelta,
    Prod.swap_prod_mk, Prod.ext_iff, LieHom.coe_id, id_eq]
  simp [ite_and, Finset.sum_ite_eq, eq_comm]
  ring

end QOU.StandardModel

/-!
## Part 2 — `ColourBridgeQ` — the colour bridge through Jimbo's `U_q(sl₃)` coproduct

Bean `qou-z4wf` (parent: SM closure epic `qou-4iop`). Replaces, as a proposal, the crossing field of
`QOU.StandardModel.ColourBridge`, which asks the **primitive** coproduct `x ⊗ 1 + 1 ⊗ x` of every
image matrix to commute with Jimbo's crossing `Ř(q, q⁻¹)`. That field forces `q = 1` as soon as the
root vector `E₀₁` is in the image (`ColourBridge.q_eq_one_of_e01_mem`), so for the intended colour
algebra (whose image is all of `sl₃`) the old class is a `q = 1` statement.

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

/-- **Calibration: `gl₃` satisfies the class**, with `Φ = id`. Unlike the old `ColourBridge`, whose
`gl₃` calibration exists only at `q = 1`, this one carries no `q` and pairs with the tower crossing
at every `q` through `ColourBridgeQ.tower_compatible`. -/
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

end QOU.StandardModel.JimboColour

/-! ## The octonion colour stabilizer is a colour bridge (bean `qou-z4wf`)

The triplet kernel `tripK` of a derivation in `su3 e₁` is its matrix on the Furey level-1
basis `f₁, f₂, f₃` (`FureyIdealTowerTest`). It defines `psi`, the action on `K³`. -/


namespace QOU.Eightfold.FureyIdeal
open QOU.MathlibExt.OctonionDerivations QOU.MathlibExt.DerivationRankNullity

variable {K : Type*} [Field K] [CharZero K] {i : K}

theorem extD_comp (A B : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) :
    extD (K := K) (A ∘ₗ B) = extD A ∘ₗ extD B := by
  apply LinearMap.pi_ext'
  intro j
  apply LinearMap.ext_ring
  simp only [LinearMap.comp_apply, LinearMap.coe_single]
  rw [← map_single (K := K) j, extD_map, extD_map, extD_map]
  rfl

theorem extD_add (A B : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) :
    extD (K := K) (A + B) = extD A + extD B := by
  apply LinearMap.pi_ext'
  intro j
  apply LinearMap.ext_ring
  simp only [LinearMap.comp_apply, LinearMap.coe_single, LinearMap.add_apply]
  rw [← map_single (K := K) j, extD_map, extD_map, extD_map]
  funext k; simp

theorem extD_smul (r : ℚ) (A : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) :
    extD (K := K) (r • A) = (r : K) • extD A := by
  apply LinearMap.pi_ext'
  intro j
  apply LinearMap.ext_ring
  simp only [LinearMap.comp_apply, LinearMap.coe_single, LinearMap.smul_apply]
  rw [← map_single (K := K) j, extD_map, extD_map]
  funext k; simp


/-- The colour triplet's Fock indices `1, 2, 3` (level 1). -/
def tIdx : Fin 3 → Fin 8 := ![1, 2, 3]

/-- Coordinates on level 1 in the basis `fock 1, fock 2, fock 3` (`level1_decomp`). -/
def tCoord (x : Fin 8 → K) : Fin 3 → K := ![x 6 / 2, x 4 / 2, x 7 / 2]

variable (i) in
/-- The triplet kernel of a ℚ-linear endomorphism: column `b` is the level-1 coordinate
vector of `extD A (fock (b+1))`. -/
noncomputable def tripK (A : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (a b : Fin 3) : K :=
  tCoord (extD A (fock i (tIdx b))) a

theorem tCoord_fock (a b : Fin 3) :
    tCoord (fock i (tIdx b) : Fin 8 → K) a = if a = b then 1 else 0 := by
  fin_cases a <;> fin_cases b <;> simp [tCoord, fock, tIdx]

theorem extD_fock_expand (hi : i * i = -1) {D : Der𝕆} (hD : D ∈ su3 stdIm) (b : Fin 3) :
    extD D.1 (fock i (tIdx b) : Fin 8 → K) = ∑ a, tripK i D.1 a b • fock i (tIdx a) := by
  have hmem := extD_su3_mem_levelSpace (K := K) hD i
    (fock_mem_level1 hi (tIdx b) (by fin_cases b <;> simp [tIdx]))
  rw [level1_decomp hi hmem]
  simp [Fin.sum_univ_three, tripK, tCoord, tIdx]

theorem tripK_comp (hi : i * i = -1) (A : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) {D : Der𝕆}
    (hD : D ∈ su3 stdIm) (a b : Fin 3) :
    tripK i (A ∘ₗ D.1) a b = ∑ c, tripK i A a c * tripK i D.1 c b := by
  unfold tripK
  rw [extD_comp, LinearMap.comp_apply, extD_fock_expand hi hD b]
  simp only [map_sum, map_smul]
  simp only [tCoord, Fin.sum_univ_three]
  fin_cases a <;> simp [tripK, tCoord, tIdx, fock] <;> ring

/-- Real and imaginary partners in the triplet: `L(e₁) e_{pP b} = e_{pQ b}`. -/
def pP : Fin 3 → Fin 8 := ![5, 2, 3]
def pQ : Fin 3 → Fin 8 := ![6, 4, 7]

omit [CharZero K] in
theorem fock_tIdx_eq (b : Fin 3) :
    (fock i (tIdx b) : Fin 8 → K) =
      (2 * i) • (Pi.single (pP b) (1 : K) : Fin 8 → K) + (2 : K) • (Pi.single (pQ b) (1 : K) : Fin 8 → K) := by
  funext k; fin_cases b <;> fin_cases k <;> simp [fock, tIdx, pP, pQ]

/-- **The triplet kernel in ℚ-coordinates**: `tripK A a b = i·A_{pQ a, pP b} + A_{pQ a, pQ b}`. -/
theorem tripK_eq (A : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (a b : Fin 3) :
    tripK i A a b =
      i * (A (Pi.single (pP b) 1) (pQ a) : K) + (A (Pi.single (pQ b) 1) (pQ a) : K) := by
  unfold tripK
  rw [fock_tIdx_eq, map_add, map_smul, map_smul, ← map_single (K := K) (pP b),
    ← map_single (K := K) (pQ b), extD_map, extD_map]
  fin_cases a <;> simp [tCoord, pQ] <;> ring

theorem tripK_add (A B : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (a b : Fin 3) :
    tripK i (A + B) a b = tripK i A a b + tripK i B a b := by
  simp only [tripK_eq, LinearMap.add_apply, Pi.add_apply, Rat.cast_add]; ring

theorem tripK_sub (A B : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (a b : Fin 3) :
    tripK i (A - B) a b = tripK i A a b - tripK i B a b := by
  simp only [tripK_eq, LinearMap.sub_apply, Pi.sub_apply, Rat.cast_sub]; ring

theorem tripK_smul (r : ℚ) (A : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (a b : Fin 3) :
    tripK i (r • A) a b = (r : K) * tripK i A a b := by
  simp only [tripK_eq, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, Rat.cast_mul]; ring

/-- **The triplet kernel is a Lie homomorphism** on the colour algebra. -/
theorem tripK_bracket (hi : i * i = -1) {D D' : Der𝕆} (hD : D ∈ su3 stdIm)
    (hD' : D' ∈ su3 stdIm) (a b : Fin 3) :
    tripK i (bracketDer D D').1 a b =
      ∑ c, tripK i D.1 a c * tripK i D'.1 c b - ∑ c, tripK i D'.1 a c * tripK i D.1 c b := by
  rw [bracketDer_coe, tripK_sub, tripK_comp hi _ hD', tripK_comp hi _ hD]

/-- `1` and `i` are independent over `ℚ`. -/
theorem rat_pair_eq_zero (hi : i * i = -1) (r s : ℚ) (h : i * (r : K) + (s : K) = 0) :
    r = 0 ∧ s = 0 := by
  by_cases hr : r = 0
  · subst hr; simp at h; exact ⟨rfl, h⟩
  · exfalso
    have hrK : (r : K) ≠ 0 := by exact_mod_cast hr
    have hiq : i = ((-s / r : ℚ) : K) := by
      push_cast; field_simp; linear_combination h
    have hsq : ((-s / r) * (-s / r) : ℚ) = -1 := by
      have : (((-s / r) * (-s / r) : ℚ) : K) = ((-1 : ℚ) : K) := by
        rw [Rat.cast_mul, ← hiq, hi]; simp
      exact_mod_cast this
    nlinarith [mul_self_nonneg (-s / r)]

/-- A derivation has no `e_m`-component on `e_m`, `m ≠ 0` (ℚ-side). -/
theorem der_compSelf {D : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)} (hD : D ∈ Der𝕆) (m : Fin 8)
    (hm : m ≠ 0) : D (Pi.single m 1) m = 0 := by
  have hleib := mem_ker_leibnizDefect_iff.mp hD (Pi.single m 1) (Pi.single m 1)
  simp only [octMulₗ_apply] at hleib
  have h1 := derivation_annihilates_one hD
  have hsq : octMul (Pi.single m 1) (Pi.single m 1) = -(Pi.single 0 1 : Fin 8 → ℚ) := by
    funext k; fin_cases m <;> fin_cases k <;> simp [octMul] <;> exact absurd rfl hm
  rw [hsq, map_neg, h1, neg_zero] at hleib
  have hc := congrFun hleib 0
  set y := D (Pi.single m 1) with hy
  clear_value y
  fin_cases m
  · exact absurd rfl hm
  all_goals (simp [octMul] at hc; first | exact (show y 1 = 0 by linarith) | exact (show y 2 = 0 by linarith) | exact (show y 3 = 0 by linarith) | exact (show y 4 = 0 by linarith) | exact (show y 5 = 0 by linarith) | exact (show y 6 = 0 by linarith) | exact (show y 7 = 0 by linarith))

/-- **The colour algebra is unimodular on the triplet** (ℚ-side): the Leibniz rule on
`e₂ · e₃ = e₅`, read in the `e₆` component, gives `D_{42} + D_{73} + D_{65} = 0`. -/
theorem der_su3_trace {D : Der𝕆} (hD : D ∈ su3 stdIm) :
    D.1 (Pi.single 2 1) 4 + D.1 (Pi.single 3 1) 7 + D.1 (Pi.single 5 1) 6 = 0 := by
  have hl := mem_ker_leibnizDefect_iff.mp D.2 (Pi.single 2 1) (Pi.single 3 1)
  simp only [octMulₗ_apply] at hl
  have he : octMul (Pi.single 2 1) (Pi.single 3 1) = (Pi.single 5 1 : Fin 8 → ℚ) := by
    funext k; fin_cases k <;> simp [octMul]
  rw [he] at hl
  have hc := congrFun hl 6
  have a0 := der_comp0 D.2 2 (by decide); have b0 := der_comp0 D.2 3 (by decide)
  have a1 := der_comp1 hD 2 (by decide) (by decide)
  have b1 := der_comp1 hD 3 (by decide) (by decide)
  simp [octMul] at hc
  linarith

/-- **The triplet kernel of a colour derivation is traceless.** -/
theorem tripK_trace {D : Der𝕆} (hD : D ∈ su3 stdIm) : ∑ a, tripK i D.1 a a = 0 := by
  simp only [Fin.sum_univ_three, tripK_eq]
  have ht := der_su3_trace hD
  have h4 := der_compSelf D.2 4 (by decide)
  have h6 := der_compSelf D.2 6 (by decide)
  have h7 := der_compSelf D.2 7 (by decide)
  show i * (D.1 (Pi.single 5 1) 6 : K) + (D.1 (Pi.single 6 1) 6 : K) +
      (i * (D.1 (Pi.single 2 1) 4 : K) + (D.1 (Pi.single 4 1) 4 : K)) +
      (i * (D.1 (Pi.single 3 1) 7 : K) + (D.1 (Pi.single 7 1) 7 : K)) = 0
  rw [h4, h6, h7]
  have htK : ((D.1 (Pi.single 2 1) 4 + D.1 (Pi.single 3 1) 7 + D.1 (Pi.single 5 1) 6 : ℚ) : K)
      = 0 := by rw [ht]; simp
  push_cast at htK
  linear_combination i * htK

theorem Le_single_pP (b : Fin 3) : Le (Pi.single (pP b) 1) = Pi.single (pQ b) 1 := by
  funext k; fin_cases b <;> fin_cases k <;> simp [Le, stdIm, octMul, pP, pQ]

theorem Le_apply_pQ (z : Fin 8 → ℚ) (a : Fin 3) : Le z (pQ a) = z (pP a) := by
  fin_cases a <;> simp [Le, stdIm, octMul, pP, pQ]

theorem Le_apply_pP (z : Fin 8 → ℚ) (a : Fin 3) : Le z (pP a) = -z (pQ a) := by
  fin_cases a <;> simp [Le, stdIm, octMul, pP, pQ]

theorem vec_eq_zero_of {y : Fin 8 → ℚ} (h0 : y 0 = 0) (h1 : y 1 = 0)
    (hP : ∀ a, y (pP a) = 0) (hQ : ∀ a, y (pQ a) = 0) : y = 0 := by
  funext k
  fin_cases k
  · exact h0
  · exact h1
  · exact hP 1
  · exact hP 2
  · exact hQ 1
  · exact hP 0
  · exact hQ 0
  · exact hQ 2

/-- **Faithfulness**: a colour derivation with vanishing triplet kernel is zero. -/
theorem eq_zero_of_tripK (hi : i * i = -1) {D : Der𝕆} (hD : D ∈ su3 stdIm)
    (h : ∀ a b, tripK i D.1 a b = 0) : D = 0 := by
  have hPQ : ∀ a b, D.1 (Pi.single (pP b) 1) (pQ a) = 0 ∧
      D.1 (Pi.single (pQ b) 1) (pQ a) = 0 := fun a b =>
    rat_pair_eq_zero hi _ _ (by rw [← tripK_eq]; exact h a b)
  have hcomm : ∀ b, D.1 (Pi.single (pQ b) 1) = Le (D.1 (Pi.single (pP b) 1)) := fun b => by
    rw [← Le_single_pP]
    exact LinearMap.congr_fun (su3_comp_Le_eq_Le_comp hD) _
  have hne0 : ∀ a, pP a ≠ 0 ∧ pP a ≠ 1 := fun a => by fin_cases a <;> decide
  have hP : ∀ b, D.1 (Pi.single (pP b) 1) = 0 := fun b =>
    vec_eq_zero_of (der_comp0 D.2 _ (hne0 b).1) (der_comp1 hD _ (hne0 b).1 (hne0 b).2)
      (fun a => by rw [← Le_apply_pQ (D.1 (Pi.single (pP b) 1)) a, ← hcomm]; exact (hPQ a b).2) (fun a => (hPQ a b).1)
  have hQ : ∀ b, D.1 (Pi.single (pQ b) 1) = 0 := fun b => by rw [hcomm, hP, map_zero]
  have hone : D.1 (Pi.single 1 1) = 0 := by
    have : (Pi.single 1 1 : Fin 8 → ℚ) = stdIm := by funext k; fin_cases k <;> simp [stdIm]
    rw [this]; exact mem_su3_iff.mp hD
  apply Subtype.ext
  show D.1 = 0
  apply LinearMap.pi_ext'
  intro j
  apply LinearMap.ext_ring
  simp only [LinearMap.comp_apply, LinearMap.coe_single, LinearMap.zero_comp,
    LinearMap.zero_apply]
  fin_cases j
  · exact derivation_annihilates_one D.2
  · exact hone
  · exact hP 1
  · exact hP 2
  · exact hQ 1
  · exact hP 0
  · exact hQ 0
  · exact hQ 2

end QOU.Eightfold.FureyIdeal

namespace QOU.StandardModel.JimboColour

variable {K : Type*} [Field K]

theorem kerEnd_apply {ι : Type*} [Fintype ι] (k : ι → ι → K) (v : ι → K) (a : ι) :
    kerEnd k v a = ∑ b, k a b * v b := rfl

theorem kerEnd_injective {ι : Type*} [Fintype ι] [DecidableEq ι] {k l : ι → ι → K}
    (h : kerEnd k = kerEnd l) : k = l := by
  funext a b
  have := congrFun (LinearMap.congr_fun h (Pi.single b 1)) a
  simpa [kerEnd_apply, Pi.single_apply] using this

theorem kerEnd_lie (k l : Fin 3 → Fin 3 → K) :
    ⁅kerEnd k, kerEnd l⁆ = kerEnd (fun a b => kerMul k l a b - kerMul l k a b) := by
  rw [Ring.lie_def, Module.End.mul_eq_comp, Module.End.mul_eq_comp, kerEnd_comp, kerEnd_comp]
  ext v a
  simp [kerEnd_apply, sub_mul, Finset.sum_sub_distrib]

theorem kerEnd_add (k l : Fin 3 → Fin 3 → K) :
    kerEnd k + kerEnd l = kerEnd (fun a b => k a b + l a b) := by
  ext v a
  simp [kerEnd_apply, add_mul, Finset.sum_add_distrib]

theorem kerEnd_smul (c : K) (k : Fin 3 → Fin 3 → K) :
    c • kerEnd k = kerEnd (fun a b => c * k a b) := by
  ext v a
  simp [kerEnd_apply, Finset.mul_sum, mul_assoc]

theorem trace_kerEnd (k : Fin 3 → Fin 3 → K) :
    LinearMap.trace K (Fin 3 → K) (kerEnd k) = ∑ a, k a a := by
  have h : kerEnd k = ∑ a, ∑ b, k a b •
      (LinearMap.proj (R := K) (φ := fun _ : Fin 3 => K) b).smulRight (Pi.single a (1 : K)) := by
    ext v c
    fin_cases v <;> fin_cases c <;> simp [kerEnd_apply, Pi.single_apply, Fin.sum_univ_three]
  rw [h]
  simp [LinearMap.trace_smulRight, Fin.sum_univ_three]

/-- Diagonal kernel. -/
def dgK (d : Fin 3 → K) : Fin 3 → Fin 3 → K := fun a b => if a = b then d a else 0

theorem kerEnd_lie_dgK (d : Fin 3 → K) (Y : Fin 3 → Fin 3 → K) :
    ⁅kerEnd (dgK d), kerEnd Y⁆ = kerEnd (fun a b => (d a - d b) * Y a b) := by
  rw [kerEnd_lie]
  congr 1
  funext a b
  fin_cases a <;> fin_cases b <;> simp [kerMul, dgK, Fin.sum_univ_three] <;> ring

theorem kerEnd_poly_mem (S : LieSubalgebra K (Module.End K (Fin 3 → K))) (d : Fin 3 → K)
    (Y : Fin 3 → Fin 3 → K) (hA : kerEnd (dgK d) ∈ S) (hY : kerEnd Y ∈ S) (c₁ c₂ c₃ c₄ : K) :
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

end QOU.StandardModel.JimboColour

namespace QOU.Eightfold.FureyIdeal
open QOU.MathlibExt.OctonionDerivations QOU.MathlibExt.DerivationRankNullity
open QOU.StandardModel.JimboColour

variable {K : Type*} [Field K] [CharZero K] {i : K}

variable (i) in
/-- The triplet action of the colour stabilizer on `K³`. -/
noncomputable def psi (D : ↥(su3 stdIm)) : Module.End K (Fin 3 → K) := kerEnd (tripK i D.1.1)

theorem psi_bracket (hi : i * i = -1) (D D' : ↥(su3 stdIm)) :
    psi i ⟨bracketDer D.1 D'.1, bracketDer_mem_su3 D.2 D'.2⟩ = ⁅psi i D, psi i D'⁆ := by
  unfold psi
  rw [kerEnd_lie]
  congr 1
  funext a b
  exact tripK_bracket hi D.2 D'.2 a b

theorem psi_add (D D' : ↥(su3 stdIm)) : psi i (D + D') = psi i D + psi i D' := by
  unfold psi
  rw [kerEnd_add]
  congr 1
  funext a b
  exact tripK_add _ _ a b

theorem psi_smul (r : ℚ) (D : ↥(su3 stdIm)) : psi i (r • D) = (r : K) • psi i D := by
  unfold psi
  rw [kerEnd_smul]
  congr 1
  funext a b
  exact tripK_smul r _ a b

theorem psi_injective (hi : i * i = -1) : Function.Injective (psi i) := by
  intro D D' h
  have hk := kerEnd_injective h
  have h0 := eq_zero_of_tripK hi (D - D').2 (fun a b => by
    show tripK i (D.1.1 - D'.1.1) a b = 0
    rw [tripK_sub, congrFun (congrFun hk a) b, sub_self])
  exact sub_eq_zero.mp (Subtype.ext h0)

theorem psi_mem_slEnd (D : ↥(su3 stdIm)) : psi i D ∈ slEnd K := by
  show LinearMap.trace K (Fin 3 → K) (kerEnd (tripK i D.1.1)) = 0
  rw [trace_kerEnd]
  exact tripK_trace D.2

variable (i) in
/-- The `K`-Lie span of the triplet action. -/
noncomputable def colourSpan : LieSubalgebra K (Module.End K (Fin 3 → K)) :=
  LieSubalgebra.lieSpan K _ (Set.range (psi i))

theorem psi_mem_colourSpan (D : ↥(su3 stdIm)) : psi i D ∈ colourSpan i :=
  LieSubalgebra.subset_lieSpan ⟨D, rfl⟩

theorem colourSpan_le_slEnd : colourSpan i ≤ slEnd K := by
  rw [colourSpan, LieSubalgebra.lieSpan_le]
  rintro _ ⟨D, rfl⟩
  exact psi_mem_slEnd D

theorem tripK7 (hi : i * i = -1) : tripK i (octDer 7).1 = dgK ![i, -i, 0] := by
  obtain ⟨h1, h2, h3, -⟩ := octDer_fock_action (K := K) hi
  funext a b
  fin_cases b
  · show tCoord (extD (octDer 7).1 (fock i 1)) a = _
    rw [h1]; fin_cases a <;> simp [tCoord, fock, dgK] <;> ring
  · show tCoord (extD (octDer 7).1 (fock i 2)) a = _
    rw [h2]; fin_cases a <;> simp [tCoord, fock, dgK] <;> ring
  · show tCoord (extD (octDer 7).1 (fock i 3)) a = _
    rw [h3]; fin_cases a <;> simp [tCoord, dgK]

theorem tripK10 (hi : i * i = -1) : tripK i (octDer 10).1 = dgK ![0, -i, i] := by
  obtain ⟨-, -, -, h1, h2, h3, -⟩ := octDer_fock_action (K := K) hi
  funext a b
  fin_cases b
  · show tCoord (extD (octDer 10).1 (fock i 1)) a = _
    rw [h1]; fin_cases a <;> simp [tCoord, dgK]
  · show tCoord (extD (octDer 10).1 (fock i 2)) a = _
    rw [h2]; fin_cases a <;> simp [tCoord, fock, dgK] <;> ring
  · show tCoord (extD (octDer 10).1 (fock i 3)) a = _
    rw [h3]; fin_cases a <;> simp [tCoord, fock, dgK] <;> ring

theorem tripK6_col (hi : i * i = -1) (a : Fin 3) :
    tripK i (octDer 6).1 a 0 = ![0, -1, 0] a ∧ tripK i (octDer 6).1 a 1 = ![1, 0, 0] a := by
  obtain ⟨-, -, -, -, -, -, h1, h2, -⟩ := octDer_fock_action (K := K) hi
  constructor
  · show tCoord (extD (octDer 6).1 (fock i 1)) a = _
    rw [h1]; fin_cases a <;> simp [tCoord, fock]
  · show tCoord (extD (octDer 6).1 (fock i 2)) a = _
    rw [h2]; fin_cases a <;> simp [tCoord, fock]

theorem tripK11_col (hi : i * i = -1) (a : Fin 3) :
    tripK i (octDer 11).1 a 1 = ![0, 0, 1] a ∧ tripK i (octDer 11).1 a 2 = ![0, -1, 0] a := by
  obtain ⟨-, -, -, -, -, -, -, -, h1, h2, -⟩ := octDer_fock_action (K := K) hi
  constructor
  · show tCoord (extD (octDer 11).1 (fock i 2)) a = _
    rw [h1]; fin_cases a <;> simp [tCoord, fock]
  · show tCoord (extD (octDer 11).1 (fock i 3)) a = _
    rw [h2]; fin_cases a <;> simp [tCoord, fock]

theorem i_pow (hi : i * i = -1) : i ^ 2 = -1 ∧ i ^ 3 = -i ∧ i ^ 4 = 1 ∧ i ^ 5 = i := by
  have h2 : i ^ 2 = -1 := by rw [sq]; exact hi
  refine ⟨h2, ?_, ?_, ?_⟩
  · rw [pow_succ, h2]; ring
  · rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, h2]; ring
  · rw [show (5 : ℕ) = 2 * 2 + 1 from rfl, pow_succ, pow_mul, h2]; ring

theorem chevE0_mem (hi : i * i = -1) : chevE 0 ∈ colourSpan i := by
  obtain ⟨h2, h3, h4, h5⟩ := i_pow hi
  have hA : kerEnd (dgK ![i, -i, 0]) ∈ colourSpan i := by
    rw [← tripK7 hi]; exact psi_mem_colourSpan ⟨octDer 7, octDer7_mem⟩
  have hY : kerEnd (tripK i (octDer 6).1) ∈ colourSpan i :=
    psi_mem_colourSpan ⟨octDer 6, octDer6_mem⟩
  have := kerEnd_poly_mem _ _ _ hA hY (2 * i / 24) (1 / 24) (2 * i / 24) (1 / 24)
  show kerEnd (eK 0) ∈ _
  convert this using 2
  funext a b
  have hc := tripK6_col (K := K) hi a
  obtain ⟨hc0, hc1⟩ := hc
  fin_cases a <;> fin_cases b <;> (try simp at hc0 hc1) <;>
    first
    | (simp [eK, hc0, hc1]; done)
    | (simp [eK, hc0, hc1]; ring_nf; done)
    | (simp [eK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; done)
    | (simp [eK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; ring_nf; done)

theorem chevF0_mem (hi : i * i = -1) : chevF 0 ∈ colourSpan i := by
  obtain ⟨h2, h3, h4, h5⟩ := i_pow hi
  have hA : kerEnd (dgK ![i, -i, 0]) ∈ colourSpan i := by
    rw [← tripK7 hi]; exact psi_mem_colourSpan ⟨octDer 7, octDer7_mem⟩
  have hY : kerEnd (tripK i (octDer 6).1) ∈ colourSpan i :=
    psi_mem_colourSpan ⟨octDer 6, octDer6_mem⟩
  have := kerEnd_poly_mem _ _ _ hA hY (2 * i / 24) (-1 / 24) (2 * i / 24) (-1 / 24)
  show kerEnd (fK 0) ∈ _
  convert this using 2
  funext a b
  obtain ⟨hc0, hc1⟩ := tripK6_col (K := K) hi a
  fin_cases a <;> fin_cases b <;> (try simp at hc0 hc1) <;>
    first
    | (simp [eK, fK, hc0, hc1]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; ring_nf; done)

theorem chevE1_mem (hi : i * i = -1) : chevE 1 ∈ colourSpan i := by
  obtain ⟨h2, h3, h4, h5⟩ := i_pow hi
  have hA : kerEnd (dgK ![0, -i, i]) ∈ colourSpan i := by
    rw [← tripK10 hi]; exact psi_mem_colourSpan ⟨octDer 10, octDer10_mem⟩
  have hY : kerEnd (tripK i (octDer 11).1) ∈ colourSpan i :=
    psi_mem_colourSpan ⟨octDer 11, octDer11_mem⟩
  have := kerEnd_poly_mem _ _ _ hA hY (2 * i / 24) (-1 / 24) (2 * i / 24) (-1 / 24)
  show kerEnd (eK 1) ∈ _
  convert this using 2
  funext a b
  obtain ⟨hc0, hc1⟩ := tripK11_col (K := K) hi a
  fin_cases a <;> fin_cases b <;> (try simp at hc0 hc1) <;>
    first
    | (simp [eK, fK, hc0, hc1]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; ring_nf; done)

theorem chevF1_mem (hi : i * i = -1) : chevF 1 ∈ colourSpan i := by
  obtain ⟨h2, h3, h4, h5⟩ := i_pow hi
  have hA : kerEnd (dgK ![0, -i, i]) ∈ colourSpan i := by
    rw [← tripK10 hi]; exact psi_mem_colourSpan ⟨octDer 10, octDer10_mem⟩
  have hY : kerEnd (tripK i (octDer 11).1) ∈ colourSpan i :=
    psi_mem_colourSpan ⟨octDer 11, octDer11_mem⟩
  have := kerEnd_poly_mem _ _ _ hA hY (2 * i / 24) (1 / 24) (2 * i / 24) (1 / 24)
  show kerEnd (fK 1) ∈ _
  convert this using 2
  funext a b
  obtain ⟨hc0, hc1⟩ := tripK11_col (K := K) hi a
  fin_cases a <;> fin_cases b <;> (try simp at hc0 hc1) <;>
    first
    | (simp [eK, fK, hc0, hc1]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; ring_nf; done)

/-- The octonion colour triplet is a colour bridge. -/
instance colourBridgeQ_octonion [Fact (i * i = -1)] : ColourBridgeQ K (colourSpan i) :=
  ⟨⟨(colourSpan i).incl, fun _ _ h => Subtype.ext h, fun j => by
    have hi : i * i = -1 := Fact.out
    fin_cases j
    · exact ⟨⟨⟨_, chevE0_mem hi⟩, rfl⟩, ⟨⟨_, chevF0_mem hi⟩, rfl⟩⟩
    · exact ⟨⟨⟨_, chevE1_mem hi⟩, rfl⟩, ⟨⟨_, chevF1_mem hi⟩, rfl⟩⟩⟩⟩

end QOU.Eightfold.FureyIdeal
