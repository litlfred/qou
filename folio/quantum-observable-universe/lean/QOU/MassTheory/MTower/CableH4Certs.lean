import QOU.MassTheory.MTower.CableH4Cut

/-!
# Kernel-checked certificates for the four-strand block units

Pure algebra over a commutative ring; no measured value; no division; no `native_decide`.
Owner, 2026-12-11: "go" and "Keep trying to close the gaps".

`CableH4Cut.rowcol_cut` needs explicit block units in the four-strand window. Their coefficients
are polynomials in `q` once the crossings are rescaled to `G = q g`, so each identity between
them is an identity of integer coefficient lists. This file is the bridge:

* `pe q l` evaluates a list `[c₀, c₁, …]` as `c₀ + q (c₁ + q (…))` in any commutative ring;
  `padd`, `pmul`, `tm` (times `q²`) and `hm` (times `q² - 1`) are list arithmetic with
  `pe_padd`, `pe_pmul`, `pe_tm`, `pe_hm`.
* `mul24L` is the 24-coefficient product of `CableH4Cut.mul24` on lists, and `map_mul24L` says
  that evaluation turns one into the other.
* `eq24L X Y = true`, which the kernel decides by computation, gives `elt X = elt Y` in the
  algebra (`elt_congr`), where `elt` is the element with coefficients `X` in the words of
  `a, b, c`.

The per-shape files `CableH4Cert22`, `CableH4Cert31` hold the data and the kernel checks;
`CableH4Shape22`, `CableH4Shape31` prove the cut on the tower from them.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableH4Certs

open QOU.MassTheory.MTower.CableOctetCut QOU.MassTheory.MTower.CableH4Cut

/-! ## Integer coefficient lists as polynomials in `q` -/

/-- `pe q [c₀, c₁, …] = c₀ + q (c₁ + q (…))`. -/
def pe {R : Type*} [CommRing R] (q : R) : List ℤ → R
  | [] => 0
  | c :: l => (c : R) + q * pe q l

/-- Sum of coefficient lists. -/
def padd : List ℤ → List ℤ → List ℤ
  | [], m => m
  | l, [] => l
  | a :: l, b :: m => (a + b) :: padd l m

/-- Integer multiple. -/
def pscal (c : ℤ) (l : List ℤ) : List ℤ := l.map (c * ·)

/-- Product of coefficient lists. -/
def pmul : List ℤ → List ℤ → List ℤ
  | [], _ => []
  | c :: l, m => padd (pscal c m) (0 :: pmul l m)

/-- Multiplication by `t = q²`: a shift. -/
def tm (l : List ℤ) : List ℤ := 0 :: 0 :: l
/-- Multiplication by `h = q² - 1`. -/
def hm (l : List ℤ) : List ℤ := padd (tm l) (pscal (-1) l)

section Eval
variable {R : Type*} [CommRing R] (q : R)

@[simp] theorem pe_nil : pe q [] = 0 := rfl
@[simp] theorem pe_cons (c : ℤ) (l : List ℤ) : pe q (c :: l) = (c : R) + q * pe q l := rfl

theorem pe_padd : ∀ l m : List ℤ, pe q (padd l m) = pe q l + pe q m
  | [], m => by simp [padd]
  | a :: l, [] => by simp [padd]
  | a :: l, b :: m => by simp only [padd, pe_cons, pe_padd l m, Int.cast_add]; ring

theorem pe_pscal (c : ℤ) : ∀ l : List ℤ, pe q (pscal c l) = (c : R) * pe q l
  | [] => by simp [pscal]
  | a :: l => by
      simp only [pscal, List.map_cons, pe_cons, Int.cast_mul] at *
      rw [show pe q (List.map (c * ·) l) = (c : R) * pe q l from pe_pscal c l]; ring

theorem pe_pmul : ∀ l m : List ℤ, pe q (pmul l m) = pe q l * pe q m
  | [], m => by simp [pmul]
  | c :: l, m => by
      simp only [pmul, pe_padd, pe_pscal, pe_cons, pe_pmul l m, Int.cast_zero]; ring

