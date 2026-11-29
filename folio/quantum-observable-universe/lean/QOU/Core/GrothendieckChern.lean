import QOU.Core.CategoricalFoundations
import Mathlib.Algebra.BigOperators.Finsupp.Basic

/-!
# The Grothendieck group of a quantum universe and its Chern character

Carrier for `def:grothendieck-group-of-a-qou` and `def:chern-character`, and the
Lean half of the factorisation recorded in
`docs/audits/2026-09-15-chi-as-a-component-of-the-chern-character.md` §2.1:

    K₀(𝐂)  ──ch──▶  HH₀(𝐂)  ──ev──▶  R,        dim_q = ev ∘ ch.

Per Owner Ruling `2026-11-19` (`qou-ig2d`), finite Wedderburn semisimplicity is
factored out of `QuantumUniverse` into `SemisimpleBlockData U`. For any quantum
universe `U : QuantumUniverse R` equipped with `W : SemisimpleBlockData U`, the
split Grothendieck group on the semisimple block sector is the free abelian group
on `W.blocks` and the degree-zero Hochschild homology of that sector is the free
`R`-module on the central idempotents:

* `K0 W = W.blocks →₀ ℤ`, with `blockClass W b = [b]`;
* `HH0 W = W.blocks → R`, the coordinates along the central idempotents;
* `chernCharacter W : K0 W → HH0 W` sends `Σ n_b [b]` to `Σ n_b [p_b]`
  (Beliakova–Guliyev–Habiro–Lauda §3.5.1: `[x] ↦ [1_x]`);
* `evDimQ W : HH0 W → R` evaluates a class against the quantum dimensions,
  `φ ↦ Σ_b φ(b) · dim_q(b)`;
* `dimQK0 W : K0 W → R` is the quantum dimension extended additively.

**Theorem** `dimQK0_eq_evDimQ_chernCharacter`: `dim_q = ev ∘ ch` on `K₀`.

Base ring generic `{R} [CommRing R]` (§7c). No `sorry`.

-- Ref: [bghl-2017] https://doi.org/10.4171/QT/92
-/

namespace QOU.GrothendieckChern

open QOU

noncomputable section

variable {R : Type*} [CommRing R]

/-- **The split Grothendieck group** of a semisimple block sector `W` of a quantum
universe `U`: the free abelian group on `W.blocks`. -/
abbrev K0 {U : QuantumUniverse R} (W : SemisimpleBlockData U) : Type _ :=
  W.blocks →₀ ℤ

/-- The class `[b]` of a block in `K0 W`. -/
def blockClass {U : QuantumUniverse R} (W : SemisimpleBlockData U) (b : W.blocks) : K0 W :=
  Finsupp.single b 1

/-- **Degree-zero Hochschild homology** on the semisimple block sector `W`, presented on
the central idempotents: coordinates `W.blocks → R`. -/
abbrev HH0 {U : QuantumUniverse R} (W : SemisimpleBlockData U) : Type _ :=
  W.blocks → R

/-- **The Chern character** `K₀ → HH₀`: `Σ n_b [b] ↦ Σ n_b [p_b]`. -/
def chernCharacter {U : QuantumUniverse R} (W : SemisimpleBlockData U) (x : K0 W) : HH0 W :=
  fun b => (x b : R)

/-- Evaluation of a degree-zero class against the quantum dimensions `W.dimQ`. -/
def evDimQ {U : QuantumUniverse R} (W : SemisimpleBlockData U) (φ : HH0 W) : R :=
  letI := W.blocksFintype
  ∑ b, φ b * W.dimQ b

/-- The quantum dimension extended additively to `K0 W`. -/
def dimQK0 {U : QuantumUniverse R} (W : SemisimpleBlockData U) (x : K0 W) : R :=
  x.sum (fun b n => n • W.dimQ b)

/-- The rank: the augmentation `K0 W → ℤ`, `Σ n_b [b] ↦ Σ n_b`. -/
def rank {U : QuantumUniverse R} (W : SemisimpleBlockData U) (x : K0 W) : ℤ :=
  x.sum (fun _ n => n)

theorem chernCharacter_add {U : QuantumUniverse R} (W : SemisimpleBlockData U) (x y : K0 W) :
    chernCharacter W (x + y) = chernCharacter W x + chernCharacter W y := by
  funext b; simp [chernCharacter]

theorem chernCharacter_blockClass {U : QuantumUniverse R} (W : SemisimpleBlockData U)
    [DecidableEq W.blocks] (b b' : W.blocks) :
    chernCharacter W (blockClass W b) b' = if b = b' then 1 else 0 := by
  simp [chernCharacter, blockClass, Finsupp.single_apply]

theorem dimQK0_add {U : QuantumUniverse R} (W : SemisimpleBlockData U) (x y : K0 W) :
    dimQK0 W (x + y) = dimQK0 W x + dimQK0 W y := by
  unfold dimQK0
  rw [Finsupp.sum_add_index']
  · intro b; simp
  · intro b m n; rw [add_smul]

theorem dimQK0_blockClass {U : QuantumUniverse R} (W : SemisimpleBlockData U) (b : W.blocks) :
    dimQK0 W (blockClass W b) = W.dimQ b := by
  unfold dimQK0 blockClass
  rw [Finsupp.sum_single_index]
  · simp
  · simp

theorem rank_blockClass {U : QuantumUniverse R} (W : SemisimpleBlockData U) (b : W.blocks) :
    rank W (blockClass W b) = 1 := by
  unfold rank blockClass
  rw [Finsupp.sum_single_index]
  rfl

/-- **`dim_q` factors through the Chern character (`0 sorry`):** `dim_q = ev ∘ ch`
on `K0 W`. -/
theorem dimQK0_eq_evDimQ_chernCharacter {U : QuantumUniverse R} (W : SemisimpleBlockData U)
    (x : K0 W) :
    dimQK0 W x = evDimQ W (chernCharacter W x) := by
  letI := W.blocksFintype
  unfold dimQK0 evDimQ chernCharacter
  rw [Finsupp.sum_fintype _ _ (fun b => by simp)]
  simp only [zsmul_eq_mul]

end

end QOU.GrothendieckChern
