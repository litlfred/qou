import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic

/-!
# The volume form as a stationary action

A form on the letters `X` is a function on words. `win t p s` takes the letters of `p` off the
left end and those of `s` off the right end: a mixed partial. `P ω k j` is spanned by the mixed
partials of length `j` of a form `ω` of degree `k`, and `L ω k j` by those taken from the left only.
-/

set_option autoImplicit false

namespace MathlibExt.VolumeFormAction
open Finset

variable {R : Type*} [CommRing R] {X : Type*}

/-- The mixed partial of `t` that removes `p` on the left and `s` on the right. -/
def win (t : List X → R) (p s : List X) : List X → R := fun w => t (p ++ w ++ s)

/-- `t` is a form of degree `n`: it vanishes on words of any other length. -/
def Deg (n : ℕ) (t : List X → R) : Prop := ∀ w, w.length ≠ n → t w = 0

/-- Span of the mixed partials of length `j`. -/
def P (ω : List X → R) (k j : ℕ) : Submodule R (List X → R) :=
  Submodule.span R {t | ∃ p s : List X, p.length + j + s.length = k ∧ t = win ω p s}

/-- Span of the left partials of length `j`. -/
def L (ω : List X → R) (k j : ℕ) : Submodule R (List X → R) :=
  Submodule.span R {t | ∃ p : List X, p.length + j = k ∧ t = win ω p []}

omit [CommRing R] in
@[simp] lemma win_nil (t : List X → R) : win t [] [] = t := by funext w; simp [win]

omit [CommRing R] in
lemma win_win (t : List X → R) (p s p' s' : List X) :
    win (win t p s) p' s' = win t (p ++ p') (s' ++ s) := by
  funext w; simp [win, List.append_assoc]

/-- Taking a partial is linear. -/
def winL (p s : List X) : (List X → R) →ₗ[R] (List X → R) where
  toFun t := win t p s
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

lemma Deg.win {n m : ℕ} {t : List X → R} (h : Deg n t) (p s : List X)
    (e : p.length + m + s.length = n) : Deg m (win t p s) := by
  intro w hw
  apply h
  simp only [List.length_append]
  omega

lemma L_le_P (ω : List X → R) (k j : ℕ) : L ω k j ≤ P ω k j := by
  apply Submodule.span_mono
  rintro t ⟨p, hp, rfl⟩
  exact ⟨p, [], by simpa using hp, rfl⟩

lemma P_top (ω : List X → R) (k : ℕ) : P ω k k = Submodule.span R {ω} := by
  unfold P; congr 1; ext t; constructor
  · rintro ⟨p, s, h, rfl⟩
    have hp : p = [] := List.length_eq_zero_iff.mp (by omega)
    have hs : s = [] := List.length_eq_zero_iff.mp (by omega)
    subst hp; subst hs; simp
  · rintro rfl; exact ⟨[], [], by simp, by simp⟩

lemma L_top (ω : List X → R) (k : ℕ) : L ω k k = Submodule.span R {ω} := by
  unfold L; congr 1; ext t; constructor
  · rintro ⟨p, h, rfl⟩
    have hp : p = [] := List.length_eq_zero_iff.mp (by omega)
    subst hp; simp
  · rintro rfl; exact ⟨[], by simp, by simp⟩

lemma L_above (ω : List X → R) (k : ℕ) : L ω k (k + 1) = ⊥ := by
  unfold L
  rw [Submodule.span_eq_bot]
  rintro t ⟨p, h, _⟩; omega

/-- A mixed partial of an element of `P` lies in `P`. -/
lemma win_mem_P (ω : List X → R) {k n m : ℕ} (p s : List X) (e : p.length + m + s.length = n)
    {t : List X → R} (ht : t ∈ P ω k n) : win t p s ∈ P ω k m := by
  have : P ω k n ≤ (P ω k m).comap (winL p s) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨p', s', h, rfl⟩
    refine Submodule.subset_span ⟨p' ++ p, s ++ s', ?_, win_win _ _ _ _ _⟩
    simp only [List.length_append]; omega
  exact this ht

