import MathlibExt.NoncommutingAreaBound
import Mathlib.Algebra.Group.AddChar
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Tactic.Abel

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Link observables in a group ring: an instance of `LocalModel` that does not commute

Let `G` be a group, abelian or not. The group ring `R[G]` is the function algebra of a quantum
group, the dual of `G`: each `g : G` is a one-dimensional representation, and the Haar functional is
the coefficient of `1`. Put one copy on each link `e : E`. The observables are the group ring of
`E → G`, and those on a set `Y` of links are supported on the `g` with `g e = 1` off `Y`.

`LocalModel.groupRing` checks every hypothesis of `LocalModel`. The size is the sum of the absolute
values of the coefficients. The `ℤ/p` symmetry comes from a homomorphism `d : G → ℤ/p` and a
character `ψ` of `ℤ/p` with `ψ 1 ≠ 1`. The weight at a cell `q` is any element on the links of `q`
whose terms have degree a multiple of the boundary of `q`, and `W` is any element of degree `C`.

`not_commute`: two terms commute only if their values at every link do. So for nonabelian `G` the
weights of two cells that share a link need not commute, and `noncommuting_area_bound` applies
where `CentreModel.centre_area_bound` does not.
-/

namespace PeelingAreaBound

open Finset

namespace GroupRingLink

variable {R K E G : Type*} [CommRing R] [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable [Group G] [DecidableEq E] [DecidableEq (E → G)] {p : ℕ}

/-- The sum of the absolute values of the coefficients. -/
def size (v : AbsoluteValue R K) (f : MonoidAlgebra R (E → G)) : K := f.coeff.sum fun _ a => v a

theorem size_nonneg (v : AbsoluteValue R K) (f : MonoidAlgebra R (E → G)) : 0 ≤ size v f :=
  sum_nonneg fun _ _ => v.nonneg _

theorem size_single (v : AbsoluteValue R K) (g : E → G) (a : R) :
    size v (MonoidAlgebra.single g a) = v a := Finsupp.sum_single_index v.map_zero

theorem size_add (v : AbsoluteValue R K) (f g : MonoidAlgebra R (E → G)) :
    size v (f + g) ≤ size v f + size v g := by
  have h1 : ∀ h : MonoidAlgebra R (E → G), h.coeff.support ⊆ f.coeff.support ∪ g.coeff.support →
      size v h = ∑ a ∈ f.coeff.support ∪ g.coeff.support, v (h.coeff a) := fun h hh =>
    sum_subset hh fun a _ ha => by
      rw [Finsupp.notMem_support_iff.1 ha]; exact v.map_zero
  rw [h1 _ (by rw [MonoidAlgebra.coeff_add]; exact Finsupp.support_add), h1 f subset_union_left, h1 g subset_union_right,
    ← sum_add_distrib]
  exact sum_le_sum fun a _ => v.add_le _ _

theorem size_sum (v : AbsoluteValue R K) {ι : Type*} (s : Finset ι)
    (f : ι → MonoidAlgebra R (E → G)) : size v (∑ i ∈ s, f i) ≤ ∑ i ∈ s, size v (f i) :=
  le_sum_of_subadditive (size v) (by simp [size]) (size_add v) s f

theorem size_mul (v : AbsoluteValue R K) (f g : MonoidAlgebra R (E → G)) :
    size v (f * g) ≤ size v f * size v g := by
  rw [MonoidAlgebra.mul_def, Finsupp.sum]
  refine (size_sum v _ _).trans ?_
  rw [size, Finsupp.sum, sum_mul]
  refine sum_le_sum fun a _ => ?_
  rw [Finsupp.sum]
  refine (size_sum v _ _).trans ?_
  rw [size, Finsupp.sum, mul_sum]
  exact sum_le_sum fun b _ => by rw [size_single, v.map_mul]

/-- The Haar functional: the coefficient of `1`. -/
def haar : MonoidAlgebra R (E → G) →+ R where
  toFun f := f.coeff 1
  map_zero' := rfl
  map_add' _ _ := rfl

theorem haar_apply (f : MonoidAlgebra R (E → G)) : haar f = f.coeff 1 := rfl

theorem haar_le (v : AbsoluteValue R K) (f : MonoidAlgebra R (E → G)) :
    v (haar f) ≤ size v f := by
  rw [haar_apply]
  by_cases h : (1 : E → G) ∈ f.coeff.support
  · exact single_le_sum (f := fun g => v (f.coeff g)) (fun _ _ => v.nonneg _) h
  · rw [Finsupp.notMem_support_iff.1 h, v.map_zero]; exact size_nonneg v f

theorem haar_mul (f g : MonoidAlgebra R (E → G)) :
    haar (f * g) = ∑ a ∈ f.coeff.support, ∑ b ∈ g.coeff.support, haar (MonoidAlgebra.single (a * b)
      (f.coeff a * g.coeff b)) := by
  rw [MonoidAlgebra.mul_def, Finsupp.sum, map_sum]
  exact sum_congr rfl fun a _ => by rw [Finsupp.sum, map_sum]

/-- The observables on the links `Y`. -/
def obs (R : Type*) [CommRing R] (G : Type*) [Group G] (Y : Finset E) :
    Submonoid (MonoidAlgebra R (E → G)) where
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

theorem mem_obs {Y : Finset E} {f : MonoidAlgebra R (E → G)} :
    f ∈ obs R G Y ↔ ∀ g, f.coeff g ≠ 0 → ∀ e ∉ Y, g e = 1 := Iff.rfl

theorem obs_mono {Y Y' : Finset E} (h : Y ⊆ Y') : obs R G Y ≤ obs R G Y' :=
  fun _ hf g hg e he => hf g hg e fun h' => he (h h')

