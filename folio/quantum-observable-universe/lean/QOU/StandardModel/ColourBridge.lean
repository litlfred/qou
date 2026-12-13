import BraidKnotOctonion.JimboClassicalLimit
import Mathlib.Algebra.Lie.Matrix
import BraidKnotOctonion.TensorEmbeddingGL
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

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
end QOU.StandardModel.JimboColour
