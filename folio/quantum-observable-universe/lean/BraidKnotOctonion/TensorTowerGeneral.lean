import BraidKnotOctonion.TensorTowerTrace

/-!
# The knot eigenbasis at general `q`, over a commutative ring

`R` is a commutative ring and `q` a unit of `R` such that `q ^ (2k) - 1` is a unit for
`1 ≤ k ≤ n + 1`, with `n = m + 1`. On `(R²)^{⊗n} ≅ ⊕_λ M_λ ⊗ S_λ`:

* `Tr(K x) = ∑_λ [λ₁ - λ₂ + 1] χ_λ(x)` over the `λ` with at most two rows (`qtr_eq_sum`);
* `Tr(K x) / [2]^n` is the Markov trace with parameter `q² / [2]`, the only one with that
  parameter (`markovFamily`, `markovTrace_unique`);
* at the identity the `λ`-summand is a unit times the number of standard tableaux of shape `λ`,
  for two rows, and `0` for more rows (`weight_isUnit`, `weight_eq_zero`);
* the operators of `U_q(gl₂)` and `U_q(sl₂)` generate the same algebra (`adjoin_gl_eq_sl`).

`knot_eigenbasis_general` collects the statement of `prop:descartes-knot-eigenbasis-general-q`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.TwoRow

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.UniformSplitting
open QOU.SchurWeyl.SemisimpleCriterion hiding rep rep_σ rep_qJM repAll repAll_apply repAll_bijective
  repAll_surjective diagAlg isUnit_coupling single_elem_mem single_elem_self_mem
open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd rhoGL weightEnd weightEnd_apply cartanEnd
  raiseEnd lowerEnd kSl2 sl2GensEnd uqGensCartan content_zero_add_content_one)
open QOU.SchurWeyl.QuantumGL (content)
open QOU.SchurWeyl.SeparatedRing QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.HeckeCoset (MarkovTraceFamily)

noncomputable section

variable {R : Type*} [CommRing R] {q : Rˣ} {m : ℕ}

/-! ## `U_q(gl₂)` and `U_q(sl₂)` generate the same operators -/

theorem cartanEnd_mem (h : SeparatedUpTo (R := R) q (m + 1)) (c : Fin 2 → R) :
    (cartanEnd c : Module.End R (Tensor R 2 (m + 1))) ∈ slAlg (R := R) q m := by
  have e : (cartanEnd c : Module.End R (Tensor R 2 (m + 1)))
      = ∑ j ∈ Finset.range (m + 2), (c 0 ^ j * c 1 ^ (m + 1 - j)) • weightEnd ![j, m + 1 - j] := by
    refine LinearMap.ext fun v => funext fun a => ?_
    have ha := content_zero_add_content_one a
    have hc : ∀ j, content a = ![j, m + 1 - j] ↔ j = content a 0 := fun j =>
      ⟨fun h => by rw [h]; rfl, fun h => by
        subst h; funext y; fin_cases y
        · rfl
        · show content a 1 = m + 1 - content a 0; omega⟩
    rw [LinearMap.sum_apply, Finset.sum_apply, Finset.sum_eq_single (content a 0)]
    · rw [LinearMap.smul_apply, Pi.smul_apply, weightEnd_apply, if_pos ((hc _).2 rfl)]
      show (∏ k, c (a k)) * v a = _ • v a
      rw [smul_eq_mul]
      congr 1
      rw [show m + 1 - content a 0 = content a 1 by omega]
      rw [QuantumGL.prod_eq_prod_pow_content, Fin.prod_univ_two]
    · intro j _ hj
      rw [LinearMap.smul_apply, Pi.smul_apply, weightEnd_apply, if_neg fun h => hj ((hc j).1 h),
        smul_zero]
    · intro h; exact absurd (Finset.mem_range.2 (by omega)) h
  rw [e]
  refine Subalgebra.sum_mem _ fun j hj => Subalgebra.smul_mem _ (weightEnd_mem h ?_) _
  have := Finset.mem_range.1 hj
  show j + (m + 1 - j) = m + 1
  omega

