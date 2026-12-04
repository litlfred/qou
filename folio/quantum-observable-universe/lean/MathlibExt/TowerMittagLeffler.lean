import Mathlib.Algebra.Module.Submodule.Map
import Mathlib.RingTheory.Artinian.Module
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Mittag-Leffler towers: a dimension "energy" kills `lim¹`

This is the Navier–Stokes energy method transported to inverse towers, with no analysis.

In Navier–Stokes, a Galerkin truncation `u_N` lives in a finite-dimensional space and the
energy `‖u_N‖²` is non-increasing; a non-increasing quantity that is bounded below forces
the approximations to settle. On a tower `⋯ → N₂ → N₁ → N₀` of modules with transition maps
`q n : N (n+1) → N n`, the analogue of the energy at level `n` is the image
`img k n` of level `n + k` in level `n`. It only shrinks as `k` grows (`img_antitone`).
When each level is Artinian, in particular a finite-dimensional vector space over a field
or a finite abelian group, a shrinking chain must stop: that is the Mittag-Leffler
condition (`mittagLeffler_of_isArtinian`), and the dimension is the energy.

**Main theorem** (`shift_surjective_of_mittagLeffler`). Under Mittag-Leffler, the shift
map `a ↦ (a n − q n (a (n+1)))ₙ` is surjective, i.e. `lim¹` of the tower vanishes. The proof
is the classical one, written out with no derived functors:

1. Partial sums `psum c k n = c n + q c (n+1) + ⋯` (`k` terms). Two partial sums differ by
   an element of an image (`psum_sub_mem_img`).
2. Shifting by `b n = psum c (L n) n` moves `c` into the stable images `I n`.
3. On the stable images the transition maps are surjective, so the remainder is a shift by
   step-by-step lifting (the Galerkin "extend one level at a time" step).

