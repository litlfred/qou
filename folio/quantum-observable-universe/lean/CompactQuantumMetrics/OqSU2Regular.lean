import CompactQuantumMetrics.OqSU2Hopf
import MathlibExt.QuantumKoszul.Transfer

/-!
# `β, γ, α - l` is a regular sequence in `O_q(SU(2))`

Over any commutative ring `R`, for any unit `q` and any `l ∈ R`:

* `rightRegular`: `β` is right regular, `γ` is right regular modulo `A β`, and `α - l` is right regular modulo
  `A β + A γ`. The proof reads the coefficients in the basis `α^n β^i γ^j`, `δ^n β^i γ^j`.
* `leftRegular`: the mirror statement, from the anti-isomorphism with `O_{q⁻¹}(SU(2))`.
* `sub_character_right`, `sub_character_left`: for a character `χ` with `χ β = χ γ = 0`, the elements `x - χ (x)` form
  the left ideal `A β + A γ + A (α - χ α)`, and also the right ideal `β A + γ A + (α - χ α) A`.
-/

set_option autoImplicit false

open MulOpposite MathlibExt.QuantumKoszul

noncomputable section

namespace QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "A" => OqSU2 R q

theorem neg_smul' (r : R) (x : A) : (-r) • x = -(r • x) := eq_neg_of_add_eq_zero_left (cancel₂ q r x)

theorem qTriple : QTriple q (β (R := R) q) (γ q) (α q) := ⟨rel_bg q, rel_ab q, rel_ag q⟩

/-! ### Multiplication from the right in the monomial basis -/

/-- `(n, i, j) ↦ (n, i + 1, j)`. -/
def shiftB (i : MonoIdx) : MonoIdx := (i.1, i.2.1 + 1, i.2.2)

/-- `(n, i, j) ↦ (n, i, j + 1)`. -/
def shiftC (i : MonoIdx) : MonoIdx := (i.1, i.2.1, i.2.2 + 1)

theorem shiftB_injective : Function.Injective shiftB := fun i j h => by
  simp only [shiftB, Prod.mk.injEq, Nat.add_right_cancel_iff] at h
  exact Prod.ext h.1 (Prod.ext h.2.1 h.2.2)

theorem shiftC_injective : Function.Injective shiftC := fun i j h => by
  simp only [shiftC, Prod.mk.injEq, Nat.add_right_cancel_iff] at h
  exact Prod.ext h.1 (Prod.ext h.2.1 h.2.2)

theorem monoY_mul_beta (i j : ℕ) : monoY (R := R) q i j * β q = monoY q (i + 1) j := by
  have h : γ (R := R) q ^ j * β q = β q * γ q ^ j := ((Commute.symm (rel_bg q)).pow_left j).eq
  rw [monoY, monoY, mul_assoc, h, ← mul_assoc, ← pow_succ]

theorem monoY_mul_gamma (i j : ℕ) : monoY (R := R) q i j * γ q = monoY q i (j + 1) := by
  rw [monoY, monoY, mul_assoc, ← pow_succ]

theorem pbwMono_mul_beta (i : MonoIdx) : pbwMono q i * β q = pbwMono (R := R) q (shiftB i) := by
  unfold pbwMono shiftB
  split_ifs
  · rw [monoA, monoA, mul_assoc, monoY_mul_beta]
  · rw [monoD, monoD, mul_assoc, monoY_mul_beta]

theorem pbwMono_mul_gamma (i : MonoIdx) : pbwMono q i * γ q = pbwMono (R := R) q (shiftC i) := by
  unfold pbwMono shiftC
  split_ifs
  · rw [monoA, monoA, mul_assoc, monoY_mul_gamma]
  · rw [monoD, monoD, mul_assoc, monoY_mul_gamma]

