import QOU.StandardModel.QuarkWordMassDeterminant

/-!
# The generation-3 up-type strand from the weight symmetry of the fibre

Owner card 2026-12-05: "Derive the top row". Context: Table 4 of the knot–particle dictionary
assigns the bottom quark `𝔟` (generation 3, `T₃ = −½`, descent `T(2,6)`) but no generation-3
strand of weight `T₃ = +½` (owner card 2026-12-03: "No, keep top deprecated").
`QuarkWordMassDeterminant.det_missing_top_can_be_negative` shows that without such a strand the
sign of `det M_u · det M_d` is not forced.

## The argument

A quark strand carries the fibre `V`, the fundamental 2-dimensional representation of
`U_q(sl₂)` (`def:up-quark`, `def:down-quark`). In the weight basis `v₊, v₋`:
`K = diag(q, q⁻¹)`, `E v₋ = v₊`, `F v₊ = v₋`, `E v₊ = F v₋ = 0`. By the corpus dictionary
`K = q^{−2T₃}` (owner tap 2026-12-05, PR #11686) the down quark sits on the `K = q` line `v₊` and
the up quark on the `K = q⁻¹` line `v₋`. The argument is symmetric under `E ↔ F`, so only the
labels move; the names `up_mem_of_down_mem` and `down_mem_of_up_mem` refer to the lines `v₊` and
`v₋` of the representation-theory convention.

* `E_vMinus`, `F_vPlus`: `E v₋ = v₊` and `F v₊ = v₋`. So a sub-representation of the fibre that
  contains one weight line contains the other (`up_mem_of_down_mem`, `down_mem_of_up_mem`). A
  strand that carries `T₃ = −½` as a weight of `V` also carries `T₃ = +½`.
* `weights_inv_closed`: the two `K`-eigenvalues `q`, `q⁻¹` are exchanged by inversion (the Weyl
  reflection).
* `flavour_counts_equal`: hence the flavour-resolved quarks are pairs (generation word, weight
  line) in `Fin n × Fin 2`, with exactly `n` of each weight. With the bottom present at
  generation 3, a generation-3 up-type pair exists.
* `det_square_three_generations_of_generation_weights`: with all three rows,
  `det M_u · det M_d` is the perfect square `(m₀ m₁ m₂)²` for per-generation dual weights
  `x k`, `(x k)⁻¹` (premise A′, owner card 2026-12-26), and over an ordered ring it is `≥ 0`.
  `det_square_three_generations` is the shared-weight case `x k = q`.

So the top row is forced by the representation theory of the fibre, not by data. What stays
open: its word mass `m₂` equals the bottom's only through the shared generation word, and the
masses themselves (`μ_u`, `μ_d`, the word masses) stay open inputs. No measured value enters.

Table 4 restores the row (owner card 2026-12-05, "Restore the top row").
-/

namespace QOU.StandardModel.QuarkWords

open Matrix

variable {R : Type*} [CommRing R]

/-- The `K = q` weight vector `v₊` (the down-quark line under `K = q^{−2T₃}`). -/
def vPlus : Fin 2 → R := ![1, 0]

/-- The `K = q⁻¹` weight vector `v₋` (the up-quark line under `K = q^{−2T₃}`). -/
def vMinus : Fin 2 → R := ![0, 1]

/-- The raising operator `E` on the fibre `V`. -/
def opE : Matrix (Fin 2) (Fin 2) R := !![0, 1; 0, 0]

/-- The lowering operator `F` on the fibre `V`. -/
def opF : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, 0]

