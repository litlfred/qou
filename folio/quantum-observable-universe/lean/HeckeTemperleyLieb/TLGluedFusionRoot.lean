import HeckeTemperleyLieb.TLGluedModular
import MathlibExt.RibbonModularRelations
import MathlibExt.StablyFreeRankOne

/-!
# The Temperley–Lieb fusion category at every root of unity

Let `[1], …, [k + 1]` be units of a commutative ring and `[k + 2] = 0`. No condition is put on the
order of `A`, on `2` or on `k + 2`: the category need not be modular, and `q = ± 1` in
characteristic `k + 2` is allowed. The objects `V_0 = 𝟙, V_1, …, V_k` (`obj`) of the category
`TLMonObj T hε` have these properties.

* `free_hom_obj`: there are only scalars from `V_i` to itself, and no morphism from `V_i` to `V_j`
  for `i ≠ j`;
* `free_hom_obj_tensor`, `isSumOf_obj_tensor_root`: `V_i ⊗ V_j = ⊕_l N_{ij}^l V_l`, where
  `N_{ij}^l = fusionN k i j l` is `1` when `|i - j| ≤ l ≤ min (i + j) (2 k - i - j)` and `i + j + l`
  is even, and `0` otherwise;
* `nonempty_dual_root`: each `V_i` is isomorphic to its dual;
* `exists_isSumOf_root`: over a local ring every object is a finite direct sum of the `V_i`;
* `qint_of_isPrimitiveRoot_sq`, `qint_of_sq_eq_one`: the conditions hold when `q²` is a primitive
  root of order `k + 2`, and for `q = ±1` in characteristic `k + 2`.

For `i ≠ j` a circle around the strand does not always separate `V_i` from `V_j`, as it does in the
modular case. Instead both sides of `Hom (V_{l+1} ⊗ V, V_a) = Hom (V_{l+1}, V_a ⊗ V)` are split:
`Hom (V_{l+2}, V_a) × Hom (V_l, V_a) = Hom (V_{l+1}, V_{a+1}) × Hom (V_{l+1}, V_{a-1})`.
Together with `End V_l = K`, `V_{k+1} = 0` and the parity of the strand count, this determines all
of them by induction on `|l - a|`.

For the fusion rules the proof is an induction on `j`. The morphisms `V_l ⟶ V_i ⊗ V_{j+1} ⊗ V` are
computed in two ways: by splitting `V_{j+1} ⊗ V`, and by moving `V` to the left and splitting
`V_l ⊗ V`. This gives
`Hom (V_l, V_i ⊗ V_{j+2}) × R^m ≃ R^{n}` with `m ≤ 1`, and one free summand cancels over any
commutative ring (`Module.nonempty_equiv_fin_of_prod_equiv`).

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, XII
-- Ref: [andersen1992] Andersen, Tensor products of quantized tilting modules, CMP 149 (1992)
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLQuotientModular QOU.HeckeTemperleyLieb.TLNegligible
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLZigzag
open _root_.MathlibExt _root_.MathlibExt.RibbonTrace

/-- The truncated Clebsch–Gordan multiplicity of `V_l` in `V_i ⊗ V_j` at level `k`. -/
def fusionN (k i j l : ℕ) : ℕ :=
  if l ≤ i + j ∧ i ≤ j + l ∧ j ≤ i + l ∧ i + j + l ≤ 2 * k ∧ (i + j + l) % 2 = 0 then 1 else 0

theorem fusionN_le_one (k i j l : ℕ) : fusionN k i j l ≤ 1 := by
  unfold fusionN; split_ifs <;> omega

theorem fusionN_zero (k a l : ℕ) : fusionN k a 0 l = if l = a ∧ a ≤ k then 1 else 0 := by
  unfold fusionN; split_ifs <;> omega

section

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {k : ℕ}
  (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))

