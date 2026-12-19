import BraidKnotOctonion.QuantumGLIntertwine
import BraidKnotOctonion.QuantumGLWeights

/-!
# The weight decomposition of `(R^d)^{⊗(m+1)}` and its highest-weight spaces, over any ring

Bean `qou-img9`, step 2 of the Hecke-core order in
`docs/plans/2026-12-15-hecke-canonical-presentation-migration.md` (§7), ring-first.

`QuantumGLWeights` and `JimboGL` set up the `gl_d` Jimbo action of the canonical presentation C,
`SchurWeyl.Hecke K q q⁻¹ m`, on `V^{⊗(m+1)}` (`V = K^d`), its weight spaces and its
highest-weight spaces, over a **field**: `jimbo` is defined at `qi = q⁻¹`. The weight layer needs
no division, so this file states it over any commutative ring `R` with `q · qi = 1`, and on
operators (`Module.End`), not on coordinate arrays.

* `rhoGL q qi hqi m : Hecke R q qi m →ₐ[R] End_R(V^{⊗(m+1)})` is the Jimbo action of
  presentation C, with `σ_a ↦ Ř_a` (`rhoGL_σ`). Over a field at `qi = q⁻¹` it unfolds, by
  definition, to `endOf ∘ JimboGL.jimbo`, the operator form of the action on main, and
  `hwSpaceOf q q⁻¹` to `QuantumGL.hwSpace q` (both sides are built from the same `strandBraid`,
  `weightProj` and `raiseOp`), so the field-level results on main apply to it.
* **The weight decomposition.** The weight projectors `P_μ` (`e_a ↦ e_a` when `content a = μ`,
  else `0`; `weightEnd`) are idempotents (`weightEnd_mul_self`) and pairwise orthogonal
  (`weightEnd_mul_weightEnd_of_ne`), and they sum to the identity over the weights that occur
  (`sum_weightEnd_eq_one`). So `V^{⊗(m+1)} = ⊕_μ V_μ`.
* **The Hecke action preserves weights.** Every `ρ(x)` commutes with every `P_μ`
  (`rhoGL_commute_weightEnd`), because `Ř` only permutes letters.
* **Highest-weight spaces.** `hwSpaceOf μ = V_μ ∩ ⋂_i ker E_i`. Each is an `H`-submodule
  (`rhoGL_mem_hwSpaceOf`), because `ρ(x)` also commutes with every raising operator `E_i`
  (`rhoGL_commute_raise`). On main that commutation comes from `strandBraid_commute_raise`, which
  is ring-level.

What stays at field level is on main: `dim HW_μ = f^μ` (`QuantumGLHWDim`) and
`HW_μ ≅ S_{λ(μ)}` (`QuantumGLHWSpechtId`). Both hold over a linearly ordered field with `q` not a
root of unity. At a root of unity the highest-weight spaces of `V^{⊗(m+1)}` can be larger than
`f^μ`, so neither is a ring statement.

The coordinate operators `Ř_a`, `E_i` and the coordinate-array action of the stack on main enter
only through `endOf`, the one bridge from coordinate arrays to operators.

Ring-first: any commutative ring, `q` a unit with named inverse `qi`, no division.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

namespace QOU.SchurWeyl.QuantumGLRing

open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.QuantumGL

variable {R : Type*} [CommRing R] {d : ℕ}

/-- The tensor space `(R^d)^{⊗n}` in coordinates on the monomial basis `e_a`, `a : Fin n → Fin d`. -/
abbrev Tensor (R : Type*) (d n : ℕ) := (Fin n → Fin d) → R

