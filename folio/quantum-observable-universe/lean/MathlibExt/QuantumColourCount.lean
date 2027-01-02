import MathlibExt.QuantumThreeStrands

/-!
# How many octets make three triplets a singlet

Let `A` be a nonzero commutative ring and `q ∈ Aˣ`, such that `[2]_q` and `[3]_q` are units. Let `V` be the vector module
of `U_q(𝔰𝔩₃)`, of rank three, and `octet = ker qtr ⊆ V ⊗ V^∨`. On `V ⊗ V ⊗ V` the crossings `σ₁`, `σ₂` satisfy the
relations of the Hecke algebra `H₃`. Its three blocks are

* `(1,1,1)`: `σ₁ x = σ₂ x = −q⁻¹ x` (`block111`);
* `(3)`: `σ₁ x = σ₂ x = q x` (`block3`);
* `(2,1)`: the `x` that both the symmetriser and the antisymmetriser send to `0` (`block21`).

`Colourless k ρ` says that `M ⊗ octet^{⊗k}` has a nonzero invariant functional.

**Theorem** (`colour_count`). The least `k` for which `block ⊗ octet^{⊗k}` has a nonzero invariant functional is
`0` for `(1,1,1)`, `1` for `(2,1)` and `2` for `(3)`.

*Proof.* An invariant functional on `V ⊗ V ⊗ V` is a multiple of the quantum determinant `det` (`eq_smul_det`), and
`det σ_i = −q⁻¹ det`, so it vanishes on the blocks `(2,1)` and `(3)`. The highest vector `e₀ ⊗ e₀ ⊗ e₀` of the block `(3)`
and the lowest vector `e₂ ⊗ f₀` of the octet generate `(3) ⊗ octet`, and the weight of their product is not `0`; so there
is no functional for one octet. For the existence let one octet, or two, act on the strands before `det` is applied. ∎

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.2
-/

set_option autoImplicit false

open TensorProduct UqSl2Mod

universe u

namespace QuantumWeight

namespace QWt

variable {A : Type u} [CommRing A]

/-- `M ⊗ octet^{⊗k}` has a nonzero invariant functional. -/
def Colourless (q : Aˣ) : ℕ → ∀ {M : Type u} [AddCommGroup M] [Module A M],
    QWt q (cartanA 2) (fun _ => 1) (Module.End A M) → Prop
  | 0, M, _, _, ρ => ∃ φ : M →ₗ[A] A, Intertwines ρ (triv 2 q) φ ∧ φ ≠ 0
  | k + 1, _, _, _, ρ => Colourless q k (tensPair ρ (octet 2 q))


variable (q : Aˣ)

/-! ### The blocks -/

/-- The block `(1,1,1)`. -/
noncomputable def block111 (q : Aˣ) : Submodule A (V3 A) :=
  LinearMap.ker (sig1 q + ((q⁻¹ : Aˣ) : A) • LinearMap.id) ⊓ LinearMap.ker (sig2 q + ((q⁻¹ : Aˣ) : A) • LinearMap.id)

/-- The block `(3)`. -/
noncomputable def block3 (q : Aˣ) : Submodule A (V3 A) :=
  LinearMap.ker (sig1 q + (-(q : A)) • LinearMap.id) ⊓ LinearMap.ker (sig2 q + (-(q : A)) • LinearMap.id)

/-- The block `(2,1)`. -/
noncomputable def block21 (q : Aˣ) : Submodule A (V3 A) := LinearMap.ker (ySym q) ⊓ LinearMap.ker (yAnti q)

lemma mem_block111 {x : V3 A} : x ∈ block111 q ↔
    sig1 q x = (-((q⁻¹ : Aˣ) : A)) • x ∧ sig2 q x = (-((q⁻¹ : Aˣ) : A)) • x := by
  simp only [block111, Submodule.mem_inf, LinearMap.mem_ker, LinearMap.add_apply, LinearMap.smul_apply,
    LinearMap.id_apply, neg_smul, add_eq_zero_iff_eq_neg]

lemma mem_block3 {x : V3 A} : x ∈ block3 q ↔ sig1 q x = (q : A) • x ∧ sig2 q x = (q : A) • x := by
  simp only [block3, Submodule.mem_inf, LinearMap.mem_ker, LinearMap.add_apply, LinearMap.smul_apply,
    LinearMap.id_apply, neg_smul, add_neg_eq_zero]

lemma mem_block21 {x : V3 A} : x ∈ block21 q ↔ ySym q x = 0 ∧ yAnti q x = 0 := by
  simp only [block21, Submodule.mem_inf, LinearMap.mem_ker]

lemma intertwines_symm (a : A) : Intertwines (act3 q) (act3 q) (HeckeThree.symm a (sig1 (A := A) q) (sig2 q)) := by
  have h1 := intertwines_sig1 (A := A) q
  have h2 := intertwines_sig2 (A := A) q
  exact ((((Intertwines.id.add (h1.smul a)).add (h2.smul a)).add ((h2.comp h1).smul (a ^ 2))).add
    ((h1.comp h2).smul (a ^ 2))).add (((h1.comp h2).comp h1).smul (a ^ 3))

lemma stable_block111 : (act3 q).Stable (block111 (A := A) q) :=
  ((intertwines_sig1 q).add (Intertwines.id.smul _)).stable_ker.inf
    ((intertwines_sig2 q).add (Intertwines.id.smul _)).stable_ker