/-- There are no morphisms between `V_l` and `V_a` when `l + a` is odd. -/
theorem hom_obj_eq_zero_of_odd {l a : ℕ} (hl : l ≤ k + 1) (ha : a ≤ k + 1) (h : (l + a) % 2 = 1)
    (f : obj T hε hU l hl ⟶ obj T hε hU a ha) : f = 0 := by
  have hp : ∀ i (hi : i ≤ k + 1), (obj T hε hU i hi).X.a % 2 ≠ i % 2 := by
    intro i hi
    rcases i with _ | m
    · show 1 % 2 ≠ 0 % 2; decide
    · show m % 2 ≠ (m + 1) % 2; omega
  have h1 := hp l hl
  have h2 := hp a ha
  exact TLMonHom.ext (hom_eq_zero_of_parity (by omega) f.f)

/-- `Hom (V_{l+2}, V_{b+1}) × Hom (V_l, V_{b+1}) = Hom (V_{l+1}, V_{b+2}) × Hom (V_{l+1}, V_b)`. -/
theorem nonempty_hom_exchange (l b : ℕ) (hl : l + 2 ≤ k + 1) (hb : b + 2 ≤ k + 1) :
    Nonempty (((obj T hε hU (l + 2) hl ⟶ obj T hε hU (b + 1) (by omega)) ×
        (obj T hε hU l (by omega) ⟶ obj T hε hU (b + 1) (by omega))) ≃ₗ[K]
      (obj T hε hU (l + 1) (by omega) ⟶ obj T hε hU (b + 2) hb) ×
        (obj T hε hU (l + 1) (by omega) ⟶ obj T hε hU b (by omega))) := by
  obtain ⟨u⟩ := (isSplit_obj (T := T) (hε := hε) hU l hl).homEquivLeft K
    (obj T hε hU (b + 1) (by omega))
  obtain ⟨s⟩ := (isSplit_obj (T := T) (hε := hε) hU b hb).homEquivRight K
    (obj T hε hU (l + 1) (by omega))
  exact ⟨u.symm ≪≫ₗ tensorRightHomLinearEquiv K _ (strand T hε) (strand T hε) _ ≪≫ₗ s⟩

/-- `Hom (V_{l+2}, V_0) × Hom (V_l, V_0) = Hom (V_{l+1}, V_1)`. -/
theorem nonempty_hom_exchange_zero (l : ℕ) (hl : l + 2 ≤ k + 1) :
    Nonempty (((obj T hε hU (l + 2) hl ⟶ obj T hε hU 0 (by omega)) ×
        (obj T hε hU l (by omega) ⟶ obj T hε hU 0 (by omega))) ≃ₗ[K]
      (obj T hε hU (l + 1) (by omega) ⟶ obj T hε hU 1 (by omega))) := by
  obtain ⟨u⟩ := (isSplit_obj (T := T) (hε := hε) hU l hl).homEquivLeft K
    (obj T hε hU 0 (by omega))
  rw [obj_one]
  exact ⟨u.symm ≪≫ₗ tensorRightHomLinearEquiv K _ (strand T hε) (strand T hε) _ ≪≫ₗ
    homCongrLinear (Iso.refl _) (λ_ (strand T hε))⟩

