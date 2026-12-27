import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Which sector of the atom word carries the surface, Coulomb and shell terms (bean qou-sfbd)

`prop:mass-categorical-descent` proves that every trace readout of an element depends on it only
through its central part, and that the trace of the atom word is
`tr_z(W_atom) = (∏_k (z + d_k)) · P_p ^ Z · P_n ^ N`.
So a binding term that is not in the commutator sector must be in this product. This file asks
which factor carries which term, for readouts that turn products into sums (energy is additive,
choice N18 of the paper).

1. `AdditiveReadout.atom`: an additive readout of the atom trace is
   `∑_k f(z + d_k) + Z • f(P_p) + N • f(P_n)`. The nucleon factors are linear in `Z` and `N`.
   Every term that is not linear comes from the bond letters, through how many bonds of each label
   the nucleus has.
2. `AdditiveReadout.atom_of_kinds`: if the label of a bond is fixed by the kinds of its two
   nucleons (pp, nn or pn), the bond sum is `n_pp • ℓ_pp + n_nn • ℓ_nn + n_pn • ℓ_pn`.
   Bond data that treat like nucleons alike join all pairs of a kind or none (bean qou-v0yw,
   `graph_all_or_none`), so they give `n_pp ∈ {0, C(Z,2)}`, `n_nn ∈ {0, C(N,2)}`, `n_pn ∈ {0, Z N}`. The readout is then an
   integer quadratic in `(Z, N)` (`IntQuadratic`, `symmetric_atom_quadratic`).
3. No surface term: an integer quadratic differs from another by `s · A^{2/3}` on all nuclei only
   if `s = 0` (`no_surface`, tested on `Z = N = 4 m³`, where `A^{2/3} = 4 m²`).
4. No Coulomb term: likewise for `κ · Z (Z - 1) / A^{1/3}` (`no_coulomb`).
5. No shell term: an integer quadratic has a constant second difference in `N`
   (`IntQuadratic.second_difference`). A filled-level sum `∑_{i<N} ω e_i` has second difference
   `ω (e_{N+1} - e_N)` (`filled_second_difference`). So a shell term enters only through a level
   scheme with a scale `ω`, never through the symmetric atom word (`no_shell`).
6. Where the surface term does live: bonds of a neighbour graph. The `n × n × n` cube with
   nearest-neighbour bonds has `3 n³ - 3 n²` bonds (`cube_bonds`), that is `3A - 3A^{2/3}`.
   Such a graph treats like nucleons differently, so it needs positions, which no postulate on
   hand gives (bean qou-v0yw).

Everything is over commutative (semi)rings, with no division. No measured value appears.
-/

namespace QOU.Nuclear.AtomWordAdditiveReadout

open Finset

/-! ## 1. Additive readouts of the atom trace -/

/-- A readout that turns products into sums, as an additive energy must. -/
structure AdditiveReadout {R M : Type*} [CommMonoid R] [AddCommMonoid M] (f : R → M) : Prop where
  /-- the empty product reads zero -/
  one : f 1 = 0
  /-- products read as sums -/
  mul : ∀ a b, f (a * b) = f a + f b

section Readout

variable {R M : Type*} [AddCommMonoid M]

theorem AdditiveReadout.pow [CommMonoid R] {f : R → M} (hf : AdditiveReadout f) (x : R)
    (n : ℕ) : f (x ^ n) = n • f x := by
  induction n with
  | zero => simp [hf.one]
  | succ n ih => rw [pow_succ, hf.mul, ih, succ_nsmul]

theorem AdditiveReadout.prod [CommMonoid R] {f : R → M} (hf : AdditiveReadout f) {ι : Type*}
    [DecidableEq ι] (s : Finset ι) (g : ι → R) : f (∏ i ∈ s, g i) = ∑ i ∈ s, f (g i) := by
  induction s using Finset.induction_on with
  | empty => simp [hf.one]
  | insert i s hi ih => rw [prod_insert hi, sum_insert hi, hf.mul, ih]

/-- An additive readout of the atom trace: bond letters plus a part linear in `Z` and `N`. -/
theorem AdditiveReadout.atom [CommSemiring R] {f : R → M} (hf : AdditiveReadout f) {ι : Type*}
    [DecidableEq ι] (K : Finset ι) (z : R) (d : ι → R) (Pp Pn : R) (Z N : ℕ) :
    f ((∏ k ∈ K, (z + d k)) * Pp ^ Z * Pn ^ N)
      = ∑ k ∈ K, f (z + d k) + Z • f Pp + N • f Pn := by
  rw [hf.mul, hf.mul, hf.prod, hf.pow, hf.pow]

/-- The three kinds of bond. -/
inductive Kind
  | pp
  | nn
  | pn
  deriving DecidableEq