/-- A list of zeros evaluates to zero. -/
def allZero (l : List ℤ) : Bool := l.all (· == 0)

theorem pe_of_allZero : ∀ l : List ℤ, allZero l = true → pe q l = 0
  | [] => fun _ => rfl
  | c :: l => by
      intro h
      simp only [allZero, List.all_cons, Bool.and_eq_true, beq_iff_eq] at h
      rw [pe_cons, h.1, pe_of_allZero l (by simpa [allZero] using h.2)]; simp

end Eval

/-! ## Coefficient vectors over integer lists -/

/-- `x - y` on lists. -/
def psub (l m : List ℤ) : List ℤ := padd l (pscal (-1) m)

theorem pe_psub {R : Type*} [CommRing R] (q : R) (l m : List ℤ) :
    pe q (psub l m) = pe q l - pe q m := by
  simp [psub, pe_padd, pe_pscal]; ring

/-- Map a six-word vector. -/
def map6 {S T : Type*} (f : S → T) (v : V6 S) : V6 T :=
  ⟨f v.c0, f v.c1, f v.c2, f v.c3, f v.c4, f v.c5⟩

/-- Map a 24-coefficient vector. -/
def map24 {S T : Type*} (f : S → T) (X : V24 S) : V24 T :=
  ⟨map6 f X.x0, map6 f X.x1, map6 f X.x2, map6 f X.x3⟩

/-- `h = q² - 1` and `t = q²` as lists. -/
def hL : List ℤ := [-1, 0, 1]
/-- `t = q²`. -/
def tL : List ℤ := [0, 0, 1]

/-- List versions of the vector operations. -/
def addvL (v w : V6 (List ℤ)) : V6 (List ℤ) :=
  ⟨padd v.c0 w.c0, padd v.c1 w.c1, padd v.c2 w.c2, padd v.c3 w.c3, padd v.c4 w.c4, padd v.c5 w.c5⟩
/-- `t` times a six-word list vector. -/
def tmv (v : V6 (List ℤ)) : V6 (List ℤ) := ⟨tm v.c0, tm v.c1, tm v.c2, tm v.c3, tm v.c4, tm v.c5⟩
/-- `h` times a six-word list vector. -/
def hmv (v : V6 (List ℤ)) : V6 (List ℤ) := ⟨hm v.c0, hm v.c1, hm v.c2, hm v.c3, hm v.c4, hm v.c5⟩
/-- Scalar multiple on lists. -/
def smulvL (r : List ℤ) (v : V6 (List ℤ)) : V6 (List ℤ) :=
  ⟨pmul r v.c0, pmul r v.c1, pmul r v.c2, pmul r v.c3, pmul r v.c4, pmul r v.c5⟩
/-- `RaT` on lists. -/
def RaL (v : V6 (List ℤ)) : V6 (List ℤ) :=
  ⟨tm v.c1, padd v.c0 (hm v.c1), tm v.c4, tm v.c5, padd v.c2 (hm v.c4), padd v.c3 (hm v.c5)⟩
/-- `RbT` on lists. -/
def RbL (v : V6 (List ℤ)) : V6 (List ℤ) :=
  ⟨tm v.c2, tm v.c3, padd v.c0 (hm v.c2), padd v.c1 (hm v.c3), tm v.c5, padd v.c4 (hm v.c5)⟩
/-- Sum. -/
def add24L (X Y : V24 (List ℤ)) : V24 (List ℤ) :=
  ⟨addvL X.x0 Y.x0, addvL X.x1 Y.x1, addvL X.x2 Y.x2, addvL X.x3 Y.x3⟩
/-- Scalar multiple. -/
def smul24L (r : List ℤ) (X : V24 (List ℤ)) : V24 (List ℤ) :=
  ⟨smulvL r X.x0, smulvL r X.x1, smulvL r X.x2, smulvL r X.x3⟩
