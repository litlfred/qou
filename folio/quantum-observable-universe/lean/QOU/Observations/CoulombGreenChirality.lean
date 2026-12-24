import QOU.Observations.CoulombVacuumRing
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Observations.CoulombGreenChirality — what the vacuum ring allows for the Coulomb coefficient

The vacuum ring is any commutative ring `K` with loop value `δ`; `q` is the root of `x² − δx + 1`
in `AetherExt K δ`, and bar is `q ↦ q⁻¹`.  Suppose the Coulomb coefficient is the pair energy
`κ = ⟨J, G J'⟩` of two sources, `G` the inverse of a symmetric kernel `L` with entries in `K`.

1. `green_unique`, `green_vacuum`: `G` has entries in `K`, even when it is sought over the
   extension.  So the field contributes no factor `q⁻¹`.
2. `pair_vacuum`, `pair_bar_vacuum`: `⟨J, G J'⟩` is in `K` when the sources are, and
   `⟨bar J, G J⟩` is in `K` for every source `J` over the extension.
3. `scale_vacuum_forces`: if `κ` and `ħc` are both in `K`, then `[9][10] κ = q⁻¹ ħc` forces
   `ħc = 0`.  No condition on `δ` is needed when `q` is the root.
4. `power_vacuum_forces`: the same for powers.  `q⁻ⁿ h ∈ K` forces `[n] h = 0`.  At `n = 2` this is
   the square `κ²` that enters the levels.
5. `scale_iff`: when `[9][10]` is not a zero divisor, the solutions of `[9][10] κ = q⁻¹ ħc` are
   exactly `κ = q⁻¹ κ₀` with `κ₀ ∈ K` and `[9][10] κ₀ = ħc`.  `power_scale_iff` is the same for `q⁻ⁿ`.
6. `point_charges_iff`: for point charges `a`, `b` over the extension and a Green value `g ∈ K`,
   the scale holds iff `q a b g` is a vacuum scalar `κ₀` as in 5.
7. `size_free`: multiplying a source by `t` multiplies `κ` by `t` and leaves `L` and `G` unchanged.
   So the Green function does not fix the size.
8. `evaluation_solves`: after an evaluation of `q` in `K` itself, `κ` and `ħc` can both lie in `K`.
   The obstruction is to an identity in `δ`, not to a numerical value.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombGreenChirality

open Finset
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt
open QOU.Observations.CoulombVacuumRing

section Kernel

variable {A : Type*} [CommRing A] {n : Type*} [Fintype n] [DecidableEq n]

