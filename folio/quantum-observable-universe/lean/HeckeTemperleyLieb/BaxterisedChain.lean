import HeckeTemperleyLieb.BaxterisedHamiltonian
import MathlibExt.PiTensorMonomialBasis
import Mathlib.LinearAlgebra.Contraction
import Mathlib.LinearAlgebra.PiTensorProduct
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Order

/-!
# Commuting transfer matrices on the chain `V^{⊗n}`

`V` is a module with a finite basis over a commutative ring `k`, `s` an operator on `V ⊗ V` with
`s² = hs + 1` and `s₁₂ s₂₃ s₁₂ = s₂₃ s₁₂ s₂₃` on `V ⊗ V ⊗ V`. The general results of
`BaxterisedTransfer` and `BaxterisedHamiltonian` are applied to `E = End V`, its trace, and the
swap of `V ⊗ V`.

* `isFlip_flipElt`, `isNormalised_flipElt`: the swap is a flip element with partial trace `1`.
* `chain_commute`: `t(u) t(v) = t(v) t(u)` on `V^{⊗n}`, for all units `u, v` and all `n`.
* `chain_first_order`: `t(1 + ε) = hⁿ S + ε hⁿ⁻¹ S ∑ᵢ (sᵢ + sᵢ⁻¹)`, `i` over the periodic chain.
* `chainShift_tprod`: `S` is the cyclic shift `v₀ ⊗ ⋯ ⊗ vₙ₋₁ ↦ vₙ₋₁ ⊗ v₀ ⊗ ⋯ ⊗ vₙ₋₂`.
* `chain_hamiltonian_commute`: `∑ᵢ (sᵢ + sᵢ⁻¹)` commutes with `t(u)` up to `hⁿ⁻¹`, and exactly
  when `h` is not a zero divisor.
* `baxterised_hecke_chain`: the statements above in one theorem.
* `jimboOp_isHeckeOp`: Jimbo's operator for `V` of any finite rank satisfies the hypotheses.
-/

set_option autoImplicit false

open scoped TensorProduct

namespace QOU.BaxterisedTransfer

variable {k V ι : Type*} [CommRing k] [AddCommGroup V] [Module k V] [Fintype ι]

/-! ## Operators on `V ⊗ V` as elements of `End V ⊗ End V` -/

section Two

variable (b : Module.Basis ι k V)

include b in
theorem endTensorEnd_bijective :
    Function.Bijective
      (Module.endTensorEndAlgHom (R := k) (S := k) (A := k) (M := V) (N := V)) := by
  haveI := Module.Free.of_basis b
  haveI := Module.Finite.of_basis b
  have e : ∀ x, Module.endTensorEndAlgHom (R := k) (S := k) (A := k) (M := V) (N := V) x
      = homTensorHomEquiv k V V V V x := fun x => by
    induction x with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul f g => rw [homTensorHomEquiv_apply]; rfl
  have : ⇑(Module.endTensorEndAlgHom (R := k) (S := k) (A := k) (M := V) (N := V))
      = homTensorHomEquiv k V V V V := funext e
  rw [this]
  exact (homTensorHomEquiv k V V V V).bijective

/-- `End V ⊗ End V ≃ End (V ⊗ V)` for a module with a finite basis. -/
noncomputable def opEquiv :
    Module.End k V ⊗[k] Module.End k V ≃ₐ[k] Module.End k (V ⊗[k] V) :=
  AlgEquiv.ofBijective _ (endTensorEnd_bijective b)

@[simp] theorem opEquiv_tmul (f g : Module.End k V) :
    opEquiv b (f ⊗ₜ g) = TensorProduct.map f g := rfl

theorem opEquiv_one : opEquiv b 1 = 1 := by
  change TensorProduct.map (1 : Module.End k V) (1 : Module.End k V) = 1
  exact TensorProduct.map_one

/-- The element of `End V ⊗ End V` of the swap `v ⊗ w ↦ w ⊗ v`. -/
noncomputable def flipElt : Module.End k V ⊗[k] Module.End k V :=
  (opEquiv b).symm (TensorProduct.comm k V V).toLinearMap

theorem isFlip_flipElt : IsFlip (flipElt b) where
  sq := by
    apply (opEquiv b).injective
    rw [map_mul, opEquiv_one, flipElt, AlgEquiv.apply_symm_apply]
    ext v w; simp
  flip f g := by
    apply (opEquiv b).injective
    rw [map_mul, map_mul, flipElt, AlgEquiv.apply_symm_apply, opEquiv_tmul, opEquiv_tmul]
    ext v w; simp

/-- The elementary operator `v ↦ (coordinate j of v) • bᵢ`. -/
noncomputable def elem (i j : ι) : Module.End k V := (b.coord j).smulRight (b i)

