import MathlibExt.PBWCrystal.StringLemma
import MathlibExt.PBWCrystal.TypeG2Left

/-!
# Left and right multiplication by one `F_i`

Let `F` and `G` be the left and the right multiplication by `F_i` on `U_q^-`, `E` and `E*` Kashiwara's `e'_i` and its image under the anti-automorphism
`*`, and `K x = p^{-(α_i^∨, wt x)} x` with `p = q_i`. They satisfy the relations of `StarOps`; the only one that links the two sides is `E G = G E + K`, and its mirror image.

On `ker E` put `D = G − F K`. Then `D` and `E*` act on `ker E`, with `E* D = p⁻² D E* + 1 − K²` (`Es_D`): this is an action of `U_q(sl₂)`.

**Theorem** (`StarOps.no_long`). Let `D` be locally nilpotent on `ker E`. Let `t ∈ ker E` with `K t = p^{h - 2j} t`, `(E*)^{j+1} t = 0` and `j > h`. Then
`(E*)^j t = 0`. In particular (`j = 0`), a vector of `ker E ∩ ker E*` with `h < 0` is zero.

*Proof.* `Ω = (1 − p²) K⁻¹ D E* + p² K⁻¹ + p⁴ K` commutes with `D` and `E*`. On a vector of weight `n` that is killed by `E*` it is the scalar
`λ_n = p^{2-n} + p^{4+n}`, and on one that is killed by `D` it is `λ_{-n}`. If `D^{N+1} t = 0`, then `D^N (Ω − λ_l) t = 0` with `l = 2N + 2j − h`, and by induction
`(E*)^j (Ω − λ_l) t = (λ_h − λ_l) (E*)^j t` is zero. Here `λ_h − λ_l` is a unit, since `l > |h|` or `l = -h > 0`, or so. ∎

-- Ref: Kashiwara, Duke Math. J. 63 (1991), §3; Duke Math. J. 71 (1993), 839–858, §3.1; Jantzen, *Lectures on quantum groups*, 2.7
-/

namespace QuantumWeight.PBWCrystal

open UqSl2Mod G2

variable {K : Type*} [CommRing K] {p : Kˣ} {U : Type*} [AddCommGroup U] [Module K U]

/-- The relations between left and right multiplication by `F_i`, `e'_i`, its mirror image, and the weight operator. -/
structure StarOps (p : Kˣ) (F G E Es Kw : Module.End K U) : Prop where
  comm : ∀ x, E (F x) = x + v p (-2) • F (E x)
  comm' : ∀ x, Es (G x) = x + v p (-2) • G (Es x)
  E_G : ∀ x, E (G x) = G (E x) + Kw x
  Es_F : ∀ x, Es (F x) = F (Es x) + Kw x
  E_Es : ∀ x, E (Es x) = Es (E x)
  F_G : ∀ x, G (F x) = F (G x)
  K_F : ∀ x, Kw (F x) = v p (-2) • F (Kw x)
  K_G : ∀ x, Kw (G x) = v p (-2) • G (Kw x)
  K_E : ∀ x, Kw (E x) = v p 2 • E (Kw x)
  K_Es : ∀ x, Kw (Es x) = v p 2 • Es (Kw x)

namespace StarOps

variable {F G E Es Kw : Module.End K U} (O : StarOps p F G E Es Kw)

/-- `D = G − F K`. -/
def DD (F G Kw : Module.End K U) : Module.End K U := G - F * Kw

theorem DD_apply (x : U) : DD F G Kw x = G x - F (Kw x) := rfl

/-- The vectors of `ker E` on which `K` is `pⁿ`. -/
def Wt (E Kw : Module.End K U) (n : ℤ) (x : U) : Prop := E x = 0 ∧ Kw x = v p n • x

omit [AddCommGroup U] in
theorem vsq (p : Kˣ) : v p (-2) * v p 2 = 1 := by rw [v_mul]; simp [v]

section Basic
include O

