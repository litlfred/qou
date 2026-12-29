import MathlibExt.PBWCrystal.LusztigRelations

/-!
# The braid relations of Lusztig's action on generators

**Theorem.** Let `g = (E_i, F_i, K_i)` satisfy the relations of the quantum group of `C`, with `C` as in `Laced`. Then

* `tw_two`: `T_iT_j = T_jT_i` on `g`, for `a_{ij} = 0`;
* `tw_three`: `T_iT_jT_i = T_jT_iT_j` on `g`, for a simple bond;
* `tw_four`: `T_iT_jT_iT_j = T_jT_iT_jT_i` on `g`, for a double bond.

`T_iT_j` on `g` is `tw j (tw i g)`, because `T_i(T_j(E_m))` is the formula for `T_j(E_m)` at the elements `T_i(E_j), T_i(E_m)`.

*Proof.* At the vertices `i, j` both sides are known from `T_iT_j(E_i) = E_j` (simple bond) and `T_iT_jT_i(E_j) = E_j`,
`T_jT_iT_j(E_i) = E_i` (double bond). A third vertex `m` is a neighbour of at most one of `i, j`, and the claim is one identity
in `E_i, E_j, E_m`: `br_br_left`, `braid_double`, `braid_long` or `braid_short`. The `F`'s follow in the opposite algebra. ∎

-- Ref: Lusztig, *Introduction to quantum groups*, 39.2, 39.4.3
-/

namespace QuantumWeight.PBWCrystal.Lusztig

open UqMinus MulOpposite

variable {I : Type*} [DecidableEq I] {C : SymmCartan I} {K : Type*} [CommRing K] {q : Kˣ} {r : I → K}
  {A : Type*} [Ring A] [Algebra K A] {g : Gens I A}