/-- `RA` on lists. -/
def RAL (X : V24 (List ℤ)) : V24 (List ℤ) :=
  ⟨RaL X.x0, RaL X.x1, tmv X.x3, addvL X.x2 (hmv X.x3)⟩
/-- `RB` on lists. -/
def RBL (X : V24 (List ℤ)) : V24 (List ℤ) :=
  ⟨RbL X.x0, tmv X.x2, addvL X.x1 (hmv X.x2), RaL X.x3⟩
/-- `RC` on lists. -/
def RCL (X : V24 (List ℤ)) : V24 (List ℤ) :=
  ⟨tmv X.x1, addvL X.x0 (hmv X.x1), RbL X.x2, RbL X.x3⟩
/-- `lin24` on lists. -/
def lin24L (w : V6 (List ℤ)) (Z0 Z1 Z2 Z3 Z4 Z5 : V24 (List ℤ)) : V24 (List ℤ) :=
  add24L (smul24L w.c0 Z0) (add24L (smul24L w.c1 Z1) (add24L (smul24L w.c2 Z2)
    (add24L (smul24L w.c3 Z3) (add24L (smul24L w.c4 Z4) (smul24L w.c5 Z5)))))
/-- `rmul6` on lists. -/
def rmul6L (X : V24 (List ℤ)) (v : V6 (List ℤ)) : V24 (List ℤ) :=
  lin24L v X (RAL X) (RBL X) (RBL (RAL X)) (RAL (RBL X)) (RAL (RBL (RAL X)))
/-- `mul24` on lists. -/
def mul24L (X Y : V24 (List ℤ)) : V24 (List ℤ) :=
  add24L (rmul6L X Y.x0) (add24L (RCL (rmul6L X Y.x1))
    (add24L (RBL (RCL (rmul6L X Y.x2))) (RAL (RBL (RCL (rmul6L X Y.x3))))))
/-- All six coefficients of `v - w` vanish. -/
def eq6L (v w : V6 (List ℤ)) : Bool :=
  allZero (psub v.c0 w.c0) && allZero (psub v.c1 w.c1) && allZero (psub v.c2 w.c2) &&
    allZero (psub v.c3 w.c3) && allZero (psub v.c4 w.c4) && allZero (psub v.c5 w.c5)

/-- All 24 coefficients of `X - Y` vanish. -/
def eq24L (X Y : V24 (List ℤ)) : Bool :=
  eq6L X.x0 Y.x0 && eq6L X.x1 Y.x1 && eq6L X.x2 Y.x2 && eq6L X.x3 Y.x3

section Hom
variable {R : Type*} [CommRing R] (q : R)

theorem pe_hL : pe q hL = q ^ 2 - 1 := by simp [hL]; ring
theorem pe_tL : pe q tL = q ^ 2 := by simp [tL]; ring

theorem pe_tm (l : List ℤ) : pe q (tm l) = q ^ 2 * pe q l := by simp [tm]; ring
theorem pe_hm (l : List ℤ) : pe q (hm l) = (q ^ 2 - 1) * pe q l := by
  simp [hm, pe_padd, pe_tm, pe_pscal]; ring
theorem map_tmv (v : V6 (List ℤ)) : map6 (pe q) (tmv v) = smulv (q ^ 2) (map6 (pe q) v) := by
  simp [map6, tmv, smulv, pe_tm]
theorem map_hmv (v : V6 (List ℤ)) : map6 (pe q) (hmv v) = smulv (q ^ 2 - 1) (map6 (pe q) v) := by
  simp [map6, hmv, smulv, pe_hm]

theorem map_RaL (v : V6 (List ℤ)) : map6 (pe q) (RaL v)
    = RaT (q ^ 2 - 1) (q ^ 2) (map6 (pe q) v) := by
  simp [map6, RaL, RaT, pe_padd, pe_tm, pe_hm]