theorem flipElt_eq [DecidableEq ι] : flipElt b = ∑ i, ∑ j, elem b i j ⊗ₜ[k] elem b j i := by
  apply (opEquiv b).injective
  rw [flipElt, AlgEquiv.apply_symm_apply]
  refine (b.tensorProduct b).ext fun ⟨x, y⟩ => ?_
  simp [elem, Module.Basis.tensorProduct_apply, map_sum, LinearMap.sum_apply, Finsupp.single_apply,
    TensorProduct.ite_tmul, TensorProduct.tmul_ite]

/-- The partial trace of the swap is the identity. -/
theorem isNormalised_flipElt [DecidableEq ι] : IsNormalised (flipElt b) (LinearMap.trace k V) := by
  haveI := Module.Free.of_basis b
  haveI := Module.Finite.of_basis b
  unfold IsNormalised
  rw [flipElt_eq]
  have tr : ∀ i j, LinearMap.trace k V (elem b i j) = if i = j then 1 else 0 := fun i j => by
    rw [elem, LinearMap.trace_smulRight]; simp [Finsupp.single_apply]
  simp only [map_sum, ptr_tmul, tr, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq,
    Finset.mem_univ, if_true]
  refine b.ext fun x => ?_
  simp [elem, LinearMap.sum_apply, Finsupp.single_apply]

end Two

/-! ## Hecke braid operators -/

/-- `s` acting on the first two factors of `V ⊗ (V ⊗ V)`. -/
noncomputable def op₁₂ (s : Module.End k (V ⊗[k] V)) : Module.End k (V ⊗[k] (V ⊗[k] V)) :=
  (TensorProduct.assoc k V V V).toLinearMap ∘ₗ LinearMap.rTensor V s
    ∘ₗ (TensorProduct.assoc k V V V).symm.toLinearMap

/-- `s` acting on the last two factors of `V ⊗ (V ⊗ V)`. -/
noncomputable def op₂₃ (s : Module.End k (V ⊗[k] V)) : Module.End k (V ⊗[k] (V ⊗[k] V)) :=
  LinearMap.lTensor V s

/-- `s` satisfies `s² = hs + 1` and the braid relation on `V ⊗ V ⊗ V`. -/
structure IsHeckeOp (h : k) (s : Module.End k (V ⊗[k] V)) : Prop where
  quad : s * s = h • s + 1
  braid : op₁₂ s * op₂₃ s * op₁₂ s = op₂₃ s * op₁₂ s * op₂₃ s

section Braid

variable (b : Module.Basis ι k V)

theorem triple_injective : Function.Injective
    ((Module.endTensorEndAlgHom (R := k) (S := k) (A := k) (M := V) (N := V ⊗[k] V)).comp
      (Algebra.TensorProduct.map (AlgHom.id k (Module.End k V)) (opEquiv b).toAlgHom)) := by
  haveI := Module.Free.of_basis b
  haveI := Module.Finite.of_basis b
  have e : ∀ x, Module.endTensorEndAlgHom (R := k) (S := k) (A := k) (M := V) (N := V ⊗[k] V) x
      = homTensorHomEquiv k V (V ⊗[k] V) V (V ⊗[k] V) x := fun x => by
    induction x with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul f g => rw [homTensorHomEquiv_apply]; rfl
  have h1 : Function.Injective
      (Module.endTensorEndAlgHom (R := k) (S := k) (A := k) (M := V) (N := V ⊗[k] V)) := by
    intro x y hxy
    rw [e, e] at hxy
    exact (homTensorHomEquiv k V (V ⊗[k] V) V (V ⊗[k] V)).injective hxy
  have h2 : Function.Injective
      (Algebra.TensorProduct.map (AlgHom.id k (Module.End k V)) (opEquiv b).toAlgHom) :=
    (Algebra.TensorProduct.congr AlgEquiv.refl (opEquiv b)).injective
  exact h1.comp h2

theorem isHeckeBraid_of_op {h : k} {s : Module.End k (V ⊗[k] V)} (hs : IsHeckeOp h s) :
    IsHeckeBraid h ((opEquiv b).symm s) where
  quad := by
    apply (opEquiv b).injective
    rw [map_mul, map_add, map_smul, opEquiv_one, AlgEquiv.apply_symm_apply, hs.quad]
  braid := by
    apply triple_injective b
    set Φ := (Module.endTensorEndAlgHom (R := k) (S := k) (A := k) (M := V) (N := V ⊗[k] V)).comp
      (Algebra.TensorProduct.map (AlgHom.id k (Module.End k V)) (opEquiv b).toAlgHom) with hΦ
    have e12 : ∀ x, Φ (two leg₁ leg₂ x) = op₁₂ (opEquiv b x) := fun x => by
      induction x with
      | zero => simp [op₁₂]
      | add x y hx hy =>
        simp only [map_add, hx, hy, op₁₂, LinearMap.rTensor_add, LinearMap.add_comp,
          LinearMap.comp_add]
      | tmul f g =>
        have t : two leg₁ leg₂ (f ⊗ₜ[k] g) = leg₁ f * leg₂ g := rfl
        rw [t]
        ext u v w
        simp [hΦ, leg₁, leg₂, op₁₂]
        rfl
    have e23 : ∀ x, Φ (two leg₂ leg₃ x) = op₂₃ (opEquiv b x) := fun x => by
      induction x with
      | zero => simp [op₂₃]
      | add x y hx hy => simp only [map_add, hx, hy, op₂₃, LinearMap.lTensor_add]
      | tmul f g =>
        have t : two leg₂ leg₃ (f ⊗ₜ[k] g) = leg₂ f * leg₃ g := rfl
        rw [t]
        ext u v w
        simp [hΦ, leg₂, leg₃, op₂₃]
        rfl
    simp only [map_mul, e12, e23, AlgEquiv.apply_symm_apply]
    exact hs.braid

