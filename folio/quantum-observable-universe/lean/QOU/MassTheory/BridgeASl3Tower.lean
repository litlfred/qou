import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

/-!
# Bridge A, colour sector: the `𝔰𝔩₃` (`A₂`) quotient of the Hecke tower

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §2f (bean `qou-xp08`). The `𝔰𝔩₂`
analogue is `QOU.MassTheory.BridgeAP1FromAether`. Pure algebra over a commutative ring `R` with
`q qi = 1` (stage T2): no field, no division, no module, no coordinate matrix. The coordinate
realisation (the Jimbo representation on `(R³)^{⊗n}`) and the Markov trace read through it are in
`HeckeTemperleyLieb.Sl3JimboTower`.

**Results.**

* `alt4`, `alt4'`, `alt4_eq`: the four-strand `q`-antisymmetriser `Alt₄ = Σ_{w ∈ S₄} q̄^{ℓ(w)} T_w`
  (`q̄ = −qi`) as two coset expansions, over `S₄/S_{1,2,3}` and over `S₄/S_{0,1,2}`, which agree
  by twelve braid-word identities (`w1` … `w12`).
* `alt4_factor`, `alt4_absorb`: every `Fᵢ = 1 + q̄σᵢ` is a right factor of `Alt₄`, so
  `Alt₄(σᵢ + qi) = 0`, `i = 0, 1, 2`.
* **`alt4_eq_zero_of_columns`**: in any `R`-algebra `A`, a map `ρ : H₄ → A` kills `Alt₄` as soon
  as `A` has a separating family of "columns" `u c`, indexed by colourings of four strands in three
  colours, on which `ρ(σᵢ)` acts by `q` when strands `i, i+1` share a colour and by
  `a · u c + u (swapᵢ c)` otherwise. Equal neighbours die on a factor `Fᵢ`; zero columns survive
  adjacent swaps by absorption; and four strands in three colours reach equal neighbours in at
  most two swaps (`adjEq_within_two_swaps`, by `decide`). No `[2]` is cancelled.
* `A2Quot R q qi m = H_{m+4}(q)/⟨Alt₄⟩`, the **`A₂` quotient tower**; the inclusion descends
  (`a2Embed`), and every algebra map killing `Alt₄` factors through it (`a2Lift`).
* Weights: `1 + q² + q⁴ = q²[3]` (`qDimPoly_three_eq_qint`), `[3] z₊ = q³`, `[3] z₋ = qi³`
  (`markov_params_sl3`), and the two-strand block weights `[2]e₂`, `[2]h₂` at `(1, q², q⁴)`
  (`twoStrand_block_weights`).

**Cited, not proved.** `ker ρ₃ = ⟨Alt₄⟩` and the identification of `A2Quot` with Kuperberg's `A₂`
web algebra (Kuperberg, CMP 180 (1996); Härterich, Arch. Math. 72 (1999); Du–Parshall–Scott,
CMP 195 (1998)); the block weights `s_λ(1, q², q⁴)` for every diagram with at most three rows
(Wenzl, Invent. Math. 92 (1988)).
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace QOU.MassTheory.BridgeASl3Tower

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

section Words

variable {R : Type*} [CommRing R] (q qi : R)

local notation "s" => Hecke.σ R q qi 3

theorem c20 (X : Hecke R q qi 3) : s 2 * (s 0 * X) = s 0 * (s 2 * X) := by
  rw [← mul_assoc, Hecke.σ_commute R q qi 3 2 0 (by decide), mul_assoc]

theorem b01 (X : Hecke R q qi 3) : s 0 * (s 1 * (s 0 * X)) = s 1 * (s 0 * (s 1 * X)) := by
  have h : s 0 * s 1 * s 0 = s 1 * s 0 * s 1 := Hecke.σ_braid R q qi 3 0 (by decide)
  calc s 0 * (s 1 * (s 0 * X)) = (s 0 * s 1 * s 0) * X := by simp only [mul_assoc]
    _ = (s 1 * s 0 * s 1) * X := by rw [h]
    _ = _ := by simp only [mul_assoc]

