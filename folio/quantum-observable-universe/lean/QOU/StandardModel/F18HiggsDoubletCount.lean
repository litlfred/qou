import Mathlib.Tactic

/-!
# F18: the number of Higgs doublets from the carrier budget, and what it needs

Row F18 of the F table gives `N_H = 1` from a triangle `T(B(N_g, N_H)) = -1320 (N_H - 1)`
whose weights are built from the `N_H = 1` slopes, so the step is circular. This file tests
four structural routes and proves what is clean. No measured value enters; everything is over
`ℕ`, `ℤ` or a commutative ring, with no division, `Matrix`, `LinearMap` or `sorry`.

## Route 1: the electroweak carrier budget (conditional)

* `twoGenus p k = pk - p - k + 2 - gcd(p,k)` is twice the Seifert genus of `T(p,k)` (its fibre
  is the Milnor fibre of `x^p - y^k`). `window_bound`: `2g ≤ 6` with `2 ≤ p ≤ k` forces `k ≤ 8`.
* **1A (restated N12, count three).** With `W = T(2,4)`, `Z = T(2,6)` and total genus `6`, the
  third carrier is one of `T(2,7), T(2,8), T(3,4), T(4,4)` (`third_carrier_cases`). The doublet
  carriers among them (an even number `2N` of components, one per weight of `V`) are `T(2,8)`
  with `N = 1` and `T(4,4)` with `N = 2` (`doublet_third_carrier`). So count three, total six and
  the window leave `N_H ∈ {1, 2}`; the two-component rule gives `N_H = 1`
  (`two_component_forces_one`), and it is needed (`t44_two_doublets_admissible`).
* **1B (budget with multiplicity).** If every carrier copy counts in the total `6`, distinct
  species have distinct positive genera, and `W`, `Z` and the scalar doublet are present, then
  every multiplicity is `1` (`multiplicities_all_one`), and any fourth carrier, new species or copy, breaks the budget
  (`no_fourth_carrier`). Read on the *set* of genera, a second copy of the doublet's carrier is
  invisible (`set_budget_blind_to_copies`).
* Maximality without the count does not help: on the Lucas witness the partition `{3,3}`
  beats `{1,2,3}` (`count_free_maximiser_is_three_three`).

## Route 2: multiplicity of `V` in `Λ^* 5` (conditional)

Strands `0,1,2` are colour (`6Y = -2`), `3,4` weak (`6Y = +3`, from `3 y_W + 2 y_V = 0`). Exactly two
subsets of the five strands have one weak strand and `6Y = +3` (`lambda5_doublet_plus`), and both are
colour singlets: one doublet. This bounds `N_H` only under the premise that the scalar is the `V`
summand of the single generating object.

## Route 3: axiom 3(b) (conditional)

`fibre_rank_forces_one`: if all `N` doublets sit in the fundamental fibre, its rank `2N ≤ 2` forces
`N = 1`. A doublet added as a separate generator is not constrained.

## Route 4: anomalies (fails)

`anomaly_ignores_scalars`: an anomaly sum over the fermions of a field list is unchanged by appending
scalars. The one-generation sums vanish (`one_generation_anomaly_free`), with no `N_H` in them.
-/

namespace QOU.StandardModel.F18HiggsDoubletCount

/-! ## 1. Torus-link genus -/

/-- Twice the Seifert genus of the torus link `T(p,k)`: `2g = 2 - χ - c` with `χ = p + k - pk`
and `c = gcd(p,k)` components. -/
def twoGenus (p k : ℕ) : ℤ := (p : ℤ) * k - p - k + 2 - (Nat.gcd p k : ℤ)

/-- Number of components of `T(p,k)`. -/
def comps (p k : ℕ) : ℕ := Nat.gcd p k

theorem twoGenus_values :
    twoGenus 2 4 = 2 ∧ twoGenus 2 6 = 4 ∧ twoGenus 2 8 = 6 ∧ twoGenus 4 4 = 6 ∧
      twoGenus 2 7 = 6 ∧ twoGenus 3 4 = 6 := by
  unfold twoGenus; norm_num

