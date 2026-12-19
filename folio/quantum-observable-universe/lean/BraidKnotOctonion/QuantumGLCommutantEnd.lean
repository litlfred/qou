import BraidKnotOctonion.QuantumGLCommutant

/-!
# The `U_q(gl_d)` commutant of the Jimbo image, on operators

This is the operator form of `QuantumGLCommutant`. Everything is stated for
`Module.End L (Tensor L d (m + 1))`, the endomorphisms of `(L^d)^{⊗(m+1)}`, with the generators
`raiseEnd`, `lowerEnd`, `cartanEnd`, `weightEnd` of `QuantumGLWeightsRing` and the Jimbo action
`rhoGL`. No coordinate arrays appear.

* `invariant_dotPerp`: the dot-product complement of an invariant subspace is invariant, for a
  family of operators closed under adjoints (`AdjClosed`).
* `adjClosed_uqGens`: `E_i` and `F_i` are adjoint to each other, the Cartan elements and the weight
  projectors are self-adjoint.
* `rhoGL_mem_commutant`: the Jimbo image commutes with the generators.
* `exists_ne_zero_mem_hwSpaceOf` (F2): a nonzero invariant subspace contains a nonzero
  highest-weight vector.

## Base ring (§7c)

Everything here is over a commutative ring `R` with `q · qi = 1`. The field steps (the
dot-product complement is a complement, the dimension bound F3 and G3.4) are in
`QuantumGLHWDim`, which already works over a linearly ordered field.
-/

namespace QOU.SchurWeyl.QuantumGLRing

open QOU.SchurWeyl.HeckeInclusion

/-! ## Invariant subspaces and complements, for a family of operators -/

section Perp

variable {L : Type*} [CommRing L] {ι : Type*}

/-- The dot-product orthogonal complement. -/
def dotPerp [Fintype ι] (W : Submodule L (ι → L)) : Submodule L (ι → L) where
  carrier := {v | ∀ w ∈ W, w ⬝ᵥ v = 0}
  add_mem' {v v'} hv hv' w hw := by rw [dotProduct_add, hv w hw, hv' w hw, add_zero]
  zero_mem' w _ := dotProduct_zero w
  smul_mem' c v hv w hw := by rw [dotProduct_smul, hv w hw, smul_zero]

/-- A submodule invariant under every operator in `S`. -/
def Invariant (S : Set (Module.End L (ι → L))) (W : Submodule L (ι → L)) : Prop :=
  ∀ X ∈ S, ∀ v ∈ W, X v ∈ W

/-- `S` is closed under adjoints for the dot product. -/
def AdjClosed [Fintype ι] (S : Set (Module.End L (ι → L))) : Prop :=
  ∀ X ∈ S, ∃ Y ∈ S, ∀ u v, u ⬝ᵥ X v = Y u ⬝ᵥ v

/-- **F1: the complement of an invariant subspace is invariant**, for an adjoint-closed `S`. -/
theorem invariant_dotPerp [Fintype ι] {S : Set (Module.End L (ι → L))} (hS : AdjClosed S)
    {W : Submodule L (ι → L)} (hW : Invariant S W) :
    Invariant S (dotPerp W) := by
  intro X hX v hv w hw
  obtain ⟨Y, hY, hXY⟩ := hS X hX
  rw [hXY]
  exact hv _ (hW Y hY w hw)

/-- The smallest `S`-invariant submodule containing `N`. -/
def genClosure (S : Set (Module.End L (ι → L))) (N : Submodule L (ι → L)) : Submodule L (ι → L) :=
  sInf {W | N ≤ W ∧ Invariant S W}

theorem le_genClosure (S : Set (Module.End L (ι → L))) (N : Submodule L (ι → L)) :
    N ≤ genClosure S N :=
  le_sInf fun _ hW => hW.1

theorem invariant_genClosure (S : Set (Module.End L (ι → L))) (N : Submodule L (ι → L)) :
    Invariant S (genClosure S N) := by
  intro X hX v hv
  rw [genClosure, Submodule.mem_sInf] at hv ⊢
  exact fun W hW => hW.2 X hX v (hv W hW)

theorem genClosure_le {S : Set (Module.End L (ι → L))} {N W : Submodule L (ι → L)} (hN : N ≤ W)
    (hW : Invariant S W) : genClosure S N ≤ W :=
  sInf_le ⟨hN, hW⟩

/-- Operators commuting with every element of `S`. -/
def commutant (S : Set (Module.End L (ι → L))) : Submodule L (Module.End L (ι → L)) where
  carrier := {Y | ∀ X ∈ S, Y * X = X * Y}
  add_mem' {Y Y'} hY hY' X hX := by rw [add_mul, mul_add, hY X hX, hY' X hX]
  zero_mem' X _ := by rw [zero_mul, mul_zero]
  smul_mem' c Y hY X hX := by rw [smul_mul_assoc, mul_smul_comm, hY X hX]