/-- The pair energy `∑ J i G i j J' j`. -/
def pairEnergy (G : n → n → A) (J J' : n → A) : A := ∑ i, ∑ j, J i * G i j * J' j

/-- `G` is an inverse kernel of `L`. -/
def IsGreen (L G : n → n → A) : Prop := ∀ i k, ∑ j, L i j * G j k = if i = k then 1 else 0

/-- **The Green function of a symmetric kernel is unique.** -/
theorem green_unique {L G G' : n → n → A} (hL : ∀ i j, L i j = L j i) (hG : IsGreen L G)
    (hG' : IsGreen L G') : G = G' := by
  funext a b
  have h1 : ∑ i, ∑ j, G i a * L i j * G' j b = G b a := by
    simp_rw [mul_assoc, ← mul_sum, hG' _ b]; simp
  have h2 : ∑ i, ∑ j, G i a * L i j * G' j b = G' a b := by
    rw [sum_comm]
    have : ∀ j, ∑ i, G i a * L i j * G' j b = (if j = a then 1 else 0) * G' j b := fun j => by
      rw [← hG j a, sum_mul]; exact sum_congr rfl fun i _ => by rw [hL j i]; ring
    simp_rw [this]; simp
  have h3 : ∑ i, ∑ j, G i a * L i j * G j b = G b a := by
    simp_rw [mul_assoc, ← mul_sum, hG _ b]; simp
  have h4 : ∑ i, ∑ j, G i a * L i j * G j b = G a b := by
    rw [sum_comm]
    have : ∀ j, ∑ i, G i a * L i j * G j b = (if j = a then 1 else 0) * G j b := fun j => by
      rw [← hG j a, sum_mul]; exact sum_congr rfl fun i _ => by rw [hL j i]; ring
    simp_rw [this]; simp
  rw [← h4, h3, ← h1, h2]

/-- The Green function of a symmetric kernel is symmetric. -/
theorem green_symm {L G : n → n → A} (hL : ∀ i j, L i j = L j i) (hG : IsGreen L G) (a b : n) :
    G a b = G b a := by
  have h3 : ∑ i, ∑ j, G i a * L i j * G j b = G b a := by
    simp_rw [mul_assoc, ← mul_sum, hG _ b]; simp
  have h4 : ∑ i, ∑ j, G i a * L i j * G j b = G a b := by
    rw [sum_comm]
    have : ∀ j, ∑ i, G i a * L i j * G j b = (if j = a then 1 else 0) * G j b := fun j => by
      rw [← hG j a, sum_mul]; exact sum_congr rfl fun i _ => by rw [hL j i]; ring
    simp_rw [this]; simp
  rw [← h4, h3]

omit [DecidableEq n] in
/-- **The Green function does not fix the size.**  Scaling a source scales the pair energy, with
the same kernel and the same Green function. -/
theorem size_free (G : n → n → A) (J J' : n → A) (t : A) :
    pairEnergy G (fun i => t * J i) J' = t * pairEnergy G J J' := by
  simp only [pairEnergy, mul_sum]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-- Point charges `a` at `x` and `b` at `y` have pair energy `a b G(x, y)`. -/
theorem pairEnergy_point (G : n → n → A) (x y : n) (a b : A) :
    pairEnergy G (fun i => if i = x then a else 0) (fun j => if j = y then b else 0)
      = a * b * G x y := by
  simp [pairEnergy]; ring

end Kernel

variable {K : Type*} [CommRing K] (δ : K)

local notation "Q" => qRoot δ
local notation "Qi" => qiRoot δ
local notation "ι" => ofBase K δ
local notation "bar" => deck K δ

section Descent

variable {n : Type*} [Fintype n] [DecidableEq n]

theorem ofBase_injective : Function.Injective (ofBase K δ) := fun _ _ h =>
  congrArg AetherExt.fst h

/-- The coordinate on `1`, as an additive map. -/
def fstHom : AetherExt K δ →+ K where
  toFun u := u.fst
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The coordinate on `q`, as an additive map. -/
def sndHom : AetherExt K δ →+ K where
  toFun u := u.snd
  map_zero' := rfl
  map_add' _ _ := rfl

theorem fstHom_ofBase_mul (a : K) (u : AetherExt K δ) : fstHom δ (ι a * u) = a * u.fst := by
  simp [fstHom, ofBase]

/-- **The Green function of a vacuum kernel has vacuum entries**, also when it is sought over the
quadratic extension. -/
theorem green_vacuum {L : n → n → K} {G : n → n → AetherExt K δ} (hL : ∀ i j, L i j = L j i)
    (hG : IsGreen (fun i j => ι (L i j)) G) :
    ∃ G₀ : n → n → K, IsGreen L G₀ ∧ ∀ i j, G i j = ι (G₀ i j) := by
  have h0 : IsGreen L fun i j => (G i j).fst := fun i k => by
    have h := congrArg (fstHom δ) (hG i k)
    simp only [map_sum, fstHom_ofBase_mul] at h
    rw [h]; split_ifs <;> rfl
  refine ⟨_, h0, fun i j => ?_⟩
  have h1 : IsGreen (fun i j => ι (L i j)) fun i j => ι ((G i j).fst) := fun i k => by
    have := congrArg ι (h0 i k)
    simpa only [map_sum, map_mul, apply_ite ι, map_one, map_zero] using this
  exact congrFun (congrFun (green_unique (fun i j => by rw [hL]) hG h1) i) j

omit [DecidableEq n] in
/-- **Vacuum sources give a vacuum coefficient.** -/
theorem pair_vacuum (G : n → n → K) (J J' : n → K) :
    pairEnergy (fun i j => ι (G i j)) (fun i => ι (J i)) (fun j => ι (J' j))
      = ι (pairEnergy G J J') := by
  simp only [pairEnergy, map_sum, map_mul]

omit [DecidableEq n] in
/-- **The backscatter energy of any source is vacuum.**  For every source `J` over the extension,
`⟨bar J, G J⟩` lies in `K` when `G` is a symmetric vacuum kernel. -/
theorem pair_bar_vacuum (G : n → n → K) (hG : ∀ i j, G i j = G j i) (J : n → AetherExt K δ) :
    ∃ e : K, pairEnergy (fun i j => ι (G i j)) (fun i => bar (J i)) J = ι e := by
  -- write `J = a + b q`; the coordinate on `q` is `∑ (a_i b_j − b_i a_j) G i j = 0`
  refine ⟨(pairEnergy (fun i j => ι (G i j)) (fun i => bar (J i)) J).fst, ?_⟩
  have hs : (pairEnergy (fun i j => ι (G i j)) (fun i => bar (J i)) J).snd = 0 := by
    have h1 : (pairEnergy (fun i j => ι (G i j)) (fun i => bar (J i)) J).snd
        = ∑ i, ∑ j, ((J i).fst * (J j).snd - (J i).snd * (J j).fst) * G i j := by
      change sndHom δ _ = _
      simp only [pairEnergy, map_sum]
      refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
      simp [sndHom, ofBase, deck]; ring
    have h2 : ∑ i, ∑ j, (J i).fst * (J j).snd * G i j = ∑ i, ∑ j, (J i).snd * (J j).fst * G i j := by
      rw [sum_comm]
      exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [hG j i]; ring
    rw [h1]
    simp only [sub_mul, sum_sub_distrib, h2, sub_self]
  ext
  · rfl
  · simpa [ofBase] using hs

end Descent

/-! ### The scale `[9][10] κ = q⁻¹ ħc` -/

section Scale

theorem q_mul_ofBase_snd (u : AetherExt K δ) (a : K) (h : Q * u = ι a) : u = Qi * ι a := by
  rw [← h, ← mul_assoc, mul_comm Qi, q_mul_qi, one_mul]

/-- **Vacuum `κ` and vacuum `ħc` are incompatible with the scale.**  For any `N ∈ K`,
`N κ = q⁻¹ h` with `κ, h ∈ K` forces `h = 0`. -/
theorem scale_vacuum_forces (N κ h : K) (e : ι N * ι κ = Qi * ι h) : h = 0 := by
  have := congrArg AetherExt.snd e
  simpa [ofBase, qiRoot] using this.symm

/-- `q⁻ⁿ` in coordinates: `q⁻⁽ⁿ⁺¹⁾ = [n+2] − [n+1] q`. -/
theorem qi_pow (n : ℕ) : Qi ^ (n + 1) = ⟨chebU δ (n + 2), -chebU δ (n + 1)⟩ := by
  induction n with
  | zero => ext <;> simp [qiRoot, chebU]
  | succ n ih =>
    rw [pow_succ, ih]
    ext
    · simp [qiRoot, chebU]; ring
    · simp [qiRoot, chebU]; ring

/-- **The same for every power.**  `N κ = q⁻ⁿ h` with `κ, h ∈ K` forces `[n] h = 0`.  For `n = 2`
this is the square of the coupling, which enters the levels: `δ h = 0`. -/
theorem power_vacuum_forces (n : ℕ) (N κ h : K) (e : ι N * ι κ = Qi ^ n * ι h) :
    chebU δ n * h = 0 := by
  cases n with
  | zero => simp [chebU]
  | succ n =>
    rw [qi_pow] at e
    have := congrArg AetherExt.snd e
    simpa [ofBase] using this.symm

/-- **All solutions, for every power.**  When `N` is not a zero divisor of `K`, `N κ = q⁻ⁿ h` with
`h ∈ K` holds exactly when `κ = q⁻ⁿ κ₀` with `κ₀ ∈ K` and `N κ₀ = h`.  The case `n = 2` is the scale
when the ring is generated by a square root of `q`. -/
theorem power_scale_iff (n : ℕ) (N h : K) (hN : ∀ x, N * x = 0 → x = 0) (κ : AetherExt K δ) :
    ι N * κ = Qi ^ n * ι h ↔ ∃ κ₀ : K, κ = Qi ^ n * ι κ₀ ∧ N * κ₀ = h := by
  have hq : Q ^ n * Qi ^ n = 1 := by rw [← mul_pow, q_mul_qi, one_pow]
  constructor
  · intro e
    have e' : ι N * (Q ^ n * κ) = ι h := by
      linear_combination Q ^ n * e + ι h * hq
    have hs : (Q ^ n * κ).snd = 0 :=
      hN _ (by simpa [ofBase] using congrArg AetherExt.snd e')
    have hκ : Q ^ n * κ = ι (Q ^ n * κ).fst := by ext <;> simp [ofBase, hs]
    refine ⟨(Q ^ n * κ).fst, ?_, by simpa [ofBase] using congrArg AetherExt.fst e'⟩
    linear_combination (-κ) * hq + Qi ^ n * hκ
  · rintro ⟨κ₀, rfl, rfl⟩
    rw [map_mul]; ring

/-- **All solutions of the scale.**  When `N` is not a zero divisor of `K`, `N κ = q⁻¹ h` with
`h ∈ K` holds exactly when `κ = q⁻¹ κ₀` with `κ₀ ∈ K` and `N κ₀ = h`. -/
theorem scale_iff (N h : K) (hN : ∀ x, N * x = 0 → x = 0) (κ : AetherExt K δ) :
    ι N * κ = Qi * ι h ↔ ∃ κ₀ : K, κ = Qi * ι κ₀ ∧ N * κ₀ = h := by
  simpa using power_scale_iff δ 1 N h hN κ

/-- **Which point charges give the scale.**  With charges `a`, `b` in the extension and a Green
value `g ∈ K`, the coefficient `κ = a b g` satisfies `N κ = q⁻¹ h` iff `q a b g` is a vacuum scalar
`κ₀` with `N κ₀ = h`.  The factor `q⁻¹` has to come from the product of the two charges. -/
theorem point_charges_iff (N h g : K) (hN : ∀ x, N * x = 0 → x = 0) (a b : AetherExt K δ) :
    ι N * (a * b * ι g) = Qi * ι h ↔ ∃ κ₀ : K, Q * (a * b * ι g) = ι κ₀ ∧ N * κ₀ = h := by
  rw [scale_iff δ N h hN]
  refine exists_congr fun κ₀ => and_congr_left fun _ => ⟨fun e => ?_, q_mul_ofBase_snd δ _ _⟩
  rw [e, ← mul_assoc, q_mul_qi, one_mul]

/-- **No source paired with its own bar image gives the scale**, unless `ħc = 0`. -/
theorem bar_energy_not_scale {n : Type*} [Fintype n] [DecidableEq n] (G : n → n → K)
    (hG : ∀ i j, G i j = G j i) (J : n → AetherExt K δ) (N h : K)
    (e : ι N * pairEnergy (fun i j => ι (G i j)) (fun i => bar (J i)) J = Qi * ι h) : h = 0 := by
  obtain ⟨κ, hκ⟩ := pair_bar_vacuum δ G hG J
  rw [hκ] at e
  exact scale_vacuum_forces δ N κ h e

/-- **One step on one charge is enough.**  With `N κ₀ = h` and `κ₀ = g e₀`, the charges `e₀` and
`q⁻¹` give the scale. -/
theorem one_sided_step (N h g e₀ : K) (h0 : N * (g * e₀) = h) :
    ι N * (ι e₀ * Qi * ι g) = Qi * ι h := by
  rw [← h0]; simp only [map_mul]; ring

/-- **After an evaluation there is no obstruction.**  If `x² − δx + 1` has a root `x` in `K`, with
inverse `y`, then `q ↦ x` gives a ring map `AetherExt K δ → K` that is the identity on `K`.  It sends
every solution `q⁻¹ κ₀` of the scale to the vacuum scalar `y κ₀`, and `N (y κ₀) = y h`. -/
theorem evaluation_solves (x y : K) (hxy : x * y = 1) (hδ : x + y = δ) :
    ∃ ev : AetherExt K δ →+* K, (∀ a, ev (ι a) = a) ∧ ev Q = x ∧
      ∀ N κ₀ h : K, N * κ₀ = h → ev (Qi * ι κ₀) = y * κ₀ ∧ N * ev (Qi * ι κ₀) = y * h := by
  obtain ⟨h1, h2, h3, -⟩ := liftAetherExt_spec_and_unique (δ := δ) (RingHom.id K) hxy hδ
  have h1' : ∀ a, liftAetherExt (RingHom.id K) hxy hδ (ι a) = a := fun a => RingHom.congr_fun h1 a
  refine ⟨_, h1', h2, fun N κ₀ h e => ?_⟩
  rw [map_mul, h3, h1']
  exact ⟨rfl, by rw [← e]; ring⟩

end Scale

end QOU.Observations.CoulombGreenChirality
