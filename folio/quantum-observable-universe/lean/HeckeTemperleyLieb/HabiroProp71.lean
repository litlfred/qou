import HeckeTemperleyLieb.CableEntries

/-!
# Habiro 2000, Proposition 7.1: the coloured Borromean rings

`habiroProp71`: over any commutative ring with a unit `A`, `a = A²`, the Kauffman bracket of the Borromean rings coloured by
Habiro's basis satisfies `⟨R_l, R_m, R_n⟩ = 0` unless `l = m = n`, and
`⟨R_n, R_n, R_n⟩ = (a - a⁻¹)^{4n} [n]!² [2n+1]!`.

**Why.** Unequal colours give `0` by `bor_eq_zero`. For equal colours the same vanishing allows two of the three `R_n` to be
replaced by `zⁿ`, that is, by plain cables `X` and `Y` of `n` strands. The third component is then a ring around `Y` and the
returning cable `Y'`, coloured by `R_n`, and this element of the Temperley–Lieb algebra on `2n` strands kills everything
that factors through fewer strands. What remains of each of the two clasps between `X` and `Y` is a scalar (`ent_scalar_low`),
an entry of the R-matrix: `∏_{k≤n} (1 - a^{-2k})` for one and `∏_{k≤n} (1 - a^{2k})` for the mirror image. The rest is the
closure of `R_n` on `2n` strands, computed in `closure_habR`.

Cited result: 1172-3#proposition:7.1

-- Ref: [habiro2000] K. Habiro, On the colored Jones polynomials of some simple links, RIMS Kôkyûroku 1172
--   (2000) 34–43, Prop. 7.1 (p. 41).
-/

open CategoryTheory MonoidalCategory Polynomial

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc RingAround TLRectFibre

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-! ## The entries of the turned clasps -/

section Entries

variable {q : K} (hq : IsUnit q) (hd : δ = -(q + Ring.inverse q))

theorem ent_rho_inv (X : TLCat K δ) (x : Fin X.n → Fin 2) (o : Fin 0 → Fin 2) (y : Fin X.n → Fin 2) :
    ent q (ρ_ X).inv (Fin.append x o) y = if x = y then 1 else 0 := by
  have h : (Fin.append x o : Fin (X.n + 0) → Fin 2) = x := by
    rw [Subsingleton.elim o Fin.elim0, Fin.append_elim0]; rfl
  rw [rho_inv]
  exact (congrArg (fun w => ent q (𝟙 X) w y) h).trans (ent_id x y)

theorem ent_comp_rho_hom {W X : TLCat K δ} (f : W ⟶ X ⊗ 𝟙_ _) (x : Fin X.n → Fin 2) (o : Fin 0 → Fin 2) (y : Fin W.n → Fin 2) :
    ent q (f ≫ (ρ_ X).hom) x y = ent q f (Fin.append x o) y := by
  have h : (Fin.append x o : Fin (X.n + 0) → Fin 2) = x := by
    rw [Subsingleton.elim o Fin.elim0, Fin.append_elim0]; rfl
  rw [rho_hom]
  exact (congrArg (fun w => ent q w x y) (Category.comp_id f)).trans (congrArg (fun w => ent q f w y) h).symm

