import MathlibExt.GroupRingLinkModel

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Link observables given by words: reduction of `LocalModel` to one link

Let `M` be a monoid, for example the words in the generators of an algebra `A` and their adjoints.
A functional on `A` gives a function `χ : M → R` on words. The observables of the lattice are the
elements of the monoid ring of `E → M`, one word on each link `e : E`. The functional is the product
of `χ` over the links (`expect`). If `χ` is the Haar functional of a quantum group evaluated on words
in its matrix entries, this is the expectation in the tensor product of the link algebras: every
observable there is the image of such an element, and `expect` depends only on the image.

`LocalModel.words` shows that `LocalModel` needs only facts about one link:

* `χ 1 = 1` and `v (χ m) ≤ 1`;
* `χ m = 0` unless the degree `d m` in `ℤ/p` is `0`.

The size of an element is again the sum of the absolute values of its coefficients.
-/

namespace PeelingAreaBound

open Finset

namespace WordLink

variable {R K E M : Type*} [CommRing R] [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable [Monoid M] [DecidableEq E] [DecidableEq (E → M)] {p : ℕ}

/-- The sum of the absolute values of the coefficients. -/
def size (v : AbsoluteValue R K) (f : MonoidAlgebra R (E → M)) : K := f.coeff.sum fun _ a => v a

theorem size_nonneg (v : AbsoluteValue R K) (f : MonoidAlgebra R (E → M)) : 0 ≤ size v f :=
  sum_nonneg fun _ _ => v.nonneg _

theorem size_zero (v : AbsoluteValue R K) : size v (0 : MonoidAlgebra R (E → M)) = 0 := by
  simp [size]

theorem size_single (v : AbsoluteValue R K) (g : E → M) (a : R) :
    size v (MonoidAlgebra.single g a) = v a := Finsupp.sum_single_index v.map_zero

theorem size_add (v : AbsoluteValue R K) (f g : MonoidAlgebra R (E → M)) :
    size v (f + g) ≤ size v f + size v g := by
  have h1 : ∀ h : MonoidAlgebra R (E → M), h.coeff.support ⊆ f.coeff.support ∪ g.coeff.support →
      size v h = ∑ a ∈ f.coeff.support ∪ g.coeff.support, v (h.coeff a) := fun h hh =>
    sum_subset hh fun a _ ha => by
      rw [Finsupp.notMem_support_iff.1 ha]; exact v.map_zero
  rw [h1 _ (by rw [MonoidAlgebra.coeff_add]; exact Finsupp.support_add), h1 f subset_union_left, h1 g subset_union_right,
    ← sum_add_distrib]
  exact sum_le_sum fun a _ => v.add_le _ _

theorem size_sum (v : AbsoluteValue R K) {ι : Type*} (s : Finset ι)
    (f : ι → MonoidAlgebra R (E → M)) : size v (∑ i ∈ s, f i) ≤ ∑ i ∈ s, size v (f i) :=
  le_sum_of_subadditive (size v) (size_zero v).le (size_add v) s f

theorem size_mul (v : AbsoluteValue R K) (f g : MonoidAlgebra R (E → M)) :
    size v (f * g) ≤ size v f * size v g := by
  rw [MonoidAlgebra.mul_def, Finsupp.sum]
  refine (size_sum v _ _).trans ?_
  rw [size, Finsupp.sum, sum_mul]
  refine sum_le_sum fun a _ => ?_
  rw [Finsupp.sum]
  refine (size_sum v _ _).trans ?_
  rw [size, Finsupp.sum, mul_sum]
  exact sum_le_sum fun b _ => by rw [size_single, v.map_mul]

/-- The value of a configuration of words: the product of `χ` over the links `Y₀`. -/
def prodVal (Y₀ : Finset E) (χ : M → R) (g : E → M) : R := ∏ e ∈ Y₀, χ (g e)

/-- The product functional. -/
def expect (Y₀ : Finset E) (χ : M → R) : MonoidAlgebra R (E → M) →+ R where
  toFun f := f.coeff.sum fun g a => a * prodVal Y₀ χ g
  map_zero' := Finsupp.sum_zero_index
  map_add' _ _ := Finsupp.sum_add_index' (fun _ => zero_mul _) fun _ _ _ => add_mul _ _ _

theorem expect_apply (Y₀ : Finset E) (χ : M → R) (f : MonoidAlgebra R (E → M)) :
    expect Y₀ χ f = f.coeff.sum fun g a => a * prodVal Y₀ χ g := rfl

theorem expect_single (Y₀ : Finset E) (χ : M → R) (g : E → M) (a : R) :
    expect Y₀ χ (MonoidAlgebra.single g a) = a * prodVal Y₀ χ g := by
  rw [expect_apply]
  exact Finsupp.sum_single_index (zero_mul _)

theorem prodVal_le (v : AbsoluteValue R K) (Y₀ : Finset E) {χ : M → R} (hχ : ∀ m, v (χ m) ≤ 1)
    (g : E → M) (a : R) : v (a * prodVal Y₀ χ g) ≤ v a := by
  have h : ∀ s : Finset E, v (a * ∏ e ∈ s, χ (g e)) ≤ v a := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert e s he ih =>
      rw [prod_insert he, mul_left_comm, v.map_mul]
      calc _ ≤ 1 * v a := mul_le_mul (hχ _) ih (v.nonneg _) zero_le_one
        _ = _ := one_mul _
  exact h Y₀

theorem expect_le (v : AbsoluteValue R K) (Y₀ : Finset E) {χ : M → R} (hχ : ∀ m, v (χ m) ≤ 1)
    (f : MonoidAlgebra R (E → M)) : v (expect Y₀ χ f) ≤ size v f := by
  rw [expect_apply, Finsupp.sum]
  exact (v.sum_le _ _).trans (sum_le_sum fun g _ => prodVal_le v Y₀ hχ g _)

/-- The observables on the links `Y`. -/
def obs (R : Type*) [CommRing R] (M : Type*) [Monoid M] (Y : Finset E) :
    Submonoid (MonoidAlgebra R (E → M)) where
  carrier := {f | ∀ g, f.coeff g ≠ 0 → ∀ e ∉ Y, g e = 1}
  one_mem' g hg e _ := by
    by_contra h
    refine hg ?_
    rw [MonoidAlgebra.one_def]
    exact Finsupp.single_eq_of_ne fun h1 => h (by simp [h1])
  mul_mem' {f f'} hf hf' g hg e he := by
    rw [MonoidAlgebra.mul_def, Finsupp.sum, MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply] at hg
    obtain ⟨a, ha, h1⟩ := exists_ne_zero_of_sum_ne_zero hg
    rw [Finsupp.sum, MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply] at h1
    obtain ⟨b, hb, h2⟩ := exists_ne_zero_of_sum_ne_zero h1
    have h3 : g = a * b := by
      by_contra hn
      exact h2 (Finsupp.single_eq_of_ne hn)
    rw [h3, Pi.mul_apply, hf a (Finsupp.mem_support_iff.1 ha) e he,
      hf' b (Finsupp.mem_support_iff.1 hb) e he, one_mul]

theorem mem_obs {Y : Finset E} {f : MonoidAlgebra R (E → M)} :
    f ∈ obs R M Y ↔ ∀ g, f.coeff g ≠ 0 → ∀ e ∉ Y, g e = 1 := Iff.rfl

theorem obs_mono {Y Y' : Finset E} (h : Y ⊆ Y') : obs R M Y ≤ obs R M Y' :=
  fun _ hf g hg e he => hf g hg e fun h' => he (h h')

