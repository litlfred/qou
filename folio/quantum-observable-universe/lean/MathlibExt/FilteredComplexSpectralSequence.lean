import MathlibExt.PagedSpectralSequence
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.Tactic

/-!
# FilteredComplexSpectralSequence — the spectral sequence of a filtered complex

Bean `qou-pan0` (spectral-sequence infrastructure absent from Mathlib), lane of
milestone `qou-rtxm`. `PagedSpectralSequence.PagedSS` was shipped with the laws
that make collapse mean something (`R`-module pages, `d ∘ d = 0`, page-turning)
and **no instance**. This file gives it its first genuine source: the spectral
sequence of a filtered cochain complex of `R`-modules, over an arbitrary
commutative ring `R`.

## Setting

A `FilteredComplex R C` is an `R`-module `C` with

* an `R`-linear differential `d` with `d (d x) = 0`;
* a cohomological grading `G n` (submodules, `d (G n) ⊆ G (n+1)`) — a ℤ-graded
  cochain complex `C^•` is the case `C = ⨁ C^n`, `G n = C^n`; taking `G n = ⊤`
  gives a filtered differential module;
* a decreasing filtration `F p` by submodules stable under `d`.

No internal-direct-sum hypothesis on `G` is needed: every construction below
only ever intersects with `G n`.

## Pages (all as subquotients of `C`)

* `Z s p n = {x ∈ F p ∩ G n : d x ∈ F (p+s)}` (`s : ℤ`; `s = -1` gives `F p ∩ G n`);
* `B r p n = Z_{r-1}^{p+1,n} + d Z_{r-1}^{p-r+1,n-1}`;
* `E r p n = Z_r^{p,n} ⧸ B r p n` — an `R`-module;
* `dr : E_r^{p,n} → E_r^{p+r,n+1}`, `[x] ↦ [d x]`.

## What is proved (no `sorry`, no new axiom)

* `B_le_Z` — the denominator lies in the numerator, so `E` is well formed;
* `dr_comp_dr` — `d_r ∘ d_r = 0`;
* `turn` — **the page-turning isomorphism** `E_{r+1}^{p,n} ≅ ker d_r ⧸ im d_r`,
  for every `r`, `p`, `n` (not only `r = 0`), stated against *any* submodule of
  `ker d_r` with the elementwise description of the incoming image;
* `toPagedSS` — the filtered complex as a `PagedSpectralSequence.PagedSS`, page
  `(r,p,q) ↦ E_r^{p, p+q}`, with `turn` discharging the structure's
  page-turning field against its own `incoming` submodule;
* `Z_zero`, `B_zero` — `E_0^{p,n} = (F p ∩ G n) ⧸ (F (p+1) ∩ G n)`, the
  associated graded, with `d_0` induced by `d`; hence by `turn` at `r = 0`,
  `E_1 = H(gr)`;
* `dr_eq_zero_of_finiteLength` — for a filtration of length `ℓ`
  (`F p = C` for `p ≤ 0`, `F p = 0` for `p ≥ ℓ`), `d_r = 0` for every `r ≥ ℓ`;
* `collapses_of_finiteLength`, `page_stable_of_finiteLength` — hence the
  spectral sequence collapses at `E_ℓ`: `E_{r+1} ≅ E_r` for all `r ≥ ℓ`.

The last item is the shape of the corpus's length-filtration findings
(degeneration at `E_3`, `E_5`, `E_7` for `n = 2, 3, 4`): a length bound
gives an *upper* bound on the collapse page. It does not say the collapse
happens earlier, and in particular says nothing in favour of `E_2`.

## What is NOT proved here

* **Convergence**: `E_∞^{p,n} ≅ F^p H^n ⧸ F^{p+1} H^n`, i.e. that the stable
  page is the associated graded of the cohomology. The pages are built and
  turn correctly; identifying the limit with `gr H(C)` is not done.
* No statement about the Gröbner/length filtration of the corpus is made: this
  file supplies the machinery such a statement would be an instance of. The
  filtration of that complex is not constructed here.
