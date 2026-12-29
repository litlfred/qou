import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.Algebra.Operations
import MathlibExt.QuantumModularCocycle
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Algebra.Group.Opposite
import MathlibExt.KummerAdams
import Mathlib.RingTheory.DividedPowers.RatAlgebra
import Mathlib.RingTheory.PowerSeries.WellKnown

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The `SL₂(ℤ)` divided-power tower and the Eisenstein period cocycle

**Setting.** The weight-`k` period polynomials of level one live in degree-`w` homogeneous
polynomials, `w = k − 2`, with `SL₂(ℤ)` acting by `(P|γ)(X, Y) = P(aX + bY, cX + dY)`. Over `ℤ`
the right lattice is not `Sym^w(ℤ²)` but the **divided powers** `Γ^w(ℤ²)`, spanned by
`X^{[i]} Y^{[w−i]}` with `i! (w−i)! · X^{[i]} Y^{[w−i]} = X^i Y^{w−i}` (`eval_dp`; Ash–Stevens 1986). The point of this file: in that
basis the rational part of the Eisenstein period function has coordinates
`ζ(1−n) ζ(1−(k−n)) = (B_n/n)(B_{k−n}/(k−n))`, so von Staudt–Clausen, Adams and Kummer act on the
cocycle coordinate by coordinate, and the cocycle lives in the profinite tower
`lim_N Γ^w(ℤ/N)`, i.e. it is seen by `SL₂(Ẑ)`.

## Contents (sorry-free, no axioms beyond Lean's core three)

**(1) The divided-power lattice and its reductions.**
* `subst γ`: the substitution action of integer matrices on `ℚ[X, Y]`; `subst_mul`
  (`subst (γδ) = subst δ ∘ subst γ`, a right action).
* `lattice w = Γ^w(ℤ²)`; `dp_mul_dp`, `lattice_mul` (`Γ^m Γ^n ⊆ Γ^{m+n}`), `lf_dpow_eq`
  (`(aX + bY)^{[i]} = Σ a^s b^{i−s} X^{[s]} Y^{[i−s]}`).
* `subst_mem`: **`Γ^w(ℤ²)` is `M₂(ℤ)`-stable.**
* `CongrLat N w`: congruence modulo `N Γ^w`. `subst_congrLat` (**the action descends to
  `Γ^w / N Γ^w = Γ^w(ℤ/N)`**), `subst_congr` (**it depends only on `γ mod N`, i.e. factors
  through `SL₂(ℤ/N)`**), `CongrLat.of_dvd` (**reductions are compatible for `N ∣ M`**).

**(2) The Eisenstein period cocycle.**
* `eisF k = G_k(x, y)/(xy)`, `G_k = Σ B_n B_{k−n} x^{[n]} y^{[k−n]}` (divided powers on `ℚ`, `dpQ`): the rational period
  function of `G_k`, as a function on `ℚ²`, acted on by `fslash` (compatible with `subst`:
  `eval_subst`). Its Laurent terms force a module with poles: `FnMod = Fn / lineSupp`
  (functions modulo those supported on finitely many rational lines), `modSlash`.
* `eisF_add_slash_S`: **`F_k | (1 + S) = 0` for every even `k ≥ 4`** (proved in general).
* `EisensteinURel k`: `F_k | (1 + U + U²) = 0` as rational functions. **Proved for every
  even `k ≥ 4`** (`eisensteinURel`, `eisensteinPeriodRelations`; Zagier 1991, Kohnen–Zagier
  1984). The proof is one identity of formal power series: with `β(t) = t/(eᵗ − 1)` and
  `a + b + c = 0`, multiplying `e^{at} e^{bt} e^{ct} = 1` by `β(at) β(bt) β(ct)` and using
  `β(zt)(e^{zt} − 1) = zt` gives `beta_three_term`; its degree-`(k+1)` coefficient is the cyclic
  identity `a G_k(b, c) + b G_k(c, a) + c G_k(a, b) = 0` (`eisG_cyclic`), because `B_{k−1} = 0`.
  The cases `k ≤ 12` are also checked by exact computation (`eisensteinURel_le_twelve`).
* `Gbar = ⟨s, u | s⁴, s² = u³⟩` with `rho : Gbar →* SL₂(ℤ)` (`s ↦ S`, `u ↦ U`). That `rho` is
  an isomorphism is classical (Serre, *Trees*) and is **not** formalised or used.
  `cocycleOf`: a cocycle from generator values satisfying the period relations, built as a
  homomorphism into affine maps; `isCocycle_cocycleOf` uses the `IsCocycle` API of
  `MathlibExt.QuantumModularCocycle`.
* `eisCocycle`, `eisCocycle_spec`: the cocycle with `h(s) = h(u) = F_k` and `h(T) = 0`
  (parabolic at `∞`); `eisCocycle_exists`: **unconditionally for every even `k ≥ 4`**.

**Denominators.**
* `eisCoeff_eq_dpCoeff`: the divided-power coordinates of the polynomial part of `F_k` are
  `dpCoeff k n = (B_n/n)(B_{k−n}/(k−n))` (stated through `γ_{n−1}(1) = n γ_n(1)`, no factorial
  inverted).
* `dpCoeff_vonStaudt`: `p² n (k−n) · dpCoeff k n` is `p`-integral for every prime `p`
  (von Staudt–Clausen, `MathlibExt.VonStaudtClausen`).
* `dpCoeff_padicNorm_le_one`: `dpCoeff k n` is `p`-integral when `(p−1) ∤ n, k − n`
  (Adams, `MathlibExt.KummerAdams`).

**(3) The tower.** `dpCoeffReg_congr`: for `k ≡ k' (mod (p−1)p^{e−1})` the
`(1 − p^{k−n−1})`-regularised coordinates agree mod `p^e` (Kummer, `kummerCongruence`).
This is the coordinate-wise compatibility of the S-values along the weight tower. The full
statement that the regularised cocycles themselves form one `ℤ_p`-family (Pollack–Stevens,
Bellaïche–Dasgupta) is **not** formalised.

**Honest scope.** Everything here is algebra over `ℚ`, `ℤ` and `ℤ/N`. The odd, transcendental
part of the period of `G_k` (`ζ(k−1)/π^{k−1} · (X^{k−2} − 1)`) is not touched.

References: D. Zagier, *Periods of modular forms and Jacobi theta functions*, Invent. Math. 104
(1991); W. Kohnen, D. Zagier, *Modular forms with rational periods* (1984); A. Ash, G. Stevens,
*Modular forms in characteristic ℓ and special values of their L-functions*, Duke Math. J. 53
(1986); R. Pollack, G. Stevens, *Overconvergent modular symbols and p-adic L-functions*,
Ann. Sci. ÉNS 44 (2011); J. Bellaïche, S. Dasgupta, *The p-adic L-functions of evil Eisenstein
series*, Compositio Math. 151 (2015).
-/

namespace DividedPowerSL2

open MvPolynomial Finset

/-- Polynomials in `X = X 0`, `Y = X 1` over `ℚ`. -/
abbrev Pol := MvPolynomial (Fin 2) ℚ

/-- `P(X, Y) ↦ P(aX + bY, cX + dY)` for `γ = [[a, b], [c, d]]`. -/
noncomputable def subst (γ : Matrix (Fin 2) (Fin 2) ℤ) : Pol →ₐ[ℚ] Pol :=
  aeval fun i => C (γ i 0 : ℚ) * X 0 + C (γ i 1 : ℚ) * X 1

@[simp] lemma subst_X (γ : Matrix (Fin 2) (Fin 2) ℤ) (i : Fin 2) :
    subst γ (X i) = C (γ i 0 : ℚ) * X 0 + C (γ i 1 : ℚ) * X 1 := aeval_X _ _

lemma subst_one : subst 1 = AlgHom.id ℚ Pol := by
  apply MvPolynomial.algHom_ext; intro i
  fin_cases i <;> simp

lemma subst_mul (γ δ : Matrix (Fin 2) (Fin 2) ℤ) :
    subst (γ * δ) = (subst δ).comp (subst γ) := by
  apply MvPolynomial.algHom_ext; intro i
  simp only [subst_X, AlgHom.comp_apply, map_add, map_mul, MvPolynomial.algHom_C,
    Matrix.mul_apply, Fin.sum_univ_two, Int.cast_add, Int.cast_mul, MvPolynomial.algebraMap_eq]
  try simp only [C_add, C_mul]
  ring


/-- The divided-power structure on `Pol`, a `ℚ`-algebra: `P^{[n]} = Pⁿ/n!` (Mathlib
`RatAlgebra.dividedPowers` on the unit ideal; it is the only divided-power structure there,
`RatAlgebra.dividedPowers_unique`). All statements below go through its `dpow`; no factorial is
inverted in this file's lattice statements. -/
noncomputable def dpPol : DividedPowers (⊤ : Ideal Pol) :=
  haveI : DecidablePred (· ∈ (⊤ : Ideal Pol)) := fun _ => isTrue Submodule.mem_top
  DividedPowers.RatAlgebra.dividedPowers ⊤

lemma mem_top_pol (P : Pol) : P ∈ (⊤ : Ideal Pol) := Submodule.mem_top

/-- The divided-power basis vector `X^{[i]} Y^{[w-i]}`. -/
noncomputable def dp (w i : ℕ) : Pol := dpPol.dpow i (X 0) * dpPol.dpow (w - i) (X 1)

/-- The divided-power lattice `Γ^w(ℤ²)`: the `ℤ`-span of the `dp w i`, `i ≤ w`. -/
noncomputable def lattice (w : ℕ) : Submodule ℤ Pol := Submodule.span ℤ {P | ∃ i ≤ w, P = dp w i}

lemma dp_mem (w i : ℕ) (hi : i ≤ w) : dp w i ∈ lattice w :=
  Submodule.subset_span ⟨i, hi, rfl⟩

