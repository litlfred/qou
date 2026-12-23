import MathlibExt.PBWCrystal.KashiwaraOperators
import MathlibExt.PBWCrystal.ReducedWords

/-!
# PBW monomials of a reduced word: they lie in `U_q^-` and are independent

Let the Cartan matrix be simply laced and positive definite (`FinADE`), and let `T_w = T_{i₁} ⋯ T_{i_r}` for a word
`w = (i₁, …, i_r)` (`TT`).

* `TT_F_mem`: if `w ++ [j]` is reduced, `T_w(F_j)` lies in `U_q^-`. Induction on the length: let `b` be the last letter
  of `w = w'b`, so `T_b(F_j)` is `F_j` or `F_jF_b − qF_bF_j`. If `w'j` is reduced, both `T_{w'}(F_j)` and `T_{w'}(F_b)` lie in `U_q^-`.
  If not, Matsumoto's theorem lets `w'` end in `j`, `w' = w''j`, and `T_jT_b(F_j) = F_b`.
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

/-- The entries `a_{ij}` of the Cartan matrix. -/
abbrev mat (C : SymmCartan I) : I → I → ℤ := C.A

omit [Fintype I] [DecidableEq I] in
theorem _root_.QuantumWeight.PBWCrystal.Weyl.FinADE.simply [Fintype I] (H : FinADE (mat C)) : Simply C := H.off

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
theorem TT_braid (hsymm : ∀ i j, C.A i j = C.A j i) {l m : List I} (h : Braid (mat C) l m) : TT hL G l = TT hL G m := by
  induction h with
  | refl => rfl
  | tail _ h ih =>
    rw [ih]
    cases h with
    | two u v i j hij h =>
      rw [TT_append, TT_append, TT_append, TT_append]
      congr 2
      exact Lusztig.braid_two hL G hij h
    | three u v i j h =>
      rw [TT_append, TT_append, TT_append, TT_append]
      congr 2
      exact Lusztig.braid_three hL G h ((hsymm j i).trans h)

variable (H : FinADE (mat C))
include H

theorem TT_F_mem (l : List I) (j : I) (h : Red (mat C) (l ++ [j])) : TT hL G l ((𝐠).f j) ∈ (ι C q r).range := by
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
    rw [act_snoc, LinearMap.comp_apply, H.s_e, map_neg] at h2
    exact H.nonneg_iff_not.2 h2 h4
  rw [act_snoc, LinearMap.comp_apply] at h2
  have e : ∀ x, TT hL G (l' ++ [b]) x = TT hL G l' (T hL G b x) := fun x => by rw [TT_append]; rfl
  rw [e, T_F]
  rcases H.off b j hbj with h0 | h0
  · rw [tF_zero h0]
    rw [H.s_zero h0] at h2
    exact ih _ (by omega) l' j (H.red_snoc.2 ⟨h3, h2⟩) rfl
  · have hb := ih _ (by omega) l' b h1 rfl
    by_cases hj : 0 ≤ act (mat C) l' (Weyl.e j)
    · have hj' := ih _ (by omega) l' j (H.red_snoc.2 ⟨h3, hj⟩) rfl
      rw [tF_one h0, map_sub, map_smul, map_mul, map_mul]
      exact sub_mem (mul_mem hj' hb) (Subalgebra.smul_mem _ (mul_mem hb hj') _)
    · obtain ⟨w, w1, w2, w3⟩ := H.descend h3 hj
      have hw := H.matsumoto h3 w1 w2.symm
      rw [TT_braid hL G H.symm hw, TT_append]
      change TT hL G w (T hL G j (tF C q 𝐠 b j)) ∈ _
      have h0' : C.A j b = -1 := (H.symm j b).trans h0
      have h5 : T hL G j (tF C q 𝐠 b j) = (𝐠).f b := by
        rw [← T_F hL G]; exact (braidData hL G).TT_F j b h0' h0
      rw [h5]
      refine ih w.length (by simp at w3; omega) w b (H.red_snoc.2 ⟨w1.left, ?_⟩) rfl
      rw [← w2, act_snoc, LinearMap.comp_apply, H.ss_one h0'] at h2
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
theorem mon_mem (x : List (I × ℕ)) (h : Red (mat C) (x.map Prod.fst)) : (braidData hL G).mon x ∈ (ι C q r).range := by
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

theorem ι_PP {x : List (I × ℕ)} (h : Red (mat C) (x.map Prod.fst)) : ι C q r (PP hL G x) = (braidData hL G).mon x := by
  obtain ⟨u, hu⟩ := mon_mem hL G H x h
  exact Function.invFun_eq ⟨u, hu⟩

theorem PP_nil : PP hL G [] = 1 := ι_injective r H.simply (by rw [ι_PP hL G H (x := []) red_nil, map_one]; rfl)

/-- `PP((i,n) :: t) = F_i^{(n)} y`, with `y = T_i(PP t)` and `e'_i(y) = 0`. -/
theorem PP_cons (hu : ∀ i n, IsUnit (qInt (q ^ C.d i) (n + 1))) {i : I} {t : List (I × ℕ)}
    (h : Red (mat C) (i :: t.map Prod.fst)) : ∃ y : U, eK H.simply i y = 0 ∧ ι C q r y = T hL G i (ι C q r (PP hL G t)) ∧
      ∀ n, PP hL G ((i, n) :: t) = dp (q ^ C.d i) (𝐅 i) n * y := by
  have ht : Red (mat C) (t.map Prod.fst) := Red.right (l := [i]) h
  have h1 : ι C q r (PP hL G ((i, 0) :: t)) = T hL G i (ι C q r (PP hL G t)) := by
    rw [ι_PP hL G H (x := (i, 0) :: t) h, ι_PP hL G H ht]
    change dp _ _ 0 * T hL G i _ = _
    rw [dp_zero, one_mul]
  refine ⟨_, eK_T H.simply hL G i (hu i) h1.symm, h1, fun n => ι_injective r H.simply ?_⟩
  rw [ι_PP hL G H (x := (i, n) :: t) h, map_mul, h1, ι_PP hL G H ht, dp_map, ι_F]
  rfl

/-- The labels of a word. -/
abbrev Lab (w : List I) : Type _ := {x : List (I × ℕ) // x.map Prod.fst = w}

/-- **The PBW monomials of a reduced word are linearly independent.** -/
theorem PP_independent (hu : ∀ i n, IsUnit (qInt (q ^ C.d i) (n + 1))) (w : List I) (hw : Red (mat C) w) :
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
    have hw' : Red (mat C) w := Red.right (l := [i]) hw
    have ih := ih hw'
    choose y hy0 hy1 hy2 using fun t : Lab w => PP_cons hL G H hu (i := i) (t := t.1) (by rw [t.2]; exact hw)
    have hy : LinearIndependent K y := by
      refine LinearIndependent.of_comp (ι C q r).toLinearMap ?_
      have h1 : (ι C q r).toLinearMap ∘ y = ((T hL G i).comp (ι C q r)).toLinearMap ∘ fun x : Lab w => PP hL G x.1 := funext hy1
      rw [h1]
      exact ih.map' _ (LinearMap.ker_eq_bot.2 (T_injective H.simply hL G i))
    have h2 := indep_dp H.simply i (hu i) hy hy0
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