* Unbounded or non-exhaustive filtrations (no `lim`/`colim` arguments).

-- Ref: [leitner2026] quantum-observable-universe/eightfold-way
-/

namespace FilteredComplexSpectralSequence

open SpectralSequence PagedSpectralSequence

universe u v

/-- A filtered, graded cochain complex of `R`-modules, packaged inside one
    ambient module `C`. Not a class: there is no canonical instance. -/
structure FilteredComplex (R : Type u) [CommRing R] (C : Type v) [AddCommGroup C]
    [Module R C] where
  /-- The differential. -/
  d : C →ₗ[R] C
  /-- `d ∘ d = 0`. -/
  d_d : ∀ x, d (d x) = 0
  /-- Cohomological degree `n` part. -/
  G : ℤ → Submodule R C
  /-- `d` raises degree by one. -/
  d_G : ∀ n x, x ∈ G n → d x ∈ G (n + 1)
  /-- The (decreasing) filtration. -/
  F : ℤ → Submodule R C
  /-- `F` is decreasing. -/
  F_anti : ∀ p p', p ≤ p' → F p' ≤ F p
  /-- `d` preserves the filtration. -/
  d_F : ∀ p x, x ∈ F p → d x ∈ F p

variable {R : Type u} [CommRing R] {C : Type v} [AddCommGroup C] [Module R C]

namespace FilteredComplex

variable (K : FilteredComplex R C)

/-- `Z s p n = {x ∈ F p ∩ G n : d x ∈ F (p+s)}`. -/
def Z (s p n : ℤ) : Submodule R C :=
  K.F p ⊓ K.G n ⊓ (K.F (p + s)).comap K.d

theorem mem_Z {s p n : ℤ} {x : C} :
    x ∈ K.Z s p n ↔ x ∈ K.F p ∧ x ∈ K.G n ∧ K.d x ∈ K.F (p + s) := by
  simp [Z, and_assoc]

theorem memF {a b : ℤ} {x : C} (h : a ≤ b) (hx : x ∈ K.F b) : x ∈ K.F a :=
  K.F_anti a b h hx

theorem memG {a b : ℤ} {x : C} (h : a = b) (hx : x ∈ K.G a) : x ∈ K.G b := h ▸ hx

/-- The denominator `B_r^{p,n} = Z_{r-1}^{p+1,n} + d Z_{r-1}^{p-r+1,n-1}`. -/
def B (r : ℕ) (p n : ℤ) : Submodule R C :=
  K.Z ((r : ℤ) - 1) (p + 1) n ⊔ (K.Z ((r : ℤ) - 1) (p - r + 1) (n - 1)).map K.d

