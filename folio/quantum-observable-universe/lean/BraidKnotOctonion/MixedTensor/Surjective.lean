import BraidKnotOctonion.MixedTensor.HighestWeight
import BraidKnotOctonion.MixedTensor.Transpose
import HeckeTemperleyLieb.HeckeInclusion

/-!
# The two-sided Hecke algebra gives all operators that commute with `U_q(gl_d)`

`K` is any field and `q ≠ 0` is not a root of unity.

* `com_word_le`, `com_dword_le`: the operators on `V^{⊗n}` and on `W^{⊗n}` that commute with `U_q(gl_d)` are polynomials in
  the braidings (quantum Schur–Weyl duality).
* `com_le_gen`: on `V^{⊗m} ⊗ W^{⊗n}` they are in the algebra `gen` of the braidings and `e = coev ∘ ev`.
* `act_surjective`: so the representation of the two-sided Hecke algebra maps onto them.

The proof is by induction on `n`. Let `μ⁺ = μ − n` (truncated). For `|μ⁺| < m` the element `e` is not `0` on the
highest-weight vectors of weight `μ`, and all their endomorphisms come from operators `T e T'`, which are in `gen` by
`mul_e_mul_mem`. For `|μ⁺| = m` the highest-weight vectors are those of the two factors, and their endomorphisms come from
products of operators on the factors.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL QOU.SchurWeyl
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
open GenericParameter QOU.Braiding.JimboCoproduct

variable {K : Type*} [Field K] {d : ℕ} {m n : ℕ}

theorem NotRootOfUnity.inv {q : K} (hgen : NotRootOfUnity q) : NotRootOfUnity q⁻¹ := fun m hm h => by
  rw [inv_pow, inv_eq_one] at h; exact hgen m hm h

section Main

variable [NeZero d] {q : K} (hq : q ≠ 0) (hgen : NotRootOfUnity q)

include hq hgen

theorem com_word_le : ∀ n, com (word (d := d) q q⁻¹ n) ≤ Algebra.adjoin K (Set.range fun i => brd q q⁻¹ n i)
  | 0 => fun T _ => by
    have h : T = algebraMap K _ (T (fun _ => 1) Fin.elim0) := LinearMap.ext fun v => funext fun a => by
      have h1 : ∀ a : Fin 0 → Fin d, a = Fin.elim0 := fun a => Subsingleton.elim _ _
      rw [Module.algebraMap_end_apply, h1 a, Pi.smul_apply, smul_eq_mul]
      rw [show v = v Fin.elim0 • (fun _ => 1 : (Fin 0 → Fin d) → K) from funext fun a => by
        rw [h1 a, Pi.smul_apply, smul_eq_mul, mul_one], map_smul]
      simp only [Pi.smul_apply, smul_eq_mul, mul_one]; ring
    rw [h]; exact Subalgebra.algebraMap_mem _ _
  | M + 1 => fun T hT => by
    obtain ⟨a, ha⟩ := exists_hecke hq hgen M (Summand.refl _) ⟨T, hT⟩
    have h1 : T = jimboEnd (mul_inv_cancel₀ hq) a := by
      rw [← QOU.SkewHowe.rhoGL_eq_jimboEnd]; exact ha.symm
    have h2 : a ∈ Algebra.adjoin K (Set.range (Hecke.σ K q q⁻¹ M)) := by
      rw [HeckeInclusion.adjoin_range_σ_eq_top]; trivial
    have h3 : Algebra.adjoin K (Set.range (Hecke.σ K q q⁻¹ M)) ≤
        (Algebra.adjoin K (Set.range fun i => brd (d := d) q q⁻¹ (M + 1) i)).comap (jimboEnd (mul_inv_cancel₀ hq)) := by
      refine Algebra.adjoin_le ?_
      rintro _ ⟨i, rfl⟩
      refine (Subalgebra.mem_comap _ _ _).2 ?_
      rw [jimboEnd_σ, ← brd_eq]
      exact Algebra.subset_adjoin ⟨i, rfl⟩
    rw [h1]
    exact h3 h2