/-- **`Hom (V_l, V_a)` is `K` for `l = a ≤ k` and `0` otherwise.** -/
theorem free_hom_obj (h0 : qint δ (k + 2) = 0) (l a : ℕ) (hl : l ≤ k + 1) (ha : a ≤ k + 1) :
    Nonempty ((obj T hε hU l hl ⟶ obj T hε hU a ha) ≃ₗ[K] (Fin (fusionN k a 0 l) → K)) := by
  have hzero : ∀ (l a : ℕ) (hl : l ≤ k + 1) (ha : a ≤ k + 1),
      (∀ f : obj T hε hU l hl ⟶ obj T hε hU a ha, f = 0) → ¬(l = a ∧ a ≤ k) →
      Nonempty ((obj T hε hU l hl ⟶ obj T hε hU a ha) ≃ₗ[K] (Fin (fusionN k a 0 l) → K)) := by
    intro l a hl ha h hn
    haveI := subsingleton_of_forall_eq _ h
    rw [fusionN_zero, if_neg hn]
    exact ⟨LinearEquiv.ofSubsingleton _ _⟩
  have htop : ∀ (l : ℕ) (hl : l ≤ k + 1), Nonempty ((obj T hε hU l hl ⟶
      obj T hε hU (k + 1) le_rfl) ≃ₗ[K] (Fin (fusionN k (k + 1) 0 l) → K)) := fun l hl =>
    hzero l (k + 1) hl le_rfl (fun f => by
      rw [← Category.comp_id f, id_obj_last hU h0, Limits.comp_zero]) (by omega)
  let P : ℕ → ℕ → Prop := fun l a => ∀ (hl : l ≤ k + 1) (ha : a ≤ k + 1),
    Nonempty ((obj T hε hU l hl ⟶ obj T hε hU a ha) ≃ₗ[K] (Fin (fusionN k a 0 l) → K))
  have key : ∀ d l a : ℕ, l = a + d ∨ a = l + d → P l a := by
    intro d
    induction d using Nat.twoStepInduction with
    | zero =>
      intro l a h hl ha
      obtain rfl : l = a := by omega
      rcases Nat.lt_or_ge k l with hlk | hlk
      · obtain rfl : l = k + 1 := by omega
        exact htop _ hl
      · rw [fusionN_zero, if_pos ⟨rfl, hlk⟩]
        exact ⟨(LinearEquiv.ofBijective (LinearMap.toSpanSingleton K _ (𝟙 (obj T hε hU l hl)))
          (end_obj hU l hlk)).symm ≪≫ₗ (LinearEquiv.funUnique (Fin 1) K K).symm⟩
    | one =>
      intro l a h hl ha
      exact hzero l a hl ha (hom_obj_eq_zero_of_odd hU hl ha (by omega)) (by omega)
    | more d ih _ =>
      -- the source has the larger index: induction on the target
      have h1 : ∀ a l, l = a + (d + 2) → P l a := by
        intro a
        induction a with
        | zero =>
          rintro l rfl hl ha
          obtain ⟨e⟩ := nonempty_hom_exchange_zero (T := T) (hε := hε) hU (0 + d) hl
          obtain ⟨e₁⟩ := ih (0 + d) 0 (by omega) (by omega) (by omega)
          obtain ⟨e₂⟩ := ih (0 + d + 1) 1 (by omega) (by omega) (by omega)
          exact Module.nonempty_equiv_fin_of_prod_equiv (b := 0) (fusionN_le_one _ _ _ _)
            (fusionN_le_one _ _ _ _) (by simp only [fusionN_zero]; split_ifs <;> (first | omega | simp_all | (simp_all; omega)))
            (LinearEquiv.prodCongr (LinearEquiv.refl K _) e₁.symm ≪≫ₗ e ≪≫ₗ e₂ ≪≫ₗ
              LinearEquiv.prodUnique.symm)
        | succ b ihb =>
          rintro l rfl hl ha
          obtain ⟨e⟩ := nonempty_hom_exchange (T := T) (hε := hε) hU (b + 1 + d) b hl (by omega)
          obtain ⟨e₁⟩ := ih (b + 1 + d) (b + 1) (by omega) (by omega) (by omega)
          obtain ⟨e₂⟩ := ih (b + 1 + d + 1) (b + 2) (by omega) (by omega) (by omega)
          obtain ⟨e₃⟩ := ihb (b + 1 + d + 1) (by omega) (by omega) (by omega)
          exact Module.nonempty_equiv_fin_of_prod_equiv (fusionN_le_one _ _ _ _)
            (fusionN_le_one _ _ _ _) (by simp only [fusionN_zero]; split_ifs <;> omega)
            (LinearEquiv.prodCongr (LinearEquiv.refl K _) e₁.symm ≪≫ₗ e ≪≫ₗ
              LinearEquiv.prodCongr e₂ e₃)
      -- the target has the larger index: induction from the zero object `V_{k+1}` down
      have h2 : ∀ t l a, a = l + (d + 2) → a + t = k + 1 → P l a := by
        intro t
        induction t with
        | zero =>
          rintro l a - rfl hl ha
          exact htop l hl
        | succ t iht =>
          rintro l a rfl ht hl ha
          obtain ⟨e⟩ := nonempty_hom_exchange (T := T) (hε := hε) hU l (l + (d + 1)) (by omega)
            (by omega)
          obtain ⟨e₁⟩ := ih (l + 2) (l + (d + 1) + 1) (by omega) (by omega) (by omega)
          obtain ⟨e₂⟩ := ih (l + 1) (l + (d + 1)) (by omega) (by omega) (by omega)
          obtain ⟨e₃⟩ := iht (l + 1) (l + (d + 1) + 2) (by omega) (by omega) (by omega) (by omega)
          exact Module.nonempty_equiv_fin_of_prod_equiv (fusionN_le_one _ _ _ _)
            (fusionN_le_one _ _ _ _) (by simp only [fusionN_zero]; split_ifs <;> omega)
            (LinearEquiv.prodCongr (LinearEquiv.refl K _) e₁.symm ≪≫ₗ
              LinearEquiv.prodComm K _ _ ≪≫ₗ e ≪≫ₗ LinearEquiv.prodCongr e₃ e₂)
      rintro l a (h | h) hl ha
      · exact h1 a l h hl ha
      · exact h2 (k + 1 - a) l a h (by omega) hl ha
  rcases Nat.le_total l a with h | h
  · exact key (a - l) l a (.inr (by omega)) hl ha
  · exact key (l - a) l a (.inl (by omega)) hl ha