theorem adjoin_gl_eq_sl (h : SeparatedUpTo (R := R) q (m + 1)) :
    Algebra.adjoin R (uqGensCartan (d := 2) (q : R) ((q⁻¹ : Rˣ) : R) m) = slAlg (R := R) q m := by
  refine le_antisymm (Algebra.adjoin_le ?_) (Algebra.adjoin_mono ?_)
  · rintro X (⟨i, j, hij, hX⟩ | ⟨c, rfl⟩)
    · obtain rfl : i = 0 := Fin.ext (by have := j.2; simp only [Fin.val_zero]; omega)
      obtain rfl : j = 1 := Fin.ext hij
      rcases hX with rfl | rfl
      · exact Algebra.subset_adjoin (Or.inl rfl)
      · exact Algebra.subset_adjoin (Or.inr (Or.inl rfl))
    · exact cartanEnd_mem h c
  · rintro X (rfl | rfl | rfl | rfl)
    · exact Or.inl ⟨0, 1, rfl, Or.inl rfl⟩
    · exact Or.inl ⟨0, 1, rfl, Or.inr rfl⟩
    · exact Or.inr ⟨_, rfl⟩
    · exact Or.inr ⟨_, rfl⟩

/-! ## The weights of the trace -/

/-- `[λ₁ - λ₂ + 1]`, the trace of `K` on `M_λ`; it is `0` for more than two rows. -/
def weight (q : Rˣ) (lam : Nat.Partition (m + 1)) : R :=
  if (partitionShape lam).colLen 0 ≤ 2 then
    ∑ k : Fin (rowD lam + 1), ((q ^ ((rowD lam : ℤ) - 2 * (k : ℕ)) : Rˣ) : R) else 0

theorem weight_eq_zero {lam : Nat.Partition (m + 1)} (hl : 2 < (partitionShape lam).colLen 0) :
    weight (R := R) q lam = 0 := if_neg (by omega)

theorem weight_isUnit (hq : ∀ k : ℕ, 0 < k → k ≤ m + 2 → IsUnit ((q : R) ^ (2 * k) - 1))
    {lam : Nat.Partition (m + 1)} (hl : (partitionShape lam).colLen 0 ≤ 2) :
    IsUnit (weight (R := R) q lam) := by
  have hc := (twoRows hl).card
  have h1 := hq (rowD lam + 1) (by omega) (by omega)
  rw [weight, if_pos hl]
  generalize rowD lam = d at h1 ⊢
  -- `q^d [d+1] (q² - 1) = q^{2(d+1)} - 1`
  have e : (q : R) ^ (2 * (d + 1)) - 1
      = (∑ k : Fin (d + 1), ((q ^ ((d : ℤ) - 2 * (k : ℕ)) : Rˣ) : R))
        * ((q : R) ^ d * ((q : R) ^ 2 - 1)) := by
    have h2 : (∑ k : Fin (d + 1), ((q ^ ((d : ℤ) - 2 * (k : ℕ)) : Rˣ) : R)) * (q : R) ^ d
        = ∑ k ∈ Finset.range (d + 1), ((q : R) ^ 2) ^ k := by
      rw [← Finset.sum_range_reflect, Finset.sum_range, Finset.sum_mul]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [← pow_mul, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_mul,
        ← zpow_natCast q d, ← zpow_add, ← zpow_natCast]
      congr 2
      have := k.2
      push_cast [show (k : ℕ) ≤ d + 1 - 1 by omega]
      omega
    rw [← mul_assoc, h2, geom_sum_mul, ← pow_mul]
  rw [e] at h1
  exact isUnit_of_mul_isUnit_left h1

/-- The character of `S_λ`. -/
def character (h : SeparatedUpTo (R := R) q (m + 1)) (lam : Nat.Partition (m + 1)) :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₗ[R] R where
  toFun x := ∑ T, rep h.qIntUnits (partitionShape lam) x (Pi.single T 1) T
  map_add' x y := by simp [Finset.sum_add_distrib]
  map_smul' r x := by simp [Finset.mul_sum]

