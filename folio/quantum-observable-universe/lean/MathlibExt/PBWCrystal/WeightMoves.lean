import MathlibExt.PBWCrystal.PBWIndependence

/-!
# Braid moves on PBW monomials, one weight at a time

The Lusztig data of a word are kept as a list `(i₁, n₁), …, (i_r, n_r)`. Its weight is `∑ n_k s_{i₁} ⋯ s_{i_{k−1}}(α_{i_k})` (`wtl`), and
`Lwt S w μ` is the `S`-span of the PBW monomials of the word `w` of weight `μ`.

* `Mv`: the braid moves on lists, with the piecewise linear change of the data at three and at four letters.
* `Eqv x y`: the two lists have the same weight, their words have the same spans in every weight, and the two monomials
  are congruent modulo `q` in the span of their weight.
* `Mv.eqv`: a braid move gives `Eqv`. For three letters this is the statement of `BraidMove` with weights: the rank-two
  comparison `A2.homog` already holds weight by weight, and one linear map carries it to the longer word. The same with `B2.homog` for four.
* `lift_moves`: every sequence of braid moves of words lifts to data.

Weights matter because the spans `Lwt S w μ` are finitely generated, so Nakayama's lemma applies to each of them.

-- Ref: Lusztig, *Introduction to quantum groups*, 42.1–42.2
-/

namespace QuantumWeight.PBWCrystal

open UqMinus UqSl2Mod Weyl Submodule