/-- Observables on disjoint sets of links commute. -/
theorem obs_comm {Y Y' : Finset E} (h : Disjoint Y Y') (f : MonoidAlgebra R (E → G))
    (hf : f ∈ obs R G Y) (f' : MonoidAlgebra R (E → G)) (hf' : f' ∈ obs R G Y') :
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
theorem obs_indep {Y Y' : Finset E} (h : Disjoint Y Y') (f : MonoidAlgebra R (E → G))
    (hf : f ∈ obs R G Y) (f' : MonoidAlgebra R (E → G)) (hf' : f' ∈ obs R G Y') :
    haar (f * f') = haar f * haar f' := by
  rw [haar_mul]
  have key : ∀ a ∈ f.coeff.support, ∀ b ∈ f'.coeff.support, a * b = 1 → a = 1 ∧ b = 1 := by
    intro a ha b hb hab
    have ha' : a = 1 := by
      funext e
      by_cases he : e ∈ Y
      · have h1 := congrFun hab e
        rwa [Pi.mul_apply, hf' b (Finsupp.mem_support_iff.1 hb) e (disjoint_left.1 h he),
          mul_one] at h1
      · exact hf a (Finsupp.mem_support_iff.1 ha) e he
    exact ⟨ha', by rw [ha', one_mul] at hab; exact hab⟩
  rw [sum_eq_single 1]
  · rw [sum_eq_single 1]
    · rw [mul_one, haar_apply, haar_apply, haar_apply]; exact Finsupp.single_eq_same
    · intro b _ hb1
      rw [haar_apply, one_mul]
      exact Finsupp.single_eq_of_ne (Ne.symm hb1)
    · intro h1
      rw [Finsupp.notMem_support_iff.1 h1, mul_zero, MonoidAlgebra.single_zero,
        map_zero]
  · intro a ha ha1
    refine sum_eq_zero fun b hb => ?_
    rw [haar_apply]
    exact Finsupp.single_eq_of_ne fun h1 => ha1 (key a ha b hb h1.symm).1
  · intro h1
    refine sum_eq_zero fun b _ => ?_
    rw [Finsupp.notMem_support_iff.1 h1, zero_mul, MonoidAlgebra.single_zero,
      map_zero]

/-! ### The `ℤ/p` symmetry -/

/-- The degree of `g` on the links `Y₀` paired with `c`. -/
def deg (Y₀ : Finset E) (d : G →* Multiplicative (ZMod p)) (c : E → ZMod p) (g : E → G) :
    ZMod p :=
  ∑ e ∈ Y₀, (d (g e)).toAdd * c e