**Corollary for the QOU tower.** `MathlibExt.QuantumModularTower` (PR #11394) shows that
once every finite level carries no cohomology, the only room left for a nontrivial
functional equation on the tower is `lim¹` of the invariants. If the invariants at every
level form a finite-dimensional `ℚ`-vector space, or a finite group, this file shows that
`lim¹` is zero, so there is no room at all. Any room must come from levels that are
infinite (over `ℚ`) or integral (over `ℤ`).

**The integral room is real** (`two_adic_not_shift`). On the tower `ℤ ←×2 ℤ ←×2 ⋯` the
sequence `c = (1, 0, 1, 0, …)` is not a shift: a solution would make `a 0` the 2-adic sum
`Σ 4ᵏ = −1/3`, which is not an integer. So `lim¹ ≠ 0` there (it is `ℤ₂/ℤ`). This is the
Navier–Stokes "blow-up alternative" in tower form: an integral tower can fail to settle,
and the failure is arithmetic (a `p`-adic number that is not rational-integral), not
analytic.

Sorry-free, generic, no analysis, no empirical input.
-/

namespace QOU.Infra.TowerML

section General

variable {R : Type*} [Ring R] {N : ℕ → Type*} [∀ n, AddCommGroup (N n)] [∀ n, Module R (N n)]
variable (q : ∀ n, N (n + 1) →ₗ[R] N n)

/-- `img k n`: the image of level `n + k` in level `n` (the tower's "energy" at level `n`
after `k` steps). Defined by recursion on `k`, so no index casts are needed. -/
def img : (k : ℕ) → (n : ℕ) → Submodule R (N n)
  | 0, _ => ⊤
  | k + 1, n => (img k (n + 1)).map (q n)

@[simp] theorem img_zero (n : ℕ) : img q 0 n = ⊤ := rfl

theorem img_succ (k n : ℕ) : img q (k + 1) n = (img q k (n + 1)).map (q n) := rfl

/-- The energy only goes down: one more step gives a smaller image. -/
theorem img_succ_le : ∀ (k n : ℕ), img q (k + 1) n ≤ img q k n
  | 0, _ => le_top
  | k + 1, n => by
    rw [img_succ q (k + 1) n, img_succ q k n]
    exact Submodule.map_mono (img_succ_le k (n + 1))

theorem img_antitone (n : ℕ) {k k' : ℕ} (h : k ≤ k') : img q k' n ≤ img q k n := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact (img_succ_le q _ n).trans ih

/-- The Mittag-Leffler condition: at every level, the images eventually stop shrinking. -/
def MittagLeffler : Prop := ∀ n, ∃ K, ∀ k, K ≤ k → img q k n = img q K n

/-- The `lim¹` shift map `(δa) n = a n − q n (a (n+1))`; its cokernel is `lim¹`. -/
def shift (a : ∀ n, N n) : ∀ n, N n := fun n => a n - q n (a (n + 1))

theorem shift_add (a b : ∀ n, N n) : shift q (a + b) = shift q a + shift q b := by
  funext n
  simp only [shift, Pi.add_apply, map_add]
  abel

/-- Partial sums `psum c k n = c n + q (c (n+1)) + ⋯`, with `k` terms. -/
def psum (c : ∀ n, N n) : (k : ℕ) → (n : ℕ) → N n
  | 0, _ => 0
  | k + 1, n => c n + q n (psum c k (n + 1))

theorem psum_succ (c : ∀ n, N n) (k n : ℕ) :
    psum q c (k + 1) n = c n + q n (psum q c k (n + 1)) := rfl

/-- Two partial sums differ by an element of an image. -/
theorem psum_sub_mem_img (c : ∀ n, N n) :
    ∀ (k j n : ℕ), psum q c (k + j) n - psum q c k n ∈ img q k n
  | 0, _, _ => Submodule.mem_top
  | k + 1, j, n => by
    have e : k + 1 + j = (k + j) + 1 := by omega
    rw [e, psum_succ, psum_succ, img_succ]
    have hmem := Submodule.mem_map_of_mem (f := q n) (psum_sub_mem_img c k j (n + 1))
    rw [map_sub] at hmem
    convert hmem using 1
    abel

/-- Step-by-step lifting: if the transition maps are surjective on a subtower `I`, every
`I`-valued sequence is a shift of an `I`-valued sequence. -/
theorem shift_surjective_of_lift (I : ∀ n, Submodule R (N n))
    (hlift : ∀ n, ∀ y ∈ I n, ∃ x ∈ I (n + 1), q n x = y)
    (c : ∀ n, N n) (hc : ∀ n, c n ∈ I n) : ∃ a, c = shift q a := by
  let step : ∀ n, I n → I (n + 1) := fun n y =>
    ⟨Classical.choose (hlift n (y.1 - c n) (Submodule.sub_mem _ y.2 (hc n))),
      (Classical.choose_spec (hlift n (y.1 - c n) (Submodule.sub_mem _ y.2 (hc n)))).1⟩
  let a' : ∀ n, I n := fun n => Nat.rec ⟨0, Submodule.zero_mem _⟩ (fun k y => step k y) n
  refine ⟨fun n => (a' n).1, ?_⟩
  funext n
  have hl : q n (a' (n + 1)).1 = (a' n).1 - c n :=
    (Classical.choose_spec (hlift n ((a' n).1 - c n) (Submodule.sub_mem _ (a' n).2 (hc n)))).2
  simp only [shift, hl]
  abel

/-- **Sandwich criterion.** If every image `img k n` contains a fixed submodule `J n` and the
quotient `N n ⧸ J n` is Artinian, the tower is Mittag-Leffler. Typical use: `J n` is the image
of a norm map, and the quotient is a finitely generated group killed by `|G|`, hence finite. -/
theorem mittagLeffler_of_sandwich (J : ∀ n, Submodule R (N n)) (hJ : ∀ k n, J n ≤ img q k n)
    [∀ n, IsArtinian R (N n ⧸ J n)] : MittagLeffler q := by
  intro n
  let f : ℕ →o (Submodule R (N n ⧸ J n))ᵒᵈ :=
    ⟨fun k => OrderDual.toDual ((img q k n).map (J n).mkQ),
      fun _ _ h => Submodule.map_mono (img_antitone q n h)⟩
  obtain ⟨K, hK⟩ := IsArtinian.monotone_stabilizes f
  refine ⟨K, fun k hk => ?_⟩
  have e : (img q K n).map (J n).mkQ = (img q k n).map (J n).mkQ := hK k hk
  have e' := congrArg (Submodule.comap (J n).mkQ) e
  rw [Submodule.comap_map_mkQ, Submodule.comap_map_mkQ, sup_eq_right.2 (hJ K n),
    sup_eq_right.2 (hJ k n)] at e'
  exact e'.symm

/-- Surjective transition maps: every image is everything. -/
theorem img_eq_top_of_surjective (hs : ∀ n, Function.Surjective (q n)) :
    ∀ k n, img q k n = ⊤
  | 0, _ => rfl
  | k + 1, n => by
    rw [img_succ, img_eq_top_of_surjective hs k (n + 1), Submodule.map_top,
      LinearMap.range_eq_top.2 (hs n)]

/-- A map of towers sends images into images. -/
theorem map_img_le {A : ℕ → Type*} [∀ n, AddCommGroup (A n)] [∀ n, Module R (A n)]
    (qA : ∀ n, A (n + 1) →ₗ[R] A n) (f : ∀ n, A n →ₗ[R] N n)
    (hf : ∀ n x, f n (qA n x) = q n (f (n + 1) x)) :
    ∀ k n, (img qA k n).map (f n) ≤ img q k n
  | 0, _ => le_top
  | k + 1, n => by
    rw [img_succ, img_succ]
    have hc : (f n).comp (qA n) = (q n).comp (f (n + 1)) := LinearMap.ext (hf n)
    rw [← Submodule.map_comp, hc, Submodule.map_comp]
    exact Submodule.map_mono (map_img_le qA f hf k (n + 1))

/-- **`lim¹` vanishes on a Mittag-Leffler tower.** Every sequence is a shift. -/
theorem shift_surjective_of_mittagLeffler (hML : MittagLeffler q) (c : ∀ n, N n) :
    ∃ a, c = shift q a := by
  choose K hK using hML
  -- A non-decreasing stabilisation index.
  let L : ℕ → ℕ := fun n => ∑ i ∈ Finset.range (n + 1), K i
  have hKL : ∀ n, K n ≤ L n := fun n =>
    Finset.single_le_sum (f := K) (fun _ _ => Nat.zero_le _) (Finset.self_mem_range_succ n)
  have hLL : ∀ n, L n ≤ L (n + 1) := fun n => by
    show ∑ i ∈ Finset.range (n + 1), K i ≤ ∑ i ∈ Finset.range (n + 1 + 1), K i
    rw [Finset.sum_range_succ _ (n + 1)]
    exact Nat.le_add_right _ _
  let I : ∀ n, Submodule R (N n) := fun n => img q (L n) n
  have hI : ∀ n k, L n ≤ k → img q k n = I n := fun n k hk => by
    show img q k n = img q (L n) n
    rw [hK n k ((hKL n).trans hk), hK n (L n) (hKL n)]
  -- On the stable images the transition maps are onto.
  have hlift : ∀ n, ∀ y ∈ I n, ∃ x ∈ I (n + 1), q n x = y := by
    intro n y hy
    rw [← hI n (L (n + 1) + 1) ((hLL n).trans (Nat.le_succ _)), img_succ] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact ⟨x, hx, rfl⟩
  -- Shift `c` into the stable images.
  let b : ∀ n, N n := fun n => psum q c (L n) n
  have hcb : ∀ n, c n - shift q b n ∈ I n := by
    intro n
    obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le ((hLL n).trans (Nat.le_succ (L (n + 1))))
    have hmem := psum_sub_mem_img q c (L n) j n
    rw [← hj, psum_succ] at hmem
    convert hmem using 1
    simp only [shift, b]
    abel
  obtain ⟨a', ha'⟩ := shift_surjective_of_lift q I hlift (fun n => c n - shift q b n) hcb
  refine ⟨b + a', ?_⟩
  rw [shift_add, ← ha']
  funext n
  simp

/-- **Artinian levels are Mittag-Leffler.** A shrinking chain of submodules of an Artinian
module stops. This covers finite-dimensional vector spaces over a field and finite abelian
groups: the dimension (or the order) is the energy that cannot decrease forever. -/
theorem mittagLeffler_of_isArtinian [∀ n, IsArtinian R (N n)] : MittagLeffler q := by
  intro n
  let f : ℕ →o (Submodule R (N n))ᵒᵈ :=
    ⟨fun k => OrderDual.toDual (img q k n), fun _ _ h => img_antitone q n h⟩
  obtain ⟨K, hK⟩ := IsArtinian.monotone_stabilizes f
  exact ⟨K, fun k hk => (hK k hk).symm⟩

/-- **`lim¹ = 0` for towers of Artinian modules** (finite-dimensional levels over a field,
finite groups). -/
theorem shift_surjective_of_isArtinian [∀ n, IsArtinian R (N n)] (c : ∀ n, N n) :
    ∃ a, c = shift q a :=
  shift_surjective_of_mittagLeffler q (mittagLeffler_of_isArtinian q) c

/-- **Finite-dimensional levels over a field** (Galerkin truncations): `lim¹ = 0`. -/
theorem shift_surjective_of_finiteDimensional {K : Type*} [Field K] {V : ℕ → Type*}
    [∀ n, AddCommGroup (V n)] [∀ n, Module K (V n)] [∀ n, FiniteDimensional K (V n)]
    (p : ∀ n, V (n + 1) →ₗ[K] V n) (c : ∀ n, V n) : ∃ a, c = shift p a :=
  shift_surjective_of_isArtinian p c

/-- **Finite levels** (finite abelian groups, as `ℤ`-modules): `lim¹ = 0`. -/
theorem shift_surjective_of_finite {A : ℕ → Type*} [∀ n, AddCommGroup (A n)]
    [∀ n, Finite (A n)] (p : ∀ n, A (n + 1) →ₗ[ℤ] A n) (c : ∀ n, A n) :
    ∃ a, c = shift p a :=
  shift_surjective_of_isArtinian p c

/-- A map of towers sends shifts to shifts. Contrapositive: if the image of `c` is not a
shift, `c` is not a shift, so `lim¹` of the source surjects onto that of the target on such
classes. -/
theorem shift_map {A : ℕ → Type*} [∀ n, AddCommGroup (A n)] [∀ n, Module R (A n)]
    (qA : ∀ n, A (n + 1) →ₗ[R] A n) (f : ∀ n, A n →ₗ[R] N n)
    (hf : ∀ n x, f n (qA n x) = q n (f (n + 1) x)) (a : ∀ n, A n) :
    (fun n => f n (shift qA a n)) = shift q (fun n => f n (a n)) := by
  funext n
  simp [shift, map_sub, hf]

end General

section TwoAdic

/-- The tower `ℤ ←×2 ℤ ←×2 ⋯`. -/
def twoTower : ∀ n, (fun _ : ℕ => ℤ) (n + 1) →ₗ[ℤ] (fun _ : ℕ => ℤ) n :=
  fun _ => (2 : ℤ) • LinearMap.id

/-- `c = (1, 0, 1, 0, …)`. -/
def altOne : ℕ → ℤ := fun n => if n % 2 = 0 then 1 else 0

/-- **The integral tower carries `lim¹`.** `(1, 0, 1, 0, …)` is not a shift on
`ℤ ←×2 ℤ ←×2 ⋯`: a solution would put the 2-adic number `Σ 4ᵏ = −1/3` in `ℤ`. -/
theorem two_adic_not_shift : ¬ ∃ a : ℕ → ℤ, altOne = shift twoTower a := by
  rintro ⟨a, ha⟩
  have hrec : ∀ n, altOne n = a n - 2 * a (n + 1) := fun n => by
    have := congrFun ha n
    simpa [shift, twoTower] using this
  -- `b m = 3 a (2m) + 1` satisfies `b m = 4 b (m+1)` and `b m ≡ 1 (mod 3)`.
  let b : ℕ → ℤ := fun m => 3 * a (2 * m) + 1
  have hb : ∀ m, b m = 4 * b (m + 1) := fun m => by
    have h0 := hrec (2 * m)
    have h1 := hrec (2 * m + 1)
    have e0 : altOne (2 * m) = 1 := by simp [altOne]
    have e1 : altOne (2 * m + 1) = 0 := by simp [altOne, Nat.add_mod]
    have e2 : 2 * m + 1 + 1 = 2 * (m + 1) := by ring
    rw [e2] at h1
    simp only [b]
    rw [e0] at h0
    rw [e1] at h1
    linarith
  have hb0 : ∀ m, b m ≠ 0 := fun m => by simp only [b]; omega
  have hpow : ∀ m, b 0 = 4 ^ m * b m := fun m => by
    induction m with
    | zero => simp
    | succ m ih => rw [ih, hb m, pow_succ]; ring
  have key : ∀ m, 4 ^ m ≤ (b 0).natAbs := fun m => by
    rw [hpow m, Int.natAbs_mul, Int.natAbs_pow]
    have : 1 ≤ (b m).natAbs := Int.natAbs_pos.2 (hb0 m)
    simpa using Nat.mul_le_mul_left (4 ^ m) this
  have := key (b 0).natAbs
  have hlt : (b 0).natAbs < 4 ^ (b 0).natAbs := Nat.lt_pow_self (by norm_num)
  omega

/-- The tower `ℤ ←×p ℤ ←×p ⋯`. It is the invariant tower of the cyclotomic tower
`ℤ[ζ_{p^n}]` with trace transition maps (the trace of `1` is `p`). -/
def pTower (p : ℤ) : ∀ n, (fun _ : ℕ => ℤ) (n + 1) →ₗ[ℤ] (fun _ : ℕ => ℤ) n :=
  fun _ => p • LinearMap.id

/-- **`lim¹ ≠ 0` on `ℤ ←×p ℤ ←×p ⋯` for `p ≥ 3`.** The constant sequence `1` is not a shift:
a solution would make `(p−1)·a₀ + 1` divisible by every power of `p`, and it is `≡ 1` mod
`p − 1`, so it is not zero. (In `ℤ_p` the solution is `a₀ = 1/(1−p)`, not an integer.) -/
theorem p_adic_not_shift (p : ℤ) (hp : 3 ≤ p) :
    ¬ ∃ a : ℕ → ℤ, (fun _ => (1 : ℤ)) = shift (pTower p) a := by
  rintro ⟨a, ha⟩
  have hrec : ∀ n, (1 : ℤ) = a n - p * a (n + 1) := fun n => by
    have := congrFun ha n
    simpa [shift, pTower] using this
  let b : ℕ → ℤ := fun m => (p - 1) * a m + 1
  have hb : ∀ m, b m = p * b (m + 1) := fun m => by
    simp only [b]
    have := hrec m
    have e : a m = 1 + p * a (m + 1) := by linarith
    rw [e]; ring
  have hb0 : ∀ m, b m ≠ 0 := fun m => by
    simp only [b]
    intro h
    have h1 : (p - 1) ∣ (1 : ℤ) := ⟨-a m, by linarith⟩
    have := Int.le_of_dvd one_pos h1
    omega
  have hpow : ∀ m, b 0 = p ^ m * b m := fun m => by
    induction m with
    | zero => simp
    | succ m ih => rw [ih, hb m, pow_succ]; ring
  have key : ∀ m, p.natAbs ^ m ≤ (b 0).natAbs := fun m => by
    rw [hpow m, Int.natAbs_mul, Int.natAbs_pow]
    have : 1 ≤ (b m).natAbs := Int.natAbs_pos.2 (hb0 m)
    simpa using Nat.mul_le_mul_left (p.natAbs ^ m) this
  have hp1 : 1 < p.natAbs := by omega
  have := key (b 0).natAbs
  have hlt : (b 0).natAbs < p.natAbs ^ (b 0).natAbs := Nat.lt_pow_self hp1
  omega

/-- Partial `p`-adic sums `s m = Σ_{j<m} p^j c_j`. -/
def padicPartial (p : ℤ) (c : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | m + 1 => padicPartial p c m + p ^ m * c m

theorem shift_pTower_apply (p : ℤ) (a : ℕ → ℤ) (n : ℕ) :
    shift (pTower p) a n = a n - p * a (n + 1) := by
  simp [shift, pTower]

/-- **`lim¹` of `ℤ ←×p ℤ ←×p ⋯` is `ℤ_p/ℤ`.** A sequence `c` is a shift iff its `p`-adic sum
`Σ p^j c_j` is an integer `z`, i.e. iff some integer `z` is congruent to every partial sum
`Σ_{j<m} p^j c_j` modulo `p^m`. The solution is then `a n = (z − s n)/p^n`, the `p`-adic tail
`Σ_{j≥0} p^j c_{n+j}`. So the class of `c` in `lim¹` is the `p`-adic number `Σ p^j c_j`
modulo `ℤ`: the obstruction to gluing is exactly a `p`-adic integer that is not a rational
integer. Stated with congruences, so no `ℤ_p` and no limits are needed. -/
theorem isShift_pTower_iff (p : ℤ) (hp : p ≠ 0) (c : ℕ → ℤ) :
    (∃ a : ℕ → ℤ, c = shift (pTower p) a) ↔
      ∃ z : ℤ, ∀ m, p ^ m ∣ z - padicPartial p c m := by
  constructor
  · rintro ⟨a, ha⟩
    have hrec : ∀ n, c n = a n - p * a (n + 1) := fun n => by
      rw [ha, shift_pTower_apply]
    have hsum : ∀ m, a 0 = padicPartial p c m + p ^ m * a m := fun m => by
      induction m with
      | zero => simp [padicPartial]
      | succ m ih =>
        rw [ih, padicPartial, hrec m, pow_succ]; ring
    refine ⟨a 0, fun m => ⟨a m, ?_⟩⟩
    rw [hsum m]; ring
  · rintro ⟨z, hz⟩
    let a : ℕ → ℤ := fun n => (z - padicPartial p c n) / p ^ n
    have ha : ∀ n, p ^ n * a n = z - padicPartial p c n := fun n =>
      Int.mul_ediv_cancel' (hz n)
    refine ⟨a, funext fun n => ?_⟩
    rw [shift_pTower_apply]
    have hpn : p ^ n ≠ 0 := pow_ne_zero n hp
    apply mul_left_cancel₀ hpn
    have h1 := ha (n + 1)
    rw [pow_succ] at h1
    have e : p ^ n * (a n - p * a (n + 1)) = p ^ n * a n - p ^ n * p * a (n + 1) := by ring
    rw [e, ha n, h1, padicPartial]
    ring

theorem padicPartial_mul (p d : ℤ) (c : ℕ → ℤ) :
    ∀ m, padicPartial p (fun n => d * c n) m = d * padicPartial p c m
  | 0 => by simp [padicPartial]
  | m + 1 => by rw [padicPartial, padicPartial, padicPartial_mul p d c m]; ring

/-- **Matching the Kummer tower.** `lim¹` of `ℤ ←×p ℤ` is `ℤ_p/ℤ`; the Kummer ideal tower
`p^e ℤ_(p)` (PR #11487) has `lim¹ = ℤ_p/ℤ_(p)`. The natural map `ℤ_p/ℤ → ℤ_p/ℤ_(p)` kills
exactly the classes whose `p`-adic sum is a rational with denominator prime to `p`. In tower
terms: the class of `c` dies in `ℤ_p/ℤ_(p)` iff some multiple `d • c` with `p ∤ d` is a shift
on `ℤ ←×p ℤ`, iff `z ≡ d · Σ_{j<m} p^j c_j (mod p^m)` for one integer `z` and all `m`, i.e.
iff `Σ p^j c_j = z/d`. So the Kummer classes are the images of the `ℤ ←×p ℤ` (and Bost–Connes)
classes, and the examples `two_adic_not_shift` (`−1/3`), `p_adic_not_shift` (`1/(1−p)`) and
`bc_not_shift` are rational, so they die there: they live in the kernel `ℤ_(p)/ℤ`. -/
theorem isShift_smul_pTower_iff (p : ℤ) (hp : p ≠ 0) (c : ℕ → ℤ) (d : ℤ) :
    (∃ a : ℕ → ℤ, (fun n => d * c n) = shift (pTower p) a) ↔
      ∃ z : ℤ, ∀ m, p ^ m ∣ z - d * padicPartial p c m := by
  rw [isShift_pTower_iff p hp]
  simp only [padicPartial_mul]

/-- `p_adic_not_shift`'s sequence becomes a shift after multiplying by `p − 1` (prime to `p`):
its `p`-adic sum `1/(1−p)` is rational, so its class dies in `ℤ_p/ℤ_(p)`. -/
theorem p_adic_const_rational (p : ℤ) :
    ∃ a : ℕ → ℤ, (fun _ => (p - 1) * (1 : ℤ)) = shift (pTower p) a :=
  ⟨fun _ => -1, by funext n; simp [shift, pTower]; ring⟩

/-! ### The Bost–Connes orbit-sum tower

Let `ℤ/p^{n}` carry the action of `(ℤ/p^{n})ˣ`, and push group-ring elements forward along
`ℤ/p^{n+1} → ℤ/p^{n}` (the Bost–Connes / Iwasawa-algebra direction, `ℤ[[ℤ_p]] = lim ℤ[ℤ/p^n]`).
The invariants of `ℤ[ℤ/p^{n}]` have the orbit sums `O_0, …, O_n` as a basis (`O_j` = sum of the
elements of order `p^j`). The pushforward sends `O_0 ↦ O_0`, `O_1 ↦ (p−1)·O_0` and
`O_j ↦ p·O_{j−1}` for `j ≥ 2` (each element of order `p^{j−1}` has `p` preimages of order
`p^j` when `j ≥ 2`). That is `bcPush` below, from level 1 on. Reading off the top orbit sum is a
map of towers onto `ℤ ←×p ℤ` (`bcTop_comm`), so the Bost–Connes invariant tower has
`lim¹ ≠ 0` (`bc_not_shift`): the `ℤ_p/ℤ` room is present in the Bost–Connes tower. -/

/-- Orbit-sum coordinates at level `n + 1`: `Fin (n + 2) → ℤ`. The pushforward to level `n`. -/
def bcPush (p : ℤ) (n : ℕ) : (Fin (n + 3) → ℤ) →ₗ[ℤ] (Fin (n + 2) → ℤ) where
  toFun w i := if i = 0 then w 0 + (p - 1) * w 1 else p * w i.succ
  map_add' w w' := by
    funext i; by_cases h : i = 0 <;> simp [h] <;> ring
  map_smul' c w := by
    funext i; by_cases h : i = 0 <;> simp [h] <;> ring

/-- The top orbit-sum coordinate. -/
def bcTop (n : ℕ) : (Fin (n + 2) → ℤ) →ₗ[ℤ] ℤ := LinearMap.proj (Fin.last (n + 1))

theorem bcTop_comm (p : ℤ) (n : ℕ) (w : Fin (n + 3) → ℤ) :
    bcTop n (bcPush p n w) = (pTower p) n (bcTop (n + 1) w) := by
  have h : (Fin.last (n + 1) : Fin (n + 2)) ≠ 0 := Fin.last_pos.ne'
  simp [bcTop, bcPush, pTower, h, Fin.succ_last]

/-- **The Bost–Connes invariant tower carries `lim¹`.** For `p ≥ 3`, the sequence that puts
`1` on the top orbit sum at every level is not a shift. -/
theorem bc_not_shift (p : ℤ) (hp : 3 ≤ p) :
    ¬ ∃ a : ∀ n, Fin (n + 2) → ℤ,
      (fun n => (Pi.single (Fin.last (n + 1)) (1 : ℤ) : Fin (n + 2) → ℤ)) = shift (bcPush p) a := by
  rintro ⟨a, ha⟩
  apply p_adic_not_shift p hp
  refine ⟨fun n => bcTop n (a n), ?_⟩
  have := shift_map (N := fun _ : ℕ => ℤ) (pTower p) (bcPush p) bcTop (bcTop_comm p) a
  rw [← this, ← ha]
  funext n
  simp [bcTop]

end TwoAdic

end QOU.Infra.TowerML
