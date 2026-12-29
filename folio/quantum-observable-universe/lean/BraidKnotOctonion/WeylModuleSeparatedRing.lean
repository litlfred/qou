import BraidKnotOctonion.BoundedTableauCount
import BraidKnotOctonion.SchurWeylSeparatedRing
import MathlibExt.BijectiveModMaximal

/-!
# The Weyl modules are free, over a commutative ring

`R` is a commutative ring, `q` a unit such that `1 + q² + ⋯ + q^{2(k-1)}` is a unit for
`2 ≤ k ≤ m + 1`, and `H = H_{m+1}(q)` acts on `(R^d)^{⊗(m+1)}`. The multiplicity space `M_λ` of the
seminormal module of `λ` is the range of a diagonal matrix unit `E_{bb}`.

* `weylEquiv`, `weyl_module_free`: **`M_λ` is free, with rank the number of semistandard tableaux
  of shape `λ` with entries in `{0, …, d - 1}`.** At `q = 1` this holds for the group algebra of the
  symmetric group, when `(m + 1)!` is a unit.

## The argument

For `x ∈ M_λ` take the coefficients of the translates `E_{Tb} x` at the weakly decreasing words `w`,
for the pairs `(w, T)` such that `w_a = w_{a+1}` only where the entry `a + 1` of `T` is in a later
column than `a`. If all these lie in an ideal `I`, then all coefficients of all `E_{Tb} x` lie in
`I` (`mem_of_sorted`): modulo `I`, the action of `σ_a` on the words and on the tableaux gives
`(q - a_ρ) · (coefficient at (w, T)) = c · (coefficient at (w, s_a T))`, and `q - a_ρ` is a unit.
So the map from `(R^d)^{⊗(m+1)}` to all these coefficients, for all `λ`, is injective modulo each
maximal ideal. The two sides are free of the same rank, by `∑_λ f_λ s_λ(1^d) = d^{m+1}`, so it is
bijective (`MathlibExt.bijective_of_mod_maximal`). It is the direct sum of the maps for the `M_λ`.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SeparatedRing

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.UniformSplitting
open QOU.SchurWeyl.SemisimpleCriterion hiding rep rep_σ rep_qJM repAll repAll_apply repAll_bijective
  repAll_surjective diagAlg isUnit_coupling single_elem_mem single_elem_self_mem
open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd rhoGL rhoGL_σ)
open Module.SplitIsotypic QOU.SchurWeyl.TableauCount

noncomputable section

variable {R : Type*} [CommRing R] {q : Rˣ} {m d : ℕ}

/-- The word `w` decreases weakly, and repeats a letter only where the next entry of `T` moves to a
later column. -/
def Sorted {μ : YoungDiagram} (w : Fin (m + 1) → Fin d)
    (T : SeminormalGeneral.SYT μ (m + 1)) : Prop :=
  Antitone w ∧ ∀ a : Fin m, w a.castSucc = w a.succ → (T.1 a.castSucc).1.2 < (T.1 a.succ).1.2

