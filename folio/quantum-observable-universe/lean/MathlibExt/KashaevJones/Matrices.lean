import MathlibExt.HasseSchmidtAndQDividedPowerRMatrix
import MathlibExt.KashaevJones.Fibre
import Mathlib.Data.ZMod.Defs

/-!
# The R-matrix of the coloured Jones polynomial and Kashaev's R-matrix

`N ≥ 1`, `R` is a commutative ring and `r` is a unit of `R`. In the notation of Murakami–Murakami,
`s = r²` and `q = s² = r⁴`; the square root `r` of `s` is needed for `s^{(N-1)²/2}` when `N` is even.
`[k] = (s^k - s^{-k})/(s - s^{-1})`.

The source writes operators on `ℂ^N ⊗ ℂ^N` by their entries, `f(v_a ⊗ v_b) = ∑ f^{cd}_{ab} v_c ⊗ v_d`.

* `jonesOp`: `R_J` of §3. The entry `(R_J)^{ij}_{kl}` is `0` unless `l = i + n`, `k = j - n` with `n ≥ 0`, and then
  `(s - s⁻¹)^n/[n]! · [i+n]!/[i]! · [N-1+n-j]!/[N-1-j]! · s^{2(i-(N-1)/2)(j-(N-1)/2) - n(i-j) - n(n+1)/2}`.
  It is written here without denominators: `[i+n]!/([i]! [n]!)` is the symmetric Gaussian binomial `sBinom`, and
  `(s - s⁻¹)^n [N-1+n-j]!/[N-1-j]! = ∏_{t=1}^{n} (s^{N-1-j+t} - s^{-(N-1-j+t)})`.
* `jonesMu`: `(μ_J)^i_j = δ_{ij} s^{2i-N+1}`.
* `kashaevOp`: `R_K` of §4,
  `(R_K)^{cd}_{ab} = N q^{1+c-b+(a-d)(c-b)} θ(res(b-a-1) + res(c-d)) θ(res(a-c) + res(d-b)) /
    ((q)_{res(b-a-1)} (q⁻¹)_{res(a-c)} (q)_{res(c-d)} (q⁻¹)_{res(d-b)})`,
  with `(x)_n = ∏_{k=1}^n (1 - x^k)`, `res` the residue modulo `N`, and `θ(n) = 1` for `n < N`, `θ(n) = 0` otherwise.
  Here `N` is invertible, and `1/(q)_n` is `poch q⁻¹`, that is `N⁻¹ ∏_{n<k<N} (1 - q^k)`; `poch_mul_pochInv` shows that
  it is the inverse when `q` is a root of the cyclotomic polynomial `Φ_N`.
* `kashaevMu`: `(μ_K)^i_j = -s δ_{i,j+1}`, with indices modulo `N`.

-- Ref: [murakami-murakami2001] §3, §4
-/

namespace MathlibExt.KashaevJones

open Finsupp

variable {R : Type*} [CommRing R]

/-- `r^k` for an integer `k`, in `R`. -/
def zp (r : Rˣ) (k : ℤ) : R := ((r ^ k : Rˣ) : R)

/-- The Gaussian binomial `[n]!/([k]! [n-k]!)`, symmetric under `s ↦ s⁻¹`, for `s = r²`. -/
def sBinom (r : Rˣ) (n k : ℕ) : R :=
  zp r (-2 * k * ((n : ℤ) - k)) * HasseSchmidtAndQDividedPowerRMatrix.qBinom (zp r 4) n k

/-- The entry `(R_J)^{ij}_{j-n,i+n}`. -/
def jonesCoef (r : Rˣ) (N : ℕ) (i j n : ℕ) : R :=
  zp r ((2 * i - N + 1) * (2 * j - N + 1) - 2 * n * ((i : ℤ) - j) - n * (n + 1)) * sBinom r (i + n) n *
    ∏ t ∈ Finset.range n, (zp r (2 * ((N : ℤ) - j + t)) - zp r (-2 * ((N : ℤ) - j + t)))

/-- `R_J`. -/
noncomputable def jonesOp (r : Rˣ) (N : ℕ) : Op R (Fin N × Fin N) :=
  linearCombination R fun p => ∑ i : Fin N, ∑ j : Fin N, ∑ n ∈ Finset.range N,
    if (p.2 : ℕ) = i + n ∧ (j : ℕ) = p.1 + n then single (i, j) (jonesCoef r N i j n) else 0

/-- `μ_J`. -/
noncomputable def jonesMu (r : Rˣ) (N : ℕ) : Op R (Fin N) :=
  linearCombination R fun i => single i (zp r (2 * (2 * i - N + 1)))

/-- `(q)_n = ∏_{k=1}^n (1 - q^k)`. -/
def poch (q : Rˣ) (n : ℕ) : R := ∏ k ∈ Finset.range n, (1 - zp q (k + 1))

/-- `1/(q)_n = N⁻¹ ∏_{n<k<N} (1 - q^k)`. -/
def pochInv (q : Rˣ) (N : ℕ) [Invertible (N : R)] (n : ℕ) : R :=
  ⅟(N : R) * ∏ k ∈ Finset.Ico n (N - 1), (1 - zp q (k + 1))

/-- The residue modulo `N` in `{0, …, N-1}`. -/
def res (N : ℕ) (x : ℤ) : ℕ := (x % N).toNat

/-- The entry `(R_K)^{cd}_{ab}`, with `q = r⁴`. -/
def kashaevCoef (r : Rˣ) (N : ℕ) [Invertible (N : R)] (a b c d : ℤ) : R :=
  if res N (b - a - 1) + res N (c - d) < N ∧ res N (a - c) + res N (d - b) < N then
    N * zp (r ^ 4) (1 + c - b + (a - d) * (c - b)) *
      (pochInv (r ^ 4) N (res N (b - a - 1)) * pochInv ((r ^ 4)⁻¹) N (res N (a - c)) *
        pochInv (r ^ 4) N (res N (c - d)) * pochInv ((r ^ 4)⁻¹) N (res N (d - b)))
  else 0

/-- `R_K`. -/
noncomputable def kashaevOp (r : Rˣ) (N : ℕ) [Invertible (N : R)] : Op R (Fin N × Fin N) :=
  linearCombination R fun p => ∑ c : Fin N, ∑ d : Fin N,
    single (c, d) (kashaevCoef r N (p.1 : ℕ) (p.2 : ℕ) (c : ℕ) (d : ℕ))

/-- `μ_K`. -/
noncomputable def kashaevMu (r : Rˣ) (N : ℕ) : Op R (Fin N) :=
  linearCombination R fun j => ∑ i : Fin N,
    if ((i : ℕ) : ZMod N) = ((j : ℕ) : ZMod N) + 1 then single i (-zp r 2) else 0

end MathlibExt.KashaevJones
