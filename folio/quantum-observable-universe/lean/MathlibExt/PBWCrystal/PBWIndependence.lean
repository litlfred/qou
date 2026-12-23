import MathlibExt.PBWCrystal.KashiwaraOperators
import MathlibExt.PBWCrystal.ReducedWords

/-!
# PBW monomials of a reduced word: they lie in `U_q^-` and are independent

Let the form of the Cartan matrix be positive definite (`PosDef`) and all bonds simple or double (`Laced`), and let `T_w = T_{i₁} ⋯ T_{i_r}` for a word
`w = (i₁, …, i_r)` (`TT`).

* `TT_F_mem`: if `w ++ [j]` is reduced, `T_w(F_j)` lies in `U_q^-`. Induction on the length: let `b` be the last letter
  of `w = w'b`, so `T_b(F_j)` is a polynomial in `F_b` and `F_j`. If `w'j` is reduced, both `T_{w'}(F_j)` and `T_{w'}(F_b)` lie in `U_q^-`.
  If not, Matsumoto's theorem lets `w'` end in `j`, `w' = w''j`, and `T_jT_b(F_j) = F_b` for a simple bond. For a double bond `T_jT_b(F_j)`
  is a polynomial in `F_b` and `F_j`. If `w''b` is reduced this is enough. If not, `w''` can end in `b`, and `T_bT_jT_b(F_j) = F_j`.
* `mon_mem`: the PBW monomials of a reduced word lie in `U_q^-`; `PP` is the monomial as an element of `U_q^-`.
* `PP_cons`: `PP((i,n) :: t) = F_i^{(n)} y` with `e'_i(y) = 0` and `y = T_i(PP t)`.
* `PP_independent`: the PBW monomials of a reduced word are linearly independent.

-- Ref: Lusztig, *Introduction to quantum groups*, 40.2; Jantzen, *Lectures on quantum groups*, 8.20–8.24
-/

namespace QuantumWeight.PBWCrystal.Lusztig

open UqMinus UqSl2Mod Weyl

variable {I : Type*} [Fintype I] [DecidableEq I] {C : SymmCartan I} {K : Type*} [CommRing K] {q : Kˣ} {r : I → K}

local notation "U" => UqMinus C q
local notation "𝐅" => UqMinus.F C q
local notation "𝐠" => UqG.gen C q r

section Words

variable (hL : Laced C) (G : Good C q r)

/-- `T_{i₁} ⋯ T_{i_r}`. -/
noncomputable def TT : List I → UqG C q r →ₐ[K] UqG C q r
  | [] => AlgHom.id K _
  | i :: l => (T hL G i).comp (TT l)

omit [Fintype I] in
theorem TT_append (l m : List I) : TT hL G (l ++ m) = (TT hL G l).comp (TT hL G m) := by
  induction l with
  | nil => rfl
  | cons i l ih => rw [List.cons_append, TT, ih, TT]; rfl