theorem map_RbL (v : V6 (List ℤ)) : map6 (pe q) (RbL v)
    = RbT (q ^ 2 - 1) (q ^ 2) (map6 (pe q) v) := by
  simp [map6, RbL, RbT, pe_padd, pe_tm, pe_hm]
theorem map_addvL (v w : V6 (List ℤ)) : map6 (pe q) (addvL v w)
    = addv (map6 (pe q) v) (map6 (pe q) w) := by
  simp [map6, addvL, addv, pe_padd]
theorem map_smulvL (r : List ℤ) (v : V6 (List ℤ)) :
    map6 (pe q) (smulvL r v) = smulv (pe q r) (map6 (pe q) v) := by
  simp [map6, smulvL, smulv, pe_pmul]
theorem map_RAL (X : V24 (List ℤ)) : map24 (pe q) (RAL X)
    = RA (q ^ 2 - 1) (q ^ 2) (map24 (pe q) X) := by
  simp only [map24, RAL, RA, map_RaL, map_tmv, map_hmv, map_addvL]
theorem map_RBL (X : V24 (List ℤ)) : map24 (pe q) (RBL X)
    = RB (q ^ 2 - 1) (q ^ 2) (map24 (pe q) X) := by
  simp only [map24, RBL, RB, map_RaL, map_RbL, map_tmv, map_hmv, map_addvL]
theorem map_RCL (X : V24 (List ℤ)) : map24 (pe q) (RCL X)
    = RC (q ^ 2 - 1) (q ^ 2) (map24 (pe q) X) := by
  simp only [map24, RCL, RC, map_RbL, map_tmv, map_hmv, map_addvL]
theorem map_add24L (X Y : V24 (List ℤ)) :
    map24 (pe q) (add24L X Y) = add24 (map24 (pe q) X) (map24 (pe q) Y) := by
  simp only [map24, add24L, add24, map_addvL]
theorem map_smul24L (r : List ℤ) (X : V24 (List ℤ)) :
    map24 (pe q) (smul24L r X) = smul24 (pe q r) (map24 (pe q) X) := by
  simp only [map24, smul24L, smul24, map_smulvL]
@[simp] theorem map24_x0 (X : V24 (List ℤ)) : (map24 (pe q) X).x0 = map6 (pe q) X.x0 := rfl
@[simp] theorem map24_x1 (X : V24 (List ℤ)) : (map24 (pe q) X).x1 = map6 (pe q) X.x1 := rfl
@[simp] theorem map24_x2 (X : V24 (List ℤ)) : (map24 (pe q) X).x2 = map6 (pe q) X.x2 := rfl
@[simp] theorem map24_x3 (X : V24 (List ℤ)) : (map24 (pe q) X).x3 = map6 (pe q) X.x3 := rfl
@[simp] theorem map6_c0 (v : V6 (List ℤ)) : (map6 (pe q) v).c0 = pe q v.c0 := rfl
@[simp] theorem map6_c1 (v : V6 (List ℤ)) : (map6 (pe q) v).c1 = pe q v.c1 := rfl
@[simp] theorem map6_c2 (v : V6 (List ℤ)) : (map6 (pe q) v).c2 = pe q v.c2 := rfl
@[simp] theorem map6_c3 (v : V6 (List ℤ)) : (map6 (pe q) v).c3 = pe q v.c3 := rfl
@[simp] theorem map6_c4 (v : V6 (List ℤ)) : (map6 (pe q) v).c4 = pe q v.c4 := rfl
@[simp] theorem map6_c5 (v : V6 (List ℤ)) : (map6 (pe q) v).c5 = pe q v.c5 := rfl

theorem map_rmul6L (X : V24 (List ℤ)) (v : V6 (List ℤ)) :
    map24 (pe q) (rmul6L X v) = rmul6 (q ^ 2 - 1) (q ^ 2) (map24 (pe q) X) (map6 (pe q) v) := by
  rw [rmul6L, rmul6, lin24L, lin24]
  simp only [map_add24L, map_smul24L, map_RAL, map_RBL, map6_c0, map6_c1, map6_c2, map6_c3,
    map6_c4, map6_c5]