omit [DecidableEq I] in
theorem Gens.ext_flip {g g' : Gens I A} (he : ∀ m, g.e m = g'.e m) (hf : ∀ m, g.flip.e m = g'.flip.e m)
    (hk : ∀ m, g.k m = g'.k m) : g = g' := by
  obtain ⟨e, f, k⟩ := g
  obtain ⟨e', f', k'⟩ := g'
  have h1 : e = e' := funext he
  have h2 : f = f' := funext fun m => congrArg unop (hf m)
  have h3 : k = k' := funext hk
  rw [h1, h2, h3]

/-! ### The torus part -/

/-- `T_i` on the `K`'s. -/
def tKg (C : SymmCartan I) {G : Type*} [Group G] (i : I) (k : I → G) (j : I) : G := k j * k i ^ (-C.A i j)

omit [DecidableEq I] in
theorem tKg_map {G G' : Type*} [Group G] [Group G'] (φ : G →* G') (i : I) (k : I → G) :
    tKg C i (fun j => φ (k j)) = fun j => φ (tKg C i k j) := by funext j; simp [tKg]

omit [DecidableEq I] in
/-- An identity between words in the `T_i` on the `K`'s can be checked in a commutative group. -/
theorem of_comm {G : Type*} [Group G] {k : I → G} (hk : ∀ i j, Commute (k i) (k j)) {P : ∀ {G : Type _} [Group G], (I → G) → Prop}
    (hP : ∀ {G : Type _} [CommGroup G] (k : I → G), P k)
    (hφ : ∀ {G G' : Type _} [Group G] [Group G'] (φ : G →* G') (k : I → G), P k → P (fun j => φ (k j))) : P k := by
  haveI := Subgroup.isMulCommutative_closure (k := Set.range k) (by rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ _; exact hk i j)
  open scoped IsMulCommutative in
  exact hφ (Subgroup.closure (Set.range k)).subtype (fun j => ⟨k j, Subgroup.subset_closure ⟨j, rfl⟩⟩) (hP _)

local macro "torus" : tactic => `(tactic| (
  beta_reduce
  apply Additive.ofMul.injective
  simp only [tKg, SymmCartan.diag, ofMul_mul, ofMul_zpow, *]
  module))

/-! ### The action of one vertex as an operator -/

/-- `T_j(E_m)` as an operator: `x ∈ {E_j}` applied to `v = E_m`. -/
noncomputable def fm (C : SymmCartan I) (q : Kˣ) (j m : I) (x v : A) : A :=
  if C.A j m = 0 then v else if C.A j m = -1 then br (pp C q j) x v
    else half C q j • br (1 : K) x (br (pp C q j ^ 2) x v)

theorem tE_eq_fm {j m : I} (h : m ≠ j) : tE C q g j m = fm C q j m (g.e j) (g.e m) := by
  unfold tE fm
  rw [if_neg h]
  split_ifs
  · rfl
  · rfl
  · rw [br, one_smul, Y]

omit [DecidableEq I] in
theorem br_smul_right (p c : K) (x y : A) : br p x (c • y) = c • br p x y := by
  simp only [br, mul_smul_comm, smul_mul_assoc]; module
omit [DecidableEq I] in
theorem br_smul_left (p c : K) (x y : A) : br p (c • x) y = c • br p x y := by
  simp only [br, mul_smul_comm, smul_mul_assoc]; module
omit [DecidableEq I] in
theorem Y_smul_right (p c : K) (x y : A) : Y p x (c • y) = c • Y p x y := by
  simp only [Y, br_smul_right, mul_smul_comm, smul_mul_assoc, smul_sub]

omit [DecidableEq I] in
theorem fm_comm {i j m : I} {x y v : A} (h : x * y = y * x) :
    fm C q i m x (fm C q j m y v) = fm C q j m y (fm C q i m x v) := by
  unfold fm
  split_ifs <;> simp only [br_smul_right, br_br_comm h]
  all_goals first | rfl | exact smul_comm _ _ _

section Braid

variable (hC : Laced C)

/-! ### Two commuting vertices -/

omit hC in
theorem two_e (H : IsUq C q r g) {i j : I} (hij : i ≠ j) (h : C.A i j = 0) (m : I) :
    (tw C q j (tw C q i g)).e m = (tw C q i (tw C q j g)).e m := by
  have key : ∀ {i j : I}, i ≠ j → C.A i j = 0 → tE C q (tw C q i g) j i = tE C q (tw C q j g) i i := by
    intro i j hij h
    have h' := zero_symm h
    rw [tE_zero h', tE_self]
    change tE C q g i i = -(tF C q g j i * (g.k i * g.k j ^ (-C.A j i) : Aˣ).val)
    rw [tE_self, tF_zero h', h', neg_zero, zpow_zero, mul_one]
  change tE C q (tw C q i g) j m = tE C q (tw C q j g) i m
  by_cases hi : m = i
  · subst hi; exact key hij h
  by_cases hj : m = j
  · subst hj; exact (key hij.symm (zero_symm h)).symm
  rw [tE_eq_fm hj, tE_eq_fm hi]
  change fm C q j m (tE C q g i j) (tE C q g i m) = fm C q i m (tE C q g j i) (tE C q g j m)
  rw [tE_zero h, tE_zero (zero_symm h), tE_eq_fm hi, tE_eq_fm hj, fm_comm (ee H h).symm]

theorem tw_two (hC : Laced C) (H : IsUq C q r g) {i j : I} (hij : i ≠ j) (h : C.A i j = 0) :
    tw C q j (tw C q i g) = tw C q i (tw C q j g) := by
  refine Gens.ext_flip (two_e H hij h) (fun m => ?_) (fun m => ?_)
  · rw [flip_tw, flip_tw, flip_tw, flip_tw]; exact two_e (H.flip hC) hij h m
  · refine of_comm (P := fun k => tKg C j (tKg C i k) m = tKg C i (tKg C j k) m) H.kk (fun k => ?_) (fun φ k hk => ?_)
    · have h' := zero_symm h
      torus
    · beta_reduce at hk ⊢; simp only [tKg_map, hk]

/-! ### A simple bond -/

variable (H : IsUq C q r g) (G : Good C q r)
include hC H G

/-- `T_iT_j(E_i) = E_j` for a simple bond. -/
theorem TT_e {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) : tE C q (tw C q i g) j i = g.e j := by
  have hd : C.d j = C.d i := by have := C.symm i j; rw [h, h'] at this; omega
  rw [tE_one h', pp_eq hd]
  change br _ (tE C q g i j) (tE C q g i i) = _
  rw [tE_self]
  exact br_h (H_one H G hC h)

/-- A statement `T⋯(E_a) = E_b` gives the one for `F`'s. -/
theorem TT_f {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) : tF C q (tw C q i g) j i = g.f j := by
  rw [tF, flip_tw, TT_e hC (H.flip hC) G.flip h h']; rfl

omit hC G in
theorem TT_k {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) : (tw C q j (tw C q i g)).k i = g.k j := by
  refine of_comm (P := fun k => tKg C j (tKg C i k) i = k j) H.kk (fun k => ?_) (fun φ k hk => ?_)
  · torus
  · beta_reduce at hk ⊢; simp only [tKg_map, hk]

theorem three_e {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) (m : I) :
    (tw C q i (tw C q j (tw C q i g))).e m = (tw C q j (tw C q i (tw C q j g))).e m := by
  have hij := ne_of h (by norm_num)
  have at_i : ∀ {i j : I}, C.A i j = -1 → C.A j i = -1 →
      tE C q (tw C q j (tw C q i g)) i i = tE C q (tw C q i (tw C q j g)) j i := by
    intro i j h h'
    rw [TT_e hC (H.twist hC G j) G h h', tE_self, TT_k H h h']
    change -(tF C q (tw C q i g) j i * _) = tE C q g j j
    rw [TT_f hC H G h h', tE_self]
  have third : ∀ {i j : I}, C.A i j = -1 → C.A j i = -1 → m ≠ i → m ≠ j → C.A j m = 0 →
      tE C q (tw C q j (tw C q i g)) i m = tE C q (tw C q i (tw C q j g)) j m := by
    intro i j h h' hi hj hjm
    have hd : C.d j = C.d i := by have := C.symm i j; rw [h, h'] at this; omega
    have c := ee H hjm
    rw [tE_zero hjm]
    change _ = tE C q (tw C q j g) i m
    have e1 : (tw C q j (tw C q i g)).e i = g.e j := TT_e hC H G h h'
    have e2 : (tw C q j (tw C q i g)).e m = tE C q g i m := tE_zero hjm
    have e3 : (tw C q j g).e i = br (pp C q i) (g.e j) (g.e i) := (tE_one h').trans (by rw [pp_eq hd])
    have e4 : (tw C q j g).e m = g.e m := tE_zero hjm
    rcases hC.entry i m hi.symm with t | t | ⟨t, -⟩
    · rw [tE_zero t, tE_zero t, e2, e4, tE_zero t]
    · rw [tE_one t, tE_one t, e1, e2, e3, e4, tE_one t, br_br_left c.symm]
    · rw [tE_two t, tE_two t, e1, e2, e3, e4, tE_two t, Y_smul_right]
      refine cancel (pp_unit (C := C) (q := q) i) ?_
      have h1 := braid_double c (show S (pp C q i) (g.e j) (g.e i) = 0 by rw [← pp_eq hd]; exact Se H h')
      linear_combination (norm := module) (half C q i * half C q i) • h1
        + (half C q i * G.hh i) • Y (pp C q i) (br (pp C q i) (g.e j) (g.e i)) (g.e m)
  change tE C q (tw C q j (tw C q i g)) i m = tE C q (tw C q i (tw C q j g)) j m
  by_cases hi : m = i
  · subst hi; exact at_i h h'
  by_cases hj : m = j
  · subst hj; exact (at_i h' h).symm
  by_cases hjm : C.A j m = 0
  · exact third h h' hi hj hjm
  · have him : C.A i m = 0 := by
      by_contra him
      exact hjm (hC.tree i j m hij (Ne.symm hi) (Ne.symm hj) (by omega) him)
    exact (third h' h hj hi him).symm

theorem tw_three {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) :
    tw C q i (tw C q j (tw C q i g)) = tw C q j (tw C q i (tw C q j g)) := by
  refine Gens.ext_flip (three_e hC H G h h') (fun m => ?_) (fun m => ?_)
  · simp only [flip_tw]; exact three_e hC (H.flip hC) G.flip h h' m
  · refine of_comm (P := fun k => tKg C i (tKg C j (tKg C i k)) m = tKg C j (tKg C i (tKg C j k)) m) H.kk
      (fun k => ?_) (fun φ k hk => ?_)
    · torus
    · beta_reduce at hk ⊢; simp only [tKg_map, hk]

/-! ### A double bond, `i` long and `j` short -/

/-- `T_iT_j(E_i)`. -/
theorem long_e {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) (hd : C.d i = C.d j * 2) :
    tE C q (tw C q i g) j i = half C q j • (tE C q g i j * g.e j - g.e j * tE C q g i j) := by
  rw [tE_two h']
  change half C q j • Y _ (tE C q g i j) (tE C q g i i) = _
  rw [tE_self, Y, ← pp_sq hd, br_h (H_one H G hC h)]
omit hC in
/-- `T_jT_i(E_j)`. -/
theorem short_e {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) (hd : C.d i = C.d j * 2) :
    tE C q (tw C q j g) i j = br (pp C q i) (g.e j) (g.e i) := by
  rw [tE_one h]
  change br _ (tE C q g j i) (tE C q g j j) = _
  rw [tE_self, tE_two h', br_smul_left, pp_sq hd]
  refine cancel (pp_unit (C := C) (q := q) j) ?_
  have h1 := H_YY H G h'
  simp only [br, mul_neg, neg_mul] at *
  linear_combination (norm := module) half C q j • h1
    + G.hh j • (g.e j * g.e i - pp C q j ^ 2 • (g.e i * g.e j))

/-- `T_jT_iT_j(E_i) = E_i`. -/
theorem long_back {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) (hd : C.d i = C.d j * 2) :
    tE C q (tw C q i (tw C q j g)) j i = g.e i := by
  rw [long_e hC (H.twist hC G j) G h h' hd, short_e H G h h' hd]
  change half C q j • (_ * tE C q g j j - tE C q g j j * _) = _
  rw [tE_self, pp_sq hd]
  refine cancel (pp_unit (C := C) (q := q) j) ?_
  have h1 := H_w H G h'
  linear_combination (norm := (simp only [mul_neg, neg_mul]; module)) half C q j • h1 + G.hh j • g.e i
/-- `T_iT_jT_i(E_j) = E_j`. -/
theorem short_back {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) (hd : C.d i = C.d j * 2) :
    tE C q (tw C q j (tw C q i g)) i j = g.e j := by
  rw [short_e (H.twist hC G i) G h h' hd]
  change br _ (tE C q g i j) (tE C q g i i) = _
  rw [tE_self]
  exact br_h (H_one H G hC h)

omit hC G in
theorem back_k {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) :
    (tw C q j (tw C q i (tw C q j g))).k i = g.k i ∧ (tw C q i (tw C q j (tw C q i g))).k j = g.k j := by
  refine of_comm (P := fun k => tKg C j (tKg C i (tKg C j k)) i = k i ∧ tKg C i (tKg C j (tKg C i k)) j = k j) H.kk
    (fun k => ⟨?_, ?_⟩) (fun φ k hk => ?_)
  · torus
  · torus
  · simp only [tKg_map, hk, and_self]

theorem four_e {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) (hd : C.d i = C.d j * 2) (m : I) :
    (tw C q i (tw C q j (tw C q i (tw C q j g)))).e m = (tw C q j (tw C q i (tw C q j (tw C q i g)))).e m := by
  have hij := ne_of h (by norm_num)
  have Hi := H.twist hC G i
  have Hj := H.twist hC G j
  change tE C q (tw C q j (tw C q i (tw C q j g))) i m = tE C q (tw C q i (tw C q j (tw C q i g))) j m
  by_cases hi : m = i
  · subst hi
    rw [long_back hC Hi G h h' hd, tE_self, (back_k H h h').1]
    change -(tF C q (tw C q m (tw C q j g)) j m * _) = tE C q g m m
    rw [tF, flip_tw, flip_tw, long_back hC (H.flip hC) G.flip h h' hd, tE_self]; rfl
  by_cases hj : m = j
  · subst hj
    rw [short_back hC Hj G h h' hd, tE_self, (back_k H h h').2]
    change tE C q g m m = -(tF C q (tw C q m (tw C q i g)) i m * _)
    rw [tF, flip_tw, flip_tw, short_back hC (H.flip hC) G.flip h h' hd, tE_self]; rfl
  by_cases hjm : C.A j m = 0
  · -- `m` is not a neighbour of `j`
    have c := ee H hjm
    rw [tE_zero hjm]
    change _ = tE C q (tw C q j (tw C q i g)) i m
    have e1 : (tw C q j (tw C q i (tw C q j g))).e i = g.e i := long_back hC H G h h' hd
    have e2 : (tw C q j (tw C q i (tw C q j g))).e m = tE C q (tw C q j g) i m := tE_zero hjm
    have e3 : (tw C q j g).e m = g.e m := tE_zero hjm
    have e4 : (tw C q j (tw C q i g)).e m = tE C q g i m := tE_zero hjm
    have e5 : (tw C q j (tw C q i g)).e i = _ := long_e hC H G h h' hd
    have e6 : (tw C q j g).e i = _ := tE_two h'
    rcases hC.entry i m (Ne.symm hi) with t | t | ⟨t, -⟩
    · rw [tE_zero t, tE_zero t, e2, e4, tE_zero t, tE_zero t, e3]
    · have h1 := Se H h
      have h2 := Se H t
      rw [pp_sq hd] at h1 h2
      have h3 := braid_long (G.v4 j) c h1 h2
      rw [tE_one t, tE_one t, e1, e2, e4, e5, tE_one t, tE_one t, e3, e6, br_smul_left, br_smul_left, br_smul_right,
        tE_one h, pp_sq hd, h3]
    · have := (hC.short i m j t hij.symm (Ne.symm hj) (by omega)).2
      omega
  · -- `m` is a neighbour of `j`, not of `i`
    have him : C.A i m = 0 := by
      by_contra him
      exact hjm (hC.tree i j m hij (Ne.symm hi) (Ne.symm hj) (by omega) him)
    have t := (hC.short j i m h' hj hi hjm).1
    have c := ee H him
    rw [tE_zero him]
    change tE C q (tw C q i (tw C q j g)) j m = _
    have e1 : (tw C q i (tw C q j g)).e j = _ := short_e H G h h' hd
    have e2 : (tw C q i (tw C q j g)).e m = tE C q g j m := tE_zero him
    have e3 : (tw C q i (tw C q j (tw C q i g))).e j = g.e j := short_back hC H G h h' hd
    have e4 : (tw C q i (tw C q j (tw C q i g))).e m = tE C q (tw C q i g) j m := tE_zero him
    have e5 : (tw C q i g).e m = g.e m := tE_zero him
    have e6 : (tw C q i g).e j = _ := tE_one h
    rw [tE_one t, tE_one t, e1, e2, e3, e4, tE_one t, tE_one t, e5, e6, pp_sq hd, braid_short c (Se H t)]

theorem tw_four {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) (hd : C.d i = C.d j * 2) :
    tw C q i (tw C q j (tw C q i (tw C q j g))) = tw C q j (tw C q i (tw C q j (tw C q i g))) := by
  refine Gens.ext_flip (four_e hC H G h h' hd) (fun m => ?_) (fun m => ?_)
  · simp only [flip_tw]; exact four_e hC (H.flip hC) G.flip h h' hd m
  · refine of_comm (P := fun k => tKg C i (tKg C j (tKg C i (tKg C j k))) m
      = tKg C j (tKg C i (tKg C j (tKg C i k))) m) H.kk (fun k => ?_) (fun φ k hk => ?_)
    · torus
    · beta_reduce at hk ⊢; simp only [tKg_map, hk]

end Braid

end QuantumWeight.PBWCrystal.Lusztig