theorem comps_values : comps 2 8 = 2 ∧ comps 4 4 = 4 ∧ comps 2 7 = 1 ∧ comps 3 4 = 1 := by
  unfold comps; norm_num

/-- `2g ≥ (p - 1)(k - 2)`, so genus at most `3` with `2 ≤ p ≤ k` forces `k ≤ 8`. -/
theorem window_bound {p k : ℕ} (hp : 2 ≤ p) (hpk : p ≤ k) (h : twoGenus p k ≤ 6) : k ≤ 8 := by
  unfold twoGenus at h
  have hg : (Nat.gcd p k : ℤ) ≤ p := by
    exact_mod_cast Nat.gcd_le_left k (by omega)
  have hp' : (2 : ℤ) ≤ p := by exact_mod_cast hp
  have hk' : (p : ℤ) ≤ k := by exact_mod_cast hpk
  have : (k : ℤ) ≤ 8 := by nlinarith
  exact_mod_cast this

/-! ### 1A. Count three (restated N12) -/

/-- **Third carrier.** With `W = T(2,4)` and `Z = T(2,6)`, a third torus-link carrier
`T(p,k)` (`2 ≤ p ≤ k`) bringing the total genus to `6` is one of four links. -/
theorem third_carrier_cases {p k : ℕ} (hp : 2 ≤ p) (hpk : p ≤ k)
    (htot : twoGenus 2 4 + twoGenus 2 6 + twoGenus p k = 2 * 6) :
    (p = 2 ∧ k = 7) ∨ (p = 2 ∧ k = 8) ∨ (p = 3 ∧ k = 4) ∨ (p = 4 ∧ k = 4) := by
  have h6 : twoGenus p k = 6 := by
    have := twoGenus_values; linarith [this.1, this.2.1]
  have hk := window_bound hp hpk h6.le
  have hp8 : p ≤ 8 := le_trans hpk hk
  interval_cases p <;> interval_cases k <;> simp_all [twoGenus]

/-- A carrier carries `N` doublets when it has `2N` components, one per weight of `V`. -/
def CarriesDoublets (p k N : ℕ) : Prop := 1 ≤ N ∧ comps p k = 2 * N

/-- **Doublet carriers of genus 3.** Among the third carriers, `T(2,8)` carries one doublet and
`T(4,4)` carries two; the two knots carry none. -/
theorem doublet_third_carrier {p k N : ℕ} (hp : 2 ≤ p) (hpk : p ≤ k)
    (htot : twoGenus 2 4 + twoGenus 2 6 + twoGenus p k = 2 * 6) (hN : CarriesDoublets p k N) :
    (p = 2 ∧ k = 8 ∧ N = 1) ∨ (p = 4 ∧ k = 4 ∧ N = 2) := by
  obtain ⟨hN1, hc⟩ := hN
  rcases third_carrier_cases hp hpk htot with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
    simp [comps] at hc <;> omega

/-- **The two-component rule forces one doublet.** With the third carrier two-component, it is
`T(2,8)` and carries exactly one doublet. -/
theorem two_component_forces_one {p k N : ℕ} (hp : 2 ≤ p) (hpk : p ≤ k)
    (htot : twoGenus 2 4 + twoGenus 2 6 + twoGenus p k = 2 * 6) (hN : CarriesDoublets p k N)
    (h2 : comps p k = 2) : p = 2 ∧ k = 8 ∧ N = 1 := by
  rcases doublet_third_carrier hp hpk htot hN with h | ⟨rfl, rfl, rfl⟩
  · exact h
  · simp [comps] at h2

/-- **The two-component rule is needed:** `T(4,4)` has genus `3`, total `6` with `W` and `Z`, and
carries two doublets. -/
theorem t44_two_doublets_admissible :
    twoGenus 2 4 + twoGenus 2 6 + twoGenus 4 4 = 2 * 6 ∧ CarriesDoublets 4 4 2 := by
  refine ⟨by unfold twoGenus; norm_num, by norm_num, by unfold comps; norm_num⟩

/-! ### 1B. Budget counted with multiplicity -/

