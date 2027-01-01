import MathlibExt.QRacahCoeffLeads
import MathlibExt.DetLowestTerm
import MathlibExt.UnitEndsNoRationalRoot
import Mathlib.Tactic.Zify
import Mathlib.Tactic.NthRewrite

/-!
# The even/odd block of the `q`-Racah matrix has a unit lowest coefficient

Step 3 of `docs/audits/2027-01-01-verma-cube-bad-q-algebraic-units.md`. For the entries
`R x y` (`x` the point, `y` the degree) given by the normalised recurrence at depth `n`:

* odd `n = 2k − 1`: the block with rows `y = 2r` and columns `x = 2c + 1` (`r, c < k`);
* even `n = 2k`: the minor with rows `y = 2r + 2` and columns `x = 2c + 1`;

after the common factor `X^(k·T(n+1))`, the determinant has lowest term `u · X^E` with `u` a unit
of `ℤ`. Ring-first.
-/

namespace MathlibExt.QRacahBlock

open MathlibExt.LowestTerm MathlibExt.QRacahLeads

theorem two_tri (t : ℕ) : 2 * tri t = t * (t - 1) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [tri_succ, mul_add, ih]
    rcases t with _ | t
    · rfl
    · simp only [Nat.add_sub_cancel]; ring

theorem two_tri' (t : ℕ) : 2 * tri t + t = t * t := by
  have h := two_tri t
  rcases t with _ | t
  · rfl
  · simp only [Nat.add_sub_cancel] at h; rw [h]; ring

theorem tri_le_mul_self (n t : ℕ) (ht : t ≤ n) : tri t ≤ n * t := by
  have h := two_tri t
  have : t * (t - 1) ≤ 2 * (n * t) := by
    calc t * (t - 1) ≤ t * t := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
      _ ≤ n * t := Nat.mul_le_mul_right _ ht
      _ ≤ 2 * (n * t) := by omega
  omega

/-- The separable part `α(t) = n t − T(t)`. -/
def alpha (n t : ℕ) : ℕ := n * t - tri t

/-- `ex n x y + T(n+1) = α(x) + α(y) + T(n + 1 − (x + y))`. -/
theorem ex_split (n x y : ℕ) (hx : x ≤ n) (hy : y ≤ n) :
    tri (n + 1) + ex n x y = alpha n x + alpha n y + tri (n + 1 - (x + y)) := by
  have E := isExp_ex n x y hx hy
  unfold IsExp at E
  unfold alpha
  have ax := tri_le_mul_self n x hx
  have ay := tri_le_mul_self n y hy
  have t1 := two_tri (n + 1)
  have tx := two_tri x
  have ty := two_tri y
  rcases le_or_gt (x + y) n with h | h
  · have hs : x + y - n = 0 := by omega
    rw [hs, tri_zero] at E
    have tu := two_tri (n + 1 - (x + y))
    have hu : n + 1 - (x + y) - 1 = n - (x + y) := by omega
    rw [hu] at tu
    -- multiply by 2 and compare as integers
    have key : 2 * (tri (n + 1) + ex n x y) =
        2 * ((n * x - tri x) + (n * y - tri y) + tri (n + 1 - (x + y))) := by
      zify [ax, ay, show x + y ≤ n + 1 by omega, show x + y ≤ n by omega] at tu tx ty t1 E ⊢
      have hx1 : ((x - 1 : ℕ) : ℤ) = (x : ℤ) - 1 ∨ x = 0 := by omega
      have hy1 : ((y - 1 : ℕ) : ℤ) = (y : ℤ) - 1 ∨ y = 0 := by omega
      rcases hx1 with hx1 | rfl <;> rcases hy1 with hy1 | rfl <;>
        simp_all <;> nlinarith
    omega
  · have hs : n + 1 - (x + y) = 0 := by omega
    rw [hs, tri_zero]
    set s := x + y - n with hsdef
    have ts := two_tri' s
    have t1' := two_tri' (n + 1)
    have tx' := two_tri' x
    have ty' := two_tri' y
    have hsz : s + n = x + y := by omega
    have key : 2 * (tri (n + 1) + ex n x y) = 2 * ((n * x - tri x) + (n * y - tri y) + 0) := by
      zify [ax, ay] at ts t1' tx' ty' E hsz ⊢
      linear_combination t1' + 2 * E - ts + tx' + ty' + (1 - (s : ℤ) - x - y + n) * hsz
    omega

theorem tri_ne_zero {t : ℕ} (ht : 2 ≤ t) : tri t ≠ 0 := by
  have := two_tri' t
  intro h; rw [h] at this; nlinarith

variable {A : Type*} [CommRing A] {X : A}

