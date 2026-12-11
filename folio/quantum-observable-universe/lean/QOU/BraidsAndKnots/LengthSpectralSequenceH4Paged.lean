import QOU.BraidsAndKnots.LengthSpectralSequenceH4SpecialQ
import MathlibExt.FilteredComplexSpectralSequence

/-!
# The length spectral sequence of `H₄(q)` as a genuine `PagedSS`

LaTeX label: `prop:gb-spectral-sequence` (bean `qou-533j`; review lead B2, Dec 11 2026).

`LengthSpectralSequenceH4` and its companions state survival through the predicate
`SurvivesTo h p D a r` ("some cochain with leading part `a D` has coboundary in `F^{p+r}`").
`MathlibExt.FilteredComplexSpectralSequence` (PR 13030) built the first real `PagedSS`, the
spectral sequence of a filtered complex. This file connects the two.

**The filtered complex (`lengthComplex h`).** Degrees `1` and `2` of the Hochschild cochain
complex of `H₄(q)` (the stupid truncation `σ_{≥1}`; degree `0` is dropped), packaged in one
module `C = C¹ × C²`, with

* `d (c, z) = (0, d c)` (the Hochschild differential `d1` on `1`-cochains; `d² = 0` because
  `d` lands in degree `2`, where it is zero in the truncation);
* `G 1 = C¹ × 0`, `G 2 = 0 × C²`, `G n = 0` otherwise;
* `F p` = cochains whose entries of length weight `< p` vanish (weight of `T_w ↦ T_v` is
  `ℓ(w) − ℓ(v)`, of `T_x ⊗ T_y ↦ T_v` is `ℓ(x) + ℓ(y) − ℓ(v)`).

`d` preserves `F p` (`d1_mem_F`) because `T_x T_z` only involves `T_v` with
`ℓ(v) ≤ ℓ(x) + ℓ(z)` (`tbl_support`, checked on all `24³` entries in the kernel).

**Proved here.**
* `survivesTo_iff_mem_Z`: for a class `D` concentrated in weights `≥ p`,
  `SurvivesTo h p D a r ↔ ∃ c` with leading part `a D` and `(c, 0) ∈ Z_r^{p,1}` of
  `lengthComplex h`. So every survival theorem of the companion files is a statement about
  the numerators of the genuine spectral sequence `(lengthComplex h).toPagedSS`.
* `eps_class_nonzero_every_page`: over an integral domain with `2 ≠ 0`, at
  `[2]_q [3]_q [4]_q = 0` (and any `h`), there is `x ∈ Z_r^{−4,1}` for **every** `r` whose
  class in `E_r^{−4,1}` is **nonzero** and satisfies `d_r [x] = 0`, with weight-`(−4)` part a
  nonzero multiple of `ε`: the class `ε` is a permanent cycle that is never a boundary of the
  truncated complex, on every page of the `PagedSS`.

**Scope.** The truncation drops the degree-`0` boundaries `d C⁰` from `B_r^{p,1}`; those are
handled separately by `epsClass_not_boundary` (no `0`-cochain has leading part `a ε`, `a ≠ 0`).
Convergence (`E_∞ = gr H`) is not used and not proved (see the parent file).

-- Ref: [weibel1994] §5.4–5.5 (spectral sequence of a filtered complex)
-/

namespace QOU.BraidKnot.LengthSpectralSequence.H4

open FilteredComplexSpectralSequence

variable {R : Type*} [CommRing R]

/-! ## Support of the multiplication table -/

/-- Kernel check: `T_x T_z` has no `T_v` with `ℓ(v) > ℓ(x) + ℓ(z)`. -/
def checkSupport : Bool :=
  allFin fun x => allFin fun z => allFin fun v =>
    decide (len v ≤ len x + len z) || pIsZero (tblP x z v)

theorem checkSupport_ok : checkSupport = true := by decide +kernel

theorem tbl_support (h : R) {x z v : Fin 24} (hv : len x + len z < len v) :
    heckeTbl h x z v = 0 := by
  have := allFin_eq_true (allFin_eq_true (allFin_eq_true checkSupport_ok x) z) v
  have hz : pIsZero (tblP x z v) = true := by
    simpa [show ¬ (len v ≤ len x + len z) from by omega] using this
  rw [heckeTbl_eq_pEval]; exact pEval_of_pIsZero h _ hz

