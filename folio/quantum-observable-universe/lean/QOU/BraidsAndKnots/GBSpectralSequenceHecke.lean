import QOU.BraidsAndKnots.GBSpectralSequenceFirstPage
import Mathlib.GroupTheory.Coxeter.Length

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `QOU.BraidKnot.FirstPage` — the Iwahori–Hecke multiplication is length-filtered with graded algebra the nil-Coxeter algebra

LaTeX label: `prop:gb-spectral-sequence`, part (2)
(bean `qou-6ks0`). Companion of `GBSpectralSequenceFirstPage`, which proves `d₀ = d_B` on
`gr^p` for every algebra whose structure constants `c` satisfy `IsLengthFiltered ℓ c`, with
`B` the algebra of `topPart ℓ c`. That file checks the hypothesis for `H₃(R, q)` from its
explicit table. This file proves it for **every** Hecke algebra of a Coxeter group, from the
defining multiplication rule alone ([geckpfeiffer2000] §4.4, [humphreys1990] §7.1–7.3), and
identifies the graded algebra with the nil-Coxeter algebra.

**Setting (ring-first).** `CoxeterLengthData W I` records what the argument uses of a Coxeter
group `W` with simple reflections `s_i` (`i : I`) and length `ℓ`: a multiplication, the unit,
`s_i s_i u = u`, `(s_i u) w = s_i (u w)`, `ℓ(s_i w) = ℓ w ± 1`, `ℓ(xy) ≤ ℓ x + ℓ y`,
`ℓ u = 0 → u = 1`, and a left descent `ℓ(s_i u) + 1 = ℓ u` for every `u ≠ 1`. Every Coxeter
system in Mathlib gives such data (`coxeterLengthData`); for `S_n` take type `A_{n−1}`.
`IsHeckeTable D h c` says that `c u w v` (the coefficient of `T_v` in `T_u T_w`) is the
multiplication of a Hecke algebra in its standard basis, with `h = q − q⁻¹` and
`T_s² = h T_s + 1` (the convention of `LengthSpectralSequenceH3`):

* `T_1 T_w = T_w`;
* `T_s T_w = T_{sw}` if `ℓ(sw) = ℓ(w) + 1`;
* `T_s T_w = h T_w + T_{sw}` if `ℓ(sw) + 1 = ℓ(w)`;
* `(T_s T_b) T_d = T_s (T_b T_d)` whenever `ℓ(sb) = ℓ(b) + 1` (the only instances of
  associativity the argument uses).

Only these relations are used: the Hecke algebra itself is not constructed here.

**Results.**

* `IsHeckeTable.factor` — `T_u = T_s T_{su}` for a left descent `s` of `u`, so
  `c u w v = Σ_z c(su, w, z) c(s, z, v)`.
* `IsHeckeTable.coeff_eq_zero_of_len_lt`, `IsHeckeTable.isLengthFiltered` — **(a)** `T_u T_w`
  has no component of length above `ℓ u + ℓ w`: the length filtration is multiplicative.
* `IsHeckeTable.coeff_top`, `IsHeckeTable.topPart_eq_nilCoxeter` — **(b)** its component of
  length exactly `ℓ u + ℓ w` is `T_{uw}` when `ℓ(uw) = ℓ u + ℓ w` and `0` otherwise: the graded
  algebra `gr_L H` is the nil-Coxeter algebra (`nilCoxeterTable`).
* `IsHeckeTable.proj_coordDiff` — so `d₀ = d_{NC}` on `gr^p` of the Hochschild complex.
* `coxeterLengthData` — every Mathlib `CoxeterSystem` supplies the Coxeter data;
  `coxeter_hecke_first_page` is the statement for a finite Coxeter system.
* `H3.coxData3`, `H3.h3_isHeckeTable` — the table `heckeTbl` of `H₃(R, q)` satisfies the
  predicate (so it is not vacuous), and `H3.h3_topPart_eq_ncTbl'` recovers
  `h3_topPart_eq_ncTbl` from (b).

