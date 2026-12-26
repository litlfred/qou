import MathlibExt.ModularBranching.AffineAction
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# The top part of a module with one repeated letter

`Base` describes a submodule `L` for `m` strands on which `x l` is a scalar `c` for `l ≥ m`, and
whose words do not have the letter `c` at the last of the `m` places. From it two towers are built:
`tow m` adds strands with the braid moves on the strands `≥ m` only, `tow 0` with all of them.

* `tow_indep`, `tow_ker`: the moves are independent on the small tower, and the vectors on which
  the last `x` is the scalar `c` are those of the previous step.
* `chS_tow`: a word that ends with `c` at all places `≥ m` has `r!` times its multiplicity in `L`,
  in both towers.
* `eq_small`: the part of the large tower where all `x l - c`, `l ≥ m`, are nilpotent is the small
  tower.

-- Ref: [grojnowski-vazirani2001]; [kleshchev2005linear] A. Kleshchev, Linear and Projective
-- Representations of Symmetric Groups, Cambridge Tracts in Mathematics 163, §4.3, §5.1
-/

set_option autoImplicit false

namespace ModularBranching

open Module Finset

section ring

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

theorem mem_fil {T : ℕ → End R M} {h : ℕ} {V : Submodule R M} {e : ℕ} {v : M}
    (hv : v ∈ fil T h V e) :
    ∃ w : ℕ → M, (∀ d, w d ∈ V) ∧ v = ∑ d ∈ range e, mv T h d (w d) := by
  induction e generalizing v with
  | zero => exact ⟨0, fun _ => V.zero_mem, by simpa [fil] using hv⟩
  | succ e ih =>
    obtain ⟨a, ha, _, ⟨b, hb, rfl⟩, rfl⟩ := Submodule.mem_sup.1 hv
    obtain ⟨w, hw, rfl⟩ := ih ha
    refine ⟨Function.update w e b, fun d => ?_, ?_⟩
    · by_cases h1 : d = e
      · rw [h1, Function.update_self]; exact hb
      · rw [Function.update_of_ne h1]; exact hw d
    · rw [sum_range_succ, Function.update_self]
      congr 1
      exact sum_congr rfl fun d hd => by
        rw [Function.update_of_ne (Finset.mem_range.1 hd).ne]

/-- The tower over `L`: the strands `m, m + 1, …` are added one by one, with the braid moves on
the strands `lo, lo + 1, …`. -/
def tow (T : ℕ → End R M) (lo m : ℕ) (L : Submodule R M) : ℕ → Submodule R M
  | 0 => L
  | r + 1 => ext T lo (m + r) (tow T lo m L r)

theorem le_tow (T : ℕ → End R M) (lo m : ℕ) (L : Submodule R M) (r : ℕ) : L ≤ tow T lo m L r := by
  induction r with
  | zero => exact le_rfl
  | succ r ih => exact ih.trans (le_ext _ _ _ _)

theorem tow_le_tow (T : ℕ → End R M) {lo m : ℕ} (L : Submodule R M) (r : ℕ) :
    tow T lo m L r ≤ tow T 0 m L r := by
  induction r with
  | zero => exact le_rfl
  | succ r ih => exact ext_le fun d hd v hv => mv_mem_ext (by omega) (ih hv)

variable {q : R} {n : ℕ} {T x : ℕ → End R M}

/-- `L` is stable for the first `m` strands, and `x l` is the scalar `c` on it for `l ≥ m`. -/
structure Base (n : ℕ) (T x : ℕ → End R M) (c : R) (m : ℕ) (L : Submodule R M) : Prop where
  T_mem : ∀ j, j + 1 < m → ∀ v ∈ L, T j v ∈ L
  x_mem : ∀ l < n, ∀ v ∈ L, x l v ∈ L
  scalar : ∀ l, m ≤ l → l < n → ∀ v ∈ L, x l v = c • v

