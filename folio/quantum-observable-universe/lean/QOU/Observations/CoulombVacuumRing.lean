import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import Mathlib.RingTheory.AdjoinRoot
import QOU.Observations.BohrModel

/-!
# The Coulomb scale over the vacuum ring and its quadratic extension

Setting (owner rulings 2026-12-14, 2026-12-17 and 2026-12-22): the vacuum ring is any commutative
ring `K` with loop value `δ`; the aether deformation parameter `q` is the root `qRoot δ` of `x² − δx + 1` in the
canonical quadratic extension `AetherExt K δ`, with bar (deck) involution `q ↦ q⁻¹`; the half
steps live one level up, in the tower `K ⊂ K[q] ⊂ K[√q]` with `K[√q] = K[q][s]/(s² − q)` (`Top`).

What follows from those axioms alone, for the Coulomb coefficient `κ = α₀ · ħ_q c_q · ħc`:

* `hbar_norm`: the Planck step `ħ_q = 1 − q⁻¹` and its bar image `1 − q` multiply to the vacuum
  scalar `2 − δ`; `hbar_sq`: `ħ_q² = q⁻¹ (δ − 2)`.
* `q_sub_one_isUnit_iff`: `c_q = 1/(q − 1)` exists in the extension exactly when `δ − 2` (the bulk
  quantum pressure) is a unit of the vacuum ring.
* `qinv_hilbert90`: `q⁻¹ · bar ħ_q = −ħ_q`, so `ħ_q c_q = q⁻¹` is the norm-one quotient
  `−ħ_q / bar ħ_q` of the step by its backscatter (`hbar_mul_c_q`).
* `jackson_coulomb`: the q-step (Jackson) derivative of the Coulomb kernel `1/r` is
  `−ħ_q c_q / r²`, its flux `r² D_q(1/r)` is the constant `−q⁻¹`, and the backward step gives
  the bar image `−q`; flux times bar flux is `1` and their sum is `δ`
  (`jackson_flux_round_trip`).  One jet step leaves the vacuum ring; its backscatter returns.
* `qi_not_vacuum`, `qi_round_trip`, `alpha_not_vacuum`: one step `q⁻¹` leaves the vacuum ring,
  its bar image brings it back, and `α_EM` (`[9][10] α = q⁻¹`) is not a vacuum scalar.
* `CoulombChargeVacuum`: the open premise, now a statement in the vacuum ring alone:
  `[9]_q [10]_q · e₀² = ħc` with `[n]_q = chebU δ n ∈ K`; `kappa_of_charge` shows that it gives
  `[9][10] κ = q⁻¹ ħc` for `κ = e₀² ħ_q c_q`.

No measured value enters.  All statements are over an arbitrary commutative ring `K`.
-/

namespace QOU.Observations.CoulombVacuumRing

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt

variable {K : Type*} [CommRing K] (δ : K)

local notation "Q" => qRoot δ
local notation "Qi" => qiRoot δ
local notation "ι" => ofBase K δ
local notation "bar" => deck K δ

theorem q_mul_qi : Q * Qi = 1 := (aetherExt_defining_relations_and_deck δ 0 0).2.1

theorem q_add_qi : Q + Qi = ι δ := (aetherExt_defining_relations_and_deck δ 0 0).2.2.1

theorem bar_q : bar Q = Qi := (aetherExt_defining_relations_and_deck δ 0 0).2.2.2.2.2.2.1

theorem bar_qi : bar Qi = Q := (aetherExt_defining_relations_and_deck δ 0 0).2.2.2.2.2.2.2

/-- The bar image of the Planck step `ħ_q = 1 − q⁻¹` is `1 − q`. -/
theorem bar_hbar : bar (1 - Qi) = 1 - Q := by rw [map_sub, map_one, bar_qi]