/-- If the label of a bond depends only on its kind, the bond sum counts bonds of each kind. -/
theorem AdditiveReadout.atom_of_kinds [CommSemiring R] {f : R → M} (hf : AdditiveReadout f)
    {ι : Type*} [DecidableEq ι] (K : Finset ι) (κ : ι → Kind) (D : Kind → R) (z Pp Pn : R)
    (Z N : ℕ) :
    f ((∏ k ∈ K, (z + D (κ k))) * Pp ^ Z * Pn ^ N)
      = (K.filter (fun k => κ k = Kind.pp)).card • f (z + D Kind.pp)
        + (K.filter (fun k => κ k = Kind.nn)).card • f (z + D Kind.nn)
        + (K.filter (fun k => κ k = Kind.pn)).card • f (z + D Kind.pn)
        + Z • f Pp + N • f Pn := by
  rw [hf.atom K z (fun k => D (κ k))]
  have hsplit : ∀ k ∈ K, f (z + D (κ k)) =
      (if κ k = Kind.pp then f (z + D Kind.pp) else 0)
      + (if κ k = Kind.nn then f (z + D Kind.nn) else 0)
      + (if κ k = Kind.pn then f (z + D Kind.pn) else 0) := by
    intro k _
    cases κ k <;> simp
  rw [sum_congr rfl hsplit, sum_add_distrib, sum_add_distrib, sum_ite, sum_ite, sum_ite]
  simp [sum_const]

end Readout

/-! ## 2. Symmetric bond data give an integer quadratic -/

/-- An integer quadratic in `(Z, N)`, written in the basis `1, Z, N, C(Z,2), Z N, C(N,2)`. -/
def IntQuadratic {E : Type*} [CommRing E] (F : ℕ → ℕ → E) : Prop :=
  ∃ a b c d e g : E, ∀ Z N : ℕ,
    F Z N = a + b * Z + c * N + d * (Z.choose 2 : ℕ) + e * (Z * N : ℕ) + g * (N.choose 2 : ℕ)

/-- With bond counts as symmetric data allow (`0` or all pairs of a kind), the readout of the
atom trace is an integer quadratic. -/
theorem symmetric_atom_quadratic {E : Type*} [CommRing E] (ℓp ℓn ℓpp ℓnn ℓpn : E)
    (εpp εnn εpn : ℕ) :
    IntQuadratic (fun Z N => (εpp * Z.choose 2 : ℕ) • ℓpp + (εnn * N.choose 2 : ℕ) • ℓnn
        + (εpn * (Z * N) : ℕ) • ℓpn + Z • ℓp + N • ℓn) := by
  refine ⟨0, ℓp, ℓn, εpp * ℓpp, εpn * ℓpn, εnn * ℓnn, fun Z N => ?_⟩
  simp only [nsmul_eq_mul]
  push_cast
  ring

theorem IntQuadratic.sub {E : Type*} [CommRing E] {F G : ℕ → ℕ → E} (hF : IntQuadratic F)
    (hG : IntQuadratic G) : IntQuadratic (fun Z N => F Z N - G Z N) := by
  obtain ⟨a, b, c, d, e, g, hF⟩ := hF
  obtain ⟨a', b', c', d', e', g', hG⟩ := hG
  exact ⟨a - a', b - b', c - c', d - d', e - e', g - g', fun Z N => by simp only [hF, hG]; ring⟩

theorem two_mul_choose_two {E : Type*} [CommRing E] (t : ℕ) :
    2 * ((t.choose 2 : ℕ) : E) = (t : E) * t - t := by
  have h : 2 * t.choose 2 + t = t * t := by
    rw [Nat.choose_two_right]
    have := Nat.div_two_mul_two_of_even (Nat.even_mul_pred_self t)
    rcases t with _ | t
    · simp
    · simp only [Nat.add_sub_cancel] at this ⊢
      nlinarith [this]
  have hc : ((2 * t.choose 2 + t : ℕ) : E) = ((t * t : ℕ) : E) := by rw [h]
  push_cast at hc
  linear_combination hc

/-- On the diagonal `Z = N = t`, twice an integer quadratic is a quadratic polynomial in `t`. -/
theorem IntQuadratic.diag {E : Type*} [CommRing E] {F : ℕ → ℕ → E} (hF : IntQuadratic F) :
    ∃ a b c : E, ∀ t : ℕ, 2 * F t t = a + b * t + c * t ^ 2 := by
  obtain ⟨a, b, c, d, e, g, hF⟩ := hF
  refine ⟨2 * a, 2 * b + 2 * c - d - g, d + 2 * e + g, fun t => ?_⟩
  rw [hF]
  have h := two_mul_choose_two (E := E) t
  push_cast
  linear_combination (d + g) * h