/-- **Recursion.** Below the top, `P` at length `n` is spanned by the one-letter partials, from
either end, of `P` at length `n + 1`. -/
theorem P_rec (ω : List X → R) {k n : ℕ} (hn : n < k) :
    P ω k n = Submodule.span R
      {u | ∃ t ∈ P ω k (n + 1), ∃ a, u = win t [a] [] ∨ u = win t [] [a]} := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro _ ⟨p, s, h, rfl⟩
    rcases List.eq_nil_or_concat p with rfl | ⟨p', a, rfl⟩
    · cases s with
      | nil => simp at h; try omega
      | cons a s' =>
        refine Submodule.subset_span ⟨win ω [] s', Submodule.subset_span ⟨[], s', ?_, rfl⟩, a,
          Or.inr ?_⟩
        · simp at h ⊢; omega
        · rw [win_win]; simp
    · refine Submodule.subset_span ⟨win ω p' s, Submodule.subset_span ⟨p', s, ?_, rfl⟩, a,
          Or.inl ?_⟩
      · simp at h ⊢; omega
      · rw [win_win]; simp
  · apply Submodule.span_le.mpr
    rintro _ ⟨t, ht, a, rfl | rfl⟩
    · exact win_mem_P ω _ _ (by simp; omega) ht
    · exact win_mem_P ω _ _ (by simp) ht

/-- The laws, at every length, do not see the scale of the form. -/
theorem P_smul_unit (ω : List X → R) (u : Rˣ) (k j : ℕ) :
    P (fun w => (u : R) * ω w) k j = P ω k j := by
  have key : ∀ (c : R) (η : List X → R), P (fun w => c * η w) k j ≤ P η k j := by
    intro c η
    apply Submodule.span_le.mpr
    rintro _ ⟨p, s, h, rfl⟩
    have : win (fun w => c * η w) p s = c • win η p s := rfl
    rw [this]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨p, s, h, rfl⟩)
  refine le_antisymm (key _ _) ?_
  have := key (↑u⁻¹) (fun w => (u : R) * ω w)
  simpa [← mul_assoc] using this

/-! ## Points and stationarity -/

section Eval
variable [Fintype X] {B : Type*} [Ring B] [Algebra R B]

/-- The value of a form of degree `n` at the letters `x a` of an algebra `B`. -/
def ev (x : X → B) : ℕ → (List X → R) → B
  | 0, t => algebraMap R B (t [])
  | n + 1, t => ∑ a, x a * ev x n (win t [a] [])

lemma ev_zero (x : X → B) (n : ℕ) : ev x n (0 : List X → R) = 0 := by
  induction n with
  | zero => simp [ev]
  | succ n ih =>
    have : ∀ a, win (0 : List X → R) [a] [] = 0 := fun _ => rfl
    simp [ev, this, ih]

lemma ev_add (x : X → B) (n : ℕ) (s t : List X → R) : ev x n (s + t) = ev x n s + ev x n t := by
  induction n generalizing s t with
  | zero => simp [ev]
  | succ n ih =>
    have : ∀ a, win (s + t) [a] [] = win s [a] [] + win t [a] [] := fun _ => rfl
    simp [ev, this, ih, mul_add, sum_add_distrib]

lemma ev_smul (x : X → B) (n : ℕ) (c : R) (t : List X → R) : ev x n (c • t) = c • ev x n t := by
  induction n generalizing t with
  | zero => simp [ev, Algebra.smul_def]
  | succ n ih =>
    have : ∀ a, win (c • t) [a] [] = c • win t [a] [] := fun _ => rfl
    simp [ev, this, ih, smul_sum]

/-- The form is the sum of its left partials, each times its letter. -/
lemma ev_left (x : X → B) (n : ℕ) (t : List X → R) :
    ev x (n + 1) t = ∑ a, x a * ev x n (win t [a] []) := rfl

/-- The form is also the sum of its right partials, each times its letter. No factor `k` occurs. -/
lemma ev_right (x : X → B) (n : ℕ) (t : List X → R) :
    ev x (n + 1) t = ∑ a, ev x n (win t [] [a]) * x a := by
  induction n generalizing t with
  | zero => simp [ev, win, Algebra.commutes]
  | succ n ih =>
    rw [ev_left]
    simp only [ih, mul_sum, win_win]
    rw [sum_comm]
    refine sum_congr rfl fun a _ => ?_
    have h := (ev_left x n (win t [] [a])).symm.trans (ih _)
    simp only [win_win, List.nil_append, List.append_nil] at h
    simp only [List.append_nil]
    rw [← h, sum_mul]
    simp only [mul_assoc]

/-- **Noether identity.** Every form gives one identity among its partials: summed with letters
on the left and with letters on the right they agree. -/
theorem noether_identity (x : X → B) (n : ℕ) (t : List X → R) :
    ∑ a, x a * ev x n (win t [a] []) = ∑ a, ev x n (win t [] [a]) * x a :=
  (ev_left x n t).symm.trans (ev_right x n t)