/-! ## The filtered complex -/

/-- `C¹ × C²`. -/
abbrev Cochains (R : Type*) [CommRing R] :=
  (Fin 24 → Fin 24 → R) × (Fin 24 → Fin 24 → Fin 24 → R)

/-- The Hochschild differential on `1`-cochains, as a linear map. -/
def d1Lin (h : R) : (Fin 24 → Fin 24 → R) →ₗ[R] (Fin 24 → Fin 24 → Fin 24 → R) where
  toFun c := fun x y v => d1 (heckeTbl h) c x y v
  map_add' c e := by
    funext x y v
    exact d1_add (heckeTbl h) c e x y v
  map_smul' a c := by
    funext x y v
    exact d1_smul (heckeTbl h) a c x y v

/-- `d (c, z) = (0, d c)`. -/
def dC (h : R) : Cochains R →ₗ[R] Cochains R :=
  LinearMap.inr R _ _ ∘ₗ d1Lin h ∘ₗ LinearMap.fst R _ _

/-- The filtration by length weight. -/
def Fw (p : ℤ) : Submodule R (Cochains R) where
  carrier := {x | (∀ w v, len w - len v < p → x.1 w v = 0) ∧
    (∀ a b v, len a + len b - len v < p → x.2 a b v = 0)}
  add_mem' {x y} hx hy := ⟨fun w v hw => by simp [hx.1 w v hw, hy.1 w v hw],
    fun a b v hw => by simp [hx.2 a b v hw, hy.2 a b v hw]⟩
  zero_mem' := ⟨fun _ _ _ => rfl, fun _ _ _ _ => rfl⟩
  smul_mem' c x hx := ⟨fun w v hw => by simp [hx.1 w v hw],
    fun a b v hw => by simp [hx.2 a b v hw]⟩

/-- Cohomological degree. -/
def Gd : ℤ → Submodule R (Cochains R)
  | 1 => LinearMap.ker (LinearMap.snd R _ _)
  | 2 => LinearMap.ker (LinearMap.fst R _ _)
  | _ => ⊥

/-- **`d` preserves the length filtration.** -/
theorem d1_mem_F (h : R) (p : ℤ) (c : Fin 24 → Fin 24 → R)
    (hc : ∀ w v, len w - len v < p → c w v = 0) :
    ∀ x y v, len x + len y - len v < p → d1 (heckeTbl h) c x y v = 0 := by
  intro x y v hw
  simp only [d1]
  have e1 : ∑ z, heckeTbl h x z v * c y z = 0 := Finset.sum_eq_zero fun z _ => by
    by_cases hz : len x + len z < len v
    · rw [tbl_support h hz, zero_mul]
    · rw [hc y z (by omega), mul_zero]
  have e2 : ∑ u, heckeTbl h x y u * c u v = 0 := Finset.sum_eq_zero fun u _ => by
    by_cases hu : len x + len y < len u
    · rw [tbl_support h hu, zero_mul]
    · rw [hc u v (by omega), mul_zero]
  have e3 : ∑ z, c x z * heckeTbl h z y v = 0 := Finset.sum_eq_zero fun z _ => by
    by_cases hz : len z + len y < len v
    · rw [tbl_support h hz, mul_zero]
    · rw [hc x z (by omega), zero_mul]
  rw [e1, e2, e3]; ring