/-! ## 3. No surface term -/

/-- A quadratic in `t` that equals `s · (4 m²)` at `t = 4 m³`, for `m = 1, …, 4`, forces
`10320 s = 0`. -/
theorem quadratic_ne_two_thirds {E : Type*} [CommRing E] (a b c s : E)
    (h : ∀ m : ℕ, a + b * ((4 * m ^ 3 : ℕ) : E) + c * ((4 * m ^ 3 : ℕ) : E) ^ 2
      = s * (4 * (m : E) ^ 2)) : 10320 * s = 0 := by
  have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
  push_cast at h1 h2 h3 h4
  linear_combination 2812 * h1 - 4329 * h2 + 1764 * h3 - 247 * h4

/-- **No surface term.** Two integer quadratics cannot differ by `s · A^{2/3}`: on the nuclei
`Z = N = 4 m³` (`A = 8 m³`, `A^{2/3} = 4 m²`) this forces `20640 s = 0`. -/
theorem no_surface {E : Type*} [CommRing E] {F G : ℕ → ℕ → E} (hF : IntQuadratic F)
    (hG : IntQuadratic G) (s : E)
    (h : ∀ m : ℕ, F (4 * m ^ 3) (4 * m ^ 3) = G (4 * m ^ 3) (4 * m ^ 3) + s * (4 * (m : E) ^ 2)) :
    10320 * (2 * s) = 0 := by
  obtain ⟨a, b, c, hd⟩ := (hF.sub hG).diag
  refine quadratic_ne_two_thirds a b c (2 * s) (fun m => ?_)
  rw [← hd, h m]
  ring

/-- Over a domain of characteristic zero the surface coefficient is zero. -/
theorem no_surface_eq_zero {E : Type*} [CommRing E] [IsDomain E] [CharZero E]
    {F G : ℕ → ℕ → E} (hF : IntQuadratic F) (hG : IntQuadratic G) (s : E)
    (h : ∀ m : ℕ, F (4 * m ^ 3) (4 * m ^ 3) = G (4 * m ^ 3) (4 * m ^ 3) + s * (4 * (m : E) ^ 2)) :
    s = 0 := by
  have h0 := no_surface hF hG s h
  have h2 : (20640 : E) ≠ 0 := by exact_mod_cast (by norm_num : (20640 : ℕ) ≠ 0)
  have : (20640 : E) * s = 0 := by linear_combination h0
  exact (mul_eq_zero.mp this).resolve_left h2

/-! ## 4. No Coulomb term -/

/-- A quadratic in `t` equal to `κ · 2 m² (4 m³ - 1)` at `t = 4 m³`, `m = 1, …, 4`, forces
`325224 κ = 0`. At `Z = N = 4 m³`, `Z (Z - 1) / A^{1/3} = 2 m² (4 m³ - 1)`. -/
theorem quadratic_ne_coulomb {E : Type*} [CommRing E] (a b c κ : E)
    (h : ∀ m : ℕ, a + b * ((4 * m ^ 3 : ℕ) : E) + c * ((4 * m ^ 3 : ℕ) : E) ^ 2
      = κ * (2 * (m : E) ^ 2 * (4 * (m : E) ^ 3 - 1))) : 325224 * κ = 0 := by
  have h1 := h 1; have h2 := h 2; have h3 := h 3; have h4 := h 4
  push_cast at h1 h2 h3 h4
  linear_combination -2812 * h1 + 4329 * h2 - 1764 * h3 + 247 * h4

/-- **No Coulomb term.** Two integer quadratics cannot differ by `κ · Z (Z - 1) / A^{1/3}`. -/
theorem no_coulomb {E : Type*} [CommRing E] {F G : ℕ → ℕ → E} (hF : IntQuadratic F)
    (hG : IntQuadratic G) (κ : E)
    (h : ∀ m : ℕ, F (4 * m ^ 3) (4 * m ^ 3)
      = G (4 * m ^ 3) (4 * m ^ 3) + κ * (2 * (m : E) ^ 2 * (4 * (m : E) ^ 3 - 1))) :
    325224 * (2 * κ) = 0 := by
  obtain ⟨a, b, c, hd⟩ := (hF.sub hG).diag
  refine quadratic_ne_coulomb a b c (2 * κ) (fun m => ?_)
  rw [← hd, h m]
  ring

/-! ## 5. No shell term -/

theorem choose_two_second_difference (N : ℕ) :
    ((N + 2).choose 2 : ℤ) - 2 * ((N + 1).choose 2 : ℤ) + (N.choose 2 : ℤ) = 1 := by
  have h1 : (N + 2).choose 2 = (N + 1).choose 2 + (N + 1) := by
    rw [Nat.choose_succ_succ, Nat.choose_one_right, add_comm]
  have h2 : (N + 1).choose 2 = N.choose 2 + N := by
    rw [Nat.choose_succ_succ, Nat.choose_one_right, add_comm]
  rw [h1, h2]
  push_cast
  ring

