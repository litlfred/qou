import QOU.QuantumObservableUniverses.VertexOperatorTowerGraph
import HeckeTemperleyLieb.OcneanuExpectationHecke

/-!
# The path action of the vertex operator: every item in one theorem

`E (a sᵐ ι x)` is the `m`-th mode of a state `a`. The modes act by left multiplication, and at the
Markov parameter the two eigenvalues of the new strand carry the Markov weights of the two edges out of
the level-one vertex of the Bratteli graph.

* `path_action_every_item`: the proposition, with the weights as the values of `E` on the two
  spectral projections of the new strand.
-/

namespace QOU.QuantumObservableUniverses.VertexOperatorTowerGraph

open QOU.QuantumObservableUniverses.VertexOperatorModes QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.OcneanuExpectationHecke

variable {k A B : Type*} [CommRing k] [Ring A] [Ring B] [Algebra k A] [Algebra k B]
variable (ι : B →ₐ[k] A) (E : A →+ B) (s : A)

/-- **Every item of the proposition on the path action.** The modes of a state act by left
multiplication by `a_m(1) = E (a s^m)`, on the level below and on every module over it. At the Markov
parameter the eigenvalues `q` and `-q⁻¹` of the new strand carry the weights `[3]/[2]²` and `1/[2]²`,
the values of `E` on its two spectral projections; these are the ratios of the Markov weights
`y_λ = [λ₁ - λ₂ + 1]/[2]^{|λ|}` along the two edges out of the level-one vertex. Here `d2` is the
inverse of `[2] = q + q⁻¹`, and `[3] = q² + 1 + q⁻²`. On the Hecke tower `H_n ⊂ H_{n+1}` the conditional
expectation has every property that is assumed of `E`, for every `z`, so the items hold there without
hypotheses on `E`. -/
theorem path_action_every_item (hbim : ∀ (x y : B) (c : A), E (ι x * c * ι y) = x * E c * y)
    (hsm : ∀ (r : k) (x : A), E (r • x) = r • E x) (h1 : E 1 = 1)
    (q qi z d2 : k) (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hd : (q + qi) * d2 = 1) :
    (∀ (a : A) (m : ℕ) (x : B), mode ι E s a m x = E (a * s ^ m) * x) ∧
    (∀ a m, mode ι E s a m 1 = E (a * s ^ m)) ∧
    (∀ {M : Type*} [AddCommGroup M] [Module B M] (a : A) (m : ℕ) (x : B) (v : M),
      mode ι E s a m x • v = E (a * s ^ m) • x • v) ∧
    ((q - z) * (q + qi) = 1 ∧ (z + qi) * (q + qi) = (q + qi) ^ 2 - 1) ∧
    (s * s = (q - qi) • s + 1 → E s = z • 1 →
      (d2 • (s + qi • 1)) + (d2 • (q • 1 - s)) = 1 ∧
      s * (d2 • (s + qi • 1)) = q • (d2 • (s + qi • 1)) ∧
      s * (d2 • (q • 1 - s)) = (-qi) • (d2 • (q • 1 - s)) ∧
      E (d2 • (s + qi • 1)) = ((z + qi) * d2) • 1 ∧
      E (d2 • (q • 1 - s)) = ((q - z) * d2) • 1) ∧
    ((z + qi) * d2 = (q ^ 2 + 1 + qi ^ 2) * d2 ^ 2 ∧ (q - z) * d2 = d2 ^ 2) ∧
    (∀ y : ℕ × ℕ → k,
      (y (1, 0) = (q + qi) * d2 ^ 1 ∧ y (2, 0) = (q ^ 2 + 1 + qi ^ 2) * d2 ^ 2 ∧
        y (1, 1) = 1 * d2 ^ 2) →
      y (2, 0) = ((z + qi) * d2) * y (1, 0) ∧ y (1, 1) = ((q - z) * d2) * y (1, 0) ) ∧
    ∀ n : ℕ, let En := (condExp q qi z n).toAddMonoidHom
      let sn := Hecke.σ k q qi (n + 1) (Fin.last n)
      (∀ (x y : Hecke k q qi n) (c : Hecke k q qi (n + 1)),
        En (heckeIncl k q qi n x * c * heckeIncl k q qi n y) = x * En c * y) ∧
      (∀ (r : k) (x : Hecke k q qi (n + 1)), En (r • x) = r • En x) ∧ En 1 = 1 ∧ En sn = z • 1 ∧
      sn * sn = (q - qi) • sn + 1 ∧
      ∀ (a : Hecke k q qi (n + 1)) (m : ℕ) (x : Hecke k q qi n),
        mode (heckeIncl k q qi n) En sn a m x = En (a * sn ^ m) * x := by
  have hw := bratteli_edge_weights q qi z hq hz
  have hu : ∀ (a : A) (m : ℕ), mode ι E s a m 1 = E (a * s ^ m) := fun a m => by simp [mode]
  have e1 : (z + qi) * d2 = (q ^ 2 + 1 + qi ^ 2) * d2 ^ 2 := by
    linear_combination (-(z + qi) * d2) * hd + d2 ^ 2 * hw.2 + 2 * d2 ^ 2 * hq
  have e2 : (q - z) * d2 = d2 ^ 2 := by
    linear_combination (-(q - z) * d2) * hd + d2 ^ 2 * hw.1
  refine ⟨fun a m x => by rw [mode_eq_left_mul ι E s a hbim, hu], hu,
    fun a m x v => by rw [mode_eq_left_mul ι E s a hbim, hu, mul_smul], hw, fun hs hE => ?_, ⟨e1, e2⟩,
    fun y ⟨h1, h2, h3⟩ => ⟨?_, ?_⟩, fun n => ?_⟩
  · refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · rw [← smul_add, show s + qi • (1 : A) + (q • 1 - s) = (q + qi) • 1 by module, smul_smul,
        mul_comm, hd, one_smul]
    · rw [mul_smul_comm, mul_add, mul_smul_comm, mul_one, hs]
      match_scalars <;> first | ring1 | linear_combination d2 * hq | linear_combination (-d2) * hq
    · rw [mul_smul_comm, mul_sub, mul_smul_comm, mul_one, hs]
      match_scalars <;> first | ring1 | linear_combination d2 * hq
    · rw [hsm, map_add, hsm, hE, h1]; module
    · rw [hsm, map_sub, hsm, hE, h1]; module
  · rw [h2, h1, e1]; linear_combination (-(q ^ 2 + 1 + qi ^ 2) * d2 ^ 2) * hd
  · rw [h3, h1, e2]; linear_combination (-d2 ^ 2) * hd
  · intro En sn
    have hb : ∀ (x y : Hecke k q qi n) (c : Hecke k q qi (n + 1)),
        En (heckeIncl k q qi n x * c * heckeIncl k q qi n y) = x * En c * y := fun x y c => by
      show condExp q qi z n _ = x * condExp q qi z n c * y
      rw [condExp_mul_incl, condExp_incl_mul]
    refine ⟨hb, fun r x => map_smul (condExp q qi z n) r x, ?_, ?_, ?_, fun a m x => ?_⟩
    · show condExp q qi z n 1 = 1
      rw [← map_one (heckeIncl k q qi n), condExp_incl]
    · have h := condExp_sandwich q qi z n 1 1
      simp only [map_one, one_mul, mul_one] at h; exact h
    · exact Hecke.σ_quadratic_qou k q qi (n + 1) hq (Fin.last n)
    · rw [mode_apply]; exact condExp_mul_incl q qi z n x _

end QOU.QuantumObservableUniverses.VertexOperatorTowerGraph
