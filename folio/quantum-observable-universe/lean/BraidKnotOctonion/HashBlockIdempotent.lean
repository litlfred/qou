import BraidKnotOctonion.HeckeSplittingUniform
import BraidKnotOctonion.CentralIdempotentSignTwist
import BraidKnotOctonion.TLKernelEquality

/-!
# The centre of `H_n(q)` and the involution `# : σ_i ↦ -σ_i⁻¹`, over a commutative ring

`R` is a commutative ring, `q` a unit, and `[k]_Q = 1 + Q + ⋯ + Q^{k-1}`, `Q = q²`, is a unit for
`1 ≤ k ≤ n = m + 1`.  Over a field this is the semisimple case.  Let `e_λ` be the element acting as
`1` on the block `λ` of `H ≅ ∏_λ End(V_λ)` and as `0` on the others.

* `blockBasis`: the `e_λ` are a basis of the centre, over `R`.
* `hash_blockIdem`: `#(e_λ) = e_{λ'}`, `λ'` the conjugate partition.

## Proof of the second item

Let `L̃_k` be the Jucys–Murphy elements with `L_k = 1 + (q - q⁻¹) L̃_k`.  In `H` itself
`L̃_k + #L̃_k + (q - q⁻¹) L̃_k #L̃_k = 0` (`jm_hash`), so on a basis vector `v_S` with entry `k` in a cell of
content `c`, where `L̃_k` acts by `q [c]_Q`, the element `#L̃_k` acts by `q [-c]_Q`, the value of `L̃_k`
on the transposed tableau.  Let `E_T` be the projection to `v_T`, `T` of shape `λ`.  From
`L̃_k E_T = q [c_T(k)]_Q E_T` one gets, on every `v_S`, that `#E_T` is killed by
`[c_{S'}(k)]_Q - [c_T(k)]_Q`.  If `S` does not have shape `λ'`, one of these differences is a unit.  So
`#e_λ = Σ_T #E_T` vanishes on all blocks except `λ'`, and `Σ_λ #e_λ = 1` makes it `1` there.

-- Ref: [mathas1999] Ch. 3; [dipper-james1986] (the twist `(S^λ)^# ≅ (S^{λ'})^*`, over a field)
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HashBlock

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.SemisimpleCriterion
  QOU.SchurWeyl.UniformSplitting QOU.SchurWeyl.HeckeSeparable

variable {R : Type*} [CommRing R]

theorem mul_inv_q (q : Rˣ) : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by
  rw [← Units.val_mul, mul_inv_cancel, Units.val_one]

/-- The conjugate partition. -/
noncomputable abbrev conj {m : ℕ} (lam : Nat.Partition (m + 1)) : Nat.Partition (m + 1) :=
  CentralIdempotentInvolution.conjPart m lam

theorem shape_conj {m : ℕ} (lam : Nat.Partition (m + 1)) :
    partitionShape (conj lam) = (partitionShape lam).transpose :=
  CentralIdempotentInvolution.partitionShape_conjPart m lam

@[simp] theorem conj_conj {m : ℕ} (lam : Nat.Partition (m + 1)) : conj (conj lam) = lam :=
  partitionShape_injective (by rw [shape_conj, shape_conj, YoungDiagram.transpose_transpose])

/-! ## The involution -/

section Hash

variable (q : Rˣ) (m : ℕ)

/-- **The involution `#`**: `σ_i ↦ (q - q⁻¹) - σ_i = -σ_i⁻¹`. -/
noncomputable def hash :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₐ[R] Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m :=
  QOU.IwahoriHecke.TLKernelEquality.thetaOf (mul_inv_q q) m

theorem hash_σ (i : Fin m) : hash q m (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i)
    = -Hecke.σInv R (q : R) ((q⁻¹ : Rˣ) : R) m i := by
  rw [hash, QOU.IwahoriHecke.TLKernelEquality.thetaOf_σ, Hecke.σInv, neg_sub]