theorem b12 (X : Hecke R q qi 3) : s 1 * (s 2 * (s 1 * X)) = s 2 * (s 1 * (s 2 * X)) := by
  have h : s 1 * s 2 * s 1 = s 2 * s 1 * s 2 := Hecke.σ_braid R q qi 3 1 (by decide)
  calc s 1 * (s 2 * (s 1 * X)) = (s 1 * s 2 * s 1) * X := by simp only [mul_assoc]
    _ = (s 2 * s 1 * s 2) * X := by rw [h]
    _ = _ := by simp only [mul_assoc]


/-! The twelve braid-word identities that match the two coset expansions of the
antisymmetriser (each is a word of `S₄` written two ways). -/

theorem w1 (X : Hecke R q qi 3) : s 2 * (s 1 * (s 2 * X)) = s 1 * (s 2 * (s 1 * X)) :=
  (b12 q qi X).symm

theorem w2 (X : Hecke R q qi 3) : s 0 * (s 2 * X) = s 2 * (s 0 * X) := (c20 q qi X).symm

theorem w3 (X : Hecke R q qi 3) : s 0 * (s 2 * (s 1 * X)) = s 2 * (s 0 * (s 1 * X)) :=
  w2 q qi _

theorem w4 (X : Hecke R q qi 3) :
    s 0 * (s 2 * (s 1 * (s 2 * X))) = s 0 * (s 1 * (s 2 * (s 1 * X))) := by
  rw [w1]

theorem w5 (X : Hecke R q qi 3) : s 1 * (s 0 * (s 2 * X)) = s 1 * (s 2 * (s 0 * X)) := by
  rw [w2]

theorem w6 (X : Hecke R q qi 3) :
    s 1 * (s 0 * (s 1 * (s 2 * X))) = s 0 * (s 1 * (s 2 * (s 0 * X))) := by
  rw [← b01, w2]

theorem w7 (X : Hecke R q qi 3) :
    s 1 * (s 0 * (s 2 * (s 1 * X))) = s 1 * (s 2 * (s 0 * (s 1 * X))) := by
  rw [w3]

theorem w8 (X : Hecke R q qi 3) :
    s 1 * (s 0 * (s 2 * (s 1 * (s 2 * X)))) = s 0 * (s 1 * (s 2 * (s 0 * (s 1 * X)))) := by
  rw [w4, ← b01, w3]

theorem w9 (X : Hecke R q qi 3) :
    s 2 * (s 1 * (s 0 * (s 2 * X))) = s 1 * (s 2 * (s 1 * (s 0 * X))) := by
  rw [w2, ← b12]

theorem w10 (X : Hecke R q qi 3) :
    s 2 * (s 1 * (s 0 * (s 1 * (s 2 * X)))) = s 0 * (s 1 * (s 2 * (s 1 * (s 0 * X)))) := by
  rw [← b01, w2, c20, ← b12]

theorem w11 (X : Hecke R q qi 3) :
    s 2 * (s 1 * (s 0 * (s 2 * (s 1 * X)))) = s 1 * (s 2 * (s 1 * (s 0 * (s 1 * X)))) := by
  rw [w3, ← b12]

theorem w12 (X : Hecke R q qi 3) :
    s 2 * (s 1 * (s 0 * (s 2 * (s 1 * (s 2 * X))))) =
      s 0 * (s 1 * (s 2 * (s 1 * (s 0 * (s 1 * X))))) := by
  rw [w1, w10]

end Words


section Antisymmetriser

variable {R : Type*} [CommRing R] (q qi : R)

local notation "s" => Hecke.σ R q qi 3