omit [Fintype I] in
theorem TT_braid {l m : List I} (h : Braid C l m) : TT hL G l = TT hL G m := by
  induction h with
  | refl => rfl
  | tail _ h ih =>
    rw [ih]
    cases h with
    | two u v i j hij h =>
      rw [TT_append, TT_append, TT_append, TT_append]
      congr 2
      exact Lusztig.braid_two hL G hij h
    | three u v i j h h' =>
      rw [TT_append, TT_append, TT_append, TT_append]
      congr 2
      exact Lusztig.braid_three hL G h h'
    | four u v i j h h' =>
      rw [TT_append, TT_append, TT_append, TT_append]
      congr 2
      exact Lusztig.braid_four hL G h h'
    | four' u v i j h h' =>
      rw [TT_append, TT_append, TT_append, TT_append]
      congr 2
      exact (Lusztig.braid_four hL G h h').symm
    | six u v i j h h' => rcases hL.entry j i (ne_of h' (by norm_num)) with h1 | h1 | ⟨h1, -⟩ <;> omega
    | six' u v i j h h' => rcases hL.entry j i (ne_of h' (by norm_num)) with h1 | h1 | ⟨h1, -⟩ <;> omega

/-- `s_b s_j s_b (α_j) = α_j` for a double bond. -/
theorem _root_.QuantumWeight.PBWCrystal.Weyl.PosDef.sss_e {b j : I} (h : C.A b j = -1 ∧ C.A j b = -2 ∨ C.A b j = -2 ∧ C.A j b = -1) :
    s C b (s C j (s C b (Weyl.e j))) = Weyl.e j := by
  rcases h with ⟨h, h'⟩ | ⟨h, h'⟩ <;>
  · simp only [PosDef.s_ne, map_sub, map_zsmul, h, h', C.diag]; module

omit [Fintype I] in
theorem TT_adjoin (l : List I) {b j : I} (hb : TT hL G l ((𝐠).f b) ∈ (ι C q r).range) (hj : TT hL G l ((𝐠).f j) ∈ (ι C q r).range)
    {x : UqG C q r} (hx : x ∈ Algebra.adjoin K {(𝐠).f b, (𝐠).f j}) : TT hL G l x ∈ (ι C q r).range := by
  have h : Algebra.adjoin K {(𝐠).f b, (𝐠).f j} ≤ ((ι C q r).range).comap (TT hL G l) :=
    Algebra.adjoin_le (by rintro _ (rfl | rfl); exacts [hb, hj])
  exact h hx

variable (H : PosDef C)
include H

theorem TT_F_mem (l : List I) (j : I) (h : Red C (l ++ [j])) : TT hL G l ((𝐠).f j) ∈ (ι C q r).range := by
  induction hn : l.length using Nat.strong_induction_on generalizing l j with
  | _ n ih =>
  have hF : ∀ j, (𝐠).f j ∈ (ι C q r).range := fun j => ⟨𝐅 j, ι_F ..⟩
  rcases l.eq_nil_or_concat with rfl | ⟨l', b, rfl⟩
  · exact hF j
  rw [List.concat_eq_append] at *
  have hn' : l'.length + 1 = n := by simpa using hn
  obtain ⟨h1, h2⟩ := H.red_snoc.1 h
  obtain ⟨h3, h4⟩ := H.red_snoc.1 h1
  have hbj : b ≠ j := by
    rintro rfl
    rw [act_snoc, LinearMap.comp_apply, PosDef.s_e, map_neg] at h2
    exact H.nonneg_iff_not.2 h2 h4
  rw [act_snoc, LinearMap.comp_apply] at h2
  have e : ∀ x, TT hL G (l' ++ [b]) x = TT hL G l' (T hL G b x) := fun x => by rw [TT_append]; rfl
  rw [e, T_F]
  have fb : (𝐠).f b ∈ Algebra.adjoin K {(𝐠).f b, (𝐠).f j} := Algebra.subset_adjoin (by simp)
  have fj : (𝐠).f j ∈ Algebra.adjoin K {(𝐠).f b, (𝐠).f j} := Algebra.subset_adjoin (by simp)
  have hb := ih _ (by omega) l' b h1 rfl
  rcases hL.entry b j hbj with h0 | h0
  · rw [tF_zero h0]
    rw [PosDef.s_zero h0] at h2
    exact ih _ (by omega) l' j (H.red_snoc.2 ⟨h3, h2⟩) rfl
  by_cases hj : 0 ≤ act C l' (Weyl.e j)
  · refine TT_adjoin hL G l' hb (ih _ (by omega) l' j (H.red_snoc.2 ⟨h3, hj⟩) rfl) ?_
    rcases h0 with h0 | ⟨h0, -⟩
    · rw [tF_one h0]
      exact sub_mem (mul_mem fj fb) (Subalgebra.smul_mem _ (mul_mem fb fj) _)
    · rw [tF_two h0]
      refine Subalgebra.smul_mem _ ?_ _
      have h5 := sub_mem (mul_mem fj fb) (Subalgebra.smul_mem _ (mul_mem fb fj) (((q ^ C.d b : Kˣ) : K) ^ 2))
      exact sub_mem (mul_mem h5 fb) (mul_mem fb h5)
  -- `l'` can end in `j`
  obtain ⟨w, w1, w2, w3⟩ := H.descend h3 hj
  rw [TT_braid hL G (H.matsumoto h3 w1 w2.symm), TT_append]
  change TT hL G w (T hL G j (tF C q 𝐠 b j)) ∈ _
  rw [← w2, act_snoc, LinearMap.comp_apply] at h2
  have w3 : w.length + 1 = l'.length := by simpa using w3
  by_cases hs : C.A b j = -1 ∧ C.A j b = -1
  · obtain ⟨h0, h0'⟩ := hs
    have h5 : T hL G j (tF C q 𝐠 b j) = (𝐠).f b := by
      rw [← T_F hL G]; exact (braidData hL G).TT_F j b h0' h0
    rw [h5]
    refine ih w.length (by omega) w b (H.red_snoc.2 ⟨w1.left, ?_⟩) rfl
    rw [PosDef.ss_one h0' h0] at h2
    exact h2
  -- a double bond
  have hd : C.A b j = -1 ∧ C.A j b = -2 ∨ C.A b j = -2 ∧ C.A j b = -1 := by
    rcases h0 with h0 | h0
    · rcases hL.entry j b hbj.symm with h | h | ⟨h, -⟩
      · rw [zero_symm h] at h0; omega
      · exact absurd ⟨h0, h⟩ hs
      · exact .inl ⟨h0, h⟩
    · exact .inr h0
  by_cases hw : 0 ≤ act C w (Weyl.e b)
  · refine TT_adjoin hL G w (ih w.length (by omega) w b (H.red_snoc.2 ⟨w1.left, hw⟩) rfl) (ih w.length (by omega) w j w1 rfl) ?_
    have fd : dp (q ^ C.d b) ((𝐠).f b) 2 ∈ Algebra.adjoin K {(𝐠).f b, (𝐠).f j} := Subalgebra.smul_mem _ (pow_mem fb 2) _
    rcases hd with ⟨h, h'⟩ | ⟨h, h'⟩
    · have h5 := (congrArg (T hL G j) (T_F hL G b j)).symm.trans ((braidData hL G).TT_F_short b j h h')
      rw [h5]
      exact sub_mem (mul_mem fb fj) (Subalgebra.smul_mem _ (mul_mem fj fb) _)
    · have h5 := (congrArg (T hL G j) (T_F hL G b j)).symm.trans ((braidData hL G).TT_F_long j b h' h)
      rw [h5]
      exact add_mem (sub_mem (mul_mem fd fj) (Subalgebra.smul_mem _ (mul_mem (mul_mem fb fj) fb) _))
        (Subalgebra.smul_mem _ (mul_mem fj fd) _)
  · obtain ⟨v, v1, v2, v3⟩ := H.descend w1.left hw
    have v3 : v.length + 1 = w.length := by simpa using v3
    rw [TT_braid hL G (H.matsumoto w1.left v1 v2.symm), TT_append]
    change TT hL G v (T hL G b (T hL G j (tF C q 𝐠 b j))) ∈ _
    have h5 : T hL G b (T hL G j (tF C q 𝐠 b j)) = (𝐠).f j := by
      rw [← T_F hL G]
      rcases hd with ⟨h, h'⟩ | ⟨h, h'⟩
      · exact (braidData hL G).TTT_F_short b j h h'
      · exact (braidData hL G).TTT_F_long j b h' h
    rw [h5]
    refine ih v.length (by omega) v j (H.red_snoc.2 ⟨v1.left, ?_⟩) rfl
    rw [← v2, act_snoc, LinearMap.comp_apply, PosDef.sss_e hd] at h2
    exact h2

omit H [Fintype I] in
/-- The last factor of a PBW monomial. -/
theorem mon_snoc (x : List (I × ℕ)) (j : I) (n : ℕ) : (braidData hL G).mon (x ++ [(j, n)])
    = (braidData hL G).mon x * dp (q ^ C.d j) (TT hL G (x.map Prod.fst) ((𝐠).f j)) n := by
  induction x with
  | nil => change dp _ _ _ * T hL G j 1 = 1 * dp _ _ _; rw [map_one, one_mul, mul_one]; rfl
  | cons p x ih =>
    obtain ⟨i, m⟩ := p
    change dp _ _ _ * T hL G i ((braidData hL G).mon (x ++ [(j, n)])) = dp _ _ _ * T hL G i ((braidData hL G).mon x) * _
    rw [ih, map_mul, dp_map, mul_assoc]; rfl

/-- **The PBW monomials of a reduced word lie in `U_q^-`.** -/
theorem mon_mem (x : List (I × ℕ)) (h : Red C (x.map Prod.fst)) : (braidData hL G).mon x ∈ (ι C q r).range := by
  induction x using List.reverseRecOn with
  | nil => exact one_mem _
  | append_singleton x p ih =>
    obtain ⟨j, n⟩ := p
    rw [List.map_append] at h
    rw [mon_snoc]
    exact mul_mem (ih h.left) (Subalgebra.smul_mem _ (pow_mem (TT_F_mem hL G H _ j h) n) _)

omit H [Fintype I] in
/-- The PBW monomial of a reduced word, as an element of `U_q^-`: the one element that `ι` maps to it (`ι_PP`). -/
noncomputable def PP (x : List (I × ℕ)) : U :=
  Function.invFun (ι C q r) ((braidData hL G).mon x)

theorem ι_PP {x : List (I × ℕ)} (h : Red C (x.map Prod.fst)) : ι C q r (PP hL G x) = (braidData hL G).mon x := by
  obtain ⟨u, hu⟩ := mon_mem hL G H x h
  exact Function.invFun_eq ⟨u, hu⟩

theorem PP_nil : PP hL G [] = 1 := ι_injective r hL (by rw [ι_PP hL G H (x := []) red_nil, map_one]; rfl)

/-- `PP((i,n) :: t) = F_i^{(n)} y`, with `y = T_i(PP t)` and `e'_i(y) = 0`. -/
theorem PP_cons (hu : ∀ i n, IsUnit (qInt (q ^ C.d i) (n + 1))) {i : I} {t : List (I × ℕ)}
    (h : Red C (i :: t.map Prod.fst)) : ∃ y : U, eK hL i y = 0 ∧ ι C q r y = T hL G i (ι C q r (PP hL G t)) ∧
      ∀ n, PP hL G ((i, n) :: t) = dp (q ^ C.d i) (𝐅 i) n * y := by
  have ht : Red C (t.map Prod.fst) := Red.right (l := [i]) h
  have h1 : ι C q r (PP hL G ((i, 0) :: t)) = T hL G i (ι C q r (PP hL G t)) := by
    rw [ι_PP hL G H (x := (i, 0) :: t) h, ι_PP hL G H ht]
    change dp _ _ 0 * T hL G i _ = _
    rw [dp_zero, one_mul]
  refine ⟨_, eK_T hL G i (hu i) h1.symm, h1, fun n => ι_injective r hL ?_⟩
  rw [ι_PP hL G H (x := (i, n) :: t) h, map_mul, h1, ι_PP hL G H ht, dp_map, ι_F]
  rfl

/-- The labels of a word. -/
abbrev Lab (w : List I) : Type _ := {x : List (I × ℕ) // x.map Prod.fst = w}

/-- **The PBW monomials of a reduced word are linearly independent.** -/
theorem PP_independent (hu : ∀ i n, IsUnit (qInt (q ^ C.d i) (n + 1))) (w : List I) (hw : Red C w) :
    LinearIndependent K fun x : Lab w => PP hL G x.1 := by
  induction w with
  | nil =>
    let ε : U →ₐ[K] K := UqMinus.lift C q (fun _ => 0) fun i j _ => by simp [serreElt, QuantumWeight.serre]
    rw [linearIndependent_iff']
    intro s g hg x hx
    have hx0 : ∀ y : Lab ([] : List I), y = x := fun y => Subtype.ext ((List.map_eq_nil_iff.1 y.2).trans (List.map_eq_nil_iff.1 x.2).symm)
    have h1 : s = {x} := Finset.eq_singleton_iff_unique_mem.2 ⟨hx, fun y _ => hx0 y⟩
    rw [h1, Finset.sum_singleton, List.map_eq_nil_iff.1 x.2, PP_nil hL G H] at hg
    simpa using congrArg ε hg
  | cons i w ih =>
    have hw' : Red C w := Red.right (l := [i]) hw
    have ih := ih hw'
    choose y hy0 hy1 hy2 using fun t : Lab w => PP_cons hL G H hu (i := i) (t := t.1) (by rw [t.2]; exact hw)
    have hy : LinearIndependent K y := by
      refine LinearIndependent.of_comp (ι C q r).toLinearMap ?_
      have h1 : (ι C q r).toLinearMap ∘ y = ((T hL G i).comp (ι C q r)).toLinearMap ∘ fun x : Lab w => PP hL G x.1 := funext hy1
      rw [h1]
      exact ih.map' _ (LinearMap.ker_eq_bot.2 (T_injective hL G i))
    have h2 := indep_dp hL i (hu i) hy hy0
    let e : Lab (i :: w) → ℕ × Lab w := fun x => ((x.1.head?.map Prod.snd).getD 0, ⟨x.1.tail, by rw [List.map_tail, x.2]; rfl⟩)
    have he : ∀ x : Lab (i :: w), x.1 = (i, (e x).1) :: (e x).2.1 := by
      rintro ⟨x, hx⟩
      obtain ⟨p, t, rfl, h3, h4⟩ := List.map_eq_cons_iff.1 hx
      obtain ⟨a, n⟩ := p
      simp only at h3; subst h3; rfl
    have h3 : (fun x : Lab (i :: w) => PP hL G x.1) = (fun p : ℕ × Lab w => dp (q ^ C.d i) (𝐅 i) p.1 * y p.2) ∘ e :=
      funext fun x => by rw [he x]; exact hy2 _ _
    rw [h3]
    exact h2.comp e fun x x' h => Subtype.ext (by rw [he x, he x', h])

end Words

end QuantumWeight.PBWCrystal.Lusztig
