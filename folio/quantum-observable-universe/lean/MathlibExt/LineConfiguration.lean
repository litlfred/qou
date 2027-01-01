import MathlibExt.AlternatingClasses
import MathlibExt.ManyUnits
import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
import Mathlib.Algebra.Module.Submodule.Pointwise
import Mathlib.RingTheory.OrzechProperty

/-!
# Configurations of lines in general position

Let `E` be a free module of rank `N` over a commutative ring `R`. A tuple of lines in `E` is in general position
if any `m ≤ N` of its members are spanned by `m` members of a basis of `E`.

* `LineConfiguration.lines`: the configurations of lines in general position, for the group `GL(E)`.
* `LineConfiguration.generalPosition`: if `R` has many units, a line can be added to finitely many
  configurations.
* `LineConfiguration.exists_smul_eq`, `LineConfiguration.exists_smul_eq_succ`: `GL(E)` acts transitively on the
  configurations of `n` lines for `n ≤ N + 1`.
-/

open AlternatingChains Submodule Module
open scoped Pointwise

universe u

namespace LineConfiguration

variable {R E : Type u} [CommRing R] [AddCommGroup E] [Module R E]

theorem smul_span_singleton (g : LinearMap.GeneralLinearGroup R E) (v : E) :
    g • (R ∙ v) = R ∙ (g • v) := by
  exact (Submodule.smul_span g {v}).trans (congrArg (span R) Set.smul_set_singleton)

/-- As many vectors as the rank that span the module are a basis. -/
theorem exists_basis_eq {ι : Type*} [Finite ι] (b : Basis ι R E) (v : ι → E) (hv : ⊤ ≤ span R (Set.range v)) :
    ∃ b' : Basis ι R E, ⇑b' = v := by
  have hs : Function.Surjective (b.constr R v) := by
    rw [← LinearMap.range_eq_top, Basis.constr_range]
    exact top_le_iff.1 hv
  have := Module.Finite.of_basis b
  have hi := OrzechProperty.injective_of_surjective_endomorphism _ hs
  exact ⟨b.map (LinearEquiv.ofBijective _ ⟨hi, hs⟩), funext fun i => b.constr_basis R v i⟩

/-- A member of a basis can be replaced by a vector whose coordinate there is a unit. -/
theorem exists_basis_update {ι : Type*} [Finite ι] [DecidableEq ι] (b : Basis ι R E) (p : ι) (v : E)
    (hv : IsUnit (b.repr v p)) : ∃ b' : Basis ι R E, ⇑b' = Function.update b p v := by
  refine exists_basis_eq b _ ?_
  have := Fintype.ofFinite ι
  let W := span R (Set.range (Function.update b p v))
  have h₁ (j : ι) (hj : j ≠ p) : b j ∈ W := subset_span ⟨j, Function.update_of_ne hj _ _⟩
  have h₂ : v ∈ W := subset_span ⟨p, Function.update_self _ _ _⟩
  obtain ⟨c, hc⟩ := hv.exists_left_inv
  have h₃ : b p ∈ W := by
    have e : b.repr v p • b p = v - ∑ j ∈ Finset.univ.erase p, b.repr v j • b j := by
      rw [eq_sub_iff_add_eq, Finset.add_sum_erase _ (fun j => b.repr v j • b j) (Finset.mem_univ p),
        b.sum_repr]
    have : b p = c • (v - ∑ j ∈ Finset.univ.erase p, b.repr v j • b j) := by
      rw [← e, smul_smul, hc, one_smul]
    rw [this]
    exact smul_mem _ _ (sub_mem h₂ (Submodule.sum_mem _ fun j hj => smul_mem _ _ (h₁ j (Finset.ne_of_mem_erase hj))))
  rw [← b.span_eq, span_le]
  rintro _ ⟨j, rfl⟩
  by_cases hj : j = p
  · rw [hj]; exact h₃
  · exact h₁ j hj

variable (N : ℕ)

/-- The members of `x` with indices in `s` are spanned by distinct members of a basis of `N` vectors. -/
def IsFrame {n : ℕ} (x : Fin n → Submodule R E) (s : Finset (Fin n)) : Prop :=
  ∃ (b : Basis (Fin N) R E) (e : Fin n → Fin N), Set.InjOn e s ∧ ∀ i ∈ s, x i = R ∙ b (e i)

