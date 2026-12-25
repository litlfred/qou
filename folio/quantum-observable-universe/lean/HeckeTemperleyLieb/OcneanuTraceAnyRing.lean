import HeckeTemperleyLieb.OcneanuExpectationHecke
import HeckeTemperleyLieb.HeckeSymmetricAlgebra
import HeckeTemperleyLieb.MarkovTraceUnique

/-!
# The Ocneanu Markov trace over any commutative ring

Bean `qou-r765`.  `OcneanuExpectationHecke` constructs the conditional expectation
`E_m = condExp m : Hecke (m+1) → Hecke m` over **any** commutative ring `K`, at any `q, qi, z`,
and proves it is a `Hecke m`-bimodule map with `E(ι a) = a` and `E(ι a · σ · ι b) = z • (a b)`
(`σ` the top generator).  This file composes those maps into a trace,

  `tr 0 = τ₀`,  `tr (m+1) = tr m ∘ E_m`,

and proves it is a `MarkovTraceFamily`: `ocneanuTraceFamily q qi z`.  Main previously had a
Markov trace family only over a field at generic `q` (`SeminormalRep.ocneanuMarkovTraceEveryZ`).
With `markovTrace_unique` it is *the* Markov trace at parameter `z`, over any ring.

## The cyclicity argument (Jones 1987; Kassel–Turaev, *Braid Groups*, Thm 4.21)

Normalisation, consistency and the Markov property are one line each from the two Ocneanu rules.
Cyclicity is the content.  `Hecke (m+1)` is spanned by `ι a` and `ι a · σ · ι b`
(`span_incl_sandwich`), and `E_m` is `Hecke m`-bilinear, so `tr (m+1) (x y) = tr (m+1) (y x)`
reduces, on top of cyclicity at level `m`, to one symmetry at level `m`:

  `Sym m :  tr m (Φ u · v) = tr m (Φ v · u)`,   `Φ u = E_m(σ · ι u · σ)`.

`Sym` propagates up the tower.  At level `m+1`, write `u, v` again as `ι' a` or `ι' a · σ' · ι' b`
(`σ'` the top generator one level down).  `σ` commutes with `ι(ι' a)` (far commutation), and the
braid relation turns `σ · ι σ' · σ` into `ι σ' · σ · ι σ'`, so

  `Φ (ι' a) = ((q − qi) z + q qi) • ι' a`,   `Φ (ι' a · σ' · ι' b) = z • (ι' a · σ'² · ι' b)`.

Expanding `σ'² = (q − qi) σ' + q qi` reduces `Sym (m+1)` to `Sym m` and cyclicity at levels `m`
and `m+1`.  At the bottom, `Hecke 0 = K`, and `Sym 0` is commutativity of scalars.

## Base ring (§7c)

Generic `[CommRing K]`; no hypothesis on `q`, `qi` or `z`, no `ℝ`, no division, no field.

-- Ref: [jones1987] https://doi.org/10.2307/1971403 (§5, the Ocneanu trace)
-- Ref: [kasselturaev2008] https://doi.org/10.1007/978-0-387-68548-9 (Thm 4.21)
-/

namespace QOU.SchurWeyl.OcneanuTraceAnyRing

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.OcneanuExpectationHecke

variable {K : Type*} [CommRing K] (q qi z : K)

/-- The top generator `σ_m` of `Hecke (m+1) = H_{m+2}(q)`. -/
noncomputable abbrev top (m : ℕ) : Hecke K q qi (m + 1) := σ K q qi (m + 1) (Fin.last m)

/-! ## 1. Spanning and the generator relations used -/

/-- `Hecke 0` is the scalars. -/
theorem eq_smul_one_zero (x : Hecke K q qi 0) : ∃ c : K, x = c • 1 := by
  have hx : x ∈ Submodule.span K
      (Set.range (cosetFam (K := K) (q := q) (qi := qi) 0)) := by
    rw [span_cosetFam_eq_top]; trivial
  induction hx using Submodule.span_induction with
  | mem y hy => obtain ⟨p, rfl⟩ := hy; exact ⟨1, by simp [cosetFam]⟩
  | zero => exact ⟨0, by simp⟩
  | add a b _ _ ha hb =>
      obtain ⟨c, rfl⟩ := ha; obtain ⟨d, rfl⟩ := hb; exact ⟨c + d, by rw [add_smul]⟩
  | smul c a _ ha => obtain ⟨d, rfl⟩ := ha; exact ⟨c * d, by rw [smul_smul]⟩