theorem map_mul24L (X Y : V24 (List ℤ)) :
    map24 (pe q) (mul24L X Y) = mul24 (q ^ 2 - 1) (q ^ 2) (map24 (pe q) X) (map24 (pe q) Y) := by
  rw [mul24L, mul24]
  simp only [map_add24L, map_rmul6L, map_RAL, map_RBL, map_RCL, map24_x0, map24_x1, map24_x2,
    map24_x3]

theorem map6_eq_of_eq6L (v w : V6 (List ℤ)) (h : eq6L v w = true) :
    map6 (pe q) v = map6 (pe q) w := by
  have k : ∀ l m : List ℤ, allZero (psub l m) = true → pe q l = pe q m := fun l m hz => by
    have := pe_of_allZero q _ hz; rw [pe_psub] at this; exact sub_eq_zero.mp this
  simp only [eq6L, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩, h5⟩ := h
  simp only [map6, k _ _ h0, k _ _ h1, k _ _ h2, k _ _ h3, k _ _ h4, k _ _ h5]

theorem map_eq_of_eq24L (X Y : V24 (List ℤ)) (h : eq24L X Y = true) :
    map24 (pe q) X = map24 (pe q) Y := by
  simp only [eq24L, Bool.and_eq_true] at h
  obtain ⟨⟨⟨h0, h1⟩, h2⟩, h3⟩ := h
  simp only [map24, map6_eq_of_eq6L q _ _ h0, map6_eq_of_eq6L q _ _ h1, map6_eq_of_eq6L q _ _ h2,
    map6_eq_of_eq6L q _ _ h3]

end Hom


/-! ## Fixed list vectors -/

/-- The zero six-word list vector. -/
def z6L : V6 (List ℤ) := ⟨[], [], [], [], [], []⟩
/-- The unit six-word list vector at word `w`. -/
def u6L (w : Fin 6) : V6 (List ℤ) :=
  ⟨if w = 0 then [1] else [], if w = 1 then [1] else [], if w = 2 then [1] else [],
    if w = 3 then [1] else [], if w = 4 then [1] else [], if w = 5 then [1] else []⟩
/-- The unit list vector at block `i`, word `w`. -/
def unitL (i : Fin 4) (w : Fin 6) : V24 (List ℤ) :=
  ⟨if i = 0 then u6L w else z6L, if i = 1 then u6L w else z6L, if i = 2 then u6L w else z6L,
    if i = 3 then u6L w else z6L⟩
/-- The zero list vector. -/
def zero24L : V24 (List ℤ) := ⟨z6L, z6L, z6L, z6L⟩
/-- The generator `a`. -/
def gAL : V24 (List ℤ) := unitL 0 1
/-- The generator `b`. -/
def gBL : V24 (List ℤ) := unitL 0 2
/-- The generator `c`. -/
def gCL : V24 (List ℤ) := unitL 1 0

/-! ## From list certificates to the algebra -/

section Glue

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (a b c : A) (q : R)

/-- The element of `A` with integer-list coefficients `X`, in the words of `a, b, c`. -/
def elt (X : V24 (List ℤ)) : A := ev24 a b c (map24 (pe q) X)

theorem elt_smul (r : List ℤ) (X : V24 (List ℤ)) :
    pe q r • elt a b c q X = elt a b c q (smul24L r X) := by
  rw [elt, elt, map_smul24L, ev24_smul]

theorem elt_add (X Y : V24 (List ℤ)) :
    elt a b c q X + elt a b c q Y = elt a b c q (add24L X Y) := by
  rw [elt, elt, elt, map_add24L, ev24_add]

theorem elt_congr (X Y : V24 (List ℤ)) (h : eq24L X Y = true) :
    elt a b c q X = elt a b c q Y := by
  rw [elt, elt, map_eq_of_eq24L q X Y h]

theorem elt_zero : elt a b c q zero24L = 0 := by
  simp [elt, zero24L, z6L, map24, map6, ev24, ev]

theorem elt_gAL : elt a b c q gAL = a := by
  simp [elt, gAL, unitL, u6L, z6L, map24, map6, ev24, ev]
theorem elt_gBL : elt a b c q gBL = b := by
  simp [elt, gBL, unitL, u6L, z6L, map24, map6, ev24, ev]
theorem elt_gCL : elt a b c q gCL = c := by
  simp [elt, gCL, unitL, u6L, z6L, map24, map6, ev24, ev]

/-- The coordinate of `X` at block `i`, word `w`. -/
def coord (X : V24 R) (i : Fin 4) (w : Fin 6) : R :=
  (fun v : V6 R => ![v.c0, v.c1, v.c2, v.c3, v.c4, v.c5] w) (![X.x0, X.x1, X.x2, X.x3] i)

theorem ev24_decomp (X : V24 R) :
    ev24 a b c X = ∑ i, ∑ w, coord X i w • elt a b c q (unitL i w) := by
  simp [Fin.sum_univ_four, Fin.sum_univ_six, coord, elt, unitL, u6L, z6L, map24, map6, ev24, ev,
    add_mul]

variable (haa : a * a = (q ^ 2 - 1) • a + (q ^ 2) • (1 : A))
  (hbb : b * b = (q ^ 2 - 1) • b + (q ^ 2) • (1 : A))
  (hcc : c * c = (q ^ 2 - 1) • c + (q ^ 2) • (1 : A)) (hbab : b * (a * b) = a * (b * a))
  (hcbc : c * (b * c) = b * (c * b)) (hca : c * a = a * c)

include haa hbb hcc hbab hcbc hca in
theorem elt_mul (X Y : V24 (List ℤ)) :
    elt a b c q X * elt a b c q Y = elt a b c q (mul24L X Y) := by
  rw [elt, elt, elt, ev24_mul a b c (q ^ 2 - 1) (q ^ 2) haa hbb hcc hbab hcbc hca, map_mul24L]

end Glue

/-! ## The window on the tower -/

section TowerGlue

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {T : MarkovTrace R A}

theorem ev24_mem_window (n : ℕ) (q : R) (X : V24 R) :
    ev24 (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) X ∈ shiftedUpTo T n (n + 2) := by
  have ga : T.g n ∈ shiftedUpTo T n (n + 2) :=
    Algebra.subset_adjoin ⟨n, le_rfl, by omega, Or.inl rfl⟩
  have gb : T.g (n + 1) ∈ shiftedUpTo T n (n + 2) :=
    Algebra.subset_adjoin ⟨n + 1, by omega, by omega, Or.inl rfl⟩
  have gc : T.g (n + 2) ∈ shiftedUpTo T n (n + 2) :=
    Algebra.subset_adjoin ⟨n + 2, by omega, le_rfl, Or.inl rfl⟩
  have ha := Subalgebra.smul_mem _ ga q
  have hb := Subalgebra.smul_mem _ gb q
  have hc := Subalgebra.smul_mem _ gc q
  have hev : ∀ v : V6 R, ev (q • T.g n) (q • T.g (n + 1)) v ∈ shiftedUpTo T n (n + 2) := by
    intro v
    unfold ev
    exact add_mem (add_mem (add_mem (add_mem (add_mem
      (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)
      (Subalgebra.smul_mem _ ha _)) (Subalgebra.smul_mem _ hb _))
      (Subalgebra.smul_mem _ (mul_mem ha hb) _)) (Subalgebra.smul_mem _ (mul_mem hb ha) _))
      (Subalgebra.smul_mem _ (mul_mem ha (mul_mem hb ha)) _)
  unfold ev24
  exact add_mem (add_mem (add_mem (hev _) (mul_mem (hev _) hc)) (mul_mem (hev _) (mul_mem hc hb)))
    (mul_mem (hev _) (mul_mem hc (mul_mem hb ha)))

end TowerGlue

end QOU.MassTheory.MTower.CableH4Certs