/-- Right multiplication by an element that shifts the monomials. -/
theorem repr_mul (s : MonoIdx → MonoIdx) (y : A) (h : ∀ i, pbwMono q i * y = pbwMono q (s i)) (x : A) :
    (pbwBasis q).repr (x * y) = ((pbwBasis q).repr x).mapDomain s := by
  have : (pbwBasis q).repr.toLinearMap ∘ₗ LinearMap.mulRight R y =
      Finsupp.lmapDomain R R s ∘ₗ (pbwBasis q).repr.toLinearMap := (pbwBasis q).ext fun i => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.mulRight_apply, pbwBasis_apply, h, ← pbwBasis_apply,
      ← pbwBasis_apply, LinearEquiv.coe_coe, Module.Basis.repr_self, Module.Basis.repr_self, Finsupp.lmapDomain_apply,
      Finsupp.mapDomain_single]
  exact LinearMap.congr_fun this x

theorem repr_mul_beta (x : A) : (pbwBasis q).repr (x * β q) = ((pbwBasis q).repr x).mapDomain shiftB :=
  repr_mul q _ _ (pbwMono_mul_beta q) x

theorem repr_mul_gamma (x : A) : (pbwBasis q).repr (x * γ q) = ((pbwBasis q).repr x).mapDomain shiftC :=
  repr_mul q _ _ (pbwMono_mul_gamma q) x

theorem mul_beta_eq_zero {x : A} (h : x * β q = 0) : x = 0 := by
  refine (pbwBasis q).repr.map_eq_zero_iff.1 (Finsupp.mapDomain_injective shiftB_injective ?_)
  rw [← repr_mul_beta, h, map_zero, Finsupp.mapDomain_zero]

/-- An element is a left multiple of `β` if its coefficients at `β⁰` vanish. -/
theorem exists_mul_beta {x : A} (h : ∀ n j, (pbwBasis q).repr x (n, 0, j) = 0) : ∃ z, x = z * β q := by
  refine ⟨(pbwBasis q).repr.symm (((pbwBasis q).repr x).comapDomain shiftB shiftB_injective.injOn),
    (pbwBasis q).repr.injective ?_⟩
  rw [repr_mul_beta, LinearEquiv.apply_symm_apply, Finsupp.mapDomain_comapDomain _ shiftB_injective]
  rintro ⟨n, i, j⟩ hi
  cases i with
  | zero => exact absurd (h n j) (Finsupp.mem_support_iff.1 hi)
  | succ i => exact ⟨(n, i, j), rfl⟩

theorem exists_mul_gamma {x : A} (h : ∀ n i, (pbwBasis q).repr x (n, i, 0) = 0) : ∃ z, x = z * γ q := by
  refine ⟨(pbwBasis q).repr.symm (((pbwBasis q).repr x).comapDomain shiftC shiftC_injective.injOn),
    (pbwBasis q).repr.injective ?_⟩
  rw [repr_mul_gamma, LinearEquiv.apply_symm_apply, Finsupp.mapDomain_comapDomain _ shiftC_injective]
  rintro ⟨n, i, j⟩ hi
  cases j with
  | zero => exact absurd (h n i) (Finsupp.mem_support_iff.1 hi)
  | succ j => exact ⟨(n, i, j), rfl⟩

theorem repr_mul_beta_zero (y : A) (n : ℤ) (j : ℕ) : (pbwBasis q).repr (y * β q) (n, 0, j) = 0 := by
  rw [repr_mul_beta]
  refine Finsupp.mapDomain_notin_range _ _ ?_
  rintro ⟨i, hi⟩
  exact Nat.succ_ne_zero _ (congrArg (fun k => k.2.1) hi)

theorem repr_mul_gamma_zero (y : A) (n : ℤ) (i : ℕ) : (pbwBasis q).repr (y * γ q) (n, i, 0) = 0 := by
  rw [repr_mul_gamma]
  refine Finsupp.mapDomain_notin_range _ _ ?_
  rintro ⟨i, hi⟩
  exact Nat.succ_ne_zero _ (congrArg (fun k => k.2.2) hi)

theorem mul_gamma_mem_beta {x y : A} (h : x * γ q = y * β q) : ∃ z, x = z * β q := by
  refine exists_mul_beta q fun n j => ?_
  rw [← Finsupp.mapDomain_apply_of_injective shiftC_injective ((pbwBasis q).repr x) (n, 0, j), ← repr_mul_gamma, h]
  exact repr_mul_beta_zero q y n (j + 1)