/-- **The coefficients at the sorted pairs control all others**, modulo any ideal. -/
theorem mem_of_sorted (h : QIntUnits (R := R) q (m + 1)) (I : Ideal R)
    (lam : Nat.Partition (m + 1)) (b : SeminormalGeneral.SYT (partitionShape lam) (m + 1))
    (x : Tensor R d (m + 1))
    (h0 : ∀ w T, Sorted w T → E (wed h) (act d m q) lam T b x w ∈ I) (T w) :
    E (wed h) (act d m q) lam T b x w ∈ I := by
  set v : SeminormalGeneral.SYT (partitionShape lam) (m + 1) → Tensor (R ⧸ I) d (m + 1) :=
    fun T w => Ideal.Quotient.mk I (E (wed h) (act d m q) lam T b x w) with hv
  have hact : ∀ (a : Fin m) T, braidEnd (Ideal.Quotient.mk I q) (Ideal.Quotient.mk I (q⁻¹ : Rˣ)) a
      (v T) = ∑ S, Ideal.Quotient.mk I (gen (partitionShape lam) (scal q)
          a.castSucc a.succ (Pi.single T 1) S) • v S := by
    intro a T
    have e := rep_E (wed h) (act d m q) (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m a) lam T b x
    rw [act, rhoGL_σ] at e
    funext w
    have e' := congrArg (Ideal.Quotient.mk I) (congrFun e w)
    rw [QuantumGL.braidEnd_apply_word, Finset.sum_apply, map_sum] at e'
    rw [QuantumGL.braidEnd_apply_word, Finset.sum_apply]
    refine Eq.trans ?_ (e'.trans (Finset.sum_congr rfl fun S _ => ?_))
    · simp only [hv, act]
      split_ifs <;> simp
    · rw [Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul, map_mul, wed_apply, rep_σ,
        genLin_apply]
      rfl
  suffices hz : ∀ T, v T = 0 from
    Ideal.Quotient.eq_zero_iff_mem.1 (congrFun (hz T) w)
  refine QuantumGL.eq_zero_of_sorted (Ideal.Quotient.mk I q) (Ideal.Quotient.mk I (q⁻¹ : Rˣ)) v
    (fun a T => ?_) (fun T w hw => ?_)
  · rw [hact]
    exact Submodule.sum_mem _ fun S _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨S, rfl⟩)
  -- downward induction on `colSum T`
  obtain ⟨n, hn⟩ : ∃ n, n + colSum T
      = ∑ S : SeminormalGeneral.SYT (partitionShape lam) (m + 1), colSum S :=
    ⟨_, Nat.sub_add_cancel (colSum_le T)⟩
  induction n using Nat.strong_induction_on generalizing T with
  | _ n ih =>
  by_cases hs : Sorted w T
  · exact Ideal.Quotient.eq_zero_iff_mem.2 (h0 w T hs)
  obtain ⟨a, hwa, hca⟩ : ∃ a : Fin m, w a.castSucc = w a.succ ∧
      (T.1 a.succ).1.2 ≤ (T.1 a.castSucc).1.2 := by
    simpa only [Sorted, hw, true_and, not_forall, not_lt, exists_prop] using hs
  have hij : ((a.succ : Fin (m + 1)) : ℕ) = (a.castSucc : Fin (m + 1)) + 1 := by simp
  have hr0 := T.2.rho_ne_zero hij
  have hr1 : rho T.1 a.castSucc a.succ ≠ 1 := by
    intro h1
    have hrow : ¬ ((T.1 a.succ).1.1 ≤ (T.1 a.castSucc).1.1) := fun hr => by
      have := Fin.le_iff_val_le_val.1 (T.2.2 _ _ hr hca); omega
    unfold rho cont at h1
    omega
  have e := congrFun (hact a T) w
  rw [QuantumGL.braidEnd_apply_word, if_pos hwa, Finset.sum_apply, Finset.sum_eq_single T] at e
  · rw [Pi.smul_apply, smul_eq_mul, gen_single_self T hij] at e
    have hu := (isUnit_sub_aR h hr0 hr1 (T.2.natAbs_rho_le le_rfl _ _)).map (Ideal.Quotient.mk I)
    refine (hu.mul_right_eq_zero).1 ?_
    rw [map_sub]
    linear_combination e
  · intro S _ hS
    rw [Pi.smul_apply, smul_eq_mul]
    unfold gen
    rw [Pi.single_eq_of_ne hS, mul_zero, zero_add]
    split_ifs with hs'
    · by_cases hST : (⟨_, hs'⟩ : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) = T
      · have hS' : S.1 = T.1 ∘ Equiv.swap a.castSucc a.succ := by
          rw [← hST]; exact (comp_swap_swap _ _ _).symm
        have hne : (T.1 a.succ).1.2 ≠ (T.1 a.castSucc).1.2 :=
          (SeminormalBridge.rho_ne_of_isStd_swap T.2 hij (hS' ▸ S.2)).2.1.symm
        have hlt := colSum_lt T S a hS' (lt_of_le_of_ne hca hne)
        have := colSum_le S
        rw [ih _ (by omega) S (Nat.sub_add_cancel this), mul_zero]
      · refine (congrArg (fun y : R => Ideal.Quotient.mk I (_ * y) * _) (Pi.single_eq_of_ne hST _)).trans ?_
        rw [mul_zero, map_zero, zero_mul]
    · rw [map_zero, zero_mul]
  · simp

/-! ## The coefficient map -/

variable (d) in
/-- The sorted pairs of a word and a tableau of shape `λ`. -/
abbrev SortedPair (lam : Nat.Partition (m + 1)) : Type :=
  {p : (Fin (m + 1) → Fin d) × SeminormalGeneral.SYT (partitionShape lam) (m + 1) // Sorted p.1 p.2}

theorem card_sortedPair_le' (lam : Nat.Partition (m + 1)) :
    Nat.card (SortedPair d lam) ≤ tabCount (partitionShape lam) d := by
  set e := SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam)
  have hs : ∀ p : SortedPair d lam, IsSortedPair p.1.1 (e.symm p.1.2) := fun p => by
    refine ⟨p.2.1, fun i j hij hw => ?_⟩
    have hjm := j.isLt
    obtain ⟨a, rfl⟩ : ∃ a : Fin m, a.castSucc = i := ⟨⟨i, by omega⟩, rfl⟩
    obtain rfl : j = a.succ := Fin.ext (by simpa using hij)
    have := p.2.2 a hw
    rw [← e.apply_symm_apply p.1.2] at this
    exact this
  refine le_trans (Nat.card_le_card_of_injective (fun p => ⟨(p.1.1, e.symm p.1.2), hs p⟩) ?_)
    (card_sortedPair_le (partitionShape_card_succ lam) d)
  intro p p' hp
  have h1 : (p.1.1, e.symm p.1.2) = (p'.1.1, e.symm p'.1.2) := congrArg Subtype.val hp
  exact Subtype.ext (Prod.ext (Prod.ext_iff.1 h1).1 (e.symm.injective (Prod.ext_iff.1 h1).2))

instance (lam : Nat.Partition (m + 1)) : Fintype (SortedPair d lam) := Fintype.ofFinite _

variable (d m) in
/-- The index of all coefficients: a shape, a tableau, and a sorted pair of this shape. -/
abbrev CoeffIdx : Type :=
  Σ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1)
    × SortedPair d lam

/-- The coefficients of all the `E_{Tk} v` at the sorted pairs `(w, T)`. -/
def coeffMap (h : QIntUnits (R := R) q (m + 1)) :
    Tensor R d (m + 1) →ₗ[R] (CoeffIdx m d → R) :=
  LinearMap.pi fun i => (LinearMap.proj i.2.2.1.1).comp (E (wed h) (act d m q) i.1 i.2.2.1.2 i.2.1)

theorem mem_of_coeffMap (h : QIntUnits (R := R) q (m + 1)) (I : Ideal R)
    (v : Tensor R d (m + 1))
    (hv : ∀ i, coeffMap h v i ∈ I) (w) : v w ∈ I := by
  rw [← sum_E_diag (wed h) (act d m q) v, Finset.sum_apply]
  refine Ideal.sum_mem _ fun lam _ => ?_
  rw [Finset.sum_apply]
  exact Ideal.sum_mem _ fun k _ =>
    mem_of_sorted h I lam k v (fun w T hs => hv ⟨lam, k, ⟨(w, T), hs⟩⟩) k w

theorem card_coeffIdx_le :
    Nat.card (CoeffIdx m d) ≤ Nat.card (Fin (m + 1) → Fin d) := by
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_sigma, Fintype.card_fun,
    Fintype.card_fin, Fintype.card_fin, ← sum_card_mul_tabCount m d,
    ← Equiv.sum_comp (partitionShapeEquiv (m + 1))]
  refine Finset.sum_le_sum fun lam _ => ?_
  rw [Fintype.card_prod]
  refine Nat.mul_le_mul (le_of_eq (Fintype.card_congr
    (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam)).symm)) ?_
  rw [← Nat.card_eq_fintype_card]
  exact card_sortedPair_le' lam