/-- **The length-filtered Hochschild complex of `H₄(q)`** (degrees `1, 2`). -/
def lengthComplex (h : R) : FilteredComplex R (Cochains R) where
  d := dC h
  d_d x := by
    simp [dC]
  G := Gd
  d_G n x hx := by
    rcases x with ⟨c, z⟩
    rcases (show n = 1 ∨ n = 2 ∨ (n ≠ 1 ∧ n ≠ 2) by omega) with rfl | rfl | ⟨h1, h2⟩
    · simp [Gd, dC]
    · simp only [Gd, LinearMap.mem_ker, LinearMap.fst_apply] at hx
      have : dC h (c, z) = 0 := by
        subst hx; ext <;> simp [dC, d1Lin, d1]
      rw [this]; exact zero_mem _
    · have hx0 : (c, z) = 0 := by
        have : Gd (R := R) n = ⊥ := by
          unfold Gd; split <;> simp_all
        rw [this] at hx; exact (Submodule.mem_bot R).1 hx
      rw [hx0, map_zero]; exact zero_mem _
  F := Fw
  F_anti p p' hpp' x hx := ⟨fun w v hw => hx.1 w v (by omega),
    fun a b v hw => hx.2 a b v (by omega)⟩
  d_F p x hx := ⟨fun _ _ _ => rfl, fun a b v hw => d1_mem_F h p x.1 hx.1 a b v hw⟩

theorem mem_G1 (h : R) (c : Fin 24 → Fin 24 → R) :
    ((c, 0) : Cochains R) ∈ (lengthComplex h).G 1 := by
  simp [lengthComplex, Gd]

/-! ## The bridge -/

/-- **`SurvivesTo` is membership in `Z_r^{p,1}` of the genuine filtered complex**, for a
class `D` with no entries of weight `< p`. -/
theorem survivesTo_iff_mem_Z (h : R) (p : ℤ) (D : Fin 24 → Fin 24 → R) (a : R) (r : ℕ)
    (hD : ∀ w v, len w - len v < p → D w v = 0) :
    SurvivesTo h p D a r ↔
      ∃ c, LeadingPart p D a c ∧ ((c, 0) : Cochains R) ∈ (lengthComplex h).Z r p 1 := by
  constructor
  · rintro ⟨c, hc, hd⟩
    refine ⟨c, hc, (lengthComplex h).mem_Z.2 ⟨⟨fun w v hw => ?_, fun _ _ _ _ => rfl⟩,
      mem_G1 h c, ⟨fun _ _ _ => rfl, fun x y v hw => hd x y v hw⟩⟩⟩
    show c w v = 0
    rw [hc w v hw.le, hD w v hw, mul_zero]
  · rintro ⟨c, hc, hZ⟩
    obtain ⟨-, -, hd⟩ := (lengthComplex h).mem_Z.1 hZ
    exact ⟨c, hc, fun x y v hw => hd.2 x y v hw⟩

/-! ## The class `ε` on every page at non-semisimple `q` -/

/-- Kernel check: `ε` has no entries of weight `< −4`. -/
def checkEpsLow : Bool :=
  allFin fun w => allFin fun v => !(decide (len w - len v < -4)) || (codeE w v == 0)

theorem checkEpsLow_ok : checkEpsLow = true := by decide +kernel

theorem epsDer_low (w v : Fin 24) (hw : len w - len v < -4) : (epsDer w v : R) = 0 := by
  have := allFin_eq_true (allFin_eq_true checkEpsLow_ok w) v
  have hc : codeE w v = 0 := by simpa [hw] using this
  rw [epsDer_eq_ofCode (0 : R), hc]; rfl

theorem epsDer_5_23 : (epsDer 5 23 : R) = 1 := by
  rw [epsDer_eq_ofCode (0 : R)]; rfl

theorem len_bounds (w : Fin 24) : 0 ≤ len w ∧ len w ≤ 6 := by
  revert w; decide

/-- `B_r^{−4,1} ⊆ F^{−3}` in the truncated complex: degree `0` is zero, so the boundary part
of `B` vanishes and the rest lies in `Z_{r−1}^{−3,1} ⊆ F^{−3}`. -/
theorem B_le_F (h : R) (r : ℕ) (p : ℤ) :
    (lengthComplex h).B r p 1 ≤ (lengthComplex h).F (p + 1) := by
  intro x hx
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hx
  obtain ⟨y, hy, rfl⟩ := Submodule.mem_map.1 hb
  have hy0 : y = 0 := by
    have := ((lengthComplex h).mem_Z.1 hy).2.1
    have hG : (lengthComplex h).G (1 - 1) = ⊥ := by
      show Gd (R := R) (1 - 1) = ⊥
      rfl
    rw [hG] at this; exact (Submodule.mem_bot R).1 this
  rw [hy0, map_zero, add_zero]
  exact ((lengthComplex h).mem_Z.1 ha).1