theorem Wt.D {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) : Wt (p := p) E Kw (n - 2) (DD F G Kw x) := by
  obtain ⟨h1, h2⟩ := hx
  constructor
  · rw [DD_apply, map_sub, O.E_G, O.comm, h1, h2]
    simp [h1]
  · rw [DD_apply, map_sub, O.K_G, O.K_F, h2]
    simp only [map_smul, smul_sub, smul_smul, v_mul, h2]
    congr 2 <;> ring_nf

theorem Wt.ES {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) : Wt (p := p) E Kw (n + 2) (Es x) := by
  obtain ⟨h1, h2⟩ := hx
  constructor
  · rw [O.E_Es, h1, map_zero]
  · rw [O.K_Es, h2, map_smul, smul_smul, v_mul, add_comm]

theorem Es_D {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) :
    Es (DD F G Kw x) = (1 - v p (2 * n)) • x + v p (-2) • DD F G Kw (Es x) := by
  have h3 := (Wt.ES O hx).2
  rw [DD_apply, DD_apply, map_sub, O.comm', O.Es_F, h3, hx.2]
  simp only [map_smul, hx.2, smul_sub, smul_smul, sub_smul, one_smul, v_mul, ← sub_sub]
  rw [show n + n = 2 * n by ring, show -2 + (n + 2) = n by ring]
  abel

/-- The Casimir element on vectors of weight `n`. -/
def Om (F G Es Kw : Module.End K U) (p : Kˣ) (n : ℤ) : Module.End K U :=
  ((1 - v p 2) * v p (-n)) • (DD F G Kw * Es) + (v p (2 - n) + v p (4 + n)) • 1

omit O in
theorem Om_apply (n : ℤ) (x : U) :
    Om F G Es Kw p n x = ((1 - v p 2) * v p (-n)) • DD F G Kw (Es x) + (v p (2 - n) + v p (4 + n)) • x := rfl

theorem Om_D {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) : Om F G Es Kw p (n - 2) (DD F G Kw x) = DD F G Kw (Om F G Es Kw p n x) := by
  rw [Om_apply, Om_apply, Es_D O hx]
  simp only [map_add, map_smul, smul_add, smul_smul]
  have h1 : (1 - v p 2) * v p (-(n - 2)) * v p (-2) = (1 - v p 2) * v p (-n) := by
    rw [mul_assoc, v_mul]; congr 2; ring
  have h2 : (1 - v p 2) * v p (-(n - 2)) * (1 - v p (2 * n)) + (v p (2 - (n - 2)) + v p (4 + (n - 2))) = v p (2 - n) + v p (4 + n) := by
    simp only [sub_mul, mul_sub, one_mul, mul_one, v_mul]
    rw [show -(n - 2) = 2 - n by ring, show 2 + (2 - n) = 4 - n by ring, show 2 - (n - 2) = 4 - n by ring,
      show 4 + (n - 2) = 2 + n by ring, show 2 - n + 2 * n = 2 + n by ring, show 4 - n + 2 * n = 4 + n by ring]
    ring
  rw [h1, ← h2]; module

theorem Om_Es {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) : Om F G Es Kw p (n + 2) (Es x) = Es (Om F G Es Kw p n x) := by
  rw [Om_apply, Om_apply, map_add, map_smul, map_smul, Es_D O (Wt.ES O hx)]
  simp only [smul_add, smul_smul]
  have h1 : (1 - v p 2) * v p (-n) * v p (-2) = (1 - v p 2) * v p (-(n + 2)) := by
    rw [mul_assoc, v_mul]; congr 2; ring
  have h2 : (1 - v p 2) * v p (-n) * (1 - v p (2 * (n + 2))) + (v p (2 - n) + v p (4 + n)) = v p (2 - (n + 2)) + v p (4 + (n + 2)) := by
    simp only [sub_mul, mul_sub, one_mul, mul_one, v_mul]
    rw [show 2 + -n = 2 - n by ring, show 2 - (n + 2) = -n by ring, show 4 + (n + 2) = 6 + n by ring,
      show -n + 2 * (n + 2) = 4 + n by ring, show 2 - n + 2 * (n + 2) = 6 + n by ring]
    ring
  rw [h1, ← h2]; module

theorem Wt.D_pow {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) (k : ℕ) : Wt (p := p) E Kw (n - 2 * k) ((DD F G Kw ^ k) x) := by
  induction k with
  | zero => simpa using hx
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply]
    have := Wt.D O ih
    push_cast; rwa [show n - 2 * ((k : ℤ) + 1) = n - 2 * k - 2 by ring]