theorem character_apply (h : SeparatedUpTo (R := R) q (m + 1)) (lam : Nat.Partition (m + 1))
    (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :
    character h lam x = ∑ T, rep h.qIntUnits (partitionShape lam) x (Pi.single T 1) T := rfl

theorem character_one (h : SeparatedUpTo (R := R) q (m + 1)) (lam : Nat.Partition (m + 1)) :
    character h lam 1
      = (Fintype.card (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) : R) := by
  rw [character_apply]
  simp

theorem trace_eq_sum {ι M : Type*} [Fintype ι] [DecidableEq ι]
    [AddCommGroup M] [Module R M]
    (B : Module.Basis ι R M) (f : Module.End R M) :
    LinearMap.trace R M f = ∑ i, B.repr (f (B i)) i := by
  exact (LinearMap.trace_eq_matrix_trace R B f).trans
    (Finset.sum_congr rfl fun i _ => LinearMap.toMatrix_apply _ _ _ _ _)

theorem sum_smul_single {ι M : Type*} [Fintype ι] [DecidableEq ι] [AddCommGroup M] [Module R M]
    (r : ι → R) (S : ι) (v : M) : ∑ T, r T • (Pi.single S v : ι → M) T = r S • v := by
  rw [Finset.sum_eq_single S (fun U _ hU => by rw [Pi.single_eq_of_ne hU, smul_zero])
    (fun h => absurd (Finset.mem_univ _) h), Pi.single_eq_same]

theorem tra_eq_trace (L : Module.End R (Tensor R 2 (m + 1))) :
    tra L = LinearMap.trace R _ L := by
  rw [trace_eq_sum (Pi.basisFun R (Fin (m + 1) → Fin 2)), tra_apply]
  exact Finset.sum_congr rfl fun a _ => by rw [Pi.basisFun_apply, Pi.basisFun_repr]

attribute [local irreducible] mult

theorem sum_smul_zero {ι M : Type*} [Fintype ι] [AddCommGroup M] [Module R M] (r : ι → R) :
    ∑ T, r T • (0 : ι → M) T = 0 := Finset.sum_eq_zero fun T _ => smul_zero (r T)

/-- `K x` on the vector of `M_λ ⊗ S_λ` with the single coordinate `v` at the tableau `S`, for `v` an
eigenvector of `K`. -/
theorem Kop_act_single (h : SeparatedUpTo (R := R) q (m + 1))
    {Φ : (Π lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1) →
        mult (R := R) q lam) ≃ₗ[R] Tensor R 2 (m + 1)}
    (h3 : ∀ (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) f, act 2 m q x (Φ f) = Φ fun lam S =>
        ∑ T, rep h.qIntUnits (partitionShape lam) x (Pi.single T 1) S • f lam T)
    (h4 : ∀ u : Module.End R (Tensor R 2 (m + 1)), (∀ x, act 2 m q x * u = u * act 2 m q x) →
        ∀ f g, (∀ lam S, (g lam S : Tensor R 2 (m + 1)) = u (f lam S)) → u (Φ f) = Φ g)
    (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) (lam : Nat.Partition (m + 1))
    (S : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) (v : mult (R := R) q lam) (c : R)
    (hv : Kop q (m + 1) (v : Tensor R 2 (m + 1)) = c • (v : Tensor R 2 (m + 1))) :
    (Kop q (m + 1) * act 2 m q x) (Φ (Pi.single lam (Pi.single S v))) = Φ (Pi.single lam fun T =>
      (c * rep h.qIntUnits (partitionShape lam) x (Pi.single S 1) T) • v) := by
  rw [Module.End.mul_apply, h3]
  refine h4 _ Kop_comm _ _ fun mu T => ?_
  by_cases hmu : mu = lam
  · subst hmu
    have e1 := sum_smul_single (fun U => rep h.qIntUnits (partitionShape mu) x (Pi.single U 1) T) S v
    have e2 : (Pi.single mu (Pi.single S v) : Π nu : Nat.Partition (m + 1),
        SeminormalGeneral.SYT (partitionShape nu) (m + 1) → mult (R := R) q nu) mu
          = Pi.single S v := Pi.single_eq_same _ _
    rw [Pi.single_eq_same, e2, e1, Submodule.coe_smul, Submodule.coe_smul, map_smul, hv, smul_smul,
      mul_comm]
  · have e1 := sum_smul_zero (M := mult (R := R) q mu)
      (fun U => rep h.qIntUnits (partitionShape mu) x (Pi.single U 1) T)
    have e2 : (Pi.single lam (Pi.single S v) : Π nu : Nat.Partition (m + 1),
        SeminormalGeneral.SYT (partitionShape nu) (m + 1) → mult (R := R) q nu) mu
          = 0 := Pi.single_eq_of_ne hmu _
    rw [Pi.single_eq_of_ne hmu, e2, e1, Submodule.coe_zero, map_zero]
    rfl