/-- **There are no morphisms between different members.** -/
theorem hom_obj_eq_zero_root (h0 : qint δ (k + 2) = 0) {l a : ℕ} (hl : l ≤ k + 1) (ha : a ≤ k + 1)
    (h : l ≠ a) (f : obj T hε hU l hl ⟶ obj T hε hU a ha) : f = 0 := by
  obtain ⟨e⟩ := free_hom_obj (T := T) (hε := hε) hU h0 l a hl ha
  rw [fusionN_zero, if_neg fun h' => h h'.1] at e
  exact e.injective (Subsingleton.elim _ _)

/-- **Morphism modules of the fusion products**: `Hom (V_l, V_i ⊗ V_j)` is free of rank
`N_{ij}^l`. -/
theorem free_hom_obj_tensor (h0 : qint δ (k + 2) = 0) (i : ℕ) (hi : i ≤ k) :
    ∀ (j : ℕ) (hj : j ≤ k + 1) (l : ℕ) (hl : l ≤ k + 1),
      Nonempty ((obj T hε hU l hl ⟶ obj T hε hU i (by omega) ⊗ obj T hε hU j hj) ≃ₗ[K]
        (Fin (fusionN k i j l) → K)) := by
  have hD := free_hom_obj (T := T) (hε := hε) hU h0
  intro j
  induction j using Nat.twoStepInduction with
  | zero =>
    intro hj l hl
    obtain ⟨e⟩ := hD l i hl (by omega)
    exact ⟨homCongrLinear (Iso.refl _) (ρ_ (obj T hε hU i (by omega))) ≪≫ₗ e⟩
  | one =>
    intro hj l hl
    rw [obj_one]
    rcases i with _ | m
    · obtain ⟨e⟩ := hD l 1 hl hj
      rw [obj_one] at e
      have hn : fusionN k 0 1 l = fusionN k 1 0 l := by unfold fusionN; split_ifs <;> omega
      rw [hn]
      exact ⟨homCongrLinear (Iso.refl _) (λ_ (strand T hε)) ≪≫ₗ e⟩
    · obtain ⟨s⟩ := (isSplit_obj (T := T) (hε := hε) hU m (by omega)).homEquivRight K
        (obj T hε hU l hl)
      obtain ⟨e₁⟩ := hD l (m + 2) hl (by omega)
      obtain ⟨e₂⟩ := hD l m hl (by omega)
      exact Module.nonempty_equiv_fin_of_prod_equiv (m := 0) (by omega) (fusionN_le_one _ _ _ _)
        (by unfold fusionN; split_ifs <;> omega)
        (LinearEquiv.prodUnique ≪≫ₗ s ≪≫ₗ LinearEquiv.prodCongr e₁ e₂)
  | more j ih0 ih1 =>
    intro hj l hl
    rcases Nat.lt_or_ge k l with hlk | hlk
    · obtain rfl : l = k + 1 := by omega
      haveI : Subsingleton (obj T hε hU (k + 1) hl ⟶
          obj T hε hU i (by omega) ⊗ obj T hε hU (j + 2) hj) :=
        subsingleton_of_forall_eq 0 fun f => by
          rw [← Category.id_comp f, id_obj_last hU h0, Limits.zero_comp]
      have hn : fusionN k i (j + 2) (k + 1) = 0 := by unfold fusionN; split_ifs <;> omega
      rw [hn]
      exact ⟨LinearEquiv.ofSubsingleton _ _⟩
    set Z := obj T hε hU i (by omega) ⊗ obj T hε hU (j + 1) (by omega) with hZ
    -- split the last strand off the second factor
    have hs := (isSplit_obj (T := T) (hε := hε) hU j hj).whiskerLeft
      (obj T hε hU i (by omega))
    obtain ⟨s⟩ := hs.homEquivRight K (obj T hε hU l hl)
    obtain ⟨e₀⟩ := ih0 (by omega) l hl
    -- move the strand to the source
    let t : (obj T hε hU l hl ⟶ obj T hε hU i (by omega) ⊗ obj T hε hU (j + 1) (by omega) ⊗
        strand T hε) ≃ₗ[K] (obj T hε hU l hl ⊗ strand T hε ⟶ Z) :=
      homCongrLinear (Iso.refl _) (α_ _ _ _).symm ≪≫ₗ
        (tensorRightHomLinearEquiv K (obj T hε hU l hl) (strand T hε) (strand T hε) Z).symm
    let c := (LinearEquiv.prodCongr (LinearEquiv.refl K _) e₀.symm) ≪≫ₗ s.symm ≪≫ₗ t
    rcases l with _ | m
    · obtain ⟨e₁⟩ := ih1 (by omega) 1 (by omega)
      rw [obj_one] at e₁
      exact Module.nonempty_equiv_fin_of_prod_equiv (b := 0) (fusionN_le_one _ _ _ _)
        (fusionN_le_one _ _ _ _) (by unfold fusionN; split_ifs <;> omega)
        (c ≪≫ₗ homCongrLinear (λ_ (strand T hε)) (Iso.refl _) ≪≫ₗ e₁ ≪≫ₗ
          LinearEquiv.prodUnique.symm)
    · obtain ⟨u⟩ := (isSplit_obj (T := T) (hε := hε) hU m (by omega)).homEquivLeft K Z
      obtain ⟨e₁⟩ := ih1 (by omega) (m + 2) (by omega)
      obtain ⟨e₂⟩ := ih1 (by omega) m (by omega)
      exact Module.nonempty_equiv_fin_of_prod_equiv (fusionN_le_one _ _ _ _)
        (fusionN_le_one _ _ _ _) (by unfold fusionN; split_ifs <;> omega)
        (c ≪≫ₗ u ≪≫ₗ LinearEquiv.prodCongr e₁ e₂)