theorem B_le_Z (r : ℕ) (p n : ℤ) : K.B r p n ≤ K.Z r p n := by
  intro x hx
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hx
  obtain ⟨y, hy, rfl⟩ := Submodule.mem_map.1 hb
  have ha' := K.mem_Z.1 ha
  have hy' := K.mem_Z.1 hy
  refine add_mem (K.mem_Z.2 ⟨K.memF (by omega) ha'.1, ha'.2.1,
    K.memF (by omega) ha'.2.2⟩) (K.mem_Z.2 ⟨K.memF (by omega) hy'.2.2,
    K.memG (by omega) (K.d_G _ _ hy'.2.1), ?_⟩)
  rw [K.d_d]; exact zero_mem _

/-- The denominator as a submodule of the numerator. -/
def den (r : ℕ) (p n : ℤ) : Submodule R (K.Z r p n) :=
  (K.B r p n).comap (K.Z r p n).subtype

/-- **The page** `E_r^{p,n} = Z_r^{p,n} ⧸ B_r^{p,n}`, an `R`-module. -/
abbrev E (r : ℕ) (p n : ℤ) : Type v := ↥(K.Z r p n) ⧸ K.den r p n

theorem dZ_mem (r : ℕ) (p n m : ℤ) (hm : m = n + 1) (x : C) (hx : x ∈ K.Z r p n) :
    K.d x ∈ K.Z r (p + r) m := by
  have h := K.mem_Z.1 hx
  refine K.mem_Z.2 ⟨h.2.2, K.memG hm.symm (K.d_G _ _ h.2.1), ?_⟩
  rw [K.d_d]; exact zero_mem _

/-- `d` restricted to numerators. -/
def dZ (r : ℕ) (p n m : ℤ) (hm : m = n + 1) : K.Z r p n →ₗ[R] K.Z r (p + r) m :=
  LinearMap.codRestrict _ (K.d ∘ₗ (K.Z r p n).subtype)
    (fun x => K.dZ_mem r p n m hm x.1 x.2)

theorem dZ_den (r : ℕ) (p n m : ℤ) (hm : m = n + 1) :
    K.den r p n ≤ (K.den r (p + r) m).comap (K.dZ r p n m hm) := by
  intro x hx
  change K.d x.1 ∈ K.B r (p + r) m
  obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 (show x.1 ∈ K.B r p n from hx)
  obtain ⟨y, hy, rfl⟩ := Submodule.mem_map.1 hb
  have ha' := K.mem_Z.1 ha
  refine Submodule.mem_sup_right (Submodule.mem_map.2 ⟨a, ?_, ?_⟩)
  · exact K.mem_Z.2 ⟨K.memF (by omega) ha'.1, K.memG (by omega) ha'.2.1,
      K.memF (by omega) ha'.2.2⟩
  · rw [← hab, map_add, K.d_d, add_zero]

/-- **The differential** `d_r : E_r^{p,n} → E_r^{p+r,m}` (`m = n+1`), `[x] ↦ [d x]`. -/
def dr (r : ℕ) (p n m : ℤ) (hm : m = n + 1) : K.E r p n →ₗ[R] K.E r (p + r) m :=
  Submodule.mapQ _ _ (K.dZ r p n m hm) (K.dZ_den r p n m hm)

@[simp] theorem dr_mk (r : ℕ) (p n m : ℤ) (hm : m = n + 1) (x : C) (hx : x ∈ K.Z r p n) :
    K.dr r p n m hm (Submodule.Quotient.mk ⟨x, hx⟩) =
      Submodule.Quotient.mk ⟨K.d x, K.dZ_mem r p n m hm x hx⟩ := rfl

/-- **`d_r ∘ d_r = 0`.** -/
theorem dr_comp_dr (r : ℕ) (p n m k : ℤ) (hm : m = n + 1) (hk : k = m + 1) :
    (K.dr r (p + r) m k hk).comp (K.dr r p n m hm) = 0 := by
  apply Submodule.linearMap_qext
  ext ⟨x, hx⟩
  simp only [LinearMap.comp_apply, Submodule.mkQ_apply, dr_mk, LinearMap.zero_apply]
  rw [Submodule.Quotient.mk_eq_zero]
  change K.d (K.d x) ∈ K.B r (p + r + r) k
  rw [K.d_d]; exact zero_mem _

/-! ### Page-turning -/

theorem Z_succ_le (r : ℕ) (p n : ℤ) : K.Z ((r + 1 : ℕ) : ℤ) p n ≤ K.Z r p n := by
  intro x hx
  have h := K.mem_Z.1 hx
  exact K.mem_Z.2 ⟨h.1, h.2.1, K.memF (by omega) h.2.2⟩

theorem succ_mem_ker (r : ℕ) (p n m : ℤ) (hm : m = n + 1)
    (x : K.Z ((r + 1 : ℕ) : ℤ) p n) :
    ((K.den r p n).mkQ ∘ₗ Submodule.inclusion (K.Z_succ_le r p n)) x ∈
      LinearMap.ker (K.dr r p n m hm) := by
  obtain ⟨x, hx⟩ := x
  rw [LinearMap.mem_ker]
  change Submodule.Quotient.mk _ = 0
  rw [Submodule.Quotient.mk_eq_zero]
  change K.d x ∈ K.B r (p + r) m
  have h := K.mem_Z.1 hx
  refine Submodule.mem_sup_left (K.mem_Z.2 ⟨K.memF (by omega) h.2.2,
    K.memG hm.symm (K.d_G _ _ h.2.1), ?_⟩)
  rw [K.d_d]; exact zero_mem _

/-- The comparison map `Z_{r+1}^{p,n} → ker d_r ⧸ I`, `x ↦ [[x]]`. -/
def turnMap (r : ℕ) (p n m : ℤ) (hm : m = n + 1)
    (I : Submodule R (LinearMap.ker (K.dr r p n m hm))) :
    K.Z ((r + 1 : ℕ) : ℤ) p n →ₗ[R] (LinearMap.ker (K.dr r p n m hm)) ⧸ I :=
  I.mkQ ∘ₗ LinearMap.codRestrict _
    ((K.den r p n).mkQ ∘ₗ Submodule.inclusion (K.Z_succ_le r p n))
    (K.succ_mem_ker r p n m hm)

/-- Elementwise description of the image of the incoming `d_r` inside `ker d_r`:
    `[x] ∈ I ↔ ∃ w ∈ Z_r^{p-r,n-1}, d w - x ∈ B_r^{p,n}`. -/
def IsIncoming (r : ℕ) (p n m : ℤ) (hm : m = n + 1)
    (I : Submodule R (LinearMap.ker (K.dr r p n m hm))) : Prop :=
  ∀ (x : C) (hx : x ∈ K.Z r p n)
    (hk : (Submodule.Quotient.mk ⟨x, hx⟩ : K.E r p n) ∈ LinearMap.ker (K.dr r p n m hm)),
    (⟨_, hk⟩ : LinearMap.ker (K.dr r p n m hm)) ∈ I ↔
      ∃ w ∈ K.Z r (p - r) (n - 1), K.d w - x ∈ K.B r p n

theorem turnMap_surjective (r : ℕ) (p n m : ℤ) (hm : m = n + 1)
    (I : Submodule R (LinearMap.ker (K.dr r p n m hm))) :
    Function.Surjective (K.turnMap r p n m hm I) := by
  intro y
  obtain ⟨⟨e, he⟩, rfl⟩ := Submodule.Quotient.mk_surjective I y
  obtain ⟨⟨x, hx⟩, rfl⟩ := Submodule.Quotient.mk_surjective _ e
  have h0 : K.d x ∈ K.B r (p + r) m := by
    have := LinearMap.mem_ker.1 he
    rw [dr_mk, Submodule.Quotient.mk_eq_zero] at this
    exact this
  obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 h0
  obtain ⟨z, hz, rfl⟩ := Submodule.mem_map.1 hb
  have hx' := K.mem_Z.1 hx
  have ha' := K.mem_Z.1 ha
  have hz' := K.mem_Z.1 hz
  have hdxz : K.d (x - z) = a := by
    rw [map_sub, ← hab]; abel
  have hxz : x - z ∈ K.Z ((r + 1 : ℕ) : ℤ) p n := by
    refine K.mem_Z.2 ⟨sub_mem hx'.1 (K.memF (by omega) hz'.1),
      sub_mem hx'.2.1 (K.memG (by omega) hz'.2.1), ?_⟩
    rw [hdxz]; exact K.memF (by omega) ha'.1
  refine ⟨⟨x - z, hxz⟩, ?_⟩
  change I.mkQ _ = I.mkQ _
  congr 1
  apply Subtype.ext
  change (Submodule.Quotient.mk _ : K.E r p n) = Submodule.Quotient.mk _
  rw [Submodule.Quotient.eq]
  change x - z - x ∈ K.B r p n
  rw [show x - z - x = -z by abel]
  refine neg_mem (Submodule.mem_sup_left (K.mem_Z.2 ⟨K.memF (by omega) hz'.1,
    K.memG (by omega) hz'.2.1, K.memF (by omega) hz'.2.2⟩))