/-- An element is in `A β + A γ` if its coefficients at the powers of `α` and `δ` vanish. -/
theorem exists_mul_beta_add {x : A} (h : ∀ n, (pbwBasis q).repr x (n, 0, 0) = 0) :
    ∃ y z, x = y * β q + z * γ q := by
  let f := (pbwBasis q).repr x
  let p : MonoIdx → Prop := fun i => i.2.1 = 0
  obtain ⟨y, hy⟩ := exists_mul_beta q (x := (pbwBasis q).repr.symm (f.filter fun i => ¬ p i)) fun n j => by
    rw [LinearEquiv.apply_symm_apply]; exact Finsupp.filter_apply_neg _ _ fun h => h rfl
  obtain ⟨z, hz⟩ := exists_mul_gamma q (x := (pbwBasis q).repr.symm (f.filter p)) fun n i => by
    rw [LinearEquiv.apply_symm_apply]
    cases i with
    | zero => exact (Finsupp.filter_apply_pos p f rfl).trans (h n)
    | succ i => exact Finsupp.filter_apply_neg _ _ (Nat.succ_ne_zero i)
  refine ⟨y, z, ?_⟩
  rw [← hy, ← hz, ← map_add, add_comm, Finsupp.filter_pos_add_filter_neg, LinearEquiv.symm_apply_apply]

/-! ### The quotient by `A β + A γ` -/