/-- The two-strand factor `Fᵢ = 1 + q̄ σᵢ`, `q̄ = −qi`: the antisymmetriser of strands `i, i+1`. -/
def F (i : Fin 3) : Hecke R q qi 3 := 1 - qi • s i

/-- The `q`-antisymmetriser of strands `1, 2, 3`, written with right factor `F₂`. -/
def A123 : Hecke R q qi 3 := (1 - qi • s 1 + qi ^ 2 • (s 2 * s 1)) * F q qi 2

/-- The same element written with right factor `F₁`. -/
def A123' : Hecke R q qi 3 := (1 - qi • s 2 + qi ^ 2 • (s 1 * s 2)) * F q qi 1

/-- The `q`-antisymmetriser of strands `0, 1, 2`, written with right factor `F₁`. -/
def A012 : Hecke R q qi 3 := (1 - qi • s 0 + qi ^ 2 • (s 1 * s 0)) * F q qi 1

/-- The same element written with right factor `F₀`. -/
def A012' : Hecke R q qi 3 := (1 - qi • s 1 + qi ^ 2 • (s 0 * s 1)) * F q qi 0

/-- **The four-strand `q`-antisymmetriser** `Alt₄ = Σ_{w ∈ S₄} q̄^{ℓ(w)} T_w`, as the left coset
sum over `S₄ / S_{1,2,3}` times `A123`. -/
def alt4 : Hecke R q qi 3 :=
  (1 - qi • s 0 + qi ^ 2 • (s 1 * s 0) - qi ^ 3 • (s 2 * (s 1 * s 0))) * A123 q qi

/-- The same sum over `S₄ / S_{0,1,2}` times `A012`. -/
def alt4' : Hecke R q qi 3 :=
  (1 - qi • s 2 + qi ^ 2 • (s 1 * s 2) - qi ^ 3 • (s 0 * (s 1 * s 2))) * A012 q qi

theorem A123_eq : A123 q qi = A123' q qi := by
  have e : s 2 * (s 1 * s 2) = s 1 * (s 2 * s 1) := by simpa only [mul_one] using w1 q qi 1
  have key : A123 q qi - A123' q qi = (-qi) ^ 3 • (s 2 * (s 1 * s 2) - s 1 * (s 2 * s 1)) := by
    unfold A123 A123' F
    simp only [mul_add, add_mul, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, smul_smul,
      one_mul, mul_one, mul_assoc]
    module
  rw [← sub_eq_zero, key, e, sub_self, smul_zero]

theorem A012_eq : A012 q qi = A012' q qi := by
  have e : s 1 * (s 0 * s 1) = s 0 * (s 1 * s 0) := by
    simpa only [mul_one] using (b01 q qi 1).symm
  have key : A012 q qi - A012' q qi = (-qi) ^ 3 • (s 1 * (s 0 * s 1) - s 0 * (s 1 * s 0)) := by
    unfold A012 A012' F
    simp only [mul_add, add_mul, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, smul_smul,
      one_mul, mul_one, mul_assoc]
    module
  rw [← sub_eq_zero, key, e, sub_self, smul_zero]

