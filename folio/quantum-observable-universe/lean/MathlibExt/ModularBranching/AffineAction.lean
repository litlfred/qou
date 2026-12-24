import MathlibExt.ModularBranching.Weights

/-!
# Actions of the affine Hecke algebra of type A, and generation by one more strand

`IsAffine q n T x` says that `T 0, …, T (n - 2)` and `x 0, …, x (n - 1)` satisfy the relations of
the affine Hecke algebra in its additive form: `X i = 1 + (q - 1) x i` is the usual lattice
generator, and `q = 1` gives the degenerate affine Hecke algebra. For a submodule `V` that is stable
under the operators on the first `h` strands, `ext lo h V` is generated from `V` by the braid moves
of the strand `h` over the strands `lo, …, h - 1`. It is stable for `h + 1` strands
(`T_mem_ext`, `x_mem_ext`), and its multiplicities are bounded by inserting the letter of strand `h`
at the places `lo, …, h` of the words of `V` (`chS_ext_le`).

-- Ref: [kleshchev2005linear] A. Kleshchev, Linear and Projective Representations of Symmetric
-- Groups, Cambridge Tracts in Mathematics 163, §3.5; [grojnowski-vazirani2001]
-/

set_option autoImplicit false

namespace ModularBranching

open Module

section ring

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The relations of the affine Hecke algebra on `n` strands, in additive form. -/
structure IsAffine (q : R) (n : ℕ) (T x : ℕ → End R M) : Prop where
  quad : ∀ j, j + 1 < n → ∀ v, T j (T j v) = (q - 1) • T j v + q • v
  braid : ∀ j, j + 2 < n → ∀ v, T j (T (j + 1) (T j v)) = T (j + 1) (T j (T (j + 1) v))
  far : ∀ i j, i + 1 < j → j + 1 < n → ∀ v, T i (T j v) = T j (T i v)
  xx : ∀ i < n, ∀ j < n, ∀ v, x i (x j v) = x j (x i v)
  Tx_far : ∀ j l, j + 1 < n → l < n → l ≠ j → l ≠ j + 1 → ∀ v, T j (x l v) = x l (T j v)
  Tx : ∀ j, j + 1 < n → ∀ v, T j (x j v) = x (j + 1) (T j v) - (v + (q - 1) • x (j + 1) v)
  Tx' : ∀ j, j + 1 < n → ∀ v, T j (x (j + 1) v) = x j (T j v) + (v + (q - 1) • x (j + 1) v)

/-- The operator `T (h - d) ⋯ T (h - 1)`. -/
def mv (T : ℕ → End R M) (h : ℕ) : ℕ → End R M
  | 0 => 1
  | d + 1 => T (h - (d + 1)) * mv T h d

theorem mv_succ (T : ℕ → End R M) (h d : ℕ) : mv T (h + 1) (d + 1) = mv T h d * T h := by
  induction d with
  | zero => simp [mv]
  | succ d ih =>
    rw [mv, ih, mv, mul_assoc, Nat.add_sub_add_right]

/-- The strand that `mv T h d` carries to place `l`. -/
def sh (h d l : ℕ) : ℕ := if l < h - d then l else if l = h - d then h else if l ≤ h
    then l - 1 else l

/-- The inverse of `sh`. -/
def shi (h d l : ℕ) : ℕ := if l < h - d then l else if l < h then l + 1 else if l = h
    then h - d else l

theorem sh_shi {h d l : ℕ} : sh h d (shi h d l) = l := by
  unfold sh shi; split_ifs <;> omega

theorem shi_sh {h d l : ℕ} : shi h d (sh h d l) = l := by
  unfold sh shi; split_ifs <;> omega

theorem sh_lt {h d l n : ℕ} (hh : h < n) (hl : l < n) : sh h d l < n := by
  unfold sh; split_ifs <;> omega