end Braid

/-! ## The sites of the chain -/

theorem tprod_update_apply {n : ℕ} (i : Fin n) (x : Module.End k V) (v : Fin n → V) :
    (fun j => Function.update (fun _ => (1 : Module.End k V)) i x j (v j))
      = Function.update v i (x (v i)) := by
  funext j
  rcases eq_or_ne j i with rfl | hj
  · simp
  · simp [hj]

/-- `x ↦ 1 ⊗ ⋯ ⊗ x ⊗ ⋯ ⊗ 1`, as a linear map. -/
noncomputable def siteLin (n : ℕ) (i : Fin n) :
    Module.End k V →ₗ[k] Module.End k (⨂[k] _ : Fin n, V) where
  toFun x := PiTensorProduct.map (Function.update (fun _ => (1 : Module.End k V)) i x)
  map_add' x y := by
    apply PiTensorProduct.ext
    ext v
    simp only [LinearMap.compMultilinearMap_apply, LinearMap.add_apply, PiTensorProduct.map_tprod,
      tprod_update_apply, MultilinearMap.map_update_add]
  map_smul' r x := by
    apply PiTensorProduct.ext
    ext v
    simp only [LinearMap.compMultilinearMap_apply, LinearMap.smul_apply, PiTensorProduct.map_tprod,
      tprod_update_apply, MultilinearMap.map_update_smul, RingHom.id_apply]

/-- `x` acting on the `i`-th factor of `V^{⊗n}`. -/
noncomputable def site (n : ℕ) (i : Fin n) :
    Module.End k V →ₐ[k] Module.End k (⨂[k] _ : Fin n, V) :=
  AlgHom.ofLinearMap (siteLin n i)
    (by
      change PiTensorProduct.map (Function.update (fun _ => (1 : Module.End k V)) i 1) = 1
      rw [Function.update_eq_self_iff.2 rfl]
      exact PiTensorProduct.map_one)
    (fun x y => by
      change PiTensorProduct.map _ = PiTensorProduct.map _ * PiTensorProduct.map _
      rw [← PiTensorProduct.map_mul]
      congr 1
      funext j
      rcases eq_or_ne j i with rfl | hj
      · simp
      · simp [hj])

theorem site_tprod (n : ℕ) (i : Fin n) (x : Module.End k V) (v : Fin n → V) :
    site n i x (PiTensorProduct.tprod k v)
      = PiTensorProduct.tprod k (Function.update v i (x (v i))) := by
  change PiTensorProduct.map (Function.update (fun _ => (1 : Module.End k V)) i x) _ = _
  rw [PiTensorProduct.map_tprod, tprod_update_apply]

theorem site_comm (n : ℕ) {i j : Fin n} (hij : i ≠ j) :
    Comm (site (k := k) (V := V) n i) (site n j) := fun x y => by
  apply PiTensorProduct.ext
  ext v
  simp only [LinearMap.compMultilinearMap_apply, Module.End.mul_apply, site_tprod]
  rw [Function.update_of_ne hij.symm, Function.update_of_ne hij, Function.update_comm hij]

/-- The sites in the order `n - 1, …, 0`. -/
noncomputable def sites (n : ℕ) :
    List (Module.End k V →ₐ[k] Module.End k (⨂[k] _ : Fin n, V)) :=
  (List.finRange n).reverse.map (site n)

theorem sites_pairwise_comm (n : ℕ) : (sites (k := k) (V := V) n).Pairwise Comm := by
  unfold sites
  rw [List.pairwise_map, List.pairwise_reverse]
  exact (List.nodup_finRange n).imp fun {i j} hij => site_comm n (Ne.symm hij)

/-! ## Descending chains -/

section Descending

variable {E C : Type*} [Ring E] [Algebra k E] [Ring C] [Algebra k C]

/-- The list `s (m - 1), …, s 0`. -/
def desc (s : ℕ → E →ₐ[k] C) (m : ℕ) : List (E →ₐ[k] C) := (List.range m).reverse.map s

theorem desc_succ (s : ℕ → E →ₐ[k] C) (m : ℕ) : desc s (m + 1) = s m :: desc s m := by
  simp [desc, List.range_succ]

theorem last_desc (s : ℕ → E →ₐ[k] C) (m : ℕ) : last (s m) (desc s m) = s 0 := by
  induction m with
  | zero => rfl
  | succ m ih => rw [desc_succ]; exact ih