/-- **The two coset expansions agree** (twelve braid-word identities). -/
theorem alt4_eq : alt4 q qi = alt4' q qi := by
  have e1 : s 2 * (s 1 * (s 2)) - s 1 * (s 2 * (s 1)) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w1 q qi 1)
  have e2 : s 0 * (s 2) - s 2 * (s 0) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w2 q qi 1)
  have e3 : s 0 * (s 2 * (s 1)) - s 2 * (s 0 * (s 1)) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w3 q qi 1)
  have e4 : s 0 * (s 2 * (s 1 * (s 2))) - s 0 * (s 1 * (s 2 * (s 1))) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w4 q qi 1)
  have e5 : s 1 * (s 0 * (s 2)) - s 1 * (s 2 * (s 0)) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w5 q qi 1)
  have e6 : s 1 * (s 0 * (s 1 * (s 2))) - s 0 * (s 1 * (s 2 * (s 0))) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w6 q qi 1)
  have e7 : s 1 * (s 0 * (s 2 * (s 1))) - s 1 * (s 2 * (s 0 * (s 1))) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w7 q qi 1)
  have e8 : s 1 * (s 0 * (s 2 * (s 1 * (s 2)))) - s 0 * (s 1 * (s 2 * (s 0 * (s 1)))) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w8 q qi 1)
  have e9 : s 2 * (s 1 * (s 0 * (s 2))) - s 1 * (s 2 * (s 1 * (s 0))) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w9 q qi 1)
  have e10 : s 2 * (s 1 * (s 0 * (s 1 * (s 2)))) - s 0 * (s 1 * (s 2 * (s 1 * (s 0)))) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w10 q qi 1)
  have e11 : s 2 * (s 1 * (s 0 * (s 2 * (s 1)))) - s 1 * (s 2 * (s 1 * (s 0 * (s 1)))) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w11 q qi 1)
  have e12 : s 2 * (s 1 * (s 0 * (s 2 * (s 1 * (s 2))))) - s 0 * (s 1 * (s 2 * (s 1 * (s 0 * (s 1))))) = 0 :=
    sub_eq_zero.mpr (by simpa only [mul_one] using w12 q qi 1)
  have key : alt4 q qi - alt4' q qi =
        (-qi) ^ 3 • (s 2 * (s 1 * (s 2)) - s 1 * (s 2 * (s 1))) +
        (-qi) ^ 2 • (s 0 * (s 2) - s 2 * (s 0)) +
        (-qi) ^ 3 • (s 0 * (s 2 * (s 1)) - s 2 * (s 0 * (s 1))) +
        (-qi) ^ 4 • (s 0 * (s 2 * (s 1 * (s 2))) - s 0 * (s 1 * (s 2 * (s 1)))) +
        (-qi) ^ 3 • (s 1 * (s 0 * (s 2)) - s 1 * (s 2 * (s 0))) +
        (-qi) ^ 4 • (s 1 * (s 0 * (s 1 * (s 2))) - s 0 * (s 1 * (s 2 * (s 0)))) +
        (-qi) ^ 4 • (s 1 * (s 0 * (s 2 * (s 1))) - s 1 * (s 2 * (s 0 * (s 1)))) +
        (-qi) ^ 5 • (s 1 * (s 0 * (s 2 * (s 1 * (s 2)))) - s 0 * (s 1 * (s 2 * (s 0 * (s 1))))) +
        (-qi) ^ 4 • (s 2 * (s 1 * (s 0 * (s 2))) - s 1 * (s 2 * (s 1 * (s 0)))) +
        (-qi) ^ 5 • (s 2 * (s 1 * (s 0 * (s 1 * (s 2)))) - s 0 * (s 1 * (s 2 * (s 1 * (s 0))))) +
        (-qi) ^ 5 • (s 2 * (s 1 * (s 0 * (s 2 * (s 1)))) - s 1 * (s 2 * (s 1 * (s 0 * (s 1))))) +
        (-qi) ^ 6 • (s 2 * (s 1 * (s 0 * (s 2 * (s 1 * (s 2))))) - s 0 * (s 1 * (s 2 * (s 1 * (s 0 * (s 1)))))) := by
    unfold alt4 alt4' A123 A012 F
    simp only [mul_add, add_mul, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, smul_smul,
      one_mul, mul_one, mul_assoc]
    module
  rw [← sub_eq_zero, key]
  simp only [e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, smul_zero, add_zero]

end Antisymmetriser

section Absorb

variable {R : Type*} [CommRing R] {q qi : R}

local notation "s" => Hecke.σ R q qi 3