theorem ker_turnMap (r : ℕ) (p n m : ℤ) (hm : m = n + 1)
    (I : Submodule R (LinearMap.ker (K.dr r p n m hm)))
    (hI : K.IsIncoming r p n m hm I) :
    LinearMap.ker (K.turnMap r p n m hm I) = K.den (r + 1) p n := by
  ext ⟨x, hx⟩
  rw [LinearMap.mem_ker]
  change (Submodule.Quotient.mk _ : _ ⧸ I) = 0 ↔ x ∈ K.B (r + 1) p n
  rw [Submodule.Quotient.mk_eq_zero]
  refine (hI x (K.Z_succ_le r p n hx) (K.succ_mem_ker r p n m hm ⟨x, hx⟩)).trans ?_
  have hx' := K.mem_Z.1 hx
  constructor
  · rintro ⟨w, hw, hwx⟩
    obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 hwx
    obtain ⟨c, hc, rfl⟩ := Submodule.mem_map.1 hb
    have hw' := K.mem_Z.1 hw
    have ha' := K.mem_Z.1 ha
    have hc' := K.mem_Z.1 hc
    have hxe : x = -a + K.d (w - c) := by
      rw [map_sub, ← sub_eq_iff_eq_add'.2 hab.symm]; abel
    have hda : K.d a = -K.d x := by
      rw [← sub_eq_iff_eq_add.2 hab.symm, map_sub, map_sub, K.d_d, K.d_d]; abel
    rw [hxe]
    refine add_mem (Submodule.mem_sup_left (K.mem_Z.2 ⟨neg_mem ha'.1, neg_mem ha'.2.1, ?_⟩))
      (Submodule.mem_sup_right (Submodule.mem_map.2 ⟨w - c, K.mem_Z.2
        ⟨sub_mem (K.memF (by omega) hw'.1) (K.memF (by omega) hc'.1),
          sub_mem hw'.2.1 (K.memG (by omega) hc'.2.1), ?_⟩, rfl⟩))
    · rw [map_neg, hda, neg_neg]; exact K.memF (by omega) hx'.2.2
    · rw [map_sub]
      exact sub_mem (K.memF (by omega) hw'.2.2) (K.memF (by omega) hc'.2.2)
  · intro h
    obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 h
    obtain ⟨w, hw, rfl⟩ := Submodule.mem_map.1 hb
    have hw' := K.mem_Z.1 hw
    have ha' := K.mem_Z.1 ha
    refine ⟨w, K.mem_Z.2 ⟨K.memF (by omega) hw'.1, K.memG (by omega) hw'.2.1,
      K.memF (by omega) hw'.2.2⟩, ?_⟩
    rw [← hab, show K.d w - (a + K.d w) = -a by abel]
    exact neg_mem (Submodule.mem_sup_left (K.mem_Z.2 ⟨ha'.1, ha'.2.1,
      K.memF (by omega) ha'.2.2⟩))

/-- **Page-turning**: `E_{r+1}^{p,n} ≅ ker d_r ⧸ im d_r`, for every `r`,
    against any submodule `I ≤ ker d_r` whose elements are exactly the
    classes hit by the incoming `d_r : E_r^{p-r,n-1} → E_r^{p,n}`. -/
noncomputable def turn (r : ℕ) (p n m : ℤ) (hm : m = n + 1)
    (I : Submodule R (LinearMap.ker (K.dr r p n m hm)))
    (hI : K.IsIncoming r p n m hm I) :
    K.E (r + 1) p n ≃ₗ[R] (LinearMap.ker (K.dr r p n m hm)) ⧸ I :=
  (Submodule.quotEquivOfEq _ _ (K.ker_turnMap r p n m hm I hI).symm).trans
    (LinearMap.quotKerEquivOfSurjective _ (K.turnMap_surjective r p n m hm I))

/-! ### `E_0` is the associated graded -/

theorem Z_zero (p n : ℤ) : K.Z ((0 : ℕ) : ℤ) p n = K.F p ⊓ K.G n := by
  ext x
  rw [K.mem_Z, Submodule.mem_inf]
  exact ⟨fun h => ⟨h.1, h.2.1⟩,
    fun h => ⟨h.1, h.2, K.memF (by omega) (K.d_F _ _ h.1)⟩⟩

theorem B_zero (p n : ℤ) : K.B 0 p n = K.F (p + 1) ⊓ K.G n := by
  apply le_antisymm
  · intro x hx
    obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hx
    obtain ⟨y, hy, rfl⟩ := Submodule.mem_map.1 hb
    have ha' := K.mem_Z.1 ha
    have hy' := K.mem_Z.1 hy
    exact Submodule.mem_inf.2 ⟨add_mem ha'.1 (K.d_F _ _ (K.memF (by omega) hy'.1)),
      add_mem ha'.2.1 (K.memG (by omega) (K.d_G _ _ hy'.2.1))⟩
  · intro x hx
    have h := Submodule.mem_inf.1 hx
    exact Submodule.mem_sup_left (K.mem_Z.2 ⟨h.1, h.2, K.memF (by omega) (K.d_F _ _ h.1)⟩)