/-- **Norm of the Planck step:** `ħ_q · bar ħ_q = 2 − δ`, a vacuum scalar. -/
theorem hbar_norm : (1 - Qi) * (1 - Q) = ι (2 - δ) := by
  have h1 := q_mul_qi δ
  have h2 := q_add_qi δ
  rw [map_sub, map_ofNat]
  linear_combination h1 - h2

/-- `ħ_q² = q⁻¹ (δ − 2)`. -/
theorem hbar_sq : (1 - Qi) ^ 2 = Qi * ι (δ - 2) := by
  have h1 := q_mul_qi δ
  have h2 := q_add_qi δ
  rw [map_sub, map_ofNat]
  linear_combination (-1 : AetherExt K δ) * h1 + Qi * h2

/-- **Hilbert 90 form:** `q⁻¹ · bar ħ_q = −ħ_q`: `q⁻¹` is the step over its backscatter. -/
theorem qinv_hilbert90 : Qi * (1 - Q) = -(1 - Qi) := by
  have h1 := q_mul_qi δ
  linear_combination (-1 : AetherExt K δ) * h1

/-- An element `ι a` of the vacuum ring that is a unit in the extension is a unit of `K`. -/
theorem isUnit_of_isUnit_ofBase {a : K} (h : IsUnit (ι a)) : IsUnit a := by
  obtain ⟨v, hv⟩ := isUnit_iff_exists_inv.mp h
  have := congrArg AetherExt.fst hv
  refine isUnit_iff_exists_inv.mpr ⟨v.fst, ?_⟩
  have h' : a * v.fst - 0 * v.snd = 1 := this
  simpa using h'

/-- **`c_q` exists exactly when the bulk quantum pressure `δ − 2` is a unit:**
`q − 1` is a unit of the extension iff `2 − δ` is a unit of the vacuum ring. -/
theorem q_sub_one_isUnit_iff : IsUnit (Q - 1) ↔ IsUnit (2 - δ) := by
  have hn : (Q - 1) * (Qi - 1) = ι (2 - δ) := by
    have := hbar_norm δ; linear_combination this
  constructor
  · intro hu
    apply isUnit_of_isUnit_ofBase δ
    have hb : IsUnit (Qi - 1) := by
      have := hu.map (bar); simpa [map_sub, map_one, bar_q] using this
    rw [← hn]; exact hu.mul hb
  · intro hu
    have : IsUnit (ι (2 - δ)) := hu.map ι
    rw [← hn] at this
    exact isUnit_of_mul_isUnit_left this

/-- **`ħ_q c_q = q⁻¹`** for the inverse `c_q` of `q − 1`. -/
theorem hbar_mul_c_q (c : AetherExt K δ) (hc : c * (Q - 1) = 1) : (1 - Qi) * c = Qi := by
  have h1 := q_mul_qi δ
  linear_combination (-c) * h1 + Qi * hc

/-! ### The Coulomb kernel under the jet step -/

section Jackson

variable {L : Type*} [CommRing L] (q qi c r ri : L)

/-- **The q-step derivative of the Coulomb kernel.**  With `D_q f(r) = (f(q r) − f(r)) / ((q−1) r)`
written without fractions (`qi = q⁻¹`, `ri = r⁻¹`, `c = (q − 1)⁻¹`),
`D_q (1/r) = (qi ri − ri) c ri = −(ħ_q c_q) ri²`, and `ħ_q c_q = qi`. -/
theorem jackson_coulomb (hq : q * qi = 1) (hc : c * (q - 1) = 1) :
    (qi * ri - ri) * c * ri = -((1 - qi) * c) * ri ^ 2 ∧ (1 - qi) * c = qi := by
  refine ⟨by ring, ?_⟩
  linear_combination (-c) * hq + qi * hc