/-- **The quantum trace is the sum of the characters with weights `[λ₁ - λ₂ + 1]`.** -/
theorem qtr_eq_sum (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :
    qtr q m x = ∑ lam, weight q lam * character h lam x := by
  obtain ⟨Φ, h3, h4⟩ := exists_isotypic h
  have hB : ∀ lam : Nat.Partition (m + 1), ∃ (n : ℕ) (B : Module.Basis (Fin n) R (mult (R := R) q lam))
      (c : Fin n → R), (∀ k, Kop q (m + 1) (B k : Tensor R 2 (m + 1)) = c k • (B k)) ∧
        ∑ k, c k = weight q lam := by
    intro lam
    by_cases hl : (partitionShape lam).colLen 0 ≤ 2
    · obtain ⟨B, -, hB⟩ := exists_weight_basis h h2 hl
      exact ⟨_, B, _, fun k => (hB k).2, by rw [weight, if_pos hl]⟩
    · haveI : Subsingleton (mult (R := R) q lam) := by
        rw [mult_eq_bot (by omega)]; infer_instance
      exact ⟨0, Module.Basis.empty _, 0, fun k => k.elim0, by
        rw [weight_eq_zero (by omega)]; simp⟩
  choose n B c hB hc using hB
  let b := Pi.basis fun lam : Nat.Partition (m + 1) =>
    Pi.basis fun _ : SeminormalGeneral.SYT (partitionShape lam) (m + 1) => B lam
  have hb : ∀ lam S k, (b ⟨lam, S, k⟩) = Pi.single lam (Pi.single S (B lam k)) := by
    intro lam S k
    simp only [b, Pi.basis_apply]
  rw [qtr_apply, tra_eq_trace, trace_eq_sum (b.map Φ), Fintype.sum_sigma]
  refine Finset.sum_congr rfl fun lam _ => ?_
  rw [Fintype.sum_sigma, character_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun S _ => ?_
  rw [← hc, Finset.sum_mul]
  refine Finset.sum_congr rfl fun k _ => ?_
  have e := Kop_act_single h h3 h4 x lam S (B lam k) (c lam k) (hB lam k)
  rw [← hb] at e
  rw [Module.Basis.map_apply, e, Module.Basis.map_repr, LinearEquiv.trans_apply,
    LinearEquiv.symm_apply_apply]
  simp [b, Pi.basis_repr]

/-! ## The Markov trace -/

theorem qtr_one : ∀ n : ℕ, qtr (R := R) q n 1 = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1) := by
  intro n
  induction n with
  | zero =>
    rw [qtr_apply, map_one, mul_one, tra_apply, ← (Equiv.funUnique (Fin 1) (Fin 2)).symm.sum_comp]
    simp [Kop_apply, kSl2, add_comm]
  | succ n ih => rw [← map_one (heckeIncl R _ _ n), qtr_incl, ih, ← pow_succ']

/-- **`Tr(K x) / [2]^n` is a Markov trace**, with parameter `q² / [2]`. -/
def markovFamily (q : Rˣ) (u : Rˣ) (hu : (u : R) = (q : R) + ((q⁻¹ : Rˣ) : R)) :
    MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) (((u⁻¹ : Rˣ) : R) * (q : R) ^ 2) where
  tr n := (((u⁻¹ : Rˣ) : R) ^ (n + 1)) • qtr q n
  tr_one n := by
    rw [LinearMap.smul_apply, qtr_one, ← hu, smul_eq_mul, ← mul_pow, Units.inv_mul, one_pow]
  tr_cyclic n x y := by rw [LinearMap.smul_apply, LinearMap.smul_apply, qtr_cyclic]
  tr_incl n x := by
    rw [LinearMap.smul_apply, LinearMap.smul_apply, qtr_incl, ← hu, smul_eq_mul, smul_eq_mul]
    linear_combination (((u⁻¹ : Rˣ) : R) ^ (n + 1) * qtr q n x) * Units.inv_mul u
  tr_markov n x := by
    rw [LinearMap.smul_apply, LinearMap.smul_apply, qtr_markov, smul_eq_mul, smul_eq_mul]
    ring

/-! ## The summands -/

/-- The projection of the tensor power onto its `λ`-summand: the action of the central idempotent of
`H_{m+1}(q)` that is `1` on `S_λ` and `0` on the other `S_μ`. -/
def proj (h : SeparatedUpTo (R := R) q (m + 1)) (lam : Nat.Partition (m + 1)) :
    Module.End R (Tensor R 2 (m + 1)) := act 2 m q ((splitting h.qIntUnits).symm (Pi.single lam 1))

theorem sum_proj (h : SeparatedUpTo (R := R) q (m + 1)) (v : Tensor R 2 (m + 1)) :
    ∑ lam, proj h lam v = v := by
  have e : ∑ lam : Nat.Partition (m + 1), proj h lam = 1 := by
    unfold proj
    rw [← map_sum, ← map_sum]
    have := Finset.univ_sum_single (1 : Blocks R m)
    exact (congrArg _ (congrArg _ this)).trans (by rw [map_one, map_one])
  have := LinearMap.congr_fun e v
  rwa [LinearMap.sum_apply] at this

theorem proj_isotypic (h : SeparatedUpTo (R := R) q (m + 1))
    {Φ : (Π lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1) →
        mult (R := R) q lam) ≃ₗ[R] Tensor R 2 (m + 1)}
    (hΦ : ∀ (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) f, act 2 m q x (Φ f) = Φ fun lam S =>
        ∑ T, rep h.qIntUnits (partitionShape lam) x (Pi.single T 1) S • f lam T)
    (lam : Nat.Partition (m + 1)) (f) : proj h lam (Φ f) = Φ (Pi.single lam (f lam)) := by
  have e : ∀ nu, rep h.qIntUnits (partitionShape nu) ((splitting h.qIntUnits).symm (Pi.single lam 1))
      = (Pi.single lam 1 : Blocks R m) nu := fun nu =>
    congrFun ((splitting h.qIntUnits).apply_symm_apply (Pi.single lam 1)) nu
  rw [proj, hΦ]
  refine congrArg Φ (funext fun mu => funext fun S => ?_)
  rw [e]
  by_cases hmu : mu = lam
  · subst hmu
    simp [Pi.single_apply, ite_smul]
  · rw [Pi.single_eq_of_ne hmu, Pi.single_eq_of_ne hmu]
    simp