/-! ### The `PagedSS` instance -/

/-- The page family: cell `(r,p,q)` is `E_r^{p, p+q}`. -/
abbrev page (c : CellIndex) : Type v := K.E c.r c.p (c.p + c.q)

/-- The differential on cells. -/
def pagedD (c : CellIndex) : K.page c →ₗ[R] K.page (CellIndex.next c) :=
  K.dr c.r c.p (c.p + c.q) (c.p + c.r + (c.q - c.r + 1)) (by ring)

theorem reindex_mk {c₁ c₂ : CellIndex} (h : c₁ = c₂) (x : C)
    (hx : x ∈ K.Z c₁.r c₁.p (c₁.p + c₁.q)) :
    reindex (R := R) (page := K.page) h (Submodule.Quotient.mk ⟨x, hx⟩) =
      Submodule.Quotient.mk ⟨x, by subst h; exact hx⟩ := by
  subst h; rfl

theorem dZ_prev_mem (c : CellIndex) (w : C)
    (hw : w ∈ K.Z (CellIndex.prev c).r (CellIndex.prev c).p
      ((CellIndex.prev c).p + (CellIndex.prev c).q)) :
    K.d w ∈ K.Z c.r c.p (c.p + c.q) := by
  have h := K.mem_Z.1 hw
  refine K.mem_Z.2 ⟨K.memF (by simp [CellIndex.prev]) h.2.2,
    K.memG (by simp [CellIndex.prev]; ring) (K.d_G _ _ h.2.1), ?_⟩
  rw [K.d_d]; exact zero_mem _