theorem hash_hash (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) : hash q m (hash q m x) = x :=
  QOU.IwahoriHecke.TLKernelEquality.thetaOf_theta _ m x

/-- The ring identity behind `L_{k+1} · #L_{k+1} = 1`. -/
theorem jm_step {A : Type*} [Ring A] [Algebra R A] {h : R} {s t j g : A} (h1 : s * t = 1)
    (h3 : s - t = h • (1 : A)) (ih : j + g + h • (j * g) = 0) :
    (s + s * j * s) + (-t + t * g * t) + h • ((s + s * j * s) * (-t + t * g * t)) = 0 := by
  have e1 : (s + s * j * s) * (-t + t * g * t) = -1 + g * t - s * j + s * (j * g) * t := by
    have a1 : s * j * s * t = s * j := by rw [mul_assoc, h1, mul_one]
    have a2 : s * (t * g * t) = g * t := by rw [← mul_assoc, ← mul_assoc, h1, one_mul]
    have a3 : s * j * s * (t * g * t) = s * (j * g) * t := by
      rw [← mul_assoc, ← mul_assoc, a1, mul_assoc s j g]
    rw [add_mul, mul_add, mul_add, mul_neg, mul_neg, h1, a1, a2, a3]; abel
  have e2 : h • (j * g) = -j - g := by rw [eq_sub_iff_add_eq, eq_neg_iff_add_eq_zero, ← ih]; abel
  have e3 : h • (s * (j * g) * t) = -(s * j * t) - s * g * t := by
    rw [← smul_mul_assoc, ← mul_smul_comm, e2]; noncomm_ring
  have e4 : h • (g * t) = s * g * t - t * g * t := by
    rw [← sub_mul, ← sub_mul, h3, smul_mul_assoc, one_mul, smul_mul_assoc]
  have e5 : h • (s * j) = s * j * s - s * j * t := by
    rw [← mul_sub, h3, mul_smul_comm, mul_one]
  rw [e1, smul_add, smul_sub, smul_add, e3, e4, e5, smul_neg, ← h3]
  abel

/-- `L̃_k + #L̃_k + (q - q⁻¹) L̃_k #L̃_k = 0`. -/
theorem jm_hash : ∀ k,
    jm (q : R) ((q⁻¹ : Rˣ) : R) m k + hash q m (jm (q : R) ((q⁻¹ : Rˣ) : R) m k)
      + ((q : R) - ((q⁻¹ : Rˣ) : R)) •
        (jm (q : R) ((q⁻¹ : Rˣ) : R) m k * hash q m (jm (q : R) ((q⁻¹ : Rˣ) : R) m k)) = 0
  | 0 => by simp [jm]
  | k + 1 => by
    by_cases hk : k < m
    · have e : jm (q : R) ((q⁻¹ : Rˣ) : R) m (k + 1)
          = Hecke.σ R _ _ m ⟨k, hk⟩
            + Hecke.σ R _ _ m ⟨k, hk⟩ * jm (q : R) ((q⁻¹ : Rˣ) : R) m k * Hecke.σ R _ _ m ⟨k, hk⟩ := by
        rw [jm, dif_pos hk]
      rw [e, map_add, map_mul, map_mul, hash_σ, neg_mul, neg_mul_neg]
      exact jm_step (Hecke.σ_mul_σInv R _ _ m (mul_inv_q q) _)
        (by rw [Hecke.σInv, sub_sub_cancel]) (jm_hash k)
    · have e : jm (q : R) ((q⁻¹ : Rˣ) : R) m (k + 1) = jm (q : R) ((q⁻¹ : Rˣ) : R) m k := by
        rw [jm, dif_neg hk]
      rw [e]; exact jm_hash k

end Hash

/-! ## Blocks -/

section Blocks

variable {q : Rˣ} {m : ℕ} (h : QIntUnits q (m + 1))
include h