/-- The flux `r² D_q(1/r)` is the constant `−q⁻¹` (independent of `r`), and the backward step
gives `−q`. -/
theorem jackson_flux (hq : q * qi = 1) (hc : c * (q - 1) = 1) (hr : r * ri = 1)
    (cb : L) (hcb : cb * (qi - 1) = 1) :
    r ^ 2 * ((qi * ri - ri) * c * ri) = -qi ∧ r ^ 2 * ((q * ri - ri) * cb * ri) = -q := by
  constructor
  · have e : (1 - qi) * c = qi := by linear_combination (-c) * hq + qi * hc
    linear_combination (-(1 - qi) * c) * (r * ri + 1) * hr - e
  · have e : (1 - q) * cb = q := by linear_combination (-cb) * hq + q * hcb
    linear_combination (-(1 - q) * cb) * (r * ri + 1) * hr - e

end Jackson

/-- **One jet step out, its backscatter back:** the forward flux `−q⁻¹` and the backward flux `−q`
multiply to `1` and add to `−δ`, both vacuum scalars. -/
theorem jackson_flux_round_trip : (-Qi) * (-Q) = 1 ∧ (-Qi) + (-Q) = ι (-δ) := by
  refine ⟨by rw [neg_mul_neg, mul_comm]; exact q_mul_qi δ, ?_⟩
  rw [map_neg, ← q_add_qi δ]; ring

/-! ### The open premise, in the vacuum ring -/

/-- **Open (the Coulomb charge in the vacuum ring).**  The squared source charge `e₀²` is a vacuum
scalar with `[9]_q [10]_q · e₀² = ħc`, where `[n]_q = chebU δ n`. -/
def CoulombChargeVacuum (e0sq hbarc : K) : Prop :=
  chebU δ 9 * chebU δ 10 * e0sq = hbarc

/-- Under the premise, `κ = e₀² ħ_q c_q` satisfies `[9][10] κ = q⁻¹ ħc`, i.e. `κ = α_EM ħc`. -/
theorem kappa_of_charge (e0sq hbarc : K) (h : CoulombChargeVacuum δ e0sq hbarc)
    (c : AetherExt K δ) (hc : c * (Q - 1) = 1) :
    ι (chebU δ 9 * chebU δ 10) * (ι e0sq * ((1 - Qi) * c)) = Qi * ι hbarc := by
  rw [hbar_mul_c_q δ c hc, ← h]; simp only [map_mul]; ring

/-! ### Where α_EM lives (q the root, owner 2026-12-22) -/

/-- **One step leaves the vacuum ring:** `q⁻¹` is not a vacuum scalar (its coordinate on `q`
is `−1`). -/
theorem qi_not_vacuum [Nontrivial K] (a : K) : Qi ≠ ι a := by
  intro h
  have := congrArg AetherExt.snd h
  simp [qiRoot, ofBase] at this

/-- **A step and its bar image return:** `q⁻¹ · bar q⁻¹ = 1` and `q⁻¹ + bar q⁻¹ = δ`. -/
theorem qi_round_trip : Qi * bar Qi = 1 ∧ Qi + bar Qi = ι δ := by
  rw [bar_qi, mul_comm, add_comm]; exact ⟨q_mul_qi δ, q_add_qi δ⟩

/-- **α_EM is chiral:** with `[n]_q = chebU δ n` in the vacuum ring, no vacuum scalar `a`
satisfies `[9]_q [10]_q a = q⁻¹`. -/
theorem alpha_not_vacuum [Nontrivial K] (a : K) :
    ι (chebU δ 9 * chebU δ 10) * ι a ≠ Qi := by
  intro h
  rw [← map_mul] at h
  exact qi_not_vacuum δ _ h.symm

/-! ### The half-step level of the tower `k ⊂ k[q] ⊂ k[√q]` (owner 2026-12-22)

The half step `s` has `s² = q`.  Its own loop value `ε = s + s⁻¹` satisfies `ε² = δ + 2`, so
`ε` is a different element from `δ`.  Two cases where `√q` already lies in `k[q]`:

* `sqrt_of_plus_square`: if `δ + 2 = ε²` with `ε` a unit of `k`, then `s = (q + 1)/ε` has `s² = q`,
  `s · bar s = 1` (bar acts as `s ↦ s⁻¹`) and `s + bar s = ε`;
* `sqrt_of_minus_square`: if `δ − 2 = ε²` with `ε` a unit, then `s = (q − 1)/ε` has `s² = q` but
  `s · bar s = −1` (bar acts as `s ↦ −s⁻¹`), with `s + bar s = ε`.

Otherwise the half step needs the top level: over a base ring containing `ε`, the half-step ring
is `AetherExt K ε` with root `s`, and `toHalfStep` embeds `k[q]` in it by `q ↦ s²`
(`toHalfStep_qRoot`), commuting with bar (`toHalfStep_deck`), injectively when `ε` is a non-zero
divisor (`toHalfStep_injective`).  The half step `s` lies in the image exactly when `ε` is a unit
(`halfStep_mem_range_iff`), which is the first case again. -/

section HalfStep

/-- The candidate half step `(q + 1)/ε` in coordinates. -/
theorem plus_halfStep_eq (εi : K) : (⟨εi, εi⟩ : AetherExt K δ) = ι εi * (Q + 1) := by
  ext <;> simp [ofBase, qRoot]

/-- The candidate half step `(q − 1)/ε` in coordinates. -/
theorem minus_halfStep_eq (εi : K) : (⟨-εi, εi⟩ : AetherExt K δ) = ι εi * (Q - 1) := by
  ext <;> simp [ofBase, qRoot]

/-- **If `δ + 2 = ε²` with `ε` a unit, `√q = (q + 1)/ε` already lies in `k[q]`,** bar inverts it,
and its loop value is `ε`. -/
theorem sqrt_of_plus_square (ε εi : K) (hε : ε * ε = δ + 2) (hεi : ε * εi = 1) :
    (⟨εi, εi⟩ : AetherExt K δ) ^ 2 = Q ∧
      (⟨εi, εi⟩ : AetherExt K δ) * bar ⟨εi, εi⟩ = 1 ∧
      (⟨εi, εi⟩ : AetherExt K δ) + bar ⟨εi, εi⟩ = ι ε := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp [sq, deck, ofBase, qRoot] <;>
    first
    | ring1
    | linear_combination (-εi * εi) * hε + (ε * εi + 1) * hεi
    | linear_combination (-εi) * hε + ε * hεi

/-- **If `δ − 2 = ε²` with `ε` a unit, `√q = (q − 1)/ε` already lies in `k[q]`,** but bar sends it
to `−s⁻¹` (`s · bar s = −1`); its trace is still `ε`. -/
theorem sqrt_of_minus_square (ε εi : K) (hε : ε * ε = δ - 2) (hεi : ε * εi = 1) :
    (⟨-εi, εi⟩ : AetherExt K δ) ^ 2 = Q ∧
      (⟨-εi, εi⟩ : AetherExt K δ) * bar ⟨-εi, εi⟩ = -1 ∧
      (⟨-εi, εi⟩ : AetherExt K δ) + bar ⟨-εi, εi⟩ = ι ε := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp [sq, deck, ofBase, qRoot] <;>
    first
    | ring1
    | linear_combination (-εi * εi) * hε + (ε * εi + 1) * hεi
    | linear_combination (εi * εi) * hε - (ε * εi + 1) * hεi
    | linear_combination (-εi) * hε + ε * hεi

variable (ε : K)

theorem halfStep_sq_add : (qRoot ε) ^ 2 * (qiRoot ε) ^ 2 = 1 ∧
    (qRoot ε) ^ 2 + (qiRoot ε) ^ 2 = ofBase K ε (ε * ε - 2) := by
  constructor <;> ext <;> simp [sq, qRoot, qiRoot, ofBase] <;> ring