/-- The coefficient of `α^n` or `δ^(-n)`. -/
theorem repr_mul_alpha (x : A) (n : ℤ) :
    (pbwBasis q).repr (x * α q) (n + 1, 0, 0) = (pbwBasis q).repr x (n, 0, 0) := by
  have key : ∀ i : MonoIdx, (pbwBasis (R := R) q).repr (pbwMono q i * α q) (n + 1, 0, 0) =
      (pbwBasis (R := R) q).repr (pbwMono q i) (n, 0, 0) := by
    have hb : γ q * α (R := R) q = ((q⁻¹ : Rˣ) : R) • (α q * γ q) := gamma_alpha_skew q
    have hb' : β q * α (R := R) q = ((q⁻¹ : Rˣ) : R) • (α q * β q) := beta_alpha_skew q
    rintro ⟨m, i, j⟩
    cases j with
    | succ j =>
      have e : pbwMono (R := R) q (m, i, j + 1) = pbwMono q (m, i, j) * γ q := (pbwMono_mul_gamma q (m, i, j)).symm
      rw [e, repr_mul_gamma_zero, mul_assoc, hb, mul_smul_comm, map_smul, Finsupp.smul_apply, ← mul_assoc,
        repr_mul_gamma_zero, smul_zero]
    | zero =>
      cases i with
      | succ i =>
        have e : pbwMono (R := R) q (m, i + 1, 0) = pbwMono q (m, i, 0) * β q := (pbwMono_mul_beta q (m, i, 0)).symm
        rw [e, repr_mul_beta_zero, mul_assoc, hb', mul_smul_comm, map_smul, Finsupp.smul_apply, ← mul_assoc,
          repr_mul_beta_zero, smul_zero]
      | zero =>
        have single : ∀ a b : ℤ, (pbwBasis (R := R) q).repr (pbwMono q (a, 0, 0)) (b, 0, 0) =
            Finsupp.single a (1 : R) b := fun a b => by
          rw [← pbwBasis_apply, Module.Basis.repr_self]
          exact Finsupp.single_apply_left (f := fun a : ℤ => ((a, 0, 0) : MonoIdx))
            (fun _ _ h => congrArg Prod.fst h) a b 1
        have shift : ∀ a b : ℤ, Finsupp.single (a + 1) (1 : R) (b + 1) = Finsupp.single a (1 : R) b := fun a b =>
          Finsupp.single_apply_left (add_left_injective (1 : ℤ)) a b 1
        rcases Int.eq_nat_or_neg m with ⟨k, rfl | rfl⟩
        · have e : pbwMono (R := R) q ((k : ℤ), 0, 0) * α q = pbwMono q ((k : ℤ) + 1, 0, 0) := by
            rw [← Nat.cast_succ, pbwMono_nat, pbwMono_nat, monoA, monoA, monoY, pow_zero, pow_zero, mul_one, mul_one,
              mul_one, pow_succ]
          rw [e, single, single, shift]
        · cases k with
          | zero =>
            have e : pbwMono (R := R) q (-((0 : ℕ) : ℤ), 0, 0) * α q = pbwMono q (-((0 : ℕ) : ℤ) + 1, 0, 0) := by
              rw [Nat.cast_zero, neg_zero, zero_add, pbwMono_zero, one_mul]
              exact ((pbwMono_nat q 1 0 0).trans (by rw [monoA, monoY, pow_one, pow_zero, pow_zero, mul_one, mul_one])).symm
            rw [e, single, single, shift]
          | succ k =>
            have e : pbwMono (R := R) q (-((k + 1 : ℕ) : ℤ), 0, 0) * α q = pbwMono q (-(k : ℤ), 0, 0) +
                (((q⁻¹ : Rˣ) : R) • (δ q ^ k * β q)) * γ q := by
              rw [pbwMono_neg_nat, pbwMono_neg_nat, monoD, monoD, monoY, pow_zero, pow_zero, mul_one, mul_one, mul_one,
                pow_succ, mul_assoc, det_right', mul_add, mul_one, mul_smul_comm, smul_mul_assoc, mul_assoc]
            have hk : -(k : ℤ) = -((k + 1 : ℕ) : ℤ) + 1 := by rw [Nat.cast_succ]; ring
            rw [e, map_add, Finsupp.add_apply, repr_mul_gamma_zero, add_zero, single, single, hk, shift]
  have : Finsupp.lapply (n + 1, 0, 0) ∘ₗ (pbwBasis q).repr.toLinearMap ∘ₗ LinearMap.mulRight R (α q) =
      Finsupp.lapply (n, 0, 0) ∘ₗ (pbwBasis q).repr.toLinearMap := (pbwBasis q).ext fun i => by
    rw [pbwBasis_apply]; exact key i
  exact LinearMap.congr_fun this x

theorem rightRegular (l : R) : RightRegular l (β (R := R) q) (γ q) (α q) where
  reg₁ _ h := mul_beta_eq_zero q h
  reg₂ _ _ h := mul_gamma_mem_beta q h
  reg₃ x y z h := by
    refine exists_mul_beta_add q fun n => ?_
    have h0 : ∀ m, (pbwBasis q).repr x (m, 0, 0) = l * (pbwBasis q).repr x (m + 1, 0, 0) := fun m => by
      have h1 : x * α q = l • x + (y * β q + z * γ q) := by
        rw [← h, mul_sub, ← Algebra.commutes, ← Algebra.smul_def, add_sub_cancel]
      rw [← repr_mul_alpha, h1, map_add, map_add, map_smul, Finsupp.add_apply, Finsupp.add_apply,
        repr_mul_beta_zero, repr_mul_gamma_zero, add_zero, add_zero, Finsupp.smul_apply, smul_eq_mul]
    have h1 : ∀ k : ℕ, (pbwBasis q).repr x (n, 0, 0) = l ^ k * (pbwBasis q).repr x (n + k, 0, 0) := fun k => by
      induction k with
      | zero => rw [pow_zero, one_mul, Nat.cast_zero, add_zero]
      | succ k ih => rw [ih, h0, ← mul_assoc, ← pow_succ, Nat.cast_succ, add_assoc]
    obtain ⟨k, hk⟩ : ∃ k : ℕ, (pbwBasis q).repr x (n + k, 0, 0) = 0 := by
      by_contra hc
      push_neg at hc
      exact Set.infinite_of_injective_forall_mem (f := fun k : ℕ => ((n + k, 0, 0) : MonoIdx))
        (fun a b hab => by simpa using congrArg Prod.fst hab)
        (fun k => Finsupp.mem_support_iff.2 (hc k)) ((pbwBasis q).repr x).support.finite_toSet
    rw [h1 k, hk, mul_zero]

/-! ### The mirror statement -/

theorem leftRegular (l : R) : LeftRegular l (β (R := R) q) (γ q) (α q) := by
  have hr := rightRegular (R := R) q⁻¹ l
  let e := qInvOpAlgEquiv (R := R) q
  have eβ : e (β q) = op (β q⁻¹) := by simp [e, qInvOpAlgEquiv, qInvPairToOpAlgHom]
  have eγ : e (γ q) = op (γ q⁻¹) := by simp [e, qInvOpAlgEquiv, qInvPairToOpAlgHom]
  have eα : e (α q) = op (α q⁻¹) := by simp [e, qInvOpAlgEquiv, qInvPairToOpAlgHom]
  have eb : ∀ x, unop (e (β q * x)) = unop (e x) * β q⁻¹ := fun x => by rw [map_mul, eβ]; rfl
  have ec : ∀ x, unop (e (γ q * x)) = unop (e x) * γ q⁻¹ := fun x => by rw [map_mul, eγ]; rfl
  have ea : ∀ x, unop (e ((α q - algebraMap R _ l) * x)) = unop (e x) * (α q⁻¹ - algebraMap R _ l) := fun x => by
    rw [map_mul, map_sub, eα, AlgEquiv.commutes]; rfl
  have es : ∀ y : OqSU2 R q⁻¹, unop (e (e.symm (op y))) = y := fun y => by rw [AlgEquiv.apply_symm_apply]; rfl
  have ei : ∀ x y : A, unop (e x) = unop (e y) → x = y := fun x y h => e.injective (unop_injective h)
  refine ⟨fun x h => ei _ _ ?_, fun x y h => ?_, fun x y z h => ?_⟩
  · rw [map_zero, unop_zero]; exact hr.reg₁ _ (by rw [← eb, h, map_zero, unop_zero])
  · obtain ⟨z, hz⟩ := hr.reg₂ (unop (e x)) (unop (e y)) (by rw [← ec, ← eb, h])
    exact ⟨e.symm (op z), ei _ _ (by rw [eb, es, hz])⟩
  · obtain ⟨y', z', h'⟩ := hr.reg₃ (unop (e x)) (unop (e y)) (unop (e z)) (by
      rw [← ea, ← eb, ← ec, h, map_add, unop_add])
    exact ⟨e.symm (op y'), e.symm (op z'), ei _ _ (by rw [map_add, unop_add, eb, ec, es, es, h'])⟩

/-! ### Characters -/

/-- `x - χ (x)` is in the left ideal `A β + A γ + A (α - χ α)`. -/
theorem sub_character_right (χ : A →ₐ[R] R) (hβ : χ (β q) = 0) (hγ : χ (γ q) = 0) (x : A) :
    ∃ y z w, x - algebraMap R A (χ x) = y * β q + z * γ q + w * (α q - algebraMap R A (χ (α q))) := by
  have hαδ : χ (δ q) * χ (α q) = 1 := by
    rw [← map_mul, det_right', map_add, map_one, map_smul, map_mul, hβ, zero_mul, smul_zero, add_zero]
  refine generators_induction q (P := fun x => ∃ y z w, x - algebraMap R A (χ x) =
    y * β q + z * γ q + w * (α q - algebraMap R A (χ (α q)))) (fun r => ⟨0, 0, 0, ?_⟩) ⟨0, 0, 1, ?_⟩ ⟨1, 0, 0, ?_⟩
    ⟨0, 1, 0, ?_⟩ ⟨0, (χ (δ q) * ((q⁻¹ : Rˣ) : R)) • β q, (-χ (δ q)) • δ q, ?_⟩ ?_ ?_ x
  · rw [AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply, sub_self, zero_mul, zero_mul, zero_mul, add_zero,
      add_zero]
  · rw [zero_mul, zero_mul, zero_add, zero_add, one_mul]
  · rw [hβ, map_zero, sub_zero, zero_mul, zero_mul, add_zero, add_zero, one_mul]
  · rw [hγ, map_zero, sub_zero, zero_mul, zero_mul, add_zero, zero_add, one_mul]
  · have hc : χ (α q) * -χ (δ q) = -1 := by rw [mul_neg, mul_comm, hαδ]
    rw [zero_mul, zero_add, mul_sub, smul_mul_assoc, smul_mul_assoc, det_right', ← Algebra.commutes,
      ← Algebra.smul_def, smul_smul, hc, smul_add, smul_smul, neg_mul, neg_smul', neg_smul', neg_smul', one_smul,
      Algebra.algebraMap_eq_smul_one]
    abel
  · rintro x x' ⟨y, z, w, h⟩ ⟨y', z', w', h'⟩
    refine ⟨y + y', z + z', w + w', ?_⟩
    rw [map_add, map_add, add_sub_add_comm, h, h', add_mul, add_mul, add_mul]
    abel
  · rintro x x' ⟨y, z, w, h⟩ ⟨y', z', w', h'⟩
    refine ⟨x * y' + χ x' • y, x * z' + χ x' • z, x * w' + χ x' • w, ?_⟩
    have e : x * x' - algebraMap R A (χ (x * x')) =
        x * (x' - algebraMap R A (χ x')) + χ x' • (x - algebraMap R A (χ x)) := by
      rw [mul_sub, smul_sub, ← Algebra.commutes, ← Algebra.smul_def, map_mul, mul_comm, map_mul, ← Algebra.smul_def]
      abel
    rw [e, h, h', mul_add, mul_add, smul_add, smul_add, add_mul, add_mul, add_mul, smul_mul_assoc, smul_mul_assoc,
      smul_mul_assoc, mul_assoc, mul_assoc, mul_assoc]
    abel

/-- `x - χ (x)` is in the right ideal `β A + γ A + (α - χ α) A`. -/
theorem sub_character_left (χ : A →ₐ[R] R) (hβ : χ (β q) = 0) (hγ : χ (γ q) = 0) (x : A) :
    ∃ y z w, x - algebraMap R A (χ x) = β q * y + γ q * z + (α q - algebraMap R A (χ (α q))) * w := by
  have hαδ : χ (δ q) * χ (α q) = 1 := by
    rw [← map_mul, det_right', map_add, map_one, map_smul, map_mul, hβ, zero_mul, smul_zero, add_zero]
  refine generators_induction q (P := fun x => ∃ y z w, x - algebraMap R A (χ x) =
    β q * y + γ q * z + (α q - algebraMap R A (χ (α q))) * w) (fun r => ⟨0, 0, 0, ?_⟩) ⟨0, 0, 1, ?_⟩ ⟨1, 0, 0, ?_⟩
    ⟨0, 1, 0, ?_⟩ ⟨(χ (δ q) * (q : R)) • γ q, 0, (-χ (δ q)) • δ q, ?_⟩ ?_ ?_ x
  · rw [AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply, sub_self, mul_zero, mul_zero, mul_zero, add_zero,
      add_zero]
  · rw [mul_zero, mul_zero, zero_add, zero_add, mul_one]
  · rw [hβ, map_zero, sub_zero, mul_zero, mul_zero, add_zero, add_zero, mul_one]
  · rw [hγ, map_zero, sub_zero, mul_zero, mul_zero, add_zero, zero_add, mul_one]
  · have hc : χ (α q) * -χ (δ q) = -1 := by rw [mul_neg, mul_comm, hαδ]
    rw [mul_zero, add_zero, sub_mul, mul_smul_comm, mul_smul_comm, det_left', ← Algebra.smul_def, smul_smul, hc,
      smul_add, smul_smul, neg_mul, neg_smul', neg_smul', neg_smul', one_smul, Algebra.algebraMap_eq_smul_one]
    abel
  · rintro x x' ⟨y, z, w, h⟩ ⟨y', z', w', h'⟩
    refine ⟨y + y', z + z', w + w', ?_⟩
    rw [map_add, map_add, add_sub_add_comm, h, h', mul_add, mul_add, mul_add]
    abel
  · rintro x x' ⟨y, z, w, h⟩ ⟨y', z', w', h'⟩
    refine ⟨y * x' + χ x • y', z * x' + χ x • z', w * x' + χ x • w', ?_⟩
    have e : x * x' - algebraMap R A (χ (x * x')) =
        (x - algebraMap R A (χ x)) * x' + χ x • (x' - algebraMap R A (χ x')) := by
      rw [sub_mul, smul_sub, ← Algebra.smul_def, map_mul, map_mul, ← Algebra.smul_def]
      abel
    rw [e, h, h', add_mul, add_mul, smul_add, smul_add, mul_add, mul_add, mul_add, mul_smul_comm, mul_smul_comm,
      mul_smul_comm, mul_assoc, mul_assoc, mul_assoc]
    abel

end QOU.AlgebraicSubstrate.OqSU2