/-- **The bridge** from coordinate arrays on the monomial basis to operators on the tensor space. -/
noncomputable abbrev endOf (R : Type*) [CommRing R] (d n : ℕ) :=
  (LinearMap.toMatrixAlgEquiv' : Module.End R (Tensor R d n) ≃ₐ[R] _).symm

/-! ### 1. The Jimbo action of presentation C over a ring -/

/-- **The `gl_d` Jimbo action of `SchurWeyl.Hecke R q qi m`** on `(R^d)^{⊗(m+1)}`, over any
commutative ring with `q · qi = 1`. -/
noncomputable def rhoGL (q qi : R) (hqi : q * qi = 1) (m : ℕ) :
    Hecke R q qi m →ₐ[R] Module.End R (Tensor R d (m + 1)) :=
  (endOf R d (m + 1)).toAlgHom.comp ((heckeActionGL q qi hqi).comp
    (QOU.SchurWeyl.JimboActionKernel.skeinCoxAEquivOf q qi hqi m).toAlgHom)

/-- The braid generator `Ř_a` as an operator. -/
noncomputable def braidEnd (q qi : R) {m : ℕ} (a : Fin m) : Module.End R (Tensor R d (m + 1)) :=
  endOf R d (m + 1) (strandBraid q qi a)

@[simp] theorem rhoGL_σ (q qi : R) (hqi : q * qi = 1) (m : ℕ) (a : Fin m) :
    rhoGL (d := d) q qi hqi m (Hecke.σ R q qi m a) = braidEnd q qi a := by
  simp [rhoGL, braidEnd]

/-- The image of the Jimbo action lies in any subalgebra containing every `Ř_a`. -/
theorem rhoGL_mem (q qi : R) (hqi : q * qi = 1) (m : ℕ)
    (S : Subalgebra R (Module.End R (Tensor R d (m + 1))))
    (h : ∀ a, braidEnd q qi a ∈ S) (x : Hecke R q qi m) : rhoGL q qi hqi m x ∈ S := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi m)) := by
    rw [adjoin_range_σ_eq_top R q qi m]; trivial
  have h2 : rhoGL (d := d) q qi hqi m x
      ∈ (Algebra.adjoin R (Set.range (Hecke.σ R q qi m))).map (rhoGL (d := d) q qi hqi m) :=
    Subalgebra.mem_map.mpr ⟨x, hx, rfl⟩
  rw [AlgHom.map_adjoin] at h2
  refine Algebra.adjoin_le ?_ h2
  rintro _ ⟨_, ⟨a, rfl⟩, rfl⟩
  simpa using h a

/-- An operator commuting with every `Ř_a` commutes with the whole Jimbo image. -/
theorem rhoGL_commute_of (q qi : R) (hqi : q * qi = 1) (m : ℕ)
    (Y : Module.End R (Tensor R d (m + 1)))
    (hY : ∀ a : Fin m, braidEnd q qi a * Y = Y * braidEnd q qi a) (x : Hecke R q qi m) :
    rhoGL q qi hqi m x * Y = Y * rhoGL q qi hqi m x := by
  have := rhoGL_mem q qi hqi m (Subalgebra.centralizer R {Y})
    (fun a => by
      rw [Subalgebra.mem_centralizer_iff]
      rintro g rfl
      exact (hY a).symm) x
  rw [Subalgebra.mem_centralizer_iff] at this
  exact (this Y rfl).symm

/-! ### 2. The weight decomposition -/

section Decomposition

variable {n : ℕ}

/-- **The weight projector** `P_μ : e_a ↦ e_a` if `content a = μ`, else `0`. -/
def weightEnd (μ : Fin d → ℕ) : Module.End R (Tensor R d n) where
  toFun v a := if content a = μ then v a else 0
  map_add' v w := funext fun a => by
    by_cases h : content a = μ <;> simp [h]
  map_smul' c v := funext fun a => by
    by_cases h : content a = μ <;> simp [h]

theorem weightEnd_apply (μ : Fin d → ℕ) (v : Tensor R d n) (a : Fin n → Fin d) :
    weightEnd μ v a = if content a = μ then v a else 0 := rfl

