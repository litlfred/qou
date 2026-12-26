import BraidKnotOctonion.YokonumaMarkov.Algebra
import Mathlib.Algebra.Algebra.Pi
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.MonoidAlgebra.Basic

/-!
# The induced module, and the action of `Y_{n+1}` on it

Let `B` be the group algebra of the cyclic group of order `d` over `Y_n`, and let `T` be its
generator. `Y_{n+1}` is a free right module over `B`, where `T` is `t_n`, with the `n + 1` elements
`w_p = g_p g_{p+1} … g_{n-1}` (`p ≤ n`) as a basis. We take the free module with this basis and
define the action of the generators by the product rules of the `w_p` (`op`, `diag`). `action` is
the action of `Y_{n+1}`: the relations are checked on each coordinate.

-- Ref: [chlouveraki2016-hdr] M. Chlouveraki, HDR (2016), §6.1 (the inductive basis).
-/

set_option autoImplicit false

namespace YokonumaMarkov

section Diag

variable {B : Type*}

/-- The factor of the coordinate `p` under `t_m`. -/
def diag (t' : ℕ → B) (T : B) (m p : ℕ) : B :=
  if m < p then t' m else if m = p then T else t' (m - 1)

variable (t' : ℕ → B) (T : B)

theorem diag_lt {m p : ℕ} (h : m < p) : diag t' T m p = t' m := if_pos h

theorem diag_eq (m : ℕ) : diag t' T m m = T := by
  rw [diag, if_neg (lt_irrefl m), if_pos rfl]

theorem diag_gt {m p : ℕ} (h : p < m) : diag t' T m p = t' (m - 1) := by
  rw [diag, if_neg (by omega), if_neg (by omega)]

theorem diag_succ (m : ℕ) : diag t' T (m + 1) m = t' m := diag_gt _ _ (Nat.lt_succ_self m)

end Diag

variable {R : Type*} [CommRing R] {P : Params R} {B : Type*} [Ring B] [Algebra R B]

/-- The coordinates of `g_i * ∑ w_p * f p`. -/
def op (P : Params R) (t' g' : ℕ → B) (T : B) (i : ℕ) (f : ℕ → B) (p : ℕ) : B :=
  if i + 1 < p then g' i * f p
  else if p = i + 1 then P.b • f i
  else if p = i then f (i + 1) + P.c • (avg P.d T (t' i) * f i)
  else g' (i - 1) * f p

section Rules

variable (t' g' : ℕ → B) (T : B) (f : ℕ → B)

theorem op_high {i p : ℕ} (h : i + 1 < p) : op P t' g' T i f p = g' i * f p := if_pos h

theorem op_succ (i : ℕ) : op P t' g' T i f (i + 1) = P.b • f i := by
  rw [op, if_neg (by omega), if_pos rfl]

theorem op_self (i : ℕ) :
    op P t' g' T i f i = f (i + 1) + P.c • (avg P.d T (t' i) * f i) := by
  rw [op, if_neg (by omega), if_neg (by omega), if_pos rfl]

theorem op_low {i p : ℕ} (h : p < i) : op P t' g' T i f p = g' (i - 1) * f p := by
  rw [op, if_neg (by omega), if_neg (by omega), if_neg (by omega)]

/-- The position of `p` relative to the generator `i`. -/
theorem position (i p : ℕ) : i + 1 < p ∨ p = i + 1 ∨ p = i ∨ p < i := by omega

end Rules

theorem op_congr (t' g' : ℕ → B) (T : B) {n i : ℕ} (hi : i < n) {f f' : ℕ → B}
    (h : ∀ p ≤ n, f p = f' p) {p : ℕ} (hp : p ≤ n) : op P t' g' T i f p = op P t' g' T i f' p := by
  simp only [op, h p hp, h i (by omega), h (i + 1) (by omega)]

/-- The hypotheses on `B`: a family for `n` strands, and a central element `T` of order `d`. -/
structure IsExt (P : Params R) (n : ℕ) (t' g' : ℕ → B) (T : B) : Prop where
  fam : IsFamily P {i | i < n} t' g'
  pow : T ^ P.d = 1
  comm : ∀ x, T * x = x * T

section Relations

variable {t' g' : ℕ → B} {T : B} {n : ℕ} (hs : IsExt P n t' g' T)
include hs

theorem IsExt.diag_comm {i j p : ℕ} (hi : i ≤ n) (hj : j ≤ n) (hp : p ≤ n) :
    diag t' T i p * diag t' T j p = diag t' T j p * diag t' T i p := by
  have h1 : ∀ i ≤ n, diag t' T i p = T ∨ ∃ k < n, diag t' T i p = t' k := by
    intro i hi
    rcases lt_trichotomy i p with h | h | h
    · exact .inr ⟨i, by omega, diag_lt _ _ h⟩
    · exact .inl (h ▸ diag_eq _ _ _)
    · exact .inr ⟨i - 1, by omega, diag_gt _ _ h⟩
  rcases h1 i hi with h | ⟨k, hk, h⟩ <;> rcases h1 j hj with h' | ⟨l, hl, h'⟩ <;> rw [h, h']
  · exact hs.comm _
  · exact (hs.comm _).symm
  · exact hs.fam.tt k hk l hl

theorem IsExt.diag_pow {i p : ℕ} (hi : i ≤ n) (hp : p ≤ n) : diag t' T i p ^ P.d = 1 := by
  rcases lt_trichotomy i p with h | h | h
  · rw [diag_lt _ _ h, hs.fam.pow i (by change i < n; omega)]
  · rw [h, diag_eq, hs.pow]
  · rw [diag_gt _ _ h, hs.fam.pow (i - 1) (by change i - 1 < n; omega)]

/-- The sum `E` for `T` and `t_i`: `T` and `t_i` have the same product with it. -/
theorem IsExt.T_avg {i : ℕ} (hi : i < n) :
    T * avg P.d T (t' i) = t' i * avg P.d T (t' i) :=
  mul_avg (hs.comm _) hs.pow (hs.fam.pow i hi)

theorem IsExt.avg_flip {i : ℕ} (hi : i < n) : avg P.d T (t' i) = avg P.d (t' i) T :=
  avg_comm (hs.comm _) hs.pow (hs.fam.pow i hi)

theorem IsExt.t_avg {i j : ℕ} (hi : i < n) (hj : j < n) :
    t' j * avg P.d T (t' i) = avg P.d T (t' i) * t' j :=
  avg_semiconj (hs.comm _).symm (hs.fam.tt j hj i hi)

/-- A braid generator exchanges the sums for `T` and two adjacent strands. -/
theorem IsExt.g_avg {i : ℕ} (hi : i + 1 < n) :
    g' i * avg P.d T (t' i) = avg P.d T (t' (i + 1)) * g' i :=
  avg_semiconj (hs.comm _).symm (hs.fam.tg' i hi).symm

theorem IsExt.g_avg' {i : ℕ} (hi : i + 1 < n) :
    g' i * avg P.d T (t' (i + 1)) = avg P.d T (t' i) * g' i :=
  avg_semiconj (hs.comm _).symm (hs.fam.tg i hi).symm

theorem IsExt.g_avg_far {i j : ℕ} (hi : i + 1 < n) (hj : j < n) (h1 : j ≠ i) (h2 : j ≠ i + 1) :
    g' i * avg P.d T (t' j) = avg P.d T (t' j) * g' i :=
  avg_semiconj (hs.comm _).symm (hs.fam.far i hi j hj h1 h2).symm

/-- `t_m g_i = g_i t_{m'}` on the coordinates, where `m'` is the image of `m` under the
transposition of `i` and `i + 1`. -/
theorem op_diag {i m m' p : ℕ} (hi : i < n) (hm : m ≤ n) (hp : p ≤ n)
    (h : (m = i ∧ m' = i + 1) ∨ (m = i + 1 ∧ m' = i) ∨ (m ≠ i ∧ m ≠ i + 1 ∧ m' = m))
    (f : ℕ → B) : diag t' T m p * op P t' g' T i f p =
      op P t' g' T i (fun p => diag t' T m' p * f p) p := by
  rcases position i p with h' | rfl | rfl | h'
  · -- `g_i` multiplies the coordinate by `g_i`
    have key : diag t' T m p * g' i = g' i * diag t' T m' p := by
      rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h1, h2, rfl⟩
      · rw [diag_lt _ _ (by omega), diag_lt _ _ h', hs.fam.tg _ (show _ < n by omega)]
      · rw [diag_lt _ _ h', diag_lt _ _ (by omega), hs.fam.tg' _ (show _ < n by omega)]
      · rcases lt_trichotomy m' p with h3 | rfl | h3
        · rw [diag_lt _ _ h3, hs.fam.far i (show _ < n by omega) m' (show _ < n by omega) h1 h2]
        · rw [diag_eq, hs.comm]
        · rw [diag_gt _ _ h3, hs.fam.far i (show _ < n by omega) (m' - 1) (show _ < n by omega)
            (by omega) (by omega)]
    rw [op_high _ _ _ _ h', op_high _ _ _ _ h', ← mul_assoc, key, mul_assoc]
  · have key : diag t' T m (i + 1) = diag t' T m' i := by
      rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h1, h2, rfl⟩
      · rw [diag_lt _ _ (Nat.lt_succ_self _), diag_succ]
      · rw [diag_eq, diag_eq]
      · rcases Nat.lt_or_ge m' i with h3 | h3
        · rw [diag_lt _ _ h3, diag_lt _ _ (by omega)]
        · rw [diag_gt _ _ (by omega), diag_gt _ _ (by omega)]
    rw [op_succ, op_succ, mul_smul_comm, key]
  · have key : diag t' T m p = diag t' T m' (p + 1) := by
      rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h1, h2, rfl⟩
      · rw [diag_eq, diag_eq]
      · rw [diag_lt _ _ (Nat.lt_succ_self _), diag_succ]
      · rcases Nat.lt_or_ge m' p with h3 | h3
        · rw [diag_lt _ _ h3, diag_lt _ _ (by omega)]
        · rw [diag_gt _ _ (by omega), diag_gt _ _ (by omega)]
    have key2 : diag t' T m p * avg P.d T (t' p) = avg P.d T (t' p) * diag t' T m' p := by
      rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h1, h2, rfl⟩
      · rw [diag_eq, diag_succ, hs.T_avg hi,
          hs.t_avg hi hi]
      · rw [diag_eq, diag_succ, ← hs.T_avg hi, hs.comm]
      · rcases Nat.lt_or_ge m' p with h3 | h3
        · rw [diag_lt _ _ h3, hs.t_avg hi (by omega)]
        · rw [diag_gt _ _ (by omega), hs.t_avg hi (by omega)]
    rw [op_self, op_self, mul_add, mul_smul_comm, ← mul_assoc, ← mul_assoc, key2, key]
  · have key : diag t' T m p * g' (i - 1) = g' (i - 1) * diag t' T m' p := by
      obtain ⟨i, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
      rw [Nat.add_sub_cancel]
      rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h1, h2, rfl⟩
      · rw [diag_gt _ _ h', diag_gt _ _ (by omega), Nat.add_sub_cancel, Nat.add_sub_cancel,
          hs.fam.tg _ hi]
      · rw [diag_gt _ _ h', diag_gt _ _ (by omega), Nat.add_sub_cancel, Nat.add_sub_cancel,
          hs.fam.tg' _ hi]
      · rcases lt_trichotomy m' p with h3 | rfl | h3
        · rw [diag_lt _ _ h3, hs.fam.far i hi m' (show _ < n by omega) (by omega) (by omega)]
        · rw [diag_eq, hs.comm]
        · rw [diag_gt _ _ h3, hs.fam.far i hi (m' - 1) (show _ < n by omega)
            (by omega) (by omega)]
    rw [op_low _ _ _ _ h', op_low _ _ _ _ h', ← mul_assoc, key, mul_assoc]

theorem op_quad {i p : ℕ} (hi : i < n) (hp : p ≤ n) (f : ℕ → B) :
    op P t' g' T i (op P t' g' T i f) p =
      P.b • f p + P.c • (avg P.d (diag t' T i p) (diag t' T (i + 1) p) * op P t' g' T i f p) := by
  rcases position i p with h | rfl | rfl | h
  · rw [op_high _ _ _ _ h, op_high _ _ _ _ h, diag_lt _ _ (by omega), diag_lt _ _ h,
      hs.fam.mul_mul_self (show i + 1 < n by omega)]
  · rw [op_succ, op_succ, op_self, diag_lt _ _ (Nat.lt_succ_self _), diag_eq, ← hs.avg_flip hi,
      mul_smul_comm]
    module
  · rw [op_self, op_succ, op_self, diag_eq, diag_succ]
  · obtain ⟨i, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    rw [op_low _ _ _ _ h, op_low _ _ _ _ h, diag_gt _ _ h, diag_gt _ _ (by omega),
      Nat.add_sub_cancel, Nat.add_sub_cancel, hs.fam.mul_mul_self hi]

theorem op_braid {i p : ℕ} (hi : i + 1 < n) (hp : p ≤ n) (f : ℕ → B) :
    op P t' g' T i (op P t' g' T (i + 1) (op P t' g' T i f)) p =
      op P t' g' T (i + 1) (op P t' g' T i (op P t' g' T (i + 1) f)) p := by
  have a2 : ∀ f, op P t' g' T i f (i + 2) = g' i * f (i + 2) := fun f =>
    op_high _ _ _ _ (by omega)
  have b0 : ∀ f, op P t' g' T (i + 1) f i = g' i * f i := fun f => op_low _ _ _ _ (by omega)
  have b1 : ∀ f, op P t' g' T (i + 1) f (i + 1) =
    f (i + 2) + P.c • (avg P.d T (t' (i + 1)) * f (i + 1)) := fun f => op_self _ _ _ _ _
  have b2 : ∀ f, op P t' g' T (i + 1) f (i + 2) = P.b • f (i + 1) := fun f => op_succ _ _ _ _ _
  obtain h | rfl | rfl | rfl | h : i + 2 < p ∨ p = i + 2 ∨ p = i + 1 ∨ p = i ∨ p < i := by omega
  · have a : ∀ f, op P t' g' T i f p = g' i * f p := fun f => op_high _ _ _ _ (by omega)
    have b : ∀ f, op P t' g' T (i + 1) f p = g' (i + 1) * f p := fun f => op_high _ _ _ _ (by omega)
    simp only [a, b, ← mul_assoc, hs.fam.braid i (show i + 2 < n by omega)]
  · simp only [a2, b0, b2, op_succ, mul_smul_comm]
  · simp only [a2, b0, b1, b2, op_succ, op_self, mul_smul_comm, mul_add, smul_add,
      ← mul_assoc, hs.g_avg hi]
    module
  · -- the coordinate `i`
    have e1 : avg P.d T (t' p) * avg P.d T (t' (p + 1)) =
        avg P.d T (t' (p + 1)) * avg P.d (t' p) (t' (p + 1)) := by
      have hk : p + 1 ∈ {i | i < n} := hi
      have hp' : p ∈ {i | i < n} := by change p < n; omega
      rw [avg_comm (hs.fam.tt p hp' _ hk) (hs.fam.pow p hp') (hs.fam.pow _ hk),
        ← avg_mul_avg (hs.comm _) hs.pow (hs.fam.pow _ hk)]
      exact avg_semiconj (hs.comm _).symm (hs.t_avg hp' hi).symm
    have e2 : g' p * (avg P.d T (t' p) * (g' p * f p)) = P.b • (avg P.d T (t' (p + 1)) * f p) +
        P.c • (avg P.d T (t' p) * (g' p * (avg P.d T (t' p) * f p))) := by
      rw [← mul_assoc, hs.g_avg hi, mul_assoc, hs.fam.mul_mul_self hi, mul_add, mul_smul_comm,
        mul_smul_comm, ← mul_assoc _ _ (g' p * f p), ← e1, ← mul_assoc (g' p), hs.g_avg hi]
      simp only [mul_assoc]
    simp only [a2, b0, b1, op_succ, op_self, mul_smul_comm, mul_add, smul_add, e2]
    rw [← mul_assoc (g' p) (avg P.d T (t' (p + 1))), hs.g_avg' hi, mul_assoc]
    module
  · obtain ⟨i, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    have a : ∀ f, op P t' g' T (i + 1) f p = g' i * f p := fun f => op_low _ _ _ _ (by omega)
    have b : ∀ f, op P t' g' T (i + 1 + 1) f p = g' (i + 1) * f p := fun f =>
      op_low _ _ _ _ (by omega)
    simp only [a, b, ← mul_assoc, hs.fam.braid i (show i + 2 < n by omega)]

theorem op_comm {i k p : ℕ} (hik : i + 2 ≤ k) (hk : k < n) (hp : p ≤ n) (f : ℕ → B) :
    op P t' g' T i (op P t' g' T k f) p = op P t' g' T k (op P t' g' T i f) p := by
  -- the coordinates that `i` mixes, when `k` multiplies them by the same element, and conversely
  have mix : ∀ i k (u : B), (∀ f, op P t' g' T k f i = u * f i) →
      (∀ f, op P t' g' T k f (i + 1) = u * f (i + 1)) →
      u * avg P.d T (t' i) = avg P.d T (t' i) * u → p = i ∨ p = i + 1 →
        op P t' g' T i (op P t' g' T k f) p = op P t' g' T k (op P t' g' T i f) p := by
    intro i k u h1 h2 hu hp
    rcases hp with rfl | rfl
    · rw [op_self, h1, h1, h2, op_self, mul_add, mul_smul_comm, ← mul_assoc, ← mul_assoc, hu]
    · rw [op_succ, h2, h1, op_succ, mul_smul_comm]
  obtain h | h | h | h | h : k + 1 < p ∨ (p = k ∨ p = k + 1) ∨ (i + 1 < p ∧ p < k) ∨
    (p = i ∨ p = i + 1) ∨ p < i := by omega
  · simp only [op_high _ _ _ _ h, op_high t' g' T _ (show i + 1 < p by omega), ← mul_assoc,
      hs.fam.comm i k hik (show k + 1 < n by omega)]
  · exact (mix k i (g' i) (fun f => op_high _ _ _ _ (by omega))
      (fun f => op_high _ _ _ _ (by omega))
      (hs.g_avg_far (by omega) hk (by omega) (by omega)) h).symm
  · simp only [op_low _ _ _ _ h.2, op_high _ _ _ _ h.1, ← mul_assoc,
      hs.fam.comm i (k - 1) (by omega) (show k - 1 + 1 < n by omega)]
  · exact mix i k (g' (k - 1)) (fun f => op_low _ _ _ _ (by omega))
      (fun f => op_low _ _ _ _ (by omega))
      (hs.g_avg_far (by omega) (by omega) (by omega) (by omega)) h
  · simp only [op_low _ _ _ _ h, op_low t' g' T _ (show p < k by omega), ← mul_assoc,
      hs.fam.comm (i - 1) (k - 1) (by omega) (show k - 1 + 1 < n by omega)]

end Relations

/-! ### The module -/

/-- The free module with the coordinates `0, …, n`. It is also an algebra. -/
abbrev Coord (B : Type*) (n : ℕ) : Type _ := Fin (n + 1) → B

/-- The coordinates as a function on all natural numbers. -/
def ext {n : ℕ} (f : Coord B n) (p : ℕ) : B := if h : p < n + 1 then f ⟨p, h⟩ else 0

theorem ext_apply {n : ℕ} (f : Coord B n) (p : Fin (n + 1)) : ext f p = f p := dif_pos p.2

/-- The action of `g_i`. -/
def actG (P : Params R) (t' g' : ℕ → B) (T : B) (n i : ℕ) : Module.End R (Coord B n) where
  toFun f p := op P t' g' T i (ext f) p
  map_add' f f' := by
    funext p
    have h : ∀ p, ext (f + f') p = ext f p + ext f' p := fun p => by
      unfold ext
      split_ifs
      · rfl
      · exact (add_zero _).symm
    simp only [Pi.add_apply, op, h]
    split_ifs <;> first | exact mul_add _ _ _ | ((try simp only [mul_add]); module)
  map_smul' r f := by
    funext p
    have h : ∀ p, ext (r • f) p = r • ext f p := fun p => by
      unfold ext
      split_ifs
      · rfl
      · exact (smul_zero _).symm
    simp only [Pi.smul_apply, op, h, RingHom.id_apply]
    split_ifs <;> first | exact mul_smul_comm _ _ _ | ((try simp only [mul_smul_comm]); module)

/-- The action of `t_m`: the product with a diagonal element. -/
def actT (R : Type*) [CommRing R] {B : Type*} [Ring B] [Algebra R B] (t' : ℕ → B) (T : B)
    (n m : ℕ) : Module.End R (Coord B n) :=
  Algebra.lmul R (Coord B n) fun p => diag t' T m p

theorem ext_actG (t' g' : ℕ → B) (T : B) {n i p : ℕ} (hp : p ≤ n) (f : Coord B n) :
    ext (actG P t' g' T n i f) p = op P t' g' T i (ext f) p := dif_pos (by omega)

theorem ext_actT (t' : ℕ → B) (T : B) {n m p : ℕ} (hp : p ≤ n) (f : Coord B n) :
    ext (actT R t' T n m f) p = diag t' T m p * ext f p := by
  rw [ext, ext, dif_pos (by omega), dif_pos (by omega)]
  rfl

theorem avg_actT (t' : ℕ → B) (T : B) (d n m m' : ℕ) (f : Coord B n) (p : Fin (n + 1)) :
    avg d (actT R t' T n m) (actT R t' T n m') f p =
      avg d (diag t' T m p) (diag t' T m' p) * f p := by
  rw [actT, actT, ← map_avg]
  change (avg d (fun p : Fin (n + 1) => diag t' T m p) fun p => diag t' T m' p) p * f p = _
  congr 1
  exact map_avg d (Pi.evalRingHom (fun _ : Fin (n + 1) => B) p) _ _

/-- The action of `g_i` is linear for the product with elements of `B` from the right. -/
theorem actG_mul (t' g' : ℕ → B) (T : B) (n i : ℕ) (f : Coord B n) (x : B) :
    actG P t' g' T n i (fun p => f p * x) = fun p => actG P t' g' T n i f p * x := by
  funext p
  have h : ∀ p, ext (fun p => f p * x) p = ext f p * x := fun p => by
    unfold ext
    split_ifs
    · rfl
    · exact (zero_mul _).symm
  change op P t' g' T i _ p = op P t' g' T i _ p * x
  simp only [op, h]
  split_ifs <;> simp only [add_mul, smul_mul_assoc, mul_assoc]

theorem act_isFamily {t' g' : ℕ → B} {T : B} {n : ℕ} (hs : IsExt P n t' g' T) :
    IsFamily P {i | i < n + 1} (actT R t' T n) (actG P t' g' T n) := by
  have hc : ∀ {i} (_ : i < n) (k : ℕ) (f : Coord B n) (p : Fin (n + 1)),
      actG P t' g' T n i (actG P t' g' T n k f) p = op P t' g' T i (op P t' g' T k (ext f)) p :=
    fun hi k f p => op_congr t' g' T hi (fun p hp => ext_actG t' g' T hp f) (by omega)
  have hc2 : ∀ {i k} (_ : i < n) (_ : k < n) (l : ℕ) (f : Coord B n) (p : Fin (n + 1)),
      actG P t' g' T n i (actG P t' g' T n k (actG P t' g' T n l f)) p =
        op P t' g' T i (op P t' g' T k (op P t' g' T l (ext f))) p := fun hi hk l f p =>
    op_congr t' g' T hi (fun p hp => (ext_actG t' g' T hp _).trans
      (op_congr t' g' T hk (fun p hp => ext_actG t' g' T hp f) hp)) (by omega)
  have hd : ∀ {i m m'} (_ : i < n) (_ : m ≤ n)
      (_ : (m = i ∧ m' = i + 1) ∨ (m = i + 1 ∧ m' = i) ∨ (m ≠ i ∧ m ≠ i + 1 ∧ m' = m)),
      actT R t' T n m * actG P t' g' T n i = actG P t' g' T n i * actT R t' T n m' := by
    intro i m m' hi hm h
    refine LinearMap.ext fun f => funext fun p => ?_
    exact (op_diag hs hi hm (Nat.lt_succ_iff.1 p.2) h (ext f)).trans
      (op_congr t' g' T hi (fun p hp => ext_actT t' T hp f) (Nat.lt_succ_iff.1 p.2)).symm
  constructor
  · intro i hi
    rw [actT, ← map_pow, ← map_one (Algebra.lmul R (Coord B n))]
    congr 1
    exact funext fun p => hs.diag_pow (Nat.lt_succ_iff.1 hi) (Nat.lt_succ_iff.1 p.2)
  · intro i hi j hj
    rw [actT, actT, ← map_mul, ← map_mul]
    congr 1
    exact funext fun p =>
      hs.diag_comm (Nat.lt_succ_iff.1 hi) (Nat.lt_succ_iff.1 hj) (Nat.lt_succ_iff.1 p.2)
  · intro i hi
    exact hd (Nat.lt_of_succ_lt_succ hi) (by change i + 1 < n + 1 at hi; omega) (.inl ⟨rfl, rfl⟩)
  · intro i hi
    exact hd (Nat.lt_of_succ_lt_succ hi) (Nat.lt_succ_iff.1 hi) (.inr (.inl ⟨rfl, rfl⟩))
  · intro i hi j hj h1 h2
    exact hd (Nat.lt_of_succ_lt_succ hi) (Nat.lt_succ_iff.1 hj) (.inr (.inr ⟨h1, h2, rfl⟩))
  · intro i hi
    have hi' : i < n := Nat.lt_of_succ_lt_succ hi
    refine LinearMap.ext fun f => funext fun p => ?_
    have h := op_quad hs hi' (Nat.lt_succ_iff.1 p.2) (ext f)
    change actG P t' g' T n i (actG P t' g' T n i f) p = P.b • f p +
      P.c • avg P.d (actT R t' T n i) (actT R t' T n (i + 1)) (actG P t' g' T n i f) p
    rw [hc hi', h, ext_apply, avg_actT]
    rfl
  · intro i hi
    have hi' : i + 1 < n := Nat.lt_of_succ_lt_succ hi
    refine LinearMap.ext fun f => funext fun p => ?_
    exact (hc2 (by omega) hi' _ f p).trans ((op_braid hs hi' (Nat.lt_succ_iff.1 p.2)
      (ext f)).trans (hc2 hi' (by omega) _ f p).symm)
  · intro i k hik hk
    have hk' : k < n := Nat.lt_of_succ_lt_succ hk
    refine LinearMap.ext fun f => funext fun p => ?_
    exact (hc (by omega) _ f p).trans ((op_comm hs hik hk' (Nat.lt_succ_iff.1 p.2)
      (ext f)).trans (hc hk' _ f p).symm)

section Action

variable {t' g' : ℕ → B} {T : B} {n : ℕ} (hs : IsExt P n t' g' T)

/-- **The action of `Y_{n+1}` on the free module.** -/
def action : Y P {i | i < n + 1} →ₐ[R] Module.End R (Coord B n) :=
  lift ((act_isFamily hs).restrict fun _ h => h) (fun _ hi => if_neg hi) fun _ hi => if_neg hi

theorem action_t {i : ℕ} (hi : i < n + 1) :
    action hs (t P {i | i < n + 1} i) = actT R t' T n i := by
  rw [action, lift_t, if_pos hi]

theorem action_g {i : ℕ} (hi : i < n) :
    action hs (g P {i | i < n + 1} i) = actG P t' g' T n i := by
  rw [action, lift_g, if_pos (Nat.succ_lt_succ hi)]

theorem action_mul (h : Y P {i | i < n + 1}) (f : Coord B n) (x : B) :
    action hs h (fun p => f p * x) = fun p => action hs h f p * x := by
  induction h using induction_left generalizing f with
  | h1 => simp only [map_one, Module.End.one_apply]
  | ha y z hy hz =>
    simp only [map_add, LinearMap.add_apply, hy, hz, Pi.add_apply, add_mul]
    rfl
  | hr r y hy =>
    simp only [map_smul, LinearMap.smul_apply, hy, Pi.smul_apply, smul_mul_assoc]
    rfl
  | ht i hi y hy =>
    rw [map_mul, Module.End.mul_apply, hy, action_t hs hi, Module.End.mul_apply]
    exact funext fun p => (mul_assoc _ _ _).symm
  | hg i hi y hy => rw [map_mul, Module.End.mul_apply, hy, action_g hs (Nat.lt_of_succ_lt_succ hi),
      actG_mul, Module.End.mul_apply]

end Action

/-! ### The group algebra of the cyclic group -/

variable (P) in
/-- The group algebra over `Y_n` of the cyclic group of order `d`. -/
abbrev Cyc (n : ℕ) : Type _ := AddMonoidAlgebra (Y P {i | i < n}) (ZMod P.d)

variable (P) in
/-- The generator of the cyclic group. -/
noncomputable def T (n : ℕ) : Cyc P n := AddMonoidAlgebra.single 1 1

variable (P) in
/-- The inclusion of `Y_n` in the group algebra. -/
noncomputable def ι (n : ℕ) : Y P {i | i < n} →ₐ[R] Cyc P n :=
  AddMonoidAlgebra.singleZeroAlgHom

theorem T_pow (n k : ℕ) : T P n ^ k = AddMonoidAlgebra.single (k : ZMod P.d) 1 := by
  rw [T, AddMonoidAlgebra.single_pow, one_pow, nsmul_one]

theorem isExt (n : ℕ) :
    IsExt P n (fun i => ι P n (t P _ i)) (fun i => ι P n (g P _ i)) (T P n) where
  fam := (isFamily P _).map _
  pow := by
    rw [T_pow, ZMod.natCast_self]
    rfl
  comm x := by
    induction x using AddMonoidAlgebra.induction_linear with
    | zero => rw [mul_zero, zero_mul]
    | add x y hx hy => rw [mul_add, add_mul, hx, hy]
    | single k a =>
      rw [T, AddMonoidAlgebra.single_mul_single, AddMonoidAlgebra.single_mul_single, one_mul,
        mul_one, add_comm]

end YokonumaMarkov