lemma stable_block3 : (act3 q).Stable (block3 (A := A) q) :=
  ((intertwines_sig1 q).add (Intertwines.id.smul _)).stable_ker.inf
    ((intertwines_sig2 q).add (Intertwines.id.smul _)).stable_ker

lemma stable_block21 : (act3 q).Stable (block21 (A := A) q) :=
  (intertwines_symm q _).stable_ker.inf (intertwines_symm q _).stable_ker

noncomputable instance (B : Submodule A (V3 A)) : AddCommGroup B :=
  Submodule.addCommGroup (R := A) (M := V3 A) B

/-! ### The symmetrisers -/

lemma sig1_sq' : sig1 (A := A) q * sig1 q = (-((q⁻¹ : Aˣ) : A) - -(q : A)) • sig1 q + 1 := by
  rw [sig1_sq]; congr 2; ring

lemma sig2_sq' : sig2 (A := A) q * sig2 q = (-((q⁻¹ : Aˣ) : A) - -(q : A)) • sig2 q + 1 := by
  rw [sig2_sq]; congr 2; ring

lemma neg_inv_mul : -((q⁻¹ : Aˣ) : A) * -(q : A) = 1 := by rw [neg_mul_neg, Units.inv_mul]

lemma ySym_sig1 (x : V3 A) : ySym q (sig1 q x) = (q : A) • ySym q x :=
  LinearMap.congr_fun (HeckeThree.symm_mul_left (t := sig2 q) q.mul_inv (sig1_sq q)) x

lemma ySym_sig2 (x : V3 A) : ySym q (sig2 q x) = (q : A) • ySym q x :=
  LinearMap.congr_fun (HeckeThree.symm_mul_right q.mul_inv (sig1_sq q) (sig2_sq q) (sig_braid q)) x

lemma ySym_mem (x : V3 A) : ySym q x ∈ block3 q := (mem_block3 q).2
  ⟨LinearMap.congr_fun (HeckeThree.left_mul_symm (t := sig2 q) q.mul_inv (sig1_sq q)) x,
    LinearMap.congr_fun (HeckeThree.right_mul_symm (s := sig1 q) q.mul_inv (sig2_sq q) (sig_braid q)) x⟩