theorem proj_eq_zero (h : SeparatedUpTo (R := R) q (m + 1)) {lam : Nat.Partition (m + 1)}
    (hl : 2 < (partitionShape lam).colLen 0) : proj h lam = 0 := by
  obtain ⟨Φ, h3, -⟩ := exists_isotypic h
  haveI : Subsingleton (mult (R := R) q lam) := by
    rw [mult_eq_bot hl]; infer_instance
  refine LinearMap.ext fun v => ?_
  obtain ⟨f, rfl⟩ := Φ.surjective v
  rw [proj_isotypic h h3, Subsingleton.elim (f lam) 0, Pi.single_zero, map_zero]
  rfl

/-- **The direct limit is spanned by the two-row summands**, for any transition maps. -/
theorem directLimit_eq_sum_proj (h : ∀ i, SeparatedUpTo (R := R) q (i + 1))
    (f : ∀ i j : ℕ, i ≤ j → Tensor R 2 (i + 1) →ₗ[R] Tensor R 2 (j + 1))
    (z : Module.DirectLimit (fun i => Tensor R 2 (i + 1)) f) :
    ∃ (k : ℕ) (w : Nat.Partition (k + 1) → Tensor R 2 (k + 1)),
      z = ∑ lam, Module.DirectLimit.of R ℕ (fun i => Tensor R 2 (i + 1)) f k (w lam) ∧
      (∀ lam, proj (h k) lam (w lam) = w lam) ∧
      ∀ lam, 2 < (partitionShape lam).colLen 0 → w lam = 0 := by
  obtain ⟨k, v, rfl⟩ := Module.DirectLimit.exists_of z
  refine ⟨k, fun lam => proj (h k) lam v, ?_, fun lam => ?_, fun lam hl => ?_⟩
  · rw [← map_sum, sum_proj]
  · obtain ⟨Φ, h3, -⟩ := exists_isotypic (h k)
    obtain ⟨g, rfl⟩ := Φ.surjective v
    show proj (h k) lam (proj (h k) lam (Φ g)) = proj (h k) lam (Φ g)
    rw [proj_isotypic (h k) h3, proj_isotypic (h k) h3, Pi.single_eq_same]
  · show proj (h k) lam v = 0
    rw [proj_eq_zero (h k) hl]; rfl