/-- **The truncated Clebsch–Gordan rule at every root of unity**: `V_i ⊗ V_j` is the direct sum of
the `V_l` with `|i - j| ≤ l ≤ min (i + j) (2 k - i - j)` and `i + j + l` even, each once. -/
theorem isSumOf_obj_tensor_root (h0 : qint δ (k + 2) = 0) (i j : Fin (k + 1)) :
    IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega))
      (obj T hε hU i (by omega) ⊗ obj T hε hU j (by omega)) fun l => fusionN k i j l := by
  rcases subsingleton_or_nontrivial K with hK | hK
  · -- over the zero ring every object is zero
    have hall : ∀ {X Y : TLMonObj T hε} (f g : X ⟶ Y), f = g := fun f g =>
      (Module.subsingleton K _).elim f g
    exact ⟨fun _ _ => 0, fun _ _ => 0, fun _ _ _ => hall _ _, hall _ _⟩
  let V : Fin (k + 1) → TLMonObj T hε := fun l => obj T hε hU l (by omega)
  set X := obj T hε hU i (by omega) ⊗ obj T hε hU j (by omega)
  have e : ∀ l, Nonempty ((V l ⟶ X) ≃ₗ[K] (Fin (fusionN k i j l) → K)) := fun l =>
    free_hom_obj_tensor hU h0 i (by omega) j (by omega) l (by omega)
  haveI : ∀ l, Module.Free K (V l ⟶ X) := fun l => let ⟨e⟩ := e l; Module.Free.of_equiv e.symm
  have := (isSumOf_finrank_of_dominates (R := K) (V := V) (fun l => end_obj hU l (by omega))
    (fun l m hlm f => hom_obj_eq_zero_root hU h0 _ _ (fun h => hlm (Fin.ext h)) f)
    (id_mem_factoring_all hU h0 X)).1
  convert this using 2 with l
  obtain ⟨e⟩ := e l
  rw [e.finrank_eq, Module.finrank_fin_fun]