/-- **At non-semisimple `q`, `ε` gives a nonzero permanent cycle on every page.** Over an
integral domain with `2 ≠ 0`, if `[2]_q [3]_q [4]_q = 0`, then for every `r` some
`x ∈ Z_r^{−4,1}` with weight-`(−4)` part a nonzero multiple of `ε` has a **nonzero** class in
`E_r^{−4,1}` of `(lengthComplex h).toPagedSS`, killed by `d_r`. -/
theorem eps_class_nonzero_every_page {K : Type*} [CommRing K] [IsDomain K] (h : K)
    (h2 : (2 : K) ≠ 0) (hq : (h ^ 2 + 2) * (h ^ 2 + 3) * (h ^ 2 + 4) = 0) (r : ℕ) :
    ∃ (x : Cochains K) (hx : x ∈ (lengthComplex h).Z r (-4) 1),
      (Submodule.Quotient.mk ⟨x, hx⟩ : (lengthComplex h).E r (-4) 1) ≠ 0 ∧
      (lengthComplex h).dr r (-4) 1 2 (by norm_num) (Submodule.Quotient.mk ⟨x, hx⟩) = 0 ∧
      ∃ a : K, a ≠ 0 ∧ ∀ w v, len w - len v ≤ -4 → x.1 w v = a * epsDer w v := by
  have h4 : (4 : K) ≠ 0 := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact mul_ne_zero h2 h2
  -- a nonzero multiple of `ε` survives to `E₁₇`
  obtain ⟨a, ha, hs⟩ : ∃ a : K, a ≠ 0 ∧ SurvivesTo h (-4) epsDer a 17 := by
    rcases mul_eq_zero.mp hq with e | e
    · rcases mul_eq_zero.mp e with e | e
      · exact ⟨2 * 1, by simpa using h2, epsClass_cocycle_sq2 h e 1 17⟩
      · exact ⟨2 * 1, by simpa using h2, epsClass_cocycle_sq3 h e 1 17⟩
    · exact ⟨4 * 1, by simpa using h4, epsClass_cocycle_sq4 h e 1 17⟩
  obtain ⟨c, hc, hd⟩ := hs
  -- `F¹³` is zero in degree `2`, so `c` is an honest cocycle
  have hd0 : ∀ x y v, d1 (heckeTbl h) c x y v = 0 := fun x y v => by
    apply hd x y v
    have := len_bounds x; have := len_bounds y; have := len_bounds v
    push_cast; omega
  have hdx : (lengthComplex h).d (c, 0) = 0 := by
    show dC h (c, 0) = 0
    ext x y v <;> simp [dC, d1Lin, hd0]
  have hx : ((c, 0) : Cochains K) ∈ (lengthComplex h).Z r (-4) 1 := by
    refine (lengthComplex h).mem_Z.2 ⟨⟨fun w v hw => ?_, fun _ _ _ _ => rfl⟩, mem_G1 h c, ?_⟩
    · show c w v = 0
      rw [hc w v hw.le, epsDer_low w v hw, mul_zero]
    · rw [hdx]; exact zero_mem _
  refine ⟨(c, 0), hx, ?_, ?_, a, ha, fun w v hw => hc w v hw⟩
  · intro h0
    rw [Submodule.Quotient.mk_eq_zero] at h0
    have hF := B_le_F h r (-4) h0
    have e : c 5 23 = 0 := hF.1 5 23 (by decide)
    have e' := hc 5 23 (by decide)
    rw [e, epsDer_5_23, mul_one] at e'
    exact ha e'.symm
  · rw [FilteredComplex.dr_mk, Submodule.Quotient.mk_eq_zero]
    show (lengthComplex h).d (c, 0) ∈ (lengthComplex h).B r (-4 + r) 2
    rw [hdx]; exact zero_mem _

end QOU.BraidKnot.LengthSpectralSequence.H4