variable {c : R} {m : ℕ} {L : Submodule R M}

theorem Base.mv_mem {V : Submodule R M} {lo h : ℕ} (hT : ∀ j, lo ≤ j → j < h → ∀ v ∈ V, T j v ∈ V)
    {d : ℕ} (hd : lo + d ≤ h) {v : M} (hv : v ∈ V) : mv T h d v ∈ V := by
  induction d with
  | zero => exact hv
  | succ d ih => exact hT _ (by omega) (by omega) _ (ih (by omega))

variable (H : IsAffine q n T x) (B : Base n T x c m L)

include H B in
theorem tow_props {lo : ℕ} (hlo : lo = m ∨ lo = 0) {r : ℕ} (hr : m + r ≤ n) :
    (∀ j, lo ≤ j → j + 1 < m + r → ∀ v ∈ tow T lo m L r, T j v ∈ tow T lo m L r) ∧
    (∀ l < n, ∀ v ∈ tow T lo m L r, x l v ∈ tow T lo m L r) ∧
    ∀ l, m + r ≤ l → l < n → ∀ v ∈ tow T lo m L r, x l v = c • v := by
  induction r with
  | zero => exact ⟨fun j _ hj' => B.T_mem j (by omega), B.x_mem, fun l hl => B.scalar l (by omega)⟩
  | succ r ih =>
    obtain ⟨i1, i2, i3⟩ := ih (by omega)
    refine ⟨fun j hj hj' => H.T_mem_ext (by omega) i1 hj (by omega),
      H.x_mem_ext (by omega) i1 (by omega) i2, fun l hl hl' => ?_⟩
    have : tow T lo m L (r + 1) ≤ LinearMap.ker (x l - c • LinearMap.id) :=
      ext_le fun d hd v hv => by
        rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
          H.x_mv_out (by omega) (by omega) hl' (Or.inl (by omega)), i3 l (by omega) hl' v hv,
          map_smul, sub_self]
    intro v hv
    exact sub_eq_zero.1 (this hv)

include H B in
/-- The small tower is stable under the first `m` strands. -/
theorem tow_low {r : ℕ} (hr : m + r ≤ n) {j : ℕ} (hj : j + 1 < m) :
    ∀ v ∈ tow T m m L r, T j v ∈ tow T m m L r := by
  induction r with
  | zero => exact B.T_mem j hj
  | succ r ih =>
    have : tow T m m L (r + 1) ≤ (tow T m m L (r + 1)).comap (T j) := ext_le fun d hd v hv => by
      show T j (mv T (m + r) d v) ∈ tow T m m L (r + 1)
      rw [H.T_mv_low (by omega) (by omega) (Or.inl (by omega))]
      exact mv_mem_ext hd (ih (by omega) v hv)
    exact this

include H in
theorem x_mv_succ {h e : ℕ} (hh : h + 1 < n) (he : e ≤ h) {w : M}
    (hw : x (h + 1) w = c • w) : x (h + 1) (mv T (h + 1) (e + 1) w) - c • mv T (h + 1) (e + 1) w =
      mv T (h + 1) (e + 1) (x h w - c • w) + (1 + (q - 1) * c) • mv T h e w := by
  have h1 := H.Tx h hh w
  rw [hw] at h1
  rw [mv_succ]
  simp only [Module.End.mul_apply, map_sub, map_smul]
  rw [H.x_mv_out (by omega) he hh (Or.inl (by omega)), h1, map_sub, map_add, map_smul, map_smul]
  module

end ring

section unit

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  {q : R} {n : ℕ} {T x : ℕ → End R M} {c : R} {m : ℕ} {L : Submodule R M}

variable (H : IsAffine q n T x) (B : Base n T x c m L) (hu : IsUnit (1 + (q - 1) * c))
  (hnil : ∀ r, m + r + 1 ≤ n → ∃ p, ∀ v ∈ tow T m m L (r + 1),
    ((x (m + r) - algebraMap R (End R M) c) ^ p) v = 0)