/-- Product of divided powers: `X^{[s]}Y^{[m-s]} · X^{[t]}Y^{[n-t]} =
C(s+t,s) C(m+n-s-t, m-s) · X^{[s+t]}Y^{[m+n-s-t]}` (the divided-power axiom `mul_dpow`). -/
lemma dp_mul_dp (m n s t : ℕ) (hs : s ≤ m) (ht : t ≤ n) :
    dp m s * dp n t =
      (((s + t).choose s * (m + n - (s + t)).choose (m - s) : ℕ) : ℤ) • dp (m + n) (s + t) := by
  have e1 : m + n - (s + t) = (m - s) + (n - t) := by omega
  simp only [dp]
  rw [e1, zsmul_eq_mul]
  have h0 := dpPol.mul_dpow (m := s) (n := t) (mem_top_pol (X 0))
  have h1 := dpPol.mul_dpow (m := m - s) (n := n - t) (mem_top_pol (X 1))
  calc dpPol.dpow s (X 0) * dpPol.dpow (m - s) (X 1) *
        (dpPol.dpow t (X 0) * dpPol.dpow (n - t) (X 1))
      = (dpPol.dpow s (X 0) * dpPol.dpow t (X 0)) *
          (dpPol.dpow (m - s) (X 1) * dpPol.dpow (n - t) (X 1)) := by ring
    _ = _ := by rw [h0, h1]; push_cast; ring

/-- `Γ^m · Γ^n ⊆ Γ^{m+n}`: the divided-power lattices are closed under multiplication. -/
lemma lattice_mul {m n : ℕ} {x y : Pol} (hx : x ∈ lattice m) (hy : y ∈ lattice n) :
    x * y ∈ lattice (m + n) := by
  induction hx using Submodule.span_induction with
  | mem x hx' =>
    obtain ⟨s, hs, rfl⟩ := hx'
    induction hy using Submodule.span_induction with
    | mem y hy' =>
      obtain ⟨t, ht, rfl⟩ := hy'
      rw [dp_mul_dp m n s t hs ht]
      exact Submodule.smul_mem _ _ (dp_mem _ _ (by omega))
    | zero => simp
    | add a b _ _ ha hb => rw [mul_add]; exact add_mem ha hb
    | smul c a _ ha => rw [mul_smul_comm]; exact Submodule.smul_mem _ c ha
  | zero => simp
  | add a b _ _ ha hb => rw [add_mul]; exact add_mem ha hb
  | smul c a _ ha => rw [smul_mul_assoc]; exact Submodule.smul_mem _ c ha

/-- The linear form `aX + bY`. -/
noncomputable def lf (a b : ℤ) : Pol := C (a : ℚ) * X 0 + C (b : ℚ) * X 1