/-- **Spanning induction one level up**: `Hecke (m+1)` is spanned by `ι a` and `ι a · σ · ι b`. -/
theorem incl_sandwich_induction (m : ℕ) {P : Hecke K q qi (m + 1) → Prop}
    (h0 : P 0) (hadd : ∀ x y, P x → P y → P (x + y)) (hsmul : ∀ (c : K) x, P x → P (c • x))
    (hincl : ∀ a, P (heckeIncl K q qi m a))
    (hsand : ∀ a b, P (heckeIncl K q qi m a * top q qi m * heckeIncl K q qi m b))
    (x : Hecke K q qi (m + 1)) : P x := by
  have hx : x ∈ Submodule.span K
      (Set.range (cosetFam (K := K) (q := q) (qi := qi) (m + 1))) := by
    rw [span_cosetFam_eq_top]; trivial
  induction hx using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨p, rfl⟩ := hy
      rw [cosetFam_succ]
      rcases Nat.eq_zero_or_pos (p.2 : ℕ) with h | hp
      · rw [h, descProd_zero, mul_one]; exact hincl _
      · obtain ⟨t, ht⟩ := descProd_eq_last_mul_incl (K := K) (q := q) (qi := qi) m
          (p.2 : ℕ) hp (by have := p.2.isLt; omega)
        rw [ht, ← mul_assoc]; exact hsand _ _
  | zero => exact h0
  | add a b _ _ ha hb => exact hadd a b ha hb
  | smul c a _ ha => exact hsmul c a ha

/-- **Far commutation**: the top generator commutes with everything two levels down. -/
theorem top_comm_incl_incl (m : ℕ) (a : Hecke K q qi m) :
    heckeIncl K q qi (m + 1) (heckeIncl K q qi m a) * top q qi (m + 1)
      = top q qi (m + 1) * heckeIncl K q qi (m + 1) (heckeIncl K q qi m a) := by
  have ha : a ∈ Algebra.adjoin K (Set.range (σ K q qi m)) := by
    rw [adjoin_range_σ_eq_top]; trivial
  induction ha using Algebra.adjoin_induction with
  | mem y hy =>
      obtain ⟨i, rfl⟩ := hy
      rw [heckeIncl_σ, heckeIncl_σ]
      exact (σ_commute K q qi (m + 2) (Fin.last (m + 1)) (i.castSucc.castSucc)
        (by simp [Fin.coe_castSucc]; (try omega))).symm
  | algebraMap r => simp [Algebra.algebraMap_eq_smul_one]
  | add x y _ _ hx hy => rw [map_add, map_add, add_mul, mul_add, hx, hy]
  | mul x y _ _ hx hy =>
      rw [map_mul, map_mul, mul_assoc, hy, ← mul_assoc, hx, mul_assoc]

/-- **Braid relation** between the top two generators, in tower notation. -/
theorem top_braid (m : ℕ) :
    top q qi (m + 1) * heckeIncl K q qi (m + 1) (top q qi m) * top q qi (m + 1)
      = heckeIncl K q qi (m + 1) (top q qi m) * top q qi (m + 1)
          * heckeIncl K q qi (m + 1) (top q qi m) := by
  rw [top, top, heckeIncl_σ]
  have h := σ_braid K q qi (m + 2) (Fin.last m).castSucc (by simp)
  have hidx : (⟨((Fin.last m).castSucc : Fin (m + 2)) + 1, by simp⟩ : Fin (m + 2))
      = Fin.last (m + 1) := by ext; simp
  rw [hidx] at h
  exact h.symm

/-- The quadratic relation for the top generator. -/
theorem top_sq (m : ℕ) :
    top q qi m * top q qi m = (q - qi) • top q qi m + (q * qi) • (1 : Hecke K q qi (m + 1)) :=
  σ_quadratic K q qi (m + 1) (Fin.last m)