/-- `Fᵢ (σᵢ + qi) = 0`: the two-strand antisymmetriser absorbs `σᵢ` as `−qi`. -/
theorem F_mul_absorb (hqi : q * qi = 1) (i : Fin 3) : F q qi i * (s i + qi • 1) = 0 := by
  have hq := Hecke.σ_quadratic_qou R q qi 3 hqi i
  have h1 : qi * q = 1 := by rw [mul_comm]; exact hqi
  unfold F
  calc (1 - qi • s i) * (s i + qi • 1)
      = s i + qi • 1 - qi • (s i * s i) - (qi * qi) • s i := by
        simp only [sub_mul, mul_add, one_mul, smul_mul_assoc, mul_smul_comm, mul_one, smul_smul]
        module
    _ = (1 - qi * q) • s i := by rw [hq]; module
    _ = 0 := by rw [h1, sub_self, zero_smul]

/-- `Alt₄` with right factor `F₀`. -/
theorem alt4_factor0 : alt4 q qi =
    ((1 - qi • s 2 + qi ^ 2 • (s 1 * s 2) - qi ^ 3 • (s 0 * (s 1 * s 2))) *
      (1 - qi • s 1 + qi ^ 2 • (s 0 * s 1))) * F q qi 0 := by
  rw [alt4_eq, alt4', A012_eq, A012', mul_assoc]

/-- `Alt₄` with right factor `F₁`. -/
theorem alt4_factor1 : alt4 q qi =
    ((1 - qi • s 0 + qi ^ 2 • (s 1 * s 0) - qi ^ 3 • (s 2 * (s 1 * s 0))) *
      (1 - qi • s 2 + qi ^ 2 • (s 1 * s 2))) * F q qi 1 := by
  rw [alt4, A123_eq, A123', mul_assoc]

/-- `Alt₄` with right factor `F₂`. -/
theorem alt4_factor2 : alt4 q qi =
    ((1 - qi • s 0 + qi ^ 2 • (s 1 * s 0) - qi ^ 3 • (s 2 * (s 1 * s 0))) *
      (1 - qi • s 1 + qi ^ 2 • (s 2 * s 1))) * F q qi 2 := by
  rw [alt4, A123, mul_assoc]

/-- Every adjacent pair is a right factor of `Alt₄`. -/
theorem alt4_factor (i : Fin 3) : ∃ Y : Hecke R q qi 3, alt4 q qi = Y * F q qi i := by
  fin_cases i
  · exact ⟨_, alt4_factor0⟩
  · exact ⟨_, alt4_factor1⟩
  · exact ⟨_, alt4_factor2⟩

/-- **`Alt₄` absorbs every generator on the right:** `Alt₄ σᵢ = −qi · Alt₄`. -/
theorem alt4_absorb (hqi : q * qi = 1) (i : Fin 3) : alt4 q qi * (s i + qi • 1) = 0 := by
  obtain ⟨Y, hY⟩ := alt4_factor (q := q) (qi := qi) i
  rw [hY, mul_assoc, F_mul_absorb hqi, mul_zero]

end Absorb

section Swaps

variable {n d : ℕ}

/-- Swap the colours of strands `k, k+1`. -/
def swapAt (k : Fin n) (c : ColorConfig n d) : ColorConfig n d :=
  updatePair k c (c k.succ, c k.castSucc)

theorem updatePair_self (k : Fin n) (c : ColorConfig n d) :
    updatePair k c (c k.castSucc, c k.succ) = c :=
  eq_updatePair_of_agreeOffPair k (fun _ _ _ => rfl)

theorem swapAt_swapAt (k : Fin n) (c : ColorConfig n d) : swapAt k (swapAt k c) = c := by
  have hne : k.succ ≠ k.castSucc := (Fin.castSucc_lt_succ k).ne'
  ext m
  simp only [swapAt, updatePair]
  by_cases h1 : m = k.castSucc
  · subst h1; simp [hne]
  by_cases h2 : m = k.succ
  · subst h2; simp [hne]
  simp [h1, h2]

theorem swapAt_of_eq (k : Fin n) (c : ColorConfig n d) (h : c k.castSucc = c k.succ) :
    swapAt k c = c := by
  unfold swapAt; rw [← h]; nth_rewrite 2 [h]; exact updatePair_self k c

end Swaps

section Vanishing

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)