/-- `(aX + bY)^{[i]} = Σ_s a^s b^{i-s} X^{[s]} Y^{[i-s]}` (the divided-power axioms `dpow_add`,
`dpow_mul`). -/
lemma lf_dpow_eq (a b : ℤ) (i : ℕ) :
    dpPol.dpow i (lf a b) = ∑ s ∈ range (i + 1), (a ^ s * b ^ (i - s)) • dp i s := by
  rw [lf, dpPol.dpow_add (mem_top_pol _) (mem_top_pol _),
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  refine sum_congr rfl fun s _ => ?_
  rw [dpPol.dpow_mul (mem_top_pol _), dpPol.dpow_mul (mem_top_pol _), dp, zsmul_eq_mul,
    map_intCast, map_intCast]
  push_cast
  ring

lemma lf_dpow_mem (a b : ℤ) (i : ℕ) : dpPol.dpow i (lf a b) ∈ lattice i := by
  rw [lf_dpow_eq]
  exact sum_mem fun s hs => Submodule.smul_mem _ _
    (dp_mem _ _ (Nat.lt_succ_iff.mp (mem_range.mp hs)))

/-- `subst γ` is a `ℚ`-algebra map, so it commutes with the divided powers. -/
lemma subst_dpow (γ : Matrix (Fin 2) (Fin 2) ℤ) (n : ℕ) (P : Pol) :
    subst γ (dpPol.dpow n P) = dpPol.dpow n (subst γ P) := by
  rw [DividedPowers.RatAlgebra.dpow_eq_inv_fact_smul _ dpPol (mem_top_pol _),
    DividedPowers.RatAlgebra.dpow_eq_inv_fact_smul _ dpPol (mem_top_pol _), map_smul, map_pow]

lemma subst_dp (γ : Matrix (Fin 2) (Fin 2) ℤ) (w i : ℕ) :
    subst γ (dp w i) = dpPol.dpow i (lf (γ 0 0) (γ 0 1)) *
      dpPol.dpow (w - i) (lf (γ 1 0) (γ 1 1)) := by
  rw [dp, map_mul, subst_dpow, subst_dpow, subst_X, subst_X]
  rfl

/-- **The divided-power lattice is `SL₂(ℤ)`-stable** (indeed `M₂(ℤ)`-stable). -/
theorem subst_mem (γ : Matrix (Fin 2) (Fin 2) ℤ) {w : ℕ} {P : Pol} (hP : P ∈ lattice w) :
    subst γ P ∈ lattice w := by
  induction hP using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨i, hi, rfl⟩ := hx
    rw [subst_dp]
    have := lattice_mul (lf_dpow_mem (γ 0 0) (γ 0 1) i) (lf_dpow_mem (γ 1 0) (γ 1 1) (w - i))
    rwa [Nat.add_sub_cancel' hi] at this
  | zero => simp
  | add a b _ _ ha hb => rw [map_add]; exact add_mem ha hb
  | smul c a _ ha => rw [map_zsmul]; exact Submodule.smul_mem _ c ha

/-! ### Reduction mod `N` -/

/-- `P ≡ Q (mod N Γ^w)`: `P − Q = N • R` with `R` in the divided-power lattice. -/
def CongrLat (N : ℤ) (w : ℕ) (P Q : Pol) : Prop := ∃ R ∈ lattice w, P - Q = N • R

lemma CongrLat.refl (N : ℤ) (w : ℕ) (P : Pol) : CongrLat N w P P := ⟨0, zero_mem _, by simp⟩

lemma CongrLat.add {N : ℤ} {w : ℕ} {P P' Q Q' : Pol} (h : CongrLat N w P P')
    (h' : CongrLat N w Q Q') : CongrLat N w (P + Q) (P' + Q') := by
  obtain ⟨R, hR, e⟩ := h; obtain ⟨R', hR', e'⟩ := h'
  exact ⟨R + R', add_mem hR hR', by rw [smul_add, ← e, ← e']; abel⟩

lemma CongrLat.zsmul {N : ℤ} {w : ℕ} {P P' : Pol} (c : ℤ) (h : CongrLat N w P P') :
    CongrLat N w (c • P) (c • P') := by
  obtain ⟨R, hR, e⟩ := h
  exact ⟨c • R, Submodule.smul_mem _ c hR, by rw [← smul_sub, e, smul_comm]⟩

lemma CongrLat.mul {N : ℤ} {m n : ℕ} {P P' Q Q' : Pol} (hP' : P' ∈ lattice m)
    (hQ : Q ∈ lattice n) (h : CongrLat N m P P') (h' : CongrLat N n Q Q') :
    CongrLat N (m + n) (P * Q) (P' * Q') := by
  obtain ⟨R, hR, e⟩ := h; obtain ⟨R', hR', e'⟩ := h'
  refine ⟨R * Q + P' * R', add_mem (lattice_mul hR hQ) (lattice_mul hP' hR'), ?_⟩
  have : P * Q - P' * Q' = (P - P') * Q + P' * (Q - Q') := by ring
  rw [this, e, e', smul_add, smul_mul_assoc, mul_smul_comm]

/-- A coarser modulus: `N ∣ M` and `P ≡ Q (mod M Γ^w)` give `P ≡ Q (mod N Γ^w)`. These are the
transition maps `Γ^w/MΓ^w → Γ^w/NΓ^w` of the tower. -/
lemma CongrLat.of_dvd {N M : ℤ} {w : ℕ} {P Q : Pol} (hNM : N ∣ M) (h : CongrLat M w P Q) :
    CongrLat N w P Q := by
  obtain ⟨c, rfl⟩ := hNM
  obtain ⟨R, hR, e⟩ := h
  exact ⟨c • R, Submodule.smul_mem _ c hR, by rw [e, mul_smul]⟩

lemma lf_dpow_congr {N a b a' b' : ℤ} (ha : a ≡ a' [ZMOD N]) (hb : b ≡ b' [ZMOD N]) (i : ℕ) :
    CongrLat N i (dpPol.dpow i (lf a b)) (dpPol.dpow i (lf a' b')) := by
  rw [lf_dpow_eq, lf_dpow_eq]
  have hd : ∀ s, N ∣ a ^ s * b ^ (i - s) - a' ^ s * b' ^ (i - s) := fun s =>
    (Int.ModEq.dvd ((ha.pow s).mul (hb.pow (i - s))).symm)
  choose c hc using hd
  refine ⟨∑ s ∈ range (i + 1), c s • dp i s,
    sum_mem fun s hs => Submodule.smul_mem _ _ (dp_mem _ _ (Nat.lt_succ_iff.mp (mem_range.mp hs))),
    ?_⟩
  rw [← sum_sub_distrib, smul_sum]
  refine sum_congr rfl fun s _ => ?_
  rw [← sub_smul, hc s, mul_smul]

/-- **The action mod `N` factors through `SL₂(ℤ/N)`**: the class of `P|γ` modulo `NΓ^w` depends
only on `γ mod N`. -/
theorem subst_congr {N : ℤ} {γ γ' : Matrix (Fin 2) (Fin 2) ℤ}
    (hγ : ∀ i j, γ i j ≡ γ' i j [ZMOD N]) {w : ℕ} {P : Pol} (hP : P ∈ lattice w) :
    CongrLat N w (subst γ P) (subst γ' P) := by
  induction hP using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨i, hi, rfl⟩ := hx
    rw [subst_dp, subst_dp]
    have := CongrLat.mul (lf_dpow_mem (γ' 0 0) (γ' 0 1) i) (lf_dpow_mem (γ 1 0) (γ 1 1) (w - i))
      (lf_dpow_congr (hγ 0 0) (hγ 0 1) i) (lf_dpow_congr (hγ 1 0) (hγ 1 1) (w - i))
    rwa [Nat.add_sub_cancel' hi] at this
  | zero => simpa using CongrLat.refl N w 0
  | add a b _ _ ha hb => rw [map_add, map_add]; exact ha.add hb
  | smul c a _ ha => rw [map_zsmul, map_zsmul]; exact ha.zsmul c

/-- **The action descends to `Γ^w / NΓ^w`**: congruent lattice vectors have congruent images. -/
theorem subst_congrLat (γ : Matrix (Fin 2) (Fin 2) ℤ) {N : ℤ} {w : ℕ} {P Q : Pol}
    (h : CongrLat N w P Q) : CongrLat N w (subst γ P) (subst γ Q) := by
  obtain ⟨R, hR, e⟩ := h
  exact ⟨subst γ R, subst_mem γ hR, by rw [← map_sub, e, map_zsmul]⟩

end DividedPowerSL2

namespace DividedPowerSL2

open MvPolynomial Finset QuantumModular

/-- `SL₂(ℤ)`. -/
abbrev SL2Z := Matrix.SpecialLinearGroup (Fin 2) ℤ

/-! ## Homogeneous functions on `ℚ²` and the slash action -/

/-- Functions on `ℚ²`. -/
abbrev Fn := ℚ × ℚ → ℚ

/-- `v ↦ γ v` on column vectors. -/
def act (γ : Matrix (Fin 2) (Fin 2) ℤ) (v : ℚ × ℚ) : ℚ × ℚ :=
  ((γ 0 0 : ℚ) * v.1 + (γ 0 1 : ℚ) * v.2, (γ 1 0 : ℚ) * v.1 + (γ 1 1 : ℚ) * v.2)

lemma act_one (v : ℚ × ℚ) : act 1 v = v := by
  simp [act]

lemma act_mul (γ δ : Matrix (Fin 2) (Fin 2) ℤ) (v : ℚ × ℚ) :
    act (γ * δ) v = act γ (act δ v) := by
  simp only [act, Matrix.mul_apply, Fin.sum_univ_two, Int.cast_add, Int.cast_mul, Prod.mk.injEq]
  constructor <;> ring

/-- `(F|γ)(v) = F(γ v)`: on a homogeneous `F` of degree `k − 2` this is the weight-`k` slash
`(cX + d)^{k−2} F((aX + b)/(cX + d))` in the affine coordinate `X = x/y`. -/
def fslash (γ : Matrix (Fin 2) (Fin 2) ℤ) : Fn →+ Fn where
  toFun F v := F (act γ v)
  map_zero' := rfl
  map_add' _ _ := rfl

@[simp] lemma fslash_apply (γ : Matrix (Fin 2) (Fin 2) ℤ) (F : Fn) (v : ℚ × ℚ) :
    fslash γ F v = F (act γ v) := rfl

/-- The slash action of `SL₂(ℤ)` on functions on `ℚ²` (a right action). -/
def fnSlash : RightSlash SL2Z Fn where
  slash γ := fslash γ
  slash_one F := by funext v; simp [act_one]
  slash_mul γ δ F := by funext v; simp [act_mul]

/-- Evaluation at `v` intertwines the polynomial action `subst` with `fslash`. -/
lemma eval_subst (γ : Matrix (Fin 2) (Fin 2) ℤ) (P : Pol) (v : ℚ × ℚ) :
    MvPolynomial.eval ![v.1, v.2] (subst γ P) = MvPolynomial.eval ![(act γ v).1, (act γ v).2] P := by
  have : (MvPolynomial.aeval (R := ℚ) ![v.1, v.2]).comp (subst γ) =
      MvPolynomial.aeval ![(act γ v).1, (act γ v).2] := by
    apply MvPolynomial.algHom_ext; intro i
    fin_cases i <;> simp [act]
  have h := congrArg (fun φ => φ P) this
  simpa [MvPolynomial.coe_aeval_eq_eval] using h

/-! ## Functions supported on finitely many rational lines -/

/-- Functions vanishing off finitely many lines `ℓ₁ x + ℓ₂ y = 0` (`ℓ ∈ ℤ² ∖ 0`). A rational
function identity holds in `Fn` modulo this subgroup, whatever value is assigned on the pole
lines. -/
def lineSupp : AddSubgroup Fn where
  carrier := {F | ∃ L : Finset (ℤ × ℤ), (∀ ℓ ∈ L, ℓ ≠ 0) ∧
    ∀ v, F v ≠ 0 → ∃ ℓ ∈ L, (ℓ.1 : ℚ) * v.1 + (ℓ.2 : ℚ) * v.2 = 0}
  zero_mem' := ⟨∅, by simp, fun v h => (h rfl).elim⟩
  add_mem' := by
    rintro F G ⟨L, hL, hF⟩ ⟨L', hL', hG⟩
    refine ⟨L ∪ L', fun ℓ hℓ => ?_, fun v hv => ?_⟩
    · rcases Finset.mem_union.1 hℓ with h | h
      · exact hL ℓ h
      · exact hL' ℓ h
    · by_cases h : F v = 0
      · have : G v ≠ 0 := by simpa [h] using hv
        obtain ⟨ℓ, hℓ, e⟩ := hG v this
        exact ⟨ℓ, Finset.mem_union_right _ hℓ, e⟩
      · obtain ⟨ℓ, hℓ, e⟩ := hF v h
        exact ⟨ℓ, Finset.mem_union_left _ hℓ, e⟩
  neg_mem' := by
    rintro F ⟨L, hL, hF⟩
    exact ⟨L, hL, fun v hv => hF v (by simpa using hv)⟩

lemma lineSupp_slash (γ : SL2Z) {F : Fn} (hF : F ∈ lineSupp) : fslash γ F ∈ lineSupp := by
  obtain ⟨L, hL, hF⟩ := hF
  let g : Matrix (Fin 2) (Fin 2) ℤ := γ
  have hdet : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
    have := γ.2; rw [Matrix.det_fin_two] at this; exact this
  refine ⟨L.image fun ℓ => (ℓ.1 * g 0 0 + ℓ.2 * g 1 0, ℓ.1 * g 0 1 + ℓ.2 * g 1 1),
    fun ℓ' hℓ' => ?_, fun v hv => ?_⟩
  · obtain ⟨ℓ, hℓ, rfl⟩ := Finset.mem_image.1 hℓ'
    intro h0
    simp only [Prod.mk_eq_zero] at h0
    apply hL ℓ hℓ
    have h1 : ℓ.1 = 0 := by linear_combination g 1 1 * h0.1 - g 1 0 * h0.2 - ℓ.1 * hdet
    have h2 : ℓ.2 = 0 := by linear_combination -g 0 1 * h0.1 + g 0 0 * h0.2 - ℓ.2 * hdet
    exact Prod.ext h1 h2
  · obtain ⟨ℓ, hℓ, e⟩ := hF _ hv
    refine ⟨_, Finset.mem_image_of_mem _ hℓ, ?_⟩
    simp only [act] at e
    push_cast
    linear_combination e

end DividedPowerSL2

namespace DividedPowerSL2

open Finset QuantumModular

/-! ## The quotient by line-supported functions -/

/-- `Fn` modulo functions supported on finitely many rational lines: a model for homogeneous
rational functions whose only poles lie on rational lines (it contains the Laurent period
function of the Eisenstein series). -/
abbrev FnMod := Fn ⧸ lineSupp

/-- The slash action descends to `FnMod`. -/
def modSlash : RightSlash SL2Z FnMod where
  slash γ := QuotientAddGroup.map lineSupp lineSupp (fslash γ)
    (fun F hF => lineSupp_slash γ hF)
  slash_one F := by
    induction F using QuotientAddGroup.induction_on with
    | H F => simp only [QuotientAddGroup.map_mk]; congr 1; exact fnSlash.slash_one F
  slash_mul γ δ F := by
    induction F using QuotientAddGroup.induction_on with
    | H F => simp only [QuotientAddGroup.map_mk]; congr 1; exact fnSlash.slash_mul γ δ F

@[simp] lemma modSlash_mk (γ : SL2Z) (F : Fn) :
    modSlash.slash γ (F : FnMod) = ((fslash γ F : Fn) : FnMod) := rfl

/-! ## The modular group by generators and relations -/

/-- `S = [[0,−1],[1,0]]`. -/
def Smat : SL2Z := ⟨!![0, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩
/-- `U = TS = [[1,−1],[1,0]]`. -/
def Umat : SL2Z := ⟨!![1, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩
/-- `T = [[1,1],[0,1]]`. -/
def Tmat : SL2Z := ⟨!![1, 1; 0, 1], by simp [Matrix.det_fin_two_of]⟩

lemma S_mul_S_eq_U_cube : Smat * Smat = Umat * Umat * Umat := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

lemma S_pow_four : Smat * Smat * Smat * Smat = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

lemma U_mul_S_inv : Umat * Smat⁻¹ = Tmat := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

/-- Generators `s`, `u`. -/
inductive Gen | s | u
  deriving DecidableEq

/-- Relations `s⁴ = 1`, `s² = u³`. -/
def rels : Set (FreeGroup Gen) :=
  {FreeGroup.of Gen.s ^ 4, FreeGroup.of Gen.s ^ 2 * (FreeGroup.of Gen.u ^ 3)⁻¹}

/-- `Γ̄ = ⟨s, u | s⁴, s² = u³⟩`. Classically `s ↦ S`, `u ↦ U` is an isomorphism onto `SL₂(ℤ)`
(the amalgam `C₄ *_{C₂} C₆`; Serre, *Trees*, §I.4.2). We use only the homomorphism `ρ`. -/
abbrev Gbar := PresentedGroup rels

/-- The images of the generators. -/
def genMat : Gen → SL2Z
  | .s => Smat
  | .u => Umat

/-- `ρ : Γ̄ → SL₂(ℤ)`, `s ↦ S`, `u ↦ U`. -/
def rho : Gbar →* SL2Z := PresentedGroup.toGroup (f := genMat) (by
  rintro r (rfl | rfl)
  · simp only [map_pow, FreeGroup.lift_apply_of, genMat]
    rw [show (4 : ℕ) = 0 + 1 + 1 + 1 + 1 from rfl, pow_succ, pow_succ, pow_succ, pow_succ, pow_zero,
      one_mul, S_pow_four]
  · simp only [map_mul, map_inv, map_pow, FreeGroup.lift_apply_of, genMat]
    rw [sq, pow_three', S_mul_S_eq_U_cube, mul_inv_cancel])

@[simp] lemma rho_s : rho (PresentedGroup.of Gen.s) = Smat := PresentedGroup.toGroup.of _
@[simp] lemma rho_u : rho (PresentedGroup.of Gen.u) = Umat := PresentedGroup.toGroup.of _

/-- Pull a right slash action back along a homomorphism. -/
def slashComap {G H M : Type*} [Group G] [Group H] [AddCommGroup M] (R : RightSlash H M)
    (φ : G →* H) : RightSlash G M where
  slash g := R.slash (φ g)
  slash_one f := by simp [R.slash_one]
  slash_mul g h f := by simp [R.slash_mul]

/-! ## A cocycle from its values on the generators -/

section Presentation

variable {M : Type*} [AddCommGroup M] (R : RightSlash SL2Z M)

lemma slash_slash (γ δ : SL2Z) (m : M) : R.slash γ (R.slash δ m) = R.slash (δ * γ) m :=
  (R.slash_mul δ γ m).symm

/-- The affine map `m ↦ m|γ + c`. -/
def affine (γ : SL2Z) (c : M) : Equiv.Perm M where
  toFun m := R.slash γ m + c
  invFun m := R.slash γ⁻¹ (m - c)
  left_inv m := by simp [slash_slash, R.slash_one]
  right_inv m := by simp [slash_slash, R.slash_one]

@[simp] lemma affine_apply (γ : SL2Z) (c m : M) : affine R γ c m = R.slash γ m + c := rfl

variable (P Q : M)

/-- The images of the generators in the group of affine maps (acting on the right). -/
def genAff : Gen → (Equiv.Perm M)ᵐᵒᵖ
  | .s => MulOpposite.op (affine R Smat P)
  | .u => MulOpposite.op (affine R Umat Q)

variable {P Q}

/-- `s ↦ (m ↦ m|S + P)`, `u ↦ (m ↦ m|U + Q)` respects the relations iff `P|(1+S) = 0` and
`Q|(1+U+U²) = 0` (the period relations). -/
def affHom (hP : P + R.slash Smat P = 0)
    (hQ : Q + R.slash Umat Q + R.slash Umat (R.slash Umat Q) = 0) :
    Gbar →* (Equiv.Perm M)ᵐᵒᵖ :=
  PresentedGroup.toGroup (f := genAff R P Q) (by
    have hPS : R.slash Smat P = -P := eq_neg_of_add_eq_zero_right hP
    rintro r (rfl | rfl)
    · simp only [map_pow, FreeGroup.lift_apply_of, genAff]
      rw [← MulOpposite.op_pow, MulOpposite.op_eq_one_iff]
      ext m
      simp only [pow_succ, pow_zero, one_mul, Equiv.Perm.coe_mul, Function.comp_apply,
        affine_apply, map_add, hPS, map_neg, neg_neg, slash_slash, S_pow_four, R.slash_one]
      abel
    · simp only [map_mul, map_inv, map_pow, FreeGroup.lift_apply_of, genAff]
      rw [mul_inv_eq_one, ← MulOpposite.op_pow, ← MulOpposite.op_pow, MulOpposite.op_inj]
      ext m
      simp only [pow_succ, pow_zero, one_mul, Equiv.Perm.coe_mul, Function.comp_apply,
        affine_apply, map_add, slash_slash]
      have hQ' : R.slash Umat (R.slash Umat Q) + R.slash Umat Q + Q = 0 := by
        rw [← hQ]; abel
      simp only [slash_slash, hPS] at hQ' ⊢
      rw [S_mul_S_eq_U_cube, ← sub_eq_zero]
      rw [← sub_eq_zero] at hQ'
      convert congrArg Neg.neg hQ' using 1 <;> abel)

/-- The cocycle `h(g) = A_g(0)`. -/
def cocycleOf (hP : P + R.slash Smat P = 0)
    (hQ : Q + R.slash Umat Q + R.slash Umat (R.slash Umat Q) = 0) (g : Gbar) : M :=
  (MulOpposite.unop (affHom R hP hQ g)) 0

variable (hP : P + R.slash Smat P = 0)
    (hQ : Q + R.slash Umat Q + R.slash Umat (R.slash Umat Q) = 0)

/-- Every `A_g` is affine with linear part `m ↦ m|ρ(g)`. -/
lemma affHom_apply (g : Gbar) (m : M) :
    MulOpposite.unop (affHom R hP hQ g) m = R.slash (rho g) m + cocycleOf R hP hQ g := by
  let H : Subgroup Gbar :=
    { carrier := {g | ∀ m, MulOpposite.unop (affHom R hP hQ g) m =
        R.slash (rho g) m + MulOpposite.unop (affHom R hP hQ g) 0}
      one_mem' := fun m => by simp [R.slash_one]
      mul_mem' := by
        intro a b ha hb m
        simp only [Set.mem_setOf_eq, map_mul, MulOpposite.unop_mul, Equiv.Perm.coe_mul,
          Function.comp_apply] at ha hb ⊢
        rw [hb, hb (MulOpposite.unop (affHom R hP hQ a) 0), ha m, map_add, R.slash_mul]
        abel
      inv_mem' := by
        intro a ha m
        simp only [Set.mem_setOf_eq] at ha ⊢
        have key : ∀ x, MulOpposite.unop (affHom R hP hQ a) (MulOpposite.unop
            (affHom R hP hQ a⁻¹) x) = x := by
          intro x
          have := congrArg (fun φ => (MulOpposite.unop φ) x)
            (show affHom R hP hQ a⁻¹ * affHom R hP hQ a = 1 by rw [← map_mul, inv_mul_cancel,
              map_one])
          simpa using this
        have sol : ∀ x, MulOpposite.unop (affHom R hP hQ a⁻¹) x =
            R.slash (rho a⁻¹) (x - MulOpposite.unop (affHom R hP hQ a) 0) := by
          intro x
          have e := key x
          rw [ha] at e
          have e2 := congrArg (R.slash (rho a⁻¹)) e
          rw [map_add, slash_slash, ← map_mul, mul_inv_cancel, map_one, R.slash_one] at e2
          rw [map_sub, ← e2]; abel
        rw [sol m, sol 0, map_sub, map_sub, (R.slash (rho a⁻¹)).map_zero]; abel }
  have : g ∈ H := PresentedGroup.generated_by rels H (by
    rintro (_ | _) m <;> simp [affHom, genAff]) g
  exact this m

/-- **The cocycle condition** `h(γδ) = h(γ)|δ + h(δ)` for the action through `ρ`. -/
theorem isCocycle_cocycleOf : IsCocycle (slashComap R rho) (cocycleOf R hP hQ) := by
  intro γ δ
  show MulOpposite.unop (affHom R hP hQ (γ * δ)) 0 = _
  simp only [map_mul, MulOpposite.unop_mul, Equiv.Perm.coe_mul, Function.comp_apply]
  rw [affHom_apply]
  rfl

@[simp] lemma cocycleOf_s : cocycleOf R hP hQ (PresentedGroup.of Gen.s) = P := by
  simp [cocycleOf, affHom, genAff]

@[simp] lemma cocycleOf_u : cocycleOf R hP hQ (PresentedGroup.of Gen.u) = Q := by
  simp [cocycleOf, affHom, genAff]

lemma cocycleOf_one : cocycleOf R hP hQ 1 = 0 := by
  simp [cocycleOf]

/-- If `P = Q` the cocycle vanishes on `t = u s⁻¹ ↦ T`: it is parabolic at the cusp `∞`. -/
lemma cocycleOf_t (hPQ : P = Q) :
    cocycleOf R hP hQ (PresentedGroup.of Gen.u * (PresentedGroup.of Gen.s)⁻¹) = 0 := by
  have hc := isCocycle_cocycleOf R hP hQ
  have h1 := hc (PresentedGroup.of Gen.s) (PresentedGroup.of Gen.s)⁻¹
  rw [mul_inv_cancel, cocycleOf_one] at h1
  rw [hc, cocycleOf_u]
  have : cocycleOf R hP hQ (PresentedGroup.of Gen.s)⁻¹ =
      -(slashComap R rho).slash (PresentedGroup.of Gen.s)⁻¹ P := by
    rw [cocycleOf_s] at h1; exact eq_neg_of_add_eq_zero_right h1.symm
  rw [this, hPQ, add_neg_cancel]

end Presentation

end DividedPowerSL2

namespace DividedPowerSL2

open Finset QuantumModular

/-! ## Bernoulli values -/

section BernoulliValues

theorem bernoulli'_five : bernoulli' 5 = 0 := bernoulli'_eq_zero_of_odd (by decide) (by norm_num)
theorem bernoulli'_six : bernoulli' 6 = 1 / 42 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two,
    bernoulli'_three, bernoulli'_four, bernoulli'_five]
  norm_num [Nat.choose]
theorem bernoulli'_seven : bernoulli' 7 = 0 := bernoulli'_eq_zero_of_odd (by decide) (by norm_num)
theorem bernoulli'_eight : bernoulli' 8 = -1 / 30 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two,
    bernoulli'_three, bernoulli'_four, bernoulli'_five, bernoulli'_six, bernoulli'_seven]
  norm_num [Nat.choose]
theorem bernoulli'_nine : bernoulli' 9 = 0 := bernoulli'_eq_zero_of_odd (by decide) (by norm_num)
theorem bernoulli'_ten : bernoulli' 10 = 5 / 66 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two,
    bernoulli'_three, bernoulli'_four, bernoulli'_five, bernoulli'_six, bernoulli'_seven,
    bernoulli'_eight, bernoulli'_nine]
  norm_num [Nat.choose]
theorem bernoulli'_eleven : bernoulli' 11 = 0 := bernoulli'_eq_zero_of_odd (by decide) (by norm_num)
theorem bernoulli'_twelve : bernoulli' 12 = -691 / 2730 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two,
    bernoulli'_three, bernoulli'_four, bernoulli'_five, bernoulli'_six, bernoulli'_seven,
    bernoulli'_eight, bernoulli'_nine, bernoulli'_ten, bernoulli'_eleven]
  norm_num [Nat.choose]

/-- `B_0, …, B_12` (Mathlib's convention `B_1 = −1/2`). -/
theorem bernoulli_values :
    bernoulli 0 = 1 ∧ bernoulli 1 = -1 / 2 ∧ bernoulli 2 = 1 / 6 ∧ bernoulli 3 = 0 ∧
    bernoulli 4 = -1 / 30 ∧ bernoulli 5 = 0 ∧ bernoulli 6 = 1 / 42 ∧ bernoulli 7 = 0 ∧
    bernoulli 8 = -1 / 30 ∧ bernoulli 9 = 0 ∧ bernoulli 10 = 5 / 66 ∧ bernoulli 11 = 0 ∧
    bernoulli 12 = -691 / 2730 := by
  refine ⟨bernoulli_zero, bernoulli_one, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  rw [bernoulli_eq_bernoulli'_of_ne_one (by decide)]
  exacts [bernoulli'_two, bernoulli'_three, bernoulli'_four, bernoulli'_five, bernoulli'_six,
    bernoulli'_seven, bernoulli'_eight, bernoulli'_nine, bernoulli'_ten, bernoulli'_eleven,
    bernoulli'_twelve]

end BernoulliValues

/-! ## The Eisenstein period function -/

/-- The divided-power structure on `ℚ` (Mathlib `RatAlgebra.dividedPowers` on the unit ideal):
`γ_n(1)` is the divided power `1^{[n]}`, the number with `n! · γ_n(1) = 1`. -/
noncomputable def dpQ : DividedPowers (⊤ : Ideal ℚ) :=
  haveI : DecidablePred (· ∈ (⊤ : Ideal ℚ)) := fun _ => isTrue Submodule.mem_top
  DividedPowers.RatAlgebra.dividedPowers ⊤

lemma mem_top_rat (a : ℚ) : a ∈ (⊤ : Ideal ℚ) := Submodule.mem_top

lemma factorial_mul_dpQ_one (n : ℕ) : (n.factorial : ℚ) * dpQ.dpow n 1 = 1 := by
  simpa using dpQ.factorial_mul_dpow_eq_pow (n := n) (mem_top_rat 1)

/-- The divided power `γ_n(1)` is the unique `c` with `n! · c = 1`. -/
lemma dpQ_one_eq {n : ℕ} {c : ℚ} (hc : (n.factorial : ℚ) * c = 1) : dpQ.dpow n 1 = c :=
  mul_left_cancel₀ (Nat.cast_ne_zero.2 n.factorial_ne_zero)
    ((factorial_mul_dpQ_one n).trans hc.symm)

/-- `γ_{n−1}(1) = n · γ_n(1)` (the divided-power axiom `mul_dpow` with `dpow_one`). -/
lemma dpQ_one_pred {n : ℕ} (hn : 1 ≤ n) : dpQ.dpow (n - 1) 1 = (n : ℚ) * dpQ.dpow n 1 := by
  have h := dpQ.mul_dpow (m := 1) (n := n - 1) (mem_top_rat 1)
  rw [dpQ.dpow_one (mem_top_rat 1), one_mul, show 1 + (n - 1) = n by omega,
    Nat.choose_one_right] at h
  exact h

/-- `B_n B_{k−n} γ_n(1) γ_{k−n}(1)`: the coefficient of `xⁿ y^{k−n}` in
`Σ_n B_n B_{k−n} x^{[n]} y^{[k−n]}` (divided powers; `n! (k−n)!` times it is `B_n B_{k−n}`). -/
noncomputable def eisCoeff (k n : ℕ) : ℚ :=
  bernoulli n * bernoulli (k - n) * dpQ.dpow n 1 * dpQ.dpow (k - n) 1

/-- `G_k(x, y) = Σ_n B_n B_{k−n} x^{[n]} y^{[k−n]}`, the degree-`k` part of
`β(x) β(y)` with `β(z) = z/(eᶻ − 1)`. -/
noncomputable def eisG (k : ℕ) (v : ℚ × ℚ) : ℚ :=
  ∑ n ∈ range (k + 1), eisCoeff k n * v.1 ^ n * v.2 ^ (k - n)

/-- **The rational Eisenstein period function** `F_k(x, y) = G_k(x, y)/(xy)`, homogeneous of
degree `k − 2`. In the affine coordinate `X = x/y`,
`F_k = Σ_{n even} B_n B_{k−n}/(n!(k−n)!) X^{n−1}` (Laurent terms `X^{−1}`, `X^{k−1}` with
coefficient `B_k/k!`). It is the even (rational) part of the period function of `G_k`
(Zagier 1991; Kohnen–Zagier 1984). -/
noncomputable def eisF (k : ℕ) : Fn := fun v => (v.1 * v.2)⁻¹ * eisG k v

lemma bernoulli_mul_eq_zero_of_odd {k n : ℕ} (hk : Even k) (hk4 : 4 ≤ k) (hn : n ≤ k)
    (ho : Odd n) : bernoulli n * bernoulli (k - n) = 0 := by
  rcases eq_or_ne n 1 with rfl | h1
  · have hodd : Odd (k - 1) := by
      obtain ⟨j, rfl⟩ := hk; exact ⟨j - 1, by omega⟩
    rw [bernoulli_eq_bernoulli'_of_ne_one (n := k - 1) (by omega),
      bernoulli'_eq_zero_of_odd hodd (by omega), mul_zero]
  · have : 1 < n := by obtain ⟨j, rfl⟩ := ho; omega
    rw [bernoulli_eq_bernoulli'_of_ne_one h1, bernoulli'_eq_zero_of_odd ho this, zero_mul]

lemma eisCoeff_symm (k n : ℕ) (hn : n ≤ k) : eisCoeff k (k - n) = eisCoeff k n := by
  simp only [eisCoeff, Nat.sub_sub_self hn]; ring

lemma eisG_swap {k : ℕ} (hk : Even k) (hk4 : 4 ≤ k) (x y : ℚ) :
    eisG k (-y, x) = eisG k (x, y) := by
  have h1 : eisG k (-y, x) = ∑ n ∈ range (k + 1), eisCoeff k n * y ^ n * x ^ (k - n) := by
    refine sum_congr rfl fun n hn => ?_
    have hnk : n ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hn)
    rcases Nat.even_or_odd n with he | ho
    · simp [he.neg_pow]
    · simp [eisCoeff, bernoulli_mul_eq_zero_of_odd hk hk4 hnk ho]
  rw [h1, eisG, ← sum_range_reflect]
  refine sum_congr rfl fun n hn => ?_
  have hnk : n ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hn)
  rw [show k + 1 - 1 - n = k - n by omega, eisCoeff_symm k n hnk, Nat.sub_sub_self hnk]
  simp only
  ring

lemma act_S (v : ℚ × ℚ) : act (Smat : Matrix (Fin 2) (Fin 2) ℤ) v = (-v.2, v.1) := by
  simp [act, Smat]

lemma act_U (v : ℚ × ℚ) : act (Umat : Matrix (Fin 2) (Fin 2) ℤ) v = (v.1 - v.2, v.1) := by
  simp [act, Umat]; ring

/-- **The period relation `F_k | (1 + S) = 0`**, for every even `k ≥ 4`, pointwise on `ℚ²`. -/
theorem eisF_add_slash_S {k : ℕ} (hk : Even k) (hk4 : 4 ≤ k) :
    eisF k + fslash Smat (eisF k) = 0 := by
  funext v
  obtain ⟨x, y⟩ := v
  simp only [Pi.add_apply, fslash_apply, act_S, eisF, eisG_swap hk hk4, Pi.zero_apply]
  rw [show (-y * x)⁻¹ = -(x * y)⁻¹ by rw [neg_mul, inv_neg, mul_comm]]
  ring

/-- The second period relation `F_k | (1 + U + U²) ≡ 0` off the pole lines `x = 0`, `y = 0`,
`x = y`, i.e. as rational functions. -/
def EisensteinURel (k : ℕ) : Prop :=
  eisF k + fslash Umat (eisF k) + fslash Umat (fslash Umat (eisF k)) ∈ lineSupp

/-- **The second period relation for all even weights.** For every even `k ≥ 4` the rational
Eisenstein period function satisfies `F_k | (1 + U + U²) = 0` as a rational function.
Reference: D. Zagier, *Periods of modular forms and Jacobi theta functions*, Invent. Math. 104
(1991) 449–465 (period function of `G_k`); W. Kohnen, D. Zagier, *Modular forms with rational
periods*, in *Modular Forms* (Durham 1983), Ellis Horwood (1984) 197–249. **Proved below**
(`eisensteinPeriodRelations`) from the Bernoulli generating series; `k ≤ 12` also by exact
computation. -/
def EisensteinPeriodRelations : Prop := ∀ k, 4 ≤ k → Even k → EisensteinURel k

/-- Shared reduction: it suffices to check the identity at points off the three lines. -/
lemma eisensteinURel_of {k : ℕ}
    (h : ∀ x y : ℚ, x ≠ 0 → y ≠ 0 → x - y ≠ 0 →
      (x * y)⁻¹ * eisG k (x, y) + ((x - y) * x)⁻¹ * eisG k (x - y, x) +
        (-y * (x - y))⁻¹ * eisG k (-y, x - y) = 0) : EisensteinURel k := by
  refine ⟨{(1, 0), (0, 1), (1, -1)}, by decide, fun v hv => ?_⟩
  obtain ⟨x, y⟩ := v
  by_contra hcon
  push_neg at hcon
  have hx : x ≠ 0 := by simpa using hcon (1, 0) (by simp)
  have hy : y ≠ 0 := by simpa using hcon (0, 1) (by simp)
  have hxy : x - y ≠ 0 := by
    have := hcon (1, -1) (by simp); simp at this; intro h; apply this; linarith
  apply hv
  simp only [Pi.add_apply, fslash_apply, act_U, eisF]
  rw [show x - y - x = -y by ring]
  exact h x y hx hy hxy

/-- Clearing the three pole denominators `x y (x − y)` without a field tactic. -/
lemma urel_clear {x y A B C : ℚ} (hx : x ≠ 0) (hy : y ≠ 0) (hxy : x - y ≠ 0)
    (H : (x - y) * A + y * B - x * C = 0) :
    (x * y)⁻¹ * A + ((x - y) * x)⁻¹ * B + (-y * (x - y))⁻¹ * C = 0 := by
  rw [mul_inv, mul_inv, mul_inv, inv_neg]
  linear_combination (x⁻¹ * y⁻¹ * (x - y)⁻¹) * H - x⁻¹ * y⁻¹ * A * mul_inv_cancel₀ hxy -
    (x - y)⁻¹ * x⁻¹ * B * mul_inv_cancel₀ hy + y⁻¹ * (x - y)⁻¹ * C * mul_inv_cancel₀ hx

/-- The second relation from its cleared (polynomial) form `(x − y) G(x, y) + y G(x − y, x)
− x G(−y, x − y) = 0`. -/
lemma eisensteinURel_of_cleared {k : ℕ}
    (h : ∀ x y : ℚ, (x - y) * eisG k (x, y) + y * eisG k (x - y, x) - x * eisG k (-y, x - y) = 0) :
    EisensteinURel k :=
  eisensteinURel_of fun x y hx hy hxy => urel_clear hx hy hxy (h x y)

/-- The divided powers `γ_n(1)`, `n ≤ 12`. -/
lemma dpQ_values :
    dpQ.dpow 0 1 = 1 ∧ dpQ.dpow 1 1 = 1 ∧ dpQ.dpow 2 1 = 1 / 2 ∧ dpQ.dpow 3 1 = 1 / 6 ∧
    dpQ.dpow 4 1 = 1 / 24 ∧ dpQ.dpow 5 1 = 1 / 120 ∧ dpQ.dpow 6 1 = 1 / 720 ∧
    dpQ.dpow 7 1 = 1 / 5040 ∧ dpQ.dpow 8 1 = 1 / 40320 ∧ dpQ.dpow 9 1 = 1 / 362880 ∧
    dpQ.dpow 10 1 = 1 / 3628800 ∧ dpQ.dpow 11 1 = 1 / 39916800 ∧
    dpQ.dpow 12 1 = 1 / 479001600 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
  exact dpQ_one_eq (by norm_num [Nat.factorial])

end DividedPowerSL2

namespace DividedPowerSL2

open Finset QuantumModular

set_option linter.unusedSimpArgs false

/-! ### The second period relation for `k ≤ 12` (exact computation) -/

theorem eisensteinURel_four : EisensteinURel 4 := by
  obtain ⟨b0, b1, b2, b3, b4, b5, b6, b7, b8, b9, b10, b11, b12⟩ := bernoulli_values
  obtain ⟨d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12⟩ := dpQ_values
  refine eisensteinURel_of_cleared fun x y => ?_
  simp only [eisG, eisCoeff, sum_range_succ, sum_range_zero, b0, b1, b2, b3, b4,
    b5, b6, b7, b8, b9, b10, b11, b12, d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12,
    Nat.reduceSub, Nat.reduceAdd, zero_add]
  ring

theorem eisensteinURel_six : EisensteinURel 6 := by
  obtain ⟨b0, b1, b2, b3, b4, b5, b6, b7, b8, b9, b10, b11, b12⟩ := bernoulli_values
  obtain ⟨d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12⟩ := dpQ_values
  refine eisensteinURel_of_cleared fun x y => ?_
  simp only [eisG, eisCoeff, sum_range_succ, sum_range_zero, b0, b1, b2, b3, b4,
    b5, b6, b7, b8, b9, b10, b11, b12, d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12,
    Nat.reduceSub, Nat.reduceAdd, zero_add]
  ring

theorem eisensteinURel_eight : EisensteinURel 8 := by
  obtain ⟨b0, b1, b2, b3, b4, b5, b6, b7, b8, b9, b10, b11, b12⟩ := bernoulli_values
  obtain ⟨d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12⟩ := dpQ_values
  refine eisensteinURel_of_cleared fun x y => ?_
  simp only [eisG, eisCoeff, sum_range_succ, sum_range_zero, b0, b1, b2, b3, b4,
    b5, b6, b7, b8, b9, b10, b11, b12, d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12,
    Nat.reduceSub, Nat.reduceAdd, zero_add]
  ring

theorem eisensteinURel_ten : EisensteinURel 10 := by
  obtain ⟨b0, b1, b2, b3, b4, b5, b6, b7, b8, b9, b10, b11, b12⟩ := bernoulli_values
  obtain ⟨d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12⟩ := dpQ_values
  refine eisensteinURel_of_cleared fun x y => ?_
  simp only [eisG, eisCoeff, sum_range_succ, sum_range_zero, b0, b1, b2, b3, b4,
    b5, b6, b7, b8, b9, b10, b11, b12, d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12,
    Nat.reduceSub, Nat.reduceAdd, zero_add]
  ring

theorem eisensteinURel_twelve : EisensteinURel 12 := by
  obtain ⟨b0, b1, b2, b3, b4, b5, b6, b7, b8, b9, b10, b11, b12⟩ := bernoulli_values
  obtain ⟨d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12⟩ := dpQ_values
  refine eisensteinURel_of_cleared fun x y => ?_
  simp only [eisG, eisCoeff, sum_range_succ, sum_range_zero, b0, b1, b2, b3, b4,
    b5, b6, b7, b8, b9, b10, b11, b12, d0, d1, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12,
    Nat.reduceSub, Nat.reduceAdd, zero_add]
  ring

/-- `EisensteinURel k` for every even `4 ≤ k ≤ 12`. -/
theorem eisensteinURel_le_twelve {k : ℕ} (hk4 : 4 ≤ k) (hk12 : k ≤ 12) (hke : Even k) :
    EisensteinURel k := by
  obtain ⟨j, rfl⟩ := hke
  have : j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl
  exacts [eisensteinURel_four, eisensteinURel_six, eisensteinURel_eight, eisensteinURel_ten,
    eisensteinURel_twelve]

/-! ### The second period relation for every even `k ≥ 4` -/

section AllWeights

open PowerSeries

/-- The Bernoulli generating series `β(t) = t/(eᵗ − 1) = Σ B_n t^{[n]}` over `ℚ`. -/
noncomputable abbrev betaQ : PowerSeries ℚ := bernoulliPowerSeries ℚ

lemma coeff_betaQ (n : ℕ) : coeff n betaQ = bernoulli n * dpQ.dpow n 1 := by
  rw [show betaQ = bernoulliPowerSeries ℚ from rfl, bernoulliPowerSeries, coeff_mk,
    Algebra.algebraMap_self_apply,
    dpQ_one_eq (c := ((n.factorial : ℚ))⁻¹)
      (mul_inv_cancel₀ (Nat.cast_ne_zero.2 n.factorial_ne_zero)), div_eq_mul_inv]

/-- The degree-`k` coefficient of `β(bt) β(ct)` is `G_k(b, c)`. -/
lemma coeff_rescale_betaQ_mul (k : ℕ) (b c : ℚ) :
    coeff k (rescale b betaQ * rescale c betaQ) = eisG k (b, c) := by
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, eisG]
  refine sum_congr rfl fun n _ => ?_
  simp only [coeff_rescale, coeff_betaQ, eisCoeff]
  ring

/-- **The three-term identity for `β`.** For `a + b + c = 0`,
`t·Σ a β(bt)β(ct) + t²·Σ a b β(ct) + abc t³ = 0` in `ℚ⟦t⟧`: it is `β(at)β(bt)β(ct)` times
`e^{at} e^{bt} e^{ct} − 1 = 0`, using `β(zt)(e^{zt} − 1) = zt`. -/
lemma beta_three_term (a b c : ℚ) (habc : a + b + c = 0) :
    X * (C a * (rescale b betaQ * rescale c betaQ) + C b * (rescale c betaQ * rescale a betaQ) +
        C c * (rescale a betaQ * rescale b betaQ)) +
      X ^ 2 * (C a * C b * rescale c betaQ + C b * C c * rescale a betaQ +
        C c * C a * rescale b betaQ) +
      X ^ 3 * (C a * C b * C c) = (0 : PowerSeries ℚ) := by
  have hβ : ∀ z : ℚ, rescale z betaQ * (rescale z (exp ℚ) - 1) = C z * X := by
    intro z
    have := congrArg (rescale z) (bernoulliPowerSeries_mul_exp_sub_one ℚ)
    rwa [map_mul, map_sub, map_one, rescale_X] at this
  have hexp : rescale a (exp ℚ) * rescale b (exp ℚ) * rescale c (exp ℚ) = 1 := by
    rw [exp_mul_exp_eq_exp_add, exp_mul_exp_eq_exp_add, habc, rescale_zero]
    simp
  have ha := hβ a
  have hb := hβ b
  have hc := hβ c
  linear_combination (rescale a betaQ * rescale b betaQ * rescale c betaQ) * hexp
    - (rescale b betaQ * rescale c betaQ + rescale b betaQ * (rescale b (exp ℚ) - 1) * rescale c betaQ
        + C c * X * rescale b betaQ
        + rescale b betaQ * (rescale b (exp ℚ) - 1) * (rescale c betaQ * (rescale c (exp ℚ) - 1))) * ha
    - (rescale c betaQ * rescale a betaQ + C a * X * rescale c betaQ
        + rescale c betaQ * (rescale c (exp ℚ) - 1) * rescale a betaQ
        + C a * X * (rescale c betaQ * (rescale c (exp ℚ) - 1))) * hb
    - (rescale a betaQ * rescale b betaQ + C b * X * rescale a betaQ
        + rescale a betaQ * (rescale a (exp ℚ) - 1) * rescale b betaQ + C a * X * (C b * X)) * hc

lemma bernoulli_pred_eq_zero {k : ℕ} (hk : Even k) (hk4 : 4 ≤ k) : bernoulli (k - 1) = 0 := by
  have hodd : Odd (k - 1) := by obtain ⟨j, rfl⟩ := hk; exact ⟨j - 1, by omega⟩
  rw [bernoulli_eq_bernoulli'_of_ne_one (by omega), bernoulli'_eq_zero_of_odd hodd (by omega)]

/-- **The cyclic identity** `a G_k(b, c) + b G_k(c, a) + c G_k(a, b) = 0` for `a + b + c = 0`
and every even `k ≥ 4`: the degree-`(k+1)` coefficient of `beta_three_term`. -/
theorem eisG_cyclic {k : ℕ} (hk : Even k) (hk4 : 4 ≤ k) (a b c : ℚ) (habc : a + b + c = 0) :
    a * eisG k (b, c) + b * eisG k (c, a) + c * eisG k (a, b) = 0 := by
  have h := congrArg (coeff (k + 1)) (beta_three_term a b c habc)
  have hB := bernoulli_pred_eq_zero hk hk4
  simp only [map_add, map_zero, coeff_succ_X_mul, coeff_X_pow_mul', mul_assoc, coeff_C_mul,
    coeff_rescale_betaQ_mul, coeff_rescale, coeff_betaQ, coeff_C,
    show 2 ≤ k + 1 by omega, show 3 ≤ k + 1 by omega, if_true,
    show k + 1 - 2 = k - 1 by omega, hB, show k + 1 - 3 ≠ 0 by omega, if_false] at h
  linear_combination h

lemma eisG_neg_fst {k : ℕ} (hk : Even k) (hk4 : 4 ≤ k) (a b : ℚ) :
    eisG k (-a, b) = eisG k (a, b) := by
  refine sum_congr rfl fun n hn => ?_
  have hnk : n ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hn)
  rcases Nat.even_or_odd n with he | ho
  · simp [he.neg_pow]
  · simp [eisCoeff, bernoulli_mul_eq_zero_of_odd hk hk4 hnk ho]

lemma eisG_neg_snd {k : ℕ} (hk : Even k) (hk4 : 4 ≤ k) (a b : ℚ) :
    eisG k (a, -b) = eisG k (a, b) := by
  refine sum_congr rfl fun n hn => ?_
  have hnk : n ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hn)
  rcases Nat.even_or_odd n with he | ho
  · have : Even (k - n) := (Nat.even_sub hnk).2 (iff_of_true hk he)
    simp [this.neg_pow]
  · simp [eisCoeff, bernoulli_mul_eq_zero_of_odd hk hk4 hnk ho]

/-- **The second period relation for every even `k ≥ 4`** (Zagier 1991; Kohnen–Zagier 1984),
proved: `F_k | (1 + U + U²) = 0` as rational functions. -/
theorem eisensteinURel {k : ℕ} (hk4 : 4 ≤ k) (hk : Even k) : EisensteinURel k := by
  refine eisensteinURel_of_cleared fun x y => ?_
  have h := eisG_cyclic hk hk4 (x - y) (-x) y (by ring)
  rw [eisG_neg_fst hk hk4, eisG_neg_snd hk hk4] at h
  rw [show eisG k (-y, x - y) = eisG k (y, x - y) from eisG_neg_fst hk hk4 y (x - y)]
  linear_combination h

theorem eisensteinPeriodRelations : EisensteinPeriodRelations :=
  fun _ hk4 hk => eisensteinURel hk4 hk

end AllWeights

/-! ## The Eisenstein cocycle -/

lemma eisF_mk_S {k : ℕ} (hk : Even k) (hk4 : 4 ≤ k) :
    (eisF k : FnMod) + modSlash.slash Smat (eisF k : FnMod) = 0 := by
  rw [modSlash_mk, ← QuotientAddGroup.mk_add, eisF_add_slash_S hk hk4, QuotientAddGroup.mk_zero]

lemma eisF_mk_U {k : ℕ} (hU : EisensteinURel k) :
    (eisF k : FnMod) + modSlash.slash Umat (eisF k : FnMod) +
      modSlash.slash Umat (modSlash.slash Umat (eisF k : FnMod)) = 0 := by
  rw [modSlash_mk, modSlash_mk, ← QuotientAddGroup.mk_add, ← QuotientAddGroup.mk_add]
  exact (QuotientAddGroup.eq_zero_iff _).2 hU

/-- **The Eisenstein period cocycle** of weight `k` on `Γ̄ = ⟨s, u | s⁴, s² = u³⟩`, acting on
`FnMod` through `ρ : Γ̄ → SL₂(ℤ)`: the unique cocycle with `h(s) = h(u) = F_k`. -/
noncomputable def eisCocycle (k : ℕ) (hk : Even k) (hk4 : 4 ≤ k) (hU : EisensteinURel k) :
    Gbar → FnMod :=
  cocycleOf modSlash (eisF_mk_S hk hk4) (eisF_mk_U hU)

theorem eisCocycle_spec (k : ℕ) (hk : Even k) (hk4 : 4 ≤ k) (hU : EisensteinURel k) :
    IsCocycle (slashComap modSlash rho) (eisCocycle k hk hk4 hU) ∧
    eisCocycle k hk hk4 hU (PresentedGroup.of Gen.s) = (eisF k : FnMod) ∧
    eisCocycle k hk hk4 hU (PresentedGroup.of Gen.u) = (eisF k : FnMod) ∧
    eisCocycle k hk hk4 hU (PresentedGroup.of Gen.u * (PresentedGroup.of Gen.s)⁻¹) = 0 :=
  ⟨isCocycle_cocycleOf _ _ _, cocycleOf_s _ _ _, cocycleOf_u _ _ _, cocycleOf_t _ _ _ rfl⟩

/-- The Eisenstein cocycle exists for every even `4 ≤ k ≤ 12`, unconditionally. -/
theorem eisCocycle_exists_le_twelve {k : ℕ} (hk4 : 4 ≤ k) (hk12 : k ≤ 12) (hke : Even k) :
    ∃ h : Gbar → FnMod, IsCocycle (slashComap modSlash rho) h ∧
      h (PresentedGroup.of Gen.s) = (eisF k : FnMod) ∧
      h (PresentedGroup.of Gen.u) = (eisF k : FnMod) ∧
      h (PresentedGroup.of Gen.u * (PresentedGroup.of Gen.s)⁻¹) = 0 :=
  ⟨_, eisCocycle_spec k hke hk4 (eisensteinURel_le_twelve hk4 hk12 hke)⟩

/-- **The Eisenstein cocycle exists for every even `k ≥ 4`**, unconditionally. -/
theorem eisCocycle_exists {k : ℕ} (hk4 : 4 ≤ k) (hke : Even k) :
    ∃ h : Gbar → FnMod, IsCocycle (slashComap modSlash rho) h ∧
      h (PresentedGroup.of Gen.s) = (eisF k : FnMod) ∧
      h (PresentedGroup.of Gen.u) = (eisF k : FnMod) ∧
      h (PresentedGroup.of Gen.u * (PresentedGroup.of Gen.s)⁻¹) = 0 :=
  ⟨_, eisCocycle_spec k hke hk4 (eisensteinURel hk4 hke)⟩

/-- For every even `k ≥ 4`, from `EisensteinPeriodRelations` (now a theorem,
`eisensteinPeriodRelations`; kept for its earlier callers). -/
theorem eisCocycle_exists_of_periodRelations (hPR : EisensteinPeriodRelations) {k : ℕ}
    (hk4 : 4 ≤ k) (hke : Even k) :
    ∃ h : Gbar → FnMod, IsCocycle (slashComap modSlash rho) h ∧
      h (PresentedGroup.of Gen.s) = (eisF k : FnMod) ∧
      h (PresentedGroup.of Gen.u) = (eisF k : FnMod) :=
  let ⟨h1, h2, h3, _⟩ := eisCocycle_spec k hke hk4 (hPR k hk4 hke)
  ⟨_, h1, h2, h3⟩

/-! ## Divided-power coordinates of the S-value -/

/-- The divided-power coordinate `(B_n/n)(B_{k−n}/(k−n)) = ζ(1−n) ζ(1−(k−n))` of `F_k` on
`X^{[n−1]} Y^{[k−1−n]}` (weight `k − 2`). -/
noncomputable def dpCoeff (k n : ℕ) : ℚ :=
  (bernoulli n / n) * (bernoulli (k - n) / ((k - n : ℕ) : ℚ))

/-- `B_n B_{k−n} γ_n(1) γ_{k−n}(1) = dpCoeff k n · γ_{n−1}(1) γ_{k−n−1}(1)`: in the divided-power
basis of `Γ^{k−2}`, the coefficients of the polynomial part of `F_k` are exactly `dpCoeff k n`. -/
lemma eisCoeff_eq_dpCoeff {k n : ℕ} (hn : 1 ≤ n) (hnk : n + 1 ≤ k) :
    eisCoeff k n = dpCoeff k n * dpQ.dpow (n - 1) 1 * dpQ.dpow (k - n - 1) 1 := by
  have hn0 : (n : ℚ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  have hkn0 : ((k - n : ℕ) : ℚ) ≠ 0 := by exact_mod_cast (show k - n ≠ 0 by omega)
  rw [eisCoeff, dpCoeff, dpQ_one_pred hn, show k - n - 1 = (k - n) - 1 from rfl,
    dpQ_one_pred (n := k - n) (by omega)]
  set P := bernoulli n * bernoulli (k - n) * dpQ.dpow n 1 * dpQ.dpow (k - n) 1
  linear_combination (-(P * (((k - n : ℕ) : ℚ) * ((k - n : ℕ) : ℚ)⁻¹))) * mul_inv_cancel₀ hn0 -
    P * mul_inv_cancel₀ hkn0

/-- The divided-power basis vector evaluated at `(x, y)`, times `i! (w−i)!`, is `x^i y^{w−i}`. -/
lemma eval_dp (w i : ℕ) (x y : ℚ) :
    ((i.factorial : ℚ) * ((w - i).factorial : ℚ)) * MvPolynomial.eval ![x, y] (dp w i) =
      x ^ i * y ^ (w - i) := by
  have e0 := dpPol.factorial_mul_dpow_eq_pow (n := i) (mem_top_pol (MvPolynomial.X 0))
  have e1 := dpPol.factorial_mul_dpow_eq_pow (n := w - i) (mem_top_pol (MvPolynomial.X 1))
  have h : ((i.factorial : Pol) * ((w - i).factorial : Pol)) * dp w i =
      MvPolynomial.X 0 ^ i * MvPolynomial.X 1 ^ (w - i) := by
    rw [dp, ← e0, ← e1]; ring
  simpa using congrArg (MvPolynomial.eval ![x, y]) h

/-- **Adams–von Staudt integrality.** If `(p − 1) ∤ n` and `(p − 1) ∤ k − n` (both even, `≥ 2`),
the divided-power coordinate `dpCoeff k n` is `p`-integral. -/
theorem dpCoeff_padicNorm_le_one {p : ℕ} [Fact p.Prime] {k n : ℕ} (hn2 : 2 ≤ n) (hne : Even n)
    (hpn : ¬ (p - 1) ∣ n) (hkn2 : 2 ≤ k - n) (hkne : Even (k - n)) (hpkn : ¬ (p - 1) ∣ (k - n)) :
    padicNorm p (dpCoeff k n) ≤ 1 := by
  rw [dpCoeff, padicNorm.mul]
  exact mul_le_one₀ (KummerAdams.padicNorm_bernoulli_div_le_one n hn2 hne hpn)
    (padicNorm.nonneg _)
    (KummerAdams.padicNorm_bernoulli_div_le_one (k - n) hkn2 hkne hpkn)

/-- **The von Staudt–Clausen denominator.** For every prime `p` and `1 ≤ n < k`,
`p² · n · (k − n) · dpCoeff k n = (p B_n)(p B_{k−n})` is `p`-integral. -/
theorem dpCoeff_vonStaudt {p : ℕ} [Fact p.Prime] {k n : ℕ} (hn : n ≠ 0) (hkn : k - n ≠ 0) :
    padicNorm p (((p : ℚ) * n) * ((p : ℚ) * ((k - n : ℕ) : ℚ)) * dpCoeff k n) ≤ 1 := by
  have hn0 : (n : ℚ) ≠ 0 := by exact_mod_cast hn
  have hkn0 : ((k - n : ℕ) : ℚ) ≠ 0 := by exact_mod_cast hkn
  have : ((p : ℚ) * n) * ((p : ℚ) * ((k - n : ℕ) : ℚ)) * dpCoeff k n =
      ((p : ℚ) * bernoulli n) * ((p : ℚ) * bernoulli (k - n)) := by
    rw [dpCoeff]
    set Q := (p : ℚ) * bernoulli n * ((p : ℚ) * bernoulli (k - n))
    linear_combination (Q * (((k - n : ℕ) : ℚ) * ((k - n : ℕ) : ℚ)⁻¹)) * mul_inv_cancel₀ hn0 +
      Q * mul_inv_cancel₀ hkn0
  rw [this, padicNorm.mul]
  exact mul_le_one₀ (VonStaudt.padicNorm_p_mul_bernoulli_le_one n) (padicNorm.nonneg _)
    (VonStaudt.padicNorm_p_mul_bernoulli_le_one (k - n))

/-! ## The tower: Kummer compatibility of the regularised coordinates -/

open Kummer in
/-- A congruence mod `p^e` survives multiplication by a `p`-integral rational. -/
lemma congrModPow_mul_left {p : ℕ} [hp : Fact p.Prime] {e : ℕ} {a b c : ℚ}
    (h : CongrModPow p e a b) (hc : padicNorm p c ≤ 1) : CongrModPow p e (c * a) (c * b) := by
  obtain ⟨N, d, hd, hab⟩ := h
  have hden := VonStaudt.not_dvd_den_of_padicNorm_le_one hc
  have hpz : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp.out
  refine ⟨c.num * N, c.den * d, fun hdvd => ?_, ?_⟩
  · rcases hpz.dvd_or_dvd hdvd with h1 | h1
    · exact hden h1
    · exact hd h1
  · have hd0 : (d : ℚ) ≠ 0 := by
      intro h0; apply hd; rw [Int.cast_eq_zero.mp h0]; exact dvd_zero _
    have hden0 : (c.den : ℚ) ≠ 0 := by exact_mod_cast c.den_ne_zero
    rw [← mul_sub, hab]
    conv_lhs => rw [← Rat.num_div_den c]
    push_cast
    ring

open Kummer in
lemma congrModPow_neg {p e : ℕ} {a b : ℚ} (h : CongrModPow p e (-a) (-b)) : CongrModPow p e a b := by
  obtain ⟨N, d, hd, hab⟩ := h
  refine ⟨-N, d, hd, ?_⟩
  have : a - b = -(-a - -b) := by ring
  rw [this, hab]; push_cast; ring

/-- The `p`-regularised coordinate `(B_n/n) · (1 − p^{k−n−1}) B_{k−n}/(k−n)`. -/
noncomputable def dpCoeffReg (p k n : ℕ) : ℚ :=
  (bernoulli n / n) * KummerAdams.X p (k - n)

lemma dpCoeffReg_eq (p k n : ℕ) :
    dpCoeffReg p k n = (1 - (p : ℚ) ^ (k - n - 1)) * dpCoeff k n := by
  simp only [dpCoeffReg, dpCoeff, KummerAdams.X]; ring

open Kummer in
/-- **The tower (Kummer compatibility).** Fix the divided-power index `n` (even, `(p−1) ∤ n`).
For even weights `k ≡ k' (mod (p − 1) p^{e−1})` with `(p − 1) ∤ k − n`, the regularised
coordinates agree mod `p^e`: the reductions mod `p^e` of the `(1 − p^{k−n−1})`-regularised
S-values are compatible along the weight tower. -/
theorem dpCoeffReg_congr (p : ℕ) [Fact p.Prime] {e k k' n : ℕ} (he : 1 ≤ e) (hn2 : 2 ≤ n)
    (hne : Even n) (hpn : ¬ (p - 1) ∣ n) (hk : n + 2 ≤ k) (hk' : n + 2 ≤ k') (hke : Even k)
    (hk'e : Even k') (hpk : ¬ (p - 1) ∣ (k - n)) (hkk : k ≡ k' [MOD (p - 1) * p ^ (e - 1)]) :
    CongrModPow p e (dpCoeffReg p k n) (dpCoeffReg p k' n) := by
  have hev : ∀ m, n ≤ m → Even m → Even (m - n) := fun m hm hm' =>
    (Nat.even_sub hm).2 (iff_of_true hm' hne)
  have hmod : k - n ≡ k' - n [MOD (p - 1) * p ^ (e - 1)] :=
    Nat.ModEq.add_right_cancel' n (by rwa [Nat.sub_add_cancel (by omega),
      Nat.sub_add_cancel (by omega)])
  have hK := KummerAdams.kummerCongruence p e (k - n) (k' - n) he (by omega) (by omega)
    (hev k (by omega) hke) (hev k' (by omega) hk'e) hpk hmod
  rw [KummerAdams.zetaReg_eq_neg_X, KummerAdams.zetaReg_eq_neg_X] at hK
  exact congrModPow_mul_left (congrModPow_neg hK)
    (KummerAdams.padicNorm_bernoulli_div_le_one n hn2 hne hpn)

end DividedPowerSL2
