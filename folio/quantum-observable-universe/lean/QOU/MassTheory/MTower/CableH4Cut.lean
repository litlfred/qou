import QOU.MassTheory.MTower.CableOctetCut

/-!
# The cut through four-strand mixed-shape cables: shapes `(2,2)` and `(3,1)`

Pure algebra over a commutative ring; no measured value; no division. Owner, 2026-12-11:
"merege. continue." (after the octet cut, `CableOctetCut`).

For colour cables of four strands the mixed shapes are `(3,1)` and `(2,2)` (`KaroubiTLDecomp`
leaves only sl₃ shapes). This file sets up the algebra for them and proves the cut in a form that
any block can be fed into.

**The four-strand window.** With `a, b, c` three consecutive crossings and
`a² = h a + t`, `b² = h b + t`, `c² = h c + t`, `b a b = a b a`, `c b c = b c b`, `c a = a c`,
every element is `x₀ + x₁ c + x₂ cb + x₃ cba` with `xᵢ` in the six-word span of `a, b`
(`ev24`). Right multiplication by `a`, `b`, `c` acts on the 24 coefficients (`ev24_RA`,
`ev24_RB`, `ev24_RC`), and so does the product (`ev24_mul`). On the tower the rescaled crossings
`G = q g` satisfy `G² = (q² - 1) G + q²` (`rescaled_quad`), which keeps every coefficient a
polynomial in `q`; the window is spanned by the 24 words in them (`window_eq_ev24`).

**The cut from row and column units.** `rowcol_cut`: let `E` be a quasi-idempotent of a cable
window with row and column quasi units `r k`, `l k` (`r 0 = l 0 = E`, `r j l k = δ_jk κ E`,
`E r k = κ r k`, `l i E = κ l i`), let the block element `Σ_k l k r k` commute with the window
(`comm_window` reduces this to the crossings), and let `E y E ∈ R·E`. Then
`κ¹² tr(x E y) tr(E) = κ¹² Σ_k tr(x r_k) tr(l_k y)`: a chain through such cables is a product
of `d × d` transfer matrices.

**Not done here.** The explicit units for `(2,2)` (`κ = [2]³[3]` up to a power of `q`) and
`(3,1)` (`κ = [2][3][4]`) are built and checked in exact integer arithmetic by
`computations/probes/mtower/h4_block_quasi_units.py` (Jucys–Murphy quasi-idempotents). Their Lean
certificates are not included: checking the 24-coordinate identities with `ring` took over ten
minutes per shape, too slow for CI.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableH4Cut

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MassTheory.MTower.CableCut QOU.MassTheory.MTower.CableOctetCut Finset

/-! ## The four-strand window as `H₃ · {1, c, cb, cba}` -/

section Words

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Coefficients on `H₃ · 1 ⊕ H₃ · c ⊕ H₃ · cb ⊕ H₃ · cba`, each block a six-word vector. -/
@[ext] structure V24 (R : Type*) where
  /-- the `H₃ · 1` part -/
  x0 : V6 R
  /-- the `H₃ · c` part -/
  x1 : V6 R
  /-- the `H₃ · cb` part -/
  x2 : V6 R
  /-- the `H₃ · cba` part -/
  x3 : V6 R

variable (a b c : A)

/-- The element with coefficient vector `X`. -/
def ev24 (X : V24 R) : A :=
  ev a b X.x0 + ev a b X.x1 * c + ev a b X.x2 * (c * b) + ev a b X.x3 * (c * (b * a))

/-- Right multiplication by `a` on six-word coefficients, for `a² = h a + t`. -/
def RaT (h t : R) (v : V6 R) : V6 R :=
  ⟨t * v.c1, v.c0 + h * v.c1, t * v.c4, t * v.c5, v.c2 + h * v.c4, v.c3 + h * v.c5⟩