local notation "s" => Hecke.σ R q qi 3

/-- A configuration of four strands in three colours with two equal neighbours. -/
def AdjEq (c : ColorConfig 3 3) : Prop := ∃ k : Fin 3, c k.castSucc = c k.succ

instance (c : ColorConfig 3 3) : Decidable (AdjEq c) := by unfold AdjEq; infer_instance

/-- **Pigeonhole for four strands and three colours:** at most two adjacent swaps bring any
colouring to one with two equal neighbours. -/
theorem adjEq_within_two_swaps (c : ColorConfig 3 3) :
    AdjEq c ∨ (∃ i : Fin 3, AdjEq (swapAt i c)) ∨
      ∃ i j : Fin 3, AdjEq (swapAt j (swapAt i c)) := by
  have key : ∀ a b e f : Fin 3, AdjEq ![a, b, e, f] ∨ (∃ i : Fin 3, AdjEq (swapAt i ![a, b, e, f])) ∨
      ∃ i j : Fin 3, AdjEq (swapAt j (swapAt i ![a, b, e, f])) := by decide
  have hc : c = ![c 0, c 1, c 2, c 3] := by
    ext m; fin_cases m <;> rfl
  rw [hc]; exact key _ _ _ _

/-- **`Alt₄` dies in any algebra with a separating family of three-colour columns.** -/
theorem alt4_eq_zero_of_columns (hqi : q * qi = 1) {A : Type*} [Ring A] [Algebra R A]
    (ρ : Hecke R q qi 3 →ₐ[R] A) (u : ColorConfig 3 3 → A) (a : Fin 3 → ColorConfig 3 3 → R)
    (h_eq : ∀ i c, c i.castSucc = c i.succ → ρ (s i) * u c = q • u c)
    (h_ne : ∀ i c, c i.castSucc ≠ c i.succ → ρ (s i) * u c = a i c • u c + u (swapAt i c))
    (h_sep : ∀ x : A, (∀ c, x * u c = 0) → x = 0) :
    ρ (alt4 q qi) = 0 := by
  have hq : qi * q = 1 := by rw [mul_comm]; exact hqi
  -- equal neighbours die on a right factor `Fᵢ`
  have adj0 : ∀ c, AdjEq c → ρ (alt4 q qi) * u c = 0 := by
    rintro c ⟨i, hi⟩
    obtain ⟨Y, hY⟩ := alt4_factor (q := q) (qi := qi) i
    rw [hY, map_mul, mul_assoc]
    unfold F
    rw [map_sub, map_one, map_smul, sub_mul, one_mul, smul_mul_assoc, h_eq i c hi, smul_smul, hq,
      one_smul, sub_self, mul_zero]
  -- zero columns survive adjacent swaps (right absorption)
  have sw : ∀ c i, ρ (alt4 q qi) * u c = 0 → ρ (alt4 q qi) * u (swapAt i c) = 0 := by
    intro c i h
    by_cases he : c i.castSucc = c i.succ
    · rw [swapAt_of_eq i c he]; exact h
    have habs := congrArg (fun x => x * u c) (congrArg ρ (alt4_absorb hqi i))
    simp only [map_mul, map_add, map_smul, map_one, map_zero, zero_mul, add_mul, mul_assoc,
      smul_mul_assoc, one_mul, h_ne i c he, mul_add, mul_smul_comm, h, smul_zero,
      zero_add, add_zero] at habs
    exact habs
  apply h_sep
  intro c
  rcases adjEq_within_two_swaps c with h | ⟨i, h⟩ | ⟨i, j, h⟩
  · exact adj0 c h
  · have := sw _ i (adj0 _ h); rwa [swapAt_swapAt] at this
  · have h1 := sw _ j (adj0 _ h)
    rw [swapAt_swapAt] at h1
    have h2 := sw _ i h1
    rwa [swapAt_swapAt] at h2