/-- The comparison of the two PBW bases of `U_q^-(sl₃)`, in every weight. -/
theorem A2.homog {K : Type*} [CommRing K] {S : Subring K} {q : Kˣ} (hS : AtZero S q) :
    (∀ μ, Lh S (A2.B' q) A2.wt μ = Lh S (A2.B q) A2.wt μ) ∧ ∀ c, Lead S q (A2.B q) A2.wt (A2.B' q (A2.M c)) c := by
  refine compare hS A2.wt_finite (fun c => ⟨A2.M c, A2.M_M c⟩) A2.wt_M fun c => ?_
  obtain ⟨-, θ, h1, z, hz, h⟩ := A2.link hS c
  refine ⟨θ, h1, A2.sig q z, map_span (A2.sig q) ?_ z hz, by rw [← A2.sig_sig q θ, h, map_add, map_smul, A2.sig_B]⟩
  rintro _ ⟨d, hd, rfl⟩
  rw [A2.sig_B]; exact subset_span ⟨d, hd, rfl⟩

/-- The comparison of the two PBW bases of `U_q^-(B₂)`, in every weight. -/
theorem B2.homog {K : Type*} [CommRing K] {S : Subring K} {q : Kˣ} (hS : AtZero S q) :
    (∀ μ, Lh S (B2.B' q) B2.wt μ = Lh S (B2.B q) B2.wt μ) ∧ ∀ c, Lead S q (B2.B q) B2.wt (B2.B' q (B2.M c)) c := by
  refine compare hS B2.wt_finite (fun c => ⟨B2.M c, B2.M_M c⟩) B2.wt_M fun c => ?_
  obtain ⟨-, θ, h1, z, hz, h⟩ := B2.link hS _ c.1 c.2.1 c.2.2.1 c.2.2.2 rfl
  refine ⟨θ, h1, sig B2.cartan q z, map_span (sig B2.cartan q) ?_ z hz, by rw [← sig_sig B2.cartan q θ, h, map_add, map_smul, B2.sig_B]⟩
  rintro _ ⟨d, hd, rfl⟩
  rw [B2.sig_B]; exact subset_span ⟨d, hd, rfl⟩

namespace Lusztig

variable {I : Type*} [Fintype I] [DecidableEq I] {C : SymmCartan I} {K : Type*} [CommRing K] {q : Kˣ} {r : I → K}

/-- The weight of a list of data. -/
def wtl (C : SymmCartan I) : List (I × ℕ) → I → ℤ
  | [] => 0
  | (i, n) :: l => (n : ℤ) • Weyl.e i + s C i (wtl C l)

theorem wtl_append (a b : List (I × ℕ)) : wtl C (a ++ b) = wtl C a + act C (a.map Prod.fst) (wtl C b) := by
  induction a with
  | nil => simp [wtl]
  | cons p a ih =>
    obtain ⟨i, n⟩ := p
    rw [List.cons_append, wtl, wtl, ih, map_add, add_assoc]; rfl

section

variable (hL : Laced C) (G : Good C q r) (S : Subring K)

/-- The `S`-span of the PBW monomials of the word `w` with weight `μ`. -/
def Lwt (w : List I) (μ : I → ℤ) : Submodule S (UqG C q r) :=
  span S {x | ∃ l : List (I × ℕ), l.map Prod.fst = w ∧ wtl C l = μ ∧ (braidData hL G).mon l = x}

theorem mon_mem_Lwt (l : List (I × ℕ)) : (braidData hL G).mon l ∈ Lwt hL G S (l.map Prod.fst) (wtl C l) :=
  subset_span ⟨l, rfl, rfl, rfl⟩

/-- Same weight, same spans, congruent monomials. -/
def Eqv (x y : List (I × ℕ)) : Prop :=
  wtl C y = wtl C x ∧ (∀ μ, Lwt hL G S (y.map Prod.fst) μ = Lwt hL G S (x.map Prod.fst) μ) ∧
    Cong q (Lwt hL G S (x.map Prod.fst) (wtl C x)) ((braidData hL G).mon y) ((braidData hL G).mon x)

variable {hL G S}

theorem Eqv.refl (x : List (I × ℕ)) : Eqv hL G S x x := ⟨rfl, fun _ => rfl, Cong.refl _ _⟩
theorem Eqv.trans {x y z : List (I × ℕ)} (h : Eqv hL G S x y) (h' : Eqv hL G S y z) : Eqv hL G S x z :=
  ⟨h'.1.trans h.1, fun μ => (h'.2.1 μ).trans (h.2.1 μ), by
    have := h'.2.2; rw [h.2.1, h.1] at this; exact this.trans h.2.2⟩
theorem Eqv.symm {x y : List (I × ℕ)} (h : Eqv hL G S x y) : Eqv hL G S y x :=
  ⟨h.1.symm, fun μ => (h.2.1 μ).symm, by rw [h.2.1, h.1]; exact h.2.2.symm⟩

end

/-- A braid move on data. -/
inductive Mv (C : SymmCartan I) : List (I × ℕ) → List (I × ℕ) → Prop
  | two (a b : List (I × ℕ)) (i j : I) (hij : i ≠ j) (h : C.A i j = 0) (m n : ℕ) :
      Mv C (a ++ [(i, m), (j, n)] ++ b) (a ++ [(j, n), (i, m)] ++ b)
  | three (a b : List (I × ℕ)) (i j : I) (h : C.A i j = -1) (h' : C.A j i = -1) (c : A2.Dat) :
      Mv C (a ++ [(i, c.1), (j, c.2.1), (i, c.2.2)] ++ b)
        (a ++ [(j, (A2.M c).2.2), (i, (A2.M c).2.1), (j, (A2.M c).1)] ++ b)
  | four (a b : List (I × ℕ)) (i j : I) (h : C.A i j = -1) (h' : C.A j i = -2) (c : B2.Dat) :
      Mv C (a ++ [(i, c.1), (j, c.2.1), (i, c.2.2.1), (j, c.2.2.2)] ++ b)
        (a ++ [(j, (B2.M c).2.2.2), (i, (B2.M c).2.2.1), (j, (B2.M c).2.1), (i, (B2.M c).1)] ++ b)
  | four' (a b : List (I × ℕ)) (i j : I) (h : C.A i j = -1) (h' : C.A j i = -2) (c : B2.Dat) :
      Mv C (a ++ [(j, c.2.2.2), (i, c.2.2.1), (j, c.2.1), (i, c.1)] ++ b)
        (a ++ [(i, (B2.M c).1), (j, (B2.M c).2.1), (i, (B2.M c).2.2.1), (j, (B2.M c).2.2.2)] ++ b)

variable {hL : Laced C} {G : Good C q r} {S : Subring K}

omit [Fintype I] in
/-- Equal monomials with all data the same up to order. -/
theorem mon_two {i j : I} (hij : i ≠ j) (h : C.A i j = 0) (m n : ℕ) (a b : List (I × ℕ)) :
    (braidData hL G).mon (a ++ [(j, n), (i, m)] ++ b) = (braidData hL G).mon (a ++ [(i, m), (j, n)] ++ b) := by
  have hc : (UqG.gen C q r).f i * (UqG.gen C q r).f j = (UqG.gen C q r).f j * (UqG.gen C q r).f i :=
    (ser_zero h _ _).1 ((UqG.isUq C q r).sf i j hij)
  have hb := AlgHom.congr_fun (Lusztig.braid_two hL G hij h) ((braidData hL G).mon b : UqG C q r)
  unfold BraidData.mon
  rw [List.append_assoc, List.append_assoc, pbw_append _ _ _ a, pbw_append _ _ _ a]
  congr 1
  change dp (q ^ C.d j) ((UqG.gen C q r).f j) n * T hL G j (dp (q ^ C.d i) ((UqG.gen C q r).f i) m * T hL G i ((braidData hL G).mon b))
    = dp (q ^ C.d i) ((UqG.gen C q r).f i) m * T hL G i (dp (q ^ C.d j) ((UqG.gen C q r).f j) n * T hL G j ((braidData hL G).mon b))
  rw [map_mul, map_mul, dp_map _ (T hL G j), dp_map _ (T hL G i), T_F, T_F, tF_zero h, tF_zero (zero_symm h)]
  have h1 : T hL G i (T hL G j ((braidData hL G).mon b)) = T hL G j (T hL G i ((braidData hL G).mon b)) := hb
  rw [h1, ← mul_assoc, ← mul_assoc]
  congr 1
  have h2 : Commute (dp (q ^ C.d i) ((UqG.gen C q r).f i) m) (dp (q ^ C.d j) ((UqG.gen C q r).f j) n) :=
    (((show Commute _ _ from hc).pow_pow m n).smul_left _).smul_right _
  exact h2.eq.symm

/-- The spans and the congruence for a move, from the same statement in rank two. -/
theorem eqv_of {U ω J : Type*} [Ring U] [Algebra K U] {B B' : J → U} {M : J → J} {wt : J → ω}
    (hwM : ∀ c, wt (M c) = wt c)
    (hLh : ∀ μ, Lh S B' wt μ = Lh S B wt μ) (hc : ∀ c, Cong q (Lh S B wt (wt c)) (B' (M c)) (B c))
    {m m' : List I} {d d' : J → List (I × ℕ)} (R : List (I × ℕ) → List (I × ℕ) → U →ₗ[K] UqG C q r)
    (hR : ∀ a b c, R a b (B c) = (braidData hL G).mon (a ++ d c ++ b))
    (hR' : ∀ a b c, R a b (B' c) = (braidData hL G).mon (a ++ d' c ++ b))
    (hm : ∀ c, (d c).map Prod.fst = m) (hm' : ∀ c, (d' c).map Prod.fst = m')
    (hs : ∀ l : List (I × ℕ), l.map Prod.fst = m → ∃ c, d c = l)
    (hs' : ∀ l : List (I × ℕ), l.map Prod.fst = m' → ∃ c, d' c = l)
    (hw : ∀ a b c c', wt c = wt c' → wtl C (a ++ d c ++ b) = wtl C (a ++ d c' ++ b))
    (hw' : ∀ a b c, wtl C (a ++ d' c ++ b) = wtl C (a ++ d c ++ b)) (a b : List (I × ℕ)) (c : J) :
    Eqv hL G S (a ++ d c ++ b) (a ++ d' (M c) ++ b) := by
  have h1 : ∀ a b : List (I × ℕ), ∀ c, ∀ x ∈ Lh S B wt (wt c),
      R a b x ∈ Lwt hL G S (a.map Prod.fst ++ m ++ b.map Prod.fst) (wtl C (a ++ d c ++ b)) := by
    intro a b c x hx
    refine map_span (R a b) ?_ x hx
    rintro _ ⟨c', hc', rfl⟩
    rw [hR]; exact subset_span ⟨_, by simp [hm], hw a b c' c hc', rfl⟩
  have h1' : ∀ a b : List (I × ℕ), ∀ c, ∀ x ∈ Lh S B' wt (wt c),
      R a b x ∈ Lwt hL G S (a.map Prod.fst ++ m' ++ b.map Prod.fst) (wtl C (a ++ d c ++ b)) := by
    intro a b c x hx
    refine map_span (R a b) ?_ x hx
    rintro _ ⟨c', hc', rfl⟩
    rw [hR']; exact subset_span ⟨_, by simp [hm'], (hw' a b c').trans (hw a b c' c hc'), rfl⟩
  have split : ∀ (u n v : List I) (l : List (I × ℕ)), l.map Prod.fst = u ++ n ++ v →
      ∃ a k b : List (I × ℕ), l = a ++ k ++ b ∧ a.map Prod.fst = u ∧ k.map Prod.fst = n ∧ b.map Prod.fst = v := by
    intro u n v l hl
    obtain ⟨x, b, rfl, hx, hb⟩ := List.map_eq_append_iff.1 hl
    obtain ⟨a, k, rfl, ha, hk⟩ := List.map_eq_append_iff.1 hx
    exact ⟨a, k, b, rfl, ha, hk, hb⟩
  have e1 : (a ++ d c ++ b).map Prod.fst = a.map Prod.fst ++ m ++ b.map Prod.fst := by simp [hm]
  have e2 : (a ++ d' (M c) ++ b).map Prod.fst = a.map Prod.fst ++ m' ++ b.map Prod.fst := by simp [hm']
  refine ⟨(hw' a b _).trans (hw a b _ _ (hwM c)), fun μ => ?_, ?_⟩
  · rw [e1, e2]
    refine le_antisymm (span_le.2 ?_) (span_le.2 ?_)
    · rintro _ ⟨l, hl, rfl, rfl⟩
      obtain ⟨a', k, b', rfl, ha, hk, hb⟩ := split _ m' _ l hl
      obtain ⟨c', rfl⟩ := hs' k hk
      rw [← hR', ← ha, ← hb, hw']
      exact h1 a' b' c' _ (hLh _ ▸ B_mem_Lh S B' wt c')
    · rintro _ ⟨l, hl, rfl, rfl⟩
      obtain ⟨a', k, b', rfl, ha, hk, hb⟩ := split _ m _ l hl
      obtain ⟨c', rfl⟩ := hs k hk
      rw [← hR, ← ha, ← hb]
      exact h1' a' b' c' _ ((hLh _).symm ▸ B_mem_Lh S B wt c')
  · rw [e1, ← hR, ← hR']
    exact (hc c).map (R a b) (h1 a b c)

/-- The move at four letters. -/
theorem four_eqv (hS : AtZero S q) (a b : List (I × ℕ)) {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) (c : B2.Dat) :
    Eqv hL G S (a ++ [(i, c.1), (j, c.2.1), (i, c.2.2.1), (j, c.2.2.2)] ++ b)
      (a ++ [(j, (B2.M c).2.2.2), (i, (B2.M c).2.2.1), (j, (B2.M c).2.1), (i, (B2.M c).1)] ++ b) := by
  have hij : i ≠ j := by rintro rfl; rw [C.diag] at h; omega
  have hd : C.d i = C.d j * 2 := by have := C.symm i j; rw [h, h'] at this; omega
  set D := braidData hL G with hD
  set p : Kˣ := q ^ C.d j with hp
  have hp2 : q ^ C.d i = p ^ 2 := by rw [hd, pow_mul]
  have hpS : AtZero S p := hS.pow (C.d_pos j)
  have hs1 := D.serre i j hij
  have hs2 := D.serre j i hij.symm
  have hl : C.serreLen i j = 2 := by simp [SymmCartan.serreLen, h]
  have hl' : C.serreLen j i = 3 := by simp [SymmCartan.serreLen, h']
  rw [serreElt, hl, hp2] at hs1
  rw [serreElt, hl', ← hp] at hs2
  have hf : ∀ a b : Fin 2, a ≠ b →
      serreElt B2.cartan p a b (![D.F i, D.F j] a) (![D.F i, D.F j] b) = 0 := by
    intro a b hab
    have h1 : p ^ B2.cartan.d 1 = p := pow_one p
    have h2 : B2.cartan.serreLen 1 0 = 3 := by decide
    fin_cases a <;> fin_cases b
    · exact absurd rfl hab
    · exact hs1
    · change QuantumWeight.serre (p ^ B2.cartan.d 1) (B2.cartan.serreLen 1 0) (D.F j) (D.F i) = 0
      rw [h1, h2]; exact hs2
    · exact absurd rfl hab
  let φ : B2.Uq p →ₐ[K] UqG C q r := UqMinus.lift _ p ![D.F i, D.F j] hf
  have φ1 : φ (B2.x1 p) = D.F i := by simp [φ]
  have φ2 : φ (B2.x2 p) = D.F j := by simp [φ]
  have φ12 : φ (B2.x12 p) = D.T i (D.F j) := by rw [D.T_F_one i j h, B2.x12, hp2]; simp [φ1, φ2]
  have φ122 : φ (B2.x122 p) = D.T i (D.T j (D.F i)) := by
    rw [D.TT_F_long i j h h', B2.x122]; simp [φ1, φ2, dp_map, hp]
  have φ12' : φ (B2.x12' p) = D.T j (D.T i (D.F j)) := by
    rw [D.TT_F_short i j h h', B2.x12']; simp [φ1, φ2, hp]
  have φ122' : φ (B2.x122' p) = D.T j (D.F i) := by
    rw [D.T_F_two i j h h', B2.x122']; simp [φ1, φ2, dp_map, hp]
  obtain ⟨c1, c2⟩ := B2.homog hpS
  let τ := (D.T i).comp ((D.T j).comp ((D.T i).comp (D.T j)))
  have wd : ∀ c : B2.Dat, ∀ b, wtl C ([(i, c.1), (j, c.2.1), (i, c.2.2.1), (j, c.2.2.2)] ++ b) = ((B2.wt c).1 : ℤ) • Weyl.e i
      + ((B2.wt c).2 : ℤ) • Weyl.e j + s C i (s C j (s C i (s C j (wtl C b)))) := by
    intro c b
    simp only [List.cons_append, List.nil_append, wtl, map_add, map_zsmul, map_neg, PosDef.s_one h, PosDef.s_two h', PosDef.s_e, B2.wt]
    push_cast; module
  have wd' : ∀ c : B2.Dat, ∀ b, wtl C ([(j, c.2.2.2), (i, c.2.2.1), (j, c.2.1), (i, c.1)] ++ b) = ((B2.wt c).1 : ℤ) • Weyl.e i
      + ((B2.wt c).2 : ℤ) • Weyl.e j + s C i (s C j (s C i (s C j (wtl C b)))) := by
    intro c b
    have h1 : s C i (s C j (s C i (s C j (wtl C b)))) = s C j (s C i (s C j (s C i (wtl C b)))) :=
      LinearMap.congr_fun (Move.four (C := C) [] [] i j h h').act.1 (wtl C b)
    rw [h1]
    simp only [List.cons_append, List.nil_append, wtl, map_add, map_zsmul, map_neg, PosDef.s_one h, PosDef.s_two h', PosDef.s_e, B2.wt]
    push_cast; module
  refine eqv_of (M := B2.M) B2.wt_M c1 (fun c => (c2 c).of_pow hS (C.d_pos j)) (m := [i, j, i, j]) (m' := [j, i, j, i])
    (d := fun c => [(i, c.1), (j, c.2.1), (i, c.2.2.1), (j, c.2.2.2)]) (d' := fun c => [(j, c.2.2.2), (i, c.2.2.1), (j, c.2.1), (i, c.1)])
    (fun a b => pre (fun i => q ^ C.d i) D.F D.T a ∘ₗ LinearMap.mulRight K (τ (D.mon b)) ∘ₗ φ.toLinearMap)
    (fun a b c => ?_) (fun a b c => ?_) (fun _ => rfl) (fun _ => rfl) (fun l hl => ?_) (fun l hl => ?_) (fun a b c c' h => ?_)
    (fun a b c => ?_) a b c
  · rw [List.append_assoc]; unfold BraidData.mon; rw [pbw_append]
    change pre _ _ _ a (φ (B2.B p c) * τ (D.mon b)) = _
    congr 1
    simp only [← hD, BraidData.mon, List.cons_append, List.nil_append, pbw, map_mul, dp_map, B2.B, φ1, φ2, φ12, φ122, hp2, ← hp,
      D.TTT_F_short i j h h', τ, AlgHom.comp_apply, mul_assoc]
  · rw [List.append_assoc]; unfold BraidData.mon; rw [pbw_append]
    change pre _ _ _ a (φ (B2.B' p c) * τ (D.mon b)) = _
    congr 1
    simp only [τ]
    rw [D.braid_four i j h h']
    simp only [← hD, BraidData.mon, List.cons_append, List.nil_append, pbw, map_mul, dp_map, B2.B', φ1, φ2, φ12', φ122', hp2, ← hp,
      D.TTT_F_long i j h h', AlgHom.comp_apply, mul_assoc]
  · match l, hl with
    | [(a, m), (b, n), (c, r), (e, s)], hl => simp at hl; obtain ⟨rfl, rfl, rfl, rfl⟩ := hl; exact ⟨(m, n, r, s), rfl⟩
  · match l, hl with
    | [(a, m), (b, n), (c, r), (e, s)], hl => simp at hl; obtain ⟨rfl, rfl, rfl, rfl⟩ := hl; exact ⟨(s, r, n, m), rfl⟩
  · rw [List.append_assoc, List.append_assoc, wtl_append, wtl_append a, wd, wd, h]
  · rw [List.append_assoc, List.append_assoc, wtl_append, wtl_append a, wd, wd']

/-- **A braid move on data gives equivalent data.** -/
theorem Mv.eqv (hS : AtZero S q) {x y : List (I × ℕ)} (h : Mv C x y) : Eqv hL G S x y := by
  cases h with
  | two a b i j hij h m n =>
    have h' := zero_symm h
    have hw : ∀ (a b : List (I × ℕ)) (m n : ℕ), wtl C (a ++ [(j, n), (i, m)] ++ b) = wtl C (a ++ [(i, m), (j, n)] ++ b) := by
      intro a b m n
      have h1 : s C i (s C j (wtl C b)) = s C j (s C i (wtl C b)) :=
        LinearMap.congr_fun (Move.two (C := C) [] [] i j hij h).act.1 (wtl C b)
      rw [List.append_assoc, List.append_assoc, wtl_append a, wtl_append a]
      refine congrArg (fun v => wtl C a + act C (a.map Prod.fst) v) ?_
      simp only [List.cons_append, List.nil_append, wtl, map_add, map_zsmul, PosDef.s_zero h, PosDef.s_zero h', h1]
      abel
    have split : ∀ (u v : List I) (i j : I) (l : List (I × ℕ)), l.map Prod.fst = u ++ [i, j] ++ v →
        ∃ (a b : List (I × ℕ)) (m n : ℕ), l = a ++ [(i, m), (j, n)] ++ b ∧ a.map Prod.fst = u ∧ b.map Prod.fst = v := by
      intro u v i j l hl
      obtain ⟨x, b, rfl, hx, hb⟩ := List.map_eq_append_iff.1 hl
      obtain ⟨a, k, rfl, ha, hk⟩ := List.map_eq_append_iff.1 hx
      match k, hk with
      | [(i', m), (j', n)], hk =>
        simp at hk; obtain ⟨rfl, rfl⟩ := hk
        exact ⟨a, b, m, n, rfl, ha, hb⟩
    refine ⟨hw a b m n, fun μ => ?_, by rw [mon_two hij h]; exact Cong.refl _ _⟩
    refine le_antisymm (span_mono ?_) (span_mono ?_)
    · rintro _ ⟨l, hl, rfl, rfl⟩
      obtain ⟨a', b', m', n', rfl, ha, hb⟩ := split (a.map Prod.fst) (b.map Prod.fst) j i l (by simpa using hl)
      exact ⟨a' ++ [(i, n'), (j, m')] ++ b', by simp [ha, hb], (hw a' b' n' m').symm, (mon_two hij h _ _ _ _).symm⟩
    · rintro _ ⟨l, hl, rfl, rfl⟩
      obtain ⟨a', b', m', n', rfl, ha, hb⟩ := split (a.map Prod.fst) (b.map Prod.fst) i j l (by simpa using hl)
      exact ⟨a' ++ [(j, n'), (i, m')] ++ b', by simp [ha, hb], hw a' b' m' n', mon_two hij h _ _ _ _⟩
  | three a b i j h h' c =>
    have hij : i ≠ j := ne_of h (by norm_num)
    have hd : C.d j = C.d i := by have := C.symm i j; rw [h, h'] at this; omega
    set D := braidData hL G with hD
    set p : Kˣ := q ^ C.d i with hp
    have hpS : AtZero S p := hS.pow (C.d_pos i)
    obtain ⟨c1, c2⟩ := A2.homog hpS
    have hf : ∀ a b : Fin 2, a ≠ b → serreElt QuantumWeight.A2.cartan p a b (![D.F i, D.F j] a) (![D.F i, D.F j] b) = 0 := by
      have hs1 := D.serre i j hij
      have hs2 := D.serre j i hij.symm
      have hl : C.serreLen i j = 2 := by simp [SymmCartan.serreLen, h]
      have hl' : C.serreLen j i = 2 := by simp [SymmCartan.serreLen, h']
      rw [serreElt, hl, ← hp] at hs1
      rw [serreElt, hl', hd, ← hp] at hs2
      intro a b hab
      rw [serreElt, QuantumWeight.A2.serreLen_cartan hab]
      have h1 : p ^ QuantumWeight.A2.cartan.d a = p := pow_one p
      rw [h1]
      fin_cases a <;> fin_cases b
      · exact absurd rfl hab
      · exact hs1
      · exact hs2
      · exact absurd rfl hab
    let φ : A2.Uq p →ₐ[K] UqG C q r := UqMinus.lift _ p ![D.F i, D.F j] hf
    have φ1 : φ (A2.x1 p) = D.F i := by simp [φ]
    have φ2 : φ (A2.x2 p) = D.F j := by simp [φ]
    have φ12 : φ (A2.x12 p) = D.T i (D.F j) := by rw [D.T_F_one i j h, A2.x12]; simp [φ1, φ2, hp]
    have φ21 : φ (A2.x21 p) = D.T j (D.F i) := by rw [D.T_F_one j i h', A2.x21]; simp [φ1, φ2, hd, hp]
    let τ := (D.T i).comp ((D.T j).comp (D.T i))
    have key1 : ∀ a b : List (I × ℕ), wtl C (a ++ b) = wtl C a + act C (a.map Prod.fst) (wtl C b) := wtl_append
    have wd : ∀ c : A2.Dat, ∀ b, wtl C ([(i, c.1), (j, c.2.1), (i, c.2.2)] ++ b) = ((A2.wt c).1 : ℤ) • Weyl.e i
        + ((A2.wt c).2 : ℤ) • Weyl.e j + s C i (s C j (s C i (wtl C b))) := by
      intro c b
      simp only [List.cons_append, List.nil_append, wtl, map_add, map_zsmul, PosDef.s_one h, PosDef.ss_one h h', A2.wt]
      push_cast; module
    have wd' : ∀ c : A2.Dat, ∀ b, wtl C ([(j, c.2.2), (i, c.2.1), (j, c.1)] ++ b) = ((A2.wt c).1 : ℤ) • Weyl.e i
        + ((A2.wt c).2 : ℤ) • Weyl.e j + s C i (s C j (s C i (wtl C b))) := by
      intro c b
      have h1 : s C i (s C j (s C i (wtl C b))) = s C j (s C i (s C j (wtl C b))) :=
        LinearMap.congr_fun (Move.three (C := C) [] [] i j h h').act.1 (wtl C b)
      rw [h1]
      simp only [List.cons_append, List.nil_append, wtl, map_add, map_zsmul, PosDef.s_one h', PosDef.ss_one h' h, A2.wt]
      push_cast; module
    refine eqv_of (M := A2.M) A2.wt_M c1 (fun c => (c2 c).of_pow hS (C.d_pos i)) (m := [i, j, i]) (m' := [j, i, j])
      (d := fun c => [(i, c.1), (j, c.2.1), (i, c.2.2)]) (d' := fun c => [(j, c.2.2), (i, c.2.1), (j, c.1)])
      (fun a b => pre (fun i => q ^ C.d i) D.F D.T a ∘ₗ LinearMap.mulRight K (τ (D.mon b)) ∘ₗ φ.toLinearMap)
      (fun a b c => ?_) (fun a b c => ?_) (fun _ => rfl) (fun _ => rfl) (fun l hl => ?_) (fun l hl => ?_) (fun a b c c' h => ?_)
      (fun a b c => ?_) a b c
    · rw [List.append_assoc]; unfold BraidData.mon; rw [pbw_append]
      change pre _ _ _ a (φ (A2.B p c) * τ (D.mon b)) = _
      congr 1
      simp only [← hD, BraidData.mon, List.cons_append, List.nil_append, pbw, map_mul, dp_map, A2.B, φ1, φ2, φ12, hd, ← hp, D.TT_F i j h h', τ,
        AlgHom.comp_apply, mul_assoc]
    · rw [List.append_assoc]; unfold BraidData.mon; rw [pbw_append]
      change pre _ _ _ a (φ (A2.B' p c) * τ (D.mon b)) = _
      congr 1
      simp only [τ]
      rw [D.braid_three i j h h']
      simp only [← hD, BraidData.mon, List.cons_append, List.nil_append, pbw, map_mul, dp_map, A2.B', φ1, φ2, φ21, hd, ← hp, D.TT_F j i h' h,
        AlgHom.comp_apply, mul_assoc]
    · match l, hl with
      | [(a, m), (b, n), (c, r)], hl => simp at hl; obtain ⟨rfl, rfl, rfl⟩ := hl; exact ⟨(m, n, r), rfl⟩
    · match l, hl with
      | [(a, m), (b, n), (c, r)], hl => simp at hl; obtain ⟨rfl, rfl, rfl⟩ := hl; exact ⟨(r, n, m), rfl⟩
    · rw [List.append_assoc, List.append_assoc, key1, key1 a, wd, wd, h]
    · rw [List.append_assoc, List.append_assoc, key1, key1 a, wd, wd']

  | four a b i j h h' c => exact four_eqv hS a b h h' c
  | four' a b i j h h' c =>
    have h1 := (four_eqv (hL := hL) (G := G) hS a b h h' (B2.M c)).symm
    rw [B2.M_M] at h1; exact h1

/-- Braid moves on data give equivalent data. -/
theorem Eqv.of_moves (hS : AtZero S q) {x y : List (I × ℕ)} (h : Relation.ReflTransGen (Mv C) x y) : Eqv hL G S x y := by
  induction h with
  | refl => exact .refl x
  | tail _ h ih => exact ih.trans (h.eqv hS)

omit [Fintype I] [DecidableEq I] in
/-- A sequence of braid moves of words lifts to data. -/
theorem lift_moves (hL : Laced C) {v w : List I} (h : Braid C v w) (x : List (I × ℕ)) (hx : x.map Prod.fst = v) :
    ∃ y : List (I × ℕ), y.map Prod.fst = w ∧ Relation.ReflTransGen (Mv C) x y := by
  induction h with
  | refl => exact ⟨x, hx, .refl⟩
  | tail _ h ih =>
    obtain ⟨y, hy, h1⟩ := ih
    cases h with
    | two u v i j hij h =>
      obtain ⟨z, b, rfl, hz, rfl⟩ := List.map_eq_append_iff.1 hy
      obtain ⟨a, k, rfl, rfl, hk⟩ := List.map_eq_append_iff.1 hz
      match k, hk with
      | [(i', m), (j', n)], hk =>
        simp at hk; obtain ⟨rfl, rfl⟩ := hk
        exact ⟨_, by simp, h1.tail (.two a b _ _ hij h m n)⟩
    | three u v i j h h' =>
      obtain ⟨z, b, rfl, hz, rfl⟩ := List.map_eq_append_iff.1 hy
      obtain ⟨a, k, rfl, rfl, hk⟩ := List.map_eq_append_iff.1 hz
      match k, hk with
      | [(i', m), (j', n), (k', l)], hk =>
        simp at hk; obtain ⟨rfl, rfl, rfl⟩ := hk
        exact ⟨_, by simp, h1.tail (.three a b _ _ h h' (m, n, l))⟩
    | four u v i j h h' =>
      obtain ⟨z, b, rfl, hz, rfl⟩ := List.map_eq_append_iff.1 hy
      obtain ⟨a, k, rfl, rfl, hk⟩ := List.map_eq_append_iff.1 hz
      match k, hk with
      | [(i', m), (j', n), (k', l), (l', o)], hk =>
        simp at hk; obtain ⟨rfl, rfl, rfl, rfl⟩ := hk
        exact ⟨_, by simp, h1.tail (.four a b _ _ h h' (m, n, l, o))⟩
    | four' u v i j h h' =>
      obtain ⟨z, b, rfl, hz, rfl⟩ := List.map_eq_append_iff.1 hy
      obtain ⟨a, k, rfl, rfl, hk⟩ := List.map_eq_append_iff.1 hz
      match k, hk with
      | [(i', m), (j', n), (k', l), (l', o)], hk =>
        simp at hk; obtain ⟨rfl, rfl, rfl, rfl⟩ := hk
        exact ⟨_, by simp, h1.tail (.four' a b _ _ h h' (o, l, n, m))⟩
    | six u v i j h h' => rcases hL.entry j i (ne_of h' (by norm_num)) with h1 | h1 | ⟨h1, -⟩ <;> omega
    | six' u v i j h h' => rcases hL.entry j i (ne_of h' (by norm_num)) with h1 | h1 | ⟨h1, -⟩ <;> omega

omit [Fintype I] in
omit [DecidableEq I] in
/-- Moves inside a longer word. -/
theorem Mv.context {x y : List (I × ℕ)} (a b : List (I × ℕ)) (h : Mv C x y) : Mv C (a ++ x ++ b) (a ++ y ++ b) := by
  cases h with
  | two u v i j hij h m n => simpa using Mv.two (a ++ u) (v ++ b) i j hij h m n
  | three u v i j h h' c => simpa using Mv.three (a ++ u) (v ++ b) i j h h' c
  | four u v i j h h' c => simpa using Mv.four (a ++ u) (v ++ b) i j h h' c
  | four' u v i j h h' c => simpa using Mv.four' (a ++ u) (v ++ b) i j h h' c

omit [Fintype I] in
omit [DecidableEq I] in
theorem moves_context {x y : List (I × ℕ)} (a b : List (I × ℕ)) (h : Relation.ReflTransGen (Mv C) x y) :
    Relation.ReflTransGen (Mv C) (a ++ x ++ b) (a ++ y ++ b) :=
  Relation.ReflTransGen.lift (fun x => a ++ x ++ b) (fun _ _ h => h.context a b) _ _ h

omit [Fintype I] in
omit [DecidableEq I] in
/-- Data that are all zero stay zero. -/
theorem moves_zero {x y : List (I × ℕ)} (h : Relation.ReflTransGen (Mv C) x y) (h0 : ∀ p ∈ x, p.2 = 0) : ∀ p ∈ y, p.2 = 0 := by
  induction h with
  | refl => exact h0
  | tail _ h ih =>
    cases h with
    | two u v i j hij h m n =>
      intro p hp
      refine ih p ?_
      simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hp ⊢
      tauto
    | three u v i j h h' c =>
      obtain ⟨m, n, l⟩ := c
      have h1 : m = 0 := ih (i, m) (by simp)
      have h2 : n = 0 := ih (j, n) (by simp)
      have h3 : l = 0 := ih (i, l) (by simp)
      subst h1 h2 h3
      intro p hp
      simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with (hp | rfl | rfl | rfl) | hp
      · exact ih p (by simp [hp])
      · simp [A2.M]
      · simp [A2.M]
      · simp [A2.M]
      · exact ih p (by simp [hp])
    | four u v i j h h' c =>
      obtain ⟨m, n, l, o⟩ := c
      have h1 : m = 0 := ih (i, m) (by simp)
      have h2 : n = 0 := ih (j, n) (by simp)
      have h3 : l = 0 := ih (i, l) (by simp)
      have h4 : o = 0 := ih (j, o) (by simp)
      subst h1 h2 h3 h4
      have h0 : B2.M (0, 0, 0, 0) = (0, 0, 0, 0) := by simp [B2.M, B2.pi1, B2.pi2]
      intro p hp
      rw [h0] at hp
      simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with (hp | rfl | rfl | rfl | rfl) | hp
      · exact ih p (by simp [hp])
      · rfl
      · rfl
      · rfl
      · rfl
      · exact ih p (by simp [hp])
    | four' u v i j h h' c =>
      obtain ⟨m, n, l, o⟩ := c
      have h1 : o = 0 := ih (j, o) (by simp)
      have h2 : l = 0 := ih (i, l) (by simp)
      have h3 : n = 0 := ih (j, n) (by simp)
      have h4 : m = 0 := ih (i, m) (by simp)
      subst h1 h2 h3 h4
      have h0 : B2.M (0, 0, 0, 0) = (0, 0, 0, 0) := by simp [B2.M, B2.pi1, B2.pi2]
      intro p hp
      rw [h0] at hp
      simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with (hp | rfl | rfl | rfl | rfl) | hp
      · exact ih p (by simp [hp])
      · rfl
      · rfl
      · rfl
      · rfl
      · exact ih p (by simp [hp])

omit [Fintype I] [DecidableEq I] in
theorem moves_braid {x y : List (I × ℕ)} (h : Relation.ReflTransGen (Mv C) x y) : Braid C (x.map Prod.fst) (y.map Prod.fst) :=
  Relation.ReflTransGen.lift _ (fun _ _ h => by
    cases h with
    | two u v i j hij h m n => simpa [Function.onFun] using Move.two (C := C) (u.map Prod.fst) (v.map Prod.fst) i j hij h
    | three u v i j h h' c => simpa [Function.onFun] using Move.three (C := C) (u.map Prod.fst) (v.map Prod.fst) i j h h'
    | four u v i j h h' c => simpa [Function.onFun] using Move.four (C := C) (u.map Prod.fst) (v.map Prod.fst) i j h h'
    | four' u v i j h h' c => simpa [Function.onFun] using Move.four' (C := C) (u.map Prod.fst) (v.map Prod.fst) i j h h') _ _ h

end Lusztig

end QuantumWeight.PBWCrystal
