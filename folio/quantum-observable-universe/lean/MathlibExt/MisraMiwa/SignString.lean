import MathlibExt.MisraMiwa.Strings
import MathlibExt.UqSl2Modules
import Mathlib.LinearAlgebra.Finsupp.Supported

/-!
# Strings of sign configurations

A set `X` of configurations carries signs `w s x ∈ {1, 0, -1}` at the places `x ∈ ℤ` and flips:
where `w s p ≠ 0`, `flip p s` has the opposite sign at `p` and the same signs elsewhere. Partitions
are an example, for the signature of a residue `i`.

On the free module over `X`, over a commutative ring `R` with a unit `q`, the operators

  `F s = ∑ q^{∑_{x < p} w s x} flip p s`   over the places `p` with sign `1`,
  `E s = ∑ q^{-∑_{x > p} w s x} flip p s`  over the places `p` with sign `-1`

are those of `U_q(sl₂)` on a tensor power of the two-dimensional module. The main theorem
`exists_str` puts each `s` on a string `u₀, …, u_ℓ` with `F u_j = [j+1] u_{j+1}`, `E u₀ = 0`,
`E u_{j+1} = [ℓ-j] u_j`, such that `u_j` is congruent modulo `q` to a configuration `b_j`. The step
from `b_j` to `b_{j+1}` is the signature rule. The coefficients of `u_j` are polynomials in `q`.

The proof adds one place at a time. If the new place `c` has sign `1` in a string `u` of length `ℓ`,
and `u'` is `u` with the sign at `c` reversed, the two new strings are

  `q^j u_j + u'_{j-1}`, `0 ≤ j ≤ ℓ+1`,  and  `q^j [j+1] u_{j+1} - q^ℓ [ℓ-j] u'_j`, `0 ≤ j < ℓ`.

-- Ref: [misra-miwa1990] K. C. Misra, T. Miwa, Crystal base for the basic representation of
--   U_q(sl^(n)), Comm. Math. Phys. 134 (1990)
-/

set_option autoImplicit false

namespace MisraMiwa

open Finset UqSl2Mod

/-- Configurations of signs on the integer line, with flips and a weight. -/
structure Flips (X Λ : Type*) [AddCommGroup Λ] where
  /-- the sign at a place -/
  w : X → ℤ → ℤ
  /-- the configuration with the sign at a place reversed -/
  flip : ℤ → X → X
  /-- the weight -/
  wt : X → Λ
  /-- the simple root -/
  α : Λ
  val : ∀ s x, w s x = 1 ∨ w s x = 0 ∨ w s x = -1
  flip_self : ∀ {s p}, w s p ≠ 0 → w (flip p s) p = -w s p
  flip_other : ∀ {s p x}, w s p ≠ 0 → x ≠ p → w (flip p s) x = w s x
  flip_flip : ∀ {s p}, w s p ≠ 0 → flip p (flip p s) = s
  flip_comm : ∀ {s p p'}, p ≠ p' → w s p ≠ 0 → w s p' ≠ 0 → flip p (flip p' s) = flip p' (flip p s)
  wt_flip : ∀ {s p}, w s p ≠ 0 → wt (flip p s) = wt s - w s p • α

namespace Flips

variable {X Λ : Type*} [AddCommGroup Λ] (D : Flips X Λ)

/-- The place `p` carries the first remaining `1` among the places `m ≤ x < n`. -/
structure IsLowIn (w : ℤ → ℤ) (m n p : ℤ) : Prop where
  ge : m ≤ p
  lt : p < n
  val : w p = 1
  left : ∀ a, m ≤ a → a ≤ p → part w a p ≤ 0
  right : ∀ b, p < b → b ≤ n → 0 < part w p b

/-- The least initial sum of `w` on `m ≤ x < n` is `-a`. -/
def IsEpsIn (w : ℤ → ℤ) (m n : ℤ) (a : ℕ) : Prop :=
  (∀ c, m ≤ c → c ≤ n → -(a : ℤ) ≤ part w m c) ∧ ∃ c, m ≤ c ∧ c ≤ n ∧ part w m c = -a

section Signs