end Vanishing

section Tower

variable (R : Type*) [CommRing R] {q qi : R}

/-- The four-strand antisymmetriser on strands `0, 1, 2, 3` of `H_{m+4}`, carried up the tower. -/
noncomputable def altAt (q qi : R) : (m : ℕ) → Hecke R q qi (m + 3)
  | 0 => alt4 q qi
  | m + 1 => heckeEmbed R q qi (m + 3) (altAt q qi m)

/-- The relation `Alt₄ = 0` on `H_{m+4}`. -/
inductive A2Rel (q qi : R) (m : ℕ) : Hecke R q qi (m + 3) → Hecke R q qi (m + 3) → Prop
  | alt : A2Rel q qi m (altAt R q qi m) 0

/-- **The `𝔰𝔩₃` (`A₂`) quotient of the Hecke tower** at `m + 4` strands:
`H_{m+4}(q) / ⟨Alt₄⟩`. -/
abbrev A2Quot (q qi : R) (m : ℕ) : Type _ := RingQuot (A2Rel R q qi m)

/-- The quotient map `H_{m+4} → H_{m+4}/⟨Alt₄⟩`. -/
noncomputable def toA2 (q qi : R) (m : ℕ) : Hecke R q qi (m + 3) →ₐ[R] A2Quot R q qi m :=
  RingQuot.mkAlgHom R (A2Rel R q qi m)

theorem toA2_alt (m : ℕ) : toA2 R q qi m (altAt R q qi m) = 0 := by
  unfold toA2
  rw [RingQuot.mkAlgHom_rel R A2Rel.alt, map_zero]

theorem toA2_surjective (m : ℕ) : Function.Surjective (toA2 R q qi m) :=
  RingQuot.mkAlgHom_surjective R _

/-- The tower inclusion descends: `H_{m+4}/⟨Alt₄⟩ → H_{m+5}/⟨Alt₄⟩`. -/
noncomputable def a2Embed (m : ℕ) : A2Quot R q qi m →ₐ[R] A2Quot R q qi (m + 1) :=
  RingQuot.liftAlgHom R ⟨(toA2 R q qi (m + 1)).comp (heckeEmbed R q qi (m + 3)), by
    rintro _ _ ⟨⟩
    show toA2 R q qi (m + 1) (altAt R q qi (m + 1)) = _
    rw [toA2_alt, map_zero]⟩

@[simp] theorem a2Embed_toA2 (m : ℕ) (x : Hecke R q qi (m + 3)) :
    a2Embed R m (toA2 R q qi m x) = toA2 R q qi (m + 1) (heckeEmbed R q qi (m + 3) x) := by
  unfold a2Embed toA2
  rw [RingQuot.liftAlgHom_mkAlgHom_apply]
  rfl

/-- Every algebra map that kills `Alt₄` factors through the `A₂` quotient. -/
noncomputable def a2Lift {A : Type*} [Ring A] [Algebra R A] (m : ℕ)
    (ρ : Hecke R q qi (m + 3) →ₐ[R] A) (hρ : ρ (altAt R q qi m) = 0) : A2Quot R q qi m →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨ρ, by rintro _ _ ⟨⟩; rw [hρ, map_zero]⟩

@[simp] theorem a2Lift_toA2 {A : Type*} [Ring A] [Algebra R A] (m : ℕ)
    (ρ : Hecke R q qi (m + 3) →ₐ[R] A) (hρ : ρ (altAt R q qi m) = 0) (x : Hecke R q qi (m + 3)) :
    a2Lift R m ρ hρ (toA2 R q qi m x) = ρ x := by
  unfold a2Lift toA2
  rw [RingQuot.liftAlgHom_mkAlgHom_apply]