/-- `t` is stationary at `x`: varying the first or the last slot changes nothing. -/
def Stationary (x : X → B) (n : ℕ) (t : List X → R) : Prop :=
  ∀ a, ev x n (win t [a] []) = 0 ∧ ev x n (win t [] [a]) = 0

/-- `x` satisfies the laws of length `n`. -/
def Holds (ω : List X → R) (k : ℕ) (x : X → B) (n : ℕ) : Prop := ∀ t ∈ P ω k n, ev x n t = 0

lemma holds_iff_gen (S : Set (List X → R)) (x : X → B) (n : ℕ) :
    (∀ t ∈ Submodule.span R S, ev x n t = 0) ↔ ∀ t ∈ S, ev x n t = 0 := by
  refine ⟨fun h t ht => h t (Submodule.subset_span ht), fun h t ht => ?_⟩
  induction ht using Submodule.span_induction with
  | mem t ht => exact h t ht
  | zero => exact ev_zero x n
  | add s t _ _ hs ht => rw [ev_add, hs, ht, add_zero]
  | smul c t _ ht => rw [ev_smul, ht, smul_zero]

/-- A stationary form vanishes: stationary points carry the value zero. -/
theorem ev_eq_zero_of_stationary {x : X → B} {n : ℕ} {t : List X → R} (h : Stationary x n t) :
    ev x (n + 1) t = 0 := by
  rw [ev_left]; exact sum_eq_zero fun a _ => by rw [(h a).1, mul_zero]

/-- **One stage.** The laws of length `n` hold at `x` iff every law of length `n + 1` is
stationary at `x`. -/
theorem holds_iff_stationary (ω : List X → R) {k n : ℕ} (hn : n < k) (x : X → B) :
    Holds ω k x n ↔ ∀ t ∈ P ω k (n + 1), Stationary x n t := by
  constructor
  · intro h t ht a
    exact ⟨h _ (win_mem_P ω _ _ (by simp; omega) ht), h _ (win_mem_P ω _ _ (by simp) ht)⟩
  · intro h
    unfold Holds
    rw [P_rec ω hn, holds_iff_gen]
    rintro _ ⟨t, ht, a, rfl | rfl⟩
    exacts [(h t ht a).1, (h t ht a).2]

/-- The ideals are nested: laws of length `n` imply those of length `n + 1`. -/
theorem holds_succ (ω : List X → R) {k n : ℕ} (hn : n < k) {x : X → B} (h : Holds ω k x n) :
    Holds ω k x (n + 1) := fun t ht =>
  ev_eq_zero_of_stationary ((holds_iff_stationary ω hn x).mp h t ht)

/-- Stage by stage from the top: `ω` vanishes, then `ω` is stationary, then its partials are, … -/
def Tower (ω : List X → R) (k : ℕ) (x : X → B) : ℕ → Prop
  | 0 => ev x k ω = 0
  | i + 1 => Tower ω k x i ∧ ∀ t ∈ P ω k (k - i), Stationary x (k - (i + 1)) t

/-- **The recursion agrees with all mixed partials at once.** -/
theorem tower_iff_holds (ω : List X → R) {k : ℕ} (x : X → B) (i : ℕ) (hi : i ≤ k) :
    Tower ω k x i ↔ Holds ω k x (k - i) := by
  induction i with
  | zero =>
    simp only [Tower, Nat.sub_zero, Holds, P_top, holds_iff_gen]
    simp
  | succ i ih =>
    have e : k - i = k - (i + 1) + 1 := by omega
    have hlt : k - (i + 1) < k := by omega
    simp only [Tower, ih (by omega)]
    rw [e, ← holds_iff_stationary ω hlt]
    exact ⟨fun h => h.2, fun h => ⟨holds_succ ω hlt h, h⟩⟩

/-! ## No minimum -/

/-- The value of a form of degree `n` scales like the `n`-th power. -/
lemma ev_scale (c : R) (x : X → B) (n : ℕ) (t : List X → R) :
    ev (fun a => c • x a) n t = c ^ n • ev x n t := by
  induction n generalizing t with
  | zero => simp [ev]
  | succ n ih => simp [ev, ih, smul_sum, smul_smul, pow_succ, mul_comm]