theorem Wt.Es_pow {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) (k : ℕ) : Wt (p := p) E Kw (n + 2 * k) ((Es ^ k) x) := by
  induction k with
  | zero => simpa using hx
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply]
    have := Wt.ES O ih
    push_cast; rwa [show n + 2 * ((k : ℤ) + 1) = n + 2 * k + 2 by ring]

theorem Om_D_pow {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) (k : ℕ) :
    Om F G Es Kw p (n - 2 * k) ((DD F G Kw ^ k) x) = (DD F G Kw ^ k) (Om F G Es Kw p n x) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have := Om_D O (Wt.D_pow O hx k)
    rw [pow_succ', Module.End.mul_apply, Module.End.mul_apply, ← ih, ← this]
    push_cast; rw [show n - 2 * ((k : ℤ) + 1) = n - 2 * k - 2 by ring]

theorem Om_Es_pow {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) (k : ℕ) :
    Om F G Es Kw p (n + 2 * k) ((Es ^ k) x) = (Es ^ k) (Om F G Es Kw p n x) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have := Om_Es O (Wt.Es_pow O hx k)
    rw [pow_succ', Module.End.mul_apply, Module.End.mul_apply, ← ih, ← this]
    push_cast; rw [show n + 2 * ((k : ℤ) + 1) = n + 2 * k + 2 by ring]

theorem Wt.Om {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) : Wt (p := p) E Kw n (Om F G Es Kw p n x) := by
  have h1 := Wt.D O (Wt.ES O hx)
  rw [show n + 2 - 2 = n by ring] at h1
  rw [Om_apply]
  constructor
  · rw [map_add, map_smul, map_smul, h1.1, hx.1]; simp
  · rw [map_add, map_smul, map_smul, h1.2, hx.2]; module

omit O in
theorem Wt.sub {n : ℤ} {x y : U} (hx : Wt (p := p) E Kw n x) (hy : Wt (p := p) E Kw n y) : Wt (p := p) E Kw n (x - y) :=
  ⟨by rw [map_sub, hx.1, hy.1, sub_zero], by rw [map_sub, hx.2, hy.2, smul_sub]⟩

omit O in
theorem Wt.smul {n : ℤ} {x : U} (hx : Wt (p := p) E Kw n x) (r : K) : Wt (p := p) E Kw n (r • x) :=
  ⟨by rw [map_smul, hx.1, smul_zero], by rw [map_smul, hx.2, smul_comm]⟩

variable {S : Subring K} (hS : AtZero S p)
include hS

omit O in
theorem unit_lam {h l : ℤ} (h1 : h < l) (h2 : 0 < l + h + 2) : IsUnit ((v p (2 - h) + v p (4 + h)) - (v p (2 - l) + v p (4 + l))) := by
  have h3 : (v p (2 - h) + v p (4 + h)) - (v p (2 - l) + v p (4 + l)) =
      -(v p (2 - l) * (1 + (-v p (l - h) + (-v p (2 + l + h) + v p (2 + 2 * l))))) := by
    simp only [mul_add, mul_one, mul_neg, v_mul]
    rw [show 2 - l + (l - h) = 2 - h by ring, show 2 - l + (2 + l + h) = 4 + h by ring, show 2 - l + (2 + 2 * l) = 4 + l by ring]
    ring
  rw [h3]
  refine IsUnit.neg (IsUnit.mul (Units.isUnit _) ?_)
  have h4 : G2.One S p (1 + (-v p (l - h) + (-v p (2 + l + h) + v p (2 + 2 * l)))) := by
    rw [G2.One, add_sub_cancel_left]
    exact (v_sm hS (by omega)).neg.add ((v_sm hS (by omega)).neg.add (v_sm hS (by omega)))
  exact (h4.inv hS).1

/-- **No long strings.** -/
theorem no_long (N : ℕ) : ∀ {t : U} {h : ℤ} {j : ℕ}, Wt (p := p) E Kw (h - 2 * j) t → (DD F G Kw ^ N) t = 0 → (Es ^ (j + 1)) t = 0 →
    h < j → (Es ^ j) t = 0 := by
  induction N with
  | zero => intro t h j _ h2 _ _; simp only [pow_zero, Module.End.one_apply] at h2; rw [h2, map_zero]
  | succ N ih =>
    intro t h j ht h2 h3 h4
    -- the eigenvalue of `Ω` on `D^N t`
    have e1 := Wt.D_pow O ht N
    have e2 : DD F G Kw ((DD F G Kw ^ N) t) = 0 := by rw [← Module.End.mul_apply, ← pow_succ', h2]
    have e3 := Es_D O e1
    rw [e2, map_zero] at e3
    have e4 : Om F G Es Kw p (h - 2 * j - 2 * N) ((DD F G Kw ^ N) t) =
        (v p (2 - (2 * N + 2 * j - h)) + v p (4 + (2 * N + 2 * j - h))) • (DD F G Kw ^ N) t := by
      have e5 : DD F G Kw (Es ((DD F G Kw ^ N) t)) = -(v p 2 * (1 - v p (2 * (h - 2 * j - 2 * N)))) • (DD F G Kw ^ N) t := by
        have e6 := congrArg (v p 2 • ·) e3
        simp only [smul_zero, smul_add, smul_smul] at e6
        rw [mul_comm (v p 2) (v p (-2)), vsq, one_smul] at e6
        rw [neg_smul]; exact (neg_eq_of_add_eq_zero_right e6.symm).symm
      rw [Om_apply, e5, smul_smul, ← add_smul]
      congr 1
      generalize hn : h - 2 * j - 2 * (N : ℤ) = n
      rw [show 2 * (N : ℤ) + 2 * j - h = -n by omega]
      simp only [sub_mul, mul_sub, mul_neg, one_mul, mul_one, v_mul]
      rw [show -n + (2 + 2 * n) = 2 + n by ring, show -n + 2 = 2 - n by ring, show 2 + -n + (2 + 2 * n) = 4 + n by ring,
        show 2 + -n + 2 = 4 + -n by ring, show 2 - -n = 2 + n by ring]
      ring
    let t' := Om F G Es Kw p (h - 2 * j) t - (v p (2 - (2 * N + 2 * j - h)) + v p (4 + (2 * N + 2 * j - h))) • t
    have h5 : (Es ^ j) t' = 0 := by
      refine ih (h := h) (Wt.sub (Wt.Om O ht) (Wt.smul ht _)) ?_ ?_ h4
      · rw [map_sub, map_smul, ← Om_D_pow O ht N, e4, sub_self]
      · rw [map_sub, map_smul, ← Om_Es_pow O ht (j + 1), h3, map_zero, smul_zero, sub_zero]
    have h6 : Es ((Es ^ j) t) = 0 := by rw [← Module.End.mul_apply, ← pow_succ', h3]
    have h7 : (Es ^ j) t' = ((v p (2 - h) + v p (4 + h)) - (v p (2 - (2 * N + 2 * j - h)) + v p (4 + (2 * N + 2 * j - h)))) • (Es ^ j) t := by
      rw [map_sub, map_smul, ← Om_Es_pow O ht j, show h - 2 * (j : ℤ) + 2 * j = h by ring, Om_apply, h6, map_zero, smul_zero, zero_add, sub_smul]
    rw [h5] at h7
    exact (unit_lam hS (by omega) (by omega)).smul_eq_zero.1 h7.symm

end Basic

end StarOps

end QuantumWeight.PBWCrystal
