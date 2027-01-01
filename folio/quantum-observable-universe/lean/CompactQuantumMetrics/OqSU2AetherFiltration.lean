import CompactQuantumMetrics.OqSU2ObservableUniverse
import CompactQuantumMetrics.OqSU2PeterWeylPerfect
import MathlibExt.DualQuasiBialgebra.Split
import MathlibExt.DualizableFibre

set_option backward.isDefEq.respectTransparency false

/-!
# The aether is a union of levels, and each level has a dual

The aether of `O_q(SU(2))` has infinite rank, so it has no dual. It is the union of the levels `F_0 ⊆ F_1 ⊆ …`, where
`F_n` is spanned by the products of at most `n` generators. Each level is a finite free subcomodule, so it has a dual,
and the braided product takes `F_m ⊗ F_n` to `F_{m+n}`.
-/

set_option autoImplicit false

open TensorProduct DualQuasiBialgebra DualQuasiBialgebra.DualComodule CategoryTheory MonoidalCategory
open Coproduct (tpow)

namespace QOU.AlgebraicSubstrate.OqSU2

section Words

variable {R : Type*} [CommRing R] (q : Rˣ)

theorem wordFiltration_mono {m n : ℕ} (h : m ≤ n) : wordFiltration (R := R) q m ≤ wordFiltration q n :=
  Submodule.span_mono fun _ ⟨l, hl, hg, hx⟩ => ⟨l, hl.trans h, hg, hx⟩