/-- If a real reading `ℓ` of the action is negative at one point, it has no lower bound. -/
theorem unbounded_below {K A : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Ring A]
    [Algebra K A] (ℓ : A →ₗ[K] K) (ω : List X → K) {k : ℕ} (hk : k ≠ 0) (x : X → A)
    (h : ℓ (ev x k ω) < 0) (m : K) : ∃ y : X → A, ℓ (ev y k ω) < m := by
  set v := ℓ (ev x k ω) with hv
  have h1 : (1 : K) ≤ 1 + |m| / (-v) := by
    have : 0 ≤ |m| / (-v) := div_nonneg (abs_nonneg m) (by linarith)
    linarith
  refine ⟨fun a => (1 + |m| / (-v)) • x a, ?_⟩
  rw [ev_scale, map_smul, smul_eq_mul, ← hv]
  have h2 : 1 + |m| / (-v) ≤ (1 + |m| / (-v)) ^ k := le_self_pow₀ h1 hk
  have h3 : (1 + |m| / (-v)) * v = v - |m| := by
    have : v ≠ 0 := ne_of_lt h
    field_simp
    ring
  nlinarith [neg_abs_le m, mul_le_mul_of_nonpos_right h2 h.le]

/-- In odd degree the action has no lower bound unless its reading vanishes everywhere. -/
theorem no_minimum_of_odd {K A : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Ring A]
    [Algebra K A] (ℓ : A →ₗ[K] K) (ω : List X → K) {k : ℕ} (hk : Odd k) (x : X → A)
    (h : ℓ (ev x k ω) ≠ 0) (m : K) : ∃ y : X → A, ℓ (ev y k ω) < m := by
  have h0 : k ≠ 0 := by rintro rfl; simp at hk
  rcases lt_or_gt_of_ne h with h | h
  · exact unbounded_below ℓ ω h0 x h m
  · refine unbounded_below ℓ ω h0 (fun a => (-1 : K) • x a) ?_ m
    rw [ev_scale, hk.neg_one_pow, map_smul]
    simpa using h

/-! ## The ring of the form -/

lemma map_ev {B' : Type*} [Ring B'] [Algebra R B'] (φ : B →ₐ[R] B') (x : X → B) (n : ℕ)
    (t : List X → R) : φ (ev x n t) = ev (fun a => φ (x a)) n t := by
  induction n generalizing t with
  | zero => simp [ev]
  | succ n ih => simp [ev, ih]

/-- The relations: every mixed partial of length two is zero. -/
inductive Rel (ω : List X → R) (k : ℕ) : FreeAlgebra R X → FreeAlgebra R X → Prop
  | law (t : List X → R) (ht : t ∈ P ω k 2) : Rel ω k (ev (FreeAlgebra.ι R) 2 t) 0

/-- The ring of the volume form. -/
abbrev FormRing (ω : List X → R) (k : ℕ) := RingQuot (Rel ω k)

/-- Its letters. -/
def letter (ω : List X → R) (k : ℕ) (a : X) : FormRing ω k :=
  RingQuot.mkAlgHom R (Rel ω k) (FreeAlgebra.ι R a)

/-- **Stationary points are the maps out of the ring**, one map for each point. -/
theorem existsUnique_hom_iff_tower (ω : List X → R) {k : ℕ} (hk : 2 ≤ k) (x : X → B) :
    (∃! φ : FormRing ω k →ₐ[R] B, ∀ a, φ (letter ω k a) = x a) ↔ Tower ω k x (k - 2) := by
  rw [tower_iff_holds ω x _ (by omega), show k - (k - 2) = 2 by omega]
  constructor
  · rintro ⟨φ, hφ, -⟩ t ht
    have h0 : RingQuot.mkAlgHom R (Rel ω k) (ev (FreeAlgebra.ι R) 2 t) = 0 := by
      rw [RingQuot.mkAlgHom_rel R (Rel.law t ht), map_zero]
    have := congrArg φ h0
    rw [map_ev, map_ev, map_zero] at this
    have e : (fun a => φ (RingQuot.mkAlgHom R (Rel ω k) (FreeAlgebra.ι R a))) = x := funext hφ
    rwa [e] at this
  · intro h
    refine ⟨RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R x, ?_⟩, ?_, ?_⟩
    · rintro _ _ ⟨t, ht⟩
      rw [map_ev, map_zero]
      simpa using h t ht
    · intro a; simp [letter]
    · intro ψ hψ
      apply RingQuot.ringQuot_ext'
      apply FreeAlgebra.hom_ext
      funext a
      simpa [letter] using hψ a

end Eval