include hq hd in
theorem ent_turnK {X X' M : TLCat K δ} (e' : X' ⊗ X ⟶ 𝟙_ _) (k : X ⟶ X ⊗ M) (m : Fin M.n → Fin 2) (x' : Fin X'.n → Fin 2)
    (x : Fin X.n → Fin 2) (o : Fin 0 → Fin 2) :
    ent q (turnK e' k) m (Fin.append x' x) = ∑ w, ent q e' o (Fin.append x' w) * ent q k (Fin.append w m) x := by
  unfold turnK
  rw [show X' ◁ k ≫ (α_ X' X M).inv ≫ e' ▷ M ≫ (λ_ M).hom = ((X' ◁ k ≫ (α_ X' X M).inv) ≫ e' ▷ M) ≫ (λ_ M).hom by simp,
    ent_comp_lam_hom hq hd _ o, ent_comp_wr hq hd]
  refine (sum_words (a := X'.n) (b := X.n) _).trans ?_
  simp only [ent_comp_assoc_inv hq hd, ent_wl]
  rw [Finset.sum_eq_single x']
  · simp
  · intro y _ hy; refine Finset.sum_eq_zero fun w _ => ?_; rw [if_neg hy]; simp
  · simp

include hq hd in
theorem ent_turnH {X X' M : TLCat K δ} (u' : 𝟙_ _ ⟶ X' ⊗ X) (h : X ⊗ M ⟶ X) (m : Fin M.n → Fin 2) (x' : Fin X'.n → Fin 2)
    (x : Fin X.n → Fin 2) (o : Fin 0 → Fin 2) :
    ent q (turnH u' h) (Fin.append x' x) m = ∑ w, ent q h x (Fin.append w m) * ent q u' (Fin.append x' w) o := by
  unfold turnH
  rw [show (λ_ M).inv ≫ u' ▷ M ≫ (α_ X' X M).hom ≫ X' ◁ h = (((λ_ M).inv ≫ u' ▷ M) ≫ (α_ X' X M).hom) ≫ X' ◁ h by simp,
    ent_comp_wl hq hd]
  refine (sum_words (a := X.n) (b := M.n) _).trans ?_
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [Finset.sum_eq_single m]
  · rw [ent_comp_assoc_hom hq hd, ent_comp_wr hq hd]
    congr 1
    refine (Fintype.sum_eq_single o fun x hx => absurd (Subsingleton.elim _ _) hx).trans ?_
    rw [ent_lam_inv, if_pos rfl, mul_one]
  · intro y _ hy
    rw [ent_comp_assoc_hom hq hd, ent_comp_wr hq hd]
    refine mul_eq_zero_of_right _ (Finset.sum_eq_zero fun z _ => ?_)
    rw [ent_lam_inv, if_neg hy, mul_zero]
  · simp

include hq hd in
/-- The entry of a clasp after a cup. -/
theorem ent_clK {X Y Y' : TLCat K δ} (u : 𝟙_ _ ⟶ Y ⊗ Y') (c : X ⊗ Y ⟶ X ⊗ Y) (x x0 : Fin X.n → Fin 2) (y : Fin Y.n → Fin 2)
    (y' : Fin Y'.n → Fin 2) (o : Fin 0 → Fin 2) :
    ent q (((((ρ_ X).inv ≫ X ◁ u) ≫ (α_ X Y Y').inv) ≫ c ▷ Y') ≫ (α_ X Y Y').hom) (Fin.append x (Fin.append y y')) x0 =
      ∑ w, ent q c (Fin.append x y) (Fin.append x0 w) * ent q u (Fin.append w y') o := by
  rw [ent_comp_assoc_hom hq hd, ent_comp_wr hq hd]
  refine (sum_words (a := X.n) (b := Y.n) _).trans ?_
  have h : ∀ (w1 : Fin X.n → Fin 2) (w2 : Fin Y.n → Fin 2),
      ent q (((ρ_ X).inv ≫ X ◁ u) ≫ (α_ X Y Y').inv) (Fin.append (Fin.append w1 w2) y') x0 =
        ent q u (Fin.append w2 y') o * if w1 = x0 then 1 else 0 := by
    intro w1 w2
    rw [ent_comp_assoc_inv hq hd, ent_comp_wl hq hd]
    refine (Fintype.sum_eq_single o fun x hx => absurd (Subsingleton.elim _ _) hx).trans ?_
    rw [ent_rho_inv]
  rw [Finset.sum_eq_single x0]
  · refine Finset.sum_congr rfl fun w _ => ?_
    rw [h]; simp
  · intro y _ hy; refine Finset.sum_eq_zero fun w _ => ?_; rw [h, if_neg hy]; simp
  · simp

include hq hd in
/-- The entry of a clasp before a cap. -/
theorem ent_clH {X Y Y' : TLCat K δ} (e : Y ⊗ Y' ⟶ 𝟙_ _) (f : X ⊗ Y ⟶ X ⊗ Y) (x x0 : Fin X.n → Fin 2) (y : Fin Y.n → Fin 2)
    (y' : Fin Y'.n → Fin 2) (o : Fin 0 → Fin 2) :
    ent q ((((α_ X Y Y').inv ≫ f ▷ Y') ≫ (α_ X Y Y').hom) ≫ X ◁ e ≫ (ρ_ X).hom) x (Fin.append x0 (Fin.append y y')) =
      ∑ w, ent q e o (Fin.append w y') * ent q f (Fin.append x w) (Fin.append x0 y) := by
  rw [← Category.assoc _ (X ◁ e), ent_comp_rho_hom _ x o, ent_comp_wl hq hd]
  refine (sum_words (a := Y.n) (b := Y'.n) _).trans ?_
  refine Finset.sum_congr rfl fun w _ => ?_
  have h : ∀ (v : Fin (X ⊗ Y).n → Fin 2) (z : Fin Y'.n → Fin 2),
      ent q (α_ X Y Y').inv (Fin.append v z) (Fin.append x0 (Fin.append y y')) =
        if v = Fin.append x0 y ∧ z = y' then 1 else 0 := by
    intro v z
    obtain ⟨v1, v2, rfl⟩ := exists_append (a := X.n) (b := Y.n) v
    rw [ent_assoc_inv]
    refine if_congr ?_ rfl rfl
    rw [word_ext, wl_append, wl_append, wr_append, wr_append, word_ext, wl_append, wl_append, wr_append, wr_append,
      word_ext (x := Fin.append v1 v2), wl_append, wl_append, wr_append, wr_append, and_assoc]
  have h2 : ∀ z, ent q (((α_ X Y Y').inv ≫ f ▷ Y') ≫ (α_ X Y Y').hom) (Fin.append x (Fin.append w z)) (Fin.append x0 (Fin.append y y')) =
      if z = y' then ent q f (Fin.append x w) (Fin.append x0 y) else 0 := by
    intro z
    rw [ent_comp_assoc_hom hq hd, ent_comp_wr hq hd]
    refine (Finset.sum_eq_single (Fin.append x0 y) (fun v _ hv => ?_) (fun hv => absurd (Finset.mem_univ _) hv)).trans ?_
    · rw [h, if_neg (fun h => hv h.1), mul_zero]
    · rw [h]; by_cases hz : z = y' <;> simp [hz]
  rw [Finset.sum_eq_single y']
  · rw [h2, if_pos rfl]
  · intro z _ hz; rw [h2, if_neg hz, mul_zero]
  · simp

end Entries

/-! ## The mirror image -/

/-- Two braidings of the Temperley–Lieb category that agree on two strands agree. -/
theorem braid_ext (B₁ B₂ : BraidedCategory (TLCat K δ)) (h : (B₁.braiding (obj δ 1) (obj δ 1)).hom = (B₂.braiding (obj δ 1) (obj δ 1)).hom)
    (X Y : TLCat K δ) : (B₁.braiding X Y).hom = (B₂.braiding X Y).hom := by
  have h1 : ∀ X : TLCat K δ, (B₁.braiding X (obj δ 1)).hom = (B₂.braiding X (obj δ 1)).hom := by
    intro X
    induction X using obj_induction with
    | h0 => exact (@braiding_tensorUnit_left _ _ _ B₁ _).trans (@braiding_tensorUnit_left _ _ _ B₂ _).symm
    | hs Z ih =>
      refine (@BraidedCategory.braiding_tensor_left_hom _ _ _ B₁ Z (obj δ 1) (obj δ 1)).trans (Eq.trans ?_
        (@BraidedCategory.braiding_tensor_left_hom _ _ _ B₂ Z (obj δ 1) (obj δ 1)).symm)
      rw [ih, h]
  induction Y using obj_induction with
  | h0 => exact (@braiding_tensorUnit_right _ _ _ B₁ _).trans (@braiding_tensorUnit_right _ _ _ B₂ _).symm
  | hs Z ih =>
    refine (@BraidedCategory.braiding_tensor_right_hom _ _ _ B₁ X Z (obj δ 1)).trans (Eq.trans ?_
      (@BraidedCategory.braiding_tensor_right_hom _ _ _ B₂ X Z (obj δ 1)).symm)
    rw [ih, h1]

variable (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

include hδ in
theorem hδ_inv : δ = -(((A⁻¹ : Kˣ) : K) ^ 2 + (((A⁻¹)⁻¹ : Kˣ) : K) ^ 2) := by rw [inv_inv, hδ]; ring

theorem kauf_inv : ((kaufBraided A hδ).braiding (obj δ 1) (obj δ 1)).inv =
    ((kaufBraided A⁻¹ (hδ_inv A hδ)).braiding (obj δ 1) (obj δ 1)).hom := by
  have hab : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  have hl : (cupU ≫ capU : 𝟙_ (TLCat K δ) ⟶ 𝟙_ (TLCat K δ)) = δ • 𝟙 (𝟙_ (TLCat K δ)) := cupH_capH 0
  refine (cancel_epi ((kaufBraided A hδ).braiding (obj δ 1) (obj δ 1)).hom).mp ?_
  rw [Iso.hom_inv_id]
  rw [show ((kaufBraided A hδ).braiding (obj δ 1) (obj δ 1)).hom = _ from (kaufBraided_one_one A hδ).trans (kauf_eq A),
    show ((kaufBraided A⁻¹ (hδ_inv A hδ)).braiding (obj δ 1) (obj δ 1)).hom = _ from (kaufBraided_one_one A⁻¹ (hδ_inv A hδ)).trans (kauf_eq A⁻¹),
    inv_inv]
  have hU : (capU ≫ cupU) ≫ (capU ≫ cupU) = δ • (capU ≫ cupU : obj δ 1 ⊗ obj δ 1 ⟶ obj δ 1 ⊗ obj δ 1) := by
    rw [Category.assoc, ← Category.assoc cupU, hl, Linear.smul_comp, Category.id_comp, Linear.comp_smul]
  simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id, hU,
    smul_smul, smul_add]
  have e1 : ((A⁻¹ : Kˣ) : K) * (A : K) = 1 := by rw [mul_comm]; exact hab
  rw [hδ]
  match_scalars
  · linear_combination -hab
  · linear_combination ((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2) * hab

theorem dblCInv_eq (x y : ℕ) : dblCInv A hδ x y = dblC A⁻¹ (hδ_inv A hδ) x y := by
  have h : ∀ X Y : TLCat K δ, ((kaufBraided A hδ).braiding Y X).inv = ((kaufBraided A⁻¹ (hδ_inv A hδ)).braiding X Y).hom :=
    fun X Y => braid_ext (@reverseBraiding _ _ _ (kaufBraided A hδ)) (kaufBraided A⁻¹ (hδ_inv A hδ)) (kauf_inv A hδ) X Y
  show ((kaufBraided A hδ).braiding (obj δ y) (obj δ x)).inv ≫ ((kaufBraided A hδ).braiding (obj δ x) (obj δ y)).inv =
    ((kaufBraided A⁻¹ (hδ_inv A hδ)).braiding (obj δ x) (obj δ y)).hom ≫ ((kaufBraided A⁻¹ (hδ_inv A hδ)).braiding (obj δ y) (obj δ x)).hom
  rw [h, h]

/-- The scalar of a clasp. -/
def claspQ (n : ℕ) : K := ∏ k ∈ Finset.range n, (1 - ((A⁻¹ : Kˣ) : K) ^ (4 * (k + 1)))

theorem ent_dblC (n : ℕ) : ent (qS A) (dblC A hδ n n) (Fin.append (cw n 1) (cw n 0)) (Fin.append (cw n 0) (cw n 1)) = claspQ A n := by
  subst hδ
  letI := kaufS A
  have h1 := congrArg (fun f => f.1) (rhoS_braiding A (obj (δS A) n) (obj (δS A) n))
  have h2 : rhoM (qS A) (dblC A rfl n n) = brLin A n n ∘ₗ brLin A n n := by
    show rhoM (qS A) ((β_ (obj (δS A) n) (obj (δS A) n)).hom ≫ (β_ (obj (δS A) n) (obj (δS A) n)).hom) = _
    rw [rhoM_comp (qS_isUnit A) (δS_eq A)]
    exact congrArg₂ (fun f g => f ∘ₗ g) h1 h1
  unfold ent
  rw [h2]; exact brLin_sq_entry A n

/-! ## The value for equal colours -/

theorem closure_add_ptrN (x : ℕ) : ∀ (y : ℕ) (f : obj δ x ⊗ obj δ y ⟶ obj δ x ⊗ obj δ y), closure (x + y) f = closure x (ptrN y f)
  | 0, f => by
    refine congrArg (closure x) ?_
    show f = (ρ_ (obj δ x)).inv ≫ f ≫ (ρ_ (obj δ x)).hom
    rw [rho_inv, rho_hom]; exact ((Category.id_comp _).trans (Category.comp_id _)).symm
  | y + 1, f => by
    show closure (x + y) (closeLast (x + y) f) = closure x (ptrN y (ptr cupU capU (W := obj δ x ⊗ obj δ y) (W' := obj δ x ⊗ obj δ y) f))
    rw [closeLast_eq]; exact closure_add_ptrN x y _

theorem low_pr {N : ℕ} {p : K[X]} (hp : ∀ k, k + 2 = N → pr A hδ k p = 0) {g : obj δ N ⟶ obj δ N} (hg : g ∈ low δ N) :
    g ≫ pr A hδ N p = 0 := by
  induction hg using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨k, hk, u, v, rfl⟩ := hx
    have h0 : (aeval (ringE A hδ k) p : End (obj δ k)).asHom = 0 := hp k hk
    rw [Category.assoc, aeval_natural, h0]
    exact (congrArg (u ≫ ·) Limits.zero_comp).trans Limits.comp_zero
  | zero => exact Limits.zero_comp
  | add x y _ _ hx hy => rw [Preadditive.add_comp, hx, hy, add_zero]
  | smul c x _ hx => rw [Linear.smul_comp, hx, smul_zero]

include hδ in
theorem end_one_scalar (g : obj δ 1 ⟶ obj δ 1) : ∃ c : K, g = c • 𝟙 _ := by
  obtain ⟨c, h, -⟩ := ent_scalar_low (qS_isUnit A) (hδ.trans (δS_eq A)) 0 g
  rw [low_one, Submodule.mem_bot, sub_eq_zero] at h
  exact ⟨c, h⟩

/-- **The Borromean rings with two plain cables and one component coloured by `p`**, when `p` of a ring around `2n` strands kills
the morphisms through fewer strands. -/
theorem closure_clasp (n : ℕ) (p : K[X]) (hp : ∀ k, k + 2 = n + n → pr A hδ k p = 0) :
    closure (n + n) (dblC A hδ n n ≫ aeval (adjT A hδ n n) p (dblCInv A hδ n n)) =
      claspQ A n * claspQ A⁻¹ n * closure (n + n) (pr A hδ (n + n) p) := by
  obtain ⟨m, rfl, ⟨N⟩⟩ := exists_ncup K δ n
  have hd1 := hδ.trans (δS_eq A)
  have hd2 := (hδ_inv A hδ).trans (δS_eq A⁻¹)
  rw [closure_add_ptrN, N.close, cl_bend N.c.u N.c.e _ (dblCInv A hδ m m) _ _ (aeval_adjT_bend A hδ m m m N.c.e p (dblCInv A hδ m m)),
    ← Category.assoc, turn_eq N.c.zig N.c.zag]
  rw [N.lclose (end_one_scalar A hδ) m]
  generalize hk : (((((ρ_ (obj δ m)).inv ≫ obj δ m ◁ N.c.u) ≫ (α_ (obj δ m) (obj δ m) (obj δ m)).inv) ≫ dblC A hδ m m ▷ obj δ m) ≫
    (α_ (obj δ m) (obj δ m) (obj δ m)).hom) = k
  generalize hh : (((α_ (obj δ m) (obj δ m) (obj δ m)).inv ≫ dblCInv A hδ m m ▷ obj δ m) ≫ (α_ (obj δ m) (obj δ m) (obj δ m)).hom) ≫
    obj δ m ◁ N.c.e ≫ (ρ_ (obj δ m)).hom = h
  have o : Fin 0 → Fin 2 := Fin.elim0
  have s1 : ent (qS A) (turnK N.c.e' k) (Fin.append (cw m 0) (cw m 0)) (Fin.append (cw m 0) (cw m 0)) = claspQ A m := by
    rw [ent_turnK (qS_isUnit A) hd1 _ _ _ _ _ o]
    simp only [N.ent_e' _ (qS_isUnit A) hd1, ite_mul, one_mul, zero_mul]
    rw [Finset.sum_ite_eq' Finset.univ (cw m 1), if_pos (Finset.mem_univ _), ← hk, ent_clK (qS_isUnit A) hd1 _ _ _ _ _ _ o]
    simp only [N.ent_u _ (qS_isUnit A) hd1, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_ite_eq' Finset.univ (cw m 1), if_pos (Finset.mem_univ _)]
    exact ent_dblC A hδ m
  have s2 : ent (qS A⁻¹) (turnH N.c.u' h) (Fin.append (cw m 1) (cw m 1)) (Fin.append (cw m 1) (cw m 1)) = claspQ A⁻¹ m := by
    rw [ent_turnH (qS_isUnit A⁻¹) hd2 _ _ _ _ _ o]
    simp only [N.ent_u' _ (qS_isUnit A⁻¹) hd2, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_ite_eq' Finset.univ (cw m 0), if_pos (Finset.mem_univ _), ← hh, ent_clH (qS_isUnit A⁻¹) hd2 _ _ _ _ _ _ o]
    simp only [N.ent_e _ (qS_isUnit A⁻¹) hd2, ite_mul, one_mul, zero_mul]
    rw [Finset.sum_ite_eq' Finset.univ (cw m 0), if_pos (Finset.mem_univ _), dblCInv_eq]
    exact ent_dblC A⁻¹ (hδ_inv A hδ) m
  obtain ⟨a, ha, ha'⟩ := ent_scalar_low (qS_isUnit A) hd1 0 (N := m + m) (turnK N.c.e' k)
  obtain ⟨b, hb, hb'⟩ := ent_scalar_low (qS_isUnit A⁻¹) hd2 1 (N := m + m) (turnH N.c.u' h)
  have ha2 := ha' (cw (m + m) 0)
  have hb2 := hb' (cw (m + m) 1)
  rw [if_pos rfl, cw_add] at ha2 hb2
  have ea : a = claspQ A m := ha2.symm.trans s1
  have eb : b = claspQ A⁻¹ m := hb2.symm.trans s2
  have k1 : (turnK N.c.e' k : obj δ (m + m) ⟶ obj δ (m + m)) ≫ pr A hδ (m + m) p = a • pr A hδ (m + m) p := by
    have := low_pr A hδ hp ha
    rw [Preadditive.sub_comp, Linear.smul_comp, sub_eq_zero] at this
    exact this.trans (congrArg (a • ·) (Category.id_comp _))
  have k2 : pr A hδ (m + m) p ≫ (turnH N.c.u' h : obj δ (m + m) ⟶ obj δ (m + m)) = b • pr A hδ (m + m) p := by
    have := low_pr A hδ hp hb
    rw [Preadditive.sub_comp, Linear.smul_comp, sub_eq_zero] at this
    exact (aeval_natural A hδ p _).symm.trans (this.trans (congrArg (b • ·) (Category.id_comp _)))
  have k3 : (turnK N.c.e' k : obj δ (m + m) ⟶ obj δ (m + m)) ≫ pr A hδ (m + m) p ≫ (turnH N.c.u' h : obj δ (m + m) ⟶ obj δ (m + m)) =
      (a * b) • pr A hδ (m + m) p := by
    rw [k2, Linear.comp_smul, k1, smul_smul, mul_comm]
  refine (congrArg (closure (m + m)) k3).trans ?_
  rw [closure_smul, ea, eb]

/-! ## Replacing `R_n` by `zⁿ` -/

theorem bor_add_right (p r s t : K[X]) : bor A hδ p r (s + t) = bor A hδ p r s + bor A hδ p r t := by
  rw [bor_eq, bor_eq, bor_eq]
  simp only [Polynomial.sum_def, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun m _ => ?_
  rw [map_add, LinearMap.add_apply, Preadditive.comp_add]
  exact (congrArg (_ * ·) (closure_add _ _ _)).trans (mul_add _ _ _)

theorem bor_add_left (p r s t : K[X]) : bor A hδ (s + t) p r = bor A hδ s p r + bor A hδ t p r := by
  rw [bor_cyclic, bor_add_right, bor_cyclic A hδ s, bor_cyclic A hδ t]

theorem bor_add_mid (p r s t : K[X]) : bor A hδ p (s + t) r = bor A hδ p s r + bor A hδ p t r := by
  rw [bor_cyclic, bor_add_left, bor_cyclic A hδ p s, bor_cyclic A hδ p t]

/-- `R_n` is monic of degree `n`. -/
theorem habR_eq (n : ℕ) : n = 0 ∨ ∃ L : K[X], L.natDegree < n ∧ habR A n = X ^ n + L := by
  rcases Nat.eq_zero_or_pos n with h | hn
  · exact Or.inl h
  refine Or.inr ?_
  have key : ∀ n : ℕ, ∃ L : K[X], L.degree < n ∧ habR A n = X ^ n + L := by
    intro n
    induction n with
    | zero => exact ⟨0, by simp, by simp [habR]⟩
    | succ n ih =>
      obtain ⟨L, h1, h2⟩ := ih
      refine ⟨X ^ n * C (aSum A (2 * n + 1)) + L * (X + C (aSum A (2 * n + 1))), ?_, ?_⟩
      · have hn : (n : WithBot ℕ) < ((n + 1 : ℕ) : WithBot ℕ) := by exact_mod_cast Nat.lt_succ_self n
        refine (degree_add_le _ _).trans_lt (max_lt ?_ ?_)
        · rw [mul_comm]; exact (degree_C_mul_X_pow_le _ _).trans_lt hn
        · rw [mul_add]
          refine (degree_add_le _ _).trans_lt (max_lt ?_ ?_)
          · refine (degree_mul_le _ _).trans_lt ?_
            by_cases hL : L = 0
            · rw [hL, degree_zero, WithBot.bot_add]; exact WithBot.bot_lt_coe _
            · rw [degree_eq_natDegree hL] at h1 ⊢
              have h3 : L.natDegree < n := by exact_mod_cast h1
              refine (add_le_add_right degree_X_le _).trans_lt ?_
              exact_mod_cast Nat.add_lt_add_right h3 1
          · refine (lt_of_le_of_lt ?_ h1).trans hn
            refine (degree_mul_le _ _).trans ?_
            exact (add_le_add_right degree_C_le _).trans_eq (add_zero _)
      · rw [habR, Finset.prod_range_succ]
        rw [show ∏ i ∈ Finset.range n, (X + C (aSum A (2 * i + 1))) = habR A n from rfl, h2]; ring
  obtain ⟨L, h1, h2⟩ := key n
  exact ⟨L, by
    by_cases h0 : L = 0
    · rw [h0, natDegree_zero]; exact hn
    · exact (natDegree_lt_iff_degree_lt h0).mpr h1, h2⟩

theorem bor_diag (n : ℕ) : bor A hδ (habR A n) (habR A n) (habR A n) = bor A hδ (X ^ n) (X ^ n) (habR A n) := by
  rcases habR_eq A n with rfl | ⟨L, hL, h⟩
  · simp [habR]
  have e1 : bor A hδ (habR A n) (habR A n) (habR A n) = bor A hδ (X ^ n) (habR A n) (habR A n) := by
    have : bor A hδ (habR A n) (habR A n) (habR A n) = bor A hδ (X ^ n + L) (habR A n) (habR A n) := by rw [← h]
    rw [this, bor_add_left, bor_cyclic A hδ L, bor_cyclic A hδ (habR A n) (habR A n) L, bor_eq_zero_of_lt A hδ _ _ hL, add_zero]
  have e2 : bor A hδ (X ^ n) (habR A n) (habR A n) = bor A hδ (X ^ n) (X ^ n + L) (habR A n) := by rw [← h]
  rw [e1, e2, bor_add_mid, bor_eq_zero_of_lt A hδ _ _ hL, add_zero]

theorem bor_X_pow (n : ℕ) (s : K[X]) : bor A hδ (X ^ n) (X ^ n) s =
    closure (n + n) (dblC A hδ n n ≫ aeval (adjT A hδ n n) s (dblCInv A hδ n n)) := by
  have h0 : ∀ l m, closure (l + m) (dblC A hδ l m ≫ aeval (adjT A hδ l m) s (dblCInv A hδ l m)) =
      closure (l + m) (dblC A hδ l m ≫ aeval (adjT A hδ l m) s (dblCInv A hδ l m)) := fun _ _ => rfl
  rw [bor_eq, X_pow_eq_monomial, sum_monomial_index, sum_monomial_index]
  · rw [one_mul, one_mul]
  · rw [mul_zero, zero_mul]
  · simp [Polynomial.sum_def]

/-! ## The quantum factorials -/

/-- `{k} = a^k - a^{-k} = (a - a⁻¹) [k]`. -/
theorem brace_eq (k : ℕ) : (A : K) ^ (2 * k) - ((A⁻¹ : Kˣ) : K) ^ (2 * k) = ((A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2) * aInt A k := by
  have h1 := aInt_succ A k
  have h2 := aInt_succ' A k
  linear_combination h1 - h2

theorem clasp_prod (n : ℕ) : claspQ A n * claspQ A⁻¹ n =
    ∏ k ∈ Finset.range n, -(((A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2) * aInt A (k + 1)) ^ 2 := by
  unfold claspQ
  rw [← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun k _ => ?_
  have h : (A : K) ^ (2 * (k + 1)) * ((A⁻¹ : Kˣ) : K) ^ (2 * (k + 1)) = 1 := by rw [← mul_pow, A.mul_inv, one_pow]
  rw [← brace_eq, inv_inv, show 4 * (k + 1) = 2 * (k + 1) + 2 * (k + 1) by ring, pow_add, pow_add]
  generalize (A : K) ^ (2 * (k + 1)) = P at *
  generalize ((A⁻¹ : Kˣ) : K) ^ (2 * (k + 1)) = Q at *
  linear_combination (P * Q - 1) * h

theorem ring_factor {n i : ℕ} (hi : i < n) : sVal A (2 * n) + aSum A (2 * i + 1) =
    -((((A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2) * aInt A (n - i)) * (((A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2) * aInt A (n + i + 1))) := by
  rw [← brace_eq, ← brace_eq]
  unfold sVal aSum
  obtain ⟨j, rfl⟩ : ∃ j, n = i + j := ⟨n - i, by omega⟩
  rw [show i + j - i = j by omega, show 2 * (2 * (i + j) + 1) = 2 * j + (4 * i + 2 * j + 2) by ring,
    show 2 * (i + j + i + 1) = 4 * i + 2 * j + 2 by ring, show 2 * (2 * i + 1) = 4 * i + 2 by ring]
  have h : (A : K) ^ (2 * j) * ((A⁻¹ : Kˣ) : K) ^ (2 * j) = 1 := by rw [← mul_pow, A.mul_inv, one_pow]
  have e1 : (A : K) ^ (4 * i + 2 * j + 2) = (A : K) ^ (4 * i + 2) * (A : K) ^ (2 * j) := by rw [← pow_add]; congr 1; ring
  have e2 : ((A⁻¹ : Kˣ) : K) ^ (4 * i + 2 * j + 2) = ((A⁻¹ : Kˣ) : K) ^ (4 * i + 2) * ((A⁻¹ : Kˣ) : K) ^ (2 * j) := by
    rw [← pow_add]; congr 1; ring
  rw [pow_add _ (2 * j), pow_add _ (2 * j), e1, e2]
  linear_combination (-(A : K) ^ (4 * i + 2) - ((A⁻¹ : Kˣ) : K) ^ (4 * i + 2)) * h

/-- **Habiro 2000, Proposition 7.1.** -/
theorem habiroProp71 : HabiroProp71 A hδ := by
  refine ⟨fun l m n h => bor_eq_zero A hδ h, fun n => ?_⟩
  rw [bor_diag, bor_X_pow, closure_clasp A hδ n (habR A n) ?_, closure_habR, clasp_prod]
  · rw [Finset.prod_congr rfl fun i hi => ring_factor A (Finset.mem_range.mp hi)]
    set d : K := (A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2
    have r1 : ∏ i ∈ Finset.range n, aInt A (n - i) = aFact A n := by
      unfold aFact
      rw [← Finset.prod_range_reflect]
      refine Finset.prod_congr rfl fun i hi => ?_
      have := Finset.mem_range.mp hi
      congr 1; omega
    have r2 : aFact A n * ∏ i ∈ Finset.range n, aInt A (n + i + 1) = aFact A (2 * n) := by
      unfold aFact; rw [two_mul, Finset.prod_range_add]
    have r3 : aFact A (2 * n + 1) = aFact A (2 * n) * aInt A (2 * n + 1) := by
      unfold aFact; rw [Finset.prod_range_succ]
    have p1 : ∏ k ∈ Finset.range n, -(d * aInt A (k + 1)) ^ 2 = (-1) ^ n * d ^ (2 * n) * aFact A n ^ 2 := by
      have : ∀ k, -(d * aInt A (k + 1)) ^ 2 = (-1 * d ^ 2) * aInt A (k + 1) ^ 2 := fun k => by ring
      simp only [this]
      rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range, Finset.prod_pow, mul_pow, ← pow_mul]; rfl
    have p2 : ∏ i ∈ Finset.range n, -(d * aInt A (n - i) * (d * aInt A (n + i + 1))) =
        (-1) ^ n * d ^ (2 * n) * (aFact A n * ∏ i ∈ Finset.range n, aInt A (n + i + 1)) := by
      have : ∀ i, -(d * aInt A (n - i) * (d * aInt A (n + i + 1))) = (-1 * d ^ 2) * (aInt A (n - i) * aInt A (n + i + 1)) :=
        fun i => by ring
      simp only [this]
      rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range, Finset.prod_mul_distrib, r1, mul_pow, ← pow_mul]
    rw [p1, p2, r2, r3, show 4 * n = 2 * n + 2 * n by ring, pow_add]
    have hm : ((-1 : K) ^ n) * (-1) ^ n = 1 := by rw [← mul_pow]; simp
    linear_combination (d ^ (2 * n) * d ^ (2 * n) * aFact A n ^ 2 * aFact A (2 * n) * aInt A (2 * n + 1)) * hm
  · intro k hk
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    obtain rfl : k = m + m := by omega
    obtain ⟨c, hc⟩ := ann_dvd_habR A (Nat.lt_succ_self m)
    show (aeval (ringE A hδ (m + m)) (habR A (m + 1)) : End (obj δ (m + m))).asHom = 0
    rw [hc, map_mul, aeval_ring_eq_zero, zero_mul]; rfl

end QOU.HeckeTemperleyLieb.TLRect