/-- The Cartan element `K = diag(q, q⁻¹)` for a unit `q`. -/
def opK (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![(q : R), 0; 0, ((q⁻¹ : Rˣ) : R)]

theorem K_vPlus (q : Rˣ) : opK q *ᵥ vPlus = (q : R) • (vPlus : Fin 2 → R) := by
  ext i; fin_cases i <;> simp [opK, vPlus, Matrix.mulVec, dotProduct]

theorem K_vMinus (q : Rˣ) : opK q *ᵥ vMinus = ((q⁻¹ : Rˣ) : R) • (vMinus : Fin 2 → R) := by
  ext i; fin_cases i <;> simp [opK, vMinus, Matrix.mulVec, dotProduct]

/-- **Raising the `v₋` line gives the `v₊` line:** `E v₋ = v₊`. -/
theorem E_vMinus : opE *ᵥ (vMinus : Fin 2 → R) = vPlus := by
  ext i; fin_cases i <;> simp [opE, vMinus, vPlus, Matrix.mulVec, dotProduct]

theorem F_vPlus : opF *ᵥ (vPlus : Fin 2 → R) = vMinus := by
  ext i; fin_cases i <;> simp [opF, vMinus, vPlus, Matrix.mulVec, dotProduct]

/-- **A sub-representation of the fibre containing the `v₋` line contains the `v₊` line.** -/
theorem up_mem_of_down_mem (W : Submodule R (Fin 2 → R))
    (hE : ∀ v ∈ W, opE *ᵥ v ∈ W) (hd : (vMinus : Fin 2 → R) ∈ W) :
    (vPlus : Fin 2 → R) ∈ W := by
  rw [← E_vMinus]; exact hE _ hd

/-- And conversely, via `F`. -/
theorem down_mem_of_up_mem (W : Submodule R (Fin 2 → R))
    (hF : ∀ v ∈ W, opF *ᵥ v ∈ W) (hu : (vPlus : Fin 2 → R) ∈ W) :
    (vMinus : Fin 2 → R) ∈ W := by
  rw [← F_vPlus]; exact hF _ hu

/-- The `v₋` line alone is not `E`-stable: `E v₋ = v₊ ∉ R·v₋` when `1 ≠ 0`. -/
theorem down_line_not_E_stable [Nontrivial R] :
    ¬ ∀ v ∈ Submodule.span R {(vMinus : Fin 2 → R)}, opE *ᵥ v ∈ Submodule.span R {vMinus} := by
  intro h
  have := h _ (Submodule.subset_span rfl)
  rw [E_vMinus, Submodule.mem_span_singleton] at this
  obtain ⟨a, ha⟩ := this
  have h0 := congrFun ha 0
  simp [vMinus, vPlus] at h0

/-- **The two weights are exchanged by inversion** (the Weyl reflection). -/
theorem weights_inv_closed (q : Rˣ) : (q⁻¹)⁻¹ = q ∧ q⁻¹ * q = 1 := by
  simp

/-- **Equal flavour counts.** In `Fin n × Fin 2` (generation word, weight line), each weight
line occurs exactly `n` times. -/
theorem flavour_counts_equal (n : ℕ) (w : Fin 2) :
    (Finset.univ.filter (fun p : Fin n × Fin 2 => p.2 = w)).card = n := by
  rw [show (Finset.univ.filter (fun p : Fin n × Fin 2 => p.2 = w)) =
      Finset.univ.map ⟨fun k => (k, w), fun a b h => by simpa using h⟩ by
    ext ⟨k, w'⟩; simp [eq_comm]]
  simp

/-- **With the top row, the three-generation product is a perfect square**, for any
per-generation dual weights `x k`, `(x k)⁻¹`. -/
theorem det_square_three_generations_of_generation_weights (m : Fin 3 → R) (x : Fin 3 → Rˣ) :
    (massUpGen m x).det * (massDownGen m x).det = (m 0 * m 1 * m 2) ^ 2 := by
  rw [det_square_of_generation_weights, Fin.prod_univ_three]

/-- The shared-weight case `x k = q` of `det_square_three_generations_of_generation_weights`. -/
theorem det_square_three_generations (m : Fin 3 → R) (q : Rˣ) :
    (massUp m (q : R)).det * (massDown m ((q⁻¹ : Rˣ) : R)).det = (m 0 * m 1 * m 2) ^ 2 := by
  rw [massUp_eq_massUpGen_const, massDown_eq_massDownGen_const]
  exact det_square_three_generations_of_generation_weights m _

/-- **Every item of the page on the top row.** The fibre is `R²` with weight basis `v₊, v₋`, on which
`K` acts by `q, q⁻¹`, `E v₋ = v₊`, `F v₊ = v₋` and `E v₊ = F v₋ = 0`. (1) An `E`-stable part that
contains `v₋` contains `v₊`, the same with `F`, and the line of `v₋` is not `E`-stable when `1 ≠ 0`.
(2) Inversion exchanges the two weights. (3) If the strand of each of `n` generations carries an
`E`-stable part that contains `v₋`, then it carries both lines, and each line occurs `n` times.
(4) The product of the two determinants is `(m₀ m₁ m₂)²` for any dual weights, in particular for
`q, q⁻¹`, and it is not negative over an ordered ring. -/
theorem top_row_every_item (q : Rˣ) :
    (opK q *ᵥ vPlus = (q : R) • (vPlus : Fin 2 → R) ∧
      opK q *ᵥ vMinus = ((q⁻¹ : Rˣ) : R) • (vMinus : Fin 2 → R) ∧
      opE *ᵥ (vMinus : Fin 2 → R) = vPlus ∧ opF *ᵥ (vPlus : Fin 2 → R) = vMinus ∧
      opE *ᵥ (vPlus : Fin 2 → R) = 0 ∧ opF *ᵥ (vMinus : Fin 2 → R) = 0) ∧
    ((∀ W : Submodule R (Fin 2 → R), (∀ v ∈ W, opE *ᵥ v ∈ W) → vMinus ∈ W → vPlus ∈ W) ∧
      (∀ W : Submodule R (Fin 2 → R), (∀ v ∈ W, opF *ᵥ v ∈ W) → vPlus ∈ W → vMinus ∈ W) ∧
      ((1 : R) ≠ 0 →
        ¬ ∀ v ∈ Submodule.span R {(vMinus : Fin 2 → R)}, opE *ᵥ v ∈ Submodule.span R {vMinus})) ∧
    (let wt : Fin 2 → Rˣ := ![q, q⁻¹]
      ∀ i, (wt i)⁻¹ = wt (Equiv.swap 0 1 i)) ∧
    (∀ (n : ℕ) (W : Fin n → Submodule R (Fin 2 → R)),
      (∀ k, ∀ v ∈ W k, opE *ᵥ v ∈ W k) → (∀ k, vMinus ∈ W k) →
      (∀ k (i : Fin 2), (![vPlus, vMinus] : Fin 2 → Fin 2 → R) i ∈ W k) ∧
      ∀ i : Fin 2, (Finset.univ.filter (fun p : Fin n × Fin 2 => p.2 = i)).card = n) ∧
    (∀ (m : Fin 3 → R) (x : Fin 3 → Rˣ),
      (massUpGen m x).det * (massDownGen m x).det = (m 0 * m 1 * m 2) ^ 2) ∧
    (∀ m : Fin 3 → R,
      (massUp m (q : R)).det * (massDown m ((q⁻¹ : Rˣ) : R)).det = (m 0 * m 1 * m 2) ^ 2) ∧
    ∀ {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (m : Fin 3 → S)
      (x : Fin 3 → Sˣ), 0 ≤ (massUpGen m x).det * (massDownGen m x).det := by
  refine ⟨⟨K_vPlus q, K_vMinus q, E_vMinus, F_vPlus, ?_, ?_⟩,
    ⟨up_mem_of_down_mem, down_mem_of_up_mem, fun h => ?_⟩, ?_, fun n W hE hd => ⟨fun k i => ?_, ?_⟩,
    det_square_three_generations_of_generation_weights, fun m => det_square_three_generations m q,
    fun m x => ?_⟩
  · ext i; fin_cases i <;> simp [opE, vPlus, dotProduct, Fin.sum_univ_two, mulVec]
  · ext i; fin_cases i <;> simp [opF, vMinus, dotProduct, Fin.sum_univ_two, mulVec]
  · haveI : Nontrivial R := ⟨1, 0, h⟩
    exact down_line_not_E_stable
  · intro wt i; fin_cases i <;> simp [wt]
  · fin_cases i
    · exact up_mem_of_down_mem (W k) (hE k) (hd k)
    · exact hd k
  · exact flavour_counts_equal n
  · rw [det_square_three_generations_of_generation_weights]; exact sq_nonneg _

end QOU.StandardModel.QuarkWords