/-! ## What exactness adds -/

/-- The part of exactness that is linear in the letters, for a family `Q` of partials. The form
`t` of degree `n + 1` lies in `Q (n + 1)` exactly when its left partials lie in `Q n` and it
vanishes in `B₂ ⊗ Q (n - 1)`, that is, its first two slots obey the laws `Q 2`. -/
def ExactAt (Q : ℕ → Submodule R (List X → R)) (n : ℕ) : Prop :=
  ∀ t, Deg (n + 1) t → (t ∈ Q (n + 1) ↔ (∀ a, win t [a] [] ∈ Q n) ∧
    ∀ s : List X, s.length + 1 = n → win t [] s ∈ Q 2)

/-- `t` obeys the laws `D` in every pair of neighbouring slots. -/
def Obeys (D : Submodule R (List X → R)) (n : ℕ) (t : List X → R) : Prop :=
  Deg n t ∧ ∀ p s : List X, p.length + 2 + s.length = n → win t p s ∈ D

theorem mem_of_obeys {Q : ℕ → Submodule R (List X → R)} {n : ℕ} (hn : 2 ≤ n)
    (hQ : ∀ m, 2 ≤ m → m < n → ExactAt Q m) {t : List X → R} (ht : Obeys (Q 2) n t) :
    t ∈ Q n := by
  induction n, hn using Nat.le_induction generalizing t with
  | base => simpa using ht.2 [] [] (by simp)
  | succ n hn ih =>
    refine (hQ n hn (by omega) t ht.1).mpr
      ⟨fun a => ih (fun m h1 h2 => hQ m h1 (by omega)) ⟨?_, ?_⟩, ?_⟩
    · exact ht.1.win _ _ (by simp; omega)
    · intro p s h
      rw [win_win]
      exact ht.2 _ _ (by simp; omega)
    · intro s hs
      exact ht.2 [] s (by simp; omega)

/-- With an exact chain, the laws taken from the left hold in every pair of slots. -/
theorem laws_of_exact {ω : List X → R} {k : ℕ} (hk : 2 ≤ k)
    (hE : ∀ m, 2 ≤ m → m < k → ExactAt (L ω k) m) (hd : Deg k ω) : P ω k 2 = L ω k 2 := by
  refine le_antisymm (Submodule.span_le.mpr ?_) (L_le_P ω k 2)
  rintro _ ⟨p, s, h, rfl⟩
  rcases Nat.eq_zero_or_pos s.length with h0 | h0
  · obtain rfl := List.length_eq_zero_iff.mp h0
    exact Submodule.subset_span ⟨p, by simpa using h, rfl⟩
  · have hm : win ω p [] ∈ L ω k (s.length + 1 + 1) :=
      Submodule.subset_span ⟨p, by omega, rfl⟩
    have := ((hE (s.length + 1) (by omega) (by omega) _
      (hd.win p [] (by simp; omega))).mp hm).2 s rfl
    simpa [win_win] using this