/-- **Levels multiply**: the products of `F_m` and `F_n` span `F_{m+n}`. -/
theorem wordFiltration_mul (m n : ℕ) :
    wordFiltration (R := R) q m * wordFiltration q n = wordFiltration q (m + n) := by
  rw [wordFiltration, wordFiltration, wordFiltration, Submodule.span_mul_span]
  congr 1
  ext x
  constructor
  · rintro ⟨_, ⟨l, hl, hg, rfl⟩, _, ⟨l', hl', hg', rfl⟩, rfl⟩
    refine ⟨l ++ l', by rw [List.length_append]; omega, fun g h => ?_, List.prod_append⟩
    exact (List.mem_append.1 h).elim (hg g) (hg' g)
  · rintro ⟨l, hl, hg, rfl⟩
    exact ⟨_, ⟨l.take m, List.length_take_le _ _, fun g h => hg g (List.mem_of_mem_take h), rfl⟩, _,
      ⟨l.drop m, by rw [List.length_drop]; omega, fun g h => hg g (List.mem_of_mem_drop h), rfl⟩,
      List.prod_take_mul_prod_drop _ _⟩

theorem fund_mem_generators (i j : Fin 2) : fund q i j ∈ oqGenerators (R := R) q := by
  fin_cases i <;> fin_cases j <;> simp [fund, oqGenerators]

theorem tpow_mem_wordFiltration (n : ℕ) (v w : Fin n → Fin 2) : tpow (fund q) n v w ∈ wordFiltration (R := R) q n :=
  Submodule.subset_span ⟨List.ofFn fun i => fund q (v i) (w i), by simp, fun g hg => by
    obtain ⟨i, rfl⟩ := (List.mem_ofFn' _ _).1 hg
    exact fund_mem_generators q _ _, rfl⟩

/-- A product of generators is a coefficient of a tensor power of the fundamental comodule. -/
theorem exists_tpow (l : List (OqSU2 R q)) (hl : ∀ g ∈ l, g ∈ oqGenerators q) :
    ∃ v w, l.prod = tpow (fund q) l.length v w := by
  have h : ∀ g ∈ l, ∃ i j, fund q i j = g := fun g hg => by
    rcases hl g hg with rfl | rfl | rfl | rfl
    exacts [⟨0, 0, rfl⟩, ⟨0, 1, rfl⟩, ⟨1, 0, rfl⟩, ⟨1, 1, rfl⟩]
  have h' : ∀ k : Fin l.length, ∃ i : Fin 2 × Fin 2, fund q i.1 i.2 = l[k] := fun k => by
    obtain ⟨i, j, e⟩ := h _ (List.getElem_mem k.2)
    exact ⟨(i, j), e⟩
  choose f hf using h'
  refine ⟨fun k => (f k).1, fun k => (f k).2, ?_⟩
  simp only [tpow, hf]
  exact congrArg List.prod (List.ofFn_getElem (xs := l)).symm

/-- A submodule that contains the coefficients of the tensor powers up to `n` contains `F_n`. -/
theorem wordFiltration_le {n : ℕ} {P : Submodule R (OqSU2 R q)} (h : ∀ k ≤ n, ∀ v w, tpow (fund q) k v w ∈ P) :
    wordFiltration q n ≤ P := by
  refine Submodule.span_le.2 ?_
  rintro _ ⟨l, hl, hg, rfl⟩
  obtain ⟨v, w, e⟩ := exists_tpow q l hg
  rw [e]; exact h _ hl v w

/-- The projection onto `F_n` that keeps the ordered monomials of degree at most `n`. -/
noncomputable def lowProj (n : ℕ) : OqSU2 R q →ₗ[R] wordFiltration (R := R) q n :=
  (pbwBasis q).constr R fun i => if h : pbwDeg i ≤ n then
    ⟨pbwMono q i, wordFiltration_eq_pbwFiltration (R := R) q n ▸ Submodule.subset_span ⟨i, h, rfl⟩⟩ else 0

theorem lowProj_eq {n : ℕ} {x : OqSU2 R q} (hx : x ∈ wordFiltration q n) : (lowProj q n x : OqSU2 R q) = x := by
  rw [wordFiltration_eq_pbwFiltration] at hx
  refine Submodule.span_induction (p := fun x _ => (lowProj q n x : OqSU2 R q) = x) ?_ (by simp)
    (fun x y _ _ h1 h2 => by beta_reduce at h1 h2 ⊢; rw [map_add, Submodule.coe_add, h1, h2])
    (fun c x _ h1 => by beta_reduce at h1 ⊢; rw [map_smul, Submodule.coe_smul, h1]) hx
  rintro _ ⟨i, hi, rfl⟩
  have h := (pbwBasis (R := R) q).constr_basis R (fun i => if h : pbwDeg i ≤ n then
    (⟨pbwMono q i, wordFiltration_eq_pbwFiltration (R := R) q n ▸ Submodule.subset_span ⟨i, h, rfl⟩⟩ :
      wordFiltration (R := R) q n) else 0) i
  rw [pbwBasis_apply, dif_pos (show pbwDeg i ≤ n from hi)] at h
  exact congrArg Subtype.val h

theorem finite_pbwDeg (n : ℕ) : {i : MonoIdx | pbwDeg i ≤ n}.Finite :=
  (((Finset.Icc (-(n : ℤ)) n) ×ˢ (Finset.range (n + 1) ×ˢ Finset.range (n + 1))).finite_toSet).subset
    fun ⟨a, b, c⟩ h => by
      simp only [Set.mem_setOf_eq, pbwDeg] at h
      simp only [Finset.coe_product, Set.mem_prod, Finset.mem_coe, Finset.mem_Icc, Finset.mem_range]
      omega

instance wordFiltration_finite (n : ℕ) : Module.Finite R (wordFiltration (R := R) q n) := by
  rw [Module.Finite.iff_fg, wordFiltration_eq_pbwFiltration]
  exact Submodule.fg_span ((finite_pbwDeg n).image _)

instance wordFiltration_projective (n : ℕ) : Module.Projective R (wordFiltration (R := R) q n) :=
  have : Module.Free R (OqSU2 R q) := .of_basis (pbwBasis q)
  .of_split (Submodule.subtype _) (lowProj q n) (LinearMap.ext fun x => Subtype.ext (lowProj_eq q x.2))

theorem exists_mem_wordFiltration (x : OqSU2 R q) : ∃ n, x ∈ wordFiltration (R := R) q n := by
  have hx : x ∈ Submodule.span R (Set.range (pbwBasis (R := R) q)) := by
    rw [(pbwBasis (R := R) q).span_eq]; exact Submodule.mem_top
  refine Submodule.span_induction (p := fun x _ => ∃ n, x ∈ wordFiltration (R := R) q n) ?_
    ⟨0, Submodule.zero_mem _⟩ (fun x y _ _ ⟨m, h1⟩ ⟨n, h2⟩ => ⟨max m n, Submodule.add_mem _
      (wordFiltration_mono q (le_max_left m n) h1) (wordFiltration_mono q (le_max_right m n) h2)⟩)
    (fun c x _ ⟨n, h⟩ => ⟨n, Submodule.smul_mem _ c h⟩) hx
  rintro _ ⟨i, rfl⟩
  refine ⟨pbwDeg i, ?_⟩
  rw [wordFiltration_eq_pbwFiltration, pbwBasis_apply]
  exact Submodule.subset_span ⟨i, show pbwDeg i ≤ pbwDeg i from le_rfl, rfl⟩

theorem lowProj_zero_gen {g : OqSU2 R q} (hg : g ∈ oqGenerators q) : lowProj q 0 g = 0 := by
  have h := fun i => (pbwBasis (R := R) q).constr_basis R (fun i => if h : pbwDeg i ≤ 0 then
    (⟨pbwMono q i, wordFiltration_eq_pbwFiltration (R := R) q 0 ▸ Submodule.subset_span ⟨i, h, rfl⟩⟩ :
      wordFiltration (R := R) q 0) else 0) i
  simp only [pbwBasis_apply] at h
  have hk : ∀ i, ¬ pbwDeg i ≤ 0 → lowProj q 0 (pbwMono (R := R) q i) = 0 := fun i hi =>
    (h i).trans (dif_neg hi)
  rcases hg with rfl | rfl | rfl | rfl
  · simpa [pbwMono, monoA, monoY] using hk (1, 0, 0) (by simp [pbwDeg])
  · simpa [pbwMono, monoA, monoY] using hk (0, 1, 0) (by simp [pbwDeg])
  · simpa [pbwMono, monoA, monoY] using hk (0, 0, 1) (by simp [pbwDeg])
  · simpa [pbwMono, monoD, monoY] using hk (-1, 0, 0) (by simp [pbwDeg])

/-- **Separate parts meet at the next level.** The span `B` of the four generators and the scalars `F_0` have zero
intersection, and `F_0` lies in the span of the products of two elements of `B`. -/
theorem generators_scalars : Disjoint (Submodule.span R (oqGenerators (R := R) q)) (wordFiltration q 0) ∧
    wordFiltration (R := R) q 0 ≤
      Submodule.span R (oqGenerators (R := R) q) * Submodule.span R (oqGenerators (R := R) q) := by
  refine ⟨Submodule.disjoint_def.2 fun x h1 h2 => ?_, ?_⟩
  · have h : Submodule.span R (oqGenerators (R := R) q) ≤ LinearMap.ker (lowProj q 0) :=
      Submodule.span_le.2 fun g hg => lowProj_zero_gen q hg
    rw [← lowProj_eq q h2, LinearMap.mem_ker.1 (h h1)]; rfl
  · have hg : ∀ {g}, g ∈ oqGenerators (R := R) q → g ∈ Submodule.span R (oqGenerators (R := R) q) :=
      fun h => Submodule.subset_span h
    refine Submodule.span_le.2 ?_
    rintro _ ⟨l, hl, -, rfl⟩
    rw [List.length_eq_zero_iff.1 (Nat.le_zero.1 hl), List.prod_nil, ← (quadruple (R := R) q).det_left]
    exact Submodule.sub_mem _ (Submodule.mul_mem_mul (hg (by simp [oqGenerators])) (hg (by simp [oqGenerators])))
      (Submodule.smul_mem _ _ (Submodule.mul_mem_mul (hg (by simp [oqGenerators])) (hg (by simp [oqGenerators]))))

end Words

namespace Transmutation

universe u
variable {R : Type u} [CommRing R] (s : Rˣ)

local notation "A" => SU2 s

/-- The level `F_n`, as a submodule of `SU2 s`. -/
def lev (n : ℕ) : Submodule R (SU2 s) := wordFiltration (R := R) (s ^ 2) n

/-- The projection onto the level. -/
noncomputable def levProj (n : ℕ) : SU2 s →ₗ[R] lev s n := lowProj (s ^ 2) n

theorem levProj_eq {n : ℕ} {x : SU2 s} (hx : x ∈ lev s n) : (levProj s n x : SU2 s) = x := lowProj_eq (s ^ 2) hx

theorem levProj_subtype (n : ℕ) : levProj s n ∘ₗ (lev s n).subtype = .id :=
  LinearMap.ext fun x => Subtype.ext (levProj_eq s x.2)

theorem tpow_mem_lev {k n : ℕ} (h : k ≤ n) (v w : Fin k → Fin 2) : (tpow (fund (s ^ 2)) k v w : SU2 s) ∈ lev s n :=
  wordFiltration_mono _ h (tpow_mem_wordFiltration _ k v w)

theorem lev_le {n : ℕ} {P : Submodule R (SU2 s)}
    (h : ∀ k ≤ n, ∀ v w, (tpow (fund (s ^ 2)) k v w : SU2 s) ∈ P) : lev s n ≤ P :=
  wordFiltration_le (R := R) (s ^ 2) h

/-- The coaction preserves the level. -/
theorem adL_lev {n : ℕ} {x : SU2 s} (hx : x ∈ lev s n) : TensorProduct.map (lev s n).subtype .id
    (TensorProduct.map (levProj s n) .id (adL s x)) = adL s x := by
  refine lev_le s (P := LinearMap.eqLocus (TensorProduct.map (lev s n).subtype .id ∘ₗ
    TensorProduct.map (levProj s n) .id ∘ₗ adL s) (adL s)) (fun k hk v w => ?_) hx
  have h : adL s (tpow (fund (s ^ 2)) k v w : SU2 s) = _ := adL_corep (isCorep_tpow k) v w
  change TensorProduct.map (lev s n).subtype .id (TensorProduct.map (levProj s n) .id
    (adL s (tpow (fund (s ^ 2)) k v w : SU2 s))) = adL s (tpow (fund (s ^ 2)) k v w : SU2 s)
  rw [h]
  simp only [map_sum, TensorProduct.map_tmul, Submodule.subtype_apply]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [levProj_eq s (tpow_mem_lev s hk a b)]; rfl

/-- **The level `F_n` of the aether**, as a comodule. -/
noncomputable def level (n : ℕ) : Cat s :=
  Comod.restrict (Y := aObj s) (lev s n).subtype (levProj s n) (levProj_subtype s n) fun v => adL_lev s v.2

/-- The inclusion of the level. -/
noncomputable def levelIncl (n : ℕ) : level s n ⟶ aObj s :=
  Comod.restrictIncl (Y := aObj s) (lev s n).subtype (levProj s n) (levProj_subtype s n) fun v => adL_lev s v.2

/-- The inclusion of one level in a higher one. -/
noncomputable def levelStep {m n : ℕ} (h : m ≤ n) : level s m ⟶ level s n :=
  Comod.restrictLift (Y := aObj s) (lev s n).subtype (levProj s n) (levProj_subtype s n) (fun v => adL_lev s v.2)
    (levelIncl s m) fun x => levProj_eq s (wordFiltration_mono _ h x.2)

theorem levelStep_incl {m n : ℕ} (h : m ≤ n) : levelStep s h ≫ levelIncl s n = levelIncl s m :=
  Comod.restrictLift_incl _ _ _ _ _ _

theorem levelIncl_mono (n : ℕ) : Mono (levelIncl s n) :=
  ⟨fun a b e => Comod.Hom.ext (LinearMap.ext fun x =>
    Subtype.val_injective (LinearMap.congr_fun (congrArg Comod.Hom.lin e) x))⟩

theorem levelStep_comp {k m n : ℕ} (h : k ≤ m) (h' : m ≤ n) :
    levelStep s h ≫ levelStep s h' = levelStep s (h.trans h') :=
  have := levelIncl_mono s n
  (cancel_mono (levelIncl s n)).1 (by rw [Category.assoc, levelStep_incl, levelStep_incl, levelStep_incl])

/-- **Every element of the aether lies in a level.** -/
theorem exists_level (x : (aObj s).carrier) : ∃ (n : ℕ) (y : (level s n).carrier), (levelIncl s n).lin y = x :=
  have ⟨n, hn⟩ := exists_mem_wordFiltration (R := R) (s ^ 2) x
  ⟨n, ⟨x, hn⟩, rfl⟩

theorem bmul_lev {m n : ℕ} {x y : SU2 s} (hx : x ∈ lev s m) (hy : y ∈ lev s n) : mulL s (x ⊗ₜ y) ∈ lev s (m + n) := by
  have key : ∀ k ≤ m, ∀ v w, ∀ l ≤ n, ∀ v' w',
      mulL s ((tpow (fund (s ^ 2)) k v w : SU2 s) ⊗ₜ (tpow (fund (s ^ 2)) l v' w' : SU2 s)) ∈ lev s (m + n) :=
    fun k hk v w l hl v' w' => by
      refine (bmul_tmul_corep (s := s) (isCorep_tpow k) (isCorep_tpow l) v w v' w').symm ▸ ?_
      refine Submodule.sum_mem _ fun p _ => Submodule.sum_mem _ fun q _ => Submodule.sum_mem _ fun a _ =>
        Submodule.sum_mem _ fun b _ => Submodule.smul_mem _ _ (wordFiltration_mono _ (Nat.add_le_add hk hl) ?_)
      rw [← wordFiltration_mul]
      exact Submodule.mul_mem_mul (tpow_mem_wordFiltration _ k _ _) (tpow_mem_wordFiltration _ l _ _)
  have key2 : ∀ k ≤ m, ∀ v w, mulL s ((tpow (fund (s ^ 2)) k v w : SU2 s) ⊗ₜ y) ∈ lev s (m + n) := fun k hk v w =>
    lev_le s (P := (lev s (m + n)).comap (mulL s ∘ₗ TensorProduct.mk R _ _ (tpow (fund (s ^ 2)) k v w : SU2 s)))
      (fun l hl v' w' => key k hk v w l hl v' w') hy
  exact lev_le s (P := (lev s (m + n)).comap (mulL s ∘ₗ (TensorProduct.mk R _ _).flip y)) key2 hx

/-- **The braided product takes levels `m` and `n` to level `m + n`.** -/
noncomputable def levelMul (m n : ℕ) : level s m ⊗ level s n ⟶ level s (m + n) :=
  Comod.restrictLift (Y := aObj s) (lev s (m + n)).subtype (levProj s (m + n)) (levProj_subtype s (m + n))
    (fun v => adL_lev s v.2) ((levelIncl s m ⊗ₘ levelIncl s n) ≫ mulC s) fun t => levProj_eq s (by
      induction t using TensorProduct.induction_on with
      | zero => exact Submodule.zero_mem _
      | tmul x y => exact bmul_lev s x.2 y.2
      | add a b h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2)

theorem levelMul_incl (m n : ℕ) :
    levelMul s m n ≫ levelIncl s (m + n) = (levelIncl s m ⊗ₘ levelIncl s n) ≫ mulC s :=
  Comod.restrictLift_incl _ _ _ _ _ _

instance level_finite (n : ℕ) : Module.Finite R (level s n).carrier := wordFiltration_finite (R := R) (s ^ 2) n
instance level_projective (n : ℕ) : Module.Projective R (level s n).carrier :=
  wordFiltration_projective (R := R) (s ^ 2) n

/-- **Every level has a left dual and a right dual.** -/
theorem level_hasDual (n : ℕ) : Nonempty (HasLeftDual (level s n)) ∧ Nonempty (HasRightDual (level s n)) :=
  have ⟨h⟩ := Comod.nonempty_hasRightDual (isAntipode s) (level s n)
  ⟨⟨BraidedCategory.hasLeftDualOfHasRightDual⟩, ⟨h⟩⟩

/-- **The duals agree from one level to the next.** The dual of the inclusion of level `m` in level `n` restricts the
pairing of level `n` to level `m`, and these restrictions compose. This holds for every choice of the duals. -/
theorem level_duals_agree (d : ∀ n, HasRightDual (level s n)) {k m n : ℕ} (h : k ≤ m) (h' : m ≤ n) :
    ((levelStep s h')ᘁ ▷ level s m ≫ ε_ (level s m) (level s m)ᘁ =
      (level s n)ᘁ ◁ levelStep s h' ≫ ε_ (level s n) (level s n)ᘁ) ∧
    (levelStep s (h.trans h'))ᘁ = (levelStep s h')ᘁ ≫ (levelStep s h)ᘁ :=
  ⟨rightAdjointMate_comp_evaluation _, by rw [← levelStep_comp s h h', comp_rightAdjointMate]⟩

/-- **The aether has no dual**: its rank is infinite. -/
theorem aObj_no_dual [Nontrivial R] (Y : Cat s) : IsEmpty (ExactPairing (aObj s) Y) :=
  have : Infinite MonoIdx := inferInstanceAs (Infinite (ℤ × ℕ × ℕ))
  MathlibExt.DualizableFibre.not_exactPairing_of_infinite_basis (Comod.forget (ofBialgebra R (SU2 s))) _ Y
    (pbwBasis (R := R) (s ^ 2))

/-! ### Every level is self-dual under the Haar pairing -/

/-- The operator `W` with `h(a ·̲ b) = h(W(a) b)` preserves each level. -/
theorem untw_mem_lev {n : ℕ} {x : SU2 s} (hx : x ∈ lev s n) : untw s x ∈ lev s n :=
  lev_le s (P := (lev s n).comap (untw s)) (fun k hk v w => by
    have hC : IsCorep (K := R) (s ^ 2 : Rˣ) (tpow (fund (s ^ 2)) k) := isCorep_tpow k
    change actL (upsF' s) (mid s (rF s) (tpow (fund (s ^ 2)) k v w : SU2 s)) ∈ lev s n
    rw [show mid s (rF s) (tpow (fund (s ^ 2)) k v w : SU2 s) = _ from mid_corep hC (rF s) v w]
    simp only [map_sum, map_smul]
    refine Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun b _ => Submodule.smul_mem _ _ ?_
    rw [show actL (upsF' s) (tpow (fund (s ^ 2)) k a b : SU2 s) = _ from actL_corep hC (upsF' s) a b]
    exact Submodule.sum_mem _ fun c _ => Submodule.smul_mem _ _ (tpow_mem_lev s hk c b)) hx

/-- The inverse of `W`. -/
noncomputable def untwInv : SU2 s →ₗ[R] SU2 s := mid s ((rF s).compl₂ (aS s)) ∘ₗ actL (upsUnit s)⁻¹.1

theorem untwInv_untw (a : SU2 s) : untwInv s (untw s a) = a := by
  have h1 : ∀ a, actL (upsUnit s)⁻¹.1 (actL (upsF' s) a) = a := fun a => by
    rw [← upsUnit_val, ← actL_mul, ← Units.val_mul, mul_inv_cancel]; exact LinearMap.congr_fun actL_one a
  change mid s _ (actL (upsUnit s)⁻¹.1 (actL (upsF' s) (mid s (rF s) a))) = a
  rw [h1, mid_mid_apply]

theorem untwInv_mem_lev {n : ℕ} {x : SU2 s} (hx : x ∈ lev s n) : untwInv s x ∈ lev s n :=
  lev_le s (P := (lev s n).comap (untwInv s)) (fun k hk v w => by
    have hC : IsCorep (K := R) (s ^ 2 : Rˣ) (tpow (fund (s ^ 2)) k) := isCorep_tpow k
    change mid s ((rF s).compl₂ (aS s)) (actL (upsUnit s)⁻¹.1 (tpow (fund (s ^ 2)) k v w : SU2 s)) ∈ lev s n
    rw [show actL (upsUnit s)⁻¹.1 (tpow (fund (s ^ 2)) k v w : SU2 s) = _ from actL_corep hC _ v w]
    simp only [map_sum, map_smul]
    refine Submodule.sum_mem _ fun c _ => Submodule.smul_mem _ _ ?_
    rw [show mid s ((rF s).compl₂ (aS s)) (tpow (fund (s ^ 2)) k c w : SU2 s) = _ from mid_corep hC _ c w]
    exact Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun b _ => Submodule.smul_mem _ _
      (tpow_mem_lev s hk a b)) hx

/-- `W` on a level is bijective: it has a left inverse on a finitely generated module. -/
theorem untw_restrict_bijective (n : ℕ) :
    Function.Bijective ((untw s).restrict fun _ => untw_mem_lev s (n := n)) := by
  have hf : Module.Finite R (lev s n) := wordFiltration_finite (R := R) (s ^ 2) n
  have h : Function.LeftInverse ((untwInv s).restrict fun _ => untwInv_mem_lev s (n := n))
      ((untw s).restrict fun _ => untw_mem_lev s (n := n)) := fun x => Subtype.ext (untwInv_untw s x)
  have hb := OrzechProperty.injective_of_surjective_endomorphism _ h.surjective
  exact ⟨h.injective, fun y => ⟨_, hb (h _)⟩⟩

/-- The pairing `(a, b) ↦ h(a ·̲ b)` of a level with itself. -/
noncomputable def levelPairing (n : ℕ) : lev s n →ₗ[R] Module.Dual R (lev s n) :=
  ((TensorProduct.mk R (SU2 s) (SU2 s)).compl₁₂ (lev s n).subtype (lev s n).subtype).compr₂
    (haarState (s ^ 2) ∘ₗ mulL s)

/-- **Every level is self-dual**: the Haar pairing of the braided product is perfect on it. -/
theorem levelPairing_bijective (hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)) (n : ℕ) :
    Function.Bijective (levelPairing s n) := by
  have gen : ∀ F : Submodule R (OqSU2 R (s ^ 2)), SpinCorep.spinTrunc (K := R) (s ^ 2) (n + 1) = F →
      Function.Bijective (((LinearMap.mul R (OqSU2 R (s ^ 2))).compl₁₂ F.subtype F.subtype).compr₂
        (haarState (s ^ 2))) := by
    rintro _ rfl
    exact SpinCorep.truncPairing_bijective (s ^ 2) hq (n + 1)
  have h := gen (lev s n) (by
    rw [SpinCorep.spinTrunc_eq_low (s ^ 2) hq]
    refine .trans ?_ (wordFiltration_eq_pbwFiltration (R := R) (s ^ 2) n).symm
    simp only [SpinCorep.low, pbwFiltration, Nat.lt_succ_iff])
  refine (congrArg Function.Bijective (funext fun a => LinearMap.ext fun b => ?_)).mpr
    (h.comp (untw_restrict_bijective s n))
  exact haar_bmul (isHaar_haarState hq) a.1 b.1

/-- **The aether is a union of levels with compatible duals.** -/
theorem aether_filtration :
    (∀ x : (aObj s).carrier, ∃ (n : ℕ) (y : (level s n).carrier), (levelIncl s n).lin y = x) ∧
    (∀ n, Module.Finite R (level s n).carrier ∧ Module.Projective R (level s n).carrier ∧
      Nonempty (HasLeftDual (level s n)) ∧ Nonempty (HasRightDual (level s n))) ∧
    (∀ (d : ∀ n, HasRightDual (level s n)) (k m n : ℕ) (h : k ≤ m) (h' : m ≤ n),
      ((levelStep s h')ᘁ ▷ level s m ≫ ε_ (level s m) (level s m)ᘁ =
        (level s n)ᘁ ◁ levelStep s h' ≫ ε_ (level s n) (level s n)ᘁ) ∧
      (levelStep s (h.trans h'))ᘁ = (levelStep s h')ᘁ ≫ (levelStep s h)ᘁ) ∧
    (∀ m n, levelMul s m n ≫ levelIncl s (m + n) = (levelIncl s m ⊗ₘ levelIncl s n) ≫ mulC s) ∧
    (∀ m n, wordFiltration (R := R) (s ^ 2) m * wordFiltration (s ^ 2) n = wordFiltration (s ^ 2) (m + n)) ∧
    (Disjoint (Submodule.span R (oqGenerators (R := R) (s ^ 2))) (wordFiltration (s ^ 2) 0) ∧
      wordFiltration (R := R) (s ^ 2) 0 ≤ Submodule.span R (oqGenerators (R := R) (s ^ 2)) *
        Submodule.span R (oqGenerators (R := R) (s ^ 2))) ∧
    ((∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Rˣ) : R) ^ n - 1)) → ∀ n, Function.Bijective (levelPairing s n)) :=
  ⟨exists_level s, fun n => ⟨level_finite s n, level_projective s n, level_hasDual s n⟩,
    fun d _ _ _ h h' => level_duals_agree s d h h', levelMul_incl s, wordFiltration_mul _, generators_scalars _,
    levelPairing_bijective s⟩

end Transmutation

end QOU.AlgebraicSubstrate.OqSU2