/-- `#L̃_k` acts on `v_S` by `q [-c]_Q`. -/
theorem rep_hash_jm (μ : YoungDiagram) (k : Fin (m + 1)) (f : SeminormalGeneral.SYT μ (m + 1) → R)
    (S : SeminormalGeneral.SYT μ (m + 1)) :
    rep h μ (hash q m (jm (q : R) ((q⁻¹ : Rˣ) : R) m k)) f S
      = (q : R) * qz q (-cont (S.1 k).1) * f S := by
  have e := congrArg (fun x => rep h μ x f S) (jm_hash q m k)
  simp only [map_add, map_smul, map_mul, LinearMap.add_apply, LinearMap.smul_apply, Pi.add_apply,
    Pi.smul_apply, Module.End.mul_apply, map_zero, LinearMap.zero_apply, Pi.zero_apply, smul_eq_mul]
    at e
  rw [rep_jm h μ k k.isLt, rep_jm h μ k k.isLt] at e
  set c := cont (S.1 k).1
  set y := rep h μ (hash q m (jm (q : R) ((q⁻¹ : Rˣ) : R) m k)) f S
  have e' : (q : R) * qz q c * f S + y
      + ((q : R) - ((q⁻¹ : Rˣ) : R)) * ((q : R) * qz q c * y) = 0 := e
  have h1 := sq_sub_one_mul_qz q c
  have h2 := qpow2_neg_mul q c
  have hq := inv_mul_q (q := q)
  rw [qz_neg]
  linear_combination qpow2 q (-c) * e' - qpow2 q (-c) * y * h1 - y * h2
    + qpow2 q (-c) * qz q c * y * hq

/-- `e_λ`: `1` on the block `λ`, `0` on the others. -/
noncomputable def blockIdem (lam : Nat.Partition (m + 1)) :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m :=
  (splitting h).symm (Pi.single lam 1)

@[simp] theorem splitting_blockIdem (lam : Nat.Partition (m + 1)) :
    splitting h (blockIdem h lam) = Pi.single lam 1 := AlgEquiv.apply_symm_apply _ _

/-- `e_λ` is the element acting as `1` on `V_λ` and as `0` on every other `V_μ`. -/
theorem rep_blockIdem (lam mu : Nat.Partition (m + 1)) :
    rep h (partitionShape mu) (blockIdem h lam) = if mu = lam then 1 else 0 := by
  rw [← splitting_apply, splitting_blockIdem]
  split_ifs with hm
  · subst hm; exact Pi.single_eq_same _ _
  · exact Pi.single_eq_of_ne hm _

/-- An element is determined by its action on the `V_μ`. -/
theorem ext_rep {x y : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m}
    (hxy : ∀ mu : Nat.Partition (m + 1), rep h (partitionShape mu) x = rep h (partitionShape mu) y) :
    x = y :=
  (splitting h).injective (funext hxy)

theorem blockIdem_mul_self (lam : Nat.Partition (m + 1)) :
    blockIdem h lam * blockIdem h lam = blockIdem h lam :=
  (splitting h).injective (by rw [map_mul, splitting_blockIdem, ← Pi.single_mul, mul_one])

theorem blockIdem_mul_of_ne {lam mu : Nat.Partition (m + 1)} (hne : lam ≠ mu) :
    blockIdem h lam * blockIdem h mu = 0 :=
  ext_rep h fun nu => by
    rw [map_mul, rep_blockIdem, rep_blockIdem, map_zero]
    split_ifs with h1 h2
    · exact absurd (h1.symm.trans h2) hne
    · exact mul_zero _
    · exact zero_mul _
    · exact zero_mul _

theorem sum_blockIdem : ∑ lam, blockIdem h lam = 1 :=
  (splitting h).injective (by
    rw [map_sum, map_one]
    simp only [splitting_blockIdem]
    exact Finset.univ_sum_single (1 : Blocks R m))