end Tower

section Weights

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)

/-- The three colour weights `q^{2b}`, `b = 0, 1, 2`, and their sum, the loop value. -/
theorem qDimPoly_three (q : R) : qDimPoly q 3 = 1 + q ^ 2 + q ^ 4 := by
  simp [qDimPoly, strandWeight, Fin.sum_univ_three]

/-- The loop value is `q² [3]` with `[3] = q² + 1 + qi²`. -/
theorem qDimPoly_three_eq_qint (hqi : q * qi = 1) : qDimPoly q 3 = q ^ 2 * (q ^ 2 + 1 + qi ^ 2) := by
  rw [qDimPoly_three]
  linear_combination (-(q * qi) - 1) * hqi

/-- **The normalised Markov parameters are the `𝔰𝔩₃` ones:** with `D · dinv = 1`,
`z₊ = q⁵ dinv` has `[3] z₊ = q³` and `z₋ = qi dinv` has `[3] z₋ = qi³`. -/
theorem markov_params_sl3 (hqi : q * qi = 1) {dinv : R} (hd : qDimPoly q 3 * dinv = 1) :
    (q ^ 5 * dinv) * (q ^ 2 + 1 + qi ^ 2) = q ^ 3 ∧
      (qi * dinv) * (q ^ 2 + 1 + qi ^ 2) = qi ^ 3 := by
  rw [qDimPoly_three_eq_qint hqi] at hd
  constructor
  · linear_combination q ^ 3 * hd
  · linear_combination qi ^ 3 * hd - qi * dinv * (q ^ 2 + 1 + qi ^ 2) * (q * qi + 1) * hqi

/-- **The two-strand block weights are the principal Schur specialisations** `s_λ(1, q², q⁴)`:
the trace of `q − σ₀` (the `Λ²` block, `λ = (1,1)`) is `[2]_{q}·e₂` and the trace of `σ₀ + qi`
(the `S²` block, `λ = (2)`) is `[2]_{q}·h₂`, with `[2]_q = q + qi`,
`e₂(1,q²,q⁴) = q² + q⁴ + q⁶` and `h₂(1,q²,q⁴) = 1 + q² + 2q⁴ + q⁶ + q⁸`. -/
theorem twoStrand_block_weights :
    ocneanuRankTrace R hqi 3 1 (q • 1 - Hecke.σ R q qi 1 0) =
        (q + qi) * (q ^ 2 + q ^ 4 + q ^ 6) ∧
      ocneanuRankTrace R hqi 3 1 (Hecke.σ R q qi 1 0 + qi • 1) =
        (q + qi) * (1 + q ^ 2 + 2 * q ^ 4 + q ^ 6 + q ^ 8) := by
  have hσ : ocneanuRankTrace R hqi 3 1 (Hecke.σ R q qi 1 0) = q ^ 5 * (1 + q ^ 2 + q ^ 4) := by
    have h := ocneanuRankTrace_markov_pos R hqi (d := 3) (by norm_num) 0 1
    rw [map_one, one_mul, ocneanuRankTrace_one, pow_one, qDimPoly_three] at h
    exact h
  have h1 : ocneanuRankTrace R hqi 3 1 1 = (1 + q ^ 2 + q ^ 4) ^ 2 := by
    rw [ocneanuRankTrace_one, qDimPoly_three]
  constructor
  · rw [map_sub, map_smul, h1, hσ, smul_eq_mul]
    linear_combination (-(q * (1 + q ^ 2 + q ^ 4))) * hqi
  · rw [map_add, map_smul, h1, hσ, smul_eq_mul]
    linear_combination (q * (1 + q ^ 2 + q ^ 4)) * hqi

end Weights

end QOU.MassTheory.BridgeASl3Tower