/-- **Every multiplicity is one.** Three species with pairwise distinct positive genera
`gW, gZ, gH`, each present (`n ≥ 1`), with the total genus counted over every carrier copy equal
to `6`: then `nW = nZ = nH = 1`. No count three, no maximality and no window is used. -/
theorem multiplicities_all_one {gW gZ gH nW nZ nH : ℕ}
    (hW : 1 ≤ gW) (hZ : 1 ≤ gZ) (hH : 1 ≤ gH)
    (hWZ : gW ≠ gZ) (hWH : gW ≠ gH) (hZH : gZ ≠ gH)
    (hnW : 1 ≤ nW) (hnZ : 1 ≤ nZ) (hnH : 1 ≤ nH)
    (hbud : nW * gW + nZ * gZ + nH * gH = 6) :
    nW = 1 ∧ nZ = 1 ∧ nH = 1 := by
  have aW : gW ≤ nW * gW := Nat.le_mul_of_pos_left gW hnW
  have aZ : gZ ≤ nZ * gZ := Nat.le_mul_of_pos_left gZ hnZ
  have aH : gH ≤ nH * gH := Nat.le_mul_of_pos_left gH hnH
  have hs : 6 ≤ gW + gZ + gH := by omega
  have eW : nW * gW = 1 * gW := by omega
  have eZ : nZ * gZ = 1 * gZ := by omega
  have eH : nH * gH = 1 * gH := by omega
  exact ⟨Nat.eq_of_mul_eq_mul_right (by omega) eW, Nat.eq_of_mul_eq_mul_right (by omega) eZ,
    Nat.eq_of_mul_eq_mul_right (by omega) eH⟩

/-- Under the same premises the genera are `{1,2,3}`. -/
theorem genera_initial_segment {gW gZ gH : ℕ}
    (hW : 1 ≤ gW) (hZ : 1 ≤ gZ) (hH : 1 ≤ gH)
    (hWZ : gW ≠ gZ) (hWH : gW ≠ gH) (hZH : gZ ≠ gH) (hbud : gW + gZ + gH = 6) :
    gW ≤ 3 ∧ gZ ≤ 3 ∧ gH ≤ 3 := by omega

