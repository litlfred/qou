import BraidKnotOctonion.WenzlPath.AlcoveTrace
import BraidKnotOctonion.HeckeSemisimpleCriterion

/-!
# The Markov property in terms of the weights (Wenzl 1988, Proposition 3.3)

Let `q = u²` be a primitive `e`-th root of unity and let `tr` be a trace on `H_∞(q)` that factors over
`π^{(k,e)}`, with weight vector `(W_λ)`: `tr(x) = ∑_w W_{λ(w)} π(x)_{ww}`, where `w` runs over the paths of
`(k,e)`-diagrams and `λ(w)` is the end of `w`. Then `tr` is a Markov trace with `tr(e_n) = η` if and only if

`∑_{t' = r} a_{d(t)} W_{λ(t)} = η W_{λ(r)}`

for all paths `r` (`isMarkov_iff_of_root`). For the proof one needs elements of `H_{m+1}(q)` that act as the
projections to the basis vectors. The Jucys–Murphy elements act diagonally by `q^{c}`, `c` the content
(`piRep_qJM`), and two different paths have different contents modulo `e` at the first step where they
differ, so the projections are polynomials in the Jucys–Murphy elements (`exists_pathProj`).

Part (a), for `q` not a root of unity, is `TraceTower.isMarkov_iff`; `wenzl_proposition_3_3` has both parts.
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Finset QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion QOU.BraidKnot.SeminormalGeneral
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeInclusion

section JM

variable {R : Type*} [CommRing R] {e k n N : ℕ} {D : SeminormalScalars R}

theorem big_wt_big (L : D.Bounded N) (i j : Fin n) (F : (Fin n → Fin k × ℤ) → R)
    (p : Fin n → Fin k × ℤ) (h0 : rh p i j ≠ 0) (hb : (rh p i j).natAbs ≤ N) :
    big D i j (fun p => D.e (p i).2 * big D i j F p) p = D.e (p j).2 * F p := by
  have hr : rh (p ∘ Equiv.swap i j) i j = -rh p i j := by
    simp only [rh, Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right]; ring
  have hs : ((p ∘ Equiv.swap i j) i).2 = (p j).2 := by
    rw [Function.comp_apply, Equiv.swap_apply_left]
  simp only [big, hr, neg_neg, swap_swap, hs]
  have h1 := L.a_e (p i).2 (p j).2 (fun h => h0 (by rw [rh, h, sub_self])) hb
  rw [show (p j).2 - (p i).2 = rh p i j from rfl] at h1
  have h2 := L.a_add_neg _ h0 hb
  have h3 := L.c_mul _ h0 hb
  set a := D.a (rh p i j)
  set a' := D.a (-rh p i j)
  have h4 : a * D.e (p i).2 + a' * D.e (p j).2 = 0 := by
    linear_combination D.e (p j).2 * h2 - h1
  linear_combination (a * F p + D.c (-rh p i j) * F (p ∘ Equiv.swap i j)) * h4
    + D.e (p j).2 * F p * h3

theorem gen_wt_gen (W : Walls D e) (he : 3 ≤ e) {i j : Fin n} (hij : (j : ℕ) = i + 1)
    (f : Path e k n → R) :
    gen D i j (fun w => D.e (cnt w.1 i) * gen D i j f w) = fun w => D.e (cnt w.1 j) * f w := by
  obtain ⟨F, rfl⟩ : ∃ F, pull F = f := ⟨_, pull_extend f⟩
  have h1 : (fun w : Path e k n => D.e (cnt w.1 i) * gen D i j (pull F) w)
      = pull (fun p => D.e (p i).2 * big D i j F p) := by rw [gen_pull W hij]; rfl
  rw [h1, gen_pull W hij]
  funext w
  have h := dst_ne w.2 hij he
  exact big_wt_big W.bounded i j F _ h.1 h.2

variable {u : Rˣ} (h : Root u e) {s : ℤ → R} (hs : AlcCouplings u e s)