theorem shi_lt {h d l n : ℕ} (hh : h < n) (hl : l < n) : shi h d l < n := by
  unfold shi; split_ifs <;> omega

/-- The span of `mv T h e V` for `e < d`. -/
def fil (T : ℕ → End R M) (h : ℕ) (V : Submodule R M) : ℕ → Submodule R M
  | 0 => ⊥
  | d + 1 => fil T h V d ⊔ V.map (mv T h d)

/-- The span of `T (h - d) ⋯ T (h - 1) V` for `d ≤ h - lo`. -/
def ext (T : ℕ → End R M) (lo h : ℕ) (V : Submodule R M) : Submodule R M := fil T h V (h - lo + 1)

theorem mv_mem_fil {T : ℕ → End R M} {h : ℕ} {V : Submodule R M} {d e : ℕ} (hd : d < e) {v : M}
    (hv : v ∈ V) : mv T h d v ∈ fil T h V e := by
  induction e with
  | zero => omega
  | succ e ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.1 hd with h1 | rfl
    · exact Submodule.mem_sup_left (ih h1)
    · exact Submodule.mem_sup_right (Submodule.mem_map_of_mem hv)

theorem fil_le {T : ℕ → End R M} {h : ℕ} {V U : Submodule R M} {e : ℕ}
    (H : ∀ d < e, ∀ v ∈ V, mv T h d v ∈ U) : fil T h V e ≤ U := by
  induction e with
  | zero => exact bot_le
  | succ e ih =>
    refine sup_le (ih fun d hd => H d (hd.trans e.lt_succ_self)) ?_
    rintro _ ⟨v, hv, rfl⟩
    exact H e e.lt_succ_self v hv

theorem fil_mono (T : ℕ → End R M) (h : ℕ) (V : Submodule R M) {d e : ℕ} (hd : d ≤ e) :
    fil T h V d ≤ fil T h V e := fil_le fun _ hc _ hv => mv_mem_fil (hc.trans_le hd) hv

theorem mv_mem_ext {T : ℕ → End R M} {lo h : ℕ} {V : Submodule R M} {d : ℕ} (hd : d ≤ h - lo)
    {v : M} (hv : v ∈ V) : mv T h d v ∈ ext T lo h V := mv_mem_fil (Nat.lt_succ_of_le hd) hv

theorem le_ext (T : ℕ → End R M) (lo h : ℕ) (V : Submodule R M) : V ≤ ext T lo h V :=
  fun _ hv => mv_mem_ext (T := T) (Nat.zero_le _) hv

theorem ext_le {T : ℕ → End R M} {lo h : ℕ} {V U : Submodule R M}
    (H : ∀ d ≤ h - lo, ∀ v ∈ V, mv T h d v ∈ U) : ext T lo h V ≤ U :=
  fil_le fun d hd => H d (Nat.le_of_lt_succ hd)

variable {q : R} {n : ℕ} {T x : ℕ → End R M}

namespace IsAffine

theorem mono (H : IsAffine q n T x) {m : ℕ} (hm : m ≤ n) : IsAffine q m T x where
  quad j hj := H.quad j (by omega)
  braid j hj := H.braid j (by omega)
  far i j hi hj := H.far i j hi (by omega)
  xx i hi j hj := H.xx i (by omega) j (by omega)
  Tx_far j l hj hl := H.Tx_far j l (by omega) (by omega)
  Tx j hj := H.Tx j (by omega)
  Tx' j hj := H.Tx' j (by omega)

theorem T_mv_low (H : IsAffine q n T x) {h : ℕ} (hh : h < n) {j d : ℕ} (hd : d ≤ h)
    (hj : j + 1 < h - d ∨ d = 0) (v : M) : T j (mv T h d v) = mv T h d (T j v) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [mv, Module.End.mul_apply, Module.End.mul_apply,
      H.far j (h - (d + 1)) (by omega) (by omega), ih (by omega) (Or.inl (by omega))]