/-- **The tower map `k[q] → k[√q]`, `q ↦ s²`,** from the q-ring with loop value `ε² − 2` to the
half-step ring with loop value `ε`. -/
noncomputable def toHalfStep : AetherExt K (ε * ε - 2) →+* AetherExt K ε :=
  liftAetherExt (ofBase K ε) (halfStep_sq_add ε).1 (halfStep_sq_add ε).2

theorem toHalfStep_apply (u : AetherExt K (ε * ε - 2)) :
    toHalfStep ε u = ⟨u.fst - u.snd, u.snd * ε⟩ := by
  ext <;> simp [toHalfStep, liftAetherExt, ofBase, qRoot, sq] <;> ring

theorem toHalfStep_qRoot : toHalfStep ε (qRoot (ε * ε - 2)) = (qRoot ε) ^ 2 :=
  (liftAetherExt_spec_and_unique (ofBase K ε) (halfStep_sq_add ε).1 (halfStep_sq_add ε).2).2.1

/-- The tower map commutes with bar. -/
theorem toHalfStep_deck (u : AetherExt K (ε * ε - 2)) :
    toHalfStep ε (deck K (ε * ε - 2) u) = deck K ε (toHalfStep ε u) := by
  rw [toHalfStep_apply, toHalfStep_apply]
  ext <;> simp [deck] <;> ring

/-- The tower map is injective when `ε` is a non-zero-divisor. -/
theorem toHalfStep_injective (hreg : ∀ b : K, b * ε = 0 → b = 0) :
    Function.Injective (toHalfStep ε) := by
  rw [injective_iff_map_eq_zero]
  intro u hu
  rw [toHalfStep_apply] at hu
  have h1 := congrArg AetherExt.fst hu
  have h2 := congrArg AetherExt.snd hu
  have hb : u.snd = 0 := hreg _ (by simpa using h2)
  have ha : u.fst = 0 := by simpa [hb] using h1
  ext <;> simp [ha, hb]

/-- **The half step lies in `k[q]` exactly when `ε` is a unit:** `s` is in the image of the tower
map iff `ε` is invertible. -/
theorem halfStep_mem_range_iff :
    (∃ u, toHalfStep ε u = qRoot ε) ↔ IsUnit ε := by
  constructor
  · rintro ⟨u, hu⟩
    rw [toHalfStep_apply] at hu
    have h2 := congrArg AetherExt.snd hu
    simp [qRoot] at h2
    exact IsUnit.of_mul_eq_one_right (b := _) _ h2
  · rintro ⟨e, rfl⟩
    refine ⟨⟨(e⁻¹ : Kˣ), (e⁻¹ : Kˣ)⟩, ?_⟩
    rw [toHalfStep_apply]
    ext <;> simp [qRoot]

end HalfStep

/-! ### The top of the tower over any commutative ring: `R[√q] = R[q][s]/(s² − q)`

No hypothesis on `K` beyond `CommRing`.  The half step `s` is a unit (`s · s q⁻¹ = 1`), its loop
value `ε = s + s⁻¹` satisfies `ε² = δ + 2` (`halfLoop_sq`), the bar involution of `R[q]` extends by
`s ↦ s⁻¹ = s q⁻¹` (`barTop_root`, `barTop_ofBase`, involutive by `barTop_barTop_root`), and
`R[q]` embeds in `R[√q]` when `K` is nontrivial (`of_injective_top`). -/

section Top

open Polynomial

/-- The half-step ring `R[q][s]/(s² − q)`. -/
abbrev Top := AdjoinRoot (X ^ 2 - C (qRoot δ) : (AetherExt K δ)[X])

/-- The half step `s`. -/
noncomputable abbrev sTop : Top δ := AdjoinRoot.root _

/-- The embedding `R[q] → R[√q]`. -/
noncomputable abbrev jTop : AetherExt K δ →+* Top δ := AdjoinRoot.of _