Both proofs are inductions on `ℓ u` along a left descent. For (a): `c(su, w, z) = 0` unless
`ℓ z ≤ ℓ u − 1 + ℓ w`, and `c(s, z, v) = 0` unless `ℓ v ≤ ℓ z + 1`. For (b): at
`ℓ v = ℓ u + ℓ w` only `ℓ z = ℓ(su) + ℓ w` contributes; there `T_{su} T_w` contributes only
`z = (su)w`, if lengths add, and `T_s T_z` only `v = sz = uw`, if `ℓ(sz) = ℓ z + 1`; the two
length conditions together say `ℓ(uw) = ℓ u + ℓ w`, by `ℓ((su)w) ≤ ℓ(su) + ℓ w`.

**Elsewhere.** The length data of `S_{n+1}` (adjacent transpositions, inversion count) is
`PermLength.permLengthData` in `GBSpectralSequencePerm`, which does not go through a
`CoxeterSystem` instance (none for `Equiv.Perm (Fin n)` in Mathlib at the pinned revision);
the existence of structure constants with `IsHeckeTable` is `GBSpectralSequenceHeckeExists`,
and for `S_{n+1}` `PermLength.permHeckeC_isHeckeTable`. `E₁ = H(E₀)`
([weibel1994] §5.4) is `GBSpectralSequenceE1`.

Ring-first: no field, no fraction, no `classical`; case splits are on decidable equality of
`W` and on natural-number equalities of lengths.
-/

namespace QOU.BraidKnot

namespace FirstPage

/-- What the length argument uses of a Coxeter group `W` with simple reflections indexed by
`I`: multiplication, unit, generators, length, and the length laws. -/
structure CoxeterLengthData (W : Type*) (I : Type*) where
  /-- Multiplication. -/
  mul : W → W → W
  /-- The identity. -/
  one : W
  /-- The simple reflections. -/
  gen : I → W
  /-- Coxeter length. -/
  len : W → ℕ
  one_mul : ∀ w, mul one w = w
  gen_gen : ∀ i u, mul (gen i) (mul (gen i) u) = u
  mul_assoc_gen : ∀ i u w, mul (mul (gen i) u) w = mul (gen i) (mul u w)
  len_gen_mul : ∀ i w, len (mul (gen i) w) = len w + 1 ∨ len (mul (gen i) w) + 1 = len w
  len_mul_le : ∀ x y, len (mul x y) ≤ len x + len y
  eq_one_of_len_eq_zero : ∀ u, len u = 0 → u = one
  exists_descent : ∀ u, len u ≠ 0 → ∃ i, len (mul (gen i) u) + 1 = len u

variable {R : Type*} [CommRing R] {W : Type*} {I : Type*}

/-- The length as an integer weight, the form `IsLengthFiltered` and `topPart` take. -/
def CoxeterLengthData.zlen (D : CoxeterLengthData W I) : W → ℤ := fun w => (D.len w : ℤ)

/-- `c` is the multiplication of a Hecke algebra of `D` in its standard basis `{T_w}`
(`c u w v` = coefficient of `T_v` in `T_u T_w`), with `T_s² = h T_s + 1`. -/
structure IsHeckeTable [Fintype W] [DecidableEq W] (D : CoxeterLengthData W I) (h : R)
    (c : W → W → W → R) : Prop where
  one_left : ∀ w v, c D.one w v = if v = w then 1 else 0
  gen_up : ∀ i w v, D.len (D.mul (D.gen i) w) = D.len w + 1 →
    c (D.gen i) w v = if v = D.mul (D.gen i) w then 1 else 0
  gen_down : ∀ i w v, D.len (D.mul (D.gen i) w) + 1 = D.len w →
    c (D.gen i) w v = (if v = w then h else 0) + if v = D.mul (D.gen i) w then 1 else 0
  assoc_up : ∀ i b d v, D.len (D.mul (D.gen i) b) = D.len b + 1 →
    ∑ z, c (D.gen i) b z * c z d v = ∑ z, c b d z * c (D.gen i) z v

/-- Structure constants of the nil-Coxeter algebra: `T_u T_w = T_{uw}` when lengths add,
`0` otherwise. -/
def nilCoxeterTable [DecidableEq W] (D : CoxeterLengthData W I) : W → W → W → R :=
  fun u w v =>
    if D.len (D.mul u w) = D.len u + D.len w then (if v = D.mul u w then 1 else 0) else 0