theorem blockIdem_mem_center (lam : Nat.Partition (m + 1)) :
    blockIdem h lam ∈ Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) := by
  rw [Subalgebra.mem_center_iff]
  refine fun b => ext_rep h fun nu => ?_
  rw [map_mul, map_mul, rep_blockIdem]
  split_ifs
  · rw [mul_one, one_mul]
  · rw [mul_zero, zero_mul]

/-- The projection to `v_T`. -/
theorem exists_proj (U : Σ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1)) :
    ∃ x, splitting h x = Pi.single U.1 (elem U.2 U.2) :=
  (splitting h).surjective _

/-- The transposed filling. -/
def trFill {μ : YoungDiagram} {n : ℕ} (S : SeminormalGeneral.SYT μ n) :
    SeminormalGeneral.SYT μ.transpose n :=
  ⟨fun k => ⟨(S.1 k).1.swap, by
      have := (S.1 k).2
      rw [YoungDiagram.mem_cells] at this ⊢
      rwa [YoungDiagram.mem_transpose, Prod.swap_swap]⟩, by
    refine ⟨fun c => ?_, fun k l h1 h2 => S.2.2 k l h2 h1⟩
    have hc : c.1.swap ∈ μ.cells := by
      have := c.2
      rwa [YoungDiagram.mem_cells, YoungDiagram.mem_transpose, ← YoungDiagram.mem_cells] at this
    obtain ⟨k, hk⟩ := S.2.1 ⟨_, hc⟩
    exact ⟨k, Subtype.ext (by simp [hk])⟩⟩

omit h in
theorem cont_trFill {μ : YoungDiagram} {n : ℕ} (S : SeminormalGeneral.SYT μ n) (k : Fin n) :
    cont ((trFill S).1 k).1 = -cont (S.1 k).1 := by
  simp [trFill, cont]