theorem com_dword_le (n : ℕ) : com (dword (d := d) q q⁻¹ n) ≤ Algebra.adjoin K (Set.range fun i => brd q⁻¹ q n i) := by
  intro T hT
  have h1 := com_word_le (d := d) (inv_ne_zero hq) (NotRootOfUnity.inv hgen) n
  rw [inv_inv] at h1
  refine h1 ⟨hT.dn, hT.up, wt_of_exponent (κ := content) (κ' := content) (fun h a => prod_eq_prod_pow_content h a)
    (fun h a => prod_eq_prod_pow_content h a) fun a b hab => funext fun x => ?_⟩
  have h2 := congrFun (exponent_of_wt (dword_wt q q⁻¹) (dword_wt q q⁻¹) (isUnit_iff_ne_zero.mpr hq)
    (notRootOfUnity_iff_genericUnits.1 hgen) (fun h _ v => hT.wt h v) hab) x
  simp only [exponent_eq] at h2
  have := content_le a x
  have := content_le b x
  omega

theorem adjoinV_mem_gen {f : Module.End K (Tensor K d m)} (hf : f ∈ com (word q q⁻¹ m)) :
    opV K d m n f ∈ gen d q q⁻¹ m n := by
  have h : Algebra.adjoin K (Set.range fun i => brd (d := d) q q⁻¹ m i) ≤ (gen d q q⁻¹ m n).comap (opV K d m n) :=
    Algebra.adjoin_le (by rintro _ ⟨i, rfl⟩; exact brdV_mem_gen i)
  exact h (com_word_le hq hgen m hf)

theorem adjoinW_mem_gen {f : Module.End K (Tensor K d n)} (hf : f ∈ com (dword q q⁻¹ n)) :
    opW K d m n f ∈ gen d q q⁻¹ m n := by
  have h : Algebra.adjoin K (Set.range fun i => brd (d := d) q⁻¹ q n i) ≤ (gen d q q⁻¹ m n).comap (opW K d m n) :=
    Algebra.adjoin_le (by rintro _ ⟨i, rfl⟩; exact brdW_mem_gen i)
  exact h (com_dword_le hq hgen n hf)

omit [NeZero d] in
theorem qfac_inv : (qfac q (d - 1))⁻¹ * qfac q (d - 1) = 1 :=
  inv_mul_cancel₀ (prod_ne_zero_iff.2 fun k _ => sum_pow_ne_zero (q := Units.mk0 q hq) hgen (Nat.succ_ne_zero k))

/-- **The endomorphisms of the highest-weight vectors of weight `μ`, `|μ⁺| = m`, come from the two factors.** -/
theorem exists_top (T : com (mixed (d := d) q q⁻¹ m n)) {μ : Fin d → ℕ} (hs : ∑ x, (μ x - n) = m) :
    ∃ b ∈ gen d q q⁻¹ m n, (∀ v ∈ hw (mixed q q⁻¹ m n) μ, b v = T.1 v) ∧
      ∀ ν ≠ μ, ∑ x, (ν x - n) = m → ∀ v ∈ hw (mixed q q⁻¹ m n) ν, b v = 0 := by
  set α : Fin d → ℕ := fun x => μ x - n with hα
  set β : Fin d → ℕ := fun x => n - (n - μ x) with hβ
  obtain ⟨πA, hA⟩ := LinearMap.exists_leftInverse_of_injective (hw (word (d := d) q q⁻¹ m) α).subtype (Submodule.ker_subtype _)
  obtain ⟨πB, hB⟩ := LinearMap.exists_leftInverse_of_injective (hw (dword (d := d) q q⁻¹ n) β).subtype (Submodule.ker_subtype _)
  haveI : DecidableEq (Fin m → Fin d) := inferInstance
  choose E hE using fun a a' : Fin m → Fin d => exists_isMU hq hgen (Summand.refl (word (d := d) q q⁻¹ m)) α (πA (Pi.single a 1))
    (LinearMap.proj a' ∘ₗ (hw (word (d := d) q q⁻¹ m) α).subtype)
  choose F hF using fun b b' : Fin n → Fin d => exists_isMU hq hgen (dwordSummand (d := d) (mul_inv_cancel₀ hq) (qfac_inv hq hgen) n)
    β (πB (Pi.single b 1)) (LinearMap.proj b' ∘ₗ (hw (dword (d := d) q q⁻¹ n) β).subtype)
  refine ⟨∑ p : (Fin m → Fin d) × (Fin n → Fin d), ∑ r : (Fin m → Fin d) × (Fin n → Fin d),
    T.1 (Pi.single r 1) p • (opV K d m n (E p.1 r.1).1 * opW K d m n (F p.2 r.2).1),
    sum_mem fun p _ => sum_mem fun r _ => Subalgebra.smul_mem _
      (mul_mem (adjoinV_mem_gen hq hgen (E p.1 r.1).2) (adjoinW_mem_gen hq hgen (F p.2 r.2).2)) _, fun v hv => ?_,
    fun ν hν hs' v hv => ?_⟩
  · obtain ⟨h1, h2⟩ := rows_of_top (mul_inv_cancel₀ hq)
      (notRootOfUnity_iff_genericUnits.1 hgen) hs hv
    obtain ⟨h1', h2'⟩ := rows_of_top (mul_inv_cancel₀ hq)
      (notRootOfUnity_iff_genericUnits.1 hgen) hs (T.2.map_hw hv)
    have h3 : ∀ (p r : (Fin m → Fin d) × (Fin n → Fin d)), opV K d m n (E p.1 r.1).1 (opW K d m n (F p.2 r.2).1 v) =
        fun s => v r * ((πA (Pi.single p.1 1) : Tensor K d m) s.1 * (πB (Pi.single p.2 1) : Tensor K d n) s.2) := by
      rintro ⟨a, b⟩ ⟨a', b'⟩
      funext ⟨x, y⟩
      have h4 : ∀ x', opW K d m n (F b b').1 v (x', y) = (πB (Pi.single b 1) : Tensor K d n) y * v (x', b') := fun x' => by
        rw [opW_apply]
        refine (congrFun ((hF b b').apply ⟨_, h2 x'⟩) y).trans ?_
        exact mul_comm _ _
      rw [opV_apply]
      simp only [h4]
      rw [show (fun x' => (πB (Pi.single b 1) : Tensor K d n) y * v (x', b')) =
        (πB (Pi.single b 1) : Tensor K d n) y • fun x' => v (x', b') from rfl, map_smul, Pi.smul_apply, smul_eq_mul]
      rw [show (E a a').1 (fun x' => v (x', b')) x = v (a', b') * (πA (Pi.single a 1) : Tensor K d m) x from
        congrFun ((hE a a').apply ⟨_, h1 b'⟩) x]
      ring
    funext ⟨x, y⟩
    have h5 : ∀ (u : Tensor K d m) (hu : u ∈ hw (word q q⁻¹ m) α) x,
        ∑ a, u a * (πA (Pi.single a 1) : Tensor K d m) x = u x := fun u hu x => by
      refine (apply_eq_sum ((hw (word (d := d) q q⁻¹ m) α).subtype ∘ₗ πA) u x).symm.trans ?_
      exact congrFun (congrArg Subtype.val (LinearMap.congr_fun hA ⟨u, hu⟩)) x
    have h6 : ∀ (u : Tensor K d n) (hu : u ∈ hw (dword q q⁻¹ n) β) x,
        ∑ a, u a * (πB (Pi.single a 1) : Tensor K d n) x = u x := fun u hu x => by
      refine (apply_eq_sum ((hw (dword (d := d) q q⁻¹ n) β).subtype ∘ₗ πB) u x).symm.trans ?_
      exact congrFun (congrArg Subtype.val (LinearMap.congr_fun hB ⟨u, hu⟩)) x
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, Module.End.mul_apply, h3, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    have h7 : ∀ p : (Fin m → Fin d) × (Fin n → Fin d), ∑ r, T.1 (Pi.single r 1) p *
        (v r * ((πA (Pi.single p.1 1) : Tensor K d m) x * (πB (Pi.single p.2 1) : Tensor K d n) y)) =
        T.1 v p * ((πA (Pi.single p.1 1) : Tensor K d m) x * (πB (Pi.single p.2 1) : Tensor K d n) y) := fun p => by
      rw [apply_eq_sum T.1 v p, sum_mul]
      exact sum_congr rfl fun r _ => by ring
    simp only [h7]
    rw [Fintype.sum_prod_type_right]
    have h8 : ∀ b, ∑ a, T.1 v (a, b) * ((πA (Pi.single a 1) : Tensor K d m) x * (πB (Pi.single b 1) : Tensor K d n) y) =
        T.1 v (x, b) * (πB (Pi.single b 1) : Tensor K d n) y := fun b => by
      rw [← h5 _ (h1' b) x, sum_mul]
      exact sum_congr rfl fun a _ => by ring
    simp only [h8]
    exact h6 _ (h2' x) y
  · obtain ⟨h1, h2⟩ := rows_of_top (mul_inv_cancel₀ hq)
      (notRootOfUnity_iff_genericUnits.1 hgen) hs' hv
    have h3 : ∀ p r : (Fin m → Fin d) × (Fin n → Fin d),
        opV K d m n (E p.1 r.1).1 (opW K d m n (F p.2 r.2).1 v) = 0 := fun p r => by
      by_cases h : (fun x => ν x - n) = α
      · have h4 : (fun x => n - (n - ν x)) ≠ β := fun h5 => hν (funext fun x => by
          have h6 := congrFun h x
          have h7 := congrFun h5 x
          simp only [hα, hβ] at h6 h7
          omega)
        have h5 : opW K d m n (F p.2 r.2).1 v = 0 := funext fun ⟨x, y⟩ =>
          congrFun (congrArg Subtype.val (LinearMap.congr_fun ((hF p.2 r.2).2 _ h4) ⟨_, h2 x⟩)) y
        rw [h5, map_zero]
      · have h5 : opV K d m n (E p.1 r.1).1 v = 0 := funext fun ⟨x, y⟩ =>
          congrFun (congrArg Subtype.val (LinearMap.congr_fun ((hE p.1 r.1).2 _ h) ⟨_, h1 y⟩)) x
        rw [← Module.End.mul_apply, (opV_opW _ _).eq, Module.End.mul_apply, h5, map_zero]
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, Module.End.mul_apply, h3, smul_zero, sum_const_zero]

omit [NeZero d] in
/-- The weights of highest-weight vectors in a summand of a tensor power are dominant. -/
theorem isDom_of_hw {A : Type*} {S : URep K d A} : ∀ {N : ℕ} (_ : Summand S (word q q⁻¹ N)) {μ : Fin d → ℕ}, hw S μ ≠ ⊥ → IsDom μ
  | 0, e, μ, h => by
    have h0 : μ = 0 := by
      by_contra hne; exact h (hw_word_zero_ne hq hgen e hne)
    subst h0; exact fun _ _ _ => le_rfl
  | M + 1, e, μ, h => by
    refine isDom_of_ne_bot q hq (sub_inv_ne_zero_of_notRootOfUnity hq hgen) hgen M μ fun h1 => h ?_
    refine (Submodule.eq_bot_iff _).2 fun v hv => ?_
    have h2 := e.inc_hom.map_hw hv
    rw [hw_word_of hq hgen, h1, Submodule.mem_bot] at h2
    rw [← e.prj_inc v, h2, map_zero]

omit [NeZero d] in
/-- The size of the weight of a highest-weight vector. -/
theorem sum_weight {μ : Fin d → ℕ} {v : (Fin m → Fin d) × (Fin n → Fin d) → K} (hv : v ∈ hw (mixed q q⁻¹ m n) μ)
    (hv0 : v ≠ 0) : ∑ x, μ x + n = m + d * n ∧ ∑ x, (μ x - n) ≤ m ∧ ∀ x, μ x ≤ m + n := by
  obtain ⟨⟨a, b⟩, hab⟩ := Function.ne_iff.1 hv0
  have h1 := fun x => weight_of_mem (mul_inv_cancel₀ hq)
    (notRootOfUnity_iff_genericUnits.1 hgen) hv hab x
  refine ⟨?_, ?_, fun x => ?_⟩
  · have h2 := sum_congr (rfl : (univ : Finset (Fin d)) = univ) fun x _ => h1 x
    rwa [sum_add_distrib, sum_add_distrib, sum_content, sum_content, sum_const, card_univ, Fintype.card_fin, smul_eq_mul] at h2
  · refine (sum_le_sum fun x _ => ?_).trans (sum_content a).le
    have := h1 x; omega
  · have := h1 x
    have := content_le a x
    omega

/-- **The endomorphisms of the highest-weight vectors of weight `μ`, `|μ⁺| < m`, come from the ideal of `e`.** -/
theorem lower_mem (H : com (mixed (d := d) q q⁻¹ (m + 1) n) ≤ gen d q q⁻¹ (m + 1) n) {μ : Fin d → ℕ}
    (hs : ∑ x, (μ x - (n + 1)) < m + 1) (u : hw (mixed (d := d) q q⁻¹ (m + 1) (n + 1)) μ) (hu : (u : (Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → K) ≠ 0)
    (φ : hw (mixed (d := d) q q⁻¹ (m + 1) (n + 1)) μ →ₗ[K] K)
    (E : com (mixed (d := d) q q⁻¹ (m + 1) (n + 1))) (hE : IsMU E μ u φ) :
    E.1 ∈ gen d q q⁻¹ (m + 1) (n + 1) := by
  have hqi := mul_inv_cancel₀ hq
  have hd := sum_pow_ne_zero (q := Units.mk0 q hq) hgen (NeZero.ne d)
  have S := mixedSummand (d := d) hqi (qfac_inv hq hgen) (m + 1) (n + 1)
  have hsum := (sum_weight hq hgen u.2 hu).1
  have hdom : IsDom μ := isDom_of_hw hq hgen S fun h => hu ((Submodule.mem_bot K).1 (h.le u.2))
  obtain ⟨s, hs1⟩ : ∃ s, m = ∑ x, (μ x - (n + 1)) + s := ⟨m - ∑ x, (μ x - (n + 1)), by omega⟩
  have hs2 : n = ∑ x, (n + 1 - μ x) + s := by
    have h1 : ∑ x, (μ x + (n + 1 - μ x)) = ∑ x, ((μ x - (n + 1)) + (n + 1)) := sum_congr rfl fun x _ => by omega
    rw [sum_add_distrib, sum_add_distrib, sum_const, card_univ, Fintype.card_fin, smul_eq_mul] at h1
    omega
  obtain ⟨x, hx, hx0⟩ := exists_e_ne_zero (mul_inv_cancel₀ hq)
    (notRootOfUnity_iff_genericUnits.1 hgen) (α := fun x => μ x - (n + 1)) (β := fun x => n + 1 - μ x) (μ := μ)
    (fun i j hij => Nat.sub_le_sub_right (hdom i j hij) _) (fun i j hij => Nat.sub_le_sub_left (hdom i j hij) _) hs1 hs2
    fun x => by
      have h1 : n + 1 - μ x ≤ ∑ x, (n + 1 - μ x) := single_le_sum (f := fun x => n + 1 - μ x) (fun _ _ => Nat.zero_le _) (mem_univ x)
      simp only
      omega
  obtain ⟨p, hp⟩ := Function.ne_iff.1 hx0
  let e : com (mixed (d := d) q q⁻¹ (m + 1) (n + 1)) := ⟨con0 K d q (m + 1) (n + 1), con0_mem hqi _ _⟩
  obtain ⟨T, hT⟩ := exists_isMU hq hgen S μ u ((con0 K d q (m + 1) (n + 1) x p)⁻¹ • (LinearMap.proj p ∘ₗ (hw _ μ).subtype))
  obtain ⟨T', hT'⟩ := exists_isMU hq hgen S μ ⟨x, hx⟩ φ
  have h1 : IsMU (T * e * T') μ u φ := by
    refine ⟨LinearMap.ext fun y => ?_, fun ν hν => by rw [map_mul, hT'.2 ν hν, mul_zero]⟩
    rw [map_mul, map_mul, hT.1, hT'.1]
    simp only [Module.End.mul_apply, LinearMap.smulRight_apply, map_smul, LinearMap.smul_apply, LinearMap.comp_apply]
    have h2 : (LinearMap.proj p : ((Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → K) →ₗ[K] K)
        ((hw _ μ).subtype (hwEnd _ μ e ⟨x, hx⟩)) = con0 K d q (m + 1) (n + 1) x p := rfl
    rw [h2, smul_eq_mul, inv_mul_cancel₀ hp, one_smul]
  rw [hE.unique hq hgen S h1]
  exact mul_e_mul_mem (isUnit_iff_ne_zero.mpr hq) (notRootOfUnity_iff_genericUnits.1 hgen) hqi H
    (isUnit_iff_ne_zero.mpr hd) T.2 T'.2

theorem lower_mem' (H : ∀ k < n, ∀ m, com (mixed (d := d) q q⁻¹ m k) ≤ gen d q q⁻¹ m k) {μ : Fin d → ℕ}
    (hs : ∑ x, (μ x - n) < m) (u : hw (mixed (d := d) q q⁻¹ m n) μ) (hu : (u : (Fin m → Fin d) × (Fin n → Fin d) → K) ≠ 0)
    (φ : hw (mixed (d := d) q q⁻¹ m n) μ →ₗ[K] K) (E : com (mixed (d := d) q q⁻¹ m n)) (hE : IsMU E μ u φ) :
    E.1 ∈ gen d q q⁻¹ m n := by
  match m, n with
  | 0, _ => exact absurd hs (Nat.not_lt_zero _)
  | _ + 1, 0 =>
    have h1 := (sum_weight hq hgen u.2 hu).1
    simp only [Nat.sub_zero] at hs
    omega
  | m + 1, n + 1 => exact lower_mem hq hgen (H n (Nat.lt_succ_self n) (m + 1)) hs u hu φ E hE

omit [NeZero d] hgen in
theorem gen_le_com (m n : ℕ) : gen d q q⁻¹ m n ≤ com (mixed q q⁻¹ m n) := by
  refine Algebra.adjoin_le ?_
  rintro _ ((⟨i, rfl⟩ | ⟨j, rfl⟩) | rfl)
  · exact brd_mem (mul_inv_cancel₀ hq) m n i
  · exact brd_mem' (mul_inv_cancel₀ hq) m n j
  · exact con0_mem (mul_inv_cancel₀ hq) m n

/-- **Every operator on the mixed tensor space that commutes with `U_q(gl_d)` is in the algebra of the braidings and `e`.** -/
theorem com_le_gen (n m : ℕ) : com (mixed (d := d) q q⁻¹ m n) ≤ gen d q q⁻¹ m n := by
  induction n using Nat.strong_induction_on generalizing m with
  | _ n ih =>
  intro T hT
  have S := mixedSummand (d := d) (mul_inv_cancel₀ hq) (qfac_inv hq hgen) m n
  let W : Finset (Fin d → ℕ) := Fintype.piFinset fun _ => range (m + n + 1)
  have hW : ∀ μ ∉ W, hw (mixed (d := d) q q⁻¹ m n) μ = ⊥ := fun μ hμ => (Submodule.eq_bot_iff _).2 fun v hv => by
    by_contra hv0
    exact hμ (Fintype.mem_piFinset.2 fun x => mem_range.2 (Nat.lt_succ_of_le ((sum_weight hq hgen hv hv0).2.2 x)))
  choose! b hb hb1 hb2 using fun (μ : Fin d → ℕ) (hs : ∑ x, (μ x - n) = m) => exists_top hq hgen ⟨T, hT⟩ hs
  let B := ∑ μ ∈ W with ∑ x, (μ x - n) = m, b μ
  have hB : B ∈ gen d q q⁻¹ m n := sum_mem fun μ hμ => hb μ (mem_filter.1 hμ).2
  have hBT : ∀ μ, ∑ x, (μ x - n) = m → ∀ v ∈ hw (mixed (d := d) q q⁻¹ m n) μ, B v = T v := fun μ hs v hv => by
    by_cases hμ : μ ∈ W
    · change (∑ μ ∈ W with ∑ x, (μ x - n) = m, b μ) v = _
      rw [LinearMap.sum_apply, sum_eq_single_of_mem μ (mem_filter.2 ⟨hμ, hs⟩) fun ν hν hne =>
        hb2 ν (mem_filter.1 hν).2 μ (Ne.symm hne) hs v hv]
      exact hb1 μ hs v hv
    · rw [(Submodule.mem_bot K).1 ((hW μ hμ).le hv), map_zero, map_zero]
  let T' : com (mixed (d := d) q q⁻¹ m n) := ⟨T, hT⟩ - ⟨B, gen_le_com hq m n hB⟩
  have h1 : T' ∈ (Subalgebra.toSubmodule (gen d q q⁻¹ m n)).comap (com (mixed (d := d) q q⁻¹ m n)).val.toLinearMap := by
    refine mem_of_isMU hq hgen S W hW _ T' fun μ _ h0 u φ E hE => ?_
    change E.1 ∈ gen d q q⁻¹ m n
    by_cases hu : (u : (Fin m → Fin d) × (Fin n → Fin d) → K) = 0
    · have h2 : E = 0 := eq_zero_of_hwEnd hq hgen S E fun ν => by
        by_cases hν : ν = μ
        · subst hν
          rw [hE.1, show u = 0 from Subtype.ext hu]
          exact LinearMap.ext fun x => smul_zero _
        · exact hE.2 ν hν
      rw [h2]; exact zero_mem _
    · obtain ⟨-, h3, -⟩ := sum_weight hq hgen u.2 hu
      have h4 : ∑ x, (μ x - n) ≠ m := fun hs => h0 <| LinearMap.ext fun v => Subtype.ext <| by
        change T v - B v = 0
        rw [hBT μ hs v v.2, sub_self]
      have h5 := lt_of_le_of_ne h3 h4
      exact lower_mem' hq hgen ih h5 u hu φ E hE
  have h2 : T = T'.1 + B := (sub_add_cancel T B).symm
  rw [h2]
  exact add_mem h1 hB

end Main

variable [NeZero d]

/-- **The two-sided Hecke algebra maps onto the operators on the mixed tensor space that commute with `U_q(gl_d)`.** -/
theorem act_surjective (q : Kˣ) (hgen : NotRootOfUnity (q : K)) (m n : ℕ) : Function.Surjective (act d q m n) := by
  rintro ⟨T, hT⟩
  have hq := q.ne_zero
  have hqi : ((q⁻¹ : Kˣ) : K) = (q : K)⁻¹ := Units.val_inv_eq_inv_val q
  have h1 : gen d (q : K) ((q⁻¹ : Kˣ) : K) m n ≤ (act d q m n).range.map (com (mixed (d := d) (q : K) ((q⁻¹ : Kˣ) : K) m n)).val := by
    refine Algebra.adjoin_le ?_
    rintro _ ((⟨i, rfl⟩ | ⟨j, rfl⟩) | rfl)
    · by_cases hi : i + 1 < m
      · refine ⟨_, ⟨((q⁻¹ : Kˣ) : K) • TwoHecke.g (q ^ 2) d m n i, rfl⟩, ?_⟩
        change (act d q m n _).1 = _
        rw [map_smul]
        change _ • (act d q m n _).1 = _
        rw [act_g q hi, gOp, smul_smul, Units.inv_mul, one_smul]
      · change opV K d m n (brd _ _ m i) ∈ _
        rw [brd_of_not hi, map_one]; exact one_mem _
    · by_cases hj : j + 1 < n
      · refine ⟨_, ⟨(q : K) • TwoHecke.gsi (q ^ 2) d m n j, rfl⟩, ?_⟩
        change (act d q m n _).1 = _
        rw [map_smul]
        change _ • (act d q m n _).1 = _
        rw [act_gsi q hj, smul_smul, Units.mul_inv, one_smul]
      · change opW K d m n (brd _ _ n j) ∈ _
        rw [brd_of_not hj, map_one]; exact one_mem _
    · match m, n with
      | 0, _ => exact zero_mem _
      | _ + 1, 0 => exact zero_mem _
      | m + 1, n + 1 => exact ⟨_, ⟨TwoHecke.e (q ^ 2) d (m + 1) (n + 1), rfl⟩, act_e q (Nat.succ_pos m) (Nat.succ_pos n)⟩
  have h2 : T ∈ gen d (q : K) ((q⁻¹ : Kˣ) : K) m n := by
    rw [hqi] at hT ⊢; exact com_le_gen hq hgen n m hT
  obtain ⟨S, ⟨a, rfl⟩, h3⟩ := h1 h2
  exact ⟨a, Subtype.ext h3⟩

end QOU.SchurWeyl.MixedTensor