theorem T_mv_high (H : IsAffine q n T x) {h : ℕ} (hh : h < n) {j d : ℕ} (hd : d ≤ h)
    (hj : h - d ≤ j) (hj' : j + 1 < h) (v : M) :
    T (j + 1) (mv T h d v) = mv T h d (T j v) := by
  induction d with
  | zero => omega
  | succ d ih =>
    rcases Nat.eq_or_lt_of_le hj with h1 | h1
    · obtain ⟨c, rfl⟩ : ∃ c, d = c + 1 := ⟨d - 1, by omega⟩
      have e1 : h - (c + 1) = j + 1 := by omega
      rw [mv, mv, h1, e1]
      simp only [Module.End.mul_apply]
      rw [← H.braid j (by omega), H.T_mv_low hh (by omega) (by omega)]
    · rw [mv, Module.End.mul_apply, Module.End.mul_apply, ← ih (by omega) (by omega),
        H.far (h - (d + 1)) (j + 1) (by omega) (by omega)]

theorem x_mv_out (H : IsAffine q n T x) {h : ℕ} (hh : h < n) {l d : ℕ} (hd : d ≤ h)
    (hl : l < n) (hl' : h < l ∨ l < h - d) (v : M) : x l (mv T h d v) = mv T h d (x l v) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [mv, Module.End.mul_apply, Module.End.mul_apply,
      ← H.Tx_far (h - (d + 1)) l (by omega) hl (by omega) (by omega), ih (by omega) (by omega)]

section stable

variable (H : IsAffine q n T x) {lo h : ℕ} (hh : h < n) {V : Submodule R M}
  (hT : ∀ j, lo ≤ j → j + 1 < h → ∀ v ∈ V, T j v ∈ V)

include H hh hT in
theorem T_mem_fil {d : ℕ} (hd : lo + d < h) : ∀ v ∈ fil T h V (d + 1),
    T (h - (d + 1)) v ∈ fil T h V (d + 2) := by
  intro v hv
  rw [fil] at hv
  obtain ⟨a, ha, _, ⟨b, hb, rfl⟩, rfl⟩ := Submodule.mem_sup.1 hv
  rw [map_add]
  refine Submodule.add_mem _ ?_ (mv_mem_fil (d := d + 1) (by omega) hb)
  refine fil_mono T h V (show d + 1 ≤ d + 2 by omega) ?_
  have : fil T h V d ≤ (fil T h V (d + 1)).comap (T (h - (d + 1))) := fil_le fun e he u hu => by
    show T _ (mv T h e u) ∈ fil T h V (d + 1)
    rw [H.T_mv_low hh (by omega) (by omega)]
    exact mv_mem_fil (by omega) (hT _ (by omega) (by omega) u hu)
  exact this ha

include H hh hT in
theorem x_mv (hx : ∀ l < n, ∀ v ∈ V, x l v ∈ V) {d : ℕ} (hd : lo + d ≤ h) :
    (∀ l < n, ∀ v ∈ fil T h V d, x l v ∈ fil T h V d) ∧
    ∀ l < n, ∀ v ∈ V, x l (mv T h d v) - mv T h d (x (sh h d l) v) ∈ fil T h V d := by
  induction d with
  | zero =>
    refine ⟨fun l _ v hv => ?_, fun l _ v _ => ?_⟩
    · rw [(Submodule.mem_bot R).1 hv, map_zero]; exact Submodule.zero_mem _
    · have : sh h 0 l = l := by unfold sh; split_ifs <;> omega
      simp [mv, this]
  | succ d ih =>
    obtain ⟨i1, i2⟩ := ih (by omega)
    have a1 : ∀ l < n, ∀ v ∈ fil T h V (d + 1), x l v ∈ fil T h V (d + 1) := by
      intro l hl v hv
      obtain ⟨a, ha, _, ⟨b, hb, rfl⟩, rfl⟩ := Submodule.mem_sup.1 hv
      rw [map_add]
      refine Submodule.add_mem _ (fil_mono T h V d.le_succ (i1 l hl a ha)) ?_
      rw [← sub_add_cancel (x l (mv T h d b)) (mv T h d (x (sh h d l) b))]
      exact Submodule.add_mem _ (fil_mono T h V d.le_succ (i2 l hl b hb))
        (mv_mem_fil d.lt_succ_self (hx _ (sh_lt hh hl) b hb))
    refine ⟨a1, fun l hl v hv => ?_⟩
    set j := h - (d + 1) with hj
    have hu : mv T h d v ∈ fil T h V (d + 1) := mv_mem_fil d.lt_succ_self hv
    have hTF : ∀ a ∈ fil T h V d, T j a ∈ fil T h V (d + 1) := by
      intro a ha
      have : fil T h V d ≤ (fil T h V (d + 1)).comap (T j) := fil_le fun e he u hu => by
        show T _ (mv T h e u) ∈ fil T h V (d + 1)
        rw [H.T_mv_low hh (by omega) (by omega)]
        exact mv_mem_fil (by omega) (hT _ (by omega) (by omega) u hu)
      exact this ha
    rw [mv, Module.End.mul_apply, Module.End.mul_apply, ← hj]
    by_cases h1 : l = j
    · have e1 : sh h (d + 1) l = h := by unfold sh; split_ifs <;> omega
      have e2 : sh h d (j + 1) = h := by unfold sh; split_ifs <;> omega
      have := hTF _ (i2 (j + 1) (by omega) v hv)
      rw [e2, map_sub, H.Tx' j (by omega)] at this
      rw [e1, h1]
      have h2 := Submodule.sub_mem _ this (Submodule.add_mem _ hu
        (Submodule.smul_mem _ (q - 1) (a1 (j + 1) (by omega) _ hu)))
      convert h2 using 1
      abel
    by_cases h2 : l = j + 1
    · have e1 : sh h (d + 1) l = j := by unfold sh; split_ifs <;> omega
      have e2 : sh h d j = j := by unfold sh; split_ifs <;> omega
      have := hTF _ (i2 j (by omega) v hv)
      rw [e2, map_sub, H.Tx j (by omega)] at this
      rw [e1, h2]
      have h2 := Submodule.add_mem _ this (Submodule.add_mem _ hu
        (Submodule.smul_mem _ (q - 1) (a1 (j + 1) (by omega) _ hu)))
      convert h2 using 1
      abel
    · have e1 : sh h (d + 1) l = sh h d l := by unfold sh; split_ifs <;> omega
      have := hTF _ (i2 l hl v hv)
      rwa [map_sub, H.Tx_far j l (by omega) hl h1 h2, ← e1] at this

include H hh hT in
/-- `ext lo h V` is stable under the operators `T lo, …, T (h - 1)`. -/
theorem T_mem_ext {j : ℕ} (hj : lo ≤ j) (hj' : j < h) :
    ∀ v ∈ ext T lo h V, T j v ∈ ext T lo h V := by
  have : ext T lo h V ≤ (ext T lo h V).comap (T j) := ext_le fun d hd u hu => by
    show T j (mv T h d u) ∈ ext T lo h V
    rcases Nat.lt_or_ge j (h - d) with h1 | h1
    · by_cases h2 : j + 1 < h - d
      · rw [H.T_mv_low hh (by omega) (Or.inl h2)]
        exact mv_mem_ext hd (hT j hj (by omega) u hu)
      · have : T j (mv T h d u) = mv T h (d + 1) u := by
          rw [mv, Module.End.mul_apply]; congr 2; omega
        rw [this]; exact mv_mem_ext (by omega) hu
    · by_cases h2 : j = h - d
      · obtain ⟨c, rfl⟩ : ∃ c, d = c + 1 := ⟨d - 1, by omega⟩
        rw [mv, Module.End.mul_apply, h2, H.quad _ (by omega)]
        exact Submodule.add_mem _ (Submodule.smul_mem _ _ (mv_mem_ext (T := T) hd hu))
          (Submodule.smul_mem _ _ (mv_mem_ext (by omega) hu))
      · obtain ⟨c, rfl⟩ : ∃ c, j = c + 1 := ⟨j - 1, by omega⟩
        rw [H.T_mv_high hh (by omega) (by omega) (by omega)]
        exact mv_mem_ext hd (hT c (by omega) (by omega) u hu)
  exact this

include H hh hT in
/-- `ext lo h V` is stable under all `x l`. -/
theorem x_mem_ext (hlo : lo ≤ h) (hx : ∀ l < n, ∀ v ∈ V, x l v ∈ V) :
    ∀ l < n, ∀ v ∈ ext T lo h V, x l v ∈ ext T lo h V := by
  obtain ⟨i1, i2⟩ := H.x_mv hh hT hx (d := h - lo) (by omega)
  intro l hl v hv
  obtain ⟨a, ha, _, ⟨b, hb, rfl⟩, rfl⟩ := Submodule.mem_sup.1 hv
  rw [map_add]
  refine Submodule.add_mem _ (Submodule.mem_sup_left (i1 l hl a ha)) ?_
  rw [← sub_add_cancel (x l (mv T h (h - lo) b)) (mv T h (h - lo) (x (sh h (h - lo) l) b))]
  exact Submodule.add_mem _ (Submodule.mem_sup_left (i2 l hl b hb))
    (mv_mem_ext le_rfl (hx _ (sh_lt hh hl) b hb))

end stable

end IsAffine

end ring

section length

variable {R M : Type*} [CommRing R] [DecidableEq R] [AddCommGroup M] [Module R M]
  [IsNoetherian R M] [IsArtinian R M] {S : Finset R} [Separated S] {N : ℕ} {q : R} {n : ℕ}
      {T x : ℕ → End R M}

/-- The multiplicities of `ext lo h V` are bounded by those of `V`, with the letter of the strand
`h` inserted at one of the places `lo, …, h`. -/
theorem IsAffine.chS_ext_le (H : IsAffine q n T x) (hS : ∀ l < n, Polynomial.aeval (x l)
    (ann S N) = 0)
    {lo h : ℕ} (hh : h < n) (hlo : lo ≤ h) {V : Submodule R M}
    (hT : ∀ j, lo ≤ j → j + 1 < h → ∀ v ∈ V, T j v ∈ V) (hx : ∀ l < n, ∀ v ∈ V, x l v ∈ V)
    (w : ℕ → R) : chS S N x n w (ext T lo h V) ≤
      ∑ d ∈ Finset.range (h - lo + 1), chS S N x n (fun l => w (shi h d l)) V := by
  have hG : Good S N x n := ⟨fun i hi j hj => LinearMap.ext (H.xx i hi j hj), hS⟩
  have key : ∀ e, e ≤ h - lo + 1 → chS S N x n w (fil T h V e) ≤
      ∑ d ∈ Finset.range e, chS S N x n (fun l => w (shi h d l)) V := by
    intro e
    induction e with
    | zero => intro _; simp [chS, fil, len_bot]
    | succ e ih =>
      intro he
      obtain ⟨i1, i2⟩ := H.x_mv hh hT hx (d := e) (by omega)
      rw [Finset.sum_range_succ, fil]
      refine (chS_sup_map_le hG i1 (fun l hl => hx _ (sh_lt hh hl)) i2 w).trans
        (Nat.add_le_add (ih (by omega)) (le_of_eq ?_))
      rw [chS, chS, pr_perm hG (fun l hl => sh_lt hh hl) (fun l hl => shi_lt hh hl)
        (fun l _ => sh_shi) w fun l _ => shi_sh]
  exact key _ le_rfl

end length

end ModularBranching
