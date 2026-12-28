import MathlibExt.PBWCrystal.RankTwo

/-!
# A braid move inside a longer reduced word

The last sentence of Lemmas 2.16 and 2.17 of Salisbury–Schultze–Tingley: when a reduced word is changed by a braid move,
the Lusztig data change by the rank-two rules at the affected roots, and nothing else changes.

`BraidData C q A` is an algebra `A` with elements `F_i` that satisfy the quantum Serre relations and algebra maps `T_i`
that satisfy the braid relations and Lusztig's formulas for `T_i(F_j)`. The PBW monomial of a word `(i₁, …, i_r)`
with data `(n₁, …, n_r)` is `F_{i₁}^{(n₁)} T_{i₁}(F_{i₂}^{(n₂)} T_{i₂}(⋯))` (`pbw`), and `Lw S w` is the `S`-span
of all monomials of the word `w`.

**Theorem** (`BraidData.move_A1`, `move_A2`, `move_B2`). Let the word `w'` come from `w` by a braid move. Then
`Lw S w' = Lw S w`, and a monomial of `w` is congruent modulo `q Lw S w` to the monomial of `w'` with the data changed by the
rank-two rule at the affected letters. In `move_A2_of` and `move_B2_of` the coefficients may lie in any subring in which the two PBW bases
of the rank-two algebra are comparable.

*Proof.* Write `w = u ++ m ++ v`, with `m` the letters that move, and let `τ` be the product of the `T_i` over `m`; it is
the same for both sides by the braid relation. The monomial is `P_u(φ(b) τ(y))`, where `y` is the monomial of `v`, `φ` is
the map from the rank-two algebra, `b` is a rank-two PBW monomial, and `P_u` is linear. So one linear map carries
the rank-two theorem to the statement. ∎

-- Ref: Lusztig, *Introduction to quantum groups*, 37.1.3, 39.2, 40.2
-/

namespace QuantumWeight.PBWCrystal

open UqMinus UqSl2Mod Submodule

section Words