/-- The incoming differential, transported back to cell `c`, on a representative. -/
theorem reindex_pagedD_mk (c : CellIndex) (w : C)
    (hw : w ∈ K.Z (CellIndex.prev c).r (CellIndex.prev c).p
      ((CellIndex.prev c).p + (CellIndex.prev c).q)) :
    reindex (R := R) (page := K.page) (next_prev c)
        (K.pagedD (CellIndex.prev c) (Submodule.Quotient.mk ⟨w, hw⟩)) =
      (Submodule.Quotient.mk ⟨K.d w, K.dZ_prev_mem c w hw⟩ : K.page c) :=
  K.reindex_mk (next_prev c) (K.d w) _

theorem isIncoming_incoming (c : CellIndex) :
    K.IsIncoming c.r c.p (c.p + c.q) (c.p + c.r + (c.q - c.r + 1)) (by ring)
      (incoming K.pagedD c) := by
  intro x hx hk
  change (⟨_, hk⟩ : LinearMap.ker (K.pagedD c)).1 ∈ LinearMap.range _ ↔ _
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨⟨w, hw⟩, rfl⟩ := Submodule.Quotient.mk_surjective _ y
    have hy2 := (K.reindex_pagedD_mk c w hw).symm.trans hy
    rw [Submodule.Quotient.eq] at hy2
    have hw' := K.mem_Z.1 hw
    exact ⟨w, K.mem_Z.2 ⟨hw'.1, K.memG (by simp [CellIndex.prev]; ring) hw'.2.1,
      hw'.2.2⟩, hy2⟩
  · rintro ⟨w, hw, hwx⟩
    have hw' := K.mem_Z.1 hw
    have hw2 : w ∈ K.Z (CellIndex.prev c).r (CellIndex.prev c).p
        ((CellIndex.prev c).p + (CellIndex.prev c).q) :=
      K.mem_Z.2 ⟨hw'.1, K.memG (by simp [CellIndex.prev]; ring) hw'.2.1, hw'.2.2⟩
    refine ⟨Submodule.Quotient.mk ⟨w, hw2⟩, ?_⟩
    refine (K.reindex_pagedD_mk c w hw2).trans ?_
    rw [Submodule.Quotient.eq]
    exact hwx