/-- `P_μ` is the operator of the coordinate projector `QuantumGL.weightProj μ`. -/
theorem endOf_weightProj (μ : Fin d → ℕ) :
    endOf R d n (weightProj μ) = weightEnd μ := by
  apply (LinearMap.toMatrixAlgEquiv' : Module.End R (Tensor R d n) ≃ₐ[R] _).injective
  rw [AlgEquiv.apply_symm_apply]
  ext a b
  by_cases hab : a = b
  · subst hab
    by_cases hμ : content a = μ <;> simp [weightEnd_apply, weightProj, hμ]
  · simp [weightEnd_apply, weightProj, hab]

theorem weightEnd_mul_self (μ : Fin d → ℕ) :
    (weightEnd μ : Module.End R (Tensor R d n)) * weightEnd μ = weightEnd μ := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [Module.End.mul_apply, weightEnd_apply]
  by_cases h : content a = μ <;> simp [h]

theorem weightEnd_mul_weightEnd_of_ne {μ ν : Fin d → ℕ} (hμν : μ ≠ ν) :
    (weightEnd μ : Module.End R (Tensor R d n)) * weightEnd ν = 0 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [Module.End.mul_apply, weightEnd_apply, LinearMap.zero_apply, Pi.zero_apply]
  by_cases h : content a = μ
  · rw [if_pos h, if_neg (fun h' => hμν (h.symm.trans h'))]
  · rw [if_neg h]

/-- The weights that occur in `(R^d)^{⊗n}`. -/
noncomputable def weights (d n : ℕ) : Finset (Fin d → ℕ) :=
  Finset.univ.image (content (n := n) (d := d))

/-- **`V^{⊗n} = ⊕_μ V_μ`**: the weight projectors of the occurring weights sum to the identity. -/
theorem sum_weightEnd_eq_one :
    ∑ μ ∈ weights d n, (weightEnd μ : Module.End R (Tensor R d n)) = 1 := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [LinearMap.coeFn_sum, Finset.sum_apply, Finset.sum_apply]
  simp only [weightEnd_apply, Module.End.one_apply]
  rw [Finset.sum_eq_single (content a)]
  · simp
  · intro μ _ hμ
    rw [if_neg (Ne.symm hμ)]
  · intro h
    exact absurd (Finset.mem_image_of_mem _ (Finset.mem_univ a)) h

end Decomposition

/-! ### 3. The Hecke action preserves weights and highest-weight spaces -/

theorem braidEnd_commute_weightEnd {m : ℕ} (q qi : R) (a : Fin m) (μ : Fin d → ℕ) :
    braidEnd q qi a * weightEnd μ = weightEnd μ * braidEnd (d := d) q qi a := by
  have h : strandBraid q qi a * weightProj μ = weightProj μ * strandBraid (d := d) q qi a := by
    rw [strandBraid, braidAt]
    exact embedPair_commute_weightProj q qi μ (by simp [Fin.ext_iff])
  have := congrArg (endOf R d (m + 1)) h
  rwa [map_mul, map_mul, endOf_weightProj] at this

/-- **Every `ρ(x)` preserves every weight space**, over any ring. -/
theorem rhoGL_commute_weightEnd (q qi : R) (hqi : q * qi = 1) (m : ℕ) (μ : Fin d → ℕ)
    (x : Hecke R q qi m) :
    rhoGL q qi hqi m x * weightEnd μ = weightEnd μ * rhoGL q qi hqi m x :=
  rhoGL_commute_of q qi hqi m _ (fun a => braidEnd_commute_weightEnd q qi a μ) x

/-- The raising operator `E_i` (`j = i + 1`) as an operator. -/
noncomputable def raiseEnd (q qi : R) (n : ℕ) (i j : Fin d) : Module.End R (Tensor R d n) :=
  endOf R d n (raiseOp q qi i j)

/-- **Every `ρ(x)` commutes with every raising operator `E_i`**, over any ring. -/
theorem rhoGL_commute_raise (q qi : R) (hqi : q * qi = 1) (m : ℕ) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) (x : Hecke R q qi m) :
    rhoGL q qi hqi m x * raiseEnd q qi (m + 1) i j
      = raiseEnd q qi (m + 1) i j * rhoGL q qi hqi m x :=
  rhoGL_commute_of q qi hqi m _ (fun a => by
    have := congrArg (endOf R d (m + 1)) (strandBraid_commute_raise hqi a hij)
    rwa [map_mul, map_mul] at this) x