/-- **The laws determine the action.** If the chain of `ω` is exact, any form of the same degree
whose mixed partials of length two are laws of `ω` is a multiple of `ω`. -/
theorem eq_smul_of_same_laws {ω ω' : List X → R} {k : ℕ} (hk : 2 ≤ k)
    (hE : ∀ m, 2 ≤ m → m < k → ExactAt (L ω k) m) (hd : Deg k ω')
    (hlaw : P ω' k 2 ≤ P ω k 2) (hd0 : Deg k ω) : ∃ c : R, ω' = c • ω := by
  have h : ω' ∈ L ω k k := mem_of_obeys hk hE
    ⟨hd, fun p s h => laws_of_exact hk hE hd0 ▸ hlaw (Submodule.subset_span ⟨p, s, h, rfl⟩)⟩
  rw [L_top, Submodule.mem_span_singleton] at h
  exact h.imp fun _ h => h.symm

/-- Over a ring, two forms with the same laws and exact chains differ by a unit, as soon as one
of them has a coefficient that is not a zero divisor. -/
theorem unit_of_same_laws {ω ω' : List X → R} {k : ℕ} (hk : 2 ≤ k)
    (hE : ∀ m, 2 ≤ m → m < k → ExactAt (L ω k) m) (hE' : ∀ m, 2 ≤ m → m < k → ExactAt (L ω' k) m)
    (hd : Deg k ω) (hd' : Deg k ω') (h : P ω' k 2 = P ω k 2)
    {w : List X} (hw : ω w ∈ nonZeroDivisors R) : ∃ u : Rˣ, ω' = (u : R) • ω := by
  obtain ⟨c, hc⟩ := eq_smul_of_same_laws hk hE hd' h.le hd
  obtain ⟨d, hω⟩ := eq_smul_of_same_laws hk hE' hd h.ge hd'
  have h1 : ω w = d * (c * ω w) := by
    conv_lhs => rw [hω, hc]
    simp
  have h2 : d * c = 1 := by
    have : (d * c - 1) * ω w = 0 := by rw [sub_mul, one_mul, mul_assoc, ← h1, sub_self]
    exact sub_eq_zero.mp ((mem_nonZeroDivisors_iff_right.mp hw) _ this)
  exact ⟨⟨c, d, by rw [mul_comm, h2], h2⟩, hc⟩

/-- A form of degree `k ≥ 2` whose laws are all zero is zero. -/
lemma eq_zero_of_laws_eq_bot {ω : List X → R} {k : ℕ} (hk : 2 ≤ k) (hd : Deg k ω)
    (h : P ω k 2 = ⊥) : ω = 0 := by
  funext w
  by_cases hw : w.length = k
  · have h1 : win ω (w.take (k - 2)) [] = 0 := by
      have : win ω (w.take (k - 2)) [] ∈ P ω k 2 :=
        Submodule.subset_span ⟨_, [], by simp; omega, rfl⟩
      rwa [h, Submodule.mem_bot] at this
    have := congrFun h1 (w.drop (k - 2))
    simpa [win] using this
  · exact hd w hw

/-- Over a field, a form with the same laws as a nonzero form with an exact chain is a nonzero
multiple of it. -/
theorem ne_zero_smul_of_same_laws {K : Type*} [Field K] {ω ω' : List X → K} {k : ℕ} (hk : 2 ≤ k)
    (hE : ∀ m, 2 ≤ m → m < k → ExactAt (L ω k) m) (hd : Deg k ω) (hd' : Deg k ω') (h0 : ω ≠ 0)
    (h : P ω' k 2 = P ω k 2) : ∃ c : K, c ≠ 0 ∧ ω' = c • ω := by
  obtain ⟨c, hc⟩ := eq_smul_of_same_laws hk hE hd' h.le hd
  refine ⟨c, ?_, hc⟩
  rintro rfl
  apply h0
  apply eq_zero_of_laws_eq_bot hk hd
  rw [← h, hc, zero_smul]
  unfold P
  rw [Submodule.span_eq_bot]
  rintro _ ⟨p, s, _, rfl⟩
  rfl

/-- **Left partials are enough.** If the left chain is exact, all mixed partials are left partials. -/
theorem P_eq_L {ω : List X → R} {k : ℕ} (hE : ∀ m, 2 ≤ m → m < k → ExactAt (L ω k) m)
    (hd : Deg k ω) {j : ℕ} (hj : 2 ≤ j) (hjk : j ≤ k) :
    P ω k j = L ω k j := by
  refine le_antisymm (Submodule.span_le.mpr ?_) (L_le_P ω k j)
  rintro _ ⟨p, s, h, rfl⟩
  refine mem_of_obeys hj (fun m h1 h2 => hE m h1 (by omega)) ⟨hd.win p s h, fun p' s' h' => ?_⟩
  rw [win_win]
  exact laws_of_exact (hj.trans hjk) hE hd ▸ (Submodule.subset_span ⟨_, _, by simp; omega, rfl⟩)

/-- **The chain ends.** Exactness at the top leaves no identity above the volume form. -/
theorem eq_zero_above {ω : List X → R} {k : ℕ} (hk : 2 ≤ k)
    (hE : ∀ m, 2 ≤ m → m ≤ k → ExactAt (L ω k) m) {t : List X → R}
    (ht : Obeys (L ω k 2) (k + 1) t) : t = 0 := by
  have := mem_of_obeys (by omega) (fun m h1 h2 => hE m h1 (by omega)) ht
  rwa [L_above, Submodule.mem_bot] at this

/-! ## Without exactness the laws do not determine the action -/

/-- `x³ + c y³`, with `true` for `x` and `false` for `y`. -/
def cubes (c : ℤ) : List Bool → ℤ
  | [true, true, true] => 1
  | [false, false, false] => c
  | _ => 0

lemma cubes_deg (c : ℤ) : Deg 3 (cubes c) := by
  intro w hw
  unfold cubes
  split <;> simp_all

lemma cubes_left (a : Bool) :
    win (cubes (-1)) [a] [] = (if a then (1 : ℤ) else -1) • win (cubes 1) [a] [] := by
  funext w
  rcases w with _ | ⟨b, _ | ⟨c, _ | ⟨d, w⟩⟩⟩ <;> cases a <;>
    (try cases b) <;> (try cases c) <;> simp [win, cubes]

lemma cubes_right (a : Bool) :
    win (cubes (-1)) [] [a] = (if a then (1 : ℤ) else -1) • win (cubes 1) [] [a] := by
  funext w
  rcases w with _ | ⟨b, _ | ⟨c, _ | ⟨d, _ | ⟨e, w⟩⟩⟩⟩ <;> cases a <;>
    (try cases b) <;> (try cases c) <;> simp [win, cubes]

/-- `x³ + y³` and `x³ - y³` have the same laws, `x² = y² = 0`. -/
theorem cubes_same_laws : P (cubes (-1)) 3 2 = P (cubes 1) 3 2 := by
  have key : ∀ p s : List Bool, p.length + 2 + s.length = 3 →
      ∃ e : ℤ, e * e = 1 ∧ win (cubes (-1)) p s = e • win (cubes 1) p s := by
    intro p s h
    rcases p with _ | ⟨a, _ | ⟨b, p⟩⟩
    · rcases s with _ | ⟨a, _ | ⟨b, s⟩⟩
      · simp at h
      · exact ⟨_, by cases a <;> simp, cubes_right a⟩
      · simp at h; try omega
    · rcases s with _ | ⟨b, s⟩
      · exact ⟨_, by cases a <;> simp, cubes_left a⟩
      · simp at h; try omega
    · simp at h; try omega
  apply le_antisymm <;> apply Submodule.span_le.mpr <;> rintro _ ⟨p, s, h, rfl⟩ <;>
    obtain ⟨e, he, hw⟩ := key p s h
  · rw [hw]; exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨p, s, h, rfl⟩)
  · have : win (cubes 1) p s = e • win (cubes (-1)) p s := by rw [hw, smul_smul, he, one_smul]
    rw [this]; exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨p, s, h, rfl⟩)

/-- Yet neither is a multiple of the other, so the chain of `x³ + y³` is not exact. -/
theorem cubes_not_multiple : ¬ ∃ c : ℤ, cubes (-1) = c • cubes 1 := by
  rintro ⟨c, h⟩
  have h1 := congrFun h [true, true, true]
  have h2 := congrFun h [false, false, false]
  simp [cubes] at h1 h2
  omega

theorem cubes_not_multiple' : ¬ ∃ c : ℤ, cubes 1 = c • cubes (-1) := by
  rintro ⟨c, h⟩
  have h1 := congrFun h [true, true, true]
  have h2 := congrFun h [false, false, false]
  simp [cubes] at h1 h2
  omega

theorem cubes_not_exact : ¬ ∀ m, 2 ≤ m → m < 3 → ExactAt (L (cubes 1) 3) m := fun h =>
  cubes_not_multiple
    (eq_smul_of_same_laws (by omega) h (cubes_deg _) cubes_same_laws.le (cubes_deg _))

/-! ## Change of letters -/

section Chart
variable {Y : Type*} [Fintype X] [Fintype Y]

/-- Rewrite a form in new letters. -/
def chart (g : X → Y → R) : (List X → R) → List Y → R
  | t, [] => t []
  | t, b :: w => ∑ a, g a b * chart g (win t [a] []) w

omit [Fintype Y] in
lemma chart_add (g : X → Y → R) (s t : List X → R) : chart g (s + t) = chart g s + chart g t := by
  funext w
  induction w generalizing s t with
  | nil => rfl
  | cons b w ih =>
    have : ∀ a, win (s + t) [a] [] = win s [a] [] + win t [a] [] := fun _ => rfl
    simp only [Pi.add_apply] at ih
    simp [chart, this, ih, mul_add, sum_add_distrib]

omit [Fintype Y] in
lemma chart_smul (g : X → Y → R) (c : R) (t : List X → R) : chart g (c • t) = c • chart g t := by
  funext w
  induction w generalizing t with
  | nil => rfl
  | cons b w ih =>
    have : ∀ a, win (c • t) [a] [] = c • win t [a] [] := fun _ => rfl
    simp only [Pi.smul_apply] at ih
    simp [chart, this, ih, mul_sum, mul_left_comm]

/-- The change of letters as a linear map. -/
def chartL (g : X → Y → R) : (List X → R) →ₗ[R] (List Y → R) where
  toFun := chart g
  map_add' := chart_add g
  map_smul' := chart_smul g

omit [Fintype Y] in
lemma chart_right (g : X → Y → R) (t : List X → R) (w : List Y) (b : Y) :
    chart g t (w ++ [b]) = ∑ a, g a b * chart g (win t [] [a]) w := by
  induction w generalizing t with
  | nil => simp [chart, win]
  | cons c w ih =>
    simp only [List.cons_append, chart, ih, mul_sum, win_win]
    rw [sum_comm]
    simp [mul_left_comm]

omit [Fintype Y] in
lemma win_chart_left (g : X → Y → R) (t : List X → R) (b : Y) :
    win (chart g t) [b] [] = ∑ a, g a b • chart g (win t [a] []) := by
  funext w; simp [win, chart]

omit [Fintype Y] in
lemma win_chart_right (g : X → Y → R) (t : List X → R) (b : Y) :
    win (chart g t) [] [b] = ∑ a, g a b • chart g (win t [] [a]) := by
  funext w
  have := chart_right g t w b
  simpa [win] using this

omit [Fintype Y] in
lemma P_chart_le (g : X → Y → R) (ω : List X → R) (k j : ℕ) :
    P (chart g ω) k j ≤ (P ω k j).map (chartL g) := by
  rcases Nat.lt_or_ge k j with h | h
  · apply Submodule.span_le.mpr
    rintro _ ⟨p, s, e, _⟩; omega
  induction h using Nat.decreasingInduction with
  | self =>
    rw [P_top, P_top, Submodule.map_span, Set.image_singleton]; exact le_rfl
  | of_succ j hj ih =>
    rw [P_rec _ hj]
    apply Submodule.span_le.mpr
    rintro _ ⟨t, ht, b, h⟩
    obtain ⟨u, hu, rfl⟩ := ih ht
    rcases h with rfl | rfl
    · change win (chart g u) [b] [] ∈ _
      rw [win_chart_left]
      exact Submodule.sum_mem _ fun a _ => Submodule.smul_mem _ _
        ⟨_, win_mem_P ω _ _ (by simp; omega) hu, rfl⟩
    · change win (chart g u) [] [b] ∈ _
      rw [win_chart_right]
      exact Submodule.sum_mem _ fun a _ => Submodule.smul_mem _ _
        ⟨_, win_mem_P ω _ _ (by simp) hu, rfl⟩

lemma chart_chart [DecidableEq X] {g : X → Y → R} {h : Y → X → R}
    (e : ∀ a b, ∑ c, g a c * h c b = if a = b then 1 else 0) (t : List X → R) :
    chart h (chart g t) = t := by
  funext w
  induction w generalizing t with
  | nil => rfl
  | cons b w ih =>
    have h1 : ∀ c, chart h (win (chart g t) [c] []) w = ∑ a, g a c * t (a :: w) := by
      intro c
      rw [win_chart_left]
      change chartL h _ w = _
      rw [map_sum]
      simp only [map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
      refine sum_congr rfl fun a _ => ?_
      change _ * chart h (chart g _) w = _
      rw [ih]; simp [win]
    simp only [chart, h1, mul_sum]
    rw [sum_comm]
    have h2 : ∀ a, ∑ c, h c b * (g a c * t (a :: w)) = (if a = b then 1 else 0) * t (a :: w) := by
      intro a; rw [← e a b, sum_mul]; exact sum_congr rfl fun c _ => by ring
    simp [h2]

/-- **No chart matters.** Changing letters by an invertible matrix carries the laws of every
length to the laws of the same length. -/
theorem P_chart [DecidableEq X] [DecidableEq Y] {g : X → Y → R} {h : Y → X → R}
    (e : ∀ a b, ∑ c, g a c * h c b = if a = b then 1 else 0)
    (e' : ∀ a b, ∑ c, h a c * g c b = if a = b then 1 else 0) (ω : List X → R) (k j : ℕ) :
    P (chart g ω) k j = (P ω k j).map (chartL g) := by
  refine le_antisymm (P_chart_le g ω k j) ?_
  rintro _ ⟨t, ht, rfl⟩
  have := P_chart_le h (chart g ω) k j
  rw [chart_chart e] at this
  obtain ⟨u, hu, rfl⟩ := this ht
  change chart g (chart h u) ∈ _
  rwa [chart_chart e']

end Chart

end MathlibExt.VolumeFormAction