/-- A commutant element killing `N` kills the invariant closure of `N`. -/
theorem apply_eq_zero_of_genClosure {S : Set (Module.End L (ι → L))} {N : Submodule L (ι → L)}
    {Y : Module.End L (ι → L)} (hY : Y ∈ commutant S) (hN : ∀ v ∈ N, Y v = 0) :
    ∀ v ∈ genClosure S N, Y v = 0 := by
  have hle : genClosure S N ≤ LinearMap.ker Y := by
    refine genClosure_le (fun v hv => hN v hv) ?_
    intro X hX v hv
    rw [LinearMap.mem_ker] at hv ⊢
    rw [← Module.End.mul_apply, hY X hX, Module.End.mul_apply, hv, map_zero]
  exact fun v hv => hle hv

end Perp

/-! ## The generators on `(L^d)^{⊗(m+1)}` -/

section Gens

variable {K : Type*} [CommRing K] {d : ℕ}

/-- The `U_q(gl_d)` operators: `E_i`, `F_i`, every Cartan element and every weight projector. -/
def uqGens (q qi : K) (m : ℕ) : Set (Module.End K (Tensor K d (m + 1))) :=
  {X | (∃ i j : Fin d, (j : ℕ) = i + 1 ∧
        (X = raiseEnd q qi (m + 1) i j ∨ X = lowerEnd q qi (m + 1) i j)) ∨
      (∃ c : Fin d → K, X = cartanEnd c) ∨ ∃ μ : Fin d → ℕ, X = weightEnd μ}

theorem raiseEnd_mem_uqGens (q qi : K) (m : ℕ) {i j : Fin d} (hij : (j : ℕ) = i + 1) :
    raiseEnd q qi (m + 1) i j ∈ uqGens (d := d) q qi m :=
  Or.inl ⟨i, j, hij, Or.inl rfl⟩

theorem lowerEnd_mem_uqGens (q qi : K) (m : ℕ) {i j : Fin d} (hij : (j : ℕ) = i + 1) :
    lowerEnd q qi (m + 1) i j ∈ uqGens (d := d) q qi m :=
  Or.inl ⟨i, j, hij, Or.inr rfl⟩

theorem cartanEnd_mem_uqGens (q qi : K) (m : ℕ) (c : Fin d → K) :
    cartanEnd c ∈ uqGens (d := d) q qi m :=
  Or.inr (Or.inl ⟨c, rfl⟩)

theorem weightEnd_mem_uqGens (q qi : K) (m : ℕ) (μ : Fin d → ℕ) :
    weightEnd μ ∈ uqGens (d := d) q qi m :=
  Or.inr (Or.inr ⟨μ, rfl⟩)

/-- The Cartan elements as operators. -/
def cartanSet {n : ℕ} : Set (Module.End K (Tensor K d n)) := {X | ∃ c : Fin d → K, X = cartanEnd c}

/-- The generators without the weight projectors: `E_i`, `F_i` and the Cartan elements. -/
def uqGensCartan (q qi : K) (m : ℕ) : Set (Module.End K (Tensor K d (m + 1))) :=
  {X | (∃ i j : Fin d, (j : ℕ) = i + 1 ∧
        (X = raiseEnd q qi (m + 1) i j ∨ X = lowerEnd q qi (m + 1) i j)) ∨
      ∃ c : Fin d → K, X = cartanEnd c}

theorem uqGensCartan_subset (q qi : K) (m : ℕ) :
    uqGensCartan (d := d) q qi m ⊆ uqGens q qi m := by
  rintro X (h | h)
  · exact Or.inl h
  · exact Or.inr (Or.inl h)