/-- An integer quadratic has a second difference in `N` that does not depend on `N`. -/
theorem IntQuadratic.second_difference {E : Type*} [CommRing E] {F : ℕ → ℕ → E}
    (hF : IntQuadratic F) : ∃ g : E, ∀ Z N : ℕ,
      F Z (N + 2) - 2 * F Z (N + 1) + F Z N = g := by
  obtain ⟨a, b, c, d, e, g, hF⟩ := hF
  refine ⟨g, fun Z N => ?_⟩
  have h := congrArg (Int.cast : ℤ → E) (choose_two_second_difference N)
  push_cast at h
  rw [hF, hF, hF]
  push_cast
  linear_combination g * h

/-- The second difference of a filled-level sum `∑_{i<N} ω e_i` is `ω (e_{N+1} - e_N)`. -/
theorem filled_second_difference {E : Type*} [CommRing E] (ω : E) (e : ℕ → E) (N : ℕ) :
    ∑ i ∈ range (N + 2), ω * e i - 2 * ∑ i ∈ range (N + 1), ω * e i + ∑ i ∈ range N, ω * e i
      = ω * (e (N + 1) - e N) := by
  simp only [sum_range_succ]
  ring

/-- **No shell term.** If a filled-level sum differs from an integer quadratic readout by an
integer quadratic, then `ω` times every gap equals `ω` times every other gap. A shell closure,
a gap that differs from the gap inside a shell, is therefore seen only through `ω`. -/
theorem no_shell {E : Type*} [CommRing E] {F G : ℕ → ℕ → E} (hF : IntQuadratic F)
    (hG : IntQuadratic G) (ω : E) (e : ℕ → E)
    (h : ∀ Z N : ℕ, F Z N = G Z N + ∑ i ∈ range N, ω * e i) (N N' : ℕ) :
    ω * (e (N + 1) - e N) = ω * (e (N' + 1) - e N') := by
  obtain ⟨g, hg⟩ := (hF.sub hG).second_difference
  have hS : ∀ M : ℕ, ω * (e (M + 1) - e M) = g := by
    intro M
    rw [← filled_second_difference, ← hg 0 M]
    simp only [h]
    ring
  rw [hS, hS]

/-! ## 6. The surface term of a neighbour graph -/

/-- Sites of the `n × n × n` cube. -/
def cube (n : ℕ) : Finset (ℕ × ℕ × ℕ) := range n ×ˢ range n ×ˢ range n

/-- Nearest-neighbour bonds of the cube, recorded by their lower site, one set per axis. -/
def cubeBonds (n : ℕ) : Finset (ℕ × ℕ × ℕ) × Finset (ℕ × ℕ × ℕ) × Finset (ℕ × ℕ × ℕ) :=
  ((cube n).filter (fun p => p.1 + 1 < n), (cube n).filter (fun p => p.2.1 + 1 < n),
    (cube n).filter (fun p => p.2.2 + 1 < n))

theorem range_filter_succ_lt (n : ℕ) : (range n).filter (fun x => x + 1 < n) = range (n - 1) := by
  ext x
  simp only [mem_filter, mem_range]
  omega

/-- The cube has `3 n² (n - 1)` bonds: `3 A` in the bulk less `3 A^{2/3}` at the surface. -/
theorem cube_bonds (n : ℕ) :
    (cubeBonds n).1.card + (cubeBonds n).2.1.card + (cubeBonds n).2.2.card + 3 * n ^ 2
      = 3 * n ^ 3 := by
  have hx : (cubeBonds n).1 = ((range n).filter (fun x => x + 1 < n)) ×ˢ (range n ×ˢ range n) := by
    ext p; simp only [cubeBonds, cube, mem_filter, mem_product, mem_range]; omega
  have hy : (cubeBonds n).2.1 =
      range n ×ˢ (((range n).filter (fun x => x + 1 < n)) ×ˢ range n) := by
    ext p; simp only [cubeBonds, cube, mem_filter, mem_product, mem_range]; omega
  have hz : (cubeBonds n).2.2 =
      range n ×ˢ (range n ×ˢ ((range n).filter (fun x => x + 1 < n))) := by
    ext p; simp only [cubeBonds, cube, mem_filter, mem_product, mem_range]; omega
  rw [hx, hy, hz]
  simp only [card_product, range_filter_succ_lt, card_range]
  rcases n with _ | n
  · simp
  · simp only [Nat.add_sub_cancel]
    ring

end QOU.Nuclear.AtomWordAdditiveReadout