include H B hu hnil in
theorem tow_indep_ker {r : ℕ} (hr : m + r < n) :
    (∀ w : ℕ → M, (∀ d, w d ∈ tow T m m L r) →
      ∑ d ∈ range (r + 1), mv T (m + r) d (w d) = 0 → ∀ d ≤ r, w d = 0) ∧
    ∀ v ∈ tow T m m L (r + 1), x (m + r) v = c • v → v ∈ tow T m m L r := by
  induction r with
  | zero =>
    refine ⟨fun w _ hw d hd => ?_, fun v hv _ => ?_⟩
    · obtain rfl := Nat.le_zero.1 hd
      simpa [mv] using hw
    · obtain ⟨w, hw, rfl⟩ := mem_fil hv
      simpa [mv] using hw 0
  | succ r ih =>
    obtain ⟨i1, i2⟩ := ih (by omega)
    obtain ⟨p1, p2, p3⟩ := tow_props H B (Or.inl rfl) (r := r + 1) (by omega)
    set V := tow T m m L (r + 1) with hV
    set h := m + r with hh
    have hh1 : m + (r + 1) = h + 1 := by omega
    rw [hh1] at p1 p3 ⊢
    -- the family obtained by applying `x (h + 1) - c`
    let nxt : (ℕ → M) → ℕ → M := fun w d => Nat.casesOn d
      ((1 + (q - 1) * c) • ∑ e ∈ range (r + 1), mv T h e (w (e + 1)))
      fun e => x h (w (e + 1)) - c • w (e + 1)
    have n1 : ∀ w : ℕ → M, (∀ d, w d ∈ V) → ∀ d, nxt w d ∈ V := by
      intro w hw d
      cases d with
      | zero =>
        refine V.smul_mem _ (V.sum_mem fun e he => ?_)
        exact Base.mv_mem (lo := m) (fun j hj hj' => p1 j hj (by omega))
          (by have := Finset.mem_range.1 he; omega) (hw _)
      | succ e => exact V.sub_mem (p2 h (by omega) _ (hw _)) (V.smul_mem _ (hw _))
    have n2 : ∀ w : ℕ → M, (∀ d, w d ∈ V) →
        x (h + 1) (∑ d ∈ range (r + 1 + 1), mv T (h + 1) d (w d)) -
          c • ∑ d ∈ range (r + 1 + 1), mv T (h + 1) d (w d) =
        ∑ d ∈ range (r + 1 + 1), mv T (h + 1) d (nxt w d) := by
      intro w hw
      rw [sum_range_succ', sum_range_succ' (fun d => mv T (h + 1) d (nxt w d))]
      have e0 : mv T (h + 1) 0 (nxt w 0) =
          (1 + (q - 1) * c) • ∑ e ∈ range (r + 1), mv T h e (w (e + 1)) := rfl
      have e1 : x (h + 1) (mv T (h + 1) 0 (w 0)) = c • mv T (h + 1) 0 (w 0) :=
        p3 (h + 1) le_rfl (by omega) _ (hw 0)
      rw [map_add, smul_add, e1, add_sub_add_right_eq_sub, map_sum, smul_sum, ← sum_sub_distrib,
        e0, smul_sum, ← sum_add_distrib]
      refine sum_congr rfl fun e he => ?_
      exact x_mv_succ H (by omega) (by have := Finset.mem_range.1 he; omega)
        (p3 (h + 1) le_rfl (by omega) _ (hw _))
    -- from the vanishing of the new family to the vanishing of the old one
    have n3 : ∀ w : ℕ → M, (∀ d, w d ∈ V) → (∀ d ≤ r + 1, nxt w d = 0) →
        ∀ e ≤ r, w (e + 1) = 0 := by
      intro w hw h0
      have a1 : ∀ e ≤ r, w (e + 1) ∈ tow T m m L r := fun e he =>
        i2 _ (hw _) (sub_eq_zero.1 (h0 (e + 1) (by omega)))
      have a2 := hu.smul_eq_zero.1 (h0 0 (by omega))
      let w' : ℕ → M := fun e => if e ≤ r then w (e + 1) else 0
      have a3 := i1 w' (fun e => by
        by_cases he : e ≤ r
        · simpa [w', he] using a1 e he
        · simp [w', he]) (by
        rw [← a2]
        exact sum_congr rfl fun e he => by
          rw [show w' e = w (e + 1) from if_pos (Nat.le_of_lt_succ (Finset.mem_range.1 he))])
      intro e he
      have := a3 e he
      rwa [show w' e = w (e + 1) from if_pos he] at this
    have n4 : ∀ w : ℕ → M, (∀ d, w d ∈ V) →
        ∑ d ∈ range (r + 1 + 1), mv T (h + 1) d (w d) = 0 → (∀ e ≤ r, w (e + 1) = 0) →
        ∀ d ≤ r + 1, w d = 0 := by
      intro w _ hs h0 d hd
      cases d with
      | zero =>
        rw [sum_range_succ', sum_eq_zero, zero_add] at hs
        · exact hs
        · intro e he
          rw [h0 e (Nat.le_of_lt_succ (Finset.mem_range.1 he)), map_zero]
      | succ e => exact h0 e (by omega)
    have n5 : ∀ p : ℕ, ∀ w : ℕ → M, (∀ d, w d ∈ V) →
        ∑ d ∈ range (r + 1 + 1), mv T (h + 1) d (w d) = 0 →
        (∀ e ≤ r, ((x h - algebraMap R (End R M) c) ^ p) (w (e + 1)) = 0) → ∀ d ≤ r + 1, w d = 0 :=
            by
      intro p
      induction p with
      | zero => intro w hw hs h0; exact n4 w hw hs h0
      | succ p ihp =>
        intro w hw hs h0
        refine n4 w hw hs (n3 w hw (ihp _ (n1 w hw) ?_ fun e he => ?_))
        · rw [← n2 w hw, hs]; simp
        · have := h0 e he
          rwa [pow_succ, Module.End.mul_apply] at this
    obtain ⟨p, hp⟩ := hnil r (by omega)
    have I : ∀ w : ℕ → M, (∀ d, w d ∈ V) →
        ∑ d ∈ range (r + 1 + 1), mv T (h + 1) d (w d) = 0 → ∀ d ≤ r + 1, w d = 0 :=
      fun w hw hs => n5 p w hw hs fun e _ => hp _ (hw _)
    refine ⟨I, fun v hv hvc => ?_⟩
    obtain ⟨w, hw, hvw⟩ := mem_fil hv
    have e1 : m + (r + 1) - m + 1 = r + 1 + 1 := by omega
    rw [e1, hh1] at hvw
    have a1 := n2 w hw
    rw [← hvw, hvc, sub_self] at a1
    have a2 := n3 w hw (I _ (n1 w hw) a1.symm)
    rw [hvw, sum_range_succ', sum_eq_zero, zero_add]
    · exact hw 0
    · intro e he
      rw [a2 e (Nat.le_of_lt_succ (Finset.mem_range.1 he)), map_zero]

end unit

section mult

variable {R M : Type*} [CommRing R] [DecidableEq R] [AddCommGroup M] [Module R M]
  [IsNoetherian R M] [IsArtinian R M] {S : Finset R} [Separated S] {N : ℕ} {q : R} {n : ℕ}
      {T x : ℕ → End R M} {c : R}
  {m : ℕ} {L : Submodule R M}

/-- The conditions on the eigenvalue `c`: `1 + (q - 1) c` is a unit, and `c` differs from the other
elements of `S` by units. Over a field only `1 + (q - 1) c ≠ 0` is needed. -/
structure Adm (S : Finset R) (q c : R) : Prop where
  unit : IsUnit (1 + (q - 1) * c)
  sep : Sep S c

variable (H : IsAffine q n T x) (B : Base n T x c m L) (hG : Good S N x n) (hu : Adm S q c)

include H B hG hu in
theorem words_tow {r : ℕ} (hr : m + r ≤ n) {w : ℕ → R} (hw : chS S N x n w (tow T m m L r) ≠ 0) :
    ∀ l, m ≤ l → l < n → w l = c := by
  induction r generalizing w with
  | zero => exact fun l hl hl' => word_of_scalar hG B.x_mem hl' hu.sep (B.scalar l hl hl') hw
  | succ r ih =>
    obtain ⟨p1, p2, -⟩ := tow_props H B (Or.inl rfl) (r := r) (by omega)
    have h1 := H.chS_ext_le hG.ann (lo := m) (h := m + r) (by omega) (by omega) p1 p2 w
    obtain ⟨d, hd, h2⟩ := Finset.exists_ne_zero_of_sum_ne_zero (fun h0 => hw (by
      rw [h0] at h1; exact Nat.le_zero.1 h1))
    intro l hl hl'
    have h3 := ih (by omega) h2 (sh (m + r) d l)
      (by have := Finset.mem_range.1 hd; unfold sh; split_ifs <;> omega) (sh_lt (by omega) hl')
    simpa only [shi_sh] using h3

include H B hG hu in
theorem nil_tow {r : ℕ} (hr : m + r ≤ n) {l : ℕ} (hl : m ≤ l) (hl' : l < n) :
    ∀ v ∈ tow T m m L r, ((x l - algebraMap R (End R M) c) ^ N) v = 0 := by
  intro v hv
  rw [← idem_eq_self_of_words hG hl' (fun w hw => words_tow H B hG hu hr hw l hl hl') hv]
  exact pow_aeval_idem (hG.ann l hl') c v

omit [IsNoetherian R M] [IsArtinian R M] in
theorem pr_trunc {n' : ℕ} (hn : m ≤ n') {w : ℕ → R} {v : M}
    (hv : ∀ l, m ≤ l → l < n' → Polynomial.aeval (x l) (idem S N (w l)) v = v) :
    pr S N x n' w v = pr S N x m w v := by
  induction n', hn using Nat.le_induction with
  | base => rfl
  | succ n' hn ih =>
    rw [pr, Module.End.mul_apply, hv n' hn n'.lt_succ_self]
    exact ih fun l hl hl' => hv l hl (hl'.trans n'.lt_succ_self)

include H B hG hu in
theorem pr_tow {r : ℕ} (hr : m + r ≤ n) {w : ℕ → R} (hw : ∀ l, m ≤ l → l < n → w l = c) :
    ∀ v ∈ tow T m m L r, pr S N x n w v = pr S N x m w v := fun v hv =>
  pr_trunc (by omega) fun l hl hl' => by
    rw [hw l hl hl']
    exact idem_eq_self_of_words hG hl' (fun w hw => words_tow H B hG hu hr hw l hl hl') hv

include H B hG hu in
theorem le_chS_tow {r : ℕ} (hr : m + r ≤ n) {w : ℕ → R} (hw : ∀ l, m ≤ l → l < n → w l = c) :
    r.factorial * chS S N x n w L ≤ chS S N x n w (tow T m m L r) := by
  induction r with
  | zero => simp [tow]
  | succ r ih =>
    have hnil : ∀ r, m + r + 1 ≤ n → ∃ p, ∀ v ∈ tow T m m L (r + 1),
        ((x (m + r) - algebraMap R (End R M) c) ^ p) v = 0 := fun r hr =>
      ⟨N, nil_tow H B hG hu (r := r + 1) (by omega) (by omega) (by omega)⟩
    have h1 := (tow_indep_ker H B hu.unit hnil (r := r) (by omega)).1
    set P := (tow T m m L r).map (pr S N x n w) with hP
    obtain ⟨p1, p2, -⟩ := tow_props H B (Or.inl rfl) (r := r) (by omega)
    have hPV : P ≤ tow T m m L r := by
      rintro _ ⟨v, hv, rfl⟩; exact pr_mem p2 w hv
    let Φ : (Fin (r + 1) → P) →ₗ[R] M :=
      ∑ d : Fin (r + 1), (mv T (m + r) d ∘ₗ P.subtype) ∘ₗ LinearMap.proj d
    have hΦ : ∀ f, Φ f = ∑ d : Fin (r + 1), mv T (m + r) d (f d) := fun f => by
      simp [Φ, LinearMap.sum_apply]
    have inj : Function.Injective Φ := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro f hf
      let g : ℕ → M := fun d => if h : d < r + 1 then (f ⟨d, h⟩ : M) else 0
      have h2 := h1 g (fun d => by
        by_cases h : d < r + 1
        · simp only [g, dif_pos h]; exact hPV (f ⟨d, h⟩).2
        · simp only [g, dif_neg h]; exact zero_mem _) (by
        rw [← hf, hΦ, Finset.sum_range]
        exact sum_congr rfl fun d _ => by simp only [g, dif_pos d.2])
      funext d
      have h3 := h2 d (Nat.le_of_lt_succ d.2)
      simp only [g, dif_pos d.2] at h3
      exact Subtype.ext (by simpa using h3)
    have hr' : LinearMap.range Φ ≤ (tow T m m L (r + 1)).map (pr S N x n w) := by
      rintro _ ⟨f, rfl⟩
      rw [hΦ]
      refine Submodule.sum_mem _ fun d _ => ?_
      obtain ⟨v, hv, hfv⟩ := (f d).2
      have hd := d.2
      have h4 : mv T (m + r) d v ∈ tow T m m L (r + 1) := mv_mem_ext (by omega) hv
      refine ⟨_, h4, ?_⟩
      rw [pr_tow H B hG hu hr hw _ h4, ← hfv, pr_tow H B hG hu (by omega) hw v hv]
      exact (map_pr (f := mv T (m + r) d) (fun l hl u =>
        (H.x_mv_out (by omega) (by omega) (by omega) (Or.inr (by omega)) u).symm) w v).symm
    have h5 := mul_len_le Φ inj hr'
    rw [Nat.factorial_succ, mul_assoc]
    exact (Nat.mul_le_mul_left _ (ih (by omega))).trans h5

variable (hL : ∀ w : ℕ → R, 0 < m → w (m - 1) = c → chS S N x n w L = 0)

include H B hG hL in
theorem chS_tow_eq_zero {r : ℕ} (hr : m + r ≤ n) (hm : 0 < m) {w : ℕ → R}
    (hw : ∀ l, m - 1 ≤ l → l < m + r → w l = c) : chS S N x n w (tow T 0 m L r) = 0 := by
  induction r generalizing w with
  | zero => exact hL w hm (hw _ le_rfl (by omega))
  | succ r ih =>
    obtain ⟨p1, p2, -⟩ := tow_props H B (Or.inr rfl) (r := r) (by omega)
    refine Nat.le_zero.1 ((H.chS_ext_le hG.ann (lo := 0) (h := m + r) (by omega) (by omega)
      p1 p2 w).trans (le_of_eq (sum_eq_zero fun d _ => ih (by omega) fun l hl hl' => ?_)))
    exact hw _ (by unfold shi; split_ifs <;> omega) (by unfold shi; split_ifs <;> omega)

include H B hG hL in
theorem chS_tow_le {r : ℕ} (hr : m + r ≤ n) {w : ℕ → R} (hw : ∀ l, m ≤ l → l < n → w l = c) :
    chS S N x n w (tow T 0 m L r) ≤ r.factorial * chS S N x n w L := by
  induction r with
  | zero => simp [tow]
  | succ r ih =>
    obtain ⟨p1, p2, -⟩ := tow_props H B (Or.inr rfl) (r := r) (by omega)
    refine (H.chS_ext_le hG.ann (lo := 0) (h := m + r) (by omega) (by omega) p1 p2 w).trans ?_
    have e1 : m + r - 0 + 1 = (r + 1) + m := by omega
    rw [e1, sum_range_add, sum_eq_zero (s := range m), add_zero]
    · refine (sum_le_sum (g := fun _ => r.factorial * chS S N x n w L)
        fun d hd => ?_).trans (le_of_eq ?_)
      · refine le_trans (le_of_eq (chS_congr (fun l hl => ?_) _)) (ih (by omega))
        have := Finset.mem_range.1 hd
        rcases Nat.lt_or_ge l m with h1 | h1
        · congr 1; unfold shi; split_ifs <;> omega
        · rw [hw l h1 hl, hw _ (by unfold shi; split_ifs <;> omega) (shi_lt (by omega) hl)]
      · rw [sum_const, card_range, smul_eq_mul, Nat.factorial_succ, mul_assoc]
    · intro d hd
      have := Finset.mem_range.1 hd
      exact chS_tow_eq_zero H B hG hL (by omega) (by omega) fun l hl hl' =>
        hw _ (by unfold shi; split_ifs <;> omega) (by unfold shi; split_ifs <;> omega)

include H B hG hu hL in
/-- A stable submodule between the towers whose words end with `c` is the small tower. -/
theorem eq_small {r : ℕ} (hr : m + r ≤ n) {V : Submodule R M} (h1 : tow T m m L r ≤ V)
    (h2 : V ≤ tow T 0 m L r)
    (hw : ∀ w, chS S N x n w V ≠ 0 → ∀ l, m ≤ l → l < n → w l = c) : V = tow T m m L r := by
  obtain ⟨-, p2, -⟩ := tow_props H B (Or.inl rfl) (r := r) hr
  refine (eq_of_chS_le hG p2 h1 fun w => ?_).symm
  by_cases h0 : chS S N x n w V = 0
  · rw [h0]; exact Nat.zero_le _
  · exact ((chS_mono h2).trans (chS_tow_le H B hG hL hr (hw w h0))).trans
      (le_chS_tow H B hG hu hr (hw w h0))

include H B hG hu hL in
/-- **Multiplicities.** A word that ends with `c` at all places `≥ m` has `r!` times its
multiplicity in `L`. -/
theorem chS_tow {r : ℕ} (hr : m + r ≤ n) {w : ℕ → R} (hw : ∀ l, m ≤ l → l < n → w l = c) :
    chS S N x n w (tow T 0 m L r) = r.factorial * chS S N x n w L :=
  le_antisymm (chS_tow_le H B hG hL hr hw)
    ((le_chS_tow H B hG hu hr hw).trans (chS_mono (tow_le_tow T L r)))

include H B hG hu in
/-- The vectors of the small tower on which all `x l`, `l ≥ m`, are `c` form `L`. -/
theorem mem_of_scalar {r : ℕ} (hr : m + r ≤ n) {v : M} (hv : v ∈ tow T m m L r)
    (hc : ∀ l, m ≤ l → l < n → x l v = c • v) : v ∈ L := by
  induction r with
  | zero => exact hv
  | succ r ih =>
    have hnil : ∀ r, m + r + 1 ≤ n → ∃ p, ∀ v ∈ tow T m m L (r + 1),
        ((x (m + r) - algebraMap R (End R M) c) ^ p) v = 0 := fun r hr =>
      ⟨N, nil_tow H B hG hu (r := r + 1) (by omega) (by omega) (by omega)⟩
    exact ih (by omega) ((tow_indep_ker H B hu.unit hnil (r := r) (by omega)).2 v hv
      (hc _ (by omega) (by omega)))

end mult

end ModularBranching