/-- `F_i` is the adjoint of `E_i` for the dot product. -/
theorem dot_lowerEnd (q qi : K) {n : ℕ} (i j : Fin d) (u v : Tensor K d n) :
    u ⬝ᵥ lowerEnd q qi n i j v = raiseEnd q qi n i j u ⬝ᵥ v := by
  have hent : ∀ a b, QuantumGL.lowerOp (n := n) q qi i j a b = QuantumGL.raiseOp q qi i j b a :=
    fun a b => congrFun (congrFun (QuantumGL.lowerOp_eq_transpose_raiseOp q qi i j) a) b
  simp only [dotProduct, lowerEnd, raiseEnd, endOf_apply, hent, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

/-- `E_i` is the adjoint of `F_i` for the dot product. -/
theorem dot_raiseEnd (q qi : K) {n : ℕ} (i j : Fin d) (u v : Tensor K d n) :
    u ⬝ᵥ raiseEnd q qi n i j v = lowerEnd q qi n i j u ⬝ᵥ v := by
  rw [dotProduct_comm u, ← dot_lowerEnd, dotProduct_comm]

theorem dot_cartanEnd {n : ℕ} (c : Fin d → K) (u v : Tensor K d n) :
    u ⬝ᵥ cartanEnd c v = cartanEnd c u ⬝ᵥ v := by
  simp only [dotProduct, cartanEnd_apply]
  exact Finset.sum_congr rfl fun a _ => by ring

theorem dot_weightEnd {n : ℕ} (μ : Fin d → ℕ) (u v : Tensor K d n) :
    u ⬝ᵥ weightEnd μ v = weightEnd μ u ⬝ᵥ v := by
  simp only [dotProduct, weightEnd_apply]
  exact Finset.sum_congr rfl fun a _ => by split_ifs <;> simp

theorem adjClosed_uqGens (q qi : K) (m : ℕ) : AdjClosed (uqGens (d := d) q qi m) := by
  rintro X (⟨i, j, hij, rfl | rfl⟩ | ⟨c, rfl⟩ | ⟨μ, rfl⟩)
  · exact ⟨_, lowerEnd_mem_uqGens q qi m hij, dot_raiseEnd q qi i j⟩
  · exact ⟨_, raiseEnd_mem_uqGens q qi m hij, dot_lowerEnd q qi i j⟩
  · exact ⟨_, cartanEnd_mem_uqGens q qi m c, dot_cartanEnd c⟩
  · exact ⟨_, weightEnd_mem_uqGens q qi m μ, dot_weightEnd μ⟩

theorem rhoGL_mem_commutant (q qi : K) (hqi : q * qi = 1) (m : ℕ) (x : Hecke K q qi m) :
    rhoGL q qi hqi m x ∈ commutant (uqGens (d := d) q qi m) := by
  rintro X (⟨i, j, hij, rfl | rfl⟩ | ⟨c, rfl⟩ | ⟨μ, rfl⟩)
  · exact rhoGL_commute_raise q qi hqi m hij x
  · exact rhoGL_commute_lower q qi hqi m hij x
  · exact rhoGL_commute_cartan q qi hqi m c x
  · exact rhoGL_commute_weightEnd q qi hqi m μ x

end Gens

/-! ## F2: highest-weight vectors generate -/

section Generate

variable {L : Type*} [CommRing L] {d : ℕ}

theorem weightEnd_eq_zero_of_not_mem {m : ℕ} {μ : Fin d → ℕ}
    (hμ : μ ∉ QuantumGL.occWeights d m) : (weightEnd μ : Module.End L (Tensor L d (m + 1))) = 0 :=
  LinearMap.ext fun v => funext fun a => by
    have : QuantumGL.content a ≠ μ := fun h => hμ (h ▸ Finset.mem_image_of_mem _ (Finset.mem_univ a))
    rw [weightEnd_apply, if_neg this]; rfl

theorem eq_sum_weightEnd {m : ℕ} (v : Tensor L d (m + 1)) :
    v = ∑ μ ∈ QuantumGL.occWeights d m, weightEnd μ v := by
  have h := congrArg (fun f : Module.End L (Tensor L d (m + 1)) => f v)
    (sum_weightEnd_eq_one (R := L) (d := d) (n := m + 1))
  simp only [LinearMap.coeFn_sum, Finset.sum_apply, Module.End.one_apply] at h
  exact h.symm

/-- **F2: a nonzero invariant subspace contains a nonzero highest-weight vector.** -/
theorem exists_ne_zero_mem_hwSpaceOf (q qi : L) (m : ℕ) {W : Submodule L (Tensor L d (m + 1))}
    (hW : Invariant (uqGens q qi m) W) (hne : W ≠ ⊥) :
    ∃ μ, ∃ v ∈ W, v ≠ 0 ∧ v ∈ hwSpaceOf q qi m μ := by
  set T : Set (Fin d → ℕ) := {μ | μ ∈ QuantumGL.occWeights d m ∧
    ∃ v ∈ W, v ≠ 0 ∧ weightEnd μ v = v} with hT
  have hTfin : T.Finite := (QuantumGL.occWeights d m).finite_toSet.subset fun μ h => h.1
  have hproj : ∀ μ, ∀ u ∈ W, weightEnd μ u ≠ 0 → μ ∈ QuantumGL.occWeights d m → μ ∈ T :=
    fun μ u hu hne0 hμ => by
      refine ⟨hμ, weightEnd μ u, hW _ (weightEnd_mem_uqGens q qi m μ) u hu, hne0, ?_⟩
      rw [← Module.End.mul_apply, weightEnd_mul_self]
  have hTne : T.Nonempty := by
    obtain ⟨v, hvW, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    apply hv0
    rw [eq_sum_weightEnd v]
    refine Finset.sum_eq_zero fun μ hμ => ?_
    by_contra hne0
    have hmem := hproj μ v hvW hne0 hμ
    rw [hemp] at hmem; exact hmem
  obtain ⟨μ, hμT, hmax⟩ := Set.exists_max_image T QuantumGL.potential hTfin hTne
  obtain ⟨-, v, hvW, hv0, hvμ⟩ := hμT
  refine ⟨μ, v, hvW, hv0, hvμ, fun i j hij => ?_⟩
  set u := raiseEnd q qi (m + 1) i j v with hu
  have huW : u ∈ W := hW _ (raiseEnd_mem_uqGens q qi m hij) v hvW
  rw [eq_sum_weightEnd u]
  refine Finset.sum_eq_zero fun ν hν => ?_
  by_cases hshift : ν j = μ j + 1 ∧ ν i + 1 = μ i ∧ ∀ x, x ≠ i → x ≠ j → ν x = μ x
  · by_contra hne0
    have := hmax ν (hproj ν u huW hne0 hν)
    rw [QuantumGL.potential_shift hij hshift.1 hshift.2.1 hshift.2.2] at this
    omega
  · rw [hu, ← hvμ, ← Module.End.mul_apply, ← Module.End.mul_apply,
      weightEnd_mul_raiseEnd_mul_weightEnd q qi hij hshift, LinearMap.zero_apply]

/-- The span of all highest-weight spaces. -/
def hwAll (q qi : L) (m : ℕ) : Submodule L (Tensor L d (m + 1)) := ⨆ μ, hwSpaceOf q qi m μ

end Generate

/-! ## Restriction of the commutant to the highest-weight spaces -/

section Restrict

variable {L : Type*} [CommRing L] {d : ℕ}

theorem apply_mem_hwSpaceOf {q qi : L} {m : ℕ} {Y : Module.End L (Tensor L d (m + 1))}
    (hY : Y ∈ commutant (uqGens q qi m)) {μ : Fin d → ℕ} {v : Tensor L d (m + 1)}
    (hv : v ∈ hwSpaceOf q qi m μ) : Y v ∈ hwSpaceOf q qi m μ := by
  refine ⟨?_, fun i j hij => ?_⟩
  · rw [← Module.End.mul_apply, ← hY _ (weightEnd_mem_uqGens q qi m μ), Module.End.mul_apply,
      hv.1]
  · rw [← Module.End.mul_apply, ← hY _ (raiseEnd_mem_uqGens q qi m hij), Module.End.mul_apply,
      hv.2 i j hij, map_zero]

/-- Restriction of a commutant element to the highest-weight spaces. -/
def resHW (q qi : L) (m : ℕ) :
    commutant (uqGens (d := d) q qi m) →ₗ[L]
      ((μ : QuantumGL.occWeights d m) →
        (hwSpaceOf q qi m μ.1 →ₗ[L] hwSpaceOf q qi m μ.1)) where
  toFun Y μ := Y.1.restrict fun _ hv => apply_mem_hwSpaceOf Y.2 hv
  map_add' Y Y' := by
    funext μ; ext v
    simp
  map_smul' c Y := by
    funext μ; ext v
    simp

/-- A commutant element vanishing on every highest-weight space vanishes on their span. -/
theorem apply_hwAll_eq_zero {q qi : L} {m : ℕ} {Y Y' : commutant (uqGens (d := d) q qi m)}
    (hY : resHW q qi m Y = resHW q qi m Y') :
    ∀ v ∈ hwAll (d := d) q qi m, (Y.1 - Y'.1) v = 0 := by
  intro v hv
  refine Submodule.iSup_induction (motive := fun v => (Y.1 - Y'.1) v = 0)
    (fun μ => hwSpaceOf q qi m μ) hv (fun μ w hw => ?_)
    (map_zero _) (fun x y hx hy => by simp only at hx hy ⊢; rw [map_add, hx, hy, add_zero])
  simp only [LinearMap.sub_apply, sub_eq_zero]
  by_cases hμ : μ ∈ QuantumGL.occWeights d m
  · exact congrArg Subtype.val (LinearMap.congr_fun (congrFun hY ⟨μ, hμ⟩) ⟨w, hw⟩)
  · have h0 : w = 0 := by rw [← hw.1, weightEnd_eq_zero_of_not_mem hμ, LinearMap.zero_apply]
    rw [h0, map_zero, map_zero]

end Restrict

end QOU.SchurWeyl.QuantumGLRing