/-- **Semisimplicity at every root of unity, over a local ring**: every object is a finite direct
sum of the objects `V_0, …, V_k`. -/
theorem exists_isSumOf_root [IsLocalRing K] (h0 : qint δ (k + 2) = 0) (X : TLMonObj T hε) :
    ∃ n : Fin (k + 1) → ℕ, IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) X n := by
  let V : Fin (k + 1) → TLMonObj T hε := fun l => obj T hε hU l (by omega)
  have h1 : ∀ l, Function.Bijective fun r : K => r • 𝟙 (V l) := fun l => end_obj hU l (by omega)
  have h2 : ∀ l m, l ≠ m → ∀ f : V l ⟶ V m, f = 0 := fun l m hlm f =>
    hom_obj_eq_zero_root hU h0 _ _ (fun h => hlm (Fin.ext h)) f
  haveI := fun l => (free_hom_of_dominates h1 h2 (id_mem_factoring_all hU h0 X) l).2
  exact ⟨_, (isSumOf_finrank_of_dominates h1 h2 (id_mem_factoring_all hU h0 X)).1⟩

/-- **Each `V_i` is isomorphic to its dual**, at every root of unity. -/
theorem nonempty_dual_root {A ι : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2)
    (hι : ι ^ 2 = -1) (h0 : qint δ (k + 2) = 0) : ∀ (i : ℕ) (hi : i ≤ k),
      Nonempty (obj T hε hU i (by omega) ≅ (obj T hε hU i (by omega))ᘁ) :=
  nonempty_dual_of_hom hU hA hδ hι fun m hm =>
    ⟨hom_obj_eq_zero_root hU h0 _ _ (by omega), hom_obj_eq_zero_root hU h0 _ _ (by omega)⟩

end

/-! ## The conditions on quantum integers -/

section Arithmetic

variable {K : Type*} [CommRing K] {u w : K} {k : ℕ}