variable {w w' : ℤ → ℤ} {c n p : ℤ} {a : ℕ}

theorem part_cons (hc : c < n) : part w c n = w c + part w (c + 1) n := by
  rw [← part_add w (by omega : c ≤ c + 1) (by omega), part_one]

theorem IsEpsIn.cons_le (hcn : c < n) (h : IsEpsIn w (c + 1) n a) {b : ℕ}
    (hb : -(b : ℤ) = min 0 (w c - a)) : IsEpsIn w c n b := by
  constructor
  · intro x h1 h2
    rcases h1.eq_or_lt with rfl | h1
    · simp
    · rw [part_cons h1]; have := h.1 x (by omega) h2; omega
  · obtain ⟨x, h1, h2, h3⟩ := h.2
    rcases le_total 0 (w c - a) with h4 | h4
    · exact ⟨c, le_rfl, hcn.le, by rw [part_self]; omega⟩
    · exact ⟨x, by omega, h2, by rw [part_cons (by omega), h3]; omega⟩

theorem IsLowIn.cons (h : IsLowIn w (c + 1) n p) (hw : w c ≤ 0) : IsLowIn w c n p where
  ge := by have := h.ge; omega
  lt := h.lt
  val := h.val
  left x h1 h2 := by
    rcases h1.eq_or_lt with rfl | h1
    · rw [part_cons (by have := h.ge; omega)]
      have := h.left (c + 1) le_rfl h.ge; omega
    · exact h.left x (by omega) h2
  right := h.right

theorem IsLowIn.cons_one (h : IsLowIn w (c + 1) n p) (hw : w c ≤ 1) (he : IsEpsIn w (c + 1) n a)
    (ha : 0 < a) : IsLowIn w c n p where
  ge := by have := h.ge; omega
  lt := h.lt
  val := h.val
  left x h1 h2 := by
    rcases h1.eq_or_lt with rfl | h1
    · rw [part_cons (by have := h.ge; omega)]
      obtain ⟨y, h3, h4, h5⟩ := he.2
      rcases le_or_gt y p with h6 | h6
      · have := part_add w h3 h6
        have := h.left y h3 h6; omega
      · have := part_add w h.ge h6.le
        have := h.right y h6 h4; omega
    · exact h.left x (by omega) h2
  right := h.right

theorem isLowIn_self (hcn : c < n) (hw : w c = 1) (he : IsEpsIn w (c + 1) n 0) :
    IsLowIn w c n c where
  ge := le_rfl
  lt := hcn
  val := hw
  left x h1 h2 := by obtain rfl := le_antisymm h1 h2; simp
  right x h1 h2 := by
    rw [part_cons h1]; have := he.1 x (by omega) h2; push_cast at this; omega

theorem IsLowIn.congr (h : IsLowIn w c n p) (hw : ∀ x, c ≤ x → w x = w' x) : IsLowIn w' c n p where
  ge := h.ge
  lt := h.lt
  val := hw p h.ge ▸ h.val
  left x h1 h2 := by rw [← part_congr fun y h3 _ => hw y (by omega)]; exact h.left x h1 h2
  right x h1 h2 := by
    rw [← part_congr fun y h3 _ => hw y (by have := h.ge; omega)]; exact h.right x h1 h2

theorem IsEpsIn.congr (h : IsEpsIn w c n a) (hw : ∀ x, c ≤ x → w x = w' x) : IsEpsIn w' c n a := by
  have e : ∀ x, part w c x = part w' c x := fun x => part_congr fun y h3 _ => hw y h3
  exact ⟨fun x h1 h2 => e x ▸ h.1 x h1 h2, by simpa only [e] using h.2⟩

theorem IsLowIn.isLow (h : IsLowIn w c n p) (hs : Supp w c n) : IsLow w p where
  val := h.val
  left x hx := by
    rcases le_total c x with h1 | h1
    · exact h.left x h1 hx
    · rw [← part_add w h1 h.ge, part_eq_zero fun y _ hy => hs.left y hy, zero_add]
      exact h.left c le_rfl h.ge
  right x hx := by
    rcases le_total x n with h1 | h1
    · exact h.right x hx h1
    · rw [← part_add w h.lt.le h1, part_eq_zero (a := n) fun y hy _ => hs.right y hy, add_zero]
      exact h.right n h.lt le_rfl

/-- If the least initial sum is the total sum, no `1` remains. -/
theorem IsEpsIn.not_isLow (h : IsEpsIn w c n a) (hs : Supp w c n) (ht : part w c n = -a) :
    ¬ IsLow w p := fun hp => by
  have h1 : c ≤ p := by
    by_contra h1
    have := hs.left p (by omega); rw [hp.val] at this; omega
  have h2 : p < n := by
    by_contra h2
    have := hs.right p (by omega); rw [hp.val] at this; omega
  have h3 := hp.right n h2
  have h4 := part_add w h1 h2.le
  have := h.1 p h1 h2.le
  omega

end Signs

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The power `q^n`, `n ∈ ℤ`. -/
def pw (n : ℤ) : R := ((q ^ n : Rˣ) : R)

theorem pw_add (m n : ℤ) : pw q (m + n) = pw q m * pw q n := by
  rw [pw, pw, pw, zpow_add, Units.val_mul]

theorem pw_zero : pw q 0 = 1 := by simp [pw]
theorem pw_one : pw q 1 = (q : R) := by simp [pw]
theorem pw_neg_one : pw q (-1) = ((q⁻¹ : Rˣ) : R) := by simp [pw]
theorem pw_nat (n : ℕ) : pw q n = (q : R) ^ n := by simp [pw]
theorem pw_neg_nat (n : ℕ) : pw q (-n) = ((q⁻¹ : Rˣ) : R) ^ n := by
  rw [pw, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]

/-- The operator that flips the sign at `p`, with a coefficient. -/
def mv (p : ℤ) (g : X → R) : (X →₀ R) →ₗ[R] (X →₀ R) :=
  Finsupp.lsum ℕ fun s => (g s • LinearMap.id).smulRight (Finsupp.single (D.flip p s) (1 : R))

theorem mv_single (p : ℤ) (g : X → R) (s : X) :
    D.mv p g (Finsupp.single s 1) = g s • Finsupp.single (D.flip p s) 1 := by
  simp [mv]

/-- `F` on the places `m ≤ x < n`. -/
def lower (m n : ℤ) : (X →₀ R) →ₗ[R] (X →₀ R) :=
  ∑ p ∈ Ico m n, D.mv p fun s => if D.w s p = 1 then pw q (part (D.w s) m p) else 0

/-- `E` on the places `m ≤ x < n`. -/
def raise (m n : ℤ) : (X →₀ R) →ₗ[R] (X →₀ R) :=
  ∑ p ∈ Ico m n, D.mv p fun s => if D.w s p = -1 then pw q (-part (D.w s) (p + 1) n) else 0

/-- The flip at `c`. -/
def fl (c : ℤ) : (X →₀ R) →ₗ[R] (X →₀ R) := D.mv c fun s => if D.w s c = 0 then 0 else 1

theorem lower_single (m n : ℤ) (s : X) : D.lower q m n (Finsupp.single s 1) =
    ∑ p ∈ Ico m n, (if D.w s p = 1 then pw q (part (D.w s) m p) else 0) •
      Finsupp.single (D.flip p s) (1 : R) := by
  rw [lower, LinearMap.sum_apply]; exact sum_congr rfl fun p _ => D.mv_single p _ s

theorem raise_single (m n : ℤ) (s : X) : D.raise q m n (Finsupp.single s 1) =
    ∑ p ∈ Ico m n, (if D.w s p = -1 then pw q (-part (D.w s) (p + 1) n) else 0) •
      Finsupp.single (D.flip p s) (1 : R) := by
  rw [raise, LinearMap.sum_apply]; exact sum_congr rfl fun p _ => D.mv_single p _ s

theorem fl_single {c : ℤ} {s : X} (h : D.w s c ≠ 0) :
    D.fl c (Finsupp.single s (1 : R)) = Finsupp.single (D.flip c s) 1 := by
  rw [fl, mv_single, if_neg h, one_smul]

theorem Ico_cons {c n : ℤ} (h : c < n) : Ico c n = insert c (Ico (c + 1) n) := by
  ext x; simp only [mem_insert, mem_Ico]; omega

/-- Two linear maps agree on a vector when they agree on the configurations that occur. -/
theorem eq_on {S : Set X} {f g : (X →₀ R) →ₗ[R] (X →₀ R)}
    (h : ∀ s ∈ S, f (Finsupp.single s 1) = g (Finsupp.single s 1)) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R S) : f x = g x := by
  rw [Finsupp.supported_eq_span_single] at hx
  induction hx using Submodule.span_induction with
  | mem _ hx => obtain ⟨s, hs, rfl⟩ := hx; exact h s hs
  | zero => simp
  | add _ _ _ _ h1 h2 => rw [map_add, map_add, h1, h2]
  | smul r _ _ h1 => rw [map_smul, map_smul, h1]

theorem eq_all {f g : (X →₀ R) →ₗ[R] (X →₀ R)}
    (h : ∀ s, f (Finsupp.single s 1) = g (Finsupp.single s 1)) : f = g :=
  LinearMap.ext fun x => eq_on (S := Set.univ) (fun s _ => h s) (by simp)

/-- The configurations with sign `ε` at `c`. -/
def at' (c ε : ℤ) : Set X := {s | D.w s c = ε}

variable {c n : ℤ}

theorem lower_of_one (hcn : c < n) {x : X →₀ R} (hx : x ∈ Finsupp.supported R R (D.at' c 1)) :
    D.lower q c n x = (q : R) • D.lower q (c + 1) n x + D.fl c x := by
  refine eq_on (f := D.lower q c n) (g := (q : R) • D.lower q (c + 1) n + D.fl c)
    (fun s hs => ?_) hx
  have hs : D.w s c = 1 := hs
  rw [LinearMap.add_apply, LinearMap.smul_apply, lower_single, lower_single, Ico_cons hcn,
    sum_insert (by simp), if_pos hs, part_self, pw_zero, one_smul, D.fl_single (by omega), add_comm,
    smul_sum]
  congr 1
  refine sum_congr rfl fun p hp => ?_
  rw [part_cons (by rw [mem_Ico] at hp; omega), hs, pw_add, pw_one, smul_smul]
  split_ifs <;> simp

theorem lower_of_neg_one (hcn : c < n) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R (D.at' c (-1))) :
    D.lower q c n x = ((q⁻¹ : Rˣ) : R) • D.lower q (c + 1) n x := by
  refine eq_on (f := D.lower q c n) (g := ((q⁻¹ : Rˣ) : R) • D.lower q (c + 1) n)
    (fun s hs => ?_) hx
  have hs : D.w s c = -1 := hs
  rw [LinearMap.smul_apply, lower_single, lower_single, Ico_cons hcn,
    sum_insert (by simp), if_neg (by omega), zero_smul, zero_add, smul_sum]
  refine sum_congr rfl fun p hp => ?_
  rw [part_cons (by rw [mem_Ico] at hp; omega), hs, pw_add, pw_neg_one, smul_smul]
  split_ifs <;> simp

theorem lower_of_zero (hcn : c < n) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R (D.at' c 0)) :
    D.lower q c n x = D.lower q (c + 1) n x := by
  refine eq_on (f := D.lower q c n) (g := D.lower q (c + 1) n) (fun s hs => ?_) hx
  have hs : D.w s c = 0 := hs
  rw [lower_single, lower_single, Ico_cons hcn, sum_insert (by simp), if_neg (by omega),
    zero_smul, zero_add]
  refine sum_congr rfl fun p hp => ?_
  rw [part_cons (by rw [mem_Ico] at hp; omega), hs, zero_add]

theorem raise_of_ne (hcn : c < n) {ε : ℤ} (hε : ε ≠ -1) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R (D.at' c ε)) :
    D.raise q c n x = D.raise q (c + 1) n x := by
  refine eq_on (f := D.raise q c n) (g := D.raise q (c + 1) n) (fun s hs => ?_) hx
  have hs : D.w s c = ε := hs
  rw [raise_single, raise_single, Ico_cons hcn, sum_insert (by simp), if_neg (by omega),
    zero_smul, zero_add]

/-- `F` on the places beyond `c` commutes with the flip at `c`. -/
theorem lower_fl (x : X →₀ R) :
    D.lower q (c + 1) n (D.fl c x) = D.fl c (D.lower q (c + 1) n x) := by
  suffices h : D.lower q (c + 1) n ∘ₗ D.fl (R := R) c = D.fl c ∘ₗ D.lower q (c + 1) n from
    LinearMap.congr_fun h x
  refine eq_all fun s => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, lower_single, map_sum]
  by_cases h : D.w s c = 0
  · rw [fl, mv_single, if_pos h, zero_smul, map_zero]
    refine (sum_eq_zero fun p hp => ?_).symm
    split_ifs with h1
    · rw [map_smul, mv_single, D.flip_other (by omega) (by rw [mem_Ico] at hp; omega), if_pos h,
        zero_smul, smul_zero]
    · rw [zero_smul, map_zero]
  · rw [D.fl_single h, lower_single]
    refine sum_congr rfl fun p hp => ?_
    have hpc : p ≠ c := by rw [mem_Ico] at hp; omega
    rw [D.flip_other h hpc, part_congr (w := D.w (D.flip c s)) (w' := D.w s) fun x h1 _ =>
      D.flip_other h (by omega)]
    split_ifs with h1
    · rw [map_smul, D.fl_single (by rwa [D.flip_other (by omega) hpc.symm]),
        D.flip_comm hpc (by omega) h]
    · rw [zero_smul, zero_smul, map_zero]

theorem raise_fl (x : X →₀ R) :
    D.raise q (c + 1) n (D.fl c x) = D.fl c (D.raise q (c + 1) n x) := by
  suffices h : D.raise q (c + 1) n ∘ₗ D.fl (R := R) c = D.fl c ∘ₗ D.raise q (c + 1) n from
    LinearMap.congr_fun h x
  refine eq_all fun s => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, raise_single, map_sum]
  by_cases h : D.w s c = 0
  · rw [fl, mv_single, if_pos h, zero_smul, map_zero]
    refine (sum_eq_zero fun p hp => ?_).symm
    split_ifs with h1
    · rw [map_smul, mv_single, D.flip_other (by omega) (by rw [mem_Ico] at hp; omega), if_pos h,
        zero_smul, smul_zero]
    · rw [zero_smul, map_zero]
  · rw [D.fl_single h, raise_single]
    refine sum_congr rfl fun p hp => ?_
    have hpc : p ≠ c := by rw [mem_Ico] at hp; omega
    rw [D.flip_other h hpc, part_congr (w := D.w (D.flip c s)) (w' := D.w s) fun x h1 _ =>
      D.flip_other h (by rw [mem_Ico] at hp; omega)]
    split_ifs with h1
    · rw [map_smul, D.fl_single (by rwa [D.flip_other (by omega) hpc.symm]),
        D.flip_comm hpc (by omega) h]
    · rw [zero_smul, zero_smul, map_zero]

/-- `E` on a vector whose sign at `c` was reversed from `1` to `-1`. -/
theorem raise_fl_of_one (hcn : c < n) {k : ℤ} {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R {s | D.w s c = 1 ∧ part (D.w s) (c + 1) n = k}) :
    D.raise q c n (D.fl c x) = D.fl c (D.raise q (c + 1) n x) + pw q (-k) • x := by
  rw [← raise_fl]
  refine eq_on (f := D.raise q c n ∘ₗ D.fl c)
    (g := D.raise q (c + 1) n ∘ₗ D.fl c + pw q (-k) • LinearMap.id) (fun s hs => ?_) hx
  have h0 : D.w s c ≠ 0 := by rw [hs.1]; decide
  rw [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.smul_apply,
    LinearMap.id_apply, D.fl_single h0, raise_single, raise_single, Ico_cons hcn,
    sum_insert (by simp), if_pos (by rw [D.flip_self h0, hs.1]), D.flip_flip h0, add_comm,
    part_congr (w := D.w (D.flip c s)) (w' := D.w s) fun x h1 _ => D.flip_other h0 (by omega),
    hs.2]

/-! ### Strings -/

variable (A : Subring R)

/-- The vectors whose coefficients lie in `q A`. -/
def qL : Submodule A (X →₀ R) where
  carrier := {x | ∀ s, ∃ a ∈ A, x s = q * a}
  zero_mem' s := ⟨0, A.zero_mem, by simp⟩
  add_mem' {x y} hx hy s := by
    obtain ⟨a, ha, h1⟩ := hx s
    obtain ⟨b, hb, h2⟩ := hy s
    exact ⟨a + b, A.add_mem ha hb, by rw [Finsupp.add_apply, h1, h2, mul_add]⟩
  smul_mem' r x hx s := by
    obtain ⟨a, ha, h1⟩ := hx s
    exact ⟨r * a, A.mul_mem r.2 ha, by
      rw [Finsupp.smul_apply, h1, Subring.smul_def, smul_eq_mul]; ring⟩

/-- The configurations that occur at the step `j` of a string of length `ℓ`: outside `m ≤ x < n`
the signs are those of `s₀`, and the weight is `ν - j α`. -/
def cls (m n : ℤ) (s₀ : X) (ν : Λ) (ℓ j : ℕ) : Set X :=
  {s | (∀ x, x < m ∨ n ≤ x → D.w s x = D.w s₀ x) ∧ part (D.w s) m n = ℓ - 2 * j ∧
    D.wt s = ν - j • D.α}

/-- A string of length `ℓ`, congruent modulo `q` to configurations `b₀, …, b_ℓ`. -/
structure Str (m n : ℤ) (s₀ : X) (ν : Λ) (ℓ : ℕ) (u : ℕ → X →₀ R) (b : ℕ → X) : Prop where
  mem : ∀ j, u j ∈ Finsupp.supported R R (D.cls m n s₀ ν ℓ j)
  top : ∀ j, ℓ < j → u j = 0
  F : ∀ j, D.lower q m n (u j) = qInt q (j + 1) • u (j + 1)
  E0 : D.raise q m n (u 0) = 0
  E : ∀ j i, j + i = ℓ → D.raise q m n (u (j + 1)) = (qInt q i : R) • u j
  b_mem : ∀ j ≤ ℓ, b j ∈ D.cls m n s₀ ν ℓ j
  cong : ∀ j ≤ ℓ, u j - Finsupp.single (b j) 1 ∈ qL (X := X) q A
  eps : ∀ j ≤ ℓ, IsEpsIn (D.w (b j)) m n j
  low : ∀ j < ℓ, ∃ p, IsLowIn (D.w (b j)) m n p ∧ b (j + 1) = D.flip p (b j)

variable {q A}

theorem q_smul_mem {x : X →₀ R} (hx : ∀ s, x s ∈ A) :
    (q : R) • x ∈ qL (X := X) q A := fun s => ⟨x s, hx s, by simp⟩

theorem mem_of_qL (hq : (q : R) ∈ A) {x : X →₀ R} (hx : x ∈ qL (X := X) q A) (s : X) :
    x s ∈ A := by
  obtain ⟨a, ha, h⟩ := hx s
  rw [h]; exact A.mul_mem hq ha

theorem fl_apply {s₀ : X} (h0 : D.w s₀ c ≠ 0) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R (D.at' c (D.w s₀ c))) (s : X) :
    D.fl c x s = if D.w s c = -D.w s₀ c then x (D.flip c s) else 0 := by
  rw [Finsupp.supported_eq_span_single] at hx
  induction hx using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨t, ht, rfl⟩ := hx
    have ht : D.w t c = D.w s₀ c := ht
    have h1 : D.w t c ≠ 0 := ht ▸ h0
    beta_reduce
    rw [D.fl_single h1]
    by_cases h2 : D.flip c t = s
    · subst h2
      rw [Finsupp.single_eq_same, if_pos (by rw [D.flip_self h1, ht]), D.flip_flip h1,
        Finsupp.single_eq_same]
    · rw [Finsupp.single_eq_of_ne (Ne.symm h2)]
      split_ifs with h3
      · rw [Finsupp.single_eq_of_ne]
        rintro rfl
        exact h2 (D.flip_flip (by rw [h3]; omega))
      · rfl
  | zero => simp
  | add _ _ _ _ h1 h2 =>
    rw [map_add, Finsupp.add_apply, h1, h2]; split_ifs <;> simp
  | smul r _ _ h1 =>
    rw [map_smul, Finsupp.smul_apply, h1]; split_ifs <;> simp

theorem fl_supported {S T : Set X} (h : ∀ s ∈ S, D.w s c ≠ 0 → D.flip c s ∈ T) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R S) : D.fl c x ∈ Finsupp.supported R R T := by
  rw [Finsupp.supported_eq_span_single] at hx
  induction hx using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨s, hs, rfl⟩ := hx
    beta_reduce
    by_cases h1 : D.w s c = 0
    · rw [fl, mv_single, if_pos h1, zero_smul]; exact Submodule.zero_mem _
    · rw [D.fl_single h1]; exact Finsupp.single_mem_supported R _ (h s hs h1)
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [map_smul]; exact Submodule.smul_mem _ _ h1

/-- `q^i [i+1] = 1 + q² + ⋯ + q^{2i}`. -/
theorem pow_mul_qInt (i : ℕ) : (q : R) ^ (i + 1) * qInt q (i + 1) =
    q + (q : R) ^ 2 * ((q : R) ^ i * qInt q i) := by
  rw [qInt_succ', mul_add]
  have : (q : R) ^ (i + 1) * ((q⁻¹ : Rˣ) : R) ^ i = q := by
    rw [pow_succ', mul_assoc, ← mul_pow, Units.mul_inv, one_pow, mul_one]
  rw [this]; ring

theorem exists_qInt (hq : (q : R) ∈ A) (i : ℕ) : ∃ a ∈ A, (q : R) ^ i * qInt q i = q * a := by
  induction i with
  | zero => exact ⟨0, A.zero_mem, by simp⟩
  | succ i ih =>
    obtain ⟨a, ha, h⟩ := ih
    exact ⟨1 + q * (q * a), A.add_mem A.one_mem (A.mul_mem hq (A.mul_mem hq ha)), by
      rw [pow_mul_qInt, h]; ring⟩

theorem exists_qInt' (hq : (q : R) ∈ A) (i : ℕ) :
    ∃ a ∈ A, (q : R) ^ i * qInt q (i + 1) = 1 + q * a := by
  obtain ⟨a, ha, h⟩ := exists_qInt hq i
  refine ⟨q * a, A.mul_mem hq ha, ?_⟩
  have e := pow_mul_qInt (q := q) i
  rw [h] at e
  have : (q : R) * ((q : R) ^ i * qInt q (i + 1)) = q * (1 + q * (q * a)) := by
    rw [← mul_assoc, ← pow_succ', e]; ring
  exact q.isUnit.mul_left_cancel this

section Cls

variable {s₀ s : X} {ν : Λ} {ℓ j : ℕ}

theorem cls_cons (hcn : c < n) (h1 : D.w s₀ c = 1) (hs : s ∈ D.cls (c + 1) n s₀ ν ℓ j) :
    s ∈ D.cls c n s₀ ν (ℓ + 1) j :=
  ⟨fun x hx => hs.1 x (by omega), by
    rw [part_cons hcn, hs.1 c (.inl (by omega)), h1, hs.2.1]; push_cast; ring, hs.2.2⟩

theorem cls_flip (hcn : c < n) (h1 : D.w s₀ c = 1) (hs : s ∈ D.cls (c + 1) n s₀ ν ℓ j) :
    D.flip c s ∈ D.cls c n s₀ ν (ℓ + 1) (j + 1) := by
  have h2 : D.w s c = 1 := by rw [hs.1 c (.inl (by omega)), h1]
  have h3 : D.w s c ≠ 0 := by omega
  refine ⟨fun x hx => by rw [D.flip_other h3 (by omega), hs.1 x (by omega)], ?_, ?_⟩
  · rw [part_cons hcn, D.flip_self h3, h2,
      part_congr (w' := D.w s) fun x hx _ => D.flip_other h3 (by omega), hs.2.1]
    push_cast; ring
  · rw [D.wt_flip h3, hs.2.2, h2, add_smul, one_smul, one_smul]; abel

theorem cls_shift (hs : s ∈ D.cls c n s₀ ν (ℓ + 2) (j + 1)) : s ∈ D.cls c n s₀ (ν - D.α) ℓ j :=
  ⟨hs.1, by rw [hs.2.1]; push_cast; ring, by rw [hs.2.2, add_smul, one_smul]; abel⟩

end Cls

namespace Str

variable {D} {s₀ : X} {ν : Λ} {ℓ : ℕ} {u : ℕ → X →₀ R} {b : ℕ → X}

theorem mem_at (h : D.Str q A (c + 1) n s₀ ν ℓ u b) (j : ℕ) :
    u j ∈ Finsupp.supported R R (D.at' c (D.w s₀ c)) :=
  Finsupp.supported_mono (fun _ hs => hs.1 c (.inl (by omega))) (h.mem j)

theorem coeff_mem (h : D.Str q A c n s₀ ν ℓ u b) (hq : (q : R) ∈ A) (j : ℕ) (s : X) :
    u j s ∈ A := by
  rcases le_or_gt j ℓ with hj | hj
  · have h1 := mem_of_qL hq (h.cong j hj) s
    rw [Finsupp.sub_apply] at h1
    have h2 : Finsupp.single (b j) (1 : R) s ∈ A := by
      by_cases e : s = b j
      · rw [e, Finsupp.single_eq_same]; exact A.one_mem
      · rw [Finsupp.single_eq_of_ne e]; exact A.zero_mem
    simpa using A.add_mem h1 h2
  · rw [h.top j hj]; exact A.zero_mem

/-- A place without sign changes nothing. -/
theorem of_zero (hcn : c < n) (h : D.Str q A (c + 1) n s₀ ν ℓ u b) (h0 : D.w s₀ c = 0) :
    D.Str q A c n s₀ ν ℓ u b := by
  have hc : ∀ j, D.cls (c + 1) n s₀ ν ℓ j ⊆ D.cls c n s₀ ν ℓ j := fun j s hs =>
    ⟨fun x hx => hs.1 x (by omega), by
      rw [part_cons hcn, hs.1 c (.inl (by omega)), h0, zero_add, hs.2.1], hs.2.2⟩
  have hu : ∀ j, u j ∈ Finsupp.supported R R (D.at' c 0) := fun j => h0 ▸ h.mem_at j
  have hb : ∀ j ≤ ℓ, D.w (b j) c = 0 := fun j hj => by
    rw [(h.b_mem j hj).1 c (.inl (by omega)), h0]
  exact
    { mem := fun j => Finsupp.supported_mono (hc j) (h.mem j)
      top := h.top
      F := fun j => by rw [D.lower_of_zero q hcn (hu j), h.F]
      E0 := by rw [D.raise_of_ne q hcn (by decide) (hu 0), h.E0]
      E := fun j i hji => by rw [D.raise_of_ne q hcn (by decide) (hu _), h.E j i hji]
      b_mem := fun j hj => hc j (h.b_mem j hj)
      cong := h.cong
      eps := fun j hj => (h.eps j hj).cons_le hcn (by rw [hb j hj]; omega)
      low := fun j hj => by
        obtain ⟨p, hp, e⟩ := h.low j hj
        exact ⟨p, hp.cons (hb j hj.le).le, e⟩ }

/-- The string with the sign at `c` reversed. -/
theorem flip (h : D.Str q A (c + 1) n s₀ ν ℓ u b) (h0 : D.w s₀ c ≠ 0) :
    D.Str q A (c + 1) n (D.flip c s₀) (ν - D.w s₀ c • D.α) ℓ (fun j => D.fl c (u j))
      fun j => D.flip c (b j) := by
  have hc : ∀ j, ∀ s ∈ D.cls (c + 1) n s₀ ν ℓ j,
      D.flip c s ∈ D.cls (c + 1) n (D.flip c s₀) (ν - D.w s₀ c • D.α) ℓ j := fun j s hs => by
    have h1 : D.w s c = D.w s₀ c := hs.1 c (.inl (by omega))
    have h2 : D.w s c ≠ 0 := h1 ▸ h0
    refine ⟨fun x hx => ?_, ?_, ?_⟩
    · by_cases hxc : x = c
      · subst hxc; rw [D.flip_self h2, D.flip_self h0, h1]
      · rw [D.flip_other h2 hxc, D.flip_other h0 hxc, hs.1 x hx]
    · rw [part_congr (w' := D.w s) fun x hx _ => D.flip_other h2 (by omega), hs.2.1]
    · rw [D.wt_flip h2, hs.2.2, h1]; abel
  have hw : ∀ j ≤ ℓ, ∀ x, c + 1 ≤ x → D.w (b j) x = D.w (D.flip c (b j)) x := fun j hj x hx =>
    (D.flip_other (by rwa [(h.b_mem j hj).1 c (.inl (by omega))]) (by omega)).symm
  exact
    { mem := fun j => D.fl_supported (fun s hs _ => hc j s hs) (h.mem j)
      top := fun j hj => by rw [h.top j hj, map_zero]
      F := fun j => by rw [lower_fl, h.F, map_smul]
      E0 := by rw [raise_fl, h.E0, map_zero]
      E := fun j i hji => by rw [raise_fl, h.E j i hji, map_smul]
      b_mem := fun j hj => hc j _ (h.b_mem j hj)
      cong := fun j hj s => by
        have h1 : D.w (b j) c = D.w s₀ c := (h.b_mem j hj).1 c (.inl (by omega))
        rw [← D.fl_single (by rwa [h1]), ← map_sub, D.fl_apply h0 (Submodule.sub_mem _ (h.mem_at j)
          (Finsupp.single_mem_supported R _ h1))]
        split_ifs
        · exact h.cong j hj _
        · exact ⟨0, A.zero_mem, by simp⟩
      eps := fun j hj => (h.eps j hj).congr (hw j hj)
      low := fun j hj => by
        obtain ⟨p, hp, e⟩ := h.low j hj
        have h1 : D.w (b j) c ≠ 0 := by rwa [(h.b_mem j hj.le).1 c (.inl (by omega))]
        exact ⟨p, hp.congr (hw j hj.le), by
          rw [e, D.flip_comm (by have := hp.ge; omega) h1 (by rw [hp.val]; decide)]⟩ }

theorem w_b (h : D.Str q A (c + 1) n s₀ ν ℓ u b) {j : ℕ} (hj : j ≤ ℓ) :
    D.w (b j) c = D.w s₀ c := (h.b_mem j hj).1 c (.inl (by omega))

/-- `E` on the string with the sign at `c` reversed from `1`. -/
theorem raise_fl (hcn : c < n) (h : D.Str q A (c + 1) n s₀ ν ℓ u b) (h1 : D.w s₀ c = 1) (j : ℕ) :
    D.raise q c n (D.fl c (u j)) =
      D.fl c (D.raise q (c + 1) n (u j)) + pw q (-(ℓ - 2 * j)) • u j :=
  D.raise_fl_of_one q hcn (Finsupp.supported_mono (fun s (hs : s ∈ D.cls (c + 1) n s₀ ν ℓ j) =>
    show _ ∧ _ from ⟨(hs.1 c (.inl (by omega))).trans h1, hs.2.1⟩) (h.mem j))

theorem lower_u (hcn : c < n) (h : D.Str q A (c + 1) n s₀ ν ℓ u b) (h1 : D.w s₀ c = 1) (j : ℕ) :
    D.lower q c n (u j) = ((q : R) * qInt q (j + 1)) • u (j + 1) + D.fl c (u j) := by
  rw [D.lower_of_one q hcn (h1 ▸ h.mem_at j), h.F, smul_smul]

theorem lower_fu (hcn : c < n) (h : D.Str q A (c + 1) n s₀ ν ℓ u b) (h1 : D.w s₀ c = 1) (j : ℕ) :
    D.lower q c n (D.fl c (u j)) = (((q⁻¹ : Rˣ) : R) * qInt q (j + 1)) • D.fl c (u (j + 1)) := by
  rw [D.lower_of_neg_one q hcn, lower_fl, h.F, map_smul, smul_smul]
  refine D.fl_supported (fun s hs h2 => ?_) (h.mem_at j)
  have hs : D.w s c = D.w s₀ c := hs
  show D.w (D.flip c s) c = -1
  rw [D.flip_self h2, hs, h1]

theorem raise_u (hcn : c < n) (h : D.Str q A (c + 1) n s₀ ν ℓ u b) (h1 : D.w s₀ c = 1) (j : ℕ) :
    D.raise q c n (u j) = D.raise q (c + 1) n (u j) :=
  D.raise_of_ne q hcn (by decide : (1 : ℤ) ≠ -1) (h1 ▸ h.mem_at j)

/-- The first new string: `q^j u_j + u'_{j-1}`. -/
theorem long (hq : (q : R) ∈ A) (hcn : c < n) (h : D.Str q A (c + 1) n s₀ ν ℓ u b)
    (h1 : D.w s₀ c = 1) : D.Str q A c n s₀ ν (ℓ + 1)
      (fun j => (q : R) ^ j • u j + match j with | 0 => 0 | j + 1 => D.fl c (u j))
      fun j => match j with | 0 => b 0 | j + 1 => D.flip c (b j) := by
  have h0 : D.w s₀ c ≠ 0 := by omega
  have hf := h.flip h0
  have hfb : ∀ j ≤ ℓ, D.w (D.flip c (b j)) c = -1 := fun j hj => by
    rw [D.flip_self (by rwa [h.w_b hj]), h.w_b hj, h1]
  exact
    { mem := fun j => by
        have hu := Finsupp.supported_mono (R := R) (s := D.cls (c + 1) n s₀ ν ℓ j)
          (fun _ hs => D.cls_cons hcn h1 hs) (h.mem j)
        cases j with
        | zero => simpa using hu
        | succ i =>
          have hv := h.mem i
          exact Submodule.add_mem _ (Submodule.smul_mem _ _ hu)
            (D.fl_supported (fun s hs _ => D.cls_flip hcn h1 hs) hv)
      top := fun j hj => by
        cases j with
        | zero => omega
        | succ j =>
          simp only [h.top j (by omega), h.top (j + 1) (by omega), map_zero, smul_zero, add_zero]
      F := fun j => by
        have hi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
        cases j with
        | zero =>
          simp only [pow_zero, one_smul, add_zero, h.lower_u hcn h1, zero_add, qInt_one, mul_one,
            pow_one]
        | succ j =>
          simp only [map_add, map_smul, h.lower_u hcn h1, h.lower_fu hcn h1]
          have e := qInt_succ q (j + 1)
          rw [e]; module
      E0 := by simp only [pow_zero, one_smul, add_zero, h.raise_u hcn h1, h.E0]
      E := fun j i hji => by
        simp only [map_add, map_smul, h.raise_u hcn h1, h.raise_fl hcn h1]
        rcases i with _ | i
        · rw [h.top (j + 1) (by omega), h.top j (by omega)]; simp
        · have e2 : (q : R) ^ (j + 1) * qInt q i + pw q (-(ℓ - 2 * j)) =
              qInt q (i + 1) * (q : R) ^ j := by
            rw [qInt_succ', show -((ℓ : ℤ) - 2 * j) = j + -(i : ℤ) by omega, pw_add, pw_nat,
              pw_neg_nat]; ring
          rw [h.E j i (by omega)]
          cases j with
          | zero =>
            rw [h.E0, map_zero, smul_smul]
            simp only [zero_add, add_zero, smul_smul]
            rw [← e2, add_smul, zero_add]
          | succ j =>
            rw [h.E j (i + 1) (by omega), map_smul, smul_add, smul_smul, smul_smul, ← e2, add_smul]
            abel
      b_mem := fun j hj => by
        cases j with
        | zero => exact D.cls_cons hcn h1 (h.b_mem 0 (by omega))
        | succ j => exact D.cls_flip hcn h1 (h.b_mem j (by omega))
      cong := fun j hj => by
        cases j with
        | zero => simpa using h.cong 0 (by omega)
        | succ j =>
          have e := Submodule.add_mem _ (q_smul_mem (q := q) (A := A)
            (x := (q : R) ^ j • u (j + 1)) fun s => by
              rw [Finsupp.smul_apply]
              exact A.mul_mem (A.pow_mem hq j) (h.coeff_mem hq _ s)) (hf.cong j (by omega))
          rw [smul_smul, ← pow_succ', ← add_sub_assoc] at e
          exact e
      eps := fun j hj => by
        cases j with
        | zero => exact (h.eps 0 (by omega)).cons_le hcn (by
            rw [h.w_b (Nat.zero_le _), h1]; norm_num)
        | succ j => exact (hf.eps j (by omega)).cons_le hcn (by
            rw [hfb j (by omega)]; push_cast; omega)
      low := fun j hj => by
        cases j with
        | zero => exact ⟨c, isLowIn_self hcn (by rw [h.w_b (Nat.zero_le _), h1])
            (h.eps 0 (by omega)), rfl⟩
        | succ j =>
          obtain ⟨p, hp, e⟩ := hf.low j (by omega)
          exact ⟨p, hp.cons (by rw [hfb j (by omega)]; decide), e⟩ }

/-- The second new string: `q^j [j+1] u_{j+1} - q^ℓ [ℓ-j] u'_j`. -/
theorem short (hq : (q : R) ∈ A) (hcn : c < n) (h : D.Str q A (c + 1) n s₀ ν (ℓ + 1) u b)
    (h1 : D.w s₀ c = 1) : D.Str q A c n s₀ (ν - D.α) ℓ
      (fun j => ((q : R) ^ j * qInt q (j + 1)) • u (j + 1) -
        ((q : R) ^ (ℓ + 1) * qInt q (ℓ + 1 - j)) • D.fl c (u j)) fun j => b (j + 1) := by
  have h0 : D.w s₀ c ≠ 0 := by omega
  have hf := h.flip h0
  exact
    { mem := fun j => Submodule.sub_mem _
        (Submodule.smul_mem _ _ (Finsupp.supported_mono
          (fun _ hs => D.cls_shift (D.cls_cons hcn h1 hs)) (h.mem (j + 1))))
        (Submodule.smul_mem _ _ (D.fl_supported
          (fun s hs _ => D.cls_shift (D.cls_flip hcn h1 hs)) (h.mem j)))
      top := fun j hj => by
        rw [h.top (j + 1) (by omega), show ℓ + 1 - j = 0 by omega]; simp
      F := fun j => by
        simp only [map_sub, map_smul, h.lower_u hcn h1, h.lower_fu hcn h1]
        rcases le_or_gt j ℓ with hj | hj
        · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hj
          have e : (q : R) ^ (j + i + 1) * qInt q (i + 1) * ((q⁻¹ : Rˣ) : R) =
              (q : R) ^ j + (q : R) ^ (j + i + 1) * qInt q i := by
            have h2 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
            have h3 : (q : R) ^ i * ((q⁻¹ : Rˣ) : R) ^ i = 1 := by rw [← mul_pow, h2, one_pow]
            rw [qInt_succ']
            linear_combination ((q : R) ^ (j + i) * (((q⁻¹ : Rˣ) : R) ^ i + q * qInt q i)) * h2 +
              (q : R) ^ j * h3
          rw [show j + i + 1 - j = i + 1 by omega, show j + i + 1 - (j + 1) = i by omega, smul_smul,
            show (q : R) ^ (j + i + 1) * qInt q (i + 1) * (((q⁻¹ : Rˣ) : R) * qInt q (j + 1)) =
              ((q : R) ^ j + (q : R) ^ (j + i + 1) * qInt q i) * qInt q (j + 1) by rw [← e]; ring]
          module
        · rw [h.top (j + 1) (by omega), h.top (j + 1 + 1) (by omega)]; simp
      E0 := by
        simp only [map_sub, map_smul, h.raise_u hcn h1, h.raise_fl hcn h1]
        have e : (q : R) ^ (ℓ + 1) * pw q (-(((ℓ + 1 : ℕ) : ℤ) - 2 * ((0 : ℕ) : ℤ))) = 1 := by
          rw [← pw_nat, ← pw_add, show ((ℓ + 1 : ℕ) : ℤ) + -(((ℓ + 1 : ℕ) : ℤ) - 2 * ((0 : ℕ) : ℤ))
            = 0 by push_cast; ring, pw_zero]
        rw [h.E 0 (ℓ + 1) (by omega), h.E0, map_zero, zero_add, zero_add, qInt_one, pow_zero,
          one_mul, one_smul, smul_smul, mul_right_comm, e, one_mul, Nat.sub_zero, sub_self]
      E := fun j i hji => by
        simp only [map_sub, map_smul, h.raise_u hcn h1, h.raise_fl hcn h1]
        have e : (q : R) ^ (ℓ + 1) * pw q (-(((ℓ + 1 : ℕ) : ℤ) - 2 * ((j + 1 : ℕ) : ℤ))) =
            (q : R) ^ (2 * j + 2) := by
          rw [← pw_nat, ← pw_add, ← pw_nat]; congr 1; push_cast; ring
        have e2 : (q : R) ^ (j + 1) * qInt q (j + 1 + 1) =
            (q : R) ^ (2 * j + 2) + (q : R) ^ j * qInt q (j + 1) := by
          have h2 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
          rw [qInt_succ q (j + 1)]
          linear_combination ((q : R) ^ j * qInt q (j + 1)) * h2
        rw [h.E (j + 1) i (by omega), h.E j (i + 1) (by omega), map_smul, e2,
          show ℓ + 1 - (j + 1) = i by omega, show ℓ + 1 - j = i + 1 by omega, ← e]
        module
      b_mem := fun j hj => D.cls_shift (D.cls_cons hcn h1 (h.b_mem (j + 1) (by omega)))
      cong := fun j hj => by
        obtain ⟨a, ha, h2⟩ := exists_qInt' (q := q) hq j
        obtain ⟨a', ha', h3⟩ := exists_qInt (q := q) hq (ℓ + 1 - j)
        have h4 : (q : R) ^ (ℓ + 1) * qInt q (ℓ + 1 - j) = q * ((q : R) ^ j * a') := by
          rw [mul_left_comm, ← h3, ← mul_assoc, ← pow_add]; congr 2; omega
        have e := Submodule.sub_mem _ (Submodule.add_mem _ (h.cong (j + 1) (by omega))
          (q_smul_mem (q := q) (A := A) (x := a • u (j + 1)) fun s => by
            rw [Finsupp.smul_apply]; exact A.mul_mem ha (h.coeff_mem hq _ s)))
          (q_smul_mem (q := q) (A := A) (x := ((q : R) ^ j * a') • D.fl c (u j)) fun s => by
            rw [Finsupp.smul_apply]
            exact A.mul_mem (A.mul_mem (A.pow_mem hq j) ha') (hf.coeff_mem hq _ s))
        convert e using 1
        rw [h2, h4]; module
      eps := fun j hj => (h.eps (j + 1) (by omega)).cons_le hcn (by
        rw [h.w_b (by omega), h1]; push_cast; omega)
      low := fun j hj => by
        obtain ⟨p, hp, e⟩ := h.low (j + 1) (by omega)
        exact ⟨p, hp.cons_one (by rw [h.w_b (by omega), h1]) (h.eps (j + 1) (by omega))
          (by omega), e⟩ }

end Str

/-- **Every configuration lies on a string**, up to `q`. -/
theorem exists_str (hq : (q : R) ∈ A) (n : ℤ) (k : ℕ) (s : X) :
    ∃ s₀ ν ℓ u b j, D.Str q A (n - k) n s₀ ν ℓ u b ∧ j ≤ ℓ ∧ b j = s := by
  induction k generalizing s with
  | zero =>
    refine ⟨s, D.wt s, 0, fun j => if j = 0 then Finsupp.single s 1 else 0, fun _ => s, 0, ?_,
      le_rfl, rfl⟩
    have hs : s ∈ D.cls (n - (0 : ℕ)) n s (D.wt s) 0 0 := ⟨fun _ _ => rfl, by simp, by simp⟩
    exact
      { mem := fun j => by
          split_ifs with h
          · subst h; exact Finsupp.single_mem_supported R _ hs
          · exact Submodule.zero_mem _
        top := fun j hj => if_neg (by omega)
        F := fun j => by simp [lower]
        E0 := by simp [raise]
        E := fun j i hji => by simp [show i = 0 by omega, raise]
        b_mem := fun j hj => by rwa [show j = 0 by omega]
        cong := fun j hj => by simp [show j = 0 by omega]
        eps := fun j hj => by
          rw [show j = 0 by omega]
          exact ⟨fun c h1 h2 => by rw [show c = n by push_cast at h1; omega]; simp,
            n, by simp, le_rfl, by simp⟩
        low := fun j hj => by omega }
  | succ k ih =>
    have hc : n - ((k + 1 : ℕ) : ℤ) + 1 = n - k := by push_cast; ring
    have hcn : n - ((k + 1 : ℕ) : ℤ) < n := by push_cast; omega
    generalize n - ((k + 1 : ℕ) : ℤ) = c at hc hcn ⊢
    rw [← hc] at ih
    rcases D.val s c with h1 | h1 | h1
    · obtain ⟨s₀, ν, ℓ, u, b, j, h, hj, rfl⟩ := ih s
      rw [h.w_b hj] at h1
      rcases j with _ | j
      · exact ⟨s₀, ν, _, _, _, 0, h.long hq hcn h1, by omega, rfl⟩
      · obtain ⟨ℓ, rfl⟩ : ∃ m, ℓ = m + 1 := ⟨ℓ - 1, by omega⟩
        exact ⟨s₀, _, _, _, _, j, h.short hq hcn h1, by omega, rfl⟩
    · obtain ⟨s₀, ν, ℓ, u, b, j, h, hj, rfl⟩ := ih s
      exact ⟨s₀, ν, ℓ, u, b, j, h.of_zero hcn (by rwa [h.w_b hj] at h1), hj, rfl⟩
    · have h0 : D.w s c ≠ 0 := by omega
      obtain ⟨s₀, ν, ℓ, u, b, j, h, hj, e⟩ := ih (D.flip c s)
      have h2 : D.w s₀ c = 1 := by rw [← h.w_b hj, e, D.flip_self h0, h1]; rfl
      exact ⟨s₀, ν, _, _, _, j + 1, h.long hq hcn h2, by omega, by
        show D.flip c (b j) = s
        rw [e, D.flip_flip h0]⟩

end

end Flips

end MisraMiwa