/-- Multiply the coefficient of `g` by `ψ (deg g)`. -/
noncomputable def twist (Y₀ : Finset E) (ψ : AddChar (ZMod p) R) (d : G →* Multiplicative (ZMod p))
    (c : E → ZMod p) : MonoidAlgebra R (E → G) →+* MonoidAlgebra R (E → G) :=
  (MonoidAlgebra.lift R (MonoidAlgebra R (E → G)) (E → G)
    { toFun := fun g => MonoidAlgebra.single g (ψ (deg Y₀ d c g))
      map_one' := by simp [deg, MonoidAlgebra.one_def]
      map_mul' := fun g h => by
        rw [MonoidAlgebra.single_mul_single, ← AddChar.map_add_eq_mul]
        congr 2
        simp [deg, add_mul, sum_add_distrib] }).toRingHom

theorem twist_apply (Y₀ : Finset E) (ψ : AddChar (ZMod p) R) (d : G →* Multiplicative (ZMod p))
    (c : E → ZMod p) (f : MonoidAlgebra R (E → G)) (g : E → G) :
    (twist Y₀ ψ d c f).coeff g = f.coeff g * ψ (deg Y₀ d c g) := by
  have h : twist Y₀ ψ d c f = f.coeff.sum fun a b => b • MonoidAlgebra.single a (ψ (deg Y₀ d c a)) :=
    MonoidAlgebra.lift_apply _ _
  rw [h, Finsupp.sum, MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply]
  have h2 : ∀ a ∈ f.coeff.support, (f.coeff a • MonoidAlgebra.single a (ψ (deg Y₀ d c a)) :
      MonoidAlgebra R (E → G)).coeff g = if a = g then f.coeff g * ψ (deg Y₀ d c g) else 0 := by
    intro a _
    rw [MonoidAlgebra.smul_single]
    split_ifs with hag
    · subst hag; exact Finsupp.single_eq_same
    · exact Finsupp.single_eq_of_ne (Ne.symm hag)
  rw [sum_congr rfl h2, sum_ite_eq']
  split_ifs with hg
  · rfl
  · rw [Finsupp.notMem_support_iff.1 hg, zero_mul]

variable [Fact p.Prime]

theorem deg_eq_pair {Y₀ : Finset E} (d : G →* Multiplicative (ZMod p)) (c : E → ZMod p) (g : E → G) (n : ZMod p)
    {B : E →₀ ZMod p} (hB : B.support ⊆ Y₀) (h : ∀ e, (d (g e)).toAdd = n * B e) : deg Y₀ d c g = n * pair c B := by
  rw [deg, pair, Finsupp.sum_of_support_subset _ hB _ (by simp), mul_sum]
  exact sum_congr rfl fun e _ => by rw [h e, mul_assoc]

/-- The values of a nontrivial character add up to zero. -/
theorem sum_char (v : AbsoluteValue R K) {ψ : AddChar (ZMod p) R} (hψ : ψ 1 ≠ 1) {a : ZMod p}
    (ha : a ≠ 0) : ∑ j : ZMod p, ψ (j * a) = 0 := by
  have h1 : ψ 1 * ∑ j : ZMod p, ψ (j * a) = ∑ j : ZMod p, ψ (j * a) := by
    rw [mul_sum]
    refine Fintype.sum_equiv (Equiv.addRight a⁻¹) _ _ fun j => ?_
    rw [Equiv.coe_addRight, add_mul, inv_mul_cancel₀ ha, add_comm, AddChar.map_add_eq_mul]
  have h2 := congrArg v (show (ψ 1 - 1) * ∑ j : ZMod p, ψ (j * a) = 0 by
    rw [sub_mul, h1, one_mul, sub_self])
  rw [v.map_mul, v.map_zero] at h2
  exact v.eq_zero.1 ((mul_eq_zero.1 h2).resolve_left (v.ne_zero (sub_ne_zero.2 hψ)))

/-- Terms commute only if their values at each link do. -/
theorem not_commute [Nontrivial R] {g h : E → G} {e : E} (hne : g e * h e ≠ h e * g e) :
    ¬ Commute (MonoidAlgebra.single g (1 : R)) (MonoidAlgebra.single h 1) := by
  intro hc
  rw [Commute, SemiconjBy, MonoidAlgebra.single_mul_single, MonoidAlgebra.single_mul_single,
    one_mul] at hc
  have := Finsupp.single_left_injective one_ne_zero (congrArg MonoidAlgebra.coeff hc)
  exact hne (congrFun this e)

end GroupRingLink

open GroupRingLink

variable {P R K E G : Type*} [DecidableEq P] [Fintype P] [CommRing R] [Nontrivial R] [CommRing K]
  [LinearOrder K] [IsStrictOrderedRing K] [Group G] [DecidableEq E] [DecidableEq (E → G)]
  {p : ℕ} [Fact p.Prime]

/-- **The group ring model**, for any group `G` with a homomorphism to `ℤ/p`. -/
noncomputable def LocalModel.groupRing (v : AbsoluteValue R K) (bd : P → E →₀ ZMod p)
    (C : E →₀ ZMod p) (site : P → Finset E) (siteW : Finset E)
    (r : P → MonoidAlgebra R (E → G)) (W : MonoidAlgebra R (E → G)) {x D : K}
    (hr : ∀ q, r q ∈ obs R G (site q)) (hrx : ∀ q, size v (r q) ≤ x) (hW : W ∈ obs R G siteW)
    (hWD : size v W ≤ D) (hp : (p : R) ≠ 0) {ψ : AddChar (ZMod p) R} (hψ : ψ 1 ≠ 1)
    (d : G →* Multiplicative (ZMod p))
    (hrd : ∀ q g, (r q).coeff g ≠ 0 → ∃ n : ZMod p, ∀ e, (d (g e)).toAdd = n * bd q e)
    (hWd : ∀ g, W.coeff g ≠ 0 → ∀ e, (d (g e)).toAdd = C e) :
    LocalModel v bd C haar site siteW r W x D where
  F := obs R G
  F_mono := obs_mono
  comm h f hf g hg := obs_comm h f hf g hg
  indep h f hf g hg := obs_indep h f hf g hg
  I_one := by rw [haar_apply, MonoidAlgebra.one_def]; exact Finsupp.single_eq_same
  N := size v
  N_nonneg := size_nonneg v
  N_one := by
    have : IsDomain K := inferInstance
    rw [MonoidAlgebra.one_def, size_single, v.map_one]
  N_mul := size_mul v
  I_le := haar_le v
  r_mem := hr
  r_le := hrx
  W_mem := hW
  W_le := hWD
  τ := twist (C.support ∪ univ.biUnion fun q => (bd q).support) ψ d
  I_τ c f := by
    rw [haar_apply, haar_apply, twist_apply]
    simp [deg]
  τ_r c q hc := by
    refine MonoidAlgebra.ext (Finsupp.ext fun g => ?_)
    rw [twist_apply]
    by_cases hg : (r q).coeff g = 0
    · rw [hg, zero_mul]
    · obtain ⟨n, hn⟩ := hrd q g hg
      rw [deg_eq_pair d c g n ((subset_biUnion_of_mem (fun q => (bd q).support)
        (mem_univ q)).trans subset_union_right) hn, hc, mul_zero, AddChar.map_zero_eq_one, mul_one]
  τ_W c hc := by
    refine MonoidAlgebra.ext (Finsupp.ext fun g => ?_)
    rw [MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply]
    simp only [twist_apply]
    rw [← mul_sum]
    by_cases hg : W.coeff g = 0
    · rw [hg, zero_mul]; rfl
    · have h1 : ∀ j : ZMod p, deg (C.support ∪ univ.biUnion fun q => (bd q).support) d (fun e => j * c e) g = j * pair c C := fun j => by
        rw [deg_eq_pair d _ g 1 subset_union_left fun e => by rw [hWd g hg e, one_mul], one_mul,
          CentreModel.pair_mul]
      simp only [h1]
      rw [sum_char v hψ hc, mul_zero]; rfl
  p_ne := hp

end PeelingAreaBound