/-- **The highest-weight space** `V_μ ∩ ⋂_i ker E_i` of `(R^d)^{⊗(m+1)}`, over any ring. -/
def hwSpaceOf (q qi : R) (m : ℕ) (μ : Fin d → ℕ) : Submodule R (Tensor R d (m + 1)) where
  carrier := {v | weightEnd μ v = v ∧
    ∀ i j : Fin d, (j : ℕ) = i + 1 → raiseEnd q qi (m + 1) i j v = 0}
  add_mem' {v w} hv hw := ⟨by rw [map_add, hv.1, hw.1], fun i j hij => by
    rw [map_add, hv.2 i j hij, hw.2 i j hij, add_zero]⟩
  zero_mem' := ⟨map_zero _, fun _ _ _ => map_zero _⟩
  smul_mem' c v hv := ⟨by rw [map_smul, hv.1], fun i j hij => by
    rw [map_smul, hv.2 i j hij, smul_zero]⟩

/-- **`ρ(H)` preserves every highest-weight space**: each `hwSpaceOf μ` is an
`H_{m+1}(q)`-module, over any ring. -/
theorem rhoGL_mem_hwSpaceOf (q qi : R) (hqi : q * qi = 1) (m : ℕ) (μ : Fin d → ℕ)
    (x : Hecke R q qi m) {v : Tensor R d (m + 1)} (hv : v ∈ hwSpaceOf q qi m μ) :
    rhoGL q qi hqi m x v ∈ hwSpaceOf q qi m μ := by
  refine ⟨?_, fun i j hij => ?_⟩
  · rw [← Module.End.mul_apply, ← rhoGL_commute_weightEnd q qi hqi m μ x, Module.End.mul_apply,
      hv.1]
  · rw [← Module.End.mul_apply, ← rhoGL_commute_raise q qi hqi m hij x, Module.End.mul_apply,
      hv.2 i j hij, map_zero]

/-! ### 4. The other `U_q(gl_d)` operators, and the field-level bridges -/

theorem endOf_apply {n : ℕ} (M : (Fin n → Fin d) → (Fin n → Fin d) → R) (v : Tensor R d n)
    (a : Fin n → Fin d) : endOf R d n M v a = ∑ b, M a b * v b := rfl

/-- The lowering operator `F_i` (`j = i + 1`) as an operator. -/
noncomputable def lowerEnd (q qi : R) (n : ℕ) (i j : Fin d) : Module.End R (Tensor R d n) :=
  endOf R d n (lowerOp q qi i j)

/-- **The Cartan element** `e_a ↦ (∏_k c(a_k)) e_a` as an operator. -/
def cartanEnd {n : ℕ} (c : Fin d → R) : Module.End R (Tensor R d n) where
  toFun v a := (∏ k, c (a k)) * v a
  map_add' v w := funext fun a => by simp [mul_add]
  map_smul' r v := funext fun a => by simp [mul_left_comm]

theorem cartanEnd_apply {n : ℕ} (c : Fin d → R) (v : Tensor R d n) (a : Fin n → Fin d) :
    cartanEnd c v a = (∏ k, c (a k)) * v a := rfl

theorem endOf_cartan {n : ℕ} (c : Fin d → R) : endOf R d n (cartan c) = cartanEnd c := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [endOf_apply, cartanEnd_apply, Finset.sum_eq_single a]
  · simp [cartan]
  · intro b _ hb
    simp [cartan, Ne.symm hb]
  · simp

/-- **Every `ρ(x)` commutes with every lowering operator `F_i`**, over any ring. -/
theorem rhoGL_commute_lower (q qi : R) (hqi : q * qi = 1) (m : ℕ) {i j : Fin d}
    (hij : (j : ℕ) = i + 1) (x : Hecke R q qi m) :
    rhoGL q qi hqi m x * lowerEnd q qi (m + 1) i j
      = lowerEnd q qi (m + 1) i j * rhoGL q qi hqi m x :=
  rhoGL_commute_of q qi hqi m _ (fun a => by
    have := congrArg (endOf R d (m + 1)) (strandBraid_commute_lower hqi a hij)
    rwa [map_mul, map_mul] at this) x