theorem obs_sum {Y : Finset E} {ι : Type*} {s : Finset ι} {f : ι → MonoidAlgebra R (E → M)}
    (h : ∀ i ∈ s, f i ∈ obs R M Y) : ∑ i ∈ s, f i ∈ obs R M Y := by
  intro g hg
  rw [MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply] at hg
  obtain ⟨i, hi, h1⟩ := exists_ne_zero_of_sum_ne_zero hg
  exact h i hi g h1

theorem obs_smul {Y : Finset E} (c : R) {f : MonoidAlgebra R (E → M)} (h : f ∈ obs R M Y) :
    c • f ∈ obs R M Y := fun g hg => h g fun h0 => hg (by
  rw [MonoidAlgebra.coeff_smul, Finsupp.smul_apply, h0, smul_zero])

/-- Observables on disjoint sets of links commute. -/
theorem obs_comm {Y Y' : Finset E} (h : Disjoint Y Y') (f : MonoidAlgebra R (E → M))
    (hf : f ∈ obs R M Y) (f' : MonoidAlgebra R (E → M)) (hf' : f' ∈ obs R M Y') :
    Commute f f' := by
  rw [Commute, SemiconjBy, MonoidAlgebra.mul_def, MonoidAlgebra.mul_def, Finsupp.sum_comm]
  refine Finsupp.sum_congr fun b hb => Finsupp.sum_congr fun a ha => ?_
  have hab : a * b = b * a := by
    funext e
    rw [Pi.mul_apply, Pi.mul_apply]
    by_cases he : e ∈ Y
    · rw [hf' b (Finsupp.mem_support_iff.1 hb) e (disjoint_left.1 h he), mul_one, one_mul]
    · rw [hf a (Finsupp.mem_support_iff.1 ha) e he, mul_one, one_mul]
  rw [hab, mul_comm (f.coeff a)]

/-- Observables on disjoint sets of links are independent. -/
theorem obs_indep (Y₀ : Finset E) {χ : M → R} (hχ1 : χ 1 = 1) {Y Y' : Finset E}
    (h : Disjoint Y Y') (f : MonoidAlgebra R (E → M)) (hf : f ∈ obs R M Y)
    (f' : MonoidAlgebra R (E → M)) (hf' : f' ∈ obs R M Y') :
    expect Y₀ χ (f * f') = expect Y₀ χ f * expect Y₀ χ f' := by
  rw [MonoidAlgebra.mul_def, Finsupp.sum, map_sum, expect_apply, expect_apply, Finsupp.sum,
    sum_mul]
  refine sum_congr rfl fun a ha => ?_
  rw [Finsupp.sum, map_sum, Finsupp.sum, mul_sum]
  refine sum_congr rfl fun b hb => ?_
  have hval : prodVal Y₀ χ (a * b) = prodVal Y₀ χ a * prodVal Y₀ χ b := by
    rw [prodVal, prodVal, prodVal, ← prod_mul_distrib]
    refine prod_congr rfl fun e _ => ?_
    rw [Pi.mul_apply]
    by_cases he : e ∈ Y
    · rw [hf' b (Finsupp.mem_support_iff.1 hb) e (disjoint_left.1 h he), mul_one, hχ1, mul_one]
    · rw [hf a (Finsupp.mem_support_iff.1 ha) e he, one_mul, hχ1, one_mul]
  rw [expect_single, hval]
  ring

/-! ### Degrees -/

/-- The degree of `g` on the links `Y₀` paired with `c`. -/
def deg (Y₀ : Finset E) (d : M →* Multiplicative (ZMod p)) (c : E → ZMod p) (g : E → M) :
    ZMod p :=
  ∑ e ∈ Y₀, (d (g e)).toAdd * c e

/-- Multiply the coefficient of `g` by `ψ (deg g)`. -/
noncomputable def twist (Y₀ : Finset E) (ψ : AddChar (ZMod p) R)
    (d : M →* Multiplicative (ZMod p)) (c : E → ZMod p) :
    MonoidAlgebra R (E → M) →+* MonoidAlgebra R (E → M) :=
  (MonoidAlgebra.lift R (MonoidAlgebra R (E → M)) (E → M)
    { toFun := fun g => MonoidAlgebra.single g (ψ (deg Y₀ d c g))
      map_one' := by simp [deg, MonoidAlgebra.one_def]
      map_mul' := fun g h => by
        rw [MonoidAlgebra.single_mul_single, ← AddChar.map_add_eq_mul]
        congr 2
        simp [deg, add_mul, sum_add_distrib] }).toRingHom

theorem twist_eq (Y₀ : Finset E) (ψ : AddChar (ZMod p) R) (d : M →* Multiplicative (ZMod p))
    (c : E → ZMod p) (f : MonoidAlgebra R (E → M)) :
    twist Y₀ ψ d c f = f.coeff.sum fun a b => b • MonoidAlgebra.single a (ψ (deg Y₀ d c a)) :=
  MonoidAlgebra.lift_apply _ _

theorem twist_apply (Y₀ : Finset E) (ψ : AddChar (ZMod p) R) (d : M →* Multiplicative (ZMod p))
    (c : E → ZMod p) (f : MonoidAlgebra R (E → M)) (g : E → M) :
    (twist Y₀ ψ d c f).coeff g = f.coeff g * ψ (deg Y₀ d c g) := by
  rw [twist_eq, Finsupp.sum, MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply]
  have h2 : ∀ a ∈ f.coeff.support, (f.coeff a • MonoidAlgebra.single a (ψ (deg Y₀ d c a)) :
      MonoidAlgebra R (E → M)).coeff g = if a = g then f.coeff g * ψ (deg Y₀ d c g) else 0 := by
    intro a _
    rw [MonoidAlgebra.smul_single]
    split_ifs with hag
    · subst hag; exact Finsupp.single_eq_same
    · exact Finsupp.single_eq_of_ne (Ne.symm hag)
  rw [sum_congr rfl h2, sum_ite_eq']
  split_ifs with hg
  · rfl
  · rw [Finsupp.notMem_support_iff.1 hg, zero_mul]

/-- The functional is invariant if `χ` vanishes off degree `0`. -/
theorem expect_twist (Y₀ : Finset E) (ψ : AddChar (ZMod p) R) (d : M →* Multiplicative (ZMod p))
    {χ : M → R} (hd : ∀ m, χ m ≠ 0 → d m = 1) (c : E → ZMod p) (f : MonoidAlgebra R (E → M)) :
    expect Y₀ χ (twist Y₀ ψ d c f) = expect Y₀ χ f := by
  rw [twist_eq, Finsupp.sum, map_sum, expect_apply, Finsupp.sum]
  refine sum_congr rfl fun a _ => ?_
  rw [MonoidAlgebra.smul_single, expect_single, smul_eq_mul]
  by_cases hv : prodVal Y₀ χ a = 0
  · rw [hv, mul_zero, mul_zero]
  · have : deg Y₀ d c a = 0 := by
      refine sum_eq_zero fun e he => ?_
      have : χ (a e) ≠ 0 := fun h => hv (prod_eq_zero he h)
      rw [hd _ this]; simp
    rw [this, AddChar.map_zero_eq_one, mul_one]

/-- Every term of `f` has degree `B`. -/
def HasDeg (d : M →* Multiplicative (ZMod p)) (B : E →₀ ZMod p) (f : MonoidAlgebra R (E → M)) :
    Prop := ∀ g, f.coeff g ≠ 0 → ∀ e, (d (g e)).toAdd = B e

theorem HasDeg.sum {d : M →* Multiplicative (ZMod p)} {B : E →₀ ZMod p} {ι : Type*} {s : Finset ι}
    {f : ι → MonoidAlgebra R (E → M)} (h : ∀ i ∈ s, HasDeg d B (f i)) :
    HasDeg d B (∑ i ∈ s, f i) := by
  intro g hg
  rw [MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply] at hg
  obtain ⟨i, hi, h1⟩ := exists_ne_zero_of_sum_ne_zero hg
  exact h i hi g h1

theorem HasDeg.mul {d : M →* Multiplicative (ZMod p)} {B B' : E →₀ ZMod p}
    {f f' : MonoidAlgebra R (E → M)} (h : HasDeg d B f) (h' : HasDeg d B' f') :
    HasDeg d (B + B') (f * f') := by
  intro g hg e
  rw [MonoidAlgebra.mul_def, Finsupp.sum, MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply] at hg
  obtain ⟨a, ha, h1⟩ := exists_ne_zero_of_sum_ne_zero hg
  rw [Finsupp.sum, MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply] at h1
  obtain ⟨b, hb, h2⟩ := exists_ne_zero_of_sum_ne_zero h1
  have h3 : g = a * b := by
    by_contra hn
    exact h2 (Finsupp.single_eq_of_ne hn)
  rw [h3, Pi.mul_apply, map_mul, toAdd_mul, h a (Finsupp.mem_support_iff.1 ha),
    h' b (Finsupp.mem_support_iff.1 hb), Finsupp.add_apply]

theorem HasDeg.single {d : M →* Multiplicative (ZMod p)} {B : E →₀ ZMod p} {g : E → M} {a : R}
    (h : ∀ e, (d (g e)).toAdd = B e) : HasDeg d B (MonoidAlgebra.single g a) := by
  intro g' hg' e
  have : g' = g := by
    by_contra hn
    exact hg' (Finsupp.single_eq_of_ne hn)
  rw [this, h e]

/-- The elements whose terms have degree a multiple of `B`. -/
def multiples (R : Type*) [CommRing R] (d : M →* Multiplicative (ZMod p)) (B : E →₀ ZMod p) :
    Subring (MonoidAlgebra R (E → M)) where
  carrier := {f | ∀ g, f.coeff g ≠ 0 → ∃ n : ZMod p, ∀ e, (d (g e)).toAdd = n * B e}
  one_mem' g hg := by
    refine ⟨0, fun e => ?_⟩
    have : g = 1 := by
      by_contra hn
      rw [MonoidAlgebra.one_def] at hg
      exact hg (Finsupp.single_eq_of_ne hn)
    simp [this]
  mul_mem' {f f'} hf hf' g hg := by
    rw [MonoidAlgebra.mul_def, Finsupp.sum, MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply] at hg
    obtain ⟨a, ha, h1⟩ := exists_ne_zero_of_sum_ne_zero hg
    rw [Finsupp.sum, MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply] at h1
    obtain ⟨b, hb, h2⟩ := exists_ne_zero_of_sum_ne_zero h1
    have h3 : g = a * b := by
      by_contra hn
      exact h2 (Finsupp.single_eq_of_ne hn)
    obtain ⟨n, hn⟩ := hf a (Finsupp.mem_support_iff.1 ha)
    obtain ⟨n', hn'⟩ := hf' b (Finsupp.mem_support_iff.1 hb)
    exact ⟨n + n', fun e => by rw [h3, Pi.mul_apply, map_mul, toAdd_mul, hn, hn', add_mul]⟩
  zero_mem' g hg := absurd rfl hg
  add_mem' {f f'} hf hf' g hg := by
    by_cases h : f.coeff g = 0
    · refine hf' g fun h' => hg ?_
      rw [MonoidAlgebra.coeff_add, Finsupp.add_apply, h, h', add_zero]
    · exact hf g h
  neg_mem' {f} hf g hg := hf g fun h => hg (by rw [MonoidAlgebra.coeff_neg, Finsupp.neg_apply, h, neg_zero])

theorem HasDeg.mem_multiples {d : M →* Multiplicative (ZMod p)} {B B' : E →₀ ZMod p}
    {f : MonoidAlgebra R (E → M)} (h : HasDeg d B' f) {n : ZMod p} (hn : ∀ e, B' e = n * B e) :
    f ∈ multiples R d B := fun g hg => ⟨n, fun e => by rw [h g hg e, hn e]⟩

theorem multiples_smul {d : M →* Multiplicative (ZMod p)} {B : E →₀ ZMod p} (c : R)
    {f : MonoidAlgebra R (E → M)} (h : f ∈ multiples R d B) : c • f ∈ multiples R d B :=
  fun g hg => h g fun h0 => hg (by rw [MonoidAlgebra.coeff_smul, Finsupp.smul_apply, h0, smul_zero])

theorem size_smul (v : AbsoluteValue R K) (c : R) (f : MonoidAlgebra R (E → M)) :
    size v (c • f) ≤ v c * size v f := by
  have h : c • f = MonoidAlgebra.single 1 c * f := by
    rw [← mul_one c, ← smul_eq_mul, ← MonoidAlgebra.smul_single, smul_mul_assoc,
      ← MonoidAlgebra.one_def, one_mul, smul_eq_mul, mul_one]
  rw [h, ← size_single v (1 : E → M) c]
  exact size_mul v _ _

variable [Fact p.Prime]

theorem deg_eq_pair {Y₀ : Finset E} (d : M →* Multiplicative (ZMod p)) (c : E → ZMod p)
    (g : E → M) (n : ZMod p) {B : E →₀ ZMod p} (hB : B.support ⊆ Y₀)
    (h : ∀ e, (d (g e)).toAdd = n * B e) : deg Y₀ d c g = n * pair c B := by
  rw [deg, pair, Finsupp.sum_of_support_subset _ hB _ (by simp), mul_sum]
  exact sum_congr rfl fun e _ => by rw [h e, mul_assoc]

end WordLink

open WordLink

variable {P R K E M : Type*} [DecidableEq P] [Fintype P] [CommRing R] [Nontrivial R] [CommRing K]
  [LinearOrder K] [IsStrictOrderedRing K] [Monoid M] [DecidableEq E] [DecidableEq (E → M)]
  {p : ℕ} [Fact p.Prime]

/-- **The lattice hypotheses follow from facts about one link.** -/
noncomputable def LocalModel.words (v : AbsoluteValue R K) (bd : P → E →₀ ZMod p)
    (C : E →₀ ZMod p) (site : P → Finset E) (siteW Y₀ : Finset E) (χ : M → R)
    (d : M →* Multiplicative (ZMod p)) (hχ1 : χ 1 = 1) (hχ : ∀ m, v (χ m) ≤ 1)
    (hχd : ∀ m, χ m ≠ 0 → d m = 1) (hbd : ∀ q, (bd q).support ⊆ Y₀) (hC : C.support ⊆ Y₀)
    (r : P → MonoidAlgebra R (E → M)) (W : MonoidAlgebra R (E → M)) {x D : K}
    (hr : ∀ q, r q ∈ obs R M (site q)) (hrx : ∀ q, size v (r q) ≤ x) (hW : W ∈ obs R M siteW)
    (hWD : size v W ≤ D) (hp : (p : R) ≠ 0) {ψ : AddChar (ZMod p) R} (hψ : ψ 1 ≠ 1)
    (hrd : ∀ q, r q ∈ multiples R d (bd q)) (hWd : HasDeg d C W) :
    LocalModel v bd C (expect Y₀ χ) site siteW r W x D where
  F := obs R M
  F_mono := obs_mono
  comm h f hf g hg := obs_comm h f hf g hg
  indep h f hf g hg := obs_indep Y₀ hχ1 h f hf g hg
  I_one := by rw [MonoidAlgebra.one_def, expect_single]; simp [prodVal, hχ1]
  N := size v
  N_nonneg := size_nonneg v
  N_one := by
    have : IsDomain K := inferInstance
    rw [MonoidAlgebra.one_def, size_single, v.map_one]
  N_mul := size_mul v
  I_le := expect_le v Y₀ hχ
  r_mem := hr
  r_le := hrx
  W_mem := hW
  W_le := hWD
  τ := twist Y₀ ψ d
  I_τ := expect_twist Y₀ ψ d hχd
  τ_r c q hc := by
    refine MonoidAlgebra.ext (Finsupp.ext fun g => ?_)
    rw [twist_apply]
    by_cases hg : (r q).coeff g = 0
    · rw [hg, zero_mul]
    · obtain ⟨n, hn⟩ := hrd q g hg
      rw [deg_eq_pair d c g n (hbd q) hn, hc, mul_zero, AddChar.map_zero_eq_one, mul_one]
  τ_W c hc := by
    refine MonoidAlgebra.ext (Finsupp.ext fun g => ?_)
    rw [MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply]
    simp only [twist_apply]
    rw [← mul_sum]
    by_cases hg : W.coeff g = 0
    · rw [hg, zero_mul]; rfl
    · have h1 : ∀ j : ZMod p, deg Y₀ d (fun e => j * c e) g = j * pair c C := fun j => by
        rw [deg_eq_pair d _ g 1 hC fun e => by rw [hWd g hg e, one_mul], one_mul,
          CentreModel.pair_mul]
      simp only [h1]
      rw [GroupRingLink.sum_char v hψ hc, mul_zero]; rfl
  p_ne := hp

end PeelingAreaBound