variable (R E) in
/-- **The configurations of lines in general position.** -/
def lines : Config (LinearMap.GeneralLinearGroup R E) (Submodule R E) where
  S n := {x | ∀ s : Finset (Fin n), s.card ≤ N → IsFrame N x s}
  smul_mem g x hx s hs := by
    obtain ⟨b, e, he, h⟩ := hx s hs
    refine ⟨b.map (LinearMap.GeneralLinearGroup.toLinearEquiv g), e, he, fun i hi => ?_⟩
    rw [Pi.smul_apply, h i hi, smul_span_singleton]
    rfl
  perm_mem σ x hx s hs := by
    obtain ⟨b, e, he, h⟩ := hx (s.map σ.toEmbedding) (by rwa [Finset.card_map])
    exact ⟨b, e ∘ σ, fun i hi j hj hij => σ.injective (he (Finset.mem_map_of_mem _ hi)
      (Finset.mem_map_of_mem _ hj) hij), fun i hi => h _ (Finset.mem_map_of_mem _ hi)⟩
  face_mem i x hx s hs := by
    obtain ⟨b, e, he, h⟩ := hx (s.map i.succAboveEmb) (by rwa [Finset.card_map])
    exact ⟨b, e ∘ i.succAbove, fun j hj l hl hjl => i.succAbove_right_injective
      (he (Finset.mem_map_of_mem i.succAboveEmb hj) (Finset.mem_map_of_mem i.succAboveEmb hl) hjl),
      fun j hj => h _ (Finset.mem_map_of_mem i.succAboveEmb hj)⟩

variable {N}

/-- The lines spanned by distinct members of a basis are in general position. -/
theorem span_basis_mem {n : ℕ} (b : Basis (Fin N) R E) (e : Fin n ↪ Fin N) :
    (fun i => R ∙ b (e i)) ∈ (lines R E N).S n := fun _ _ => ⟨b, e, e.injective.injOn, fun _ _ => rfl⟩