lemma yAnti_mem (x : V3 A) : yAnti q x ∈ block111 q := (mem_block111 q).2
  ⟨LinearMap.congr_fun (HeckeThree.left_mul_symm (t := sig2 q) (neg_inv_mul q) (sig1_sq' q)) x,
    LinearMap.congr_fun (HeckeThree.right_mul_symm (s := sig1 q) (neg_inv_mul q) (sig2_sq' q) (sig_braid q)) x⟩

/-- A symmetriser is a scalar on the common eigenvectors of the crossings. -/
lemma symm_eigen {a b : A} {x : V3 A} (h1 : sig1 q x = b • x) (h2 : sig2 q x = b • x) :
    HeckeThree.symm a (sig1 q) (sig2 q) x = (1 + 2 * (b * a) + 2 * (b * a) ^ 2 + (b * a) ^ 3) • x := by
  simp only [HeckeThree.symm, LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply, Module.End.one_apply,
    h1, h2, LinearMap.map_smul]
  module

/-- `(1 + q²)(1 + q² + q⁴) = q³ [2] [3]`. -/
def dsym (q : Aˣ) : A := 1 + 2 * ((q : A) * q) + 2 * ((q : A) * q) ^ 2 + ((q : A) * q) ^ 3

lemma ySym_block3 {x : V3 A} (h : x ∈ block3 q) : ySym q x = dsym q • x :=
  symm_eigen q ((mem_block3 q).1 h).1 ((mem_block3 q).1 h).2

lemma yAnti_block3 {x : V3 A} (h : x ∈ block3 q) : yAnti q x = 0 := by
  have h1 := symm_eigen (a := -((q⁻¹ : Aˣ) : A)) q ((mem_block3 q).1 h).1 ((mem_block3 q).1 h).2
  rw [mul_neg, q.mul_inv] at h1
  refine h1.trans ?_
  rw [show (1 + 2 * -1 + 2 * (-1) ^ 2 + (-1) ^ 3 : A) = 0 by ring, zero_smul]

lemma ySym_block111 {x : V3 A} (h : x ∈ block111 q) : ySym q x = 0 := by
  have h1 := symm_eigen (a := (q : A)) q ((mem_block111 q).1 h).1 ((mem_block111 q).1 h).2
  rw [neg_mul, Units.inv_mul] at h1
  refine h1.trans ?_
  rw [show (1 + 2 * -1 + 2 * (-1) ^ 2 + (-1) ^ 3 : A) = 0 by ring, zero_smul]

lemma yAnti_block111 {x : V3 A} (h : x ∈ block111 q) : yAnti q x = dsym q⁻¹ • x := by
  have h1 := symm_eigen (a := -((q⁻¹ : Aˣ) : A)) q ((mem_block111 q).1 h).1 ((mem_block111 q).1 h).2
  rw [neg_mul_neg] at h1
  exact h1

section Units

variable {q}

lemma qInt_two' : (qInt q 2 : A) = q + ((q⁻¹ : Aˣ) : A) := by simp [qInt_succ]

lemma qInt_three' : (qInt q 3 : A) = (q : A) ^ 2 + 1 + ((q⁻¹ : Aˣ) : A) ^ 2 := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  simp only [qInt_succ, qInt_zero]
  linear_combination hq

variable (h2 : IsUnit (qInt q 2 : A)) (h3 : IsUnit (qInt q 3 : A))

include h2 h3

lemma isUnit_dsym : IsUnit (dsym q : A) := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  have h : (dsym q : A) = (q : A) ^ 3 * (qInt q 2 * qInt q 3) := by
    rw [dsym, qInt_two', qInt_three']
    generalize ((q⁻¹ : Aˣ) : A) = p at *
    have e1 : (q : A) * (q + p) = q ^ 2 + 1 := by linear_combination hq
    have e2 : (q : A) ^ 2 * (q ^ 2 + 1 + p ^ 2) = q ^ 4 + q ^ 2 + 1 := by linear_combination (q * p + 1) * hq
    linear_combination -((q : A) ^ 2 * (q ^ 2 + 1 + p ^ 2)) * e1 - (q ^ 2 + 1) * e2
  rw [h]; exact (q.isUnit.pow 3).mul (h2.mul h3)

lemma isUnit_dsym_inv : IsUnit (dsym q⁻¹ : A) := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  have h : (dsym q : A) = (q : A) ^ 6 * dsym q⁻¹ := by
    rw [dsym, dsym]
    generalize ((q⁻¹ : Aˣ) : A) = p at *
    have e2 : (q : A) ^ 2 * p ^ 2 = 1 := by linear_combination (q * p + 1) * hq
    linear_combination -(2 * (q : A) ^ 4 + 2 * q ^ 2 * (q ^ 2 * p ^ 2 + 1) +
      ((q ^ 2 * p ^ 2) ^ 2 + q ^ 2 * p ^ 2 + 1)) * e2
  have h1 := isUnit_dsym h2 h3
  rw [h] at h1
  exact isUnit_of_mul_isUnit_right h1

end Units

/-! ### No octets -/

variable {q}

/-- A block that is a direct summand, on which the determinant is `0`, has no invariant functional. -/
lemma not_colourless_zero {B : Submodule A (V3 A)} (hB : (act3 q).Stable B) {p : Module.End A (V3 A)}
    (hp : Intertwines (act3 q) (act3 q) p) (h1 : ∀ x, p x ∈ B) (h2 : ∀ x ∈ B, p x = x) (h3 : ∀ x ∈ B, det q x = 0) :
    ¬ Colourless q 0 ((act3 q).restrict hB) := by
  rintro ⟨φ, hφ, h0⟩
  have h4 : Intertwines (act3 q) ((act3 q).restrict hB) (p.codRestrict B h1) :=
    Intertwines.of_comp hB.intertwines Subtype.val_injective hp
  have h5 := eq_smul_det q (h4.comp hφ)
  refine h0 (LinearMap.ext fun x => ?_)
  have h6 := LinearMap.congr_fun h5 (x : V3 A)
  rw [LinearMap.smul_apply, h3 x x.2, smul_zero] at h6
  rw [LinearMap.zero_apply, ← h6, LinearMap.comp_apply]
  exact congrArg φ (Subtype.ext (h2 x x.2).symm)

lemma det_block3 (h2 : IsUnit (qInt q 2 : A)) {x : V3 A} (h : x ∈ block3 q) : det q x = 0 := by
  have h1 := det_sig1 q x
  rw [((mem_block3 q).1 h).1, LinearMap.map_smul, smul_eq_mul] at h1
  rw [qInt_two'] at h2
  refine h2.mul_right_eq_zero.1 ?_
  linear_combination h1

lemma det_yAnti (x : V3 A) : det q (yAnti q x) = dsym q⁻¹ * det q x := by
  rw [yAnti, det_symm, dsym]; ring

lemma det_block21 (h2 : IsUnit (qInt q 2 : A)) (h3 : IsUnit (qInt q 3 : A)) {x : V3 A} (h : x ∈ block21 q) :
    det q x = 0 := by
  have h1 := det_yAnti (q := q) x
  rw [((mem_block21 q).1 h).2, LinearMap.map_zero] at h1
  exact (isUnit_dsym_inv h2 h3).mul_right_eq_zero.1 h1.symm

theorem not_colourless_zero_block3 (h2 : IsUnit (qInt q 2 : A)) (h3 : IsUnit (qInt q 3 : A)) :
    ¬ Colourless q 0 ((act3 q).restrict (stable_block3 (A := A) q)) := by
  obtain ⟨ν, hν⟩ := (isUnit_dsym h2 h3).exists_left_inv
  refine not_colourless_zero _ ((intertwines_symm q (q : A)).smul ν)
    (fun x => (block3 q).smul_mem _ (ySym_mem q x)) (fun x h => ?_) fun _ => det_block3 h2
  change ν • ySym q x = x
  rw [ySym_block3 q h, smul_smul, hν, one_smul]

theorem not_colourless_zero_block21 (h2 : IsUnit (qInt q 2 : A)) (h3 : IsUnit (qInt q 3 : A)) :
    ¬ Colourless q 0 ((act3 q).restrict (stable_block21 (A := A) q)) := by
  obtain ⟨ν, hν⟩ := (isUnit_dsym h2 h3).exists_left_inv
  obtain ⟨ν', hν'⟩ := (isUnit_dsym_inv h2 h3).exists_left_inv
  refine not_colourless_zero (p := LinearMap.id + (-ν) • ySym q + (-ν') • yAnti q) _
    ((Intertwines.id.add ((intertwines_symm q _).smul _)).add ((intertwines_symm q _).smul _)) (fun x => ?_)
    (fun x hx => ?_) fun _ => det_block21 h2 h3
  · have e1 := ySym_block3 q (ySym_mem q x)
    have e2 := ySym_block111 q (yAnti_mem q x)
    have e3 := yAnti_block3 q (ySym_mem q x)
    have e4 := yAnti_block111 q (yAnti_mem q x)
    refine (mem_block21 q).2 ⟨?_, ?_⟩ <;>
      simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply, LinearMap.map_add, LinearMap.map_smul,
        e1, e2, e3, e4, smul_zero, add_zero]
    · rw [smul_smul, neg_mul, hν, neg_smul, one_smul, add_neg_cancel]
    · rw [smul_smul, neg_mul, hν', neg_smul, one_smul, add_neg_cancel]
  · simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.id_apply, ((mem_block21 q).1 hx).1,
      ((mem_block21 q).1 hx).2, smul_zero, add_zero]

/-! ### One octet on the block `(3)` -/

/-- The vector `e_a ⊗ f_b` of the octet, for `a ≠ b`. -/
noncomputable def oct (q : Aˣ) (a b : Fin 3) (h : a ≠ b) : Oct (A := A) 2 q := ⟨eb a b, eb_mem_ker q h⟩

/-- The lowest vector `e_2 ⊗ f_0` generates the octet under the `E_i`. -/
lemma octet_gen_E {T : Submodule A (Oct (A := A) 2 q)} (hT : ∀ i, ∀ y ∈ T, (octet 2 q).E i y ∈ T)
    (h : oct q 2 0 (by decide) ∈ T) : T = ⊤ := by
  let S : Submodule A (VV 2 A) := T.map (Oct 2 q).subtype
  have hS : ∀ i, ∀ x ∈ S, (vecVecDual 2 q).E i x ∈ S := by
    rintro i _ ⟨x, hx, rfl⟩; exact ⟨_, hT i x hx, rfl⟩
  have hsm : ∀ (u : Aˣ) (x : VV 2 A), (u : A) • x ∈ S → x ∈ S := fun u x hx =>
    (Submodule.smul_mem_iff_of_isUnit S u.isUnit).1 hx
  have m20 : eb (A := A) (n := 2) 2 0 ∈ S := ⟨_, h, rfl⟩
  have m10 : eb (A := A) (n := 2) 1 0 ∈ S := hsm (vecKap (n := 2) q 1 0)⁻¹ _ (by
    have := hS 1 _ m20; rw [E_eb] at this; simpa using this)
  have m21 : eb (A := A) (n := 2) 2 1 ∈ S := hsm (-q) _ (by
    have := hS 0 _ m20; rw [E_eb] at this
    convert this using 1
    simp; match_scalars; ring1)
  have h0 : eb (A := A) (n := 2) 1 1 - ((q⁻¹ * q⁻¹ : Aˣ) : A) • eb 0 0 ∈ S := hsm (-q) _ (by
    have := hS 0 _ m10; rw [E_eb] at this
    convert this using 1
    simp [vecKap, vwt, smul_sub, smul_smul]; abel)
  have h1 : eb (A := A) (n := 2) 2 2 - ((q⁻¹ * q⁻¹ : Aˣ) : A) • eb 1 1 ∈ S := hsm (-q) _ (by
    have := hS 1 _ m21; rw [E_eb] at this
    convert this using 1
    simp [vecKap, vwt, smul_sub, smul_smul]; abel)
  have m12 : eb (A := A) (n := 2) 1 2 ∈ S := hsm (-q) _ (by
    have := hS 1 _ h0; rw [LinearMap.map_sub, LinearMap.map_smul, E_eb, E_eb] at this
    convert this using 1
    simp; match_scalars; ring1)
  have m01 : eb (A := A) (n := 2) 0 1 ∈ S := hsm (-(q⁻¹ * q⁻¹ * (vecKap (n := 2) q 0 1)⁻¹)) _ (by
    have := hS 0 _ h1; rw [LinearMap.map_sub, LinearMap.map_smul, E_eb, E_eb] at this
    convert this using 1
    simp [smul_smul]; match_scalars; ring1)
  have m02 : eb (A := A) (n := 2) 0 2 ∈ S := hsm (vecKap (n := 2) q 0 2)⁻¹ _ (by
    have := hS 0 _ m12; rw [E_eb] at this; simpa using this)
  have hle := ker_le q (T := S)
    (fun a b hab => by
      fin_cases a <;> fin_cases b <;> first
        | exact absurd rfl hab
        | exact m20
        | exact m10
        | exact m21
        | exact m12
        | exact m01
        | exact m02)
    (fun i => by
      fin_cases i
      · exact h0
      · exact h1)
  refine eq_top_iff.2 fun x _ => ?_
  obtain ⟨y, hy, hxy⟩ := hle x.2
  rwa [← Subtype.ext hxy]

/-- The symmetriser as a map onto the block `(3)`. -/
noncomputable def pr3 (q : Aˣ) : V3 A →ₗ[A] block3 q := (ySym q).codRestrict _ (ySym_mem q)

lemma intertwines_pr3 : Intertwines (act3 q) ((act3 q).restrict (stable_block3 (A := A) q)) (pr3 q) :=
  Intertwines.of_comp (stable_block3 q).intertwines Subtype.val_injective (intertwines_symm q (q : A))

lemma pr3_swap1 {a b : Fin 3} (c : Fin 3) (h : a < b) : pr3 (A := A) q (e3 b a c) = (q : A) • pr3 q (e3 a b c) :=
  Subtype.ext (by
    have h1 := ySym_sig1 q (e3 (A := A) a b c)
    rw [sig1_e3, if_neg h.ne, if_neg h.not_gt] at h1
    exact h1)

lemma pr3_swap2 (a : Fin 3) {b c : Fin 3} (h : b < c) : pr3 (A := A) q (e3 a c b) = (q : A) • pr3 q (e3 a b c) :=
  Subtype.ext (by
    have h1 := ySym_sig2 q (e3 (A := A) a b c)
    rw [sig2_e3, if_neg h.ne, if_neg h.not_gt] at h1
    exact h1)

/-- The highest vector `e_0 ⊗ e_0 ⊗ e_0` generates the block `(3)`. -/
lemma block3_gen (h2 : IsUnit (qInt q 2 : A)) (h3 : IsUnit (qInt q 3 : A)) {T : Submodule A (block3 (A := A) q)}
    (hT : ((act3 q).restrict (stable_block3 q)).Stable T) (h : pr3 q (e3 0 0 0) ∈ T) : T = ⊤ := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  have h01 : (0 : Fin 3) < 1 := by decide
  have h02 : (0 : Fin 3) < 2 := by decide
  have h12 : (1 : Fin 3) < 2 := by decide
  have hF : ∀ i x, pr3 q x ∈ T → pr3 q ((act3 q).F i x) ∈ T := fun i x hx => by
    rw [intertwines_pr3.F]; exact hT.F i _ hx
  have hsm : ∀ {r : A} (_ : IsUnit r) {x : block3 (A := A) q}, r • x ∈ T → x ∈ T := fun hr _ hx =>
    (Submodule.smul_mem_iff_of_isUnit T hr).1 hx
  have s1 : ∀ {a b : Fin 3} (c : Fin 3), a < b → pr3 q (e3 (A := A) a b c) ∈ T → pr3 q (e3 b a c) ∈ T :=
    fun c hab hx => by rw [pr3_swap1 c hab]; exact T.smul_mem _ hx
  have s2 : ∀ (a : Fin 3) {b c : Fin 3}, b < c → pr3 q (e3 (A := A) a b c) ∈ T → pr3 q (e3 a c b) ∈ T :=
    fun a _ _ hbc hx => by rw [pr3_swap2 a hbc]; exact T.smul_mem _ hx
  have m001 : pr3 q (e3 (A := A) 0 0 1) ∈ T := hsm h3 (by
    have := hF 0 _ h
    rw [act3_F] at this
    convert this using 1
    simp [vecKap, vwt, pr3_swap1 0 h01, pr3_swap2 0 h01, smul_smul, qInt_three']
    match_scalars; ring1)
  have m011 : pr3 q (e3 (A := A) 0 1 1) ∈ T := hsm h2 (by
    have := hF 0 _ m001
    rw [act3_F] at this
    convert this using 1
    simp [vecKap, vwt, pr3_swap1 1 h01, qInt_two']
    match_scalars; ring1)
  have m111 : pr3 q (e3 (A := A) 1 1 1) ∈ T := by
    have := hF 0 _ m011
    rw [act3_F] at this
    simpa using this
  have m002 : pr3 q (e3 (A := A) 0 0 2) ∈ T := by
    have := hF 1 _ m001
    rw [act3_F] at this
    simpa [vecKap, vwt] using this
  have m012 : pr3 q (e3 (A := A) 0 1 2) ∈ T := hsm h2 (by
    have := hF 1 _ m011
    rw [act3_F] at this
    convert this using 1
    simp [vecKap, vwt, pr3_swap2 0 h12, qInt_two']
    match_scalars; ring1)
  have m022 : pr3 q (e3 (A := A) 0 2 2) ∈ T := by
    have := hF 1 _ m012
    rw [act3_F] at this
    simpa [vecKap, vwt] using this
  have m112 : pr3 q (e3 (A := A) 1 1 2) ∈ T := hsm h3 (by
    have := hF 1 _ m111
    rw [act3_F] at this
    convert this using 1
    simp [vecKap, vwt, pr3_swap1 1 h12, pr3_swap2 1 h12, smul_smul, qInt_three']
    match_scalars; ring1)
  have m122 : pr3 q (e3 (A := A) 1 2 2) ∈ T := hsm h2 (by
    have := hF 1 _ m112
    rw [act3_F] at this
    convert this using 1
    simp [vecKap, vwt, pr3_swap1 2 h12, qInt_two']
    match_scalars; ring1)
  have m222 : pr3 q (e3 (A := A) 2 2 2) ∈ T := by
    have := hF 1 _ m122
    rw [act3_F] at this
    simpa using this
  have hall : ∀ a b c, pr3 q (e3 (A := A) a b c) ∈ T := fun a b c => by
    fin_cases a <;> fin_cases b <;> fin_cases c
    · exact h
    · exact m001
    · exact m002
    · exact s2 0 h01 m001
    · exact m011
    · exact m012
    · exact s2 0 h02 m002
    · exact s2 0 h12 m012
    · exact m022
    · exact s1 0 h01 (s2 0 h01 m001)
    · exact s1 1 h01 m011
    · exact s1 2 h01 m012
    · exact s2 1 h01 (s1 1 h01 m011)
    · exact m111
    · exact m112
    · exact s2 1 h02 (s1 2 h01 m012)
    · exact s2 1 h12 m112
    · exact m122
    · exact s1 0 h02 (s2 0 h02 m002)
    · exact s1 1 h02 (s2 0 h12 m012)
    · exact s1 2 h02 m022
    · exact s1 0 h12 (s2 1 h02 (s1 2 h01 m012))
    · exact s1 1 h12 (s2 1 h12 m112)
    · exact s1 2 h12 m122
    · exact s2 2 h02 (s1 2 h02 m022)
    · exact s2 2 h12 (s1 2 h12 m122)
    · exact m222
  have h4 : T.mkQ ∘ₗ pr3 q = 0 := e3_ext fun a b c => (Submodule.Quotient.mk_eq_zero T).2 (hall a b c)
  refine eq_top_iff.2 fun x _ => hsm (isUnit_dsym h2 h3) ?_
  have h5 : pr3 q (x : V3 A) = dsym q • x := Subtype.ext (ySym_block3 q x.2)
  rw [← h5]
  exact (Submodule.Quotient.mk_eq_zero T).1 (LinearMap.congr_fun h4 (x : V3 A))

theorem not_colourless_one_block3 (h2 : IsUnit (qInt q 2 : A)) (h3 : IsUnit (qInt q 3 : A)) :
    ¬ Colourless q 1 ((act3 q).restrict (stable_block3 (A := A) q)) := by
  rintro ⟨φ, hφ, h0⟩
  refine h0 (LinearMap.ker_eq_top.1 (cyclic (x₀ := pr3 q (e3 0 0 0)) (y₀ := oct q 2 0 (by decide)) (fun i => ?_)
    (fun T hT hx => block3_gen h2 h3 hT hx) (fun T hT hy => octet_gen_E hT hy) hφ.stable_ker ?_))
  · have hi : (0 : Fin 3) ≠ i.succ := (Fin.succ_ne_zero i).symm
    rw [← intertwines_pr3.E, act3_E, if_neg hi, if_neg hi, if_neg hi, add_zero, add_zero]
    exact LinearMap.map_zero _
  · have h4 : ((act3 q).restrict (stable_block3 (A := A) q)).P (vwt 0 + vwt 0 + vwt 0) (pr3 q (e3 0 0 0)) =
        pr3 q (e3 0 0 0) := by
      rw [← intertwines_pr3.P, act3_P, if_pos rfl]
    have h5 : (octet (A := A) 2 q).P (vwt 2 - vwt 0) (oct q 2 0 (by decide)) = oct q 2 0 (by decide) :=
      Subtype.ext (tensor_P_basis (n := 2) q 2 0)
    exact invariant_eq_zero hφ (by decide) (tensor_P_self cartanA_symm cartanA_diag cartanA_off h4 h5)

/-! ### Octets that act on the strands -/

/-- **The vertex** `V ⊗ octet → V`: a strand absorbs an octet from the right. -/
noncomputable def absorbR (q : Aˣ) : Vn 2 A ⊗[A] Oct 2 q →ₗ[A] Vn 2 A :=
  capR 2 q ∘ₗ (TensorProduct.assoc A (Vn 2 A) (Vn 2 A) (Module.Dual A (Vn 2 A))).toLinearMap ∘ₗ
    TensorProduct.map (sig 2 q) LinearMap.id ∘ₗ
      (TensorProduct.assoc A (Vn 2 A) (Vn 2 A) (Module.Dual A (Vn 2 A))).symm.toLinearMap ∘ₗ
        TensorProduct.map LinearMap.id (Oct 2 q).subtype

lemma intertwines_absorbR : Intertwines (tensPair (vec 2 q) (octet 2 q)) (vec (A := A) 2 q) (absorbR q) := by
  have h2 := Intertwines.map cartanA_symm cartanA_diag cartanA_off (Intertwines.id (ρ := vec (A := A) 2 q))
    (intertwines_octet (n := 2) (A := A) q)
  have h3 := (intertwines_assoc (ρ := vec (A := A) 2 q) (σ := vec 2 q) (τ := vecDual 2 q) cartanA_symm cartanA_diag
    cartanA_off).symm
  have h4 := Intertwines.map cartanA_symm cartanA_diag cartanA_off (intertwines_sig (n := 2) (A := A) q)
    (Intertwines.id (ρ := vecDual (A := A) 2 q))
  have h5 := intertwines_assoc (ρ := vec (A := A) 2 q) (σ := vec 2 q) (τ := vecDual 2 q) cartanA_symm cartanA_diag
    cartanA_off
  exact (((h2.comp h3).comp h4).comp h5).comp (intertwines_capR q)

lemma absorbR_oct {c d : Fin 3} (h : c < d) :
    absorbR (A := A) q (ve c ⊗ₜ oct q d c h.ne') = ((mu q c : Aˣ) : A) • ve d := by
  change capR 2 q (TensorProduct.assoc A (Vn 2 A) (Vn 2 A) (Module.Dual A (Vn 2 A)) (sig 2 q (ve c ⊗ₜ ve d) ⊗ₜ vf c)) = _
  rw [sig_ve, sigv_lt q h, TensorProduct.assoc_tmul, capR_tmul]
  change qtr q (eb c c) • _ = _
  rw [qtr_eb, if_pos rfl]

/-- The third strand absorbs an octet. -/
noncomputable def absorb3 (q : Aˣ) : V3 A ⊗[A] Oct 2 q →ₗ[A] V3 A :=
  TensorProduct.map LinearMap.id (absorbR q) ∘ₗ
    (TensorProduct.assoc A (Vn 2 A ⊗[A] Vn 2 A) (Vn 2 A) (Oct 2 q)).toLinearMap

lemma intertwines_absorb3 : Intertwines (tensPair (act3 q) (octet 2 q)) (act3 (A := A) q) (absorb3 q) :=
  (intertwines_assoc (ρ := tensPair (vec (A := A) 2 q) (vec 2 q)) (σ := vec 2 q) (τ := octet 2 q) cartanA_symm cartanA_diag
    cartanA_off).comp (Intertwines.map cartanA_symm cartanA_diag cartanA_off Intertwines.id intertwines_absorbR)

lemma absorb3_oct (a b : Fin 3) {c d : Fin 3} (h : c < d) :
    absorb3 (A := A) q (e3 a b c ⊗ₜ oct q d c h.ne') = ((mu q c : Aˣ) : A) • e3 a b d := by
  change (ve a ⊗ₜ ve b) ⊗ₜ absorbR q (ve c ⊗ₜ oct q d c h.ne') = _
  rw [absorbR_oct h, tmul_smul]; rfl

/-! ### The count -/

variable [Nontrivial A]

theorem colourless_zero_block111 (h2 : IsUnit (qInt q 2 : A)) (h3 : IsUnit (qInt q 3 : A)) :
    Colourless q 0 ((act3 q).restrict (stable_block111 (A := A) q)) := by
  refine ⟨det q ∘ₗ (block111 q).subtype, (stable_block111 q).intertwines.comp (intertwines_det q), fun h => ?_⟩
  have h1 : det q (yAnti q (e3 0 1 2)) = 0 := LinearMap.congr_fun h ⟨_, yAnti_mem q (e3 (A := A) 0 1 2)⟩
  rw [det_yAnti, det_e3] at h1
  exact (isUnit_dsym_inv h2 h3).ne_zero ((mul_one _).symm.trans h1)

/-- `e_0 ⊗ e_1 ⊗ e_0 − q⁻¹ e_1 ⊗ e_0 ⊗ e_0`, a vector of the block `(2,1)`. -/
def u21 (q : Aˣ) : V3 A := e3 0 1 0 + (-((q⁻¹ : Aˣ) : A)) • e3 1 0 0

omit [Nontrivial A] in
lemma u21_mem : u21 q ∈ block21 (A := A) q := by
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  have a1 : sig1 q (e3 0 1 0) = e3 (A := A) 1 0 0 := sig1_e3 q 0 1 0
  have a2 : sig1 q (e3 1 0 0) = e3 (A := A) 0 1 0 + ((q : A) - ((q⁻¹ : Aˣ) : A)) • e3 1 0 0 := sig1_e3 q 1 0 0
  have a3 : sig1 q (e3 0 0 1) = (q : A) • e3 (A := A) 0 0 1 := sig1_e3 q 0 0 1
  have b1 : sig2 q (e3 0 1 0) = e3 (A := A) 0 0 1 + ((q : A) - ((q⁻¹ : Aˣ) : A)) • e3 0 1 0 := sig2_e3 q 0 1 0
  have b2 : sig2 q (e3 1 0 0) = (q : A) • e3 (A := A) 1 0 0 := sig2_e3 q 1 0 0
  refine (mem_block21 q).2 ⟨?_, ?_⟩ <;>
    simp only [u21, ySym, yAnti, HeckeThree.symm, LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply,
      Module.End.one_apply, LinearMap.map_add, LinearMap.map_smul, a1, a2, a3, b1, b2] <;>
    generalize ((q⁻¹ : Aˣ) : A) = p at * <;> match_scalars
  · linear_combination (p * (q : A) ^ 3 + p * q - q ^ 4 - q ^ 2 - 1) * hq
  · linear_combination (-p ^ 2 * (q : A) ^ 3 + 2 * p * q ^ 4 + 2 * p * q ^ 2 + p - q ^ 5 - 2 * q ^ 3 - q) * hq
  · linear_combination (-(q : A) ^ 3 - q) * hq
  · linear_combination (-p ^ 4 + p ^ 3 * (q : A) - 2 * p ^ 2 - 1) * hq
  · linear_combination (p ^ 5 - 2 * p ^ 4 * (q : A) + p ^ 3 * q ^ 2 + 2 * p ^ 3 - 2 * p ^ 2 * q + 2 * p) * hq
  · linear_combination (p ^ 3 + p) * hq

theorem colourless_one_block21 (h2 : IsUnit (qInt q 2 : A)) :
    Colourless q 1 ((act3 q).restrict (stable_block21 (A := A) q)) := by
  refine ⟨(det q ∘ₗ absorb3 q) ∘ₗ TensorProduct.map (block21 q).subtype LinearMap.id,
    (Intertwines.map cartanA_symm cartanA_diag cartanA_off (stable_block21 q).intertwines Intertwines.id).comp
      (intertwines_absorb3.comp (intertwines_det q)), fun h => ?_⟩
  have h1 : det q (absorb3 q (u21 q ⊗ₜ oct q 2 0 (by decide))) = 0 :=
    LinearMap.congr_fun h ((⟨_, u21_mem⟩ : block21 (A := A) q) ⊗ₜ oct q 2 0 (by decide))
  have h02 : (0 : Fin 3) < 2 := by decide
  rw [u21, add_tmul, ← smul_tmul', LinearMap.map_add, LinearMap.map_smul, absorb3_oct 0 1 h02, absorb3_oct 1 0 h02,
    LinearMap.map_add, LinearMap.map_smul, LinearMap.map_smul, LinearMap.map_smul, det_e3, det_e3] at h1
  change ((mu q 0 : Aˣ) : A) * 1 + -((q⁻¹ : Aˣ) : A) * (((mu q 0 : Aˣ) : A) * -((q⁻¹ : Aˣ) : A)) = 0 at h1
  have hq : (q : A) * ((q⁻¹ : Aˣ) : A) = 1 := q.mul_inv
  rw [qInt_two'] at h2
  refine ((mu q (0 : Fin 3)).isUnit.mul (q⁻¹.isUnit.mul h2)).ne_zero ?_
  linear_combination h1 + ((mu q 0 : Aˣ) : A) * hq

theorem colourless_two_block3 : Colourless q 2 ((act3 q).restrict (stable_block3 (A := A) q)) := by
  have i1 := Intertwines.map cartanA_symm cartanA_diag cartanA_off
    (Intertwines.map cartanA_symm cartanA_diag cartanA_off (stable_block3 (A := A) q).intertwines
      (Intertwines.id (ρ := octet (A := A) 2 q))) (Intertwines.id (ρ := octet (A := A) 2 q))
  have i2 := Intertwines.map cartanA_symm cartanA_diag cartanA_off
    ((intertwines_absorb3 (A := A) (q := q)).comp (intertwines_sig2 q)) (Intertwines.id (ρ := octet (A := A) 2 q))
  refine ⟨_, (i1.comp i2).comp (intertwines_absorb3.comp (intertwines_det q)), fun h => ?_⟩
  have h01 : (0 : Fin 3) < 1 := by decide
  have h02 : (0 : Fin 3) < 2 := by decide
  have h0 : e3 0 0 0 ∈ block3 (A := A) q := (mem_block3 q).2 ⟨by rw [sig1_e3, if_pos rfl], by rw [sig2_e3, if_pos rfl]⟩
  have h1 := LinearMap.congr_fun h (((⟨_, h0⟩ : block3 (A := A) q) ⊗ₜ oct q 1 0 h01.ne') ⊗ₜ oct q 2 0 h02.ne')
  simp only [LinearMap.comp_apply, TensorProduct.map_tmul, Submodule.subtype_apply, LinearMap.id_apply,
    LinearMap.zero_apply] at h1
  rw [absorb3_oct 0 0 h01, LinearMap.map_smul, sig2_e3, if_neg h01.ne, if_neg h01.not_gt, ← smul_tmul',
    LinearMap.map_smul, absorb3_oct 0 1 h02, LinearMap.map_smul, LinearMap.map_smul, det_e3] at h1
  change ((mu q 0 : Aˣ) : A) * (((mu q 0 : Aˣ) : A) * 1) = 0 at h1
  rw [mul_one] at h1
  exact ((mu q (0 : Fin 3)).isUnit.mul (mu q (0 : Fin 3)).isUnit).ne_zero h1

/-- **The colour count.** Let `[2]_q` and `[3]_q` be units. The least number `k` of octets for which `block ⊗ octet^{⊗k}`
has a nonzero invariant functional is `0` for the block `(1,1,1)`, `1` for `(2,1)` and `2` for `(3)`. -/
theorem colour_count (h2 : IsUnit (qInt q 2 : A)) (h3 : IsUnit (qInt q 3 : A)) :
    IsLeast {k | Colourless q k ((act3 q).restrict (stable_block111 (A := A) q))} 0 ∧
      IsLeast {k | Colourless q k ((act3 q).restrict (stable_block21 (A := A) q))} 1 ∧
        IsLeast {k | Colourless q k ((act3 q).restrict (stable_block3 (A := A) q))} 2 := by
  refine ⟨⟨colourless_zero_block111 h2 h3, fun k _ => k.zero_le⟩, ⟨colourless_one_block21 h2, fun k hk => ?_⟩,
    ⟨colourless_two_block3, fun k hk => ?_⟩⟩
  · rcases k with _ | k
    · exact absurd hk (not_colourless_zero_block21 h2 h3)
    · omega
  · rcases k with _ | _ | k
    · exact absurd hk (not_colourless_zero_block3 h2 h3)
    · exact absurd hk (not_colourless_one_block3 h2 h3)
    · omega

end QWt

end QuantumWeight
