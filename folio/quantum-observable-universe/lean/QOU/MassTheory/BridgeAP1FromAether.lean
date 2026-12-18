import HeckeTemperleyLieb.BraidGroup
import HeckeTemperleyLieb.TLKauffmanCrossingJonesWenzl
import Mathlib.Tactic.LinearCombination

/-!
# Bridge A's P1 from the aether colimit: the braid monodromy of the Temperley–Lieb tower

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` (bean `qou-xp08`, structural gap 9).
Postulate it addresses: `BridgeAFactorizableAction` (PR #13161), field `monodromy` (P1) and its
cluster factorization `local_factor`.

The aether is the colimit `TL_∞ = colim_n TL_{n+1}(δ)` with its Markov state
(`HeckeTemperleyLieb.MarkovColimitState`, PR #13145), at the loop value `δ = q + t`, `q t = 1`,
the value at which the aether network's Markov weights are forced to be `[j+1]`
(`AetherJonesTrace.markov_weights_unique`, PR #13152). This file shows that every level of that
tower already carries the algebraic content of P1, derived and not posited:

* `heckeGen q t i = q − eᵢ` is invertible with inverse `t − eᵢ` (`heckeGen_mul_inv`,
  `heckeGenInv_mul`), satisfies the Hecke quadratic `(gᵢ − q)(gᵢ + t) = 0` (`heckeGen_quad`),
  far commutation (`heckeGen_far_comm`) and the braid relation (`heckeGen_braid`). The quadratic
  comes from the loop relation `eᵢ² = (q + t) eᵢ`; no normal form of a connection is used. When
  `[2]` is a unit, `gᵢ = q Π₊ − t Π₋` for complementary orthogonal idempotents
  (`heckeGen_normalForm`): the shape of the Levelt–Deligne normal form, derived algebraically.
* **P1, algebraic content.** `monodromy : BraidGroup n →* (TL_{n+1})ˣ`, `σᵢ ↦ gᵢ`
  (`monodromy_σ`), a representation of the Artin group on `n + 1` strands.
* **Cluster factorization.** `pairEmbed i : TL_2 →ₐ TL_{n+1}`, `e₀ ↦ eᵢ`, is an algebra map and
  `monodromy σᵢ = pairEmbed i (g₀)` (`monodromy_local_factor`): every half-twist monodromy is the
  image of **one** two-body element, with trivial transport.
* **Compatibility with the tower.** `incl (gᵢ) = g_{i}` one level up (`incl_heckeGen`), so the
  cluster of the first `k + 1` strands sees the same monodromy inside every larger level.
* **The cluster full twist on the top channel.** On the Jones–Wenzl projector `p_n` each `gᵢ`
  acts as `q` (`jw_mul_heckeGen`), so the full twist `Δ² = (g₀ ⋯ g_{n−1})^{n+1}` acts as
  `q^{n(n+1)}` (`jw_mul_heckeFullTwist`), and `Δ²` is the monodromy image of the Artin full
  twist (`monodromy_fullTwist`).

## What this does not give

* That `B_n` is `π₁(Conf_n / S_n)` (Artin 1925; Fox–Neuwirth 1962) and that the loop rotating a
  cluster of `k + 1` points once about its centre is the full twist `Δ²_k` (e.g. Kassel–Turaev,
  *Braid Groups*, GTM 247, §1.3–1.4): cited topology, not formalised (no `Conf_n` in the tree).
  With them, the local system on `Conf_n / S_n` with this monodromy has Reeb-loop holonomy
  `monodromy Δ²_k`, and no Drinfeld–Kohno step is needed for that reading.
* That the aether's `n`-body sector **is** level `n` of this tower: that is the identification the
  audit states as the one remaining postulate.

Ring-first: a commutative ring `K` with `q t = 1`; no field, no division, no `exp`. The
Jones–Wenzl statements take the corpus genericity hypothesis `JWSpec`. No measured value enters.

-- Ref: [jones1983]; [goodman-delaharpe-jones1989]; [kassel-turaev2008]; [artin1925]
-/

namespace QOU.MassTheory.BridgeAP1FromAether

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.Braid

variable {K : Type*} [CommRing K] (q t : K) {n : ℕ}

/-- The Temperley–Lieb generator `eᵢ` at loop value `q + t`. -/
local notation "E" => e K (q + t) adjFin

/-! ## The Hecke generator of the aether tower -/

/-- `gᵢ = q − eᵢ` in `TL_{n+1}(q + t)`. -/
noncomputable def heckeGen (i : Fin n) : TLFin K (q + t) n :=
  algebraMap K _ q - E i

/-- `gᵢ⁻¹ = t − eᵢ`. -/
noncomputable def heckeGenInv (i : Fin n) : TLFin K (q + t) n :=
  algebraMap K _ t - E i

variable {q t}

theorem e_sq_qt (i : Fin n) : E i * E i = (q + t) • E i := e_sq' (q + t) i

theorem heckeGen_mul_inv (hqt : q * t = 1) (i : Fin n) :
    heckeGen q t i * heckeGenInv q t i = 1 := by
  have h := e_sq_qt (q := q) (t := t) i
  unfold heckeGen heckeGenInv
  simp only [Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, one_mul,
    mul_one, smul_mul_assoc, mul_smul_comm, h]
  match_scalars
  all_goals (first | ring1 | linear_combination hqt)

theorem heckeGenInv_mul (hqt : q * t = 1) (i : Fin n) :
    heckeGenInv q t i * heckeGen q t i = 1 := by
  have h := e_sq_qt (q := q) (t := t) i
  have hqt' : t * q = 1 := by rw [mul_comm]; exact hqt
  unfold heckeGen heckeGenInv
  simp only [Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, one_mul,
    mul_one, smul_mul_assoc, mul_smul_comm, h]
  match_scalars
  all_goals (first | ring1 | linear_combination hqt)

/-- **The Hecke quadratic, from the loop relation.** `(gᵢ − q)(gᵢ + t) = 0`. -/
theorem heckeGen_quad (i : Fin n) :
    (heckeGen q t i - algebraMap K _ q) * (heckeGen q t i + algebraMap K _ t) = 0 := by
  have h := e_sq_qt (q := q) (t := t) i
  unfold heckeGen
  simp only [Algebra.algebraMap_eq_smul_one, sub_sub_cancel_left, neg_mul,
    mul_sub, mul_add, mul_smul_comm, mul_one, h]
  module

theorem heckeGen_far_comm {i j : Fin n} (h : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
    heckeGen q t i * heckeGen q t j = heckeGen q t j * heckeGen q t i := by
  have hc := e_commute_fin (R := K) (δ := q + t) h
  unfold heckeGen
  simp only [Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
    one_mul, mul_one, hc]
  module

/-- **The braid relation, from the Temperley–Lieb relations.** Needs `q t = 1`. -/
theorem heckeGen_braid (hqt : q * t = 1) {i j : Fin n}
    (h : i.val + 1 = j.val ∨ j.val + 1 = i.val) :
    heckeGen q t i * heckeGen q t j * heckeGen q t i =
      heckeGen q t j * heckeGen q t i * heckeGen q t j := by
  have hiji := e_adjacent_fin (R := K) (δ := q + t) h
  have hjij := e_adjacent_fin (R := K) (δ := q + t) (i := j) (j := i) h.symm
  have hi := e_sq_qt (q := q) (t := t) i
  have hj := e_sq_qt (q := q) (t := t) j
  have hiji' : E i * (E j * E i) = E i := by rw [← mul_assoc, hiji]
  have hjij' : E j * (E i * E j) = E j := by rw [← mul_assoc, hjij]
  unfold heckeGen
  simp only [Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
    one_mul, mul_one, mul_assoc, hiji', hjij', hi, hj]
  match_scalars
  all_goals (first | ring1 | linear_combination hqt | linear_combination -hqt)

/-- **The two-body normal form, algebraically.** When `[2] = q + t` is a unit (`u (q + t) = 1`),
`Π₋ = u eᵢ` and `Π₊ = 1 − u eᵢ` are complementary orthogonal idempotents and
`gᵢ = q Π₊ − t Π₋`. This is the shape `LeveltDeligneNormalForm` asks of the two-body
half-monodromy (with `c = 1`), obtained here from the loop relation instead of from the analytic
normal form at a logarithmic pole. -/
theorem heckeGen_normalForm {u : K} (hu : u * (q + t) = 1) (i : Fin n) :
    (1 - u • E i) + u • E i = 1 ∧ (u • E i) * (1 - u • E i) = 0 ∧
      heckeGen q t i = q • (1 - u • E i) - t • (u • E i) := by
  have h := e_sq_qt (q := q) (t := t) i
  refine ⟨sub_add_cancel _ _, ?_, ?_⟩
  · rw [mul_sub, mul_one, smul_mul_smul_comm, h, smul_smul]
    rw [show u * u * (q + t) = u by linear_combination u * hu]
    exact sub_self _
  · unfold heckeGen
    rw [Algebra.algebraMap_eq_smul_one, smul_sub, smul_smul, smul_smul]
    rw [show q • (1 : TLFin K (q + t) n) - (q * u) • E i - (t * u) • E i
        = q • 1 - (u * (q + t)) • E i by module, hu, one_smul]

/-! ## P1: the monodromy representation -/

/-- `gᵢ` as a unit. -/
noncomputable def heckeUnit (hqt : q * t = 1) (i : Fin n) : (TLFin K (q + t) n)ˣ :=
  ⟨heckeGen q t i, heckeGenInv q t i, heckeGen_mul_inv hqt i, heckeGenInv_mul hqt i⟩

theorem heckeUnit_relators (hqt : q * t = 1) :
    ∀ r ∈ braidRelators n, FreeGroup.lift (heckeUnit (q := q) (t := t) hqt) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
    ext
    simp only [Units.val_mul, heckeUnit]
    exact heckeGen_far_comm (Or.inl hij)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    ext
    simp only [Units.val_mul, heckeUnit]
    exact heckeGen_braid hqt (i := i) (j := ⟨i.val + 1, h⟩) (Or.inl rfl)

/-- **P1, algebraic content.** The Artin group on `n + 1` strands acts on level `n` of the aether
tower by `σᵢ ↦ gᵢ = q − eᵢ`. -/
noncomputable def monodromy (hqt : q * t = 1) : BraidGroup n →* (TLFin K (q + t) n)ˣ :=
  PresentedGroup.toGroup (heckeUnit_relators hqt)

@[simp] theorem monodromy_σ (hqt : q * t = 1) (i : Fin n) :
    ((monodromy hqt (σ i) : (TLFin K (q + t) n)ˣ) : TLFin K (q + t) n) = heckeGen q t i := by
  simp only [monodromy, σ]
  erw [PresentedGroup.toGroup.of]
  rfl

/-! ## Cluster factorization -/

variable (q t) in
/-- The pair embedding `TL_2 → TL_{n+1}`, `e₀ ↦ eᵢ`: the two-body sector on strands `i, i+1`. -/
noncomputable def pairEmbed (i : Fin n) : TLFin K (q + t) 1 →ₐ[K] TLFin K (q + t) n :=
  lift K (q + t) adjFin (fun _ => E i) (fun _ => e_sq _)
    (fun a b h => absurd h (not_adjFin_one a b)) (fun _ _ _ => rfl)

theorem pairEmbed_heckeGen (i : Fin n) :
    pairEmbed q t i (heckeGen q t 0) = heckeGen q t i := by
  simp [pairEmbed, heckeGen, map_sub, AlgHom.commutes]

/-- **Cluster factorization.** Every half-twist monodromy is the pair embedding of the **one**
two-body element `g₀ ∈ TL_2`, with trivial transport. -/
theorem monodromy_local_factor (hqt : q * t = 1) (i : Fin n) :
    ((monodromy hqt (σ i) : (TLFin K (q + t) n)ˣ) : TLFin K (q + t) n) =
      pairEmbed q t i (heckeGen q t 0) := by
  rw [monodromy_σ, pairEmbed_heckeGen]

/-- The tower inclusion carries `gᵢ` to `gᵢ`: a cluster's monodromy does not depend on the
spectators added above it. -/
theorem incl_heckeGen (i : Fin n) :
    incl (q + t) n (heckeGen q t i) = heckeGen q t (Fin.castSucc i) := by
  simp [heckeGen, map_sub, AlgHom.commutes, incl_e]

/-! ## The full twist of a cluster, on the top channel -/

/-- The Hecke full twist `Δ² = (g₀ ⋯ g_{n−1})^{n+1}` on `n + 1` strands. -/
noncomputable def heckeFullTwist (q t : K) (n : ℕ) : TLFin K (q + t) n :=
  (((List.finRange n).map (heckeGen q t)).prod) ^ (n + 1)

/-- The Artin full twist. -/
def artinFullTwist (n : ℕ) : BraidGroup n :=
  (((List.finRange n).map σ).prod) ^ (n + 1)

theorem monodromy_fullTwist (hqt : q * t = 1) :
    ((monodromy hqt (artinFullTwist n) : (TLFin K (q + t) n)ˣ) : TLFin K (q + t) n) =
      heckeFullTwist q t n := by
  rw [artinFullTwist, heckeFullTwist, map_pow, Units.val_pow_eq_pow_val, map_list_prod,
    List.map_map]
  congr 1
  rw [← Units.coeHom_apply, map_list_prod, List.map_map]
  congr 1
  apply List.map_congr_left
  intro i _
  simp only [Function.comp_apply, Units.coeHom_apply, monodromy_σ]

theorem jw_mul_heckeGen (hS : JWSpec (q + t) n) (i : Fin n) :
    jw (q + t) n * heckeGen q t i = q • jw (q + t) n := by
  unfold heckeGen
  rw [mul_sub, hS.1 i, sub_zero, Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]

/-- **The cluster full twist on the top channel.** On `p_n`, `Δ²` acts by `q^{n(n+1)}`. -/
theorem jw_mul_heckeFullTwist (hS : JWSpec (q + t) n) :
    jw (q + t) n * heckeFullTwist q t n = q ^ (n * (n + 1)) • jw (q + t) n := by
  have hword : ∀ w : List (Fin n),
      jw (q + t) n * (w.map (heckeGen q t)).prod = q ^ w.length • jw (q + t) n := by
    intro w
    induction w with
    | nil => simp
    | cons a w ih =>
      rw [List.map_cons, List.prod_cons, ← mul_assoc, jw_mul_heckeGen hS, smul_mul_assoc, ih,
        smul_smul, List.length_cons, pow_succ, mul_comm]
  have hstep := hword (List.finRange n)
  rw [List.length_finRange] at hstep
  have key : ∀ m : ℕ, jw (q + t) n * ((List.finRange n).map (heckeGen q t)).prod ^ m =
      (q ^ n) ^ m • jw (q + t) n := by
    intro m
    induction m with
    | zero => simp
    | succ m ih => rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, hstep, smul_smul, pow_succ]
  rw [heckeFullTwist, key, ← pow_mul]

end QOU.MassTheory.BridgeAP1FromAether