section Hecke

variable [Fintype W] [DecidableEq W] {D : CoxeterLengthData W I} {h : R}
  {c : W → W → W → R}

/-- `T_s T_z` has no component of length above `ℓ z + 1`. -/
theorem IsHeckeTable.gen_eq_zero (hc : IsHeckeTable D h c) (i : I) (z v : W)
    (hv : D.len z + 1 < D.len v) : c (D.gen i) z v = 0 := by
  have h2 : v ≠ D.mul (D.gen i) z := fun e => by
    rcases D.len_gen_mul i z with hu | hd
    · rw [← e] at hu; omega
    · rw [← e] at hd; omega
  have h1 : v ≠ z := fun e => by rw [e] at hv; omega
  rcases D.len_gen_mul i z with hu | hd
  · rw [hc.gen_up i z v hu, if_neg h2]
  · rw [hc.gen_down i z v hd, if_neg h1, if_neg h2, add_zero]

/-- The component of `T_s T_z` of length `ℓ z + 1` is `T_{sz}`, present only if
`ℓ(sz) = ℓ z + 1`. -/
theorem IsHeckeTable.gen_top (hc : IsHeckeTable D h c) (i : I) (z v : W)
    (hv : D.len v = D.len z + 1) :
    c (D.gen i) z v = if v = D.mul (D.gen i) z then 1 else 0 := by
  rcases D.len_gen_mul i z with hu | hd
  · exact hc.gen_up i z v hu
  · have h1 : v ≠ z := fun e => by rw [e] at hv; omega
    have h2 : v ≠ D.mul (D.gen i) z := fun e => by rw [← e] at hd; omega
    rw [hc.gen_down i z v hd, if_neg h1, if_neg h2, zero_add]

/-- **`T_u = T_s T_{su}`** for a left descent `s` of `u`, in coordinates:
`c u w v = Σ_z c(su, w, z) c(s, z, v)`. -/
theorem IsHeckeTable.factor (hc : IsHeckeTable D h c) {u : W} {i : I}
    (hi : D.len (D.mul (D.gen i) u) + 1 = D.len u) (w v : W) :
    c u w v = ∑ z, c (D.mul (D.gen i) u) w z * c (D.gen i) z v := by
  have hup : D.len (D.mul (D.gen i) (D.mul (D.gen i) u))
      = D.len (D.mul (D.gen i) u) + 1 := by
    rw [D.gen_gen]; omega
  rw [← hc.assoc_up i (D.mul (D.gen i) u) w v hup]
  have hterm : ∀ z, c (D.gen i) (D.mul (D.gen i) u) z * c z w v
      = if z = u then c u w v else 0 := by
    intro z
    rw [hc.gen_up i _ z hup, D.gen_gen]
    by_cases hz : z = u
    · subst hz; simp
    · simp [hz]
  rw [Finset.sum_congr rfl (fun z _ => hterm z)]
  simp

/-- **(a), pointwise.** `T_u T_w` has no component of length above `ℓ u + ℓ w`. -/
theorem IsHeckeTable.coeff_eq_zero_of_len_lt (hc : IsHeckeTable D h c) :
    ∀ (n : ℕ) (u : W), D.len u = n → ∀ w v, D.len u + D.len w < D.len v → c u w v = 0 := by
  intro n
  induction n with
  | zero =>
    intro u hu w v hlt
    have hv : v ≠ w := fun e => by rw [e] at hlt; omega
    rw [D.eq_one_of_len_eq_zero u hu, hc.one_left, if_neg hv]
  | succ n ih =>
    intro u hu w v hlt
    obtain ⟨i, hi⟩ := D.exists_descent u (by omega)
    rw [hc.factor hi]
    refine Finset.sum_eq_zero (fun z _ => ?_)
    by_cases hz : D.len z + 1 < D.len v
    · rw [hc.gen_eq_zero i z v hz, mul_zero]
    · rw [ih _ (by omega) w z (by omega), zero_mul]