theorem sTop_sq : sTop δ ^ 2 = jTop δ Q := by
  have := AdjoinRoot.eval₂_root (X ^ 2 - C (qRoot δ) : (AetherExt K δ)[X])
  simp only [eval₂_sub, eval₂_X_pow, eval₂_C] at this
  exact sub_eq_zero.mp this

/-- `s` is a unit, with inverse `s q⁻¹`. -/
theorem sTop_mul_inv : sTop δ * (sTop δ * jTop δ Qi) = 1 := by
  rw [← mul_assoc, ← sq, sTop_sq, ← map_mul, q_mul_qi, map_one]

/-- **The half-step loop value:** `ε = s + s⁻¹` satisfies `ε² = δ + 2`. -/
theorem halfLoop_sq : (sTop δ + sTop δ * jTop δ Qi) ^ 2 = jTop δ (ι δ) + 2 := by
  have h1 : sTop δ ^ 2 = jTop δ Q := sTop_sq δ
  have h2 : jTop δ Q * jTop δ Qi = 1 := by rw [← map_mul, q_mul_qi, map_one]
  have h3 : jTop δ Q + jTop δ Qi = jTop δ (ι δ) := by rw [← map_add, q_add_qi]
  linear_combination (1 + jTop δ Qi) ^ 2 * h1 + (2 + jTop δ Qi) * h2 + h3

/-- **Bar on the top level:** the deck involution of `R[q]`, extended by `s ↦ s q⁻¹`. -/
noncomputable def barTop : Top δ →+* Top δ :=
  AdjoinRoot.lift ((jTop δ).comp (deck K δ)) (sTop δ * jTop δ Qi) (by
    simp only [eval₂_sub, eval₂_X_pow, eval₂_C, RingHom.comp_apply, bar_q]
    have h1 := sTop_sq δ
    have h2 : jTop δ Q * jTop δ Qi = 1 := by rw [← map_mul, q_mul_qi, map_one]
    linear_combination (jTop δ Qi) ^ 2 * h1 + jTop δ Qi * h2)

theorem barTop_root : barTop δ (sTop δ) = sTop δ * jTop δ Qi := AdjoinRoot.lift_root _

theorem barTop_ofBase (u : AetherExt K δ) : barTop δ (jTop δ u) = jTop δ (deck K δ u) :=
  AdjoinRoot.lift_of _

/-- Bar is an involution on the half step: `bar (bar s) = s`. -/
theorem barTop_barTop_root : barTop δ (barTop δ (sTop δ)) = sTop δ := by
  rw [barTop_root, map_mul, barTop_root, barTop_ofBase, bar_qi, mul_assoc, ← map_mul,
    mul_comm Qi, q_mul_qi, map_one, mul_one]

/-- `s · bar s = 1`: the half step and its bar image return to `R[q]`, indeed to `1`. -/
theorem sTop_mul_bar : sTop δ * barTop δ (sTop δ) = 1 := by
  rw [barTop_root]; exact sTop_mul_inv δ

/-- **`R[q]` embeds in `R[√q]`** (any nontrivial commutative `K`). -/
theorem of_injective_top [Nontrivial K] : Function.Injective (jTop δ) := by
  have hm : (X ^ 2 - C (qRoot δ) : (AetherExt K δ)[X]).Monic := monic_X_pow_sub_C _ two_ne_zero
  have hnt : Nontrivial (AetherExt K δ) := ⟨⟨0, 1, by
    intro h; have := congrArg AetherExt.fst h; simp at this⟩⟩
  rw [injective_iff_map_eq_zero]
  intro a ha
  rw [jTop, ← AdjoinRoot.mk_C] at ha
  have h := congrArg (AdjoinRoot.modByMonicHom hm) ha
  rw [map_zero, AdjoinRoot.modByMonicHom_mk] at h
  rw [(modByMonic_eq_self_iff hm).mpr] at h
  · simpa using h
  · rw [degree_X_pow_sub_C (by norm_num)]
    exact lt_of_le_of_lt degree_C_le (by norm_num)