/-- `#E_T` vanishes on every block other than `λ'`, `T` of shape `λ`. -/
theorem rep_hash_proj {lam mu : Nat.Partition (m + 1)} (hne : mu ≠ conj lam)
    (T : SeminormalGeneral.SYT (partitionShape lam) (m + 1))
    {x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m} (hx : splitting h x = Pi.single lam (elem T T)) :
    rep h (partitionShape mu) (hash q m x) = 0 := by
  refine LinearMap.ext fun f => funext fun S => ?_
  have hshape : partitionShape lam ≠ (partitionShape mu).transpose := fun he => hne (by
    apply partitionShape_injective
    rw [shape_conj, he, YoungDiagram.transpose_transpose])
  obtain ⟨k, hk0, hkn⟩ := exists_cont_ne T.2 (trFill S).2
    (exists_cell_ne (shp := id) (n := m + 1) Function.injective_id
      (U := ⟨partitionShape lam, T⟩) (V := ⟨(partitionShape mu).transpose, trFill S⟩)
      fun he => hshape (congrArg Sigma.fst he))
  have hu : IsUnit (qz q (cont (T.1 k).1) - qz q (cont ((trFill S).1 k).1)) := by
    rw [qz_sub]; exact (isUnit_qpow2 q _).mul (h.isUnit hk0 hkn)
  rw [cont_trFill] at hu
  have h1 : jm (q : R) ((q⁻¹ : Rˣ) : R) m k * x = ((q : R) * qz q (cont (T.1 k).1)) • x := by
    refine (splitting h).injective (funext fun nu => LinearMap.ext fun g => funext fun S' => ?_)
    rw [map_mul, map_smul, hx, Pi.mul_apply, Module.End.mul_apply, Pi.smul_apply,
      LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, splitting_apply, rep_jm h _ k k.isLt]
    by_cases hn : nu = lam
    · subst hn
      rw [Pi.single_eq_same, elem_apply]
      by_cases hS : S' = T
      · subst hS; rfl
      · rw [Pi.single_eq_of_ne hS, mul_zero, mul_zero]
    · rw [Pi.single_eq_of_ne hn]; simp
  have h2 := congrArg (fun y => rep h (partitionShape mu) (hash q m y) f S) h1
  simp only [map_mul, map_smul, Module.End.mul_apply, LinearMap.smul_apply, Pi.smul_apply,
    smul_eq_mul] at h2
  rw [rep_hash_jm] at h2
  have h3 : ((q : R) * (qz q (cont (T.1 k).1) - qz q (-cont (S.1 k).1)))
      * rep h (partitionShape mu) (hash q m x) f S = 0 := by
    linear_combination -h2
  exact (q.isUnit.mul hu).mul_right_eq_zero.1 h3

theorem rep_hash_blockIdem_of_ne {lam mu : Nat.Partition (m + 1)} (hne : mu ≠ conj lam) :
    rep h (partitionShape mu) (hash q m (blockIdem h lam)) = 0 := by
  choose x hx using exists_proj h
  have e : blockIdem h lam = ∑ T, x ⟨lam, T⟩ := by
    refine (splitting h).injective ?_
    rw [splitting_blockIdem, map_sum, Finset.sum_congr rfl fun T _ => hx ⟨lam, T⟩]
    refine funext fun nu => ?_
    rw [Finset.sum_apply]
    by_cases hn : nu = lam
    · subst hn
      simp only [Pi.single_eq_same]
      refine LinearMap.ext fun f => funext fun S => ?_
      rw [LinearMap.sum_apply, Finset.sum_apply, Finset.sum_eq_single S]
      · simp
      · intro T _ hT; rw [elem_apply, Pi.single_eq_of_ne hT.symm]
      · exact fun hS => absurd (Finset.mem_univ S) hS
    · simp only [Pi.single_eq_of_ne hn, Finset.sum_const_zero]
  rw [e, map_sum, map_sum]
  exact Finset.sum_eq_zero fun T _ => rep_hash_proj h hne T (hx ⟨lam, T⟩)

/-- **`#(e_λ) = e_{λ'}`.** -/
theorem hash_blockIdem (lam : Nat.Partition (m + 1)) :
    hash q m (blockIdem h lam) = blockIdem h (conj lam) := by
  refine ext_rep h fun mu => ?_
  rw [rep_blockIdem]
  split_ifs with hm
  · subst hm
    have e := congrArg (fun y => rep h (partitionShape (conj lam)) (hash q m y)) (sum_blockIdem h)
    simp only [map_sum, map_one] at e
    rwa [Finset.sum_eq_single lam (fun nu _ hn => rep_hash_blockIdem_of_ne h fun he => hn (by
      rw [← conj_conj nu, ← he, conj_conj])) fun hS => absurd (Finset.mem_univ lam) hS] at e
  · exact rep_hash_blockIdem_of_ne h hm

/-! ## The centre -/

omit h in
instance (lam : Nat.Partition (m + 1)) :
    Nonempty (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) :=
  (inferInstance : Nonempty (QOU.Mathlib.StandardYoungTableau (partitionShape lam))).map
    (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam))

omit h in
/-- An operator commuting with all operators on functions on a non-empty finite set is a scalar. -/
theorem exists_eq_smul_one {ι : Type*} [DecidableEq ι] [Nonempty ι] (φ : Module.End R (ι → R))
    (hφ : ∀ ψ : Module.End R (ι → R), φ * ψ = ψ * φ) : ∃ c : R, φ = c • 1 := by
  obtain ⟨t⟩ := ‹Nonempty ι›
  refine ⟨φ (Pi.single t 1) t, LinearMap.ext fun v => ?_⟩
  -- `ψ g = g(t) v`
  have := congrArg (fun A => A (Pi.single t 1)) (hφ ((LinearMap.proj t).smulRight v))
  simpa using this