/-- If `u²` has order `k + 2` in the strong sense that `u^{2 j} - 1` is a unit for `0 < j < k + 2`,
then `[1], …, [k + 1]` are units and `[k + 2] = 0`. In a field this says that `u²` is a primitive
root of unity of order `k + 2`; the order of `u` can be `k + 2` or `2 (k + 2)`. -/
theorem qint_of_sq_order (h : u * w = 1) (h1 : ∀ j ≤ k, IsUnit ((u ^ 2) ^ (j + 1) - 1))
    (h2 : (u ^ 2) ^ (k + 2) = 1) :
    (∀ j ≤ k, IsUnit (qint (u + w) (j + 1))) ∧ qint (u + w) (k + 2) = 0 := by
  have hsub : ∀ n, (u - w) * qint (u + w) n * u ^ n = (u ^ 2) ^ n - 1 := by
    intro n
    have h1 : u ^ n * w ^ n = 1 := by rw [← mul_pow, h, one_pow]
    rw [sub_mul_qint h, ← pow_mul, mul_comm 2 n, pow_mul]
    linear_combination -h1
  have hd : IsUnit (u - w) := by
    have := h1 0 (Nat.zero_le _)
    rw [← hsub, qint_one, mul_one] at this
    exact isUnit_of_mul_isUnit_left this
  refine ⟨fun j hj => ?_, ?_⟩
  · have := h1 j hj
    rw [← hsub] at this
    exact isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_left this)
  · have := hsub (k + 2)
    rw [h2, sub_self] at this
    exact hd.mul_right_eq_zero.1 (((IsUnit.of_mul_eq_one (a := u) w h).pow _).mul_left_eq_zero.1 this)

/-- In a domain where a primitive root `u²` of order `k + 2` exists and `k + 2` is a unit, the
conditions hold. -/
theorem qint_of_isPrimitiveRoot_sq [IsDomain K] (h : u * w = 1)
    (hu : IsPrimitiveRoot (u ^ 2) (k + 2)) (hk : IsUnit ((k + 2 : ℕ) : K)) :
    (∀ j ≤ k, IsUnit (qint (u + w) (j + 1))) ∧ qint (u + w) (k + 2) = 0 := by
  refine qint_of_sq_order h (fun j hj => ?_) hu.pow_eq_one
  have h1 : (u ^ 2) ^ (j + 1) - 1 ≠ 0 :=
    sub_ne_zero.2 (hu.pow_ne_one_of_pos_of_lt (by omega) (by omega))
  have h2 : ∑ i ∈ Finset.range (k + 2), ((u ^ 2) ^ (j + 1)) ^ i = 0 := by
    refine (mul_eq_zero.1 (?_ : ((u ^ 2) ^ (j + 1) - 1) * _ = 0)).resolve_left h1
    rw [mul_geom_sum, pow_right_comm, hu.pow_eq_one, one_pow, sub_self]
  refine isUnit_of_dvd_unit ?_ hk
  have h3 : ((k + 2 : ℕ) : K) =
      -∑ i ∈ Finset.range (k + 2), (((u ^ 2) ^ (j + 1)) ^ i - 1 ^ i) := by
    rw [Finset.sum_sub_distrib, h2]; simp
  rw [h3]
  exact (Finset.dvd_sum fun i _ => sub_dvd_pow_sub_pow _ 1 i).neg_right

/-- **The case `u = ±1`**: if `u² = 1`, `k + 2 = 0` in `K` and `1, …, k + 1` are units (a field of
characteristic `k + 2`), then `[1], …, [k + 1]` are units and `[k + 2] = 0`. -/
theorem qint_of_sq_eq_one (h : u * w = 1) (hu : u ^ 2 = 1)
    (h1 : ∀ j ≤ k, IsUnit ((j + 1 : ℕ) : K)) (h2 : ((k + 2 : ℕ) : K) = 0) :
    (∀ j ≤ k, IsUnit (qint (u + w) (j + 1))) ∧ qint (u + w) (k + 2) = 0 := by
  have hw : w = u := by linear_combination u * h - w * hu
  have hq : ∀ n, qint (u + w) (n + 1) = u ^ n * ((n + 1 : ℕ) : K) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [qint_succ_left h, ih, hw]; push_cast; ring
  have huu : IsUnit u := IsUnit.of_mul_eq_one (a := u) w h
  refine ⟨fun j hj => ?_, ?_⟩
  · rw [hq]; exact (huu.pow j).mul (h1 j hj)
  · rw [hq, h2, mul_zero]

end Arithmetic

end QOU.HeckeTemperleyLieb.TLGluedBraided