/-- **Every `ρ(x)` commutes with every Cartan element**, over any ring. -/
theorem rhoGL_commute_cartan (q qi : R) (hqi : q * qi = 1) (m : ℕ) (c : Fin d → R)
    (x : Hecke R q qi m) :
    rhoGL q qi hqi m x * cartanEnd c = cartanEnd c * rhoGL q qi hqi m x :=
  rhoGL_commute_of q qi hqi m _ (fun a => by
    have := congrArg (endOf R d (m + 1)) (strandBraid_commute_cartan (q := q) (qi := qi) a c)
    rwa [map_mul, map_mul, endOf_cartan] at this) x

/-- **The Cartan element `cartanEnd c` acts on `V_μ` by `∏_x c(x)^{μ(x)}`.** -/
theorem cartanEnd_mul_weightEnd {n : ℕ} (c : Fin d → R) (μ : Fin d → ℕ) :
    (cartanEnd c : Module.End R (Tensor R d n)) * weightEnd μ = (∏ x, c x ^ μ x) • weightEnd μ := by
  refine LinearMap.ext fun v => funext fun a => ?_
  simp only [Module.End.mul_apply, cartanEnd_apply, weightEnd_apply, LinearMap.smul_apply,
    Pi.smul_apply, smul_eq_mul]
  rw [prod_eq_prod_pow_content]
  split_ifs with h
  · rw [h]
  · simp

/-- **`E_i` maps `V_μ` into `V_{μ+α_i}`**, on operators. -/
theorem weightEnd_mul_raiseEnd_mul_weightEnd (q qi : R) {n : ℕ} {i j : Fin d}
    (hij : (j : ℕ) = i + 1) {μ ν : Fin d → ℕ}
    (h : ¬ (ν j = μ j + 1 ∧ ν i + 1 = μ i ∧ ∀ x, x ≠ i → x ≠ j → ν x = μ x)) :
    (weightEnd ν : Module.End R (Tensor R d n)) * raiseEnd q qi n i j * weightEnd μ = 0 := by
  have := congrArg (endOf R d n) (weightProj_mul_raiseOp_mul_weightProj (n := n) q qi hij h)
  rwa [map_mul, map_mul, endOf_weightProj, endOf_weightProj, map_zero] at this

/-! ### 5. Over a field at `qi = q⁻¹`: the bridges to the coordinate stack -/

section FieldBridge

variable {K : Type*} [Field K]

/-- **At `qi = q⁻¹` the ring action is the coordinate Jimbo action, read as operators.** -/
theorem rhoGL_inv_eq (q : K) (hq : q ≠ 0) (m : ℕ) (x : Hecke K q q⁻¹ m) :
    rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) m x
      = endOf K d (m + 1) (QOU.SchurWeyl.JimboGL.jimbo d q hq m x) := by
  have h : rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) m
      = (endOf K d (m + 1)).toAlgHom.comp (QOU.SchurWeyl.JimboGL.jimbo d q hq m) := by
    refine AlgHom.ext_of_adjoin_eq_top (adjoin_range_σ_eq_top K q q⁻¹ m) ?_
    rintro _ ⟨a, rfl⟩
    rw [rhoGL_σ, AlgHom.comp_apply, QOU.SchurWeyl.JimboGL.jimbo_σ]
    rfl
  rw [h]; rfl

/-- **At `qi = q⁻¹` the ring highest-weight space is the coordinate one.** -/
theorem hwSpaceOf_inv_eq (q : K) (m : ℕ) (μ : Fin d → ℕ) :
    hwSpaceOf q q⁻¹ m μ = hwSpace q m μ := by
  ext v
  show (weightEnd μ v = v ∧ _) ↔ _
  rw [← endOf_weightProj]
  rfl

end FieldBridge

end QOU.SchurWeyl.QuantumGLRing