/-- The block idempotents as elements of the centre. -/
noncomputable def centreIdem (lam : Nat.Partition (m + 1)) :
    Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :=
  ⟨blockIdem h lam, blockIdem_mem_center h lam⟩

theorem rep_sum_smul (c : Nat.Partition (m + 1) → R) (mu : Nat.Partition (m + 1)) :
    rep h (partitionShape mu) (∑ lam, c lam • blockIdem h lam) = c mu • 1 := by
  rw [map_sum, Finset.sum_eq_single mu]
  · rw [map_smul, rep_blockIdem, if_pos rfl]
  · intro lam _ hl; rw [map_smul, rep_blockIdem, if_neg hl.symm, smul_zero]
  · exact fun hS => absurd (Finset.mem_univ mu) hS

/-- **The block idempotents are a basis of the centre.** -/
noncomputable def blockBasis : Module.Basis (Nat.Partition (m + 1)) R
    (Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m)) :=
  Module.Basis.mk (v := centreIdem h)
    (by
      rw [Fintype.linearIndependent_iff]
      intro c hc mu
      have h1 : ∑ lam, c lam • blockIdem h lam = 0 := by
        simpa [centreIdem] using congrArg Subtype.val hc
      have h2 := rep_sum_smul h c mu
      rw [h1, map_zero] at h2
      obtain ⟨T⟩ : Nonempty (SeminormalGeneral.SYT (partitionShape mu) (m + 1)) := inferInstance
      have := congrFun (congrArg (fun A => A (Pi.single T 1)) h2) T
      simpa using this.symm)
    (by
      rintro ⟨x, hx⟩ -
      rw [Subalgebra.mem_center_iff] at hx
      have h1 : ∀ mu : Nat.Partition (m + 1), ∃ c : R, rep h (partitionShape mu) x = c • 1 := by
        intro mu
        refine exists_eq_smul_one _ fun ψ => ?_
        obtain ⟨y, hy⟩ := (splitting h).surjective (Pi.single mu ψ)
        have hy' : rep h (partitionShape mu) y = ψ := by
          rw [← splitting_apply, hy, Pi.single_eq_same]
        rw [← hy', ← map_mul, ← map_mul, hx y]
      choose c hc using h1
      have h2 : x = ∑ lam, c lam • blockIdem h lam :=
        ext_rep h fun mu => by rw [hc, rep_sum_smul]
      have h3 : (⟨x, Subalgebra.mem_center_iff.2 hx⟩ :
          Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m))
          = ∑ lam, c lam • centreIdem h lam :=
        Subtype.ext (by simpa [centreIdem] using h2)
      rw [h3]
      exact Submodule.sum_mem _ fun lam _ => Submodule.smul_mem _ _
        (Submodule.subset_span ⟨lam, rfl⟩))

@[simp] theorem blockBasis_apply (lam : Nat.Partition (m + 1)) :
    blockBasis h lam = centreIdem h lam := Module.Basis.mk_apply _ _ _

omit h in
/-- `#` on the centre. -/
noncomputable def hashCentre (q : Rˣ) (m : ℕ) :
    Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) →ₐ[R]
      Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :=
  ((hash q m).comp (Subalgebra.val _)).codRestrict _ fun x => by
    rw [Subalgebra.mem_center_iff]
    intro b
    have := (Subalgebra.mem_center_iff.1 x.2) (hash q m b)
    have := congrArg (hash q m) this
    rwa [map_mul, map_mul, hash_hash] at this

omit h in
@[simp] theorem coe_hashCentre (x : Subalgebra.center R (Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m)) :
    (hashCentre q m x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) = hash q m x := rfl

theorem hashCentre_centreIdem (lam : Nat.Partition (m + 1)) :
    hashCentre q m (centreIdem h lam) = centreIdem h (conj lam) :=
  Subtype.ext (hash_blockIdem h lam)

end Blocks

end QOU.SchurWeyl.HashBlock
