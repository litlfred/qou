import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Tactic

/-!
# Bounds on the corrections that do not see the volume

How the bounds on the response of a charged vacuum follow from facts about single loops. Everything is over
an ordered commutative ring, without division: an inverse enters as an element `r` with `r * (1 - s) = 1`.
The averages enter as hypotheses; that they hold for the lattice measure is proved by hand in
`docs/audits/2026-12-29-fine-structure-uniform-bound.md`, `…-dressed-bound.md` and
`…-spin-half-small-mass.md`. The elementary inequalities on cosines and exponentials are in
`MathlibContrib.Analysis.SpecialFunctions.CosAverageBounds`.

* `second_order_bound`: the error of the response after two orders.
* `dressed_loop_bound`: the response against the loops damped by their own photon, to all orders.
* `small_mass_bound`: the same for spin 1/2 at any positive bare mass.
* `observed_gap_two_sided`: the response between two values that are stated with the observed gap.
* `long_loops_le_plaquettes`: for a heavy strand the long loops cannot outweigh the plaquettes.
-/

set_option autoImplicit false

namespace QOU.StandardModel.UniformLoopBound

open Finset

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- The lower side of a variance `V`, from one test direction: `x` is the squared one-loop vector, `y` the
loss of the first-order overlap, `s` the convexity defect. -/
theorem test_direction (V x y s : F) (hx : 0 < x) (hs : 0 ≤ s)
    (hV : (x - y) ^ 2 ≤ V * (x * (1 + s))) : x - 2 * |y| - s * x ≤ V := by
  have hp : 0 < x * (1 + s) := mul_pos hx (by linarith)
  refine le_of_mul_le_mul_right (le_trans ?_ hV) hp
  have hy := le_abs_self y
  have h0 := abs_nonneg y
  nlinarith [mul_nonneg hx.le (sub_nonneg.2 hy), sq_nonneg y, mul_nonneg (mul_nonneg hx.le hs) h0,
    mul_nonneg (mul_nonneg hx.le hs) (mul_nonneg hs hx.le)]

/-- **The error of the response after two orders**, times eight. `P` is the response, `X` its one-loop value,
`T` the averaged second derivative, `V` the variance taken off it, `x` the squared one-loop vector and `B`
twice the signed two-loop sum, so that `-(B / 2 + x)` is the coefficient of `t`. The error is at most `t ^ 2`
times a constant that is a sum over the loops through one place; `r` is the inverse of `1 - t * g`. -/
theorem second_order_bound (P X T V x B t g β δ r : F) (ht : 0 ≤ t) (hg : 0 ≤ g) (hβ : 0 ≤ β)
    (hr : 0 ≤ r) (h1 : r * (1 - t * g) = 1) (hP : P = T - V)
    (hT : |8 * (T - X) + 4 * (t * B)| ≤ t ^ 2 * (4 * (g * β) * r + δ * r ^ 2))
    (hVu : V ≤ t * x + t ^ 2 * (g ^ 3 * r + 2 * (g * β) * r ^ 2))
    (hVl : t * x - t ^ 2 * (g * β * r + g ^ 3) ≤ V) :
    |8 * (P - X) + t * (4 * B + 8 * x)| ≤ t ^ 2 * (8 * g ^ 3 + 20 * (g * β) + δ) * r ^ 2 := by
  have r1 : 1 ≤ r := by nlinarith [mul_nonneg hr (mul_nonneg ht hg)]
  have r2 : r ≤ r ^ 2 := by nlinarith
  have hgβ := mul_nonneg hg hβ
  have g3 : 0 ≤ g ^ 3 := by positivity
  have t2 : 0 ≤ t ^ 2 := by positivity
  have b1 := mul_nonneg t2 (mul_nonneg hgβ (sub_nonneg.2 r2))
  have b2 := mul_nonneg t2 (mul_nonneg g3 (sub_nonneg.2 r2))
  have b3 := mul_nonneg t2 (mul_nonneg g3 (sub_nonneg.2 (r1.trans r2)))
  have b4 := mul_nonneg t2 (mul_nonneg hgβ (sq_nonneg r))
  obtain ⟨p, q⟩ := abs_le.1 hT
  rw [hP, abs_le]
  constructor <;> linarith