/-- **The knot eigenbasis at general `q`.** `R` is a commutative ring, `q` a unit of `R` such that
`q^{2k} - 1` is a unit for `1 ≤ k ≤ n + 1`, and `n = m + 1`. The last two parts: the direct limit, when the hypothesis holds for
every `n`, and the case of a field. -/
theorem knot_eigenbasis_general (hq : ∀ k : ℕ, 0 < k → k ≤ m + 2 →
      IsUnit ((q : R) ^ (2 * k) - 1)) :
    ∃ (h : SeparatedUpTo (R := R) q (m + 1)) (u : Rˣ) (_ : (u : R) = (q : R) + ((q⁻¹ : Rˣ) : R)),
    -- `V^{⊗n} ≅ ⊕_λ M_λ ⊗ S_λ`, for `H_n(q)` and for `U_q(sl₂)`
    (∃ Φ : (Π lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1) →
        mult (R := R) q lam) ≃ₗ[R] Tensor R 2 (m + 1),
      (∀ (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) f, act 2 m q x (Φ f) = Φ fun lam S =>
        ∑ T, rep h.qIntUnits (partitionShape lam) x (Pi.single T 1) S • f lam T) ∧
      (∀ u ∈ slAlg (R := R) q m, ∀ f g,
        (∀ lam S, (g lam S : Tensor R 2 (m + 1)) = u (f lam S)) → u (Φ f) = Φ g) ∧
      ∀ lam f, proj h lam (Φ f) = Φ (Pi.single lam (f lam))) ∧
    -- only the partitions with at most two rows occur
    (Nontrivial R → ∀ lam : Nat.Partition (m + 1),
      mult (R := R) q lam = ⊥ ↔ 2 < (partitionShape lam).colLen 0) ∧
    -- `U_q(gl₂)` and `U_q(sl₂)` have the same image
    Algebra.adjoin R (uqGensCartan (d := 2) (q : R) ((q⁻¹ : Rˣ) : R) m) = slAlg (R := R) q m ∧
    -- it acts on `M_λ` by all endomorphisms, independently of the other `M_μ`
    (∀ (lam : Nat.Partition (m + 1)) (f : Module.End R (mult (R := R) q lam)),
      ∃ u ∈ slAlg (R := R) q m, (∀ x : mult (R := R) q lam, u x = f x) ∧
        ∀ mu, mu ≠ lam → ∀ x ∈ mult (R := R) q mu, u x = 0) ∧
    -- `M_λ` is free with a weight basis `v, Fv, …, F^d v`, `d = λ₁ - λ₂`, `Ev = 0`
    (∀ lam : Nat.Partition (m + 1), (partitionShape lam).colLen 0 ≤ 2 →
      ∃ B : Module.Basis (Fin (rowD lam + 1)) R (mult (R := R) q lam),
        raiseEnd (q : R) ((q⁻¹ : Rˣ) : R) (m + 1) 0 1 (B 0 : Tensor R 2 (m + 1)) = 0 ∧
        ∀ k : Fin (rowD lam + 1),
          cartanEnd (kSl2 ((q⁻¹ : Rˣ) : R) (q : R)) (B k : Tensor R 2 (m + 1))
            = ((q ^ ((rowD lam : ℤ) - 2 * (k : ℕ)) : Rˣ) : R) • (B k : Tensor R 2 (m + 1))) ∧
    -- every Markov trace with parameter `q² / [2]` is `Tr(K x) / [2]^n`, the sum of its components
    (∀ T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) (((u⁻¹ : Rˣ) : R) * (q : R) ^ 2), ∀ x,
      T.tr m x = ((u⁻¹ : Rˣ) : R) ^ (m + 1)
          * LinearMap.trace R _ (cartanEnd (kSl2 ((q⁻¹ : Rˣ) : R) (q : R)) * act 2 m q x) ∧
      T.tr m x = ∑ lam, ((u⁻¹ : Rˣ) : R) ^ (m + 1) * (weight q lam * character h lam x)) ∧
    -- there is exactly one of them on the whole tower
    (∃ T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) (((u⁻¹ : Rˣ) : R) * (q : R) ^ 2),
      ∀ T' : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) (((u⁻¹ : Rˣ) : R) * (q : R) ^ 2),
        ∀ k x, T'.tr k x = T.tr k x) ∧
    -- at the identity a component is a unit times the number of standard tableaux, or `0`
    (∀ lam : Nat.Partition (m + 1),
      ((partitionShape lam).colLen 0 ≤ 2 → ∃ w : Rˣ,
        ((u⁻¹ : Rˣ) : R) ^ (m + 1) * (weight q lam * character h lam 1)
          = w * (Fintype.card (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) : R)) ∧
      (2 < (partitionShape lam).colLen 0 →
        ((u⁻¹ : Rˣ) : R) ^ (m + 1) * (weight q lam * character h lam 1) = 0)) ∧
    -- the summands with at most two rows span
    (∀ v : Tensor R 2 (m + 1), ∑ lam, proj h lam v = v) ∧
    (∀ lam : Nat.Partition (m + 1), 2 < (partitionShape lam).colLen 0 → proj h lam = 0) ∧
    -- so a component of the trace at the identity is nonzero exactly for two rows and `f^λ ≠ 0`
    (∀ lam : Nat.Partition (m + 1), ((u⁻¹ : Rˣ) : R) ^ (m + 1) * (weight q lam * character h lam 1) ≠ 0 ↔
      (partitionShape lam).colLen 0 ≤ 2 ∧
        (Fintype.card (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) : R) ≠ 0) ∧
    -- if the hypothesis holds for every `n`, the summands span the direct limit
    ((∀ k : ℕ, 0 < k → IsUnit ((q : R) ^ (2 * k) - 1)) →
      ∃ h' : ∀ i, SeparatedUpTo (R := R) q (i + 1),
        ∀ (f : ∀ i j : ℕ, i ≤ j → Tensor R 2 (i + 1) →ₗ[R] Tensor R 2 (j + 1))
          (z : Module.DirectLimit (fun i => Tensor R 2 (i + 1)) f),
          ∃ (k : ℕ) (w : Nat.Partition (k + 1) → Tensor R 2 (k + 1)),
            z = ∑ lam, Module.DirectLimit.of R ℕ (fun i => Tensor R 2 (i + 1)) f k (w lam) ∧
            (∀ lam, proj (h' k) lam (w lam) = w lam) ∧
            ∀ lam, 2 < (partitionShape lam).colLen 0 → w lam = 0) ∧
    -- over a field: the hypothesis, simplicity, no maps between different summands, detection
    (IsField R →
      ((∀ k : ℕ, 0 < k → q ^ k ≠ 1) → ∀ k : ℕ, 0 < k → IsUnit ((q : R) ^ (2 * k) - 1)) ∧
      (∀ (lam : Nat.Partition (m + 1)) (x y : mult (R := R) q lam), x ≠ 0 →
        ∃ u ∈ slAlg (R := R) q m, u x = y) ∧
      (∀ lam mu : Nat.Partition (m + 1), lam ≠ mu → ∀ φ : mult (R := R) q lam →ₗ[R] mult (R := R) q mu,
        (∀ u ∈ slAlg (R := R) q m, ∀ x x' : mult (R := R) q lam, u x = x' → u (φ x) = φ x') → φ = 0) ∧
      (CharZero R → ∀ lam : Nat.Partition (m + 1), (partitionShape lam).colLen 0 ≤ 2 →
        ((u⁻¹ : Rˣ) : R) ^ (m + 1) * (weight q lam * character h lam 1) ≠ 0)) := by
  obtain ⟨h, -, -, -, -, hB, hU⟩ := tensor_tower_decomposition (R := R) (q := q) (m := m)
    fun k hk hk' => hq k hk (by omega)
  have h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
    have h3 := hq 2 (by omega) (by omega)
    have e : (q : R) ^ (2 * 2) - 1 = ((q : R) + ((q⁻¹ : Rˣ) : R)) * (q * ((q : R) ^ 2 - 1)) := by
      linear_combination (1 - (q : R) ^ 2) * Units.inv_mul q
    rw [e] at h3
    exact isUnit_of_mul_isUnit_left h3
  obtain ⟨u, hu⟩ := h2
  have hT : ∀ T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) (((u⁻¹ : Rˣ) : R) * (q : R) ^ 2),
      ∀ x, T.tr m x = ((u⁻¹ : Rˣ) : R) ^ (m + 1) * qtr q m x := fun T x =>
    HeckeCoset.markovTrace_unique T (markovFamily q u hu) m x
  have h1 : ∀ lam : Nat.Partition (m + 1), (partitionShape lam).colLen 0 ≤ 2 → ∃ w : Rˣ,
      ((u⁻¹ : Rˣ) : R) ^ (m + 1) * (weight q lam * character h lam 1)
        = w * (Fintype.card (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) : R) := fun lam hl => by
    obtain ⟨w, hw⟩ := weight_isUnit hq hl
    refine ⟨u⁻¹ ^ (m + 1) * w, ?_⟩
    rw [character_one, ← hw, Units.val_mul, Units.val_pow_eq_pow_val, mul_assoc]
  have h0 : ∀ lam : Nat.Partition (m + 1), 2 < (partitionShape lam).colLen 0 →
      ((u⁻¹ : Rˣ) : R) ^ (m + 1) * (weight q lam * character h lam 1) = 0 := fun lam hl => by
    rw [weight_eq_zero hl, zero_mul, mul_zero]
  have hne : ∀ lam : Nat.Partition (m + 1),
      ((u⁻¹ : Rˣ) : R) ^ (m + 1) * (weight q lam * character h lam 1) ≠ 0 ↔
        (partitionShape lam).colLen 0 ≤ 2 ∧
          (Fintype.card (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) : R) ≠ 0 := fun lam => by
    by_cases hl : (partitionShape lam).colLen 0 ≤ 2
    · obtain ⟨w, hw⟩ := h1 lam hl
      rw [hw, ne_eq, Units.mul_right_eq_zero]
      exact ⟨fun h => ⟨hl, h⟩, And.right⟩
    · exact ⟨fun h => absurd (h0 lam (not_le.1 hl)) h, fun h => absurd h.1 hl⟩
  refine ⟨h, u, hu, ?_, fun _ lam => ⟨fun h0 => ?_, mult_eq_bot⟩, adjoin_gl_eq_sl h, hU,
    fun lam hl => ?_, fun T x => ⟨?_, ?_⟩, ⟨markovFamily q u hu, fun T' => HeckeCoset.markovTrace_unique T' _⟩,
    fun lam => ⟨h1 lam, h0 lam⟩,
    sum_proj h, fun lam hl => proj_eq_zero h hl, hne, fun hq' => ?_, fun hF => ⟨?_, ?_, ?_, ?_⟩⟩
  · obtain ⟨Φ, h3, h4⟩ := exists_isotypic h
    exact ⟨Φ, h3, fun u hu => h4 u (comm_sl hu), proj_isotypic h h3⟩
  · by_contra hl
    obtain ⟨B, -⟩ := hB lam (by omega)
    haveI : Subsingleton (mult (R := R) q lam) := by rw [h0]; infer_instance
    exact B.ne_zero 0 (Subsingleton.elim _ _)
  · obtain ⟨B, h3, h4⟩ := hB lam hl
    exact ⟨B, h3, fun k => (h4 k).2⟩
  · rw [hT, qtr_apply, tra_eq_trace]; rfl
  · rw [hT, qtr_eq_sum h ⟨u, hu⟩, Finset.mul_sum]
  · have h' : ∀ i, SeparatedUpTo (R := R) q (i + 1) := fun i =>
      (tensor_tower_decomposition (R := R) (q := q) (m := i) fun k hk _ => hq' k hk).choose
    exact ⟨h', fun f z => directLimit_eq_sum_proj h' f z⟩
  · intro hr k hk
    have h3 : (q : R) ^ (2 * k) - 1 ≠ 0 := sub_ne_zero.2 fun e =>
      hr (2 * k) (by omega) (Units.ext (by rw [Units.val_pow_eq_pow_val]; exact e))
    obtain ⟨b, hb⟩ := hF.mul_inv_cancel h3
    exact isUnit_of_mul_eq_one _ b hb
  · intro lam x y hx
    by_cases hl : (partitionShape lam).colLen 0 ≤ 2
    · obtain ⟨B, -⟩ := hB lam hl
      obtain ⟨i, hi⟩ : ∃ i, B.repr x i ≠ 0 := by
        by_contra hc
        push_neg at hc
        exact hx (B.repr.map_eq_zero_iff.1 (Finsupp.ext hc))
      obtain ⟨c, hc⟩ := hF.mul_inv_cancel hi
      obtain ⟨u, hu, h3, -⟩ := hU lam ((c • B.coord i).smulRight y)
      refine ⟨u, hu, (h3 x).trans (congrArg Subtype.val ?_)⟩
      rw [LinearMap.smulRight_apply, LinearMap.smul_apply, Module.Basis.coord_apply, smul_eq_mul, mul_comm, hc,
        one_smul]
    · haveI : Subsingleton (mult (R := R) q lam) := by rw [mult_eq_bot (not_le.1 hl)]; infer_instance
      exact absurd (Subsingleton.elim _ _) hx
  · intro lam mu hne φ hφ
    obtain ⟨u, hu, h3, h4⟩ := hU lam LinearMap.id
    refine LinearMap.ext fun x => Subtype.ext ?_
    rw [← hφ u hu x x (h3 x), h4 mu hne.symm _ (φ x).2]
    rfl
  · intro _ lam hl
    haveI := nonempty_SYT lam
    exact (hne lam).2 ⟨hl, Nat.cast_ne_zero.2 Fintype.card_ne_zero⟩

end

end QOU.SchurWeyl.TwoRow