/-- **The Jucys–Murphy elements act diagonally on the paths**, by `q^c` with `c` the content. -/
theorem piRep_qJM (m : ℕ) : ∀ (j : ℕ) (hj : j < m + 1) (f : Path e k (m + 1) → R) (w : Path e k (m + 1)),
    piRep k h hs m (qJM R (u : R) ((u⁻¹ : Rˣ) : R) m j) f w = qpow2 u (cnt w.1 ⟨j, hj⟩) * f w
  | 0, hj, f, w => by
      have h0 : cnt w.1 ⟨0, hj⟩ = 0 := by
        have h1 := w.2 1
        rw [cnt, pos_zero]
        by_contra hne
        have h2 : (w.1 ⟨0, hj⟩ : ℕ) ≠ 0 := fun h => hne (by rw [h]; rfl)
        have h3 := h1 ⟨(w.1 ⟨0, hj⟩ : ℕ) - 1, by have := (w.1 ⟨0, hj⟩).isLt; omega⟩ (w.1 ⟨0, hj⟩)
          (Fin.lt_def.2 (by show (w.1 ⟨0, hj⟩ : ℕ) - 1 < (w.1 ⟨0, hj⟩ : ℕ); omega))
        have h4 := pos_succ w.1 ⟨0, hj⟩
        simp only [zero_add] at h4
        rw [h4, h4, pos_zero, pos_zero, if_pos rfl, if_neg (fun h5 => by
          have := congrArg Fin.val h5; simp at this; omega)] at h3
        simp only at h3
        omega
      rw [qJM_zero, map_one, h0]
      simp [qpow2]
  | j + 1, hj, f, w => by
      have hjm : j < m := by omega
      have ih : ∀ g : Path e k (m + 1) → R, piRep k h hs m (qJM R (u : R) ((u⁻¹ : Rˣ) : R) m j) g
          = fun v => (wenzlScalars u s).e (cnt v.1 ⟨j, by omega⟩) * g v :=
        fun g => funext fun v => piRep_qJM m j (by omega) g v
      have hσ : piRep k h hs m (Hecke.σ R (u : R) ((u⁻¹ : Rˣ) : R) m ⟨j, hjm⟩)
          = genL m (wenzlScalars u s) ⟨j, hjm⟩ := alcRep_σ (walls_wenzlScalars h hs) h.three_le m _
      rw [qJM_succ R _ _ m hjm, map_mul, map_mul, hσ, Module.End.mul_apply,
        Module.End.mul_apply, ih]
      exact congrFun (gen_wt_gen (walls_wenzlScalars h hs) h.three_le
        (i := (⟨j, hjm⟩ : Fin m).castSucc) (j := (⟨j, hjm⟩ : Fin m).succ) (by simp) f) w

theorem pos_congr {w v : Fin n → Fin k} {j : ℕ} (hwv : ∀ i : Fin n, (i : ℕ) < j → w i = v i) :
    pos w j = pos v j := by
  funext r
  unfold pos
  congr 1
  refine sum_congr rfl fun i _ => ?_
  by_cases hi : (i : ℕ) < j
  · rw [hwv i hi]
  · simp only [hi, false_and]

/-- Two different paths have contents of different residue at the first step where they differ. -/
theorem exists_cnt_ne {w v : Path e k n} (hwv : w ≠ v) :
    ∃ j : Fin n, cnt w.1 j - cnt v.1 j ≠ 0 ∧ (cnt w.1 j - cnt v.1 j).natAbs + 1 ≤ e := by
  have h1 : ∃ j : ℕ, ∃ hj : j < n, w.1 ⟨j, hj⟩ ≠ v.1 ⟨j, hj⟩ := by
    by_contra hcon
    push_neg at hcon
    exact hwv (Subtype.ext (funext fun i => hcon i i.isLt))
  obtain ⟨hj, hne⟩ := Nat.find_spec h1
  refine ⟨⟨Nat.find h1, hj⟩, ?_⟩
  have h2 : pos v.1 (Nat.find h1) = pos w.1 (Nat.find h1) := pos_congr fun i hi => by
    by_contra h3
    exact Nat.find_min h1 hi ⟨i.isLt, fun h4 => h3 h4.symm⟩
  rw [cnt, cnt, h2]
  exact w.2.ne _ hne

/-- The functions by which elements of `H_{m+1}(q)` that act diagonally on the paths act. -/
def diagAlg (m : ℕ) : Subalgebra R (Path e k (m + 1) → R) where
  carrier := {d | ∃ x, ∀ f w, piRep k h hs m x f w = d w * f w}
  mul_mem' := by
    rintro d d' ⟨x, hx⟩ ⟨y, hy⟩
    refine ⟨x * y, fun f w => ?_⟩
    rw [map_mul, Module.End.mul_apply, hx, hy, Pi.mul_apply, mul_assoc]
  add_mem' := by
    rintro d d' ⟨x, hx⟩ ⟨y, hy⟩
    refine ⟨x + y, fun f w => ?_⟩
    rw [map_add, LinearMap.add_apply, Pi.add_apply, hx, hy, Pi.add_apply, add_mul]
  algebraMap_mem' := fun r => ⟨algebraMap R _ r, fun f w => by
    rw [AlgHom.commutes, Module.algebraMap_end_apply, Pi.smul_apply]
    simp⟩