/-- **Long loops against plaquettes.** `b p` is the flux of the background through the plaquette `p`, `u p`
the average of `1 - cos` of the photon flux through it, `S L p` how often the filling of the loop `L` uses
`p`, `n L` the size of the filling, `v L` the average of `1 - cos` for `L`. If the weights of the long loops
are small against the weight `w₁` of a plaquette, the long loops take off less than the plaquettes give. -/
theorem long_loops_le_plaquettes {ι κ : Type*} (Pl : Finset ι) (Lo : Finset κ) (b u : ι → F)
    (S : κ → ι → F) (w n v : κ → F) (w₁ ρ lo hi : F)
    (hn : ∀ L ∈ Lo, ∑ p ∈ Pl, |S L p| ≤ n L) (hv0 : ∀ L ∈ Lo, 0 ≤ v L)
    (hv : ∀ L ∈ Lo, v L ≤ n L * ∑ p ∈ Pl, |S L p| * u p)
    (hlo : ∀ p ∈ Pl, lo ≤ u p) (hhi : ∀ p ∈ Pl, u p ≤ hi) (hhi0 : 0 ≤ hi) (hw₁ : 0 ≤ w₁)
    (hρ : ∀ q ∈ Pl, ∑ L ∈ Lo, |w L| * n L ^ 3 * |S L q| ≤ ρ) (hsmall : ρ * hi ≤ w₁ * lo) :
    |∑ L ∈ Lo, w L * (∑ q ∈ Pl, S L q * b q) ^ 2 * v L| ≤ w₁ * ∑ p ∈ Pl, b p ^ 2 * u p := by
  have hn0 : ∀ L ∈ Lo, 0 ≤ n L := fun L hL => (sum_nonneg fun p _ => abs_nonneg (S L p)).trans (hn L hL)
  have flux : ∀ L ∈ Lo, (∑ q ∈ Pl, S L q * b q) ^ 2 ≤ n L * ∑ q ∈ Pl, |S L q| * b q ^ 2 := by
    intro L hL
    have h := sum_sq_le_sum_mul_sum_of_sq_le_mul Pl (r := fun q => S L q * b q)
      (f := fun q => |S L q|) (g := fun q => |S L q| * b q ^ 2)
      (fun q _ => abs_nonneg _) (fun q _ => by positivity)
      (fun q _ => le_of_eq (by rw [mul_pow, ← sq_abs (S L q)]; ring))
    exact h.trans (mul_le_mul_of_nonneg_right (hn L hL) (sum_nonneg fun q _ => by positivity))
  have vb : ∀ L ∈ Lo, v L ≤ n L ^ 2 * hi := by
    intro L hL
    have h1 : ∑ p ∈ Pl, |S L p| * u p ≤ n L * hi := by
      calc ∑ p ∈ Pl, |S L p| * u p ≤ ∑ p ∈ Pl, |S L p| * hi :=
            sum_le_sum fun p hp => mul_le_mul_of_nonneg_left (hhi p hp) (abs_nonneg _)
        _ = (∑ p ∈ Pl, |S L p|) * hi := (sum_mul _ _ _).symm
        _ ≤ n L * hi := mul_le_mul_of_nonneg_right (hn L hL) hhi0
    calc v L ≤ n L * ∑ p ∈ Pl, |S L p| * u p := hv L hL
      _ ≤ n L * (n L * hi) := mul_le_mul_of_nonneg_left h1 (hn0 L hL)
      _ = n L ^ 2 * hi := by ring
  calc |∑ L ∈ Lo, w L * (∑ q ∈ Pl, S L q * b q) ^ 2 * v L|
      ≤ ∑ L ∈ Lo, |w L * (∑ q ∈ Pl, S L q * b q) ^ 2 * v L| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ L ∈ Lo, |w L| * (n L * ∑ q ∈ Pl, |S L q| * b q ^ 2) * (n L ^ 2 * hi) := by
        refine sum_le_sum fun L hL => ?_
        rw [abs_mul, abs_mul, abs_of_nonneg (hv0 L hL), abs_of_nonneg (sq_nonneg (∑ q ∈ Pl, S L q * b q))]
        have := hn0 L hL
        have hf : 0 ≤ ∑ q ∈ Pl, |S L q| * b q ^ 2 := sum_nonneg fun q _ => by positivity
        exact mul_le_mul (mul_le_mul_of_nonneg_left (flux L hL) (abs_nonneg _)) (vb L hL) (hv0 L hL)
          (by positivity)
    _ = hi * ∑ q ∈ Pl, b q ^ 2 * ∑ L ∈ Lo, |w L| * n L ^ 3 * |S L q| := by
        simp_rw [mul_sum, sum_mul]
        rw [sum_comm]
        exact sum_congr rfl fun q _ => sum_congr rfl fun L _ => by ring
    _ ≤ hi * ∑ q ∈ Pl, b q ^ 2 * ρ :=
        mul_le_mul_of_nonneg_left (sum_le_sum fun q hq =>
          mul_le_mul_of_nonneg_left (hρ q hq) (sq_nonneg _)) hhi0
    _ = ∑ q ∈ Pl, b q ^ 2 * (ρ * hi) := by rw [mul_sum]; exact sum_congr rfl fun q _ => by ring
    _ ≤ ∑ q ∈ Pl, b q ^ 2 * (w₁ * u q) := sum_le_sum fun q hq =>
        mul_le_mul_of_nonneg_left (hsmall.trans (mul_le_mul_of_nonneg_left (hlo q hq) hw₁)) (sq_nonneg _)
    _ = w₁ * ∑ p ∈ Pl, b p ^ 2 * u p := by rw [mul_sum]; exact sum_congr rfl fun q _ => by ring