/-- **No fourth carrier.** Three carriers of pairwise distinct positive genera already use the
whole budget: any further carrier of positive genus, whether a new species or a second copy of an
existing one (such as a second doublet carrier), takes the total above `6`. -/
theorem no_fourth_carrier {a b c e : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (hc : 1 ≤ c) (he : 1 ≤ e)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : 6 < a + b + c + e := by omega

/-- **The set reading is blind to copies.** The genus *set* `{1,2,3}` has total `6` whatever the
number of copies of the genus-3 carrier, while two copies count `9` with multiplicity. -/
theorem set_budget_blind_to_copies :
    (({1, 2, 3} : Finset ℕ).sum id = 6) ∧ 1 * 1 + 1 * 2 + 2 * 3 = 9 := by decide

/-! ### Maximality without the count -/

/-- The Lucas even-twist trace at `d = 3`: `f k = q^{2k} + q^{-2k}` with `q² + q⁻² = 7`. -/
def lucas : ℕ → ℤ
  | 0 => 2
  | 1 => 7
  | (n + 2) => 7 * lucas (n + 1) - lucas n

theorem lucas_values : lucas 2 = 47 ∧ lucas 3 = 322 ∧ lucas 4 = 2207 := by decide

/-- **Count-free maximality picks `{3,3}`.** Over partitions of `6` with parts in `[1,3]` (genus `g`
at index `g + 1`), two genus-3 carriers beat `{1,2,3}`; maximality alone does not exclude a second
genus-3 carrier. -/
theorem count_free_maximiser_is_three_three :
    lucas 2 + lucas 3 + lucas 4 < lucas 4 + lucas 4 := by decide

/-! ## 2. Multiplicity of the doublet in `Λ^* 5` -/

/-- Number of weak strands (`3, 4`) in a subset of the five strands. -/
def weakCount (S : Finset (Fin 5)) : ℕ := (S.filter (fun i => 3 ≤ i.val)).card

/-- Number of colour strands (`0, 1, 2`). -/
def colourCount (S : Finset (Fin 5)) : ℕ := (S.filter (fun i => i.val < 3)).card

/-- Six times the hypercharge of `Λ^S`: colour strands `-2`, weak strands `+3`. -/
def y6 (S : Finset (Fin 5)) : ℤ := 3 * (weakCount S : ℤ) - 2 * (colourCount S : ℤ)

/-- **One doublet at `6Y = +3`.** Exactly two states of `Λ^* 5` have one weak strand and
`6Y = +3`; both are colour singlets (no colour strand). -/
theorem lambda5_doublet_plus :
    ((Finset.univ : Finset (Finset (Fin 5))).filter
      (fun S => weakCount S = 1 ∧ y6 S = 3)).card = 2 ∧
    ∀ S : Finset (Fin 5), weakCount S = 1 → y6 S = 3 → colourCount S = 0 := by
  refine ⟨by decide, ?_⟩
  intro S _ h
  unfold y6 at h
  omega

/-- The conjugate doublet (`6Y = -3`, the lepton doublet in `Λ⁴ 5`) also occurs once. -/
theorem lambda5_doublet_minus :
    ((Finset.univ : Finset (Finset (Fin 5))).filter
      (fun S => weakCount S = 1 ∧ y6 S = -3)).card = 2 := by decide

/-! ## 3. Axiom 3(b) -/

/-- **Fibre rank.** If `N ≥ 1` doublets of rank two all sit in the fundamental fibre, and that
fibre has rank at most two (condition 3(b)), then `N = 1`. -/
theorem fibre_rank_forces_one {N : ℕ} (h1 : 1 ≤ N) (h : 2 * N ≤ 2) : N = 1 := by omega

/-! ## 4. Anomalies do not see scalars -/

/-- A field: spin (fermion or not), a multiplicity (colour × weak dimension) and `6Y`. -/
structure Field where
  fermion : Bool
  mult : ℤ
  y6 : ℤ

/-- Cubic hypercharge anomaly, summed over the fermions of a list. -/
def anomY3 : List Field → ℤ
  | [] => 0
  | f :: fs => (if f.fermion then f.mult * f.y6 ^ 3 else 0) + anomY3 fs

/-- **Scalars do not enter.** Appending any list of scalars leaves the anomaly unchanged. -/
theorem anomaly_ignores_scalars (fs ss : List Field) (hs : ∀ s ∈ ss, s.fermion = false) :
    anomY3 (fs ++ ss) = anomY3 fs := by
  induction fs with
  | nil =>
    simp only [List.nil_append]
    induction ss with
    | nil => rfl
    | cons s ss ih =>
      simp only [anomY3, hs s List.mem_cons_self]
      simp only [Bool.false_eq_true, ↓reduceIte, zero_add]
      exact ih (fun t ht => hs t (List.mem_cons_of_mem s ht))
  | cons f fs ih => simp [anomY3, ih]

/-- One generation of left-handed Weyl fermions, in `6Y` units: `Q (3,2) 1`, `u^c (3̄,1) -4`,
`d^c (3̄,1) 2`, `L (1,2) -3`, `e^c (1,1) 6`. -/
theorem one_generation_anomaly_free :
    -- `Y³`
    6 * 1 ^ 3 + 3 * (-4) ^ 3 + 3 * 2 ^ 3 + 2 * (-3) ^ 3 + 1 * 6 ^ 3 = (0 : ℤ) ∧
    -- `Y · SU(2)²` (doublets only, colour weight)
    3 * 1 + 1 * (-3) = (0 : ℤ) ∧
    -- `Y · SU(3)²` (triplets only, weak weight)
    2 * 1 + (-4) + 2 = (0 : ℤ) ∧
    -- `Y · grav`
    6 * 1 + 3 * (-4) + 3 * 2 + 2 * (-3) + 6 = (0 : ℤ) := by norm_num

/-- The doublet scalar of any multiplicity `N` adds nothing to the cubic anomaly. -/
theorem higgs_copies_anomaly_neutral (fs : List Field) (N : ℕ) :
    anomY3 (fs ++ List.replicate N ⟨false, 2, 3⟩) = anomY3 fs :=
  anomaly_ignores_scalars fs _ (fun s hs => by rw [List.eq_of_mem_replicate hs])

end QOU.StandardModel.F18HiggsDoubletCount