/-- **The projection to each path is in the image of `H_{m+1}(q)`.** These are the idempotents `p_t^{(k,e)}`
of Wenzl's Corollary 2.5. -/
theorem exists_pathProj (m : ℕ) (w : Path e k (m + 1)) : ∃ x, ∀ f v,
    piRep k h hs m x f v = (Pi.single w (1 : R) : Path e k (m + 1) → R) v * f v := by
  refine SemisimpleCriterion.single_mem_of_separating (diagAlg h hs m) (fun v v' hv => ?_) w
  obtain ⟨j, h1, h2⟩ := exists_cnt_ne hv
  refine ⟨fun v => qpow2 u (cnt v.1 j), ⟨_, fun f v => piRep_qJM h hs m j j.isLt f v⟩, ?_⟩
  have e1 : qpow2 u (cnt v.1 j) - qpow2 u (cnt v'.1 j)
      = qpow2 u (cnt v'.1 j) * (qpow2 u (cnt v.1 j - cnt v'.1 j) - 1) := by
    rw [mul_sub, ← qpow2_add, mul_one]; congr 2; ring
  rw [e1]
  exact (Units.isUnit _).mul (h.sep _ h1 (by omega))

end JM

/-! ## Proposition 3.3 -/

section Prop33

variable {R : Type*} [CommRing R] {u : Rˣ} {e k : ℕ} (h : Root u e) {s : ℤ → R}
  (hs : AlcCouplings u e s)

/-- `W` is the weight vector of a trace that factors over `π^{(k,e)}`. It is a function of the end point
`(λ_r - r)_r` of the paths. -/
def IsAlcWeight (τ : TraceTower (u : R) ((u⁻¹ : Rˣ) : R)) (W : (Fin k → ℤ) → R) : Prop :=
  ∀ m x, τ.tr m x = ∑ w : Path e k (m + 1), W (pos w.1 (m + 1)) * piRep k h hs m x (Pi.single w 1) w

/-- **Wenzl 1988, Proposition 3.3(b), over a commutative ring.** Here `r` is a path with `m + 1` steps that
ends in the point `x = (λ_r - r)_r`, `x + ε_i` runs over the points of the alcove, and the coefficient is
`a_d` for the axial distance `d` of the last two boxes. -/
theorem isMarkov_iff_of_root {τ : TraceTower (u : R) ((u⁻¹ : Rˣ) : R)} {W : (Fin k → ℤ) → R}
    (hW : IsAlcWeight h hs τ W) (η : R) : τ.IsMarkov η ↔
      ∀ (m : ℕ) (r : Path e k (m + 1)),
        (∑ i : Fin k, if IsPath e (snoc r.1 i) then
          coeff (u : R) ((u⁻¹ : Rˣ) : R) (-dst (snoc r.1 i) (Fin.last m).castSucc (Fin.last m).succ)
            * W (pos (snoc r.1 i) (m + 2)) else 0) = η * W (pos r.1 (m + 1)) := by
  -- the sum in the statement and the sum in `sum_ext_projGen` agree
  have hsum : ∀ (m : ℕ) (r : Path e k (m + 1)),
      (∑ i : Fin k, if IsPath e (snoc r.1 i) then
          coeff (u : R) ((u⁻¹ : Rˣ) : R) (-dst (snoc r.1 i) (Fin.last m).castSucc (Fin.last m).succ)
            * W (pos (snoc r.1 i) (m + 2)) else 0)
        = ∑ i, if Inside e (add (pos r.1 (m + 1)) i) then
            coeff (u : R) ((u⁻¹ : Rˣ) : R)
              (pos r.1 (m + 1) (r.1 (Fin.last m)) - 1 - pos r.1 (m + 1) i)
              * W (add (pos r.1 (m + 1)) i) else 0 := fun m r => by
    refine sum_congr rfl fun i _ => ?_
    by_cases hi : IsPath e (snoc r.1 i)
    · rw [if_pos hi, if_pos ((isPath_snoc _ _).1 hi).2, dst_snoc_last, pos_snoc_last]
    · rw [if_neg hi, if_neg fun h4 => hi ((isPath_snoc _ _).2 ⟨r.2, h4⟩)]
  have hL : ∀ (m : ℕ) (x : Hecke R (u : R) ((u⁻¹ : Rˣ) : R) m),
      τ.tr (m + 1) (heckeIncl R (u : R) ((u⁻¹ : Rˣ) : R) m x
          * projGen (u : R) ((u⁻¹ : Rˣ) : R) (Fin.last m))
        = ∑ r : Path e k (m + 1), piRep k h hs m x (Pi.single r 1) r
          * ∑ i : Fin k, if IsPath e (snoc r.1 i) then
          coeff (u : R) ((u⁻¹ : Rˣ) : R) (-dst (snoc r.1 i) (Fin.last m).castSucc (Fin.last m).succ)
            * W (pos (snoc r.1 i) (m + 2)) else 0 := fun m x => by
    rw [hW, sum_paths]
    exact sum_congr rfl fun r _ => by rw [hsum, ← sum_ext_projGen h hs W m x r]
  constructor
  · intro hM m r
    obtain ⟨x, hx⟩ := exists_pathProj h hs m r
    have h1 := hM m x
    have h2 : ∀ v : Path e k (m + 1), piRep k h hs m x (Pi.single v 1) v
        = (Pi.single r (1 : R) : Path e k (m + 1) → R) v := fun v => by
      rw [hx, Pi.single_eq_same, mul_one]
    rw [hL, hW, sum_eq_single r, sum_eq_single r, h2, Pi.single_eq_same, one_mul, mul_one] at h1
    · exact h1
    · intro v _ hv; rw [h2, Pi.single_eq_of_ne hv, mul_zero]
    · exact fun h => absurd (mem_univ _) h
    · intro v _ hv; rw [h2, Pi.single_eq_of_ne hv, zero_mul]
    · exact fun h => absurd (mem_univ _) h
  · intro hM m x
    rw [hL, hW, mul_sum]
    exact sum_congr rfl fun r _ => by rw [hM]; ring

end Prop33

end QOU.WenzlPath.Alcove

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.HeckeSeparable
open QOU.Mathlib (partitionShape)
open Alcove

/-- **Wenzl 1988, Proposition 3.3, over commutative rings.**

(a) Let `q` and all `[m]_q`, `m ≥ 1`, be units. A trace on `H_∞(q)` with weight vector `(W_λ)` is a Markov
trace with `tr(e_n) = η` if and only if `∑_{t' = r} a_{d(t)} W_{λ(t)} = η W_{λ(r)}` for all standard
tableaux `r`.

(b) Let `q` be a primitive `e`-th root of unity, `e ≥ 3`. A trace that factors over `π^{(k,e)}` with weight
vector `(W_λ)` is a Markov trace with `tr(e_n) = η` if and only if `∑_{t' = r} a_{d(t)} W_{λ(t)} = η W_{λ(r)}`
for all paths `r` of `(k,e)`-diagrams, with `t` in the set of the paths of `(k,e)`-diagrams.

Cited result: wenzl1988#proposition:3.3
-/
theorem wenzl_proposition_3_3 {R : Type*} [CommRing R] :
    (∀ (q qi : R) (_ : q * qi = 1) (_ : ∀ N, Regular q N) (τ : TraceTower q qi) (W : YoungDiagram → R)
      (_ : τ.IsWeight W) (η : R), τ.IsMarkov η ↔ ∀ n (S : Tab n),
        ∑ T : Tab (n + 1) with Restricts T S, coeff q qi (dist T n) * W (partitionShape T.1)
          = η * W (partitionShape S.1)) ∧
    ∀ (u : Rˣ) (e : ℕ) (h : Root u e) (k : ℕ) (s : ℤ → R) (hs : AlcCouplings u e s)
      (τ : TraceTower (u : R) ((u⁻¹ : Rˣ) : R)) (W : (Fin k → ℤ) → R) (_ : IsAlcWeight h hs τ W) (η : R),
      τ.IsMarkov η ↔ ∀ (m : ℕ) (r : Path e k (m + 1)),
        (∑ i : Fin k, if IsPath e (snoc r.1 i) then
          coeff (u : R) ((u⁻¹ : Rˣ) : R) (-dst (snoc r.1 i) (Fin.last m).castSucc (Fin.last m).succ)
            * W (pos (snoc r.1 i) (m + 2)) else 0) = η * W (pos r.1 (m + 1)) :=
  ⟨fun _ _ hq hN τ _ hW η => τ.isMarkov_iff hq hN hW η,
    fun _ _ h _ _ hs _ _ hW η => isMarkov_iff_of_root h hs hW η⟩

end QOU.WenzlPath