/-- Right multiplication by `b` on six-word coefficients, for `b² = h b + t`. -/
def RbT (h t : R) (v : V6 R) : V6 R :=
  ⟨t * v.c2, t * v.c3, v.c0 + h * v.c2, v.c1 + h * v.c3, t * v.c5, v.c4 + h * v.c5⟩

theorem ev_RaT (h t : R) (haa : a * a = h • a + t • (1 : A)) (v : V6 R) :
    ev a b v * a = ev a b (RaT h t v) := by
  have e1 : b * a * a = h • (b * a) + t • b := by
    rw [mul_assoc, haa, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
  have e2 : a * (b * a) * a = h • (a * (b * a)) + t • (a * b) := by
    rw [mul_assoc, mul_assoc, haa, mul_add, mul_add, mul_smul_comm, mul_smul_comm,
      mul_smul_comm, mul_smul_comm, mul_one]
  have e3 : a * b * a = a * (b * a) := mul_assoc a b a
  simp only [ev, RaT, add_mul, smul_mul_assoc, one_mul, haa, e1, e2, e3]
  module

theorem ev_RbT (h t : R) (haa : a * a = h • a + t • (1 : A))
    (hbb : b * b = h • b + t • (1 : A))
    (hbab : b * (a * b) = a * (b * a)) (v : V6 R) : ev a b v * b = ev a b (RbT h t v) := by
  have f1 : a * b * b = h • (a * b) + t • a := by
    rw [mul_assoc, hbb, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
  have f2 : b * a * b = a * (b * a) := by rw [mul_assoc, hbab]
  have f3 : a * (b * a) * b = h • (a * (b * a)) + t • (b * a) := by
    rw [mul_assoc, mul_assoc, hbab, ← mul_assoc, haa, add_mul, smul_mul_assoc, smul_mul_assoc,
      one_mul]
  simp only [ev, RbT, add_mul, smul_mul_assoc, one_mul, hbb, f1, f2, f3]
  module

/-- Sum. -/
def add24 (X Y : V24 R) : V24 R :=
  ⟨addv X.x0 Y.x0, addv X.x1 Y.x1, addv X.x2 Y.x2, addv X.x3 Y.x3⟩

/-- Scalar multiple. -/
def smul24 (r : R) (X : V24 R) : V24 R :=
  ⟨smulv r X.x0, smulv r X.x1, smulv r X.x2, smulv r X.x3⟩

/-- Right multiplication by `a`. -/
def RA (h t : R) (X : V24 R) : V24 R :=
  ⟨RaT h t X.x0, RaT h t X.x1, smulv t X.x3, addv X.x2 (smulv h X.x3)⟩

/-- Right multiplication by `b`. -/
def RB (h t : R) (X : V24 R) : V24 R :=
  ⟨RbT h t X.x0, smulv t X.x2, addv X.x1 (smulv h X.x2), RaT h t X.x3⟩

/-- Right multiplication by `c`. -/
def RC (h t : R) (X : V24 R) : V24 R :=
  ⟨smulv t X.x1, addv X.x0 (smulv h X.x1), RbT h t X.x2, RbT h t X.x3⟩

/-- `Σ_k w_k Z_k`. -/
def lin24 (w : V6 R) (Z0 Z1 Z2 Z3 Z4 Z5 : V24 R) : V24 R :=
  add24 (smul24 w.c0 Z0) (add24 (smul24 w.c1 Z1) (add24 (smul24 w.c2 Z2)
    (add24 (smul24 w.c3 Z3) (add24 (smul24 w.c4 Z4) (smul24 w.c5 Z5)))))

/-- Right multiplication by the six-word element `v`. -/
def rmul6 (h t : R) (X : V24 R) (v : V6 R) : V24 R :=
  lin24 v X (RA h t X) (RB h t X) (RB h t (RA h t X)) (RA h t (RB h t X))
    (RA h t (RB h t (RA h t X)))

/-- The product on coefficient vectors. -/
def mul24 (h t : R) (X Y : V24 R) : V24 R :=
  add24 (rmul6 h t X Y.x0) (add24 (RC h t (rmul6 h t X Y.x1))
    (add24 (RB h t (RC h t (rmul6 h t X Y.x2))) (RA h t (RB h t (RC h t (rmul6 h t X Y.x3))))))

theorem ev24_smul (r : R) (X : V24 R) : r • ev24 a b c X = ev24 a b c (smul24 r X) := by
  simp only [ev24, smul24, smul_add, ← smul_mul_assoc, ev_smul]

theorem ev24_add (X Y : V24 R) : ev24 a b c X + ev24 a b c Y = ev24 a b c (add24 X Y) := by
  simp only [ev24, add24, ← ev_add, add_mul]; abel

theorem ev24_lin24 (w : V6 R) (Z0 Z1 Z2 Z3 Z4 Z5 : V24 R) :
    ev24 a b c (lin24 w Z0 Z1 Z2 Z3 Z4 Z5) = w.c0 • ev24 a b c Z0 + w.c1 • ev24 a b c Z1
      + w.c2 • ev24 a b c Z2 + w.c3 • ev24 a b c Z3 + w.c4 • ev24 a b c Z4
      + w.c5 • ev24 a b c Z5 := by
  simp only [lin24, ← ev24_add, ← ev24_smul]; abel


/-- Zero. -/
def zero24 : V24 R := ⟨zerov, zerov, zerov, zerov⟩

theorem ev24_zero : ev24 a b c (zero24 : V24 R) = 0 := by
  simp [ev24, zero24, ev_zero]

/-- The generator `a`. -/
def gA : V24 R := ⟨⟨0, 1, 0, 0, 0, 0⟩, zerov, zerov, zerov⟩
/-- The generator `b`. -/
def gB : V24 R := ⟨⟨0, 0, 1, 0, 0, 0⟩, zerov, zerov, zerov⟩
/-- The generator `c`. -/
def gC : V24 R := ⟨zerov, ⟨1, 0, 0, 0, 0, 0⟩, zerov, zerov⟩

theorem ev24_gA : ev24 a b c (gA : V24 R) = a := by simp [ev24, gA, ev, zerov]
theorem ev24_gB : ev24 a b c (gB : V24 R) = b := by simp [ev24, gB, ev, zerov]
theorem ev24_gC : ev24 a b c (gC : V24 R) = c := by simp [ev24, gC, ev, zerov]

variable (h t : R) (haa : a * a = h • a + t • (1 : A)) (hbb : b * b = h • b + t • (1 : A))
  (hcc : c * c = h • c + t • (1 : A))
  (hbab : b * (a * b) = a * (b * a)) (hcbc : c * (b * c) = b * (c * b)) (hca : c * a = a * c)

include haa hca in
theorem ev24_RA (X : V24 R) : ev24 a b c X * a = ev24 a b c (RA h t X) := by
  have r1 : c * (b * a) * a = h • (c * (b * a)) + t • (c * b) := by
    calc c * (b * a) * a = c * (b * (a * a)) := by simp only [mul_assoc]
      _ = _ := by rw [haa]; simp only [mul_add, mul_smul_comm, mul_one]
  have p1 : ev a b X.x1 * c * a = ev a b (RaT h t X.x1) * c := by
    rw [mul_assoc, hca, ← mul_assoc, ev_RaT a b h t haa]
  have p2 : ev a b X.x2 * (c * b) * a = ev a b X.x2 * (c * (b * a)) := by
    simp only [mul_assoc]
  have p3 : ev a b X.x3 * (c * (b * a)) * a
      = h • (ev a b X.x3 * (c * (b * a))) + t • (ev a b X.x3 * (c * b)) := by
    rw [mul_assoc, r1, mul_add, mul_smul_comm, mul_smul_comm]
  simp only [ev24, RA, add_mul, ev_RaT a b h t haa, p1, p2, p3, ← ev_add, ← ev_smul,
    smul_mul_assoc]
  abel

include haa hbb hbab hca in
theorem ev24_RB (X : V24 R) : ev24 a b c X * b = ev24 a b c (RB h t X) := by
  have r2 : c * b * b = h • (c * b) + t • c := by
    rw [mul_assoc, hbb, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
  have r3 : c * (b * a) * b = a * (c * (b * a)) := by
    calc c * (b * a) * b = c * (b * (a * b)) := by simp only [mul_assoc]
      _ = c * a * (b * a) := by rw [hbab, mul_assoc]
      _ = a * (c * (b * a)) := by rw [hca, mul_assoc]
  have p1 : ev a b X.x1 * c * b = ev a b X.x1 * (c * b) := mul_assoc _ _ _
  have p2 : ev a b X.x2 * (c * b) * b
      = h • (ev a b X.x2 * (c * b)) + t • (ev a b X.x2 * c) := by
    rw [mul_assoc, r2, mul_add, mul_smul_comm, mul_smul_comm]
  have p3 : ev a b X.x3 * (c * (b * a)) * b = ev a b (RaT h t X.x3) * (c * (b * a)) := by
    rw [mul_assoc, r3, ← mul_assoc, ev_RaT a b h t haa]
  simp only [ev24, RB, add_mul, ev_RbT a b h t haa hbb hbab, p1, p2, p3, ← ev_add, ← ev_smul,
    smul_mul_assoc]
  abel

include haa hbb hcc hbab hcbc hca in
theorem ev24_RC (X : V24 R) : ev24 a b c X * c = ev24 a b c (RC h t X) := by
  have r5 : c * b * c = b * (c * b) := by rw [mul_assoc, hcbc]
  have r6 : c * (b * a) * c = b * (c * (b * a)) := by
    calc c * (b * a) * c = c * (b * (a * c)) := by simp only [mul_assoc]
      _ = c * (b * c) * a := by rw [← hca]; simp only [mul_assoc]
      _ = b * (c * (b * a)) := by rw [hcbc]; simp only [mul_assoc]
  have p1 : ev a b X.x1 * c * c = h • (ev a b X.x1 * c) + t • ev a b X.x1 := by
    rw [mul_assoc, hcc, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
  have p2 : ev a b X.x2 * (c * b) * c = ev a b (RbT h t X.x2) * (c * b) := by
    rw [mul_assoc, r5, ← mul_assoc, ev_RbT a b h t haa hbb hbab]
  have p3 : ev a b X.x3 * (c * (b * a)) * c = ev a b (RbT h t X.x3) * (c * (b * a)) := by
    rw [mul_assoc, r6, ← mul_assoc, ev_RbT a b h t haa hbb hbab]
  simp only [ev24, RC, add_mul, p1, p2, p3, ← ev_add, ← ev_smul, smul_mul_assoc]
  abel

include haa hbb hbab hca in
theorem ev24_rmul6 (X : V24 R) (v : V6 R) :
    ev24 a b c X * ev a b v = ev24 a b c (rmul6 h t X v) := by
  rw [rmul6, ev24_lin24]
  simp only [ev, mul_add, mul_smul_comm, mul_one, ← mul_assoc, ev24_RA a b c h t haa hca,
    ev24_RB a b c h t haa hbb hbab hca]

include haa hbb hcc hbab hcbc hca in
theorem ev24_mul (X Y : V24 R) :
    ev24 a b c X * ev24 a b c Y = ev24 a b c (mul24 h t X Y) := by
  conv_lhs => arg 2; rw [ev24]
  simp only [mul24, ← ev24_add, mul_add, ← mul_assoc, ev24_rmul6 a b c h t haa hbb hbab hca,
    ev24_RC a b c h t haa hbb hcc hbab hcbc hca, ev24_RB a b c h t haa hbb hbab hca,
    ev24_RA a b c h t haa hca]
  abel

end Words


/-! ## The transfer cut from row and column quasi units -/

section Generic

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

/-- Row and column quasi units give quasi matrix units `e i k = l i * r k`. -/
theorem rowcol_units {d : ℕ} (κ : R) (E : A) (r l : Fin d → A)
    (hrl : ∀ j k, r j * l k = if j = k then κ • E else 0) (hlE : ∀ i, l i * E = κ • l i) :
    ∀ i k m p, (l i * r k) * (l m * r p) = if k = m then κ ^ 2 • (l i * r p) else 0 := by
  intro i k m p
  rw [show (l i * r k) * (l m * r p) = l i * (r k * l m) * r p by simp only [mul_assoc], hrl]
  split_ifs
  · rw [mul_smul_comm, hlE, smul_mul_assoc, smul_mul_assoc, smul_smul, sq]
  · simp

/-- **The transfer cut from row and column quasi units.** Let `E` be a quasi-idempotent of a cable
window `W`, `r k`, `l k` row and column quasi units (`r 0 = l 0 = E`,
`r j l k = δ_jk κ E`, `l i E = κ l i`), let the block element `Σ_k l k r k` commute with `W`,
and let `E y E ∈ R·E` for `y ∈ W`. Then for `x` left of and on the cable and `y` on and right
of it, `κ¹² tr(x E y) tr(E) = κ¹² Σ_k tr(x r_k) tr(l_k y)`. -/
theorem rowcol_cut [BraidedTower T] (OE : OcneanuExpectation T) (n L j : ℕ) (hnL : n ≤ L + 1)
    (d : ℕ) [NeZero d] (κ : R) (E : A) (r l : Fin d → A) (hr0 : r 0 = E) (hl0 : l 0 = E)
    (hr_mem : ∀ k, r k ∈ shiftedUpTo T n L) (hl_mem : ∀ k, l k ∈ shiftedUpTo T n L)
    (hrl : ∀ j k, r j * l k = if j = k then κ • E else 0) (hlE : ∀ i, l i * E = κ • l i)
    (hZ : ∀ y ∈ shiftedUpTo T n L, y * (∑ k, l k * r k) = (∑ k, l k * r k) * y)
    (hEmin : ∀ y ∈ shiftedUpTo T n L, ∃ μ : R, E * y * E = μ • E)
    (x : A) (hx : x ∈ shiftedUpTo T 0 L) (y : A) (hy : y ∈ shiftedUpTo T n (L + j))
    (hEr : ∀ k, E * r k = κ • r k) :
    κ ^ 12 * (T.tr (x * E * y) * T.tr E) = κ ^ 12 * ∑ k, T.tr (x * r k) * T.tr (l k * y) := by
  have hu := rowcol_units κ E r l hrl hlE
  have hEE : E * E = κ • E := by
    have := hrl 0 0; rwa [hr0, hl0, if_pos rfl] at this
  have key := CableOctetCut.quasi_transfer_cut OE n L j hnL d (κ ^ 2) (fun i k => l i * r k)
    (fun i k => (shiftedUpTo T n L).mul_mem (hl_mem i) (hr_mem k)) hu ?_ ?_ x hx y hy
  · simp only [hl0, hr0, hEE, hEr, hlE, mul_smul_comm, smul_mul_assoc, map_smul,
      smul_eq_mul] at key
    have hs : ∑ k, κ * T.tr (x * r k) * (κ * T.tr (l k * y))
        = κ ^ 2 * ∑ k, T.tr (x * r k) * T.tr (l k * y) := by
      rw [mul_sum]; exact sum_congr rfl fun k _ => by ring
    rw [hs] at key
    linear_combination key
  · intro z hz
    show κ ^ 2 • (l 0 * r 0 * z) = ∑ k, l 0 * r 0 * z * (l k * r k)
    rw [← mul_sum, mul_assoc (l 0 * r 0), hZ z hz, ← mul_assoc, mul_sum]
    simp_rw [hu]
    rw [sum_ite_eq univ (0 : Fin d), if_pos (mem_univ _), smul_mul_assoc]
  · intro z hz
    obtain ⟨μ, hμ⟩ := hEmin z hz
    refine ⟨κ * μ, ?_⟩
    show l 0 * r 0 * z * (l 0 * r 0) = (κ * μ) • (l 0 * r 0)
    rw [hl0, hr0]
    calc E * E * z * (E * E) = (κ • E) * z * (κ • E) := by rw [hEE]
      _ = (κ * κ) • (E * z * E) := by simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
      _ = (κ * μ) • (E * E) := by rw [hμ, hEE, smul_smul, smul_smul]; congr 1; ring

end Generic

/-! ## The four-strand window on the tower -/

section Tower

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

/-- The rescaled crossing `G = q g` satisfies `G² = (q² - 1) G + q²`. -/
theorem rescaled_quad (m : ℕ) (q qi : R) (hq : q * qi = 1)
    (h0 : T.g m * T.g m = (q - qi) • T.g m + 1) :
    (q • T.g m) * (q • T.g m) = (q ^ 2 - 1) • (q • T.g m) + (q ^ 2) • (1 : A) := by
  rw [smul_mul_smul_comm, h0, smul_add, smul_smul, smul_smul, sq]
  congr 2
  linear_combination (-q) * hq

/-- The unit vector of `1`. -/
def one24 : V24 R := ⟨⟨1, 0, 0, 0, 0, 0⟩, zerov, zerov, zerov⟩

/-- **The four-strand window is spanned by the 24 words** in the rescaled crossings
`G m = q • g m`. -/
theorem window_eq_ev24 [BraidedTower T] (n : ℕ) (q qi : R) (hq : q * qi = 1)
    (h0 : T.g n * T.g n = (q - qi) • T.g n + 1)
    (h1 : T.g (n + 1) * T.g (n + 1) = (q - qi) • T.g (n + 1) + 1)
    (h2 : T.g (n + 2) * T.g (n + 2) = (q - qi) • T.g (n + 2) + 1) :
    ∀ y ∈ shiftedUpTo T n (n + 2), ∃ X : V24 R,
      y = ev24 (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) X := by
  have hbab : (q • T.g (n + 1)) * ((q • T.g n) * (q • T.g (n + 1)))
      = (q • T.g n) * ((q • T.g (n + 1)) * (q • T.g n)) := by
    simp only [smul_mul_smul_comm, ← mul_assoc]
    rw [BraidedTower.braid (T := T) n]
  have hcbc : (q • T.g (n + 2)) * ((q • T.g (n + 1)) * (q • T.g (n + 2)))
      = (q • T.g (n + 1)) * ((q • T.g (n + 2)) * (q • T.g (n + 1))) := by
    simp only [smul_mul_smul_comm, ← mul_assoc]
    rw [BraidedTower.braid (T := T) (n + 1)]
  have hca : (q • T.g (n + 2)) * (q • T.g n) = (q • T.g n) * (q • T.g (n + 2)) := by
    rw [smul_mul_smul_comm, smul_mul_smul_comm, BraidedTower.far (T := T) (n + 2) n (by omega)]
  have hG := ev24_mul (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) (q ^ 2 - 1) (q ^ 2)
    (rescaled_quad n q qi hq h0) (rescaled_quad (n + 1) q qi hq h1)
    (rescaled_quad (n + 2) q qi hq h2) hbab hcbc hca
  set a := q • T.g n
  set b := q • T.g (n + 1)
  set c := q • T.g (n + 2)
  have hgen : ∀ (u : A), u = qi • (q • u) := fun u => by
    rw [smul_smul, mul_comm, hq, one_smul]
  have hgn : T.g n = ev24 a b c (⟨⟨0, qi, 0, 0, 0, 0⟩, zerov, zerov, zerov⟩ : V24 R) := by
    rw [hgen (T.g n)]; simp [ev24, ev, zerov, a, smul_comm qi q]
  have hgn1 :
      T.g (n + 1) = ev24 a b c (⟨⟨0, 0, qi, 0, 0, 0⟩, zerov, zerov, zerov⟩ : V24 R) := by
    rw [hgen (T.g (n + 1))]; simp [ev24, ev, zerov, b, smul_comm qi q]
  have hgn2 :
      T.g (n + 2) = ev24 a b c (⟨zerov, ⟨qi, 0, 0, 0, 0, 0⟩, zerov, zerov⟩ : V24 R) := by
    rw [hgen (T.g (n + 2))]; simp [ev24, ev, zerov, c, smul_comm qi q]
  have hone : (1 : A) = ev24 a b c (one24 : V24 R) := by simp [ev24, ev, zerov, one24]
  have hsub : ∀ (u : A) (X : V24 R) (r : R), u = ev24 a b c X →
      u - r • (1 : A) = ev24 a b c (add24 X (smul24 (-r) one24)) := by
    intro u X r hu
    rw [← ev24_add, ← ev24_smul, ← hone, hu, neg_smul, sub_eq_add_neg]
  intro y hy
  induction hy using Algebra.adjoin_induction with
  | mem x hx =>
      obtain ⟨m, hm1, hm2, hx⟩ := hx
      obtain rfl | rfl | rfl : m = n ∨ m = n + 1 ∨ m = n + 2 := by omega
      · rcases hx with rfl | rfl
        · exact ⟨_, hgn⟩
        · exact ⟨_, by rw [CableOctetCut.ginv_eq_sub _ _ h0]; exact hsub _ _ _ hgn⟩
      · rcases hx with rfl | rfl
        · exact ⟨_, hgn1⟩
        · exact ⟨_, by rw [CableOctetCut.ginv_eq_sub _ _ h1]; exact hsub _ _ _ hgn1⟩
      · rcases hx with rfl | rfl
        · exact ⟨_, hgn2⟩
        · exact ⟨_, by rw [CableOctetCut.ginv_eq_sub _ _ h2]; exact hsub _ _ _ hgn2⟩
  | algebraMap r =>
      exact ⟨smul24 r one24, by rw [← ev24_smul, ← hone, Algebra.algebraMap_eq_smul_one]⟩
  | add x y _ _ ihx ihy =>
      obtain ⟨X, rfl⟩ := ihx
      obtain ⟨Y, rfl⟩ := ihy
      exact ⟨add24 X Y, ev24_add _ _ _ X Y⟩
  | mul x y _ _ ihx ihy =>
      obtain ⟨X, rfl⟩ := ihx
      obtain ⟨Y, rfl⟩ := ihy
      exact ⟨mul24 (q ^ 2 - 1) (q ^ 2) X Y, hG X Y⟩

/-- An element commuting with the crossings of a window commutes with the whole window. -/
theorem comm_window [BraidedTower T] (n M : ℕ) (Z : A)
    (hg : ∀ m, n ≤ m → m ≤ M → T.g m * Z = Z * T.g m) :
    ∀ y ∈ shiftedUpTo T n M, y * Z = Z * y := by
  intro y hy
  induction hy using Algebra.adjoin_induction with
  | mem x hx =>
      obtain ⟨m, hm1, hm2, hx⟩ := hx
      obtain ⟨h, hh⟩ := BraidedTower.quad (T := T) m
      rcases hx with rfl | rfl
      · exact hg m hm1 hm2
      · rw [CableOctetCut.ginv_eq_sub _ _ hh, sub_mul, mul_sub, hg m hm1 hm2, smul_mul_assoc,
          mul_smul_comm, one_mul, mul_one]
  | algebraMap r => rw [Algebra.commutes]
  | add x y _ _ ihx ihy => rw [add_mul, mul_add, ihx, ihy]
  | mul x y _ _ ihx ihy => rw [mul_assoc, ihy, ← mul_assoc, ihx, mul_assoc]

end Tower

end QOU.MassTheory.MTower.CableH4Cut