/-- **The first non-trivial `PagedSS`**: the spectral sequence of a filtered
    complex. Every field is discharged by the constructions above; nothing is
    a `PUnit` model, and the instance exists for every `FilteredComplex`. -/
noncomputable def toPagedSS : PagedSS R K.page where
  d := K.pagedD
  d_comp_d c := K.dr_comp_dr c.r c.p (c.p + c.q) (c.p + c.r + (c.q - c.r + 1)) _ (by ring)
    (by simp only [CellIndex.next]; ring)
  turn c := K.turn c.r c.p (c.p + c.q) _ (by ring) (incoming K.pagedD c)
    (K.isIncoming_incoming c)

/-! ### Degeneration of a finite filtration -/

/-- A filtration of length `ℓ`: `F p = C` for `p ≤ 0`, `F p = 0` for `p ≥ ℓ`. -/
structure FiniteLength (ℓ : ℕ) : Prop where
  top : ∀ p : ℤ, p ≤ 0 → K.F p = ⊤
  bot : ∀ p : ℤ, (ℓ : ℤ) ≤ p → K.F p = ⊥

/-- **`d_r = 0` for `r ≥ ℓ`** on a filtration of length `ℓ`. -/
theorem dr_eq_zero_of_finiteLength {ℓ : ℕ} (hK : K.FiniteLength ℓ) {r : ℕ} (hr : ℓ ≤ r)
    (p n m : ℤ) (hm : m = n + 1) : K.dr r p n m hm = 0 := by
  apply Submodule.linearMap_qext
  ext ⟨x, hx⟩
  simp only [LinearMap.comp_apply, Submodule.mkQ_apply, dr_mk, LinearMap.zero_apply]
  rw [Submodule.Quotient.mk_eq_zero]
  change K.d x ∈ K.B r (p + r) m
  have h := K.mem_Z.1 hx
  by_cases hp : (ℓ : ℤ) ≤ p + r
  · have h0 : K.d x = 0 := by
      have := h.2.2
      rw [hK.bot _ hp, Submodule.mem_bot] at this
      exact this
    rw [h0]; exact zero_mem _
  · refine Submodule.mem_sup_right (Submodule.mem_map.2 ⟨x, K.mem_Z.2 ⟨?_,
      K.memG (by omega) h.2.1, K.memF (by omega) h.2.2⟩, rfl⟩)
    rw [hK.top _ (by omega)]; exact Submodule.mem_top

/-- **Collapse at `E_ℓ`** for a filtration of length `ℓ`, in the sense of
    `PagedSpectralSequence.Collapses` (every `d_r`, `r ≥ ℓ`, is the zero map). -/
theorem collapses_of_finiteLength {ℓ : ℕ} (hK : K.FiniteLength ℓ) :
    Collapses K.toPagedSS ℓ := fun _ hc =>
  K.dr_eq_zero_of_finiteLength hK hc _ _ _ _

/-- Hence `E_{r+1} ≅ E_r` at every cell of every page `r ≥ ℓ`. -/
theorem page_stable_of_finiteLength {ℓ : ℕ} (hK : K.FiniteLength ℓ) (c : CellIndex)
    (hc : ℓ ≤ c.r) :
    Nonempty (K.E (c.r + 1) c.p (c.p + c.q) ≃ₗ[R] K.E c.r c.p (c.p + c.q)) :=
  page_stabilises_of_collapse K.toPagedSS ℓ (K.collapses_of_finiteLength hK) c hc

end FilteredComplex

end FilteredComplexSpectralSequence