/-! ## 2. The trace -/

/-- **The Ocneanu trace**: `tr 0 = τ₀` (the coordinate of `1`) and `tr (m+1) = tr m ∘ E_m`. -/
noncomputable def tr : (n : ℕ) → Hecke K q qi n →ₗ[K] K
  | 0 => symTrace q qi 0
  | n + 1 => tr n ∘ₗ condExp q qi z n

theorem tr_succ (n : ℕ) (x : Hecke K q qi (n + 1)) :
    tr q qi z (n + 1) x = tr q qi z n (condExp q qi z n x) := rfl

theorem tr_incl (n : ℕ) (x : Hecke K q qi n) :
    tr q qi z (n + 1) (heckeIncl K q qi n x) = tr q qi z n x := by
  rw [tr_succ, condExp_incl]

theorem tr_one (n : ℕ) : tr q qi z n 1 = 1 := by
  induction n with
  | zero => exact symTrace_one q qi 0
  | succ n ih => rw [← map_one (heckeIncl K q qi n), tr_incl, ih]

theorem condExp_sandwich' (m : ℕ) (a b : Hecke K q qi m) :
    condExp q qi z m (heckeIncl K q qi m a * top q qi m * heckeIncl K q qi m b) = z • (a * b) :=
  condExp_sandwich q qi z m a b