/-- **(a).** The length filtration of a Hecke algebra is multiplicative. -/
theorem IsHeckeTable.isLengthFiltered (hc : IsHeckeTable D h c) :
    IsLengthFiltered D.zlen c := by
  intro u w v huv
  simp only [CoxeterLengthData.zlen] at huv
  exact hc.coeff_eq_zero_of_len_lt _ u rfl w v (by omega)

/-- **(b), pointwise.** The component of `T_u T_w` of length `ℓ u + ℓ w` is that of the
nil-Coxeter product: `T_{uw}` if `ℓ(uw) = ℓ u + ℓ w`, else `0`. -/
theorem IsHeckeTable.coeff_top (hc : IsHeckeTable D h c) :
    ∀ (n : ℕ) (u : W), D.len u = n → ∀ w v, D.len v = D.len u + D.len w →
      c u w v = nilCoxeterTable D u w v := by
  intro n
  induction n with
  | zero =>
    intro u hu w v hv
    have hu1 := D.eq_one_of_len_eq_zero u hu
    subst hu1
    unfold nilCoxeterTable
    rw [hc.one_left, D.one_mul, if_pos (show D.len w = D.len D.one + D.len w by omega)]
  | succ n ih =>
    intro u hu w v hv
    obtain ⟨i, hi⟩ := D.exists_descent u (by omega)
    have hu' : D.len (D.mul (D.gen i) u) = n := by omega
    have hsz0 : D.mul (D.gen i) (D.mul (D.mul (D.gen i) u) w) = D.mul u w := by
      rw [← D.mul_assoc_gen, D.gen_gen]
    have hz0 : D.mul (D.mul (D.gen i) u) w = D.mul (D.gen i) (D.mul u w) := by
      rw [← hsz0, D.gen_gen]
    rw [hc.factor hi]
    have hterm : ∀ z, c (D.mul (D.gen i) u) w z * c (D.gen i) z v
        = if z = D.mul (D.mul (D.gen i) u) w then
            (if D.len z = D.len (D.mul (D.gen i) u) + D.len w ∧ v = D.mul u w then 1 else 0)
          else 0 := by
      intro z
      by_cases hzv : D.len z + 1 = D.len v
      · rw [ih _ hu' w z (by omega), hc.gen_top i z v (by omega)]
        unfold nilCoxeterTable
        by_cases hz : z = D.mul (D.mul (D.gen i) u) w
        · subst hz
          rw [hsz0]
          by_cases ha : D.len (D.mul (D.mul (D.gen i) u) w)
              = D.len (D.mul (D.gen i) u) + D.len w
          · by_cases hb : v = D.mul u w <;> simp [ha, hb]
          · simp [ha]
        · simp [hz]
      · have hl : c (D.mul (D.gen i) u) w z * c (D.gen i) z v = 0 := by
          by_cases hz : D.len z + 1 < D.len v
          · rw [hc.gen_eq_zero i z v hz, mul_zero]
          · rw [hc.coeff_eq_zero_of_len_lt _ _ rfl w z (by omega), zero_mul]
        rw [hl]
        by_cases hz : z = D.mul (D.mul (D.gen i) u) w
        · rw [if_pos hz, if_neg (fun hab => by omega)]
        · rw [if_neg hz]
    rw [Finset.sum_congr rfl (fun z _ => hterm z)]
    simp only [Finset.sum_ite_eq', Finset.mem_univ, if_true]
    unfold nilCoxeterTable
    by_cases hb : v = D.mul u w
    · subst hb
      have hle := D.len_mul_le (D.mul (D.gen i) u) w
      have hpm := D.len_gen_mul i (D.mul u w)
      rw [← hz0] at hpm
      rw [if_pos ⟨by omega, rfl⟩, if_pos (by omega), if_pos rfl]
    · simp [hb]

/-- **(b).** The graded algebra `gr_L` of a Hecke algebra is the nil-Coxeter algebra. -/
theorem IsHeckeTable.topPart_eq_nilCoxeter (hc : IsHeckeTable D h c) :
    topPart D.zlen c = nilCoxeterTable D := by
  funext u w v
  unfold topPart
  simp only [CoxeterLengthData.zlen]
  by_cases hv : (D.len v : ℤ) = D.len u + D.len w
  · rw [if_pos hv]
    exact hc.coeff_top _ u rfl w v (by omega)
  · rw [if_neg hv]
    unfold nilCoxeterTable
    by_cases ha : D.len (D.mul u w) = D.len u + D.len w
    · have hb : v ≠ D.mul u w := fun e => by rw [e] at hv; omega
      rw [if_pos ha, if_neg hb]
    · rw [if_neg ha]

/-- **`d₀ = d_{NC}` for a Hecke algebra.** For a cochain `f ∈ F^p` of a Hecke algebra, the
weight-`p` part of its Hochschild coboundary is the nil-Coxeter coboundary of its weight-`p`
part. -/
theorem IsHeckeTable.proj_coordDiff (hc : IsHeckeTable D h c) {p : ℤ} {k : ℕ}
    {f : (Fin k → W) → W → R} (hf : InF D.zlen p f) :
    proj D.zlen p (coordDiff c f) = coordDiff (nilCoxeterTable D) (proj D.zlen p f) := by
  rw [FirstPage.proj_coordDiff hc.isLengthFiltered hf, hc.topPart_eq_nilCoxeter]

end Hecke

/-! ## Every Coxeter system supplies the length data -/

/-- The length data of a Coxeter system `cs` (Mathlib's `CoxeterSystem`), with `ℓ = cs.length`.
For `S_n` this is type `A_{n−1}`. -/
noncomputable def coxeterLengthData {B : Type*} {M : CoxeterMatrix B} {W : Type*} [Group W]
    (cs : CoxeterSystem M W) : CoxeterLengthData W B where
  mul := (· * ·)
  one := 1
  gen := cs.simple
  len := cs.length
  one_mul := one_mul
  gen_gen := fun i _ => cs.simple_mul_simple_cancel_left i
  mul_assoc_gen := fun _ _ _ => mul_assoc _ _ _
  len_gen_mul := fun i w => cs.length_simple_mul w i
  len_mul_le := cs.length_mul_le
  eq_one_of_len_eq_zero := fun _ hu => cs.length_eq_zero_iff.mp hu
  exists_descent := fun u hu => by
    obtain ⟨i, hi⟩ := cs.exists_leftDescent_of_ne_one
      (fun e => hu (cs.length_eq_zero_iff.mpr e))
    refine ⟨i, ?_⟩
    unfold CoxeterSystem.IsLeftDescent at hi
    rcases cs.length_simple_mul u i with h1 | h1
    · omega
    · exact h1

/-- **The first page for a finite Coxeter group.** For a finite Coxeter system `cs` and
Hecke structure constants `c` on it: the length filtration is multiplicative, its graded
algebra is the nil-Coxeter algebra, and `d₀ = d_{NC}` on every `gr^p` of the Hochschild
complex. -/
theorem coxeter_hecke_first_page {B : Type*} {M : CoxeterMatrix B} {W : Type*} [Group W]
    [Fintype W] [DecidableEq W] (cs : CoxeterSystem M W) (h : R) (c : W → W → W → R)
    (hc : IsHeckeTable (coxeterLengthData cs) h c) :
    IsLengthFiltered (coxeterLengthData cs).zlen c ∧
      topPart (coxeterLengthData cs).zlen c = nilCoxeterTable (coxeterLengthData cs) ∧
      ∀ (p : ℤ) (k : ℕ) (f : (Fin k → W) → W → R), InF (coxeterLengthData cs).zlen p f →
        proj (coxeterLengthData cs).zlen p (coordDiff c f)
          = coordDiff (nilCoxeterTable (coxeterLengthData cs))
              (proj (coxeterLengthData cs).zlen p f) :=
  ⟨hc.isLengthFiltered, hc.topPart_eq_nilCoxeter, fun _ _ _ hf => hc.proj_coordDiff hf⟩

end FirstPage

namespace LengthSpectralSequence.H3

open FirstPage

variable {R : Type*} [CommRing R]

/-- The multiplication of `S₃` in the indexing `e, s₁, s₂, s₂s₁, s₁s₂, w₀` of
`LengthSpectralSequenceH3`. -/
def mul3 : Fin 6 → Fin 6 → Fin 6 :=
  ![![0, 1, 2, 3, 4, 5], ![1, 0, 4, 5, 2, 3], ![2, 3, 0, 1, 5, 4], ![3, 2, 5, 4, 0, 1],
    ![4, 5, 1, 0, 3, 2], ![5, 4, 3, 2, 1, 0]]

/-- Coxeter length on `S₃`, as a natural number. -/
def len3 : Fin 6 → ℕ := ![0, 1, 1, 2, 2, 3]

/-- The Coxeter length data of `S₃` with simple reflections `s₁ = 1`, `s₂ = 2`. -/
def coxData3 : CoxeterLengthData (Fin 6) (Fin 2) where
  mul := mul3
  one := 0
  gen := ![1, 2]
  len := len3
  one_mul := by intro w; fin_cases w <;> rfl
  gen_gen := by intro i u; fin_cases i <;> fin_cases u <;> rfl
  mul_assoc_gen := by intro i u w; fin_cases i <;> fin_cases u <;> fin_cases w <;> rfl
  len_gen_mul := by
    intro i w
    fin_cases i <;> fin_cases w <;> first | exact Or.inl rfl | exact Or.inr rfl
  len_mul_le := by intro x y; fin_cases x <;> fin_cases y <;> simp [mul3, len3]
  eq_one_of_len_eq_zero := by
    intro u hu
    fin_cases u
    · rfl
    all_goals simp [len3] at hu
  exists_descent := by
    intro u hu
    fin_cases u
    · exact absurd rfl hu
    · exact ⟨0, rfl⟩
    · exact ⟨1, rfl⟩
    · exact ⟨1, rfl⟩
    · exact ⟨0, rfl⟩
    · exact ⟨0, rfl⟩

theorem coxData3_zlen : coxData3.zlen = len := by
  funext w; fin_cases w <;> rfl

theorem h3_one_left (h : R) (w v : Fin 6) :
    heckeTbl h coxData3.one w v = if v = w then 1 else 0 := by
  fin_cases w <;> fin_cases v <;> simp [coxData3, heckeTbl]

theorem h3_gen_up (h : R) (i : Fin 2) (w v : Fin 6)
    (hup : coxData3.len (coxData3.mul (coxData3.gen i) w) = coxData3.len w + 1) :
    heckeTbl h (coxData3.gen i) w v = if v = coxData3.mul (coxData3.gen i) w then 1 else 0 := by
  fin_cases i <;> fin_cases w <;>
    first
    | (exfalso; revert hup; decide)
    | (fin_cases v <;> simp [coxData3, heckeTbl, mul3])

theorem h3_gen_down (h : R) (i : Fin 2) (w v : Fin 6)
    (hdn : coxData3.len (coxData3.mul (coxData3.gen i) w) + 1 = coxData3.len w) :
    heckeTbl h (coxData3.gen i) w v
      = (if v = w then h else 0) + if v = coxData3.mul (coxData3.gen i) w then 1 else 0 := by
  fin_cases i <;> fin_cases w <;>
    first
    | (exfalso; revert hdn; decide)
    | (fin_cases v <;> simp [coxData3, heckeTbl, mul3])

/-- Associativity of the `H₃` table at `(T_s T_b) T_d` with `s = 1`, `b = 0`. -/
theorem h3_assoc_1_0 (h : R) (d v : Fin 6) :
    ∑ z, heckeTbl h 1 0 z * heckeTbl h z d v = ∑ z, heckeTbl h 0 d z * heckeTbl h 1 z v := by
  simp only [Fin.sum_univ_six]
  fin_cases d <;> fin_cases v <;> simp [heckeTbl]

/-- Associativity of the `H₃` table at `(T_s T_b) T_d` with `s = 1`, `b = 2`. -/
theorem h3_assoc_1_2 (h : R) (d v : Fin 6) :
    ∑ z, heckeTbl h 1 2 z * heckeTbl h z d v = ∑ z, heckeTbl h 2 d z * heckeTbl h 1 z v := by
  simp only [Fin.sum_univ_six]
  fin_cases d <;> fin_cases v <;> simp [heckeTbl]
  all_goals ring

/-- Associativity of the `H₃` table at `(T_s T_b) T_d` with `s = 1`, `b = 3`. -/
theorem h3_assoc_1_3 (h : R) (d v : Fin 6) :
    ∑ z, heckeTbl h 1 3 z * heckeTbl h z d v = ∑ z, heckeTbl h 3 d z * heckeTbl h 1 z v := by
  simp only [Fin.sum_univ_six]
  fin_cases d <;> fin_cases v <;> simp [heckeTbl]
  all_goals ring

/-- Associativity of the `H₃` table at `(T_s T_b) T_d` with `s = 2`, `b = 0`. -/
theorem h3_assoc_2_0 (h : R) (d v : Fin 6) :
    ∑ z, heckeTbl h 2 0 z * heckeTbl h z d v = ∑ z, heckeTbl h 0 d z * heckeTbl h 2 z v := by
  simp only [Fin.sum_univ_six]
  fin_cases d <;> fin_cases v <;> simp [heckeTbl]

/-- Associativity of the `H₃` table at `(T_s T_b) T_d` with `s = 2`, `b = 1`. -/
theorem h3_assoc_2_1 (h : R) (d v : Fin 6) :
    ∑ z, heckeTbl h 2 1 z * heckeTbl h z d v = ∑ z, heckeTbl h 1 d z * heckeTbl h 2 z v := by
  simp only [Fin.sum_univ_six]
  fin_cases d <;> fin_cases v <;> simp [heckeTbl]
  all_goals ring

/-- Associativity of the `H₃` table at `(T_s T_b) T_d` with `s = 2`, `b = 4`. -/
theorem h3_assoc_2_4 (h : R) (d v : Fin 6) :
    ∑ z, heckeTbl h 2 4 z * heckeTbl h z d v = ∑ z, heckeTbl h 4 d z * heckeTbl h 2 z v := by
  simp only [Fin.sum_univ_six]
  fin_cases d <;> fin_cases v <;> simp [heckeTbl]
  all_goals ring

theorem h3_assoc_up (h : R) (i : Fin 2) (b d v : Fin 6)
    (hup : coxData3.len (coxData3.mul (coxData3.gen i) b) = coxData3.len b + 1) :
    ∑ z, heckeTbl h (coxData3.gen i) b z * heckeTbl h z d v
      = ∑ z, heckeTbl h b d z * heckeTbl h (coxData3.gen i) z v := by
  fin_cases i <;> fin_cases b
  · exact h3_assoc_1_0 h d v
  · exact absurd hup (by decide)
  · exact h3_assoc_1_2 h d v
  · exact h3_assoc_1_3 h d v
  · exact absurd hup (by decide)
  · exact absurd hup (by decide)
  · exact h3_assoc_2_0 h d v
  · exact h3_assoc_2_1 h d v
  · exact absurd hup (by decide)
  · exact absurd hup (by decide)
  · exact h3_assoc_2_4 h d v
  · exact absurd hup (by decide)

/-- **The table of `H₃(R, q)` is a Hecke table**, so the predicate `IsHeckeTable` is
satisfiable and the general theorems apply to it. -/
theorem h3_isHeckeTable (h : R) : IsHeckeTable coxData3 h (heckeTbl h) :=
  ⟨h3_one_left h, h3_gen_up h, h3_gen_down h, h3_assoc_up h⟩

/-- The nil-Coxeter table of `S₃` is `ncTbl`. -/
theorem nilCoxeterTable_coxData3 :
    (nilCoxeterTable coxData3 : Fin 6 → Fin 6 → Fin 6 → R) = ncTbl := by
  funext u w v
  fin_cases u <;> fin_cases w <;> fin_cases v <;> simp [nilCoxeterTable, coxData3, mul3, len3, ncTbl]

/-- `gr_L H₃ = NC₃` again, now as a case of the general theorem (b). -/
theorem h3_topPart_eq_ncTbl' (h : R) :
    topPart len (heckeTbl h) = (ncTbl : Fin 6 → Fin 6 → Fin 6 → R) := by
  rw [← coxData3_zlen, (h3_isHeckeTable h).topPart_eq_nilCoxeter, nilCoxeterTable_coxData3]

end LengthSpectralSequence.H3

end QOU.BraidKnot