/-- **The response against the loops damped by their own photon.** `w L` are the loop weights of either sign,
`a L` the squared flux of the background, `c L` the full average of the cosine, `e L` the damping of the loop by its own photon,
`V` the variance taken off, `r` the inverse of `1 - s`. -/
theorem dressed_loop_bound {ι : Type*} (S : Finset ι) (w a c e : ι → F) (P V g s r : F)
    (h0 : 0 ≤ s) (hr : 0 ≤ r) (h1 : r * (1 - s) = 1) (ha : ∀ L ∈ S, 0 ≤ a L) (hg : ∑ L ∈ S, |w L| * a L ≤ g)
    (hc : ∀ L ∈ S, |c L - e L| ≤ 2 * s)
    (hP : P = ∑ L ∈ S, w L * a L * c L - V) (hV0 : 0 ≤ V) (hV : V ≤ s * g * r) :
    |P - ∑ L ∈ S, w L * a L * e L| ≤ 3 * (s * g * r) := by
  have g0 : 0 ≤ g := (sum_nonneg fun L hL => mul_nonneg (abs_nonneg _) (ha L hL)).trans hg
  have k : |∑ L ∈ S, w L * a L * c L - ∑ L ∈ S, w L * a L * e L| ≤ 2 * (s * g) := by
    rw [← sum_sub_distrib]
    calc _ ≤ ∑ L ∈ S, |w L * a L * c L - w L * a L * e L| := abs_sum_le_sum_abs _ _
      _ ≤ ∑ L ∈ S, |w L| * a L * (2 * s) := sum_le_sum fun L hL => by
          rw [← mul_sub, abs_mul, abs_mul, abs_of_nonneg (ha L hL)]
          exact mul_le_mul_of_nonneg_left (hc L hL) (mul_nonneg (abs_nonneg _) (ha L hL))
      _ = (∑ L ∈ S, |w L| * a L) * (2 * s) := (sum_mul _ _ _).symm
      _ ≤ g * (2 * s) := mul_le_mul_of_nonneg_right hg (by linarith)
      _ = 2 * (s * g) := by ring
  have r1 : 1 ≤ r := by nlinarith [mul_nonneg hr h0]
  have k3 := mul_nonneg h0 g0
  have k2 : s * g ≤ s * g * r := le_mul_of_one_le_right k3 r1
  obtain ⟨p, q⟩ := abs_le.1 k
  rw [hP, abs_le]
  constructor <;> linarith