end Top

/-! ### The q-integers as Chebyshev values, and the Coulomb field of the Bohr balance -/

/-- `chebU` commutes with ring maps. -/
theorem chebU_map {L : Type*} [CommRing L] (f : K →+* L) (n : ℕ) :
    f (chebU δ n) = chebU (f δ) n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n, ih with
    | 0, _ => simp [chebU]
    | 1, _ => simp [chebU]
    | n + 2, ih =>
      simp only [chebU, map_sub, map_mul]
      rw [ih (n + 1) (by omega), ih n (by omega)]

/-- **`[n]_q` is the Chebyshev value of the vacuum ring:** in `k[q]`,
`ι (chebU δ n) = Σ_{j<n} q^{n−1−j} q^{−j}` and `(q − q⁻¹) · ι (chebU δ n) = qⁿ − q⁻ⁿ`. -/
theorem qint_eq_chebU (n : ℕ) :
    ι (chebU δ n) = balancedLaurentSum Q Qi n ∧ (Q - Qi) * ι (chebU δ n) = Q ^ n - Qi ^ n := by
  rw [chebU_map, ← q_add_qi δ]
  exact (cheb_pullback_specialization (q_mul_qi δ) n).2

/-- **The Coulomb field of the Bohr balance from the vacuum-ring charge premise.**  If
`[9][10] α = q⁻¹` with `[9][10]` a non-zero-divisor, `c (q − 1) = 1`, and the vacuum-ring premise
`[9][10] e₀² = ħc` holds, then `κ = e₀² · ħ_q c_q` satisfies `κ = α · ħc`. -/
theorem coulomb_of_chargeVacuum (e0sq hbarc : K) (h : CoulombChargeVacuum δ e0sq hbarc)
    (α c : AetherExt K δ) (hα : ι (chebU δ 9 * chebU δ 10) * α = Qi)
    (hreg : ∀ x : AetherExt K δ, ι (chebU δ 9 * chebU δ 10) * x = 0 → x = 0)
    (hc : c * (Q - 1) = 1) :
    ι e0sq * ((1 - Qi) * c) = α * ι hbarc := by
  apply sub_eq_zero.mp
  apply hreg
  have hk := kappa_of_charge δ e0sq hbarc h c hc
  linear_combination hk - ι hbarc * hα

/-- **The Bohr scale hypotheses over `k[q]`**, with the Coulomb field supplied by the vacuum-ring
charge premise: `κ = e₀² ħ_q c_q` and `coulomb : κ = α ħ c` with `ħ c = ħ · c` in the vacuum ring. -/
noncomputable def bohrScaleHypotheses_of_chargeVacuum (e0sq hbar cl : K)
    (h : CoulombChargeVacuum δ e0sq (hbar * cl))
    (α c τ mass : AetherExt K δ) (hα : ι (chebU δ 9 * chebU δ 10) * α = Qi)
    (hreg : ∀ x : AetherExt K δ, ι (chebU δ 9 * chebU δ 10) * x = 0 → x = 0)
    (hc : c * (Q - 1) = 1) (hu : IsUnit (ι hbar))
    (hkin : 2 * mass * τ = ι hbar ^ 2) :
    QOU.Observations.BohrModel.BohrScaleHypotheses (AetherExt K δ) where
  τ := τ
  κ := ι e0sq * ((1 - Qi) * c)
  mass := mass
  hbar := ι hbar
  c := ι cl
  α := α
  hbar_unit := hu
  kinetic := hkin
  coulomb := by
    rw [coulomb_of_chargeVacuum δ e0sq (hbar * cl) h α c hα hreg hc, map_mul, mul_assoc]

end QOU.Observations.CoulombVacuumRing