theorem coeffMap_bijective (h : QIntUnits (R := R) q (m + 1)) :
    Function.Bijective (coeffMap (d := d) h) :=
  MathlibExt.bijective_of_mod_maximal _ card_coeffIdx_le (mem_of_coeffMap h)

/-- The number of sorted pairs is the number of semistandard tableaux. -/
theorem card_sortedPair (lam : Nat.Partition (m + 1)) :
    Nat.card (SortedPair d lam) = tabCount (partitionShape lam) d := by
  have hb := coeffMap_bijective (R := ℚ) (d := d) (m := m)
    (qIntUnits_one_iff.2 (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)).isUnit)
  have h1 := (LinearEquiv.ofBijective _ hb).finrank_eq
  rw [Module.finrank_fintype_fun_eq_card, Module.finrank_fintype_fun_eq_card, Fintype.card_fun,
    Fintype.card_fin, Fintype.card_fin, ← sum_card_mul_tabCount m d, Fintype.card_sigma,
    ← Equiv.sum_comp (partitionShapeEquiv (m + 1))] at h1
  simp only [Fintype.card_prod] at h1
  have hc : ∀ mu : Nat.Partition (m + 1), Fintype.card (SeminormalGeneral.SYT (partitionShape mu)
      (m + 1)) = Fintype.card (QOU.Mathlib.StandardYoungTableau (partitionShape mu)) := fun mu =>
    Fintype.card_congr (SeminormalBridge.sytEquivFilling (partitionShape_card_succ mu)).symm
  have h3 := (Finset.sum_eq_sum_iff_of_le fun mu _ => by
    rw [hc mu, ← Nat.card_eq_fintype_card (α := SortedPair d mu)]
    exact Nat.mul_le_mul_left _ (card_sortedPair_le' (d := d) mu)).1 h1.symm lam (Finset.mem_univ _)
  rw [hc lam] at h3
  rw [Nat.card_eq_fintype_card]
  exact Nat.eq_of_mul_eq_mul_left (Fintype.card_pos_iff.2
    (inferInstance : Nonempty (QOU.Mathlib.StandardYoungTableau (partitionShape lam)))) h3

/-! ## The Weyl modules -/

variable (h : QIntUnits (R := R) q (m + 1))
  (b : ∀ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1))

/-- The coefficients of `E_{Tb} x` at the sorted pairs `(w, T)`, for `x ∈ M_λ`. -/
def weylMap (lam : Nat.Partition (m + 1)) :
    M (wed h) (act d m q) b lam →ₗ[R] (SortedPair d lam → R) :=
  LinearMap.pi fun p => (LinearMap.proj p.1.1).comp
    ((E (wed h) (act d m q) lam p.1.2 (b lam)).comp (Submodule.subtype _))

theorem weylMap_bijective (lam : Nat.Partition (m + 1)) :
    Function.Bijective (weylMap (d := d) h b lam) := by
  constructor
  · refine (injective_iff_map_eq_zero _).2 fun x hx => Subtype.ext (funext fun w => ?_)
    have := mem_of_sorted h ⊥ lam (b lam) (x : Tensor R d (m + 1))
      (fun w T hs => (Ideal.mem_bot).2 (congrFun hx ⟨(w, T), hs⟩)) (b lam) w
    rwa [E_of_mem_M _ _ _ x.2, Ideal.mem_bot] at this
  · intro g
    obtain ⟨v, hv⟩ := (coeffMap_bijective (d := d) h).2 fun i =>
      if hi : i.1 = lam then (if i.2.1 = b i.1 then g (hi ▸ i.2.2) else 0) else 0
    refine ⟨⟨E (wed h) (act d m q) lam (b lam) (b lam) v, E_mem_M _ _ _ _ _ _⟩, funext fun p => ?_⟩
    have := congrFun hv ⟨lam, b lam, p⟩
    simp only [dif_pos, if_pos] at this
    refine Eq.trans ?_ this
    show E (wed h) (act d m q) lam p.1.2 (b lam) (E (wed h) (act d m q) lam (b lam) (b lam) v) p.1.1
      = _
    rw [E_E_same]
    rfl

/-- **The Weyl module `M_λ` is free**, with a basis indexed by the semistandard tableaux of shape
`λ` with entries in `{0, …, d - 1}`. -/
theorem weyl_module_free (lam : Nat.Partition (m + 1)) :
    Nonempty (M (wed h) (act d m q) b lam ≃ₗ[R]
      ({T : MajStandardization.Cell (partitionShape lam) → Fin d // IsSemistandard T} → R)) := by
  have hc : Nat.card (SortedPair d lam) = Nat.card
      {T : MajStandardization.Cell (partitionShape lam) → Fin d // IsSemistandard T} :=
    (card_sortedPair lam).trans (card_semistandard _ _).symm
  obtain ⟨e⟩ := Finite.card_eq.1 hc
  exact ⟨(LinearEquiv.ofBijective _ (weylMap_bijective h b lam)).trans
    (LinearEquiv.funCongrLeft R R e.symm)⟩

/-- The rank of `M_λ`, with the hook-content formula. -/
theorem finrank_weyl_module [Nontrivial R] (lam : Nat.Partition (m + 1)) :
    Module.finrank R (M (wed h) (act d m q) b lam) = tabCount (partitionShape lam) d ∧
    Module.finrank R (M (wed h) (act d m q) b lam)
        * ∏ c ∈ (partitionShape lam).cells, QBeta.WenzlWeight.hook (partitionShape lam) c
      = ∏ c ∈ (partitionShape lam).cells, (d + c.2 - c.1) := by
  have h1 : Module.finrank R (M (wed h) (act d m q) b lam) = tabCount (partitionShape lam) d := by
    rw [(LinearEquiv.ofBijective _ (weylMap_bijective h b lam)).finrank_eq,
      Module.finrank_fintype_fun_eq_card, ← Nat.card_eq_fintype_card, card_sortedPair]
  exact ⟨h1, by rw [h1, tabCount_mul_hooks]⟩

end

end QOU.SchurWeyl.SeparatedRing