/-- **Spin 1/2 at any positive bare mass**, times two. `m₁` is the average of the second derivative of the
action over the full measure, `D` its average over the free photon. `d₁` and `d₂` are the first and second
order parts of their difference under a map that is within `ε` of the identity, `v` the largest mean square
of its displacement, `r` the inverse of `1 - s`. -/
theorem small_mass_bound (P D m₁ V d₁ d₂ v t ε B s G r : F) (hB : 0 ≤ B)
    (hP : P = m₁ - V) (hV0 : 0 ≤ V) (hV : V ≤ s * G * r) (hd : m₁ - D = d₁ + d₂)
    (h1 : |d₁| ≤ t * ε * B) (h2 : 2 * |d₂| ≤ B * v) (hv : v ≤ t * ε ^ 2) :
    2 * |P - D| ≤ t * ε * (2 + ε) * B + 2 * (s * G * r) := by
  have h3 : B * v ≤ B * (t * ε ^ 2) := mul_le_mul_of_nonneg_left hv hB
  have h4 : |P - D| ≤ |d₁| + |d₂| + V := by
    rw [show P - D = d₁ + d₂ - V by linarith]
    refine (abs_sub _ _).trans ?_
    rw [abs_of_nonneg hV0]
    linarith [abs_add_le d₁ d₂]
  have e : t * ε * (2 + ε) * B = 2 * (t * ε * B) + B * (t * ε ^ 2) := by ring
  rw [e]
  linarith

/-- **The observed gap held fixed**, times two. `M` is the bare gap, `Mobs` the observed one and `lo` a lower
bound for the bare gap that is read off from `Mobs`. The one-loop value `X` and the constants `g`, `β` fall
with the gap; `r` and `r'` are the inverses of `1 - t * g M` and `1 - t * g lo`. -/
theorem observed_gap_two_sided (X g β : F → F) (P M Mobs lo t r r' : F) (ht : 0 ≤ t) (hlo : lo ≤ M)
    (hobs : M ≤ Mobs) (hX : AntitoneOn X (Set.Ici lo)) (hg : AntitoneOn g (Set.Ici lo))
    (hβ : AntitoneOn β (Set.Ici lo)) (hg0 : 0 ≤ g M) (hr : 0 ≤ r) (hr' : 0 ≤ r')
    (h1 : r * (1 - t * g M) = 1) (h1' : r' * (1 - t * g lo) = 1) (hu : P ≤ X M)
    (hl : 2 * X M - t * (β M + 2 * (g M ^ 2 * r)) ≤ 2 * P) :
    2 * X Mobs - t * (β lo + 2 * (g lo ^ 2 * r')) ≤ 2 * P ∧ P ≤ X lo := by
  have mlo : lo ∈ Set.Ici lo := Set.mem_Ici.2 le_rfl
  have mM : M ∈ Set.Ici lo := Set.mem_Ici.2 hlo
  have gM := hg mlo mM hlo
  have rr : r ≤ r' := by
    have e : r' - r = r * r' * (t * (g lo - g M)) := by linear_combination r * h1' - r' * h1
    have := mul_nonneg (mul_nonneg hr hr') (mul_nonneg ht (sub_nonneg.2 gM))
    linarith
  have k : g M ^ 2 * r ≤ g lo ^ 2 * r' :=
    mul_le_mul (pow_le_pow_left₀ hg0 gM 2) rr hr (sq_nonneg _)
  have k2 := mul_le_mul_of_nonneg_left (add_le_add (hβ mlo mM hlo)
    (mul_le_mul_of_nonneg_left k (zero_le_two (α := F)))) ht
  exact ⟨by linarith [hX mM (Set.mem_Ici.2 (hlo.trans hobs)) hobs], hu.trans (hX mlo mM hlo)⟩

end QOU.StandardModel.UniformLoopBound