/-- `tr (ι a · σ · ι b) = z · tr (a b)`. -/
theorem tr_sandwich (m : ℕ) (a b : Hecke K q qi m) :
    tr q qi z (m + 1) (heckeIncl K q qi m a * top q qi m * heckeIncl K q qi m b)
      = z * tr q qi z m (a * b) := by
  rw [tr_succ, condExp_sandwich', map_smul, smul_eq_mul]

theorem tr_markov (n : ℕ) (x : Hecke K q qi n) :
    tr q qi z (n + 1) (heckeIncl K q qi n x * top q qi n) = z * tr q qi z n x := by
  have := tr_sandwich q qi z n x 1
  rwa [map_one, mul_one, mul_one] at this

/-! ## 3. Cyclicity -/

/-- `Φ_m u = E_m(σ · ι u · σ)`. -/
noncomputable def Φ (m : ℕ) (u : Hecke K q qi m) : Hecke K q qi m :=
  condExp q qi z m (top q qi m * heckeIncl K q qi m u * top q qi m)

/-- Cyclicity at one level. -/
def Cyc (m : ℕ) : Prop := ∀ x y : Hecke K q qi m, tr q qi z m (x * y) = tr q qi z m (y * x)

/-- The symmetry that drives the induction. -/
def Sym (m : ℕ) : Prop :=
  ∀ u v : Hecke K q qi m, tr q qi z m (Φ q qi z m u * v) = tr q qi z m (Φ q qi z m v * u)

/-- The key product formula: `(ι a σ ι b)(ι c σ ι d) = ι a · (σ ι(bc) σ) · ι d`. -/
theorem sandwich_mul_sandwich (m : ℕ) (a b c d : Hecke K q qi m) :
    heckeIncl K q qi m a * top q qi m * heckeIncl K q qi m b
        * (heckeIncl K q qi m c * top q qi m * heckeIncl K q qi m d)
      = heckeIncl K q qi m a * (top q qi m * heckeIncl K q qi m (b * c) * top q qi m)
          * heckeIncl K q qi m d := by
  rw [map_mul]; simp only [mul_assoc]

theorem condExp_sandwich_mul_sandwich (m : ℕ) (a b c d : Hecke K q qi m) :
    condExp q qi z m (heckeIncl K q qi m a * top q qi m * heckeIncl K q qi m b
        * (heckeIncl K q qi m c * top q qi m * heckeIncl K q qi m d))
      = a * Φ q qi z m (b * c) * d := by
  rw [sandwich_mul_sandwich, condExp_mul_incl, condExp_incl_mul, Φ]

theorem cyc_succ (m : ℕ) (hc : Cyc q qi z m) (hs : Sym q qi z m) : Cyc q qi z (m + 1) := by
  intro x y
  -- generators on the left, any `y`
  have hL : ∀ a (y : Hecke K q qi (m + 1)),
      tr q qi z (m + 1) (heckeIncl K q qi m a * y) = tr q qi z (m + 1) (y * heckeIncl K q qi m a) := by
    intro a y
    rw [tr_succ, tr_succ, condExp_incl_mul, condExp_mul_incl, hc]
  induction x using incl_sandwich_induction q qi with
  | h0 => simp
  | hadd x x' hx hx' => rw [add_mul, mul_add, map_add, map_add, hx, hx']
  | hsmul c x hx => rw [smul_mul_assoc, mul_smul_comm, map_smul, map_smul, hx]
  | hincl a => exact hL a y
  | hsand a b =>
      induction y using incl_sandwich_induction q qi with
      | h0 => simp
      | hadd y y' hy hy' => rw [add_mul, mul_add, map_add, map_add, hy, hy']
      | hsmul c y hy => rw [smul_mul_assoc, mul_smul_comm, map_smul, map_smul, hy]
      | hincl c => exact (hL c _).symm
      | hsand c d =>
          rw [tr_succ, tr_succ, condExp_sandwich_mul_sandwich, condExp_sandwich_mul_sandwich]
          have e1 : tr q qi z m (a * Φ q qi z m (b * c) * d)
              = tr q qi z m (Φ q qi z m (b * c) * (d * a)) := by
            rw [mul_assoc, hc, mul_assoc]
          have e2 : tr q qi z m (c * Φ q qi z m (d * a) * b)
              = tr q qi z m (Φ q qi z m (d * a) * (b * c)) := by
            rw [mul_assoc, hc, mul_assoc]
          rw [e1, e2]
          exact hs (b * c) (d * a)

/-! ## 4. The symmetry propagates -/

theorem Φ_add (m : ℕ) (u v : Hecke K q qi m) :
    Φ q qi z m (u + v) = Φ q qi z m u + Φ q qi z m v := by
  simp only [Φ, map_add, mul_add, add_mul]

theorem Φ_smul (m : ℕ) (c : K) (u : Hecke K q qi m) :
    Φ q qi z m (c • u) = c • Φ q qi z m u := by
  simp only [Φ, map_smul, mul_smul_comm, smul_mul_assoc]

theorem condExp_incl_mul_top (m : ℕ) (a : Hecke K q qi m) :
    condExp q qi z m (heckeIncl K q qi m a * top q qi m) = z • a := by
  have := condExp_sandwich' q qi z m a 1
  rwa [map_one, mul_one, mul_one] at this

/-- `Φ (ι' a) = ((q − qi) z + q qi) • ι' a`. -/
theorem Φ_incl (m : ℕ) (a : Hecke K q qi m) :
    Φ q qi z (m + 1) (heckeIncl K q qi m a)
      = ((q - qi) * z + q * qi) • heckeIncl K q qi m a := by
  rw [Φ, ← top_comm_incl_incl, mul_assoc, top_sq, mul_add, mul_smul_comm, mul_smul_comm,
    mul_one, map_add, map_smul, map_smul, condExp_incl_mul_top, condExp_incl, smul_smul,
    ← add_smul]

/-- `Φ (ι' a · σ' · ι' b) = z • (ι' a · σ'² · ι' b)`. -/
theorem Φ_sand (m : ℕ) (a b : Hecke K q qi m) :
    Φ q qi z (m + 1) (heckeIncl K q qi m a * top q qi m * heckeIncl K q qi m b)
      = z • (heckeIncl K q qi m a * (top q qi m * top q qi m) * heckeIncl K q qi m b) := by
  have h : top q qi (m + 1) * heckeIncl K q qi (m + 1)
        (heckeIncl K q qi m a * top q qi m * heckeIncl K q qi m b) * top q qi (m + 1)
      = heckeIncl K q qi (m + 1) (heckeIncl K q qi m a * top q qi m) * top q qi (m + 1)
          * heckeIncl K q qi (m + 1) (top q qi m * heckeIncl K q qi m b) := by
    simp only [map_mul]
    have hA := top_comm_incl_incl q qi m a
    have hB := top_comm_incl_incl q qi m b
    have hb := top_braid q qi m
    set S := top q qi (m + 1)
    set A := heckeIncl K q qi (m + 1) (heckeIncl K q qi m a)
    set B := heckeIncl K q qi (m + 1) (heckeIncl K q qi m b)
    set P := heckeIncl K q qi (m + 1) (top q qi m)
    calc S * (A * P * B) * S = (S * A) * P * (B * S) := by simp only [mul_assoc]
      _ = (A * S) * P * (S * B) := by rw [hA, hB]
      _ = A * (S * P * S) * B := by simp only [mul_assoc]
      _ = A * (P * S * P) * B := by rw [hb]
      _ = A * P * S * (P * B) := by simp only [mul_assoc]
  rw [Φ, h, condExp_sandwich']
  simp only [mul_assoc]

/-- `tr (ι' a · σ'² · ι' b) = ((q − qi) z + q qi) · tr (a b)`. -/
theorem tr_sq (m : ℕ) (a b : Hecke K q qi m) :
    tr q qi z (m + 1) (heckeIncl K q qi m a * (top q qi m * top q qi m) * heckeIncl K q qi m b)
      = ((q - qi) * z + q * qi) * tr q qi z m (a * b) := by
  rw [top_sq, mul_add, add_mul, mul_smul_comm, mul_smul_comm, smul_mul_assoc, smul_mul_assoc,
    mul_one, map_add, map_smul, map_smul, tr_sandwich, ← map_mul, tr_incl, smul_eq_mul,
    smul_eq_mul]
  ring

/-- `tr (ι' a · σ'² · ι' b · ι' c · σ' · ι' d)`, expanded. -/
theorem tr_sq_sand (m : ℕ) (a b c d : Hecke K q qi m) :
    tr q qi z (m + 1) (heckeIncl K q qi m a * (top q qi m * top q qi m) * heckeIncl K q qi m b
        * (heckeIncl K q qi m c * top q qi m * heckeIncl K q qi m d))
      = (q - qi) * tr q qi z m (a * Φ q qi z m (b * c) * d)
          + q * qi * (z * tr q qi z m (a * b * c * d)) := by
  have h1 : heckeIncl K q qi m a * (top q qi m * top q qi m) * heckeIncl K q qi m b
        * (heckeIncl K q qi m c * top q qi m * heckeIncl K q qi m d)
      = (q - qi) • (heckeIncl K q qi m a * top q qi m * heckeIncl K q qi m b
          * (heckeIncl K q qi m c * top q qi m * heckeIncl K q qi m d))
        + (q * qi) • (heckeIncl K q qi m (a * b * c) * top q qi m * heckeIncl K q qi m d) := by
    rw [top_sq]
    simp only [map_mul, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc]
  rw [h1, map_add, map_smul, map_smul, tr_succ, condExp_sandwich_mul_sandwich, tr_sandwich,
    smul_eq_mul, smul_eq_mul]

theorem sym_succ (m : ℕ) (hc : Cyc q qi z m) (hs : Sym q qi z m) : Sym q qi z (m + 1) := by
  have hc1 := cyc_succ q qi z m hc hs
  set c₀ : K := (q - qi) * z + q * qi
  -- the two mixed cases, by one computation
  have hmix : ∀ a b d : Hecke K q qi m,
      tr q qi z (m + 1) (Φ q qi z (m + 1) (heckeIncl K q qi m a)
          * (heckeIncl K q qi m b * top q qi m * heckeIncl K q qi m d))
        = tr q qi z (m + 1) (Φ q qi z (m + 1)
            (heckeIncl K q qi m b * top q qi m * heckeIncl K q qi m d) * heckeIncl K q qi m a) := by
    intro a b d
    rw [Φ_incl, Φ_sand, smul_mul_assoc, smul_mul_assoc, map_smul, map_smul, smul_eq_mul,
      smul_eq_mul, ← mul_assoc, ← mul_assoc, ← map_mul, tr_sandwich, mul_assoc _ _
        (heckeIncl K q qi m a), ← map_mul, tr_sq, mul_assoc a b d, hc a (b * d), mul_assoc]
    ring
  intro u v
  induction u using incl_sandwich_induction q qi generalizing v with
  | h0 => simp [Φ]
  | hadd x x' hx hx' => rw [Φ_add, add_mul, mul_add, map_add, map_add, hx, hx']
  | hsmul c x hx => rw [Φ_smul, smul_mul_assoc, mul_smul_comm, map_smul, map_smul, hx]
  | hincl a =>
      induction v using incl_sandwich_induction q qi with
      | h0 => simp [Φ]
      | hadd y y' hy hy' => rw [Φ_add, add_mul, mul_add, map_add, map_add, hy, hy']
      | hsmul c y hy => rw [Φ_smul, smul_mul_assoc, mul_smul_comm, map_smul, map_smul, hy]
      | hincl b =>
          rw [Φ_incl, Φ_incl, smul_mul_assoc, smul_mul_assoc, map_smul, map_smul, hc1]
      | hsand b d => exact hmix a b d
  | hsand a b =>
      induction v using incl_sandwich_induction q qi with
      | h0 => simp [Φ]
      | hadd y y' hy hy' => rw [Φ_add, add_mul, mul_add, map_add, map_add, hy, hy']
      | hsmul c y hy => rw [Φ_smul, smul_mul_assoc, mul_smul_comm, map_smul, map_smul, hy]
      | hincl d => exact (hmix d a b).symm
      | hsand c d =>
          rw [Φ_sand, Φ_sand, smul_mul_assoc, smul_mul_assoc, map_smul, map_smul, tr_sq_sand,
            tr_sq_sand]
          have e1 : tr q qi z m (a * Φ q qi z m (b * c) * d)
              = tr q qi z m (Φ q qi z m (b * c) * (d * a)) := by
            rw [mul_assoc, hc, mul_assoc]
          have e2 : tr q qi z m (c * Φ q qi z m (d * a) * b)
              = tr q qi z m (Φ q qi z m (d * a) * (b * c)) := by
            rw [mul_assoc, hc, mul_assoc]
          have e3 : tr q qi z m (a * b * c * d) = tr q qi z m (c * d * a * b) := by
            rw [mul_assoc (a * b), hc, ← mul_assoc]
          rw [e1, e2, e3, hs (b * c) (d * a)]

/-! ## 5. Base and assembly -/

theorem cyc_zero : Cyc q qi z 0 := fun x y => symTrace_mul_comm q qi 0 x y

theorem sym_zero : Sym q qi z 0 := by
  intro u v
  obtain ⟨c, rfl⟩ := eq_smul_one_zero q qi u
  obtain ⟨d, rfl⟩ := eq_smul_one_zero q qi v
  simp only [Φ_smul, mul_smul_comm, mul_one, map_smul, smul_smul, mul_comm c d]

theorem cyc_sym (m : ℕ) : Cyc q qi z m ∧ Sym q qi z m := by
  induction m with
  | zero => exact ⟨cyc_zero q qi z, sym_zero q qi z⟩
  | succ m ih => exact ⟨cyc_succ q qi z m ih.1 ih.2, sym_succ q qi z m ih.1 ih.2⟩

/-- **The Ocneanu Markov trace family, over any commutative ring, at any parameter `z`.** -/
noncomputable def ocneanuTraceFamily : MarkovTraceFamily K q qi z where
  tr := tr q qi z
  tr_one := tr_one q qi z
  tr_cyclic := fun n => (cyc_sym q qi z n).1
  tr_incl := tr_incl q qi z
  tr_markov := tr_markov q qi z

/-- **Existence and uniqueness**: every Markov trace family at parameter `z` is this one. -/
theorem eq_ocneanuTrace (T : MarkovTraceFamily K q qi z) (n : ℕ) (x : Hecke K q qi n) :
    T.tr n x = tr q qi z n x :=
  markovTrace_unique T (ocneanuTraceFamily q qi z) n x

end QOU.SchurWeyl.OcneanuTraceAnyRing