/-- General form: rows `y = yr r`, columns `x = xc c`, with `w = T(n + 1 − (x + y))`. If `w`
vanishes exactly on and below the anti-diagonal and the signs there are units, the block
determinant has a unit lowest coefficient. -/
theorem block_lead {n k : ℕ} (R : ℕ → ℕ → A)
    (hR : ∀ x y, x ≤ n → y ≤ n → HasLead X (R x y) (ex n x y) (sgn n x y))
    (yr xc : Fin k → ℕ) (hyr : ∀ r, yr r ≤ n) (hxc : ∀ c, xc c ≤ n)
    (hzero : ∀ r c : Fin k, (r : ℕ) + c + 1 < k → tri (n + 1 - (xc c + yr r)) ≠ 0)
    (hdiag : ∀ r : Fin k, tri (n + 1 - (xc (Fin.rev r) + yr r)) = 0)
    (hsign : ∀ r : Fin k, IsUnit (sgn n (xc (Fin.rev r)) (yr r))) :
    ∃ E : ℕ, ∃ u : ℤ, IsUnit u ∧
      HasLead X (X ^ (tri (n + 1) * k) * (Matrix.of fun r c => R (xc c) (yr r)).det) E u := by
  classical
  have hM : ∀ r c : Fin k, HasLead X (X ^ tri (n + 1) * (Matrix.of fun r c => R (xc c) (yr r)) r c)
      (alpha n (yr r) + alpha n (xc c) + tri (n + 1 - (xc c + yr r))) (sgn n (xc c) (yr r)) := by
    intro r c
    have h := (pow_lead (X := X) (tri (n + 1))).mul (hR (xc c) (yr r) (hxc c) (hyr r))
    rw [one_mul] at h
    refine h.congr_exp ?_
    rw [ex_split n (xc c) (yr r) (hxc c) (hyr r)]; ring
  have hD := det_lead _ (fun r => alpha n (yr r)) (fun c => alpha n (xc c))
    (fun r c => tri (n + 1 - (xc c + yr r))) (fun r c => sgn n (xc c) (yr r)) _ hM
  refine ⟨_, _, ?_, hD⟩
  apply MathlibExt.UnitEnds.isUnit_det_of_antiTriangular
  · intro r c hrc
    simp only [Matrix.of_apply, hzero r c hrc, ite_false]
  · intro r
    simp only [Matrix.of_apply, hdiag r, ite_true]
    exact hsign r

/-- Odd depth `n = 2k − 1`: the block with rows `y = 2r`, columns `x = 2c + 1`. -/
theorem odd_block_lead {k : ℕ} (hk : 1 ≤ k) (R : ℕ → ℕ → A)
    (hR : ∀ x y, x ≤ 2 * k - 1 → y ≤ 2 * k - 1 →
      HasLead X (R x y) (ex (2 * k - 1) x y) (sgn (2 * k - 1) x y)) :
    ∃ E : ℕ, ∃ u : ℤ, IsUnit u ∧
      HasLead X (X ^ (tri (2 * k - 1 + 1) * k) *
        (Matrix.of fun (r c : Fin k) => R (2 * c + 1) (2 * r)).det) E u := by
  refine block_lead R hR (fun r => 2 * r) (fun c => 2 * c + 1) (fun r => by omega) (fun c => by omega)
    ?_ ?_ ?_
  · intro r c h; apply tri_ne_zero; omega
  · intro r; simp only [Fin.val_rev]; rw [show 2 * k - 1 + 1 - (2 * (k - (r + 1)) + 1 + 2 * r) = 1 by omega]; rfl
  · intro r; unfold sgn; simp only [Fin.val_rev]
    rw [show 2 * (k - (r + 1)) + 1 + 2 * r - (2 * k - 1) = 0 by omega]; simp

/-- Even depth `n = 2k`: the minor with rows `y = 2r + 2`, columns `x = 2c + 1`. -/
theorem even_minor_lead {k : ℕ} (R : ℕ → ℕ → A)
    (hR : ∀ x y, x ≤ 2 * k → y ≤ 2 * k → HasLead X (R x y) (ex (2 * k) x y) (sgn (2 * k) x y)) :
    ∃ E : ℕ, ∃ u : ℤ, IsUnit u ∧
      HasLead X (X ^ (tri (2 * k + 1) * k) *
        (Matrix.of fun (r c : Fin k) => R (2 * c + 1) (2 * r + 2)).det) E u := by
  refine block_lead R hR (fun r => 2 * r + 2) (fun c => 2 * c + 1) (fun r => by omega)
    (fun c => by omega) ?_ ?_ ?_
  · intro r c h; apply tri_ne_zero; omega
  · intro r; simp only [Fin.val_rev]; rw [show 2 * k + 1 - (2 * (k - (r + 1)) + 1 + (2 * r + 2)) = 0 by omega]; rfl
  · intro r; unfold sgn; simp only [Fin.val_rev]
    rw [show 2 * (k - (r + 1)) + 1 + (2 * r + 2) - 2 * k = 1 by omega]; simp

end MathlibExt.QRacahBlock