/-- **A line can be added to finitely many configurations**, if `R` has many units. -/
theorem generalPosition [ManyUnits R] (hN : 0 < N) : (lines R E N).GeneralPosition := by
  intro n s hs hsS
  rcases s.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact ⟨⊥, fun x hx => absurd hx (Set.notMem_empty x)⟩
  obtain ⟨b₀, -⟩ := hsS hx₀ ∅ (Nat.zero_le N)
  have h (x : s) (t : {t : Finset (Fin n) // t.card < N}) : ∃ (b : Basis (Fin N) R E) (e : Fin n → Fin N)
      (p : Fin N), Set.InjOn e t.1 ∧ (∀ i ∈ t.1, x.1 i = R ∙ b (e i)) ∧ ∀ i ∈ t.1, e i ≠ p := by
    obtain ⟨b, e, he, h⟩ := hsS x.2 t.1 t.2.le
    obtain ⟨p, hp⟩ : ∃ p, p ∉ t.1.image e := by
      by_contra h'
      push_neg at h'
      have h₁ := Finset.card_le_card (fun p _ => h' p : Finset.univ ⊆ t.1.image e)
      rw [Finset.card_univ, Fintype.card_fin] at h₁
      exact absurd (h₁.trans Finset.card_image_le) (not_le.2 t.2)
    exact ⟨b, e, p, he, h, fun i hi hip => hp (hip ▸ Finset.mem_image_of_mem e hi)⟩
  choose b e p he hb hp using h
  have := hs.to_subtype
  obtain ⟨w, hw⟩ := ManyUnits.exists_isUnit (R := R) (N := N)
    (s := Set.range fun y : s × {t : Finset (Fin n) // t.card < N} =>
      ((b y.1 y.2).coord (p y.1 y.2)).comp b₀.equivFun.symm.toLinearMap) (Set.finite_range _) (by
    rintro _ ⟨y, rfl⟩
    refine ⟨b₀.equivFun (b y.1 y.2 (p y.1 y.2)), ?_⟩
    change (b y.1 y.2).repr (b₀.equivFun.symm (b₀.equivFun (b y.1 y.2 (p y.1 y.2)))) (p y.1 y.2) = 1
    rw [LinearEquiv.symm_apply_apply, Basis.repr_self, Finsupp.single_eq_same])
  refine ⟨R ∙ b₀.equivFun.symm w, fun x hx t ht => ?_⟩
  let t' : Finset (Fin n) := Finset.univ.filter fun i => i.succ ∈ t
  have ht' : t'.map (Fin.succEmb n) ⊆ t := by
    intro i hi
    obtain ⟨j, hj, rfl⟩ := Finset.mem_map.1 hi
    exact (Finset.mem_filter.1 hj).2
  have hc : t'.card ≤ t.card := by
    rw [← Finset.card_map (Fin.succEmb n)]; exact Finset.card_le_card ht'
  by_cases h0 : (0 : Fin (n + 1)) ∈ t
  · have hc' : t'.card < N := by
      refine lt_of_lt_of_le ?_ ht
      rw [← Finset.card_map (Fin.succEmb n)]
      exact Finset.card_lt_card ⟨ht', fun h => by
        obtain ⟨j, -, hj⟩ := Finset.mem_map.1 (h h0)
        exact Fin.succ_ne_zero j hj⟩
    let y : s := ⟨x, hx⟩
    let t₁ : {t : Finset (Fin n) // t.card < N} := ⟨t', hc'⟩
    obtain ⟨b', hb'⟩ := exists_basis_update (b y t₁) (p y t₁) (b₀.equivFun.symm w) (hw _ ⟨(y, t₁), rfl⟩)
    have hm (i : Fin n) (hi : i.succ ∈ t) : i ∈ t' := Finset.mem_filter.2 ⟨Finset.mem_univ i, hi⟩
    refine ⟨b', Fin.cons (p y t₁) (e y t₁), ?_, ?_⟩
    · intro i hi j hj h
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩ <;>
        rcases Fin.eq_zero_or_eq_succ j with rfl | ⟨j, rfl⟩
      · rfl
      · exact absurd h.symm (hp y t₁ j (hm j hj))
      · exact absurd h (hp y t₁ i (hm i hi))
      · exact congrArg _ (he y t₁ (hm i hi) (hm j hj) h)
    · intro i
      refine Fin.cases (fun _ => ?_) (fun i hi => ?_) i
      · rw [Fin.cons_zero, Fin.cons_zero, hb', Function.update_self]
      · rw [Fin.cons_succ, Fin.cons_succ, hb', Function.update_of_ne (hp y t₁ i (hm i hi))]
        exact hb y t₁ i (hm i hi)
  · obtain ⟨b, e, he, h⟩ := hsS hx t' (hc.trans ht)
    have hm (i : Fin n) (hi : i.succ ∈ t) : i ∈ t' := Finset.mem_filter.2 ⟨Finset.mem_univ i, hi⟩
    refine ⟨b, Fin.cons ⟨0, hN⟩ e, ?_, ?_⟩
    · intro i hi j hj h
      rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
      · exact absurd hi h0
      rcases Fin.eq_zero_or_eq_succ j with rfl | ⟨j, rfl⟩
      · exact absurd hj h0
      exact congrArg _ (he (hm i hi) (hm j hj) h)
    · intro i
      refine Fin.cases (fun h => absurd h h0) (fun i hi => ?_) i
      rw [Fin.cons_succ, Fin.cons_succ]
      exact h i (hm i hi)

/-! ### Transitivity -/

/-- A configuration of at most `N` lines is spanned by prescribed members of a basis. -/
theorem exists_basis {n : ℕ} {x : Fin n → Submodule R E} (hx : x ∈ (lines R E N).S n) (e : Fin n ↪ Fin N) :
    ∃ b : Basis (Fin N) R E, ∀ i, x i = R ∙ b (e i) := by
  obtain ⟨b, e', he', h⟩ := hx Finset.univ (by
    rw [Finset.card_univ, Fintype.card_fin]
    exact (Fintype.card_le_of_embedding e).trans_eq (Fintype.card_fin N) |>.trans' (Fintype.card_fin n).ge)
  have hinj : Function.Injective e' := fun i j h => he' (Finset.mem_coe.2 (Finset.mem_univ i)) (Finset.mem_coe.2 (Finset.mem_univ j)) h
  obtain ⟨σ, hσ⟩ : ∃ σ : Equiv.Perm (Fin N), ∀ i, σ (e i) = e' i :=
    ⟨((Equiv.ofInjective e e.injective).symm.trans (Equiv.ofInjective e' hinj)).extendSubtype, fun i => by
      rw [Equiv.extendSubtype_apply_of_mem _ _ ⟨i, rfl⟩]
      change ((Equiv.ofInjective e' hinj) ((Equiv.ofInjective e e.injective).symm ⟨e i, _⟩) : Fin N) = e' i
      rw [Equiv.ofInjective_symm_apply e.injective i]
      rfl⟩
  exact ⟨b.reindex σ.symm, fun i => by rw [h i (Finset.mem_univ i), Basis.reindex_apply, Equiv.symm_symm, hσ]⟩

/-- **`GL(E)` acts transitively on configurations of at most `N` lines.** -/
theorem exists_smul_eq {n : ℕ} (hn : n ≤ N) {x y : Fin n → Submodule R E} (hx : x ∈ (lines R E N).S n)
    (hy : y ∈ (lines R E N).S n) : ∃ g : LinearMap.GeneralLinearGroup R E, g • x = y := by
  obtain ⟨b, hb⟩ := exists_basis hx (Fin.castLEEmb hn)
  obtain ⟨b', hb'⟩ := exists_basis hy (Fin.castLEEmb hn)
  refine ⟨LinearMap.GeneralLinearGroup.ofLinearEquiv (b.equiv b' (Equiv.refl _)), funext fun i => ?_⟩
  rw [Pi.smul_apply, hb i, hb' i, smul_span_singleton]
  refine congrArg (R ∙ ·) ?_
  change b.equiv b' (Equiv.refl _) (b _) = _
  rw [Basis.equiv_apply]; rfl

/-- `N` of `N + 1` lines in general position span the module. -/
theorem exists_basis_succ {x : Fin (N + 1) → Submodule R E} (hx : x ∈ (lines R E N).S (N + 1)) :
    ∃ b : Basis (Fin N) R E, (∀ i, x i.castSucc = R ∙ b i) ∧ x (Fin.last N) = R ∙ ∑ i, b i := by
  have hx' : x ∘ Fin.castSucc ∈ (lines R E N).S N := by
    have := (lines R E N).face_mem (Fin.last N) hx
    rwa [Fin.succAbove_last] at this
  obtain ⟨b, hb⟩ := exists_basis hx' (Function.Embedding.refl _)
  have hu (i : Fin N) : ∃ (w : E), x (Fin.last N) = (R ∙ w) ∧ IsUnit (b.repr w i) := by
    have hs : (Finset.univ.erase i.castSucc : Finset (Fin (N + 1))).card = N := by
      rw [Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ, Fintype.card_fin, Nat.add_sub_cancel]
    obtain ⟨c, e, he, h⟩ := hx _ hs.le
    have hl : Fin.last N ∈ Finset.univ.erase i.castSucc :=
      Finset.mem_erase.2 ⟨(Fin.castSucc_lt_last i).ne', Finset.mem_univ _⟩
    refine ⟨_, h _ hl, ?_⟩
    have himg : (Finset.univ.erase i.castSucc).image e = Finset.univ :=
      Finset.eq_univ_of_card _ (by rw [Finset.card_image_of_injOn he, hs, Fintype.card_fin])
    have hle : (⊤ : Submodule R E) ≤ (R ∙ c (e (Fin.last N))) ⊔ LinearMap.ker (b.coord i) := by
      rw [← c.span_eq, span_le]
      rintro _ ⟨j, rfl⟩
      obtain ⟨l, hl', rfl⟩ := Finset.mem_image.1 (himg ▸ Finset.mem_univ j)
      rcases Fin.eq_castSucc_or_eq_last l with ⟨l, rfl⟩ | rfl
      · refine Submodule.mem_sup_right ?_
        have h₁ : c (e l.castSucc) ∈ R ∙ b l := by
          have := (h _ hl').symm.trans (hb l)
          exact this ▸ mem_span_singleton_self _
        obtain ⟨r, hr⟩ := mem_span_singleton.1 h₁
        rw [LinearMap.mem_ker, ← hr, map_smul, Basis.coord_apply, Basis.repr_self, Finsupp.single_eq_of_ne, smul_zero]
        exact fun h => (Finset.mem_erase.1 hl').1 (congrArg _ h.symm)
      · exact Submodule.mem_sup_left (mem_span_singleton_self _)
    obtain ⟨y, hy, z, hz, hyz⟩ := Submodule.mem_sup.1 (hle (mem_top : b i ∈ ⊤))
    obtain ⟨r, rfl⟩ := mem_span_singleton.1 hy
    have h₂ := congrArg (b.coord i) hyz
    rw [map_add, LinearMap.mem_ker.1 hz, add_zero, map_smul, Basis.coord_apply, Basis.coord_apply,
      Basis.repr_self, Finsupp.single_eq_same] at h₂
    exact isUnit_iff_exists_inv.2 ⟨r, (mul_comm _ _).trans h₂⟩
  have hw : ∃ w : E, x (Fin.last N) = (R ∙ w) ∧ ∀ i, IsUnit (b.repr w i) := by
    rcases N.eq_zero_or_pos with rfl | hN
    · obtain ⟨c, -⟩ := hx ∅ (Nat.zero_le _)
      have : Subsingleton E := c.repr.toEquiv.subsingleton
      exact ⟨0, Subsingleton.elim _ _, fun i => i.elim0⟩
    obtain ⟨c, e, -, h⟩ := hx {Fin.last N} (by rw [Finset.card_singleton]; exact hN)
    refine ⟨_, h _ (Finset.mem_singleton_self _), fun i => ?_⟩
    obtain ⟨w, hw, hi⟩ := hu i
    have h₁ : w ∈ R ∙ c (e (Fin.last N)) := by
      rw [← h _ (Finset.mem_singleton_self _), hw]; exact mem_span_singleton_self _
    obtain ⟨r, hr⟩ := mem_span_singleton.1 h₁
    rw [← hr, map_smul] at hi
    exact isUnit_of_mul_isUnit_right hi
  obtain ⟨w, hw, hu⟩ := hw
  refine ⟨b.unitsSMul fun i => (hu i).unit, fun i => ?_, ?_⟩
  · rw [Basis.unitsSMul_apply]
    refine (hb i).trans (Submodule.span_singleton_group_smul_eq R _ _).symm
  · rw [hw]
    refine congrArg (R ∙ ·) ?_
    conv_lhs => rw [← b.sum_repr w]
    exact Finset.sum_congr rfl fun i _ => by
      rw [Basis.unitsSMul_apply]; rfl

/-- **`GL(E)` acts transitively on configurations of `N + 1` lines.** -/
theorem exists_smul_eq_succ {x y : Fin (N + 1) → Submodule R E} (hx : x ∈ (lines R E N).S (N + 1))
    (hy : y ∈ (lines R E N).S (N + 1)) : ∃ g : LinearMap.GeneralLinearGroup R E, g • x = y := by
  obtain ⟨b, hb, hl⟩ := exists_basis_succ hx
  obtain ⟨b', hb', hl'⟩ := exists_basis_succ hy
  have hg (i : Fin N) : LinearMap.GeneralLinearGroup.ofLinearEquiv (b.equiv b' (Equiv.refl _)) • b i = b' i := by
    change b.equiv b' (Equiv.refl _) (b _) = _
    rw [Basis.equiv_apply]; rfl
  refine ⟨LinearMap.GeneralLinearGroup.ofLinearEquiv (b.equiv b' (Equiv.refl _)), funext fun i => ?_⟩
  rcases Fin.eq_castSucc_or_eq_last i with ⟨i, rfl⟩ | rfl
  · rw [Pi.smul_apply, hb i, hb' i, smul_span_singleton, hg]
  · rw [Pi.smul_apply, hl, hl', smul_span_singleton, Finset.smul_sum]
    exact congrArg (R ∙ ·) (Finset.sum_congr rfl fun i _ => hg i)

end LineConfiguration