theorem openSum_desc (X : E ⊗[k] E) (s : ℕ → E →ₐ[k] C) (m : ℕ) :
    openSum X (s m) (desc s m) = ∑ j ∈ Finset.range m, two (s j) (s (j + 1)) X := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [desc_succ, Finset.sum_range_succ, ← ih]
    exact add_comm (two (s m) (s (m + 1)) X) (openSum X (s m) (desc s m))

end Descending

/-- The site with number `j` modulo `m + 1`. -/
noncomputable def natSite (m j : ℕ) :
    Module.End k V →ₐ[k] Module.End k (⨂[k] _ : Fin (m + 1), V) :=
  site (m + 1) (Fin.ofNat (m + 1) j)

theorem sites_eq_desc (m : ℕ) :
    sites (k := k) (V := V) (m + 1) = desc (natSite m) (m + 1) := by
  unfold sites desc
  have : List.range (m + 1) = (List.finRange (m + 1)).map Fin.val := by simp
  rw [this, ← List.map_reverse, List.map_map]
  refine List.map_congr_left fun i _ => ?_
  simp [natSite]

/-- The sum of `X` over the neighbours of the periodic chain with `m + 1` sites. -/
noncomputable def ringSum (m : ℕ) (X : Module.End k V ⊗[k] Module.End k V) :
    Module.End k (⨂[k] _ : Fin (m + 1), V) :=
  ∑ i : Fin (m + 1), two (site (m + 1) i) (site (m + 1) (i + 1)) X

theorem periodicSum_sites (m : ℕ) (X : Module.End k V ⊗[k] Module.End k V) :
    periodicSum X (natSite m m) (desc (natSite m) m) = ringSum m X := by
  unfold periodicSum ringSum
  rw [last_desc, openSum_desc, Fin.sum_univ_castSucc,
    Finset.sum_range]
  congr 1
  · refine Finset.sum_congr rfl fun i _ => ?_
    have h1 : Fin.ofNat (m + 1) i = i.castSucc := by ext; simp
    have h2 : Fin.ofNat (m + 1) (i + 1) = i.castSucc + 1 := by
      rw [Fin.coeSucc_eq_succ]; ext; simp
    rw [natSite, natSite, h1, h2]
  · have h1 : Fin.ofNat (m + 1) m = Fin.last m := by ext; simp
    rw [natSite, h1, Fin.last_add_one]
    rfl

theorem periodicSum_sites_succ (m : ℕ) (X : Module.End k V ⊗[k] Module.End k V) :
    periodicSum X (natSite (m + 1) (m + 1)) (natSite (m + 1) m :: desc (natSite (m + 1)) m)
      = ringSum (m + 1) X := by
  rw [← periodicSum_sites, desc_succ]

/-! ## The transfer matrices of the chain -/

section Chain

variable (b : Module.Basis ι k V) (h : k) (s : Module.End k (V ⊗[k] V))

/-- The transfer matrix `t(u) = tr₀ R₀ₙ(u) ⋯ R₀₁(u)` on `V^{⊗n}`, with
`R(u) = P ((u - u⁻¹) s + u⁻¹ h)`. -/
noncomputable def chainTransfer (n : ℕ) (u : kˣ) : Module.End k (⨂[k] _ : Fin n, V) :=
  transfer (flipElt b) ((opEquiv b).symm s) h (LinearMap.trace k V) (sites n)
    (algebraMap k _ (u : k)) (algebraMap k _ ((u⁻¹ : kˣ) : k))

/-- The cyclic shift of the chain. -/
noncomputable def chainShift (n : ℕ) : Module.End k (⨂[k] _ : Fin n, V) :=
  cyc (flipElt b) (LinearMap.trace k V) (sites n)

variable {h s}

theorem cen_algebraMap {C : Type*} [Ring C] [Algebra k C] (r : k) : Cen (algebraMap k C r) :=
  fun x => Algebra.commutes r x

theorem trace_cyclic (x y : Module.End k V) :
    LinearMap.trace k V (x * y) = LinearMap.trace k V (y * x) := LinearMap.trace_mul_comm k x y

/-- **The transfer matrices of the chain commute**, for all lengths and all parameters. -/
theorem chain_commute (hs : IsHeckeOp h s) (n : ℕ) (u v : kˣ) :
    Commute (chainTransfer b h s n u) (chainTransfer b h s n v) :=
  transfer_commute trace_cyclic (isFlip_flipElt b) (isHeckeBraid_of_op b hs)
    (sites_pairwise_comm n) (cen_algebraMap _) (cen_algebraMap _) (cen_algebraMap _)
    (cen_algebraMap _)

/-- The Hamiltonian `∑ᵢ (sᵢ + sᵢ⁻¹)` of the periodic chain with `m + 1` sites. -/
noncomputable def chainHamiltonian (m : ℕ) : Module.End k (⨂[k] _ : Fin (m + 1), V) :=
  ringSum m ((opEquiv b).symm (s + (s - h • 1)))