variable {I K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- `F_{i₁}^{(n₁)} T_{i₁}(F_{i₂}^{(n₂)} T_{i₂}(⋯))`, for the data `(i₁, n₁), (i₂, n₂), …`. -/
noncomputable def pbw (Q : I → Kˣ) (F : I → A) (T : I → A →ₐ[K] A) : List (I × ℕ) → A
  | [] => 1
  | (i, n) :: l => dp (Q i) (F i) n * T i (pbw Q F T l)

/-- The linear map `x ↦ F_{i₁}^{(n₁)} T_{i₁}(⋯ F_{i_r}^{(n_r)} T_{i_r}(x))`. -/
noncomputable def pre (Q : I → Kˣ) (F : I → A) (T : I → A →ₐ[K] A) : List (I × ℕ) → A →ₗ[K] A
  | [] => LinearMap.id
  | (i, n) :: l => LinearMap.mulLeft K (dp (Q i) (F i) n) ∘ₗ (T i).toLinearMap ∘ₗ pre Q F T l

variable (Q : I → Kˣ) (F : I → A) (T : I → A →ₐ[K] A)

theorem pbw_append (u l : List (I × ℕ)) : pbw Q F T (u ++ l) = pre Q F T u (pbw Q F T l) := by
  induction u with
  | nil => rfl
  | cons p u ih => obtain ⟨i, n⟩ := p; simp [pbw, pre, ih]

/-- The `S`-span of the monomials of the word `w`. -/
def Lw (S : Subring K) (w : List I) : Submodule S A :=
  span S {x | ∃ l : List (I × ℕ), l.map Prod.fst = w ∧ pbw Q F T l = x}

variable {Q F T}

theorem pbw_mem (S : Subring K) (l : List (I × ℕ)) : pbw Q F T l ∈ Lw Q F T S (l.map Prod.fst) :=
  subset_span ⟨l, rfl, rfl⟩

/-- **A move in the middle of a word**, from a statement about the letters that move. -/
theorem move_of {S : Subring K} {q : Kˣ} {U ι : Type*} [Ring U] [Algebra K U] {B B' : ι → U} {M : ι → ι}
    (hL : latt S B' = latt S B) (hc : ∀ c, Cong q (latt S B) (B' (M c)) (B c))
    (φ : U →ₐ[K] A) (τ : A →ₐ[K] A) {m m' : List I} {d d' : ι → List (I × ℕ)}
    (hd : ∀ c v, pbw Q F T (d c ++ v) = φ (B c) * τ (pbw Q F T v))
    (hd' : ∀ c v, pbw Q F T (d' c ++ v) = φ (B' c) * τ (pbw Q F T v))
    (hm : ∀ c, (d c).map Prod.fst = m) (hm' : ∀ c, (d' c).map Prod.fst = m')
    (hs : ∀ l : List (I × ℕ), l.map Prod.fst = m → ∃ c, d c = l)
    (hs' : ∀ l : List (I × ℕ), l.map Prod.fst = m' → ∃ c, d' c = l) (u v : List I) :
    Lw Q F T S (u ++ m' ++ v) = Lw Q F T S (u ++ m ++ v) ∧
      ∀ a b : List (I × ℕ), a.map Prod.fst = u → b.map Prod.fst = v → ∀ c,
        Cong q (Lw Q F T S (u ++ m ++ v)) (pbw Q F T (a ++ d' (M c) ++ b)) (pbw Q F T (a ++ d c ++ b)) := by
  let R : List (I × ℕ) → List (I × ℕ) → U →ₗ[K] A := fun a b =>
    pre Q F T a ∘ₗ LinearMap.mulRight K (τ (pbw Q F T b)) ∘ₗ φ.toLinearMap
  have hR : ∀ a b c, R a b (B c) = pbw Q F T (a ++ d c ++ b) := by
    intro a b c; rw [List.append_assoc, pbw_append, hd]; rfl
  have hR' : ∀ a b c, R a b (B' c) = pbw Q F T (a ++ d' c ++ b) := by
    intro a b c; rw [List.append_assoc, pbw_append, hd']; rfl
  have h1 : ∀ a b : List (I × ℕ), a.map Prod.fst = u → b.map Prod.fst = v → ∀ x ∈ latt S B,
      R a b x ∈ Lw Q F T S (u ++ m ++ v) := by
    intro a b ha hb x hx
    refine map_span (R a b) ?_ x hx
    rintro _ ⟨c, rfl⟩
    rw [hR]; exact subset_span ⟨_, by simp [ha, hb, hm], rfl⟩
  have h1' : ∀ a b : List (I × ℕ), a.map Prod.fst = u → b.map Prod.fst = v → ∀ x ∈ latt S B',
      R a b x ∈ Lw Q F T S (u ++ m' ++ v) := by
    intro a b ha hb x hx
    refine map_span (R a b) ?_ x hx
    rintro _ ⟨c, rfl⟩
    rw [hR']; exact subset_span ⟨_, by simp [ha, hb, hm'], rfl⟩
  have split : ∀ (n : List I) (l : List (I × ℕ)), l.map Prod.fst = u ++ n ++ v →
      ∃ a k b : List (I × ℕ), l = a ++ k ++ b ∧ a.map Prod.fst = u ∧ k.map Prod.fst = n ∧
        b.map Prod.fst = v := by
    intro n l hl
    obtain ⟨x, b, rfl, hx, hb⟩ := List.map_eq_append_iff.1 hl
    obtain ⟨a, k, rfl, ha, hk⟩ := List.map_eq_append_iff.1 hx
    exact ⟨a, k, b, rfl, ha, hk, hb⟩
  refine ⟨le_antisymm (span_le.2 ?_) (span_le.2 ?_), fun a b ha hb c => ?_⟩
  · rintro _ ⟨l, hl, rfl⟩
    obtain ⟨a, k, b, rfl, ha, hk, hb⟩ := split m' l hl
    obtain ⟨c, rfl⟩ := hs' k hk
    rw [← hR']
    exact h1 a b ha hb _ (hL ▸ B_mem_latt S B' c)
  · rintro _ ⟨l, hl, rfl⟩
    obtain ⟨a, k, b, rfl, ha, hk, hb⟩ := split m l hl
    obtain ⟨c, rfl⟩ := hs k hk
    rw [← hR]
    exact h1' a b ha hb _ (hL ▸ B_mem_latt S B c)
  · rw [← hR, ← hR']
    exact (hc c).map (R a b) (h1 a b ha hb)

end Words

variable {I : Type*} {K : Type*} [CommRing K]

/-- Elements `F_i` with the quantum Serre relations and algebra maps `T_i` with the braid relations and Lusztig's
formulas for the root vectors of rank two. -/
structure BraidData (C : SymmCartan I) (q : Kˣ) (A : Type*) [Ring A] [Algebra K A] where
  /-- `F_i`. -/
  F : I → A
  /-- `T_i`. -/
  T : I → A →ₐ[K] A
  serre : ∀ i j, i ≠ j → serreElt C q i j (F i) (F j) = 0
  braid_two : ∀ i j, C.A i j = 0 → (T i).comp (T j) = (T j).comp (T i)
  T_F_zero : ∀ i j, C.A i j = 0 → T i (F j) = F j
  braid_three : ∀ i j, C.A i j = -1 → C.A j i = -1 →
    (T i).comp ((T j).comp (T i)) = (T j).comp ((T i).comp (T j))
  T_F_one : ∀ i j, C.A i j = -1 → T i (F j) = F j * F i - ((q ^ C.d i : Kˣ) : K) • (F i * F j)
  TT_F : ∀ i j, C.A i j = -1 → C.A j i = -1 → T i (T j (F i)) = F j
  braid_four : ∀ i j, C.A i j = -1 → C.A j i = -2 →
    (T i).comp ((T j).comp ((T i).comp (T j))) = (T j).comp ((T i).comp ((T j).comp (T i)))
  T_F_two : ∀ i j, C.A i j = -1 → C.A j i = -2 → T j (F i) =
    F i * dp (q ^ C.d j) (F j) 2 - ((q ^ C.d j : Kˣ) : K) • (F j * F i * F j)
      + ((q ^ C.d j : Kˣ) : K) ^ 2 • (dp (q ^ C.d j) (F j) 2 * F i)
  TT_F_long : ∀ i j, C.A i j = -1 → C.A j i = -2 → T i (T j (F i)) =
    dp (q ^ C.d j) (F j) 2 * F i - ((q ^ C.d j : Kˣ) : K) • (F j * F i * F j)
      + ((q ^ C.d j : Kˣ) : K) ^ 2 • (F i * dp (q ^ C.d j) (F j) 2)
  TT_F_short : ∀ i j, C.A i j = -1 → C.A j i = -2 → T j (T i (F j)) =
    F i * F j - ((q ^ C.d j : Kˣ) : K) ^ 2 • (F j * F i)
  TTT_F_long : ∀ i j, C.A i j = -1 → C.A j i = -2 → T j (T i (T j (F i))) = F i
  TTT_F_short : ∀ i j, C.A i j = -1 → C.A j i = -2 → T i (T j (T i (F j))) = F j

/-- `AtZero` for a power of `q`. -/
theorem AtZero.pow {S : Subring K} {q : Kˣ} (hS : AtZero S q) {n : ℕ} (hn : 0 < n) : AtZero S (q ^ n) where
  mem := by simpa using hS.pow_mem n
  inv a ha := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    obtain ⟨b, hb, h⟩ := hS.inv ((q : K) ^ m * a) (S.mul_mem (hS.pow_mem m) ha)
    have e : ((q ^ (m + 1) : Kˣ) : K) * a = (q : K) * ((q : K) ^ m * a) := by push_cast; ring
    exact ⟨b, hb, by rw [Nat.succ_eq_add_one, e]; exact h⟩

/-- Congruence modulo a power of `q` implies congruence modulo `q`. -/
theorem Cong.of_pow {S : Subring K} {q : Kˣ} (hS : AtZero S q) {n : ℕ} (hn : 0 < n) {U : Type*} [AddCommGroup U]
    [Module K U] {L : Submodule S U} {x y : U} (h : Cong (q ^ n) L x y) : Cong q L x y := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  obtain ⟨z, hz, rfl⟩ := h
  refine ⟨(q : K) ^ m • z, smul_mem' L (hS.pow_mem m) hz, ?_⟩
  rw [smul_smul, ← pow_succ', Units.val_pow_eq_pow_val]

/-- What the rank-two theorem says about the two PBW bases alone. -/
theorem IsCrystalPair.compare {J : Type*} {U ι : Type*} [AddCommGroup U] [Module K U] {S : Subring K} {q : Kˣ}
    {ft : J → U →ₗ[K] U} {x₀ : U} {B B' : ι → U} {M : ι → ι} (h : IsCrystalPair S q ft x₀ B B' M) :
    latt S B' = latt S B ∧ ∀ c, Cong q (latt S B) (B' (M c)) (B c) := by
  have h1 := fun c => h.transport LinearMap.id c
  exact ⟨h.latt_eq'.trans h.latt_eq.symm, fun c => (h1 c).2⟩

namespace BraidData

variable [Nontrivial K] {C : SymmCartan I} {q : Kˣ} {A : Type*} [Ring A] [Algebra K A] (D : BraidData C q A)

/-- The PBW monomial with data `l`. -/
noncomputable abbrev mon (l : List (I × ℕ)) : A := pbw (fun i => q ^ C.d i) D.F D.T l
/-- The `S`-span of the PBW monomials of the word `w`. -/
abbrev lat (S : Subring K) (w : List I) : Submodule S A := Lw (fun i => q ^ C.d i) D.F D.T S w

variable {S : Subring K} (hS : AtZero S q)

omit [Nontrivial K] in
/-- **Two commuting letters**: the data are exchanged with the letters. -/
theorem move_A1 {i j : I} (hij : i ≠ j) (h : C.A i j = 0) (h' : C.A j i = 0) (u v : List I) :
    D.lat S (u ++ [j, i] ++ v) = D.lat S (u ++ [i, j] ++ v) ∧
      ∀ a b : List (I × ℕ), a.map Prod.fst = u → b.map Prod.fst = v → ∀ c₁ c₂ : ℕ,
        Cong q (D.lat S (u ++ [i, j] ++ v)) (D.mon (a ++ [(j, c₂), (i, c₁)] ++ b))
          (D.mon (a ++ [(i, c₁), (j, c₂)] ++ b)) := by
  have hc : Commute (D.F i) (D.F j) := by
    have h1 := D.serre i j hij
    have hl : C.serreLen i j = 1 := by simp [SymmCartan.serreLen, h]
    rw [serreElt, hl] at h1
    simp only [QuantumWeight.serre, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, qBinom] at h1
    exact sub_eq_zero.1 (by simpa [sub_eq_add_neg] using h1)
  let B : ℕ × ℕ → A := fun c => dp (q ^ C.d i) (D.F i) c.1 * dp (q ^ C.d j) (D.F j) c.2
  have key := move_of (Q := fun i => q ^ C.d i) (F := D.F) (T := D.T) (S := S) (q := q) (B := B) (B' := B)
    (M := id) rfl (fun c => Cong.refl _ _) (AlgHom.id K A) ((D.T i).comp (D.T j)) (m := [i, j]) (m' := [j, i])
    (d := fun c => [(i, c.1), (j, c.2)]) (d' := fun c => [(j, c.2), (i, c.1)])
    (fun c v => by simp [pbw, B, dp_map, D.T_F_zero i j h, mul_assoc])
    (fun c v => by
      have h2 : B c = dp (q ^ C.d j) (D.F j) c.2 * dp (q ^ C.d i) (D.F i) c.1 :=
        ((((hc.pow_left c.1).pow_right c.2).smul_left _).smul_right _).eq
      rw [h2, D.braid_two i j h]
      simp [pbw, dp_map, D.T_F_zero j i h', mul_assoc])
    (fun _ => rfl) (fun _ => rfl)
    (fun l hl => by
      match l, hl with
      | [(a, m), (b, n)], hl => simp at hl; obtain ⟨rfl, rfl⟩ := hl; exact ⟨(m, n), rfl⟩)
    (fun l hl => by
      match l, hl with
      | [(a, m), (b, n)], hl => simp at hl; obtain ⟨rfl, rfl⟩ := hl; exact ⟨(n, m), rfl⟩) u v
  exact ⟨key.1, fun a b ha hb c₁ c₂ => key.2 a b ha hb (c₁, c₂)⟩

omit [Nontrivial K] in
/-- The move, from the comparison of the two PBW bases in rank two. -/
theorem move_A2_of {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) {S : Subring K}
    (c1 : latt S (A2.B' (q ^ C.d i)) = latt S (A2.B (q ^ C.d i)))
    (c2 : ∀ c, Cong q (latt S (A2.B (q ^ C.d i))) (A2.B' (q ^ C.d i) (A2.M c)) (A2.B (q ^ C.d i) c)) (u v : List I) :
    D.lat S (u ++ [j, i, j] ++ v) = D.lat S (u ++ [i, j, i] ++ v) ∧
      ∀ a b : List (I × ℕ), a.map Prod.fst = u → b.map Prod.fst = v → ∀ c : A2.Dat,
        Cong q (D.lat S (u ++ [i, j, i] ++ v))
          (D.mon (a ++ [(j, (A2.M c).2.2), (i, (A2.M c).2.1), (j, (A2.M c).1)] ++ b))
          (D.mon (a ++ [(i, c.1), (j, c.2.1), (i, c.2.2)] ++ b)) := by
  have hij : i ≠ j := by rintro rfl; rw [C.diag] at h; omega
  have hd : C.d j = C.d i := by have := C.symm i j; rw [h, h'] at this; omega
  set p : Kˣ := q ^ C.d i with hp
  have hs1 := D.serre i j hij
  have hs2 := D.serre j i hij.symm
  have hl : C.serreLen i j = 2 := by simp [SymmCartan.serreLen, h]
  have hl' : C.serreLen j i = 2 := by simp [SymmCartan.serreLen, h']
  rw [serreElt, hl] at hs1
  rw [serreElt, hl', hd] at hs2
  have hf : ∀ a b : Fin 2, a ≠ b →
      serreElt QuantumWeight.A2.cartan p a b (![D.F i, D.F j] a) (![D.F i, D.F j] b) = 0 := by
    intro a b hab
    have h1 : p ^ QuantumWeight.A2.cartan.d a = p := pow_one p
    rw [serreElt, QuantumWeight.A2.serreLen_cartan hab, h1]
    fin_cases a <;> fin_cases b
    · exact absurd rfl hab
    · exact hs1
    · exact hs2
    · exact absurd rfl hab
  let φ : A2.Uq p →ₐ[K] A := UqMinus.lift _ p ![D.F i, D.F j] hf
  have φ1 : φ (A2.x1 p) = D.F i := by simp [φ]
  have φ2 : φ (A2.x2 p) = D.F j := by simp [φ]
  have φ12 : φ (A2.x12 p) = D.T i (D.F j) := by rw [D.T_F_one i j h, A2.x12]; simp [φ1, φ2, hp]
  have φ21 : φ (A2.x21 p) = D.T j (D.F i) := by rw [D.T_F_one j i h', A2.x21]; simp [φ1, φ2, hd, hp]
  have key := move_of (Q := fun i => q ^ C.d i) (F := D.F) (T := D.T) c1
    c2 φ
    ((D.T i).comp ((D.T j).comp (D.T i))) (m := [i, j, i]) (m' := [j, i, j])
    (d := fun c => [(i, c.1), (j, c.2.1), (i, c.2.2)]) (d' := fun c => [(j, c.2.2), (i, c.2.1), (j, c.1)])
    (fun c v => by
      simp only [List.cons_append, List.nil_append, pbw, map_mul, dp_map, A2.B, φ1, φ2, φ12, hd, ← hp,
        D.TT_F i j h h', AlgHom.comp_apply, mul_assoc])
    (fun c v => by
      rw [D.braid_three i j h h']
      simp only [List.cons_append, List.nil_append, pbw, map_mul, dp_map, A2.B', φ1, φ2, φ21, hd, ← hp,
        D.TT_F j i h' h, AlgHom.comp_apply, mul_assoc])
    (fun _ => rfl) (fun _ => rfl)
    (fun l hl => by
      match l, hl with
      | [(a, m), (b, n), (c, r)], hl =>
        simp at hl; obtain ⟨rfl, rfl, rfl⟩ := hl; exact ⟨(m, n, r), rfl⟩)
    (fun l hl => by
      match l, hl with
      | [(a, m), (b, n), (c, r)], hl =>
        simp at hl; obtain ⟨rfl, rfl, rfl⟩ := hl; exact ⟨(r, n, m), rfl⟩) u v
  exact ⟨key.1, key.2⟩

omit [Nontrivial K] in
/-- The move, from the comparison of the two PBW bases in rank two. -/
theorem move_B2_of {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) {S : Subring K}
    (c1 : latt S (B2.B' (q ^ C.d j)) = latt S (B2.B (q ^ C.d j)))
    (c2 : ∀ c, Cong q (latt S (B2.B (q ^ C.d j))) (B2.B' (q ^ C.d j) (B2.M c)) (B2.B (q ^ C.d j) c)) (u v : List I) :
    D.lat S (u ++ [j, i, j, i] ++ v) = D.lat S (u ++ [i, j, i, j] ++ v) ∧
      ∀ a b : List (I × ℕ), a.map Prod.fst = u → b.map Prod.fst = v → ∀ c : B2.Dat,
        Cong q (D.lat S (u ++ [i, j, i, j] ++ v))
          (D.mon (a ++ [(j, (B2.M c).2.2.2), (i, (B2.M c).2.2.1), (j, (B2.M c).2.1), (i, (B2.M c).1)] ++ b))
          (D.mon (a ++ [(i, c.1), (j, c.2.1), (i, c.2.2.1), (j, c.2.2.2)] ++ b)) := by
  have hij : i ≠ j := by rintro rfl; rw [C.diag] at h; omega
  have hd : C.d i = C.d j * 2 := by have := C.symm i j; rw [h, h'] at this; omega
  set p : Kˣ := q ^ C.d j with hp
  have hp2 : q ^ C.d i = p ^ 2 := by rw [hd, pow_mul]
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
  let φ : B2.Uq p →ₐ[K] A := UqMinus.lift _ p ![D.F i, D.F j] hf
  have φ1 : φ (B2.x1 p) = D.F i := by simp [φ]
  have φ2 : φ (B2.x2 p) = D.F j := by simp [φ]
  have φ12 : φ (B2.x12 p) = D.T i (D.F j) := by rw [D.T_F_one i j h, B2.x12, hp2]; simp [φ1, φ2]
  have φ122 : φ (B2.x122 p) = D.T i (D.T j (D.F i)) := by
    rw [D.TT_F_long i j h h', B2.x122]; simp [φ1, φ2, dp_map, hp]
  have φ12' : φ (B2.x12' p) = D.T j (D.T i (D.F j)) := by
    rw [D.TT_F_short i j h h', B2.x12']; simp [φ1, φ2, hp]
  have φ122' : φ (B2.x122' p) = D.T j (D.F i) := by
    rw [D.T_F_two i j h h', B2.x122']; simp [φ1, φ2, dp_map, hp]
  have key := move_of (Q := fun i => q ^ C.d i) (F := D.F) (T := D.T) c1
    c2 φ
    ((D.T i).comp ((D.T j).comp ((D.T i).comp (D.T j)))) (m := [i, j, i, j]) (m' := [j, i, j, i])
    (d := fun c => [(i, c.1), (j, c.2.1), (i, c.2.2.1), (j, c.2.2.2)])
    (d' := fun c => [(j, c.2.2.2), (i, c.2.2.1), (j, c.2.1), (i, c.1)])
    (fun c v => by
      simp only [List.cons_append, List.nil_append, pbw, map_mul, dp_map, B2.B, φ1, φ2, φ12, φ122, hp2, ← hp,
        D.TTT_F_short i j h h', AlgHom.comp_apply, mul_assoc])
    (fun c v => by
      rw [D.braid_four i j h h']
      simp only [List.cons_append, List.nil_append, pbw, map_mul, dp_map, B2.B', φ1, φ2, φ12', φ122', hp2, ← hp,
        D.TTT_F_long i j h h', AlgHom.comp_apply, mul_assoc])
    (fun _ => rfl) (fun _ => rfl)
    (fun l hl => by
      match l, hl with
      | [(a, m), (b, n), (c, r), (e, s)], hl =>
        simp at hl; obtain ⟨rfl, rfl, rfl, rfl⟩ := hl; exact ⟨(m, n, r, s), rfl⟩)
    (fun l hl => by
      match l, hl with
      | [(a, m), (b, n), (c, r), (e, s)], hl =>
        simp at hl; obtain ⟨rfl, rfl, rfl, rfl⟩ := hl; exact ⟨(s, r, n, m), rfl⟩) u v
  exact ⟨key.1, key.2⟩

include hS

/-- **A 3-term move** `(i, j, i) → (j, i, j)`: the data change by the rule of `sl₃` (`A2.M`), read by roots. -/
theorem move_A2 {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) (u v : List I) :
    D.lat S (u ++ [j, i, j] ++ v) = D.lat S (u ++ [i, j, i] ++ v) ∧
      ∀ a b : List (I × ℕ), a.map Prod.fst = u → b.map Prod.fst = v → ∀ c : A2.Dat,
        Cong q (D.lat S (u ++ [i, j, i] ++ v))
          (D.mon (a ++ [(j, (A2.M c).2.2), (i, (A2.M c).2.1), (j, (A2.M c).1)] ++ b))
          (D.mon (a ++ [(i, c.1), (j, c.2.1), (i, c.2.2)] ++ b)) := by
  have hpS : AtZero S (q ^ C.d i) := hS.pow (C.d_pos i)
  have k := fun a => (A2.exists_kashiwaraOps (isUnit_qInt hpS) a).some
  obtain ⟨c1, c2⟩ := (A2.isCrystalPair hpS k).compare
  exact D.move_A2_of h h' c1 (fun c => (c2 c).of_pow hS (C.d_pos i)) u v

/-- **A 4-term move** `(i, j, i, j) → (j, i, j, i)`, with `α_i` long: the data change by the rule of `B₂` (`B2.M`), read by
roots. -/
theorem move_B2 {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) (u v : List I) :
    D.lat S (u ++ [j, i, j, i] ++ v) = D.lat S (u ++ [i, j, i, j] ++ v) ∧
      ∀ a b : List (I × ℕ), a.map Prod.fst = u → b.map Prod.fst = v → ∀ c : B2.Dat,
        Cong q (D.lat S (u ++ [i, j, i, j] ++ v))
          (D.mon (a ++ [(j, (B2.M c).2.2.2), (i, (B2.M c).2.2.1), (j, (B2.M c).2.1), (i, (B2.M c).1)] ++ b))
          (D.mon (a ++ [(i, c.1), (j, c.2.1), (i, c.2.2.1), (j, c.2.2.2)] ++ b)) := by
  have hpS : AtZero S (q ^ C.d j) := hS.pow (C.d_pos j)
  have k := fun a => (B2.exists_kashiwaraOps (isUnit_qInt hpS) (isUnit_qInt hpS.sq) a).some
  obtain ⟨c1, c2⟩ := (B2.isCrystalPair hpS k).compare
  exact D.move_B2_of h h' c1 (fun c => (c2 c).of_pow hS (C.d_pos j)) u v

end BraidData

end QuantumWeight.PBWCrystal