theorem density_symm : density ((opEquiv b).symm s) h = (opEquiv b).symm (s + (s - h • 1)) := by
  apply (opEquiv b).injective
  rw [AlgEquiv.apply_symm_apply, density, map_add, map_sub, map_smul, opEquiv_one,
    AlgEquiv.apply_symm_apply]

/-- **First order at `u = 1`.** For `ε² = 0`, `u = 1 + ε` (so `u⁻¹ = 1 - ε`) and `n = m + 2`
sites, `t(u) = hⁿ S + ε hⁿ⁻¹ S ∑ᵢ (sᵢ + sᵢ⁻¹)`. -/
theorem chain_first_order [DecidableEq ι] (m : ℕ) {ε : k} (hε : ε * ε = 0) (u : kˣ)
    (hu : (u : k) = 1 + ε) :
    chainTransfer b h s (m + 2) u
      = h ^ (m + 2) • chainShift b (m + 2)
        + (ε * h ^ (m + 1)) • (chainShift b (m + 2)
          * chainHamiltonian (h := h) (s := s) b (m + 1)) := by
  have hu' : ((u⁻¹ : kˣ) : k) = 1 - ε := by
    apply Units.inv_eq_of_mul_eq_one_right
    rw [hu]; ring_nf; rw [sq, hε, sub_zero]
  have hl := sites_pairwise_comm (k := k) (V := V) (m + 2)
  unfold chainTransfer chainShift chainHamiltonian
  rw [sites_eq_desc (m + 1), desc_succ, desc_succ] at hl ⊢
  rw [hu, hu', map_add, map_sub, map_one]
  rw [transfer_first_order (isFlip_flipElt b) (isNormalised_flipElt b) (cen_algebraMap ε)
    (by rw [← map_mul, hε, map_zero]) hl, periodicSum_sites_succ, density_symm]
  have hlen : (desc (natSite (k := k) (V := V) (m + 1)) m).length
      = m := by simp [desc]
  rw [hlen, ← Algebra.smul_def, smul_smul, mul_comm ε]

/-- **The Hamiltonian commutes with the transfer matrices**, up to the factor `hⁿ⁻¹`. -/
theorem chain_hamiltonian_commute [DecidableEq ι] (hs : IsHeckeOp h s) (m : ℕ) (u : kˣ) :
    h ^ (m + 1) • (chainHamiltonian (h := h) (s := s) b (m + 1) * chainTransfer b h s (m + 2) u)
      = h ^ (m + 1) • (chainTransfer b h s (m + 2) u
        * chainHamiltonian (h := h) (s := s) b (m + 1)) := by
  have hl := sites_pairwise_comm (k := k) (V := V) (m + 2)
  unfold chainTransfer chainHamiltonian
  rw [sites_eq_desc (m + 1), desc_succ, desc_succ] at hl ⊢
  have := hamiltonian_commute trace_cyclic (isFlip_flipElt b) (isHeckeBraid_of_op b hs)
    (isNormalised_flipElt b) hl (cen_algebraMap (u : k)) (cen_algebraMap ((u⁻¹ : kˣ) : k))
  have hlen : (desc (natSite (k := k) (V := V) (m + 1)) m).length
      = m := by simp [desc]
  rwa [hlen, periodicSum_sites_succ, density_symm] at this

/-- The shift commutes with the transfer matrices. -/
theorem chain_shift_commute (hs : IsHeckeOp h s) (n : ℕ) (u : kˣ) :
    Commute (chainTransfer b h s n u) (chainShift b n) :=
  transfer_commute_cyc trace_cyclic (isFlip_flipElt b) (isHeckeBraid_of_op b hs)
    (sites_pairwise_comm n) (cen_algebraMap _) (cen_algebraMap _)

/-- When `h` is not a zero divisor of `k`, the Hamiltonian commutes with every transfer matrix. -/
theorem chain_hamiltonian_commute_of_regular [DecidableEq ι] (hs : IsHeckeOp h s)
    (hh : IsSMulRegular k h) (m : ℕ) (u : kˣ) :
    Commute (chainHamiltonian (h := h) (s := s) b (m + 1)) (chainTransfer b h s (m + 2) u) := by
  have reg : IsSMulRegular (⨂[k] _ : Fin (m + 2), V) (h ^ (m + 1)) := by
    let c := (PiTensorProduct.congr fun _ : Fin (m + 2) => b.equivFun).trans
      PiTensorMonomialBasis.monoEquiv
    refine IsSMulRegular.pow (m + 1) fun x y hxy => ?_
    apply c.injective
    funext i
    have := congrFun (congrArg c hxy) i
    simp only [map_smul, Pi.smul_apply] at this
    exact hh this
  refine LinearMap.ext fun x => reg ?_
  exact LinearMap.congr_fun (chain_hamiltonian_commute b hs m u) x

/-- The swap acts on sites `i ≠ j` by exchanging the two vectors. -/
theorem two_site_flip_tprod [DecidableEq ι] {n : ℕ} {i j : Fin n} (hij : i ≠ j) (v : Fin n → V) :
    two (site n i) (site n j) (flipElt b) (PiTensorProduct.tprod k v)
      = PiTensorProduct.tprod k (v ∘ Equiv.swap i j) := by
  have hsum : ∀ w : V, w = ∑ a, b.coord a w • b a := fun w => (b.sum_repr w).symm
  have e : v ∘ Equiv.swap i j = Function.update (Function.update v j (v i)) i (v j) := by
    funext l
    rcases eq_or_ne l i with rfl | hi
    · simp
    · rcases eq_or_ne l j with rfl | hj
      · simp [hi]
      · simp [hi, hj, Equiv.swap_apply_of_ne_of_ne hi hj]
  rw [e]
  conv_rhs => rw [hsum (v j), MultilinearMap.map_update_sum]
  rw [flipElt_eq, map_sum, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [MultilinearMap.map_update_smul, Function.update_comm hij.symm, hsum (v i),
    MultilinearMap.map_update_sum, Finset.smul_sum, map_sum, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [two_tmul, Module.End.mul_apply, site_tprod, site_tprod, Function.update_of_ne hij]
  simp only [elem, LinearMap.smulRight_apply]
  rw [MultilinearMap.map_update_smul, Function.update_comm hij.symm,
    MultilinearMap.map_update_smul, MultilinearMap.map_update_smul, smul_smul, smul_smul,
    mul_comm]

/-- The permutation produced by the first `j` flips. -/
def shiftAux (m : ℕ) : ℕ → Fin (m + 1) → Fin (m + 1)
  | 0 => id
  | j + 1 => shiftAux m j ∘ Equiv.swap (Fin.last m) (Fin.ofNat (m + 1) j)

theorem shiftAux_eq (m j : ℕ) (hj : j ≤ m) (x : Fin (m + 1)) :
    (shiftAux m j x : ℕ) = if (x : ℕ) = m then (if j = 0 then m else j - 1)
      else if (x : ℕ) < j then (if (x : ℕ) = 0 then m else x - 1) else x := by
  induction j generalizing x with
  | zero =>
    change (x : ℕ) = _
    split_ifs <;> omega
  | succ j ih =>
    have hjv : ((Fin.ofNat (m + 1) j : Fin (m + 1)) : ℕ) = j := by
      simp only [Fin.ofNat]; exact Nat.mod_eq_of_lt (by omega)
    have hx := x.2
    change (shiftAux m j (Equiv.swap (Fin.last m) (Fin.ofNat (m + 1) j) x) : ℕ) = _
    rw [ih (by omega)]
    by_cases h1 : x = Fin.last m
    · subst h1
      rw [Equiv.swap_apply_left, hjv, if_neg (by omega), if_neg (lt_irrefl j),
        if_pos (Fin.val_last m), if_neg (Nat.succ_ne_zero j), Nat.add_sub_cancel]
    · have h1' : (x : ℕ) ≠ m := fun h => h1 (Fin.ext h)
      by_cases h2 : x = Fin.ofNat (m + 1) j
      · have h2' : (x : ℕ) = j := by rw [h2, hjv]
        rw [h2, Equiv.swap_apply_right, ← h2, Fin.val_last, h2']
        split_ifs <;> omega
      · have h2' : (x : ℕ) ≠ j := fun h => h2 (Fin.ext (h.trans hjv.symm))
        rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
        split_ifs <;> omega

/-- **The shift is the cyclic shift**: `S (v₀ ⊗ ⋯ ⊗ vₙ₋₁) = vₙ₋₁ ⊗ v₀ ⊗ ⋯ ⊗ vₙ₋₂`. -/
theorem chainShift_tprod [DecidableEq ι] (m : ℕ) (v : Fin (m + 1) → V) :
    chainShift b (m + 1) (PiTensorProduct.tprod k v)
      = PiTensorProduct.tprod k fun i => v (i - 1) := by
  have hl := sites_pairwise_comm (k := k) (V := V) (m + 1)
  unfold chainShift
  rw [sites_eq_desc, desc_succ] at hl ⊢
  rw [cyc_eq (isFlip_flipElt b) (isNormalised_flipElt b) (List.pairwise_cons.1 hl).1]
  have hlast : natSite (k := k) (V := V) m m = site (m + 1) (Fin.last m) := by
    unfold natSite; congr 1; ext; simp
  have key : ∀ j ≤ m, flips (flipElt b) (natSite m m) (desc (natSite m) j)
      (PiTensorProduct.tprod k v) = PiTensorProduct.tprod k (v ∘ shiftAux m j) := by
    intro j hj
    induction j with
    | zero => rfl
    | succ j ih =>
      have hne : Fin.last m ≠ Fin.ofNat (m + 1) j := by
        intro h
        have := congrArg Fin.val h
        simp only [Fin.val_last, Fin.ofNat] at this
        rw [Nat.mod_eq_of_lt (by omega)] at this
        omega
      have e : flips (flipElt b) (natSite (k := k) (V := V) m m) (desc (natSite m) (j + 1))
          = two (natSite m m) (natSite m j) (flipElt b)
            * flips (flipElt b) (natSite m m) (desc (natSite m) j) := by
        rw [desc_succ]; simp only [flips, List.map_cons, List.prod_cons]
      rw [e, Module.End.mul_apply, ih (by omega), hlast]
      exact two_site_flip_tprod b hne _
  rw [key m le_rfl]
  congr 1
  funext i
  refine congrArg v (Fin.ext ?_)
  rw [shiftAux_eq m m le_rfl]
  have hi := i.2
  by_cases h0 : i = 0
  · have h0' : (i : ℕ) = 0 := by rw [h0]; rfl
    have : (i - 1 : Fin (m + 1)) = Fin.last m := by
      rw [h0, ← Fin.last_add_one, add_sub_cancel_right]
    rw [this, Fin.val_last]
    split_ifs <;> omega
  · have h0' : (i : ℕ) ≠ 0 := fun h => h0 (Fin.ext h)
    rw [Fin.val_sub_one_of_ne_zero h0]
    split_ifs <;> omega

/-- **The Baxterised Yang–Baxter equation and the chain it gives.** `σ₀, σ₁` in any algebra `A`
and `s` on `V ⊗ V` satisfy the Hecke quadratic and the braid relation over a commutative ring.
(1) `R₀(u) R₁(uv) R₀(v) = R₁(v) R₀(uv) R₁(u)`. (2) `t(u)` and `t(v)` commute on `V^{⊗n}` for all
`n` and all units. (3) To first order at `u = 1`, `t` is `hⁿ S` times `1 + ε h⁻¹ ∑ᵢ (sᵢ + sᵢ⁻¹)`,
written without the division. (4) `S` is the cyclic shift. (5) `∑ᵢ (sᵢ + sᵢ⁻¹)` commutes with every
`t(u)` when `h` is not a zero divisor. -/
theorem baxterised_hecke_chain [DecidableEq ι] {A : Type*} [Ring A] [Algebra k A] {σ₀ σ₁ : A}
    (h0 : σ₀ * σ₀ = h • σ₀ + 1) (h1 : σ₁ * σ₁ = h • σ₁ + 1) (hb : σ₀ * σ₁ * σ₀ = σ₁ * σ₀ * σ₁)
    (hs : IsHeckeOp h s) :
    (∀ u v : kˣ,
      (((u : k) - (u⁻¹ : kˣ)) • σ₀ + (h * (u⁻¹ : kˣ)) • (1 : A))
          * ((((u * v : kˣ) : k) - ((u * v)⁻¹ : kˣ)) • σ₁ + (h * ((u * v)⁻¹ : kˣ)) • (1 : A))
          * (((v : k) - (v⁻¹ : kˣ)) • σ₀ + (h * (v⁻¹ : kˣ)) • (1 : A))
        = (((v : k) - (v⁻¹ : kˣ)) • σ₁ + (h * (v⁻¹ : kˣ)) • (1 : A))
          * ((((u * v : kˣ) : k) - ((u * v)⁻¹ : kˣ)) • σ₀ + (h * ((u * v)⁻¹ : kˣ)) • (1 : A))
          * (((u : k) - (u⁻¹ : kˣ)) • σ₁ + (h * (u⁻¹ : kˣ)) • (1 : A))) ∧
    (∀ (n : ℕ) (u v : kˣ), Commute (chainTransfer b h s n u) (chainTransfer b h s n v)) ∧
    (∀ (m : ℕ) (ε : k) (u : kˣ), ε * ε = 0 → (u : k) = 1 + ε →
      chainTransfer b h s (m + 2) u = h ^ (m + 2) • chainShift b (m + 2)
        + (ε * h ^ (m + 1)) • (chainShift b (m + 2)
          * chainHamiltonian (h := h) (s := s) b (m + 1))) ∧
    (∀ (m : ℕ) (v : Fin (m + 1) → V), chainShift b (m + 1) (PiTensorProduct.tprod k v)
      = PiTensorProduct.tprod k fun i => v (i - 1)) ∧
    (IsSMulRegular k h → ∀ (m : ℕ) (u : kˣ),
      Commute (chainHamiltonian (h := h) (s := s) b (m + 1)) (chainTransfer b h s (m + 2) u)) :=
  ⟨fun u v => baxter_units u v h0 h1 hb, chain_commute b hs,
    fun m _ u hε hu => chain_first_order b m hε u hu, chainShift_tprod b,
    fun hh => chain_hamiltonian_commute_of_regular b hs hh⟩

end Chain

/-! ## Jimbo's operator -/

section Jimbo

variable [LinearOrder ι] (b : Module.Basis ι k V)

/-- Jimbo's operator: `x ⊗ x ↦ q x ⊗ x`, and `x ⊗ y ↦ y ⊗ x + (q - q⁻¹) x ⊗ y` for `x < y`,
`x ⊗ y ↦ y ⊗ x` for `y < x`, on basis vectors. -/
noncomputable def jimboOp (q : kˣ) : Module.End k (V ⊗[k] V) :=
  (b.tensorProduct b).constr k fun p =>
    if p.1 = p.2 then (q : k) • (b p.1 ⊗ₜ[k] b p.2)
    else b p.2 ⊗ₜ[k] b p.1 + if p.1 < p.2 then ((q : k) - (q⁻¹ : kˣ)) • (b p.1 ⊗ₜ[k] b p.2) else 0

omit [Fintype ι] in
theorem jimboOp_apply (q : kˣ) (x y : ι) : jimboOp b q (b x ⊗ₜ b y)
    = if x = y then (q : k) • (b x ⊗ₜ[k] b y)
      else b y ⊗ₜ[k] b x + if x < y then ((q : k) - (q⁻¹ : kˣ)) • (b x ⊗ₜ[k] b y) else 0 := by
  have := (b.tensorProduct b).constr_basis k (fun p : ι × ι =>
    if p.1 = p.2 then (q : k) • (b p.1 ⊗ₜ[k] b p.2)
    else b p.2 ⊗ₜ[k] b p.1 + if p.1 < p.2 then ((q : k) - (q⁻¹ : kˣ)) • (b p.1 ⊗ₜ[k] b p.2) else 0)
    (x, y)
  rwa [Module.Basis.tensorProduct_apply] at this

theorem op₁₂_tmul (s : Module.End k (V ⊗[k] V)) (x y z : V) :
    op₁₂ s (x ⊗ₜ (y ⊗ₜ z)) = TensorProduct.assoc k V V V (s (x ⊗ₜ y) ⊗ₜ z) := rfl

theorem op₂₃_tmul (s : Module.End k (V ⊗[k] V)) (x y z : V) :
    op₂₃ s (x ⊗ₜ (y ⊗ₜ z)) = x ⊗ₜ s (y ⊗ₜ z) := rfl

omit [Fintype ι] in
/-- **Jimbo's operator satisfies the hypotheses** with `h = q - q⁻¹`, for every unit `q` of a
commutative ring and every finite rank. -/
theorem jimboOp_isHeckeOp (q : kˣ) : IsHeckeOp ((q : k) - (q⁻¹ : kˣ)) (jimboOp b q) where
  quad := by
    have hq : (q : k) * (q⁻¹ : kˣ) = 1 := q.mul_inv
    refine (b.tensorProduct b).ext fun ⟨x, y⟩ => ?_
    rw [Module.Basis.tensorProduct_apply, Module.End.mul_apply]
    rcases lt_trichotomy x y with hxy | rfl | hxy
    · simp only [jimboOp_apply, hxy, hxy.ne, hxy.ne', hxy.not_gt, if_true, if_false, map_add,
        map_smul, LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply, add_zero]
      module
    · simp only [jimboOp_apply, if_true, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
        Module.End.one_apply]
      match_scalars
      linear_combination hq
    · simp only [jimboOp_apply, hxy, hxy.ne, hxy.ne', hxy.not_gt, if_true, if_false,
        LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply, add_zero]
      module
  braid := by
    have hq : (q : k) * q = ((q : k) - (q⁻¹ : kˣ)) * q + 1 := by
      linear_combination q.mul_inv
    refine (b.tensorProduct (b.tensorProduct b)).ext fun ⟨x, y, z⟩ => ?_
    simp only [Module.Basis.tensorProduct_apply, Module.End.mul_apply]
    rcases lt_trichotomy x y with hxy | hxy | hxy <;> rcases lt_trichotomy y z with hyz | hyz | hyz
      <;> rcases lt_trichotomy x z with hxz | hxz | hxz
      <;> first
        | (exfalso; order)
        | (subst_vars
           simp only [*, op₁₂_tmul, op₂₃_tmul, jimboOp_apply, ne_of_lt, ne_of_gt, not_lt_of_gt,
             lt_irrefl, if_true, if_false, map_add, map_smul, add_zero, TensorProduct.add_tmul,
             TensorProduct.tmul_add, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul',
             TensorProduct.assoc_tmul]
           all_goals first
             | module
             | (match_scalars <;> first
                | ring1
                | linear_combination hq
                | linear_combination ((q : k) - (q⁻¹ : kˣ)) * hq
                | linear_combination ((q⁻¹ : kˣ) - (q : k)) * hq))

/-- The transfer matrices of Jimbo's operator commute, for every rank, length and unit `q`. -/
theorem jimbo_chain_commute (q : kˣ) (n : ℕ) (u v : kˣ) :
    Commute (chainTransfer b ((q : k) - (q⁻¹ : kˣ)) (jimboOp b q) n u)
      (chainTransfer b ((q : k) - (q⁻¹ : kˣ)) (jimboOp b q) n v) :=
  chain_commute b (jimboOp_isHeckeOp b q) n u v

end Jimbo

end QOU.BaxterisedTransfer
