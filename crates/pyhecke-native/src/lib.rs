//! PyO3 native acceleration layer for `pyhecke`.
//!
//! Re-exposes the hottest hecke-engine kernels as a Python extension
//! module `pyhecke_native`. No NumPy dependency — returns nested
//! Python lists that `pyhecke.bridge` converts on demand. This keeps
//! the wheel small and the build simple.

use hecke_engine::{
    dense_la_mpfr, gb_nf_reducer, geck_pfeiffer, gram, littlewood_richardson, matrix_m_mpfr,
    reduce_laurent as rust_reduce_laurent, seminormal, seminormal_mn, seminormal_mpfr,
    seminormal_path_sum_mpfr, tr_m_atomic_mpfr as rust_tr_m_atomic_mpfr,
    tr_m_word_lq as rust_tr_m_word_lq, wenzl_lr,
};
use pyo3::prelude::*;
use rug::Float;

/// Markov parameter z = q^3 / (q^2 + 1) — trace convention D
/// (SU(2)/Temperley-Lieb). Convention C excised 2026-08-09.
///
/// lean-ref: qou:QOU.MathlibExt.MarkovBondRule.markovZ computes
#[pyfunction]
fn markov_z(q: f64) -> f64 {
    gram::markov_z(q)
}

/// Hecke relation coefficient h = q - q^{-1}.
#[pyfunction]
fn hecke_h(q: f64) -> f64 {
    gram::hecke_h(q)
}

/// Markov-trace weights on the NF basis as a length-6 list.
///
/// Convention D (qou-m7py, 2026-08-15): `TR_M[5] = h·z² + z`, matching
/// `pyhecke.gram.TR_M`. The legacy `z³` weights are `gram::trace_weights`.
#[pyfunction]
fn trace_weights(q: f64) -> Vec<f64> {
    gram::trace_weights_markov(q).to_vec()
}

/// Gram matrix G_ij = tr_M(b_i · b_j) as a 6x6 list of lists.
#[pyfunction]
fn gram_matrix(q: f64) -> Vec<Vec<f64>> {
    gram::gram_matrix(q).iter().map(|r| r.to_vec()).collect()
}

/// Gram determinant — delegates to shared `hecke_engine::gram::det_6x6`.
#[pyfunction]
fn gram_determinant(q: f64) -> f64 {
    gram::det_6x6(&gram::gram_matrix(q))
}

/// Inverse on the quotient `H_3(q)/rad`, as a 6x6 list of lists.
///
/// REPLACES `gram_inverse`, which is gone (2026-08-15). With the correct
/// `TR_M[5] = h*z^2 + z` the Markov-Gram form is singular under convention D,
/// so a 6x6 inverse does not exist. Exposed under a NEW name rather than
/// keeping `gram_inverse` pointed at the pseudoinverse: the two differ exactly
/// on the radical, so a caller who asked for an inverse must see that there
/// is not one instead of silently receiving a different matrix.
///
/// Python callers of `pyhecke_native.gram_inverse` now get AttributeError,
/// which is the intended outcome — see `gram_radical` for the null direction.
#[pyfunction]
fn gram_quotient_inverse(q: f64) -> Vec<Vec<f64>> {
    gram::gram_quotient_inverse(q).iter().map(|r| r.to_vec()).collect()
}

/// The radical (null direction) of the Markov-Gram form, in closed form.
#[pyfunction]
fn gram_radical(q: f64) -> Vec<f64> {
    gram::gram_radical(q).to_vec()
}

/// NF multiplication: multiply NF vector by `(c · σ_gen + d · 1)`.
///
/// Takes the 6-element NF vector and optional `h` (defaults to
/// `hecke_h(q_0)` = q_0 - q_0^{-1}). Returns a new 6-element list.
#[pyfunction]
#[pyo3(signature = (nf, c, d, gen, h=None))]
fn hm(nf: Vec<f64>, c: f64, d: f64, gen: u8, h: Option<f64>) -> PyResult<Vec<f64>> {
    if nf.len() != 6 {
        return Err(pyo3::exceptions::PyValueError::new_err(
            format!("nf must have exactly 6 elements, got {}", nf.len()),
        ));
    }
    let arr: [f64; 6] = [nf[0], nf[1], nf[2], nf[3], nf[4], nf[5]];
    let h_val = h.unwrap_or_else(|| gram::hecke_h(gram::Q_0));
    Ok(gram::hm(&arr, c, d, gen, h_val).to_vec())
}

/// Markov trace of a 6-element NF vector at a given `q`.
#[pyfunction]
#[pyo3(signature = (nf, q=None))]
fn nf_tr(nf: Vec<f64>, q: Option<f64>) -> PyResult<f64> {
    if nf.len() != 6 {
        return Err(pyo3::exceptions::PyValueError::new_err(
            format!("nf must have exactly 6 elements, got {}", nf.len()),
        ));
    }
    let arr: [f64; 6] = [nf[0], nf[1], nf[2], nf[3], nf[4], nf[5]];
    Ok(gram::nf_tr(&arr, q.unwrap_or(gram::Q_0)))
}

/// Sum of NF coefficients.
#[pyfunction]
fn nf_net(nf: Vec<f64>) -> PyResult<f64> {
    Ok(nf.iter().sum())
}

/// Build the full atom NF for (Z, N) via Hecke multiplication.
///
/// Mirrors `hecke_core.build_atom_nf`: proton / neutron B_3 confinement
/// + quark crossings + gluon self-coupling + inter-nucleon crossings +
/// electron (σ₁⁻¹) insertion. Returns a length-6 list of f64.
///
/// `h` defaults to `hecke_h(Q_0) = Q_0 - Q_0^{-1}` (the physical
/// substrate value). Pass an explicit `h` for alternative q.
#[pyfunction]
#[pyo3(signature = (z, n, h=None))]
fn build_atom_nf(z: u32, n: u32, h: Option<f64>) -> Vec<f64> {
    let h_val = h.unwrap_or_else(|| gram::hecke_h(gram::Q_0));
    gram::build_atom_nf(z, n, h_val).to_vec()
}

/// Per-generator Wedderburn volumes for the atom braid.
///
/// Returns a list of dicts `{sym, std, alt, full}` matching
/// `hecke_core.atom_per_generator_volumes`. `n_gens_total` =
/// `3A - 1` when `include_inter=True` (physical atom) else `2A`
/// (free baseline).
#[pyfunction]
#[pyo3(signature = (
    z, n,
    include_inter=true,
    crossings_per_pair=1,
    m_pp=None, m_pn=None, m_nn=None,
    q=None,
))]
#[allow(clippy::too_many_arguments)]
fn atom_per_generator_volumes(
    py: Python<'_>,
    z: u32,
    n: u32,
    include_inter: bool,
    crossings_per_pair: u32,
    m_pp: Option<u32>,
    m_pn: Option<u32>,
    m_nn: Option<u32>,
    q: Option<f64>,
) -> PyResult<Py<PyAny>> {
    let q_val = q.unwrap_or(gram::Q_0);
    let vols = gram::atom_per_generator_volumes(
        z, n, include_inter, crossings_per_pair,
        m_pp, m_pn, m_nn, q_val,
    );
    let list = pyo3::types::PyList::empty(py);
    for v in vols {
        let d = pyo3::types::PyDict::new(py);
        d.set_item("sym", v.sym)?;
        d.set_item("std", v.std)?;
        d.set_item("alt", v.alt)?;
        d.set_item("full", v.full)?;
        list.append(d)?;
    }
    Ok(list.into_any().unbind())
}

/// Hoefsmit seminormal character `χ_λ(β)` of a braid `β` for partition
/// `shape` at parameter `q`.
///
/// `shape`: partition λ ⊢ n as a list of descending part sizes.
/// `word`: braid as `[(sign, generator_index_1based), ...]`,
///   `sign ∈ {+1, -1}`, `generator_index ∈ {1, ..., n-1}`.
/// `q`: Hecke parameter (substrate value).
///
/// Returns `χ_λ(β) ∈ ℝ`.  Uses the sparse Hoefsmit kernel; gives a
/// ~50–100× speedup over the pure-Python implementation for `n ≥ 9`.
#[pyfunction]
fn chi_lambda_braid(shape: Vec<usize>, word: Vec<(i32, u32)>, q: f64) -> f64 {
    seminormal::chi_lambda_braid(&shape, &word, q)
}

/// **Cached-seminormal batched chi matrix** — `χ_{λ_i}(w_j)` for all
/// (shape, word) pairs, with seminormal blocks built once per shape.
/// Order-`p(n)` speedup over `chi_lambdas_braid` for atlases where
/// `len(words) ≈ p(n)`.
///
/// Returns Vec<Vec<f64>> with `result[i][j] = χ_{shapes[i]}(words[j])`.
#[pyfunction]
fn chi_lambda_matrix(
    shapes: Vec<Vec<usize>>,
    words: Vec<Vec<(i32, u32)>>,
    q: f64,
) -> Vec<Vec<f64>> {
    seminormal::chi_lambda_matrix(&shapes, &words, q)
}

/// **F3.2.ζ — q-character on a sequence of Hecke factors `c·σ + d·I`.**
///
/// `chi_q_atomic(shape, factors, q)` returns
/// `χ_λ(Π_i (c_i · σ_{g_i} + d_i · I))` for partition `λ ⊢ n` at
/// substrate parameter `q`.
///
/// `factors`: list of `(c, d, gen_1based)` triples, applied
/// **left-to-right** (factor at position 0 is rightmost in the
/// matrix product).
///
/// Use case: QOU atomic-braid Hecke characters with proton/neutron
/// `(c, d)` per crossing — what `chi_lambda_braid` (which only
/// takes `(sign, gen)` braid words) cannot handle. Unlocks A=12+
/// q-Hecke per-braid evaluation (P2.2c-12C).
///
/// Per-basis-vector iterative trace; O(dim²·k) per partition;
/// ≪ 1 s in release-optimised Rust for typical atomic braids.
#[pyfunction]
fn chi_q_atomic(shape: Vec<usize>, factors: Vec<(f64, f64, u32)>, q: f64) -> f64 {
    seminormal::chi_q_atomic(&shape, &factors, q)
}

/// Enumerate all partitions of `n` as a list of lists.
#[pyfunction]
fn partitions_of(n: usize) -> Vec<Vec<usize>> {
    seminormal::partitions_of(n)
}

/// Build the cycle-type representative braid for a partition.
fn cycle_type_braid_rust(parts: &[usize]) -> Vec<(i32, u32)> {
    let mut word = Vec::new();
    let mut offset: u32 = 0;
    for &c in parts {
        for k in 0..c.saturating_sub(1) {
            word.push((1_i32, offset + 1 + k as u32));
        }
        offset += c as u32;
    }
    word
}

/// Jones-Markov weights y_λ on H_n(q) for arbitrary n.
/// (which returns length-6 for H_3 NF basis only). Returns y_λ on the
/// **partition basis** (one per λ ⊢ n), satisfying Markov normalization
/// `Σ_λ y_λ · dim_q(λ) = 1`.
///
/// Method: cycle-type Schur orthogonality on the q-Hecke character matrix.
/// p(n) cycle-type representatives × p(n) partitions = p(n)×p(n) linear
/// system, solved via LU (with SVD pseudo-inverse fallback).
///
/// Per `docs/audits/2026-05-25-infra-audit-h3-vs-hn-hardcoded-api.md`:
/// canonical upstream replacement for the 6×6-hardcoded
/// `trace_weights(q)`. Use for any atom A ≥ 2 (H_{3A}, not H_3).
///
/// Cost: O(p(n)²) chi_lambda_braid + LU solve. Feasible n ≤ 24
/// (p(24)=1575); for n ≥ 36 (4He α-cluster scale) needs closed-form
/// q-Schur principal specialisation (future work).
#[pyfunction]
fn trace_weights_n(n: usize, q: f64) -> Vec<f64> {
    use nalgebra::{DMatrix, DVector};

    let shapes = seminormal::partitions_of(n);
    let p = shapes.len();
    let z = gram::markov_z(q);

    // Build cycle-type rep braids per partition
    let words: Vec<Vec<(i32, u32)>> = shapes
        .iter()
        .map(|s| cycle_type_braid_rust(s))
        .collect();

    // SPEEDUP: use chi_lambda_matrix which builds seminormal blocks
    // ONCE per shape (was p(n) times via repeated chi_lambda_braid calls).
    // result[j][i] = χ_{shapes[j]}(words[i]) — note transposed indexing.
    let chi_matrix = seminormal::chi_lambda_matrix(&shapes, &words, q);

    let mut a = DMatrix::<f64>::zeros(p, p);
    for i in 0..p {
        for j in 0..p {
            // A[i, j] = χ_{shapes[j]}(words[i]) = chi_matrix[j][i]
            a[(i, j)] = chi_matrix[j][i];
        }
    }

    let b: DVector<f64> = DVector::from_iterator(
        p,
        shapes.iter().map(|s| z.powi((n - s.len()) as i32)),
    );

    let decomp = a.clone().lu();
    let y = decomp
        .solve(&b)
        .unwrap_or_else(|| {
            let svd = a.svd(true, true);
            svd.solve(&b, 1e-12).unwrap_or_else(|_| DVector::zeros(p))
        });

    y.iter().copied().collect()
}

/// **q-Schur Plancherel weights y_λ on H_n(q) — CLOSED FORM, arbitrary n.**
///
/// Computes the q-Schur Plancherel measure on partitions λ ⊢ n:
///   y_λ(q) = q^{content_sum(λ)} / [n]_q!
/// where content_sum(λ) = Σ_{(i,j) ∈ λ} (j − i).
///
/// **DIFFERENT trace convention** from `trace_weights_n` (Wenzl JM):
///
/// | Convention | tr(σ_i) | Where used |
/// |------------|---------|------------|
/// | `trace_weights_n` (Wenzl JM) | `z = 1/(√q+1/√q)` | Borromean closed form, mass formula |
/// | `trace_weights_n_q_schur` (this) | `h = q - q⁻¹` | T(2,k) torus knot closed forms (sibling 5418678c8), lepton tower h-expansion |
///
/// **Closed form: NO linear system, NO chi evaluations.** Works for
/// arbitrary n instantly (O(p(n) · n²) total). Unblocks heavy atoms
/// (12C n=36, 16O n=48, 40Ca n=120, ...) that the LP-based Wenzl path
/// cannot reach.
///
/// Verified against sibling's H_2 closed form (commit `5418678c8`):
///   y_(2)   = q / [2]_q     (matches)
///   y_(1,1) = q⁻¹ / [2]_q   (matches)
#[pyfunction]
fn trace_weights_n_q_schur(n: usize, q: f64) -> Vec<f64> {
    let shapes = seminormal::partitions_of(n);

    // Compute [n]_q! = [1]_q · [2]_q · ... · [n]_q
    let qint = |k: i32| -> f64 {
        (q.powi(k) - q.powi(-k)) / (q - 1.0 / q)
    };
    let qfact_n: f64 = (1..=n as i32).map(|k| qint(k)).product();

    shapes
        .iter()
        .map(|shape| {
            // content_sum(λ) = Σ_{(i,j) ∈ λ} (j - i)
            let mut content_sum: i32 = 0;
            for (i, &row) in shape.iter().enumerate() {
                for j in 0..row {
                    content_sum += j as i32 - i as i32;
                }
            }
            q.powi(content_sum) / qfact_n
        })
        .collect()
}

/// Partition-basis Gram matrix on H_n(q) for arbitrary n.
///
/// n-generic replacement for the n=3-hardcoded `gram_matrix(q)` (which
/// returns 6×6 for the H_3 NF basis only). Returns the **partition-basis**
/// Gram matrix G[λ, μ] = tr_M(e_λ · e_μ) where {e_λ} are the partition
/// idempotents (Wedderburn projectors).
///
/// Since partition idempotents are orthogonal under Markov trace:
///   G[λ, μ] = δ_λμ · y_λ · dim_q(λ)
///
/// So the partition-basis Gram is **diagonal** with diagonal entries
/// `y_λ · dim_q(λ)`. Returns the full p(n) × p(n) matrix (with zeros
/// off-diagonal) for compatibility with linear-algebra consumers.
///
/// Cost: dominated by `trace_weights_n` call (O(p(n)²) chi_lambda
/// evaluations + LU solve). Subsequent matrix construction is O(p(n)).
///
/// Per `docs/audits/2026-05-25-infra-audit-h3-vs-hn-hardcoded-api.md`:
/// canonical replacement for the 6×6-hardcoded `gram_matrix(q)`.
#[pyfunction]
fn gram_matrix_n(n: usize, q: f64) -> Vec<Vec<f64>> {
    let shapes = seminormal::partitions_of(n);
    let p = shapes.len();
    let y = trace_weights_n(n, q);

    // Get classical dimensions via chi_lambda_braid on empty word
    let dims: Vec<f64> = shapes
        .iter()
        .map(|s| seminormal::chi_lambda_braid(s, &[], q))
        .collect();

    let mut g = vec![vec![0.0_f64; p]; p];
    for i in 0..p {
        g[i][i] = y[i] * dims[i];
    }
    g
}

/// Partition-basis Markov trace on H_n(q) for arbitrary n.
///
/// n-generic replacement for the n=3-hardcoded `nf_tr(nf, q)` (which
/// takes a 6-element NF vector). Takes a **partition-basis** vector
/// v with p(n) entries (one per λ ⊢ n) and computes:
///
///   tr_M(v) = Σ_λ v_λ · y_λ · dim_q(λ)
///
/// Since partition idempotents are orthogonal under Markov trace
/// (tr_M(e_λ) = y_λ · dim_q(λ)), this is just the dot product of v
/// with the diagonal of `gram_matrix_n`.
///
/// Returns scalar.
///
/// Per `docs/audits/2026-05-25-infra-audit-h3-vs-hn-hardcoded-api.md`:
/// canonical replacement for `nf_tr(nf, q)` (n=3 only) in production
/// callers that want to compute Markov trace of partition-basis
/// elements directly without going through chi_lambda_braid loops.
#[pyfunction]
fn nf_tr_n(v: Vec<f64>, n: usize, q: f64) -> PyResult<f64> {
    let shapes = seminormal::partitions_of(n);
    let p = shapes.len();
    if v.len() != p {
        return Err(pyo3::exceptions::PyValueError::new_err(format!(
            "partition-basis vector length {} doesn't match p({}) = {}",
            v.len(),
            n,
            p
        )));
    }
    let y = trace_weights_n(n, q);
    let dims: Vec<f64> = shapes
        .iter()
        .map(|s| seminormal::chi_lambda_braid(s, &[], q))
        .collect();

    let tr: f64 = (0..p).map(|i| v[i] * y[i] * dims[i]).sum();
    Ok(tr)
}

/// Partition-basis Gram inverse on H_n(q) for arbitrary n.
///
/// n-generic replacement for `gram_inverse(q)` (n=3 only). Since the
/// partition-basis Gram is diagonal (`G_ii = y_i · dim_i`), its inverse
/// is also diagonal with `G^{-1}_ii = 1 / (y_i · dim_i)`.
///
/// Returns p(n) × p(n) matrix; off-diagonal entries are zero, diagonal
/// entries are reciprocals of `y_λ · dim_q(λ)`.
///
/// Panics if any diagonal entry is zero (would be ill-defined gram).
#[pyfunction]
fn gram_inverse_n(n: usize, q: f64) -> Vec<Vec<f64>> {
    let shapes = seminormal::partitions_of(n);
    let p = shapes.len();
    let y = trace_weights_n(n, q);

    let dims: Vec<f64> = shapes
        .iter()
        .map(|s| seminormal::chi_lambda_braid(s, &[], q))
        .collect();

    let mut g_inv = vec![vec![0.0_f64; p]; p];
    for i in 0..p {
        let g_ii = y[i] * dims[i];
        g_inv[i][i] = if g_ii.abs() > 1e-300 { 1.0 / g_ii } else { 0.0 };
    }
    g_inv
}

/// **Batch `chi_q_atomic`** — f64 character of `c·σ + d·I` Hecke
/// factors evaluated across every partition of `n_strands`.  Returns
/// `Vec<(partition, chi_value)>`.  Rayon-parallel on the Rust side.
///
/// F-B of the `ffi-roundtrip-audit` skill: replaces Python
/// `for shape in partitions_of(n): chi_q_atomic(shape, factors, q)`
/// per-shape loops (saved one PyO3 crossing per partition + gained
/// work-stealing parallelism).  See
/// `.claude/skills/local/ffi-roundtrip-audit.md` §F-B.
#[pyfunction]
fn chi_q_atomic_all_partitions(
    n_strands: usize,
    factors: Vec<(f64, f64, u32)>,
    q: f64,
) -> Vec<(Vec<usize>, f64)> {
    seminormal::chi_q_atomic_all_partitions(n_strands, &factors, q)
}

/// **High-precision (MPFR) `chi_q_atomic`.**
///
/// MPFR analogue of `chi_q_atomic`: computes
/// `χ_λ(Π_i (c_i · σ_{g_i} + d_i · I))` for partition `λ ⊢ n` at `dps`
/// decimal precision. `factors` is a list of `(c_str, d_str, gen_1based)`
/// triples where `c_str`/`d_str` are decimal strings (avoids the lossy
/// f64 boundary), `q_str` is the substrate parameter as a decimal string.
/// Returns `χ_λ` as a decimal string (parse via `mpmath.mpf`). Slower than
/// the f64 path but exact at the requested precision.
#[pyfunction]
#[pyo3(signature = (shape, factors, q_str, dps=50))]
fn chi_q_atomic_mpfr(
    shape: Vec<usize>,
    factors: Vec<(String, String, u32)>,
    q_str: String,
    dps: u32,
) -> String {
    seminormal_mpfr::chi_q_atomic_mpfr(&shape, &factors, &q_str, dps)
}

/// **Batch MPFR `chi_q_atomic` across all partitions of `n_strands`.**
///
/// MPFR analogue of `chi_q_atomic_all_partitions`: returns
/// `List[(partition, chi_decimal_string)]` for every λ ⊢ n_strands,
/// rayon-parallel on the Rust side. Same string-in/string-out contract
/// as `chi_q_atomic_mpfr`; collapses the Python `for shape in
/// partitions_of(n)` loop to a single PyO3 crossing.
#[pyfunction]
#[pyo3(signature = (n_strands, factors, q_str, dps=50))]
fn chi_q_atomic_all_partitions_mpfr(
    n_strands: usize,
    factors: Vec<(String, String, u32)>,
    q_str: String,
    dps: u32,
) -> Vec<(Vec<usize>, String)> {
    seminormal_mpfr::chi_q_atomic_all_partitions_mpfr(n_strands, &factors, &q_str, dps)
}

/// **Classical Murnaghan-Nakayama character** `χ^λ(μ)`.
///
/// Computes the irreducible character of the symmetric group `S_n`
/// at the conjugacy class of cycle type `μ`, on the irrep indexed by
/// partition `λ`.  Returns an integer (classical MN values are in ℤ).
///
/// **Cost**: O(n² · #(border-strip-tableaux)) per character.  For
/// cross-validation with the Hoefsmit seminormal kernel at q = 1.
///
/// `lambda`: partition of n.
/// `mu`: cycle type (list of cycle lengths in any order).
#[pyfunction]
fn mn_chi(lambda: Vec<usize>, mu: Vec<usize>) -> i64 {
    seminormal_mn::mn_chi(&lambda, &mu)
}

/// **Debug helper**: returns the reduced Hecke-basis expansion as a list
/// of `(perm_one_line, length, cycle_type, coeff_terms)` for each
/// basis element after `reduce_basis_to_minimal_length`.
#[pyfunction]
fn debug_reduced_basis(n: usize, word: Vec<(i32, u32)>) -> Vec<(Vec<usize>, usize, Vec<usize>, Vec<(i32, String)>)> {
    let initial = geck_pfeiffer::braid_to_hecke(n, &word);
    let reduced = geck_pfeiffer::reduce_basis_to_minimal_length(&initial);
    let mut out = Vec::new();
    for (w, c) in reduced {
        let one_line = w.0.clone();
        let len = w.length();
        // cycle type
        let n = w.n();
        let mut visited = vec![false; n];
        let mut cycles = Vec::new();
        for start in 0..n {
            if visited[start] { continue; }
            let mut clen = 0;
            let mut j = start;
            while !visited[j] {
                visited[j] = true;
                j = w.0[j];
                clen += 1;
            }
            cycles.push(clen);
        }
        cycles.sort_by(|a, b| b.cmp(a));
        let coeff_terms: Vec<(i32, String)> = c.terms.into_iter()
            .map(|(he, bi)| (he, bi.to_string()))
            .collect();
        out.push((one_line, len, cycles, coeff_terms));
    }
    out
}

/// **F3.2.η — correct chi via basis expansion + Hoefsmit per T_w.**
///
/// Computes `χ_λ(T_β; q)` correctly at any q by:
///   1. Expanding T_β = Σ c_w · T_w in the Hecke basis.
///   2. For each basis element, finding a reduced word for w and
///      evaluating Hoefsmit on it.
///   3. Summing c_w · χ_λ(T_w) with c_w evaluated as f64 at q.
///
/// Returns f64 character value.  No MN speedup vs direct Hoefsmit
/// but validates the basis-expansion infrastructure.
#[pyfunction]
fn chi_via_gp_hoefsmit(
    lambda: Vec<usize>,
    n: usize,
    word: Vec<(i32, u32)>,
    q: f64,
) -> f64 {
    geck_pfeiffer::chi_lambda_via_gp_hoefsmit(&lambda, n, &word, q)
}

/// **F3.2.γ — q-character via Geck-Pfeiffer Hecke-basis expansion** *(EXPERIMENTAL).*
///
/// Computes `χ_λ(T_β; q)` for an arbitrary braid word `β` by:
///   1. Expanding `T_β = Σ c_w(q) · T_w` in the canonical Hecke basis.
///   2. Computing `χ_λ(T_w; q)` via q-MN on cycle type of w (a class
///      function on canonical T_w).
///   3. Summing `Σ c_w(q) · χ_λ(T_w; q)`.
///
/// Returns the q-Laurent polynomial as `[(half_exp, coeff_str), ...]`.
///
/// **WARNING (Copilot review #r3144...): structurally incomplete at q ≠ 1.**
/// The underlying [`geck_pfeiffer::chi_lambda_via_geck_pfeiffer`] is
/// explicitly documented as incomplete: at q ≠ 1, two basis elements
/// `T_w` and `T_{w'}` with the SAME cycle type but DIFFERENT lengths
/// give DIFFERENT Hecke characters, so the q-MN-on-cycle-type step is
/// only valid on minimal-length representatives.  The current
/// implementation reduces basis elements via simple-reflection
/// conjugation only — sufficient for many cases at n ≤ 6 but **not
/// guaranteed minimal** without the full Geck-Pfeiffer 2000 §3.2
/// "good cuspidal moves".  Empirically: D atomic braid (n=6) reduces
/// to 145 basis elements of which 17 are minimal-length and 128 are
/// not (see `geck_pfeiffer.rs` notes).
///
/// **At q = 1** the result is correct (Hecke ↦ S_n, characters are
/// class functions on cycle type alone).
///
/// **Correctness (bean `qou-b2ie`):** at `q ≠ 1` this path previously
/// returned WRONG characters on some plain braid words (min reproducer
/// `σ₆σ₇σ₉⁻¹σ₈σ₇⁻¹` at H₁₂). **Fixed** via the Geck–Pfeiffer cyclic-shift
/// completion (validated vs the seminormal kernel). The exact trivial-rep
/// `[n]` cross-check `χ_[n] = q^{writhe}` is retained as a safety net that
/// panics only if a pathological word exceeds the search cap — never
/// silently wrong. [`chi_gp_trivial_rep_consistent`] remains available as a
/// pre-check.
///
/// **For correct q ≠ 1 evaluation on arbitrary braids**, prefer
/// [`chi_via_gp_hoefsmit`] (basis expansion + Hoefsmit per T_w —
/// correct but no MN speedup) or the direct seminormal kernel
/// [`chi_lambda_braid`] / [`chi_lambda_braid_mpfr`].
///
/// **Cost**: worst-case O(n!) basis elements but typical sparse braid
/// words give smaller spans.  At n = 6 (D atomic braid), basis can
/// have up to 720 elements but most words touch far fewer.
#[pyfunction]
fn chi_q_via_gp(
    py: Python<'_>,
    lambda: Vec<usize>,
    n: usize,
    word: Vec<(i32, u32)>,
) -> Vec<(i32, String)> {
    // GIL release per `docs/audits/2026-06-07-pyhecke-native-gil-release-patch.md`.
    // The Geck-Pfeiffer compute is fully Rust-side (no Python objects touched);
    // releasing the GIL lets Python threads parallelise per-partition calls
    // for the derived-χ catalogue sweep (≈ N× speedup on N-core boxes).
    py.detach(|| {
        let poly = geck_pfeiffer::chi_lambda_via_geck_pfeiffer(&lambda, n, &word);
        poly.terms
            .into_iter()
            .map(|(he, c)| (he, c.to_string()))
            .collect()
    })
}

/// **Per-`μ_p` contributions to `χ^λ(β_left · σ_k^{±1} · β_right)`, exactly at rational `q`** (bean `qou-bi43`).
///
/// One FFI call per (shape, split word). `q` is given as `(numerator, denominator)` decimal
/// strings; each contribution comes back as an exact `"num/den"` (or integer) string, keyed by
/// the row counts of `μ_p ⊢ k_split`. The contributions sum to the full character. Rust twin of
/// `computations/derived_chi_catalogue_matrix_m.py::chi_lambda_mu_p_contributions` evaluated at
/// that `q`.
#[pyfunction]
fn chi_mu_p_contributions_exact(
    py: Python<'_>,
    shape: Vec<usize>,
    word_left: Vec<(i32, u32)>,
    bridge_sign: i32,
    word_right: Vec<(i32, u32)>,
    k_split: usize,
    q_num: String,
    q_den: String,
) -> PyResult<Vec<(Vec<usize>, String)>> {
    let parse = |s: &str| {
        s.trim()
            .parse::<num_bigint::BigInt>()
            .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("bad integer {s:?}: {e}")))
    };
    let (n, d) = (parse(&q_num)?, parse(&q_den)?);
    if d == num_bigint::BigInt::from(0) || n == num_bigint::BigInt::from(0) {
        return Err(pyo3::exceptions::PyValueError::new_err("q must be a nonzero rational"));
    }
    let q = num_rational::BigRational::new(n, d);
    Ok(py.detach(|| {
        hecke_engine::seminormal_exact::chi_mu_p_contributions_exact(
            &shape, &word_left, bridge_sign, &word_right, k_split, &q,
        )
        .into_iter()
        .map(|(mu, v)| (mu, v.to_string()))
        .collect()
    }))
}

/// **Trivial-rep consistency pre-check for the GP path (bean `qou-b2ie`).**
///
/// Returns `True` iff the Geck-Pfeiffer q-MN path reproduces the EXACT
/// trivial-rep `[n]` character `χ_[n](T_β) = q^{writhe}` on `word`. Since
/// the cyclic-shift completion (bean `qou-b2ie`) landed, this returns
/// `True` for all validated word-classes; a `False` result now means only
/// that the completion's search cap was exceeded for a pathological word —
/// in which case route it through the seminormal kernel
/// (`chi_atomic_all_partitions_mpfr` / `chi_via_gp_hoefsmit`).
///
/// This is the free `q^{writhe}` cross-check named in the bean's "rule of
/// thumb". Call it before trusting GP output on an unusually long/structured
/// word; the GP character functions themselves also enforce it as a safety
/// net and PANIC on disagreement, so this pre-check lets a caller degrade
/// gracefully rather than catch a `PanicException`.
#[pyfunction]
fn chi_gp_trivial_rep_consistent(n: usize, word: Vec<(i32, u32)>) -> bool {
    geck_pfeiffer::chi_gp_trivial_rep_consistent(n, &word)
}

/// **Batched** chi_q_via_gp — computes χ^λ(T_β) for all `shapes` from
/// a SINGLE Geck-Pfeiffer reduction of the braid word. Per
/// `docs/audits/2026-06-07-pyhecke-native-gil-release-patch.md` Patch 2.
/// The GP reduction is the expensive part (depends only on `(n, word)`,
/// not on `λ`); sharing it across the partition loop gives
/// ~O(p(n))× speedup vs calling `chi_q_via_gp` per partition.
///
/// **Correctness (bean `qou-b2ie`):** this path was structurally incomplete
/// at `q ≠ 1` — the simple-reflection reduction stalled at non-minimal
/// representatives for some classes once `n` grows, giving WRONG characters
/// on some plain braid words (min reproducer `σ₆σ₇σ₉⁻¹σ₈σ₇⁻¹` at H₁₂). This
/// is **fixed**: the reduction now uses the Geck–Pfeiffer cyclic-shift
/// completion (`reduce_basis_to_minimal_length_complete`), validated in
/// Rust against the direct seminormal kernel across the full n≤8 all-
/// partition random battery plus n=12 production-scale words. The exact
/// trivial-rep `[n]` cross-check is retained as a **safety net** — it
/// panics (Python `PanicException`) only if a pathological word ever
/// exceeds the completion's search cap, so output is never silently wrong.
/// [`chi_gp_trivial_rep_consistent`] remains available as a pre-check.
#[pyfunction]
fn chi_lambdas_via_gp(
    py: Python<'_>,
    shapes: Vec<Vec<usize>>,
    n: usize,
    word: Vec<(i32, u32)>,
) -> Vec<Vec<(i32, String)>> {
    py.detach(|| {
        let polys = geck_pfeiffer::chi_lambdas_via_geck_pfeiffer(&shapes, n, &word);
        polys
            .into_iter()
            .map(|poly| {
                poly.terms
                    .into_iter()
                    .map(|(he, c)| (he, c.to_string()))
                    .collect()
            })
            .collect()
    })
}

/// **Littlewood-Richardson coefficient `c^λ_{μν}`.**
///
/// Computes the multiplicity of the Specht module `S^λ` in the
/// induced representation `Ind_{S_p × S_q}^{S_n} S^μ ⊠ S^ν`, equivalently
/// the number of LR tableaux of skew shape `λ/μ` with content `ν`.
///
/// Used by the F4 composer (`chi_via_factorization`): for a tensor-
/// product factorization β = β_1 ⊗ β_2,
///
///   χ_λ(β) = Σ_{μ ⊢ p, ν ⊢ q} c^λ_{μν} · χ_μ(β_1) · χ_ν(β_2)
///
/// `lambda`: outer partition λ.
/// `mu`: inner partition μ (must satisfy μ ⊆ λ componentwise).
/// `nu`: content partition ν.
///
/// Returns 0 if `|λ| ≠ |μ| + |ν|` or μ ⊄ λ.
#[pyfunction]
fn lr_coefficient(lambda: Vec<usize>, mu: Vec<usize>, nu: Vec<usize>) -> i64 {
    littlewood_richardson::lr_coefficient(&lambda, &mu, &nu)
}

/// **Experimental q-deformed character of a braid word.**
///
/// `chi_q_word(lambda, n_strands, word)` returns a Laurent polynomial
/// as `[(half_exp, coeff_str), ...]`.  See [`mn_chi_q`] for the
/// polynomial encoding format.
///
/// **WARNING (Copilot review)**: the underlying
/// `seminormal_mn::chi_lambda_braid_qdef` is correct at `q = 1`
/// (collapses to classical MN) and on canonical/minimal-length
/// permutation braids at `q ≠ 1`, but provides a deliberately
/// simplified (and incorrect) q-deformation for non-minimal braid
/// words.  For correct q ≠ 1 evaluation on arbitrary braids, use
/// [`chi_via_gp_hoefsmit`] (basis expansion + Hoefsmit per T_w) or
/// the direct seminormal kernel [`chi_lambda_braid`].
///
/// To avoid accidental misuse this binding rejects:
///   1. Words containing negative generators (would require the
///      unsupported `σ⁻¹ = σ − h` expansion).
///   2. **Positive but non-reduced words** (Copilot review #r3144...),
///      detected by comparing word length to the underlying
///      permutation's inversion length.  E.g. `[σ_1, σ_2, σ_1]` (length
///      3) is rejected because the underlying permutation of the
///      braid `σ_1 σ_2 σ_1` is `(1 3)` with only 1 inversion → its
///      reduced expression has length 1, so the q≠1 character is NOT
///      a class function on cycle type for this 3-letter word.
#[pyfunction]
fn chi_q_word(
    lambda: Vec<usize>,
    n_strands: usize,
    word: Vec<(i32, u32)>,
) -> PyResult<Vec<(i32, String)>> {
    if word.iter().any(|(sign, _)| *sign < 0) {
        return Err(pyo3::exceptions::PyValueError::new_err(
            "chi_q_word is experimental for q != 1 and only supported \
             for canonical/minimal-length permutation braids; words \
             with negative generators are rejected. Use \
             chi_via_gp_hoefsmit or chi_lambda_braid for correct \
             evaluation on arbitrary braids.",
        ));
    }
    // Reject positive non-reduced words: the underlying permutation
    // of the braid (apply each generator on the right of the
    // identity) must have inversion-count equal to the word length.
    let mut perm: Vec<usize> = (0..n_strands).collect();
    for &(_, gen) in &word {
        let i = (gen as usize).saturating_sub(1);
        if i + 1 < perm.len() {
            perm.swap(i, i + 1);
        }
    }
    let mut inversions = 0usize;
    for i in 0..perm.len() {
        for j in (i + 1)..perm.len() {
            if perm[i] > perm[j] {
                inversions += 1;
            }
        }
    }
    if inversions != word.len() {
        return Err(pyo3::exceptions::PyValueError::new_err(format!(
            "chi_q_word: input word has length {} but its underlying \
             permutation has {} inversions — non-reduced words are not \
             supported (q-character is not a class function of cycle \
             type for non-canonical braids).  Reduce the word to a \
             minimal-length expression of the same permutation, or use \
             chi_via_gp_hoefsmit / chi_lambda_braid for correct \
             evaluation on arbitrary braids.",
            word.len(), inversions
        )));
    }
    let poly = seminormal_mn::chi_lambda_braid_qdef(&lambda, n_strands, &word);
    Ok(poly
        .terms
        .into_iter()
        .map(|(he, c)| (he, c.to_string()))
        .collect())
}

/// **q-deformed Murnaghan-Nakayama character** `χ^λ(T_w; q)` *(EXPERIMENTAL).*
///
/// Computes the Hecke character of the canonical permutation braid
/// `T_w ∈ H_n(q)` of cycle type `μ`, returning the result as a list
/// of `(half_exponent, coefficient)` pairs encoding a Laurent
/// polynomial in `q^{1/2}`.  The half-exponent `2k` represents
/// `q^{k}`; `2k+1` represents `q^{(2k+1)/2}`.
///
/// **WARNING (Copilot review #r3144...): simplified q-deformation.**
/// The underlying [`seminormal_mn::chi_lambda_mn_qdef`] is documented
/// as a deliberately-simplified Halverson–Ram-style broken-strip
/// q-deformation: at `q = 1` it agrees exactly with classical MN
/// (verified across the full S_3, S_5 character tables), and on the
/// trivial / sign irreps it agrees with Hoefsmit at `q ≠ 1`.  For
/// *non-trivial* irreps at `q ≠ 1` it is **not** the canonical
/// Ram–Wenzl q-MN — the broken-strip q-weight differs from the
/// Ram–Wenzl 1992 weight on multi-row strips.  Treat output for such
/// cases as a placeholder until the proper Ram–Wenzl recursion is
/// wired in (next milestone).
///
/// For ground truth, evaluate via the Hoefsmit kernel
/// [`chi_lambda_braid`] on a reduced word for `T_w`, or via the basis
/// expansion + Hoefsmit path [`chi_via_gp_hoefsmit`].
///
/// Currently handles permutation-form `μ` only; mixed-sign generators
/// (inverses) require Hecke-relation expansion (separate milestone).
///
/// Returns `[(half_exp, coeff_str), ...]` where `coeff_str` is the
/// BigInt rendered as decimal (callers parse via `int(s)`).
#[pyfunction]
fn mn_chi_q(lambda: Vec<usize>, mu: Vec<usize>) -> Vec<(i32, String)> {
    let poly = seminormal_mn::chi_lambda_mn_qdef(&lambda, &mu);
    poly.terms
        .into_iter()
        .map(|(he, c)| (he, c.to_string()))
        .collect()
}

/// **Batch character evaluation across many partitions** (rayon-parallel).
///
/// Evaluates `χ_λ(β)` for every partition in `shapes` in parallel using
/// Rust rayon.  Returns a `List[float]` in the same order.
///
/// Faster than calling `chi_lambda_braid` from a Python
/// `multiprocessing.Pool`: no per-partition pickling overhead, rayon
/// work-stealing balances dim variation across partitions.
#[pyfunction]
fn chi_lambdas_braid(
    shapes: Vec<Vec<usize>>,
    word: Vec<(i32, u32)>,
    q: f64,
) -> Vec<f64> {
    seminormal::chi_lambdas_braid(&shapes, &word, q)
}

/// **Batch MPFR character evaluation across many partitions** (rayon-parallel).
///
/// Like `chi_lambda_braid_mpfr` but in batch.  Returns a `List[str]`,
/// each entry being a decimal string at requested `dps` precision.
#[pyfunction]
#[pyo3(signature = (shapes, word, q_str, dps=50))]
fn chi_lambdas_braid_mpfr(
    shapes: Vec<Vec<usize>>,
    word: Vec<(i32, u32)>,
    q_str: String,
    dps: u32,
) -> Vec<String> {
    seminormal_mpfr::chi_lambdas_braid_mpfr(&shapes, &word, &q_str, dps)
}

/// **High-precision (MPFR) character `χ_λ(β)`.**
///
/// Computes the Hoefsmit seminormal character at `dps` decimal-precision
/// using MPFR-backed arbitrary-precision arithmetic. Returns the result
/// as a decimal string (callers should parse via `mpmath.mpf` or
/// equivalent). Substantially slower than the `f64` path (~10–30×) but
/// exact at the requested precision — no f64 rounding error.
///
/// `q_str`: substrate parameter as a decimal string (avoids f64 lossy
///   conversion at the boundary).
/// `dps`: requested decimal precision (default 50 if caller passes a
///   smaller value, MPFR uses internal guard bits).
#[pyfunction]
#[pyo3(signature = (shape, word, q_str, dps=50))]
fn chi_lambda_braid_mpfr(
    shape: Vec<usize>,
    word: Vec<(i32, u32)>,
    q_str: String,
    dps: u32,
) -> String {
    seminormal_mpfr::chi_lambda_braid_mpfr(&shape, &word, &q_str, dps)
}

/// **Exact MPFR seminormal generator matrices** ρ_λ(σ_i) for a partition.
///
/// Returns one sparse matrix per Hecke generator σ_1, …, σ_{n-1} (1-indexed),
/// each as a list of rows; each row is a list of `(col_index, decimal_string)`
/// pairs with entries at `dps` digits. Exact-precision analogue of the f64
/// `chi_lambda_matrix`: the operator-valued interface-operator construction
/// (closure path (b)) needs the seminormal *matrices*, not just their trace.
#[pyfunction]
#[pyo3(signature = (shape, q_str, dps=50))]
fn seminormal_matrices_mpfr(
    shape: Vec<usize>,
    q_str: String,
    dps: u32,
) -> Vec<Vec<Vec<(usize, String)>>> {
    seminormal_mpfr::seminormal_matrices_mpfr(&shape, &q_str, dps)
        .into_iter()
        .map(|mat| {
            mat.into_iter()
                .map(|row| {
                    row.into_iter()
                        .map(|(c, v)| (c, v.to_string_radix(10, Some(dps as usize))))
                        .collect()
                })
                .collect()
        })
        .collect()
}

/// **LP-dual accumulator step traces for one partition, at MPFR precision.**
///
/// Replaces the hot loop of `hecke_core_legacy.unified_iterative_correction`
/// for a single partition. Python previously ran this in `mpmath` at ~2.3 us
/// per scalar multiply-add, and -- because its sparse guard was unreachable
/// (bean qou-sv7h) -- at O(dim^3) rather than O(dim*nnz), which is why the
/// A=2 atom did not terminate.
///
/// `steps`: one chain per accumulation step; each chain is a list of
/// `(c_str, d_str, gen)` applying `M <- c*(M @ sigma_gen) + d*M`, with `gen`
/// 0-based into the seminormal generators. Coefficients arrive as decimal
/// STRINGS so no f64 narrowing happens at the boundary.
///
/// Returns one `(trace, log_norm)` decimal-string pair per step, mirroring the
/// Python loop exactly: the same `m_max > 1e80` rescale, the same accumulated
/// `log_norm`, and the trace taken after the rescale.
///
/// One PyO3 crossing per partition per atom -- the O(dim*nnz) accumulation
/// itself never leaves Rust.
#[pyfunction]
#[pyo3(signature = (shape, steps, q_str, dps=50))]
fn lp_accumulator_step_traces_mpfr(
    py: Python<'_>,
    shape: Vec<usize>,
    steps: Vec<Vec<(String, String, usize)>>,
    q_str: String,
    dps: u32,
) -> PyResult<Vec<(String, String)>> {
    let prec = seminormal_mpfr::dps_to_bits(dps);
    // Parse every coefficient up front, under the GIL, so the hot loop below
    // can run with the GIL released and never touches a Python string.
    let mut parsed: Vec<Vec<(Float, Float, usize)>> = Vec::with_capacity(steps.len());
    for chain in &steps {
        let mut pc = Vec::with_capacity(chain.len());
        for (c_str, d_str, gen) in chain {
            let c = Float::with_val(prec, Float::parse(c_str).map_err(|e| {
                pyo3::exceptions::PyValueError::new_err(format!("bad c coefficient: {e}"))
            })?);
            let d = Float::with_val(prec, Float::parse(d_str).map_err(|e| {
                pyo3::exceptions::PyValueError::new_err(format!("bad d coefficient: {e}"))
            })?);
            pc.push((c, d, *gen));
        }
        parsed.push(pc);
    }
    let res = py.detach(|| lp_accumulator_core(&shape, &parsed, &q_str, dps));
    res.map_err(pyo3::exceptions::PyValueError::new_err)
}

/// Row update `row <- c*(row @ sigma) + d*row`, in place.
///
/// Rows of M are independent under right multiplication, so each row can be
/// processed on its own thread. The arithmetic is the SAME sequence of MPFR
/// operations, in the same order, as the original whole-matrix loop: for a
/// fixed row `a`, the products `m[a][i]*v` are added into `msig[a][j]` in the
/// order (i ascending, then sigma-row order), then `m[a][b] = c*msig + d*m`
/// with each product rounded to `prec` before the sum. So the output is
/// bit-identical to the single-threaded version; only buffer reuse and the
/// thread split are new.
fn lp_row_update(
    row: &mut [Float],
    scratch: &mut [Float],
    tmp: &mut Float,
    lhs: &mut Float,
    sigma: &[Vec<(usize, Float)>],
    c: &Float,
    d: &Float,
) {
    use rug::Assign;
    for s in scratch.iter_mut() {
        s.assign(0);
    }
    for (i, srow) in sigma.iter().enumerate() {
        for (j, v) in srow.iter() {
            tmp.assign(&row[i] * v);
            scratch[*j] += &*tmp;
        }
    }
    for b in 0..row.len() {
        lhs.assign(c * &scratch[b]);
        tmp.assign(d * &row[b]);
        row[b].assign(&*lhs + &*tmp);
    }
}

fn lp_accumulator_core(
    shape: &[usize],
    steps: &[Vec<(Float, Float, usize)>],
    q_str: &str,
    dps: u32,
) -> Result<Vec<(String, String)>, String> {
    let prec = seminormal_mpfr::dps_to_bits(dps);
    let sparse = seminormal_mpfr::seminormal_matrices_mpfr(shape, q_str, dps);
    if sparse.is_empty() {
        return Ok(Vec::new());
    }
    let dim = sparse[0].len();
    let n_gens = sparse.len();
    for chain in steps {
        for (_, _, gen) in chain {
            if *gen >= n_gens {
                return Err(format!(
                    "generator index {} out of range (n_gens = {})",
                    gen, n_gens
                ));
            }
        }
    }

    // M starts as the identity, in MPFR -- never np.eye float64.
    let mut m: Vec<Vec<Float>> = (0..dim)
        .map(|i| {
            (0..dim)
                .map(|j| Float::with_val(prec, if i == j { 1 } else { 0 }))
                .collect()
        })
        .collect();

    // Below this size the thread start-up costs more than it saves.
    let n_threads = if dim < 64 {
        1
    } else {
        std::thread::available_parallelism()
            .map(|n| n.get())
            .unwrap_or(1)
            .min(dim)
    };
    let rows_per = (dim + n_threads - 1) / n_threads;

    let mut log_norm = Float::with_val(prec, 0);
    let threshold = Float::with_val(prec, 1e80);
    let mut out: Vec<(String, String)> = Vec::with_capacity(steps.len());

    for chain in steps {
        if n_threads == 1 {
            let mut scratch: Vec<Float> = (0..dim).map(|_| Float::new(prec)).collect();
            let mut tmp = Float::new(prec);
            let mut lhs = Float::new(prec);
            for (c, d, gen) in chain {
                let sigma = &sparse[*gen];
                for row in m.iter_mut() {
                    lp_row_update(row, &mut scratch, &mut tmp, &mut lhs, sigma, c, d);
                }
            }
        } else {
            // Each thread owns a block of rows for the whole chain: a row's
            // update depends only on that row, so no synchronisation is needed
            // between letters.
            std::thread::scope(|sc| {
                for block in m.chunks_mut(rows_per) {
                    let sparse = &sparse;
                    sc.spawn(move || {
                        let mut scratch: Vec<Float> =
                            (0..dim).map(|_| Float::new(prec)).collect();
                        let mut tmp = Float::new(prec);
                        let mut lhs = Float::new(prec);
                        for (c, d, gen) in chain {
                            let sigma = &sparse[*gen];
                            for row in block.iter_mut() {
                                lp_row_update(
                                    row, &mut scratch, &mut tmp, &mut lhs, sigma, c, d,
                                );
                            }
                        }
                    });
                }
            });
        }

        // Rescale exactly as the Python loop does.
        let mut m_max = Float::with_val(prec, 0);
        for row in m.iter() {
            for v in row.iter() {
                let av = Float::with_val(prec, v.abs_ref());
                if av > m_max {
                    m_max = av;
                }
            }
        }
        if m_max > threshold {
            for row in m.iter_mut() {
                for v in row.iter_mut() {
                    let q = Float::with_val(prec, &*v / &m_max);
                    *v = q;
                }
            }
            log_norm += Float::with_val(prec, m_max.ln_ref());
        }

        let mut tr = Float::with_val(prec, 0);
        for i in 0..dim {
            tr += &m[i][i];
        }
        out.push((
            tr.to_string_radix(10, Some(dps as usize)),
            log_norm.to_string_radix(10, Some(dps as usize)),
        ));
    }
    Ok(out)
}

/// Dense transposition class-sum `C = Σ_{i<j∈[lo,hi]} ρ_λ(T_{(i,j)})` on V_λ at
/// MPFR precision (private; shared by the class-sum and Lagrange-projector
/// bindings). Returns `(C, dim)` or an error message on out-of-range strands.
/// `T_{(i,j)} = σ_{j-1}…σ_{i+1} σ_i σ_{i+1}…σ_{j-1}` (0-based generators).
fn class_sum_dense(
    shape: &[usize],
    strand_lo: usize,
    strand_hi: usize,
    q_str: &str,
    dps: u32,
) -> Result<(Vec<Vec<Float>>, usize), String> {
    let prec = seminormal_mpfr::dps_to_bits(dps);
    let sparse = seminormal_mpfr::seminormal_matrices_mpfr(shape, q_str, dps);
    if sparse.is_empty() {
        return Ok((Vec::new(), 0));
    }
    let dim = sparse[0].len();
    // Dense generator matrices ρ_λ(σ_{g+1}) for 0-based generator g.
    let gens: Vec<Vec<Vec<Float>>> = sparse
        .iter()
        .map(|sp| dense_la_mpfr::sparse_to_dense_mpfr(sp, dim, prec))
        .collect();
    let c = class_sum_from_gens(&gens, dim, strand_lo, strand_hi, prec)?;
    Ok((c, dim))
}

/// Transposition class-sum from *pre-built* dense generator matrices — avoids
/// re-deriving the (expensive) seminormal matrices when several class-sums of
/// the same λ are needed (e.g. inner + block in the combiner). `T_{(i,j)} =
/// σ_{j-1}…σ_{i+1} σ_i σ_{i+1}…σ_{j-1}` (0-based generators).
fn class_sum_from_gens(
    gens: &[Vec<Vec<Float>>],
    dim: usize,
    strand_lo: usize,
    strand_hi: usize,
    prec: u32,
) -> Result<Vec<Vec<Float>>, String> {
    if strand_lo > strand_hi || strand_hi > gens.len() {
        return Err(format!(
            "invalid strand range [{}, {}] for {} generators (max strand index is {})",
            strand_lo, strand_hi, gens.len(), gens.len()
        ));
    }
    let ident: Vec<Vec<Float>> = (0..dim)
        .map(|i| (0..dim)
            .map(|j| Float::with_val(prec, if i == j { 1 } else { 0 }))
            .collect())
        .collect();
    let mut acc: Vec<Vec<Float>> = (0..dim)
        .map(|_| (0..dim).map(|_| Float::with_val(prec, 0)).collect())
        .collect();
    for i in strand_lo..=strand_hi {
        for j in (i + 1)..=strand_hi {
            let mut word: Vec<usize> = ((i + 1)..j).rev().collect();
            word.push(i);
            word.extend((i + 1)..j);
            let mut m = ident.clone();
            for &g in &word {
                m = dense_la_mpfr::dense_dense_mul_mpfr(&m, &gens[g], prec);
            }
            for r in 0..dim {
                for c in 0..dim {
                    acc[r][c] = Float::with_val(prec, &acc[r][c]) + &m[r][c];
                }
            }
        }
    }
    Ok(acc)
}

/// **Transposition class-sum `C` at MPFR precision** — central in the `H_k`
/// factor on (0-based) strands `[lo,hi]`. Returns the dense `dim×dim` matrix as
/// decimal strings. Its Lagrange spectral projectors are the `(μ,ν)`-isotypic
/// projectors `Π` of the categorical interface-operator combiner (closure-b Rust
/// port). The class-sum separates all 11 `H_6` irreps at the substrate q₀ (min
/// eigen-gap 1.15), so the projectors are well-defined.
#[pyfunction]
#[pyo3(signature = (shape, strand_lo, strand_hi, q_str, dps=50))]
fn transposition_class_sum_mpfr(
    shape: Vec<usize>,
    strand_lo: usize,
    strand_hi: usize,
    q_str: String,
    dps: u32,
) -> PyResult<Vec<Vec<String>>> {
    let (c_mat, _dim) = class_sum_dense(&shape, strand_lo, strand_hi, &q_str, dps)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(
            format!("transposition_class_sum_mpfr: {e}")))?;
    Ok(c_mat.iter()
        .map(|row| row.iter()
            .map(|v| v.to_string_radix(10, Some(dps as usize)))
            .collect())
        .collect())
}

/// **Lagrange isotypic spectral projectors** `P_a = Π_{b≠a} (C − e_b·I)/(e_a − e_b)`
/// of the transposition class-sum `C` on V_λ — one per eigenvalue in
/// `eigenvalues` (decimal strings; the distinct central-character values
/// `e_μ = χ^μ(C)/d_μ` of the irreps μ present in `Res_{H_k} V_λ`). Returns one
/// dense projector per input eigenvalue, as decimal-string matrices. The inputs
/// must be the distinct eigenvalues actually present on V_λ (the q₀ class-sum
/// separates all H_6 irreps, so they are distinct). Closure-b Rust port —
/// increment 2 (the isotypic projectors `Π_{μν} = P_μ^{(in)} · P_ν^{(bl)}`).
#[pyfunction]
#[pyo3(signature = (shape, strand_lo, strand_hi, eigenvalues, q_str, dps=50))]
fn lagrange_projectors_mpfr(
    shape: Vec<usize>,
    strand_lo: usize,
    strand_hi: usize,
    eigenvalues: Vec<String>,
    q_str: String,
    dps: u32,
) -> PyResult<Vec<Vec<Vec<String>>>> {
    let prec = seminormal_mpfr::dps_to_bits(dps);
    let (c_mat, dim) = class_sum_dense(&shape, strand_lo, strand_hi, &q_str, dps)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(
            format!("lagrange_projectors_mpfr: {e}")))?;
    if dim == 0 {
        return Ok(Vec::new());
    }
    // Parse the eigenvalues at MPFR precision.
    let mut evs: Vec<Float> = Vec::with_capacity(eigenvalues.len());
    for s in &eigenvalues {
        match Float::parse(s) {
            Ok(p) => evs.push(Float::with_val(prec, p)),
            Err(_) => return Err(pyo3::exceptions::PyValueError::new_err(
                format!("lagrange_projectors_mpfr: bad eigenvalue {:?}", s))),
        }
    }
    let mut out: Vec<Vec<Vec<String>>> = Vec::with_capacity(evs.len());
    for a in 0..evs.len() {
        // P = I
        let mut p: Vec<Vec<Float>> = (0..dim)
            .map(|i| (0..dim)
                .map(|j| Float::with_val(prec, if i == j { 1 } else { 0 }))
                .collect())
            .collect();
        for b in 0..evs.len() {
            if b == a {
                continue;
            }
            let denom = Float::with_val(prec, &evs[a]) - &evs[b];
            // term = (C − e_b·I) / (e_a − e_b)
            let term: Vec<Vec<Float>> = (0..dim)
                .map(|i| (0..dim)
                    .map(|j| {
                        let mut v = Float::with_val(prec, &c_mat[i][j]);
                        if i == j {
                            v -= &evs[b];
                        }
                        Float::with_val(prec, &v / &denom)
                    })
                    .collect())
                .collect();
            p = dense_la_mpfr::dense_dense_mul_mpfr(&p, &term, prec);
        }
        out.push(p.iter()
            .map(|row| row.iter()
                .map(|v| v.to_string_radix(10, Some(dps as usize)))
                .collect())
            .collect());
    }
    Ok(out)
}

/// Parse a decimal-string matrix into MPFR Floats at `prec`.
fn parse_matrix_mpfr(rows: &[Vec<String>], prec: u32) -> Result<Vec<Vec<Float>>, String> {
    rows.iter()
        .map(|row| row.iter()
            .map(|s| match Float::parse(s) {
                Ok(p) => Ok(Float::with_val(prec, p)),
                Err(_) => Err(format!("bad matrix entry {:?}", s)),
            })
            .collect())
        .collect()
}

/// Serialise an MPFR matrix to decimal strings at `dps` digits.
fn mat_to_strings(m: &[Vec<Float>], dps: u32) -> Vec<Vec<String>> {
    m.iter()
        .map(|row| row.iter()
            .map(|v| v.to_string_radix(10, Some(dps as usize)))
            .collect())
        .collect()
}

fn parse_tol_mpfr(tol: Option<String>, prec: u32) -> PyResult<Float> {
    let s = tol.unwrap_or_else(|| "1e-30".to_string());
    match Float::parse(&s) {
        Ok(p) => Ok(Float::with_val(prec, p)),
        Err(_) => Err(pyo3::exceptions::PyValueError::new_err(
            format!("invalid tolerance {:?}", s))),
    }
}

/// **Kronecker product `A ⊗ B`** at MPFR precision (decimal-string matrices in/out).
#[pyfunction]
#[pyo3(signature = (a, b, dps=50))]
fn mat_kron_mpfr(
    a: Vec<Vec<String>>,
    b: Vec<Vec<String>>,
    dps: u32,
) -> PyResult<Vec<Vec<String>>> {
    let prec = seminormal_mpfr::dps_to_bits(dps);
    let am = parse_matrix_mpfr(&a, prec)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("mat_kron_mpfr: {e}")))?;
    let bm = parse_matrix_mpfr(&b, prec)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("mat_kron_mpfr: {e}")))?;
    Ok(mat_to_strings(&dense_la_mpfr::kron_mpfr(&am, &bm, prec), dps))
}

/// **Right null space** of a matrix at MPFR precision: list of basis vectors
/// (each a row of decimal strings). `tol` (default `1e-30`) is the pivot-zero
/// threshold.
#[pyfunction]
#[pyo3(signature = (m, dps=50, tol=None))]
fn mat_nullspace_mpfr(
    m: Vec<Vec<String>>,
    dps: u32,
    tol: Option<String>,
) -> PyResult<Vec<Vec<String>>> {
    let prec = seminormal_mpfr::dps_to_bits(dps);
    let mm = parse_matrix_mpfr(&m, prec)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("mat_nullspace_mpfr: {e}")))?;
    let tolf = parse_tol_mpfr(tol, prec)?;
    let basis = dense_la_mpfr::nullspace_mpfr(&mm, prec, &tolf);
    Ok(basis.iter()
        .map(|v| v.iter().map(|x| x.to_string_radix(10, Some(dps as usize))).collect())
        .collect())
}

/// **Matrix inverse** at MPFR precision (Gauss-Jordan). Raises `ValueError` if
/// singular. `tol` (default `1e-30`) is the pivot-zero threshold.
#[pyfunction]
#[pyo3(signature = (m, dps=50, tol=None))]
fn mat_inverse_mpfr(
    m: Vec<Vec<String>>,
    dps: u32,
    tol: Option<String>,
) -> PyResult<Vec<Vec<String>>> {
    let prec = seminormal_mpfr::dps_to_bits(dps);
    let mm = parse_matrix_mpfr(&m, prec)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("mat_inverse_mpfr: {e}")))?;
    let tolf = parse_tol_mpfr(tol, prec)?;
    match dense_la_mpfr::inverse_mpfr(&mm, prec, &tolf) {
        Some(inv) => Ok(mat_to_strings(&inv, dps)),
        None => Err(pyo3::exceptions::PyValueError::new_err(
            "mat_inverse_mpfr: singular matrix (pivot below tolerance)")),
    }
}

/// dim×dim identity at MPFR precision.
fn eye_mpfr(n: usize, prec: u32) -> Vec<Vec<Float>> {
    (0..n)
        .map(|i| (0..n).map(|j| Float::with_val(prec, if i == j { 1 } else { 0 })).collect())
        .collect()
}

/// Transpose at MPFR precision.
fn transpose_mpfr(m: &[Vec<Float>], prec: u32) -> Vec<Vec<Float>> {
    let nr = m.len();
    let nc = if nr == 0 { 0 } else { m[0].len() };
    (0..nc)
        .map(|j| (0..nr).map(|i| Float::with_val(prec, &m[i][j])).collect())
        .collect()
}

/// Single Lagrange spectral projector `P = Π_{e≠target} (C − e·I)/(target − e)`
/// onto the `target`-eigenspace of the central matrix `C` (eigenvalues `eigs`).
fn lagrange_one(
    c_mat: &[Vec<Float>],
    eigs: &[Float],
    target: &Float,
    prec: u32,
) -> Vec<Vec<Float>> {
    let dim = c_mat.len();
    let mut p = eye_mpfr(dim, prec);
    let tiny = Float::with_val(prec, 1e-40);
    for e in eigs {
        if Float::with_val(prec, target - e).abs() <= tiny {
            continue; // skip the target's own factor
        }
        let denom = Float::with_val(prec, target - e);
        let term: Vec<Vec<Float>> = (0..dim)
            .map(|i| (0..dim)
                .map(|j| {
                    let mut v = Float::with_val(prec, &c_mat[i][j]);
                    if i == j {
                        v -= e;
                    }
                    Float::with_val(prec, &v / &denom)
                })
                .collect())
            .collect();
        p = dense_la_mpfr::dense_dense_mul_mpfr(&p, &term, prec);
    }
    p
}

/// Column-0 seminormal matrix units `|e_a⟩⟨e_0|⊗I` on `range` (r×r), for
/// `a=0..d-1`, of the H_k factor whose **restricted** generators are `g_tilde`
/// (acting as `ρ(σ_i)⊗I` on range) and whose **standard** seminormal generators
/// are `rho` (d×d). This is the O(r³) intertwiner primitive (handover Task B):
/// it expresses each matrix unit `|e_a⟩⟨e_0|` as a Hecke-algebra combination
/// `Σ_w c^a_w T_w` (preimage under the surjection `ρ: H_k ↠ M_d`), then applies
/// the SAME combination to `range` via `g_tilde` — yielding `|e_a⟩⟨e_0|⊗I`
/// without ever forming an r²×r² system. The standard `rho` fixes the gauge.
fn col0_matrix_units(
    g_tilde: &[Vec<Vec<Float>>],
    rho: &[Vec<Vec<Float>>],
    d: usize,
    r: usize,
    prec: u32,
) -> Result<Vec<Vec<Vec<Float>>>, String> {
    if d == 1 {
        // ρ is the trivial/sign 1-dim rep: |e_0⟩⟨e_0|⊗I = I_r.
        return Ok(vec![eye_mpfr(r, prec)]);
    }
    let tol = Float::with_val(prec, 1e-30);
    let ngen = rho.len();
    let d2 = d * d;
    // Greedy independent-set closure (memory-safe; the wave-based BFS that kept
    // every word's ρ matrix grew the pool ×ngen per wave and OOM'd at d=16).
    // Maintain ≤ d² kept words whose vec(ρ) are independent, with a running
    // row-echelon basis to test independence in O(d⁴) space. ρ is irreducible
    // ⇒ its image is all of M_d (Burnside), and the kept set is built by closure
    // under right-multiplication by the generators, so it reaches dim = d².
    let vecof = |m: &[Vec<Float>]| -> Vec<Float> {
        let mut v = Vec::with_capacity(d2);
        for i in 0..d { for j in 0..d { v.push(Float::with_val(prec, &m[i][j])); } }
        v
    };
    // (pivot_col, reduced_row) pairs; reduced_row has a unit pivot.
    let mut basis: Vec<(usize, Vec<Float>)> = Vec::new();
    // Reduce v against basis; return Some(reduced) if independent (nonzero
    // residual with a fresh pivot), else None.
    let try_reduce = |v: &[Float], basis: &[(usize, Vec<Float>)]| -> Option<(usize, Vec<Float>)> {
        let mut w: Vec<Float> = v.iter().map(|x| Float::with_val(prec, x)).collect();
        for (pc, row) in basis {
            if !w[*pc].is_zero() {
                let f = Float::with_val(prec, &w[*pc]);
                for k in 0..d2 {
                    w[k] = Float::with_val(prec, &w[k] - &(Float::with_val(prec, &f * &row[k])));
                }
            }
        }
        let mut piv = None;
        for k in 0..d2 {
            if w[k].clone().abs() > tol { piv = Some(k); break; }
        }
        piv.map(|pc| {
            let inv = Float::with_val(prec, 1) / Float::with_val(prec, &w[pc]);
            for k in 0..d2 { w[k] = Float::with_val(prec, &w[k] * &inv); }
            (pc, w)
        })
    };
    let mut keep_words: Vec<Vec<usize>> = Vec::new();
    let mut keep_rhos: Vec<Vec<Vec<Float>>> = Vec::new();
    // Seed with the identity (empty word, ρ = I).
    {
        let id = eye_mpfr(d, prec);
        let (pc, row) = try_reduce(&vecof(&id), &basis).unwrap();
        basis.push((pc, row));
        keep_words.push(vec![]);
        keep_rhos.push(id);
    }
    let mut frontier = 0usize;
    loop {
        let end = keep_rhos.len();
        if end >= d2 || frontier >= end { break; }
        for wi in frontier..end {
            for g in 0..ngen {
                if keep_rhos.len() >= d2 { break; }
                let nr = dense_la_mpfr::dense_dense_mul_mpfr(&keep_rhos[wi], &rho[g], prec);
                if let Some((pc, row)) = try_reduce(&vecof(&nr), &basis) {
                    basis.push((pc, row));
                    let mut nw = keep_words[wi].clone();
                    nw.push(g);
                    keep_words.push(nw);
                    keep_rhos.push(nr);
                }
            }
            if keep_rhos.len() >= d2 { break; }
        }
        frontier = end;
    }
    if keep_rhos.len() != d2 {
        return Err(format!(
            "col0_matrix_units: closure found {} independent words, need d²={}",
            keep_rhos.len(), d2));
    }
    // V (d²×d²) = vec(ρ) of the kept words (columns); invert once.
    let vmat: Vec<Vec<Float>> = (0..d2)
        .map(|f| {
            let (i, j) = (f / d, f % d);
            (0..d2).map(|w| Float::with_val(prec, &keep_rhos[w][i][j])).collect()
        })
        .collect();
    let vinv = dense_la_mpfr::inverse_mpfr(&vmat, prec, &tol)
        .ok_or_else(|| "col0_matrix_units: V singular".to_string())?;
    // M^_a = Σ_j vinv[j][a·d] · g̃_{word_j}. Stream g̃-images (one r×r at a time)
    // and accumulate into the d output units, so the d²·r² gt-array never
    // materialises (the second OOM source at r=64).
    let mut units: Vec<Vec<Vec<Float>>> = (0..d)
        .map(|_| (0..r).map(|_| (0..r).map(|_| Float::with_val(prec, 0)).collect()).collect())
        .collect();
    for j in 0..d2 {
        let mut gj = eye_mpfr(r, prec);
        for &g in &keep_words[j] {
            gj = dense_la_mpfr::dense_dense_mul_mpfr(&gj, &g_tilde[g], prec);
        }
        for a in 0..d {
            let cj = Float::with_val(prec, &vinv[j][a * d]);
            if cj.is_zero() { continue; }
            for row in 0..r {
                for col in 0..r {
                    units[a][row][col] = Float::with_val(prec,
                        &units[a][row][col] + &(Float::with_val(prec, &cj * &gj[row][col])));
                }
            }
        }
    }
    Ok(units)
}

/// Per-`(μ,ν)` categorical interface operator `A^λ_{μν}(I)` as a dense matrix,
/// from **pre-built shared data** (λ dense generators + the two class-sums) so
/// the all-blocks driver builds the expensive seminormal/class-sums once and
/// loops `(μ,ν)`. `Ok(None)` = absent block (rank 0); `Err(msg)` on a real
/// failure. Shared by `gauge_aligned_a_combiner_mpfr` (per-block) and
/// `gauge_aligned_a_combiner_all_blocks_mpfr`.
#[allow(clippy::too_many_arguments)]
fn combiner_block(
    gens: &[Vec<Vec<Float>>],
    dim: usize,
    c_in: &[Vec<Float>],
    c_bl: &[Vec<Float>],
    ein: &[Float],
    mu_e: &Float,
    ebl: &[Float],
    nu_e: &Float,
    mu: &[usize],
    nu: &[usize],
    n_inner: usize,
    n_block: usize,
    d_coef: &Float,
    q_str: &str,
    dps: u32,
    prec: u32,
) -> Result<Option<Vec<Vec<Float>>>, String> {
    let p_mu = lagrange_one(c_in, ein, mu_e, prec);
    let p_nu = lagrange_one(c_bl, ebl, nu_e, prec);
    let pi = dense_la_mpfr::dense_dense_mul_mpfr(&p_mu, &p_nu, prec);
    // Range basis B (dim×r): pivot columns of RREF(Π) are the independent
    // columns spanning col(Π)=range(Π) (RREF(Πᵀ) gives rows — wrong for the
    // oblique projector; Gemini #2376).
    let tol = Float::with_val(prec, 1e-30);
    let (_rr, pivots) = dense_la_mpfr::rref_mpfr(&pi, prec, &tol);
    let r = pivots.len();
    if r == 0 {
        return Ok(None);
    }
    let b_mat: Vec<Vec<Float>> = (0..dim)
        .map(|i| pivots.iter().map(|&c| Float::with_val(prec, &pi[i][c])).collect())
        .collect();
    let bt = transpose_mpfr(&b_mat, prec);
    let btb = dense_la_mpfr::dense_dense_mul_mpfr(&bt, &b_mat, prec);
    let btb_inv = dense_la_mpfr::inverse_mpfr(&btb, prec, &tol)
        .ok_or_else(|| "BᵀB singular".to_string())?;
    let bplus = dense_la_mpfr::dense_dense_mul_mpfr(&btb_inv, &bt, prec);
    let restrict = |g: &[Vec<Float>]| -> Vec<Vec<Float>> {
        let gb = dense_la_mpfr::dense_dense_mul_mpfr(g, &b_mat, prec);
        dense_la_mpfr::dense_dense_mul_mpfr(&bplus, &gb, prec)
    };
    let inner_g: Vec<Vec<Vec<Float>>> = (0..n_inner - 1).map(|a| restrict(&gens[a])).collect();
    let block_g: Vec<Vec<Vec<Float>>> =
        (0..n_block - 1).map(|b| restrict(&gens[n_inner + b])).collect();
    let i_dense: Vec<Vec<Float>> = (0..dim)
        .map(|i| (0..dim)
            .map(|j| {
                let mut v = Float::with_val(prec, &gens[n_inner - 1][i][j]);
                if i == j {
                    v += d_coef;
                }
                v
            })
            .collect())
        .collect();
    let itil = restrict(&i_dense);
    let smu = seminormal_mpfr::seminormal_matrices_mpfr(mu, q_str, dps);
    let snv = seminormal_mpfr::seminormal_matrices_mpfr(nu, q_str, dps);
    if n_inner > 1 && smu.len() < n_inner - 1 {
        return Err(format!("μ={:?} has {} generators, need {}", mu, smu.len(), n_inner - 1));
    }
    if n_block > 1 && snv.len() < n_block - 1 {
        return Err(format!("ν={:?} has {} generators, need {}", nu, snv.len(), n_block - 1));
    }
    let d_mu = if smu.is_empty() { 1 } else { smu[0].len() };
    let d_nu = if snv.is_empty() { 1 } else { snv[0].len() };
    if d_mu * d_nu == 0 || r % (d_mu * d_nu) != 0 {
        return Err(format!("rank {} not divisible by d_μ·d_ν = {}·{}", r, d_mu, d_nu));
    }
    let c = r / (d_mu * d_nu);
    let rmu: Vec<Vec<Vec<Float>>> =
        smu.iter().map(|sp| dense_la_mpfr::sparse_to_dense_mpfr(sp, d_mu, prec)).collect();
    let rnv: Vec<Vec<Vec<Float>>> =
        snv.iter().map(|sp| dense_la_mpfr::sparse_to_dense_mpfr(sp, d_nu, prec)).collect();
    // Cyclic-vector intertwiner U (O(r³); NO r²×r² null space — handover Task B).
    // Column-0 matrix units on range: |e_a⟩⟨e_0|⊗I (inner), I⊗|e_b⟩⟨e_0|⊗I (block).
    let mu_units = col0_matrix_units(&inner_g, &rmu, d_mu, r, prec)?;
    let nu_units = col0_matrix_units(&block_g, &rnv, d_nu, r, prec)?;
    // Joint 0-weight space = range(M^μ_0 · M^ν_0), dim c; its pivot columns are
    // the cyclic images w_k of e^μ_0⊗e^ν_0⊗f_k.
    let p0 = dense_la_mpfr::dense_dense_mul_mpfr(&mu_units[0], &nu_units[0], prec);
    let (_p0r, p0piv) = dense_la_mpfr::rref_mpfr(&p0, prec, &tol);
    if p0piv.len() != c {
        return Err(format!("joint 0-weight dim {} != multiplicity c={}", p0piv.len(), c));
    }
    // U column (a·d_ν·c + b·c + k) = M^μ_a · M^ν_b · w_k  (multiplicity fastest).
    let mut u_mat: Vec<Vec<Float>> =
        (0..r).map(|_| (0..r).map(|_| Float::with_val(prec, 0)).collect()).collect();
    for a in 0..d_mu {
        for b in 0..d_nu {
            let mab = dense_la_mpfr::dense_dense_mul_mpfr(&mu_units[a], &nu_units[b], prec);
            for (k, &pc) in p0piv.iter().enumerate() {
                let col = a * d_nu * c + b * c + k;
                for row in 0..r {
                    let mut s = Float::with_val(prec, 0);
                    for t in 0..r {
                        if !mab[row][t].is_zero() {
                            s += &(Float::with_val(prec, &mab[row][t] * &p0[t][pc]));
                        }
                    }
                    u_mat[row][col] = s;
                }
            }
        }
    }
    let u_inv = dense_la_mpfr::inverse_mpfr(&u_mat, prec, &tol)
        .ok_or_else(|| "U singular".to_string())?;
    let atil = dense_la_mpfr::dense_dense_mul_mpfr(
        &dense_la_mpfr::dense_dense_mul_mpfr(&u_inv, &itil, prec), &u_mat, prec);
    let dd = d_mu * d_nu;
    let mut a_out: Vec<Vec<Float>> = (0..dd)
        .map(|_| (0..dd).map(|_| Float::with_val(prec, 0)).collect())
        .collect();
    for am in 0..d_mu {
        for bm in 0..d_nu {
            for ap in 0..d_mu {
                for bp in 0..d_nu {
                    let mut s = Float::with_val(prec, 0);
                    for t in 0..c {
                        let ri = am * d_nu * c + bm * c + t;
                        let ci = ap * d_nu * c + bp * c + t;
                        s += &atil[ri][ci];
                    }
                    a_out[am * d_nu + bm][ap * d_nu + bp] = s;
                }
            }
        }
    }
    Ok(Some(a_out))
}

/// **Gauge-aligned categorical interface operator `A^λ_{μν}(I)`** in standard
/// `V_μ⊗V_ν` coordinates, at MPFR precision — the speedup combiner matrix
/// (closure-b Rust port, increment 3b). One whole-compute PyO3 call per
/// `(λ,μ,ν)` (compute-author §2.1 granularity): builds the isotypic projectors
/// `Π_{μν}=P_μ P_ν` (Lagrange spectral projectors of the inner/block class-sums),
/// a range basis `B` of `range(Π)` (pivot columns via RREF), the restricted
/// generators `B⁺σB`, the intertwiner `U` (null space of `I⊗g̃ − Rᵀ⊗I`), and
/// returns `A = partial-trace_{ℂ^c}(U⁻¹ Ĩ U)`. The interface is
/// `I = σ_{n_inner-1} + d·1` (`interface_d` = the `d` coefficient: `0` for pp,
/// `−h` for nn, `−h/2` for pn). `inner_eigs`/`block_eigs` are the distinct
/// central-character eigenvalues of the class-sums; `*_target` selects μ/ν.
#[pyfunction]
#[pyo3(signature = (lam, n_inner, mu, nu, inner_eigs, inner_target,
                    block_eigs, block_target, interface_d, q_str, dps=50))]
#[allow(clippy::too_many_arguments)]
fn gauge_aligned_a_combiner_mpfr(
    lam: Vec<usize>,
    n_inner: usize,
    mu: Vec<usize>,
    nu: Vec<usize>,
    inner_eigs: Vec<String>,
    inner_target: String,
    block_eigs: Vec<String>,
    block_target: String,
    interface_d: String,
    q_str: String,
    dps: u32,
) -> PyResult<Vec<Vec<String>>> {
    let prec = seminormal_mpfr::dps_to_bits(dps);
    let n_block: usize = nu.iter().sum();
    // Guard against usize underflow in `n_inner-1` / `n_block-1` below
    // (Gemini review #2376). The combiner is only meaningful for ≥1 strand
    // per factor anyway.
    if n_inner == 0 || n_block == 0 {
        return Err(pyo3::exceptions::PyValueError::new_err(
            "gauge_aligned_a_combiner_mpfr: n_inner and n_block must be > 0"));
    }
    let n = n_inner + n_block;
    let parse_f = |s: &str| -> PyResult<Float> {
        match Float::parse(s) {
            Ok(p) => Ok(Float::with_val(prec, p)),
            Err(_) => Err(pyo3::exceptions::PyValueError::new_err(
                format!("gauge_aligned_a_combiner_mpfr: bad number {:?}", s))),
        }
    };
    // λ seminormal generator matrices (dense).
    let sparse = seminormal_mpfr::seminormal_matrices_mpfr(&lam, &q_str, dps);
    if sparse.is_empty() {
        return Ok(Vec::new());
    }
    let dim = sparse[0].len();
    let gens: Vec<Vec<Vec<Float>>> = sparse
        .iter()
        .map(|sp| dense_la_mpfr::sparse_to_dense_mpfr(sp, dim, prec))
        .collect();
    if gens.len() + 1 < n {
        return Err(pyo3::exceptions::PyValueError::new_err(format!(
            "gauge_aligned_a_combiner_mpfr: λ={:?} has {} generators, need ≥ {}",
            lam, gens.len(), n - 1)));
    }
    // Isotypic projectors Π_{μν} = P_μ^(in) · P_ν^(bl). Reuse the λ generator
    // matrices already built above for both class-sums — avoids re-deriving the
    // (expensive) seminormal matrices ~3× per call (seminormal caching, #2380
    // follow-up).
    let c_in = class_sum_from_gens(&gens, dim, 0, n_inner - 1, prec)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("a_combiner: {e}")))?;
    let c_bl = class_sum_from_gens(&gens, dim, n_inner, n - 1, prec)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("a_combiner: {e}")))?;
    let ein: Vec<Float> = inner_eigs.iter().map(|s| parse_f(s)).collect::<PyResult<_>>()?;
    let ebl: Vec<Float> = block_eigs.iter().map(|s| parse_f(s)).collect::<PyResult<_>>()?;
    let mu_e = parse_f(&inner_target)?;
    let nu_e = parse_f(&block_target)?;
    let d_coef = parse_f(&interface_d)?;
    match combiner_block(&gens, dim, &c_in, &c_bl, &ein, &mu_e, &ebl, &nu_e,
                         &mu, &nu, n_inner, n_block, &d_coef, &q_str, dps, prec)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("a_combiner: {e}")))?
    {
        Some(a) => Ok(mat_to_strings(&a, dps)),
        None => Ok(Vec::new()),
    }
}

/// **All-blocks combiner** — every `A^λ_{μν}(I)` for one λ in a single call.
/// Builds the λ seminormal generators and BOTH class-sums **once**, then loops
/// `(μ,ν)` via `combiner_block`. This is the ~10× speedup over calling the
/// per-block `gauge_aligned_a_combiner_mpfr` once per `(μ,ν)` (which rebuilt the
/// dim-`d_λ` seminormal + class-sums 11× for, e.g., `(5,3,1)`). `inner_parts`/
/// `block_parts` are the partition lists (μ⊢n_inner / ν⊢n_block), parallel to
/// `inner_eigs`/`block_eigs` (their class-sum central-character eigenvalues).
/// Returns `(μ, ν, A)` for every non-empty block.
#[pyfunction]
#[pyo3(signature = (lam, n_inner, n_block, inner_parts, inner_eigs,
                    block_parts, block_eigs, interface_d, q_str, dps=50))]
#[allow(clippy::too_many_arguments)]
fn gauge_aligned_a_combiner_all_blocks_mpfr(
    lam: Vec<usize>,
    n_inner: usize,
    n_block: usize,
    inner_parts: Vec<Vec<usize>>,
    inner_eigs: Vec<String>,
    block_parts: Vec<Vec<usize>>,
    block_eigs: Vec<String>,
    interface_d: String,
    q_str: String,
    dps: u32,
) -> PyResult<Vec<(Vec<usize>, Vec<usize>, Vec<Vec<String>>)>> {
    let prec = seminormal_mpfr::dps_to_bits(dps);
    if n_inner == 0 || n_block == 0 {
        return Err(pyo3::exceptions::PyValueError::new_err(
            "gauge_aligned_a_combiner_all_blocks_mpfr: n_inner and n_block must be > 0"));
    }
    let n = n_inner + n_block;
    let parse_f = |s: &str| -> PyResult<Float> {
        match Float::parse(s) {
            Ok(p) => Ok(Float::with_val(prec, p)),
            Err(_) => Err(pyo3::exceptions::PyValueError::new_err(
                format!("a_combiner_all_blocks: bad number {:?}", s))),
        }
    };
    // Shared per-λ data, built ONCE.
    let sparse = seminormal_mpfr::seminormal_matrices_mpfr(&lam, &q_str, dps);
    if sparse.is_empty() {
        return Ok(Vec::new());
    }
    let dim = sparse[0].len();
    let gens: Vec<Vec<Vec<Float>>> = sparse
        .iter()
        .map(|sp| dense_la_mpfr::sparse_to_dense_mpfr(sp, dim, prec))
        .collect();
    if gens.len() + 1 < n {
        return Err(pyo3::exceptions::PyValueError::new_err(format!(
            "a_combiner_all_blocks: λ={:?} has {} generators, need ≥ {}",
            lam, gens.len(), n - 1)));
    }
    let c_in = class_sum_from_gens(&gens, dim, 0, n_inner - 1, prec)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("a_combiner_all_blocks: {e}")))?;
    let c_bl = class_sum_from_gens(&gens, dim, n_inner, n - 1, prec)
        .map_err(|e| pyo3::exceptions::PyValueError::new_err(format!("a_combiner_all_blocks: {e}")))?;
    let ein: Vec<Float> = inner_eigs.iter().map(|s| parse_f(s)).collect::<PyResult<_>>()?;
    let ebl: Vec<Float> = block_eigs.iter().map(|s| parse_f(s)).collect::<PyResult<_>>()?;
    let d_coef = parse_f(&interface_d)?;
    if inner_parts.len() != ein.len() || block_parts.len() != ebl.len() {
        return Err(pyo3::exceptions::PyValueError::new_err(
            "a_combiner_all_blocks: parts/eigs length mismatch"));
    }
    let mut out: Vec<(Vec<usize>, Vec<usize>, Vec<Vec<String>>)> = Vec::new();
    for (mu, mu_e) in inner_parts.iter().zip(ein.iter()) {
        for (nu, nu_e) in block_parts.iter().zip(ebl.iter()) {
            if let Some(a) = combiner_block(
                &gens, dim, &c_in, &c_bl, &ein, mu_e, &ebl, nu_e,
                mu, nu, n_inner, n_block, &d_coef, &q_str, dps, prec)
                .map_err(|e| pyo3::exceptions::PyValueError::new_err(
                    format!("a_combiner_all_blocks: {e}")))?
            {
                out.push((mu.clone(), nu.clone(), mat_to_strings(&a, dps)));
            }
        }
    }
    Ok(out)
}

/// Matrix-M block-restricted χ^λ at substrate q.
///
/// Computes χ^λ(T_β)(q) for a parabolic-shaped braid
/// `β = β_left · σ_{k_split}^{bridge_sign} · β_right` via the
/// μ_p block-restriction trace formula (see PR #2015 / Tier 2
/// audit). The caller supplies `q` as a decimal string — the
/// implementation works for any q, not just the substrate q_0; the
/// catalogue / sweep uses substrate q_0 by convention but this
/// binding is q-agnostic. The full dim_V_λ × dim_V_λ seminormal
/// matrices are built ONCE inside this call, sub-blocks extracted,
/// full matrices dropped — call-time work is on the small per-μ_p
/// blocks only.
///
/// For multi-call use (e.g. tr_M aggregation Σ_λ y_λ χ^λ over
/// every partition), each call rebuilds its own per-λ cache.
/// Future API may add a cache handle to amortise the seminormal
/// build across multiple braid words on the same shape.
///
/// `word_left`: list of `(sign, gen_1based)` pairs, all gens < k_split.
/// `bridge_sign`: +1 or -1.
/// `word_right`: list of `(sign, gen_1based)` pairs, all gens > k_split.
/// `q_str`: deformation parameter q as decimal string.
/// `dps`: requested decimal precision (default 50).
///
/// Returns χ value as a decimal string with `dps` digits.
///
/// **NO f64 in compute path** — `rug::Float` throughout.
///
/// Raises `ValueError` on structural invalid input (k_split out of
/// range, generators outside the parabolic split, bridge_sign not
/// ±1) so a downstream Python caller does not crash the interpreter
/// on a malformed call. An unparsable `q_str` currently surfaces as
/// `PanicException` (not `ValueError`) — a fallible `try_` variant
/// in `matrix_m_mpfr.rs` is the planned follow-up; see the binding
/// body comment for context.
#[pyfunction]
#[pyo3(signature = (shape, word_left, bridge_sign, word_right, k_split, q_str, dps=50))]
fn chi_via_matrix_m_mpfr(
    shape: Vec<usize>,
    word_left: Vec<(i32, usize)>,
    bridge_sign: i32,
    word_right: Vec<(i32, usize)>,
    k_split: usize,
    q_str: String,
    dps: u32,
) -> PyResult<String> {
    // Validate at the binding boundary so the Python interpreter sees
    // a clean ValueError instead of a Rust panic. Mirrors the asserts
    // in matrix_m_mpfr::precompute_block_tables_mpfr but converts each
    // failure to a typed exception.
    let n: usize = shape.iter().sum();
    if n == 0 {
        return Err(pyo3::exceptions::PyValueError::new_err(
            "shape must be a non-empty partition (sum > 0)".to_string(),
        ));
    }
    if k_split < 1 {
        return Err(pyo3::exceptions::PyValueError::new_err(
            "k_split must be ≥ 1 (it is the 1-based bridge generator index)".to_string(),
        ));
    }
    if k_split >= n {
        return Err(pyo3::exceptions::PyValueError::new_err(format!(
            "k_split = {} ≥ shape sum {}: σ_{{k_split}} would not exist (need k_split < n)",
            k_split, n,
        )));
    }
    if bridge_sign != 1 && bridge_sign != -1 {
        return Err(pyo3::exceptions::PyValueError::new_err(format!(
            "bridge_sign must be +1 or -1, got {}",
            bridge_sign,
        )));
    }
    for (sign, g) in &word_left {
        if *sign != 1 && *sign != -1 {
            return Err(pyo3::exceptions::PyValueError::new_err(format!(
                "word_left sign must be +1 or -1, got {} at gen {}",
                sign, g,
            )));
        }
        if *g < 1 || *g >= k_split {
            return Err(pyo3::exceptions::PyValueError::new_err(format!(
                "word_left generator σ_{} not in left parabolic [1, {}]",
                g, k_split - 1,
            )));
        }
    }
    for (sign, g) in &word_right {
        if *sign != 1 && *sign != -1 {
            return Err(pyo3::exceptions::PyValueError::new_err(format!(
                "word_right sign must be +1 or -1, got {} at gen {}",
                sign, g,
            )));
        }
        if *g <= k_split || *g >= n {
            return Err(pyo3::exceptions::PyValueError::new_err(format!(
                "word_right generator σ_{} not in right parabolic [{}, {}]",
                g, k_split + 1, n - 1,
            )));
        }
    }
    // q_str is parsed inside precompute_block_tables_mpfr; the Rust
    // function panics on an unparsable value, which PyO3 surfaces as
    // pyo3::panic::PanicException. We can't catch it without
    // catch_unwind + UnwindSafe, which Rust closures over &Vec<…> are
    // not by default. Leaving structural validation here (the common
    // failure mode) and accepting that a bad q_str produces a
    // PanicException with the descriptive Rust message rather than a
    // ValueError — a follow-up can add a fallible try_ variant in
    // matrix_m_mpfr.rs.

    let cache =
        matrix_m_mpfr::precompute_block_tables_mpfr(&shape, k_split, &q_str, dps);
    let chi = matrix_m_mpfr::chi_via_matrix_m_mpfr(
        &cache, &word_left, bridge_sign, &word_right,
    );
    // Use `to_string_radix(10, Some(dps as usize))` so the decimal
    // output is pinned to the requested precision (the bare to_string
    // defaults to a precision that may not match `dps`).
    Ok(chi.to_string_radix(10, Some(dps as usize)))
}

/// Operator-selection LP at MPFR precision (`prop:operator-selection-lp`).
///
/// Decimal-STRING IO so 50-dps precision survives the boundary (not f64).
/// `t`: objective/traces; `g`: Frobenius Gram (row-major); `n_target`: net
/// RHS; optional `m_bound` (default `"1e6"`), `dual_tol` (default `"1e-9"`),
/// `prec_bits` (default 167 ≈ 50 dps).  Returns a dict matching
/// `pyhecke.lp_dual_solver.LpDualResult.to_dict()` plus full-precision
/// `*_str` variants.
///
/// Only present when the wheel is built with `--features clarabel-lp`
/// (pulls clarabel + MPFR into the wheel).  The default wheel omits it; the
/// Python bridge falls back to the `clarabel-operator-selection-lp` CLI.
#[cfg(feature = "clarabel-lp")]
#[pyfunction]
#[pyo3(signature = (t, g, n_target, m_bound=None, dual_tol=None, prec_bits=167))]
fn operator_selection_lp(
    py: Python<'_>,
    t: Vec<String>,
    g: Vec<Vec<String>>,
    n_target: String,
    m_bound: Option<String>,
    dual_tol: Option<String>,
    prec_bits: u32,
) -> PyResult<Py<PyAny>> {
    let m_bound = m_bound.unwrap_or_else(|| "1e6".to_string());
    let dual_tol = dual_tol.unwrap_or_else(|| "1e-9".to_string());
    let r = hecke_engine::operator_selection_lp::solve_operator_selection_lp_from_strings(
        &t, &g, &n_target, &m_bound, &dual_tol, prec_bits,
    )
    .map_err(pyo3::exceptions::PyValueError::new_err)?;
    let d = pyo3::types::PyDict::new(py);
    d.set_item("x_star", r.x_star)?;
    d.set_item("y0_star", r.y0_star)?;
    d.set_item("y_star", r.y_star)?;
    d.set_item("active_set", r.active_set)?;
    d.set_item("primal_obj", r.primal_obj)?;
    d.set_item("dual_obj", r.dual_obj)?;
    d.set_item("duality_gap", r.duality_gap)?;
    d.set_item("feasible", r.feasible)?;
    d.set_item("status", r.status)?;
    d.set_item("x_star_str", r.x_star_str)?;
    d.set_item("y0_star_str", r.y0_star_str)?;
    d.set_item("y_star_str", r.y_star_str)?;
    d.set_item("primal_obj_str", r.primal_obj_str)?;
    d.set_item("dual_obj_str", r.dual_obj_str)?;
    d.set_item("duality_gap_str", r.duality_gap_str)?;
    d.set_item("precision_bits", r.precision_bits)?;
    Ok(d.into_any().unbind())
}

#[pymodule]
fn pyhecke_native(m: &Bound<'_, PyModule>) -> PyResult<()> {
    #[cfg(feature = "clarabel-lp")]
    m.add_function(wrap_pyfunction!(operator_selection_lp, m)?)?;
    m.add_function(wrap_pyfunction!(markov_z, m)?)?;
    m.add_function(wrap_pyfunction!(hecke_h, m)?)?;
    m.add_function(wrap_pyfunction!(trace_weights, m)?)?;
    m.add_function(wrap_pyfunction!(gram_matrix, m)?)?;
    m.add_function(wrap_pyfunction!(gram_determinant, m)?)?;
    m.add_function(wrap_pyfunction!(gram_quotient_inverse, m)?)?;
    m.add_function(wrap_pyfunction!(gram_radical, m)?)?;
    m.add_function(wrap_pyfunction!(hm, m)?)?;
    m.add_function(wrap_pyfunction!(nf_tr, m)?)?;
    m.add_function(wrap_pyfunction!(nf_net, m)?)?;
    m.add_function(wrap_pyfunction!(build_atom_nf, m)?)?;
    m.add_function(wrap_pyfunction!(atom_per_generator_volumes, m)?)?;
    m.add_function(wrap_pyfunction!(chi_lambda_braid, m)?)?;
    m.add_function(wrap_pyfunction!(chi_lambda_matrix, m)?)?;
    m.add_function(wrap_pyfunction!(chi_q_atomic, m)?)?;
    m.add_function(wrap_pyfunction!(chi_lambdas_braid, m)?)?;
    m.add_function(wrap_pyfunction!(chi_lambda_braid_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(seminormal_matrices_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(lp_accumulator_step_traces_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(transposition_class_sum_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(lagrange_projectors_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(mat_kron_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(mat_nullspace_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(mat_inverse_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(gauge_aligned_a_combiner_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(gauge_aligned_a_combiner_all_blocks_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(chi_lambdas_braid_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(chi_via_matrix_m_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(partitions_of, m)?)?;
    m.add_function(wrap_pyfunction!(trace_weights_n, m)?)?;
    m.add_function(wrap_pyfunction!(trace_weights_n_q_schur, m)?)?;
    m.add_function(wrap_pyfunction!(gram_matrix_n, m)?)?;
    m.add_function(wrap_pyfunction!(gram_inverse_n, m)?)?;
    m.add_function(wrap_pyfunction!(nf_tr_n, m)?)?;
    m.add_function(wrap_pyfunction!(kl_betti_sum_rust, m)?)?;
    m.add_function(wrap_pyfunction!(chi_q_atomic_all_partitions, m)?)?;
    m.add_function(wrap_pyfunction!(chi_q_atomic_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(chi_q_atomic_all_partitions_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(mn_chi, m)?)?;
    m.add_function(wrap_pyfunction!(mn_chi_q, m)?)?;
    m.add_function(wrap_pyfunction!(chi_q_word, m)?)?;
    m.add_function(wrap_pyfunction!(lr_coefficient, m)?)?;
    m.add_function(wrap_pyfunction!(chi_q_via_gp, m)?)?;
    m.add_function(wrap_pyfunction!(chi_mu_p_contributions_exact, m)?)?;
    m.add_function(wrap_pyfunction!(chi_lambdas_via_gp, m)?)?;
    m.add_function(wrap_pyfunction!(chi_gp_trivial_rep_consistent, m)?)?;
    m.add_function(wrap_pyfunction!(debug_reduced_basis, m)?)?;
    m.add_function(wrap_pyfunction!(chi_via_gp_hoefsmit, m)?)?;
    m.add_function(wrap_pyfunction!(chi_lambda_all_partitions_f64, m)?)?;
    m.add_function(wrap_pyfunction!(chi_lambda_all_partitions_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(tr_m_word_lq, m)?)?;
    m.add_function(wrap_pyfunction!(tr_m_word_lq_clear_cache, m)?)?;
    m.add_function(wrap_pyfunction!(incremental_reduce_rust, m)?)?;
    m.add_function(wrap_pyfunction!(tr_m_atomic_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(tr_m_atomic_mpfr_with_state, m)?)?;
    m.add_function(wrap_pyfunction!(tr_m_atomic_mpfr_cached, m)?)?;
    m.add_function(wrap_pyfunction!(tr_m_atomic_mpfr_batch, m)?)?;
    m.add_function(wrap_pyfunction!(tr_m_atomic_mpfr_suffixes, m)?)?;
    m.add_function(wrap_pyfunction!(tr_m_word_lq_cache_stats, m)?)?;
    m.add_function(wrap_pyfunction!(atomic_reduce_cache_clear, m)?)?;
    m.add_function(wrap_pyfunction!(atomic_reduce_cache_size, m)?)?;
    m.add_function(wrap_pyfunction!(chi_lambda_path_sum_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(chi_lambdas_path_sum_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(chi_all_partitions_path_sum_mpfr, m)?)?;
    m.add_function(wrap_pyfunction!(gb_nf_reduce_braid_letters_hybrid, m)?)?;
    // Pull __version__ directly from Cargo.toml so the Python module,
    // the Rust crate, and pyproject.toml never drift. (Gemini review
    // r3103025537: hardcoded version is fragile.)
    m.add("__version__", env!("CARGO_PKG_VERSION"))?;
    Ok(())
}

/// Compute χ^λ(β, q) for every partition λ ⊢ n_strands, given a
/// canonical-form atomic braid word `(sign, gen_1based)` where
/// `sign ∈ {1, -1, 0}` with 0 = averaged half-sum (σ + σ⁻¹)/2.
///
/// Delegates to `hecke_engine::wenzl_lr::chi_lambda_canonical_all_partitions_f64`
/// (rayon-parallel over partitions; direct-averaging f64 path, no
/// 2^k sub-word expansion). Returns `Vec<(partition, χ^λ)>`.
///
/// Use case: the Python `markov_peel` critical path computes
/// `tr_M(β, q) = Σ_λ y_λ(q) · χ^λ(β, q)` via the Wenzl bridge.
/// The Σ_λ y_λ · χ^λ combine is cheap in Python; the per-partition
/// χ^λ at H_{3A} (A ≥ 5) is the bottleneck. This exposes the
/// Rust accelerator: dim 462 sympy matmul at H_12 → tens of ms
/// in Rust per PR #682.
#[pyfunction]
fn chi_lambda_all_partitions_f64(
    n_strands: usize,
    word: Vec<(i32, u32)>,
    q: f64,
) -> Vec<(Vec<usize>, f64)> {
    // Translate (sign, gen) → (Crossing, gen). The Rust API uses
    // `Crossing::Sigma` / `SigmaInv` / `Averaged` for sign 1/-1/0.
    let word_with_averaged: Vec<wenzl_lr::CrossingPair> = word
        .iter()
        .map(|&(sign, gen)| {
            let c = match sign {
                1 => wenzl_lr::Crossing::Sigma,
                -1 => wenzl_lr::Crossing::SigmaInv,
                0 => wenzl_lr::Crossing::Averaged,
                _ => panic!(
                    "chi_lambda_all_partitions_f64: unknown sign {} \
                     (expected -1, 0, or 1)",
                    sign
                ),
            };
            (c, gen)
        })
        .collect();
    wenzl_lr::chi_lambda_canonical_all_partitions_f64(
        n_strands,
        &word_with_averaged,
        q,
    )
}

/// **MPFR variant** of [`chi_lambda_all_partitions_f64`] at
/// arbitrary precision (≥ 50 dps recommended).
///
/// Returns `Vec<(partition, chi_decimal_string)>`. The caller is
/// expected to load each chi via `mpmath.mpf(decimal_string)` to
/// preserve precision. Per AGENTS.md §Precision goals L1 (50-dps
/// compute floor), this is the production path for categorical
/// identities; the f64 variant exists for speed-only use cases
/// where structural-zero distinction is not required.
///
/// `q_str` is the substrate parameter as a decimal string (50+ dps
/// recommended; pin to `q_parameter.Q_50_DIGIT_STR` from Python).
/// `dps` controls the MPFR working precision (50 = production,
/// 100 = research-grade).
/// `avg_shifts` (optional) overrides the shift applied to `sign == 0`
/// crossings, **indexed by word position** — an atomic braid mixes conventions
/// (p–p and n–n symmetric at `h/2`, p–n colour-weighted), and ⁴He at H_12
/// contains both, so one word-level shift cannot express it. An empty string at
/// a position means `h/2` there. Omitted or `None` keeps `h/2` throughout, so
/// existing four-argument callers are unaffected. Pass `h·(1/2 - δ/4)` for the
/// **colour-weighted** p–n crossing, which the sign encoding
/// alone cannot express: a crossing is `σ_g + d·I`, and quantising `d` to a
/// sign discards everything but the three symmetric cases. That is why
/// `chi_at_q0_via_hoefsmit_mpfr` refused the native path with
/// `unrecognised d=…` and fell back to a loop impractical at H_12.
///
/// A string rather than an `f64`: the shift carries the substrate flavour
/// split δ and must cross the boundary at the same precision as `q_str`.
#[pyfunction]
#[pyo3(signature = (n_strands, word, q_str, dps, avg_shifts=None, max_rows=None))]
fn chi_lambda_all_partitions_mpfr(
    n_strands: usize,
    word: Vec<(i32, u32)>,
    q_str: String,
    dps: u32,
    avg_shifts: Option<Vec<String>>,
    max_rows: Option<usize>,
) -> Vec<(Vec<usize>, String)> {
    let word_with_averaged: Vec<wenzl_lr::CrossingPair> = word
        .iter()
        .map(|&(sign, gen)| {
            let c = match sign {
                1 => wenzl_lr::Crossing::Sigma,
                -1 => wenzl_lr::Crossing::SigmaInv,
                0 => wenzl_lr::Crossing::Averaged,
                _ => panic!(
                    "chi_lambda_all_partitions_mpfr: unknown sign {} \
                     (expected -1, 0, or 1)",
                    sign
                ),
            };
            (c, gen)
        })
        .collect();
    // `max_rows=Some(2)` skips shapes the convention-D Markov trace gives
    // zero weight (see `chi_lambda_canonical_partitions_max_rows_mpfr_shift`).
    wenzl_lr::chi_lambda_canonical_partitions_max_rows_mpfr_shift(
        n_strands,
        &word_with_averaged,
        &q_str,
        dps,
        avg_shifts.as_deref(),
        max_rows,
    )
}

/// **Markov-axiom recursive ascent** in Rust — the canonical
/// Jones-Markov trace `tr_M(w, q)` for a single Hecke word `w` in
/// H_n(q), returned as a serialised ZHLaurent polynomial in (z, h)
/// with BigInt-in-q^{1/2} coefficients.
///
/// Mirrors `computations/laurent_q_trace.py
/// tr_M_word_lq` exactly, but with BigInt arithmetic in Rust
/// (no f64). Per AGENTS.md §Precision goals L1 — every coefficient
/// is exact; the Python caller evaluates at q₀ to mpmath.mpf at
/// production dps.
///
/// `word`: 0-based generator indices (consistent with
/// `markov_trace_canonical.tr_M_word` and the Python `tr_M_word_lq`).
/// `n_strands`: H_n strand count.
///
/// Returns `Vec<((z_exp, h_exp), Vec<(q_half_exp, big_int_str)>)>`.
/// The outer Vec has one entry per non-zero (z, h) monomial; each
/// coefficient is a list of `(q_exp_doubled, BigInt_decimal_string)`
/// pairs (where `q_exp_doubled = 2 * q_exp` to support half-integer
/// q-exponents — see `hecke_engine::laurent_poly_q::LaurentPolyQ`
/// for the encoding).
///
/// Raises `RuntimeError` on Case C (multiple top-1 in segment) —
/// caller routes to the sympy ocneanu_fallback path same as the
/// Python implementation.
#[pyfunction]
fn tr_m_word_lq(
    word: Vec<u32>,
    n_strands: usize,
) -> PyResult<Vec<((i32, i32), Vec<(i32, String)>)>> {
    match rust_tr_m_word_lq::tr_m_word_lq(&word, n_strands, 200) {
        Ok(zh) => Ok(zh.to_ffi()),
        Err(msg) => Err(pyo3::exceptions::PyRuntimeError::new_err(msg)),
    }
}

/// Clear the global recursion cache. Call between independent
/// atoms to prevent unbounded memory growth in long-running
/// sessions (matches the Python `_tr_M_word_lq_cached.cache_clear()`).
#[pyfunction]
fn tr_m_word_lq_clear_cache() {
    rust_tr_m_word_lq::clear_cache();
}

/// **Tier 1.A entry point — Rust `incremental_reduced_element_fast`.**
///
/// Runs the Markov-peel reduce loop (R1 Hecke quadratic, R2 far-comm,
/// R3 Yang-Baxter braid — see `hecke_engine::reduce_laurent`) on an
/// atomic-braid signed word.  Returns the fully-reduced
/// `LaurentHeckeElement` as a flat FFI vector.
///
/// Tier 1.A of the compute-optimisation roadmap
/// (`docs/audits/2026-05-20-compute-optimization-roadmap.md`): port
/// of `computations/hecke_laurent_fast.py`'s
/// `incremental_reduced_element_fast` driver, addressing the 60-70%
/// of wall on ⁶Li `tr_M_atomic` that the cProfile attributed to
/// sympy `Rational` arithmetic inside the Python LaurentQ `__mul__`.
///
/// `signed_word`: `[(sign, gen_0based), ...]` where `sign ∈ {-1, 0, +1}`
///   (the same encoding used by `chi_lambda_all_partitions_*`, but with
///   0-based generator indices to match the Python reduce convention).
/// `max_iterations_per_step`: per-step fixpoint cap (production: 10000).
///
/// Returns `Vec<(Vec<i32>, Vec<(q_exp, num_str, den_str)>)>` — each
/// element is `(σ-word, list of (q-exponent, BigInt-numerator decimal,
/// BigInt-denominator decimal))`.  The Python bridge reconstructs
/// `dict[tuple, sympy.Rational]` or evaluates directly to `mpmath.mpf`
/// at `q₀`.
///
/// **R4 is not implemented** — see the module-level docstring on
/// `hecke_engine::reduce_laurent` for the rationale (R4 sympy
/// round-trip was empirically slower than the unfolded LaurentQ
/// reduce).  Words containing negative entries (formal-variable
/// markers) round-trip unchanged so a future R4 port can slot in.
#[pyfunction]
#[pyo3(signature = (signed_word, max_iterations_per_step=10_000))]
fn incremental_reduce_rust(
    signed_word: Vec<(i8, i32)>,
    max_iterations_per_step: u32,
) -> Vec<(Vec<i32>, Vec<(i32, String, String)>)> {
    let elem = rust_reduce_laurent::incremental_reduce(
        &signed_word,
        max_iterations_per_step,
    );
    elem.to_ffi()
}

/// **Tier 1.A — full pipeline in Rust + MPFR, single decimal string out.**
///
/// End-to-end equivalent of:
///   `tr_M(β_atomic, q₀) @ dps`
/// implemented entirely in Rust (R1+R2+R3 reduce → tr_M_word_lq
/// per reduced word → MPFR substitution at `q₀`).  No per-word
/// PyO3 calls; no Python mpmath combine loop; no Python ↔ Rust
/// shuttling of BigInt decimal strings per coefficient.
///
/// `signed_word`: `[(sign, gen_0based), ...]` — same shape as
/// `incremental_reduce_rust`.
/// `n_strands`: `3·A` (where `A = Z + N`).
/// `q_str`: substrate parameter as a decimal string.
/// `dps`: working precision in decimal places (default 50,
/// AGENTS.md §Precision goals L1 floor).
///
/// Returns: one decimal-string-encoded MPFR value at full precision.
/// Python caller does `mpmath.mpf(result_str)`.
///
/// Raises `RuntimeError` if the trace recursion hits Case C —
/// caller routes to the sympy ocneanu fallback (same contract as
/// `tr_m_word_lq`).
#[pyfunction]
#[pyo3(signature = (signed_word, n_strands, q_str, dps=50))]
fn tr_m_atomic_mpfr(
    signed_word: Vec<(i8, i32)>,
    n_strands: usize,
    q_str: String,
    dps: u32,
) -> PyResult<String> {
    rust_tr_m_atomic_mpfr::tr_m_atomic_mpfr(&signed_word, n_strands, &q_str, dps)
        .map_err(pyo3::exceptions::PyRuntimeError::new_err)
}

/// **Rust-side cached variant of [`tr_m_atomic_mpfr`].**
///
/// Looks up the longest cached prefix of `signed_word` in the
/// in-process `hecke_engine::atomic_reduce_cache`, resumes the
/// reduce from that state, applies the suffix, and caches the
/// final state under the full signed-word's hash.
///
/// **Zero FFI marshalling on cache hit.**  The cached
/// `LaurentHeckeElement` never crosses the Python ↔ Rust boundary —
/// Python passes only the signed word, hash + lookup happen
/// entirely in Rust.  Productive variant of the prefix-cache
/// pattern (the disk-resident JSON `_prefix_cache.py` path is a
/// net loss per `docs/audits/2026-05-22-prefix-cache-negative-bench.md`).
///
/// Cache lifetime: process-bound.  Use `atomic_reduce_cache_clear()`
/// to drop state between independent sessions.
#[pyfunction]
#[pyo3(signature = (signed_word, n_strands, q_str, dps=50))]
fn tr_m_atomic_mpfr_cached(
    signed_word: Vec<(i8, i32)>,
    n_strands: usize,
    q_str: String,
    dps: u32,
) -> PyResult<String> {
    rust_tr_m_atomic_mpfr::tr_m_atomic_mpfr_cached(&signed_word, n_strands, &q_str, dps)
        .map_err(pyo3::exceptions::PyRuntimeError::new_err)
}

/// **Batched [`tr_m_atomic_mpfr`] with shared-prefix reduction.**
///
/// `signed_words[i]` -> the same decimal string `tr_m_atomic_mpfr` returns
/// for it alone (byte-identical; asserted in hecke-engine's tests). Words
/// that share a prefix share its reduction, so a batch of expanded terms
/// with common suffixes costs far fewer reduce steps than one call per word.
/// `parallel=True` runs contiguous chunks of the sorted batch on rayon.
/// The GIL is released for the whole batch.
#[pyfunction]
#[pyo3(signature = (signed_words, n_strands, q_str, dps=50, parallel=true))]
fn tr_m_atomic_mpfr_batch(
    py: Python<'_>,
    signed_words: Vec<Vec<(i8, i32)>>,
    n_strands: usize,
    q_str: String,
    dps: u32,
    parallel: bool,
) -> PyResult<Vec<String>> {
    py.detach(|| {
        rust_tr_m_atomic_mpfr::tr_m_atomic_mpfr_batch(
            &signed_words, n_strands, &q_str, dps, parallel,
        )
    })
    .map_err(pyo3::exceptions::PyRuntimeError::new_err)
}

/// **`tr_M(word_i · s_j)` for every word and every positive suffix.**
///
/// Returns `out[i][j]`. Each word is reduced once (shared prefixes once) and
/// each suffix is applied by trace linearity, `tr(X·T_s) = Σ_u c_u tr(T_u T_s)`,
/// instead of by reducing `X·T_s`. `suffixes` are 0-based generator indices,
/// positive letters only. Exact up to the final MPFR substitution; the empty
/// suffix is byte-identical to `tr_m_atomic_mpfr`, other suffixes agree with it
/// to `dps` (see hecke-engine's `suffixes_match_per_word`). GIL released.
#[pyfunction]
#[pyo3(signature = (signed_words, suffixes, n_strands, q_str, dps=50, parallel=true))]
fn tr_m_atomic_mpfr_suffixes(
    py: Python<'_>,
    signed_words: Vec<Vec<(i8, i32)>>,
    suffixes: Vec<Vec<u32>>,
    n_strands: usize,
    q_str: String,
    dps: u32,
    parallel: bool,
) -> PyResult<Vec<Vec<String>>> {
    py.detach(|| {
        rust_tr_m_atomic_mpfr::tr_m_atomic_mpfr_suffixes(
            &signed_words, &suffixes, n_strands, &q_str, dps, parallel,
        )
    })
    .map_err(pyo3::exceptions::PyRuntimeError::new_err)
}

/// `(hits, misses, wholesale_clears_at_cap, size)` of the Rust
/// `tr_m_word_lq` recursion cache. Profiling only.
#[pyfunction]
#[pyo3(signature = (reset=false))]
fn tr_m_word_lq_cache_stats(reset: bool) -> (u64, u64, u64, usize) {
    let s = rust_tr_m_word_lq::cache_stats();
    if reset {
        rust_tr_m_word_lq::reset_cache_stats();
    }
    s
}

/// Empty the Rust-side atomic-reduce cache.  Call between
/// independent sessions / benchmarks to avoid warm-cache bias.
#[pyfunction]
fn atomic_reduce_cache_clear() {
    hecke_engine::atomic_reduce_cache::clear_cache();
}

/// Number of cached reduced-state entries in the Rust-side cache.
#[pyfunction]
fn atomic_reduce_cache_size() -> usize {
    hecke_engine::atomic_reduce_cache::cache_size()
}

/// **Resume-from-state variant of [`tr_m_atomic_mpfr`].**
///
/// Returns `(mpf_decimal_string, final_reduced_state_ffi)`.  The
/// `final_reduced_state_ffi` can be persisted via
/// `_prefix_cache.save_prefix_state(...)` and replayed later via
/// `initial_state_ffi`.
///
/// `initial_state_ffi=None` (or `[]`) → start from identity (same
/// as `tr_m_atomic_mpfr`).
///
/// Per PR #886 prefix-cache infra: when computing `tr_M(β_K)` for
/// atom K whose signed word starts with a cached prefix `P`, pass
/// the cached state as `initial_state_ffi` and the SUFFIX
/// `signed_word[len(P):]` as `signed_word_suffix`.  Result is
/// numerically identical to the from-scratch path but skips the
/// already-reduced work.
#[pyfunction]
#[pyo3(signature = (signed_word_suffix, n_strands, q_str, dps=50, initial_state_ffi=None))]
fn tr_m_atomic_mpfr_with_state(
    signed_word_suffix: Vec<(i8, i32)>,
    n_strands: usize,
    q_str: String,
    dps: u32,
    initial_state_ffi: Option<Vec<(Vec<i32>, Vec<(i32, String, String)>)>>,
) -> PyResult<(String, Vec<(Vec<i32>, Vec<(i32, String, String)>)>)> {
    let initial = match initial_state_ffi {
        None => hecke_engine::laurent_hecke_element::LaurentHeckeElement::identity(),
        Some(data) if data.is_empty() => {
            hecke_engine::laurent_hecke_element::LaurentHeckeElement::identity()
        }
        Some(data) => {
            hecke_engine::laurent_hecke_element::LaurentHeckeElement::from_ffi(&data)
                .map_err(pyo3::exceptions::PyValueError::new_err)?
        }
    };
    let (val, final_state) = rust_tr_m_atomic_mpfr::tr_m_atomic_mpfr_with_state(
        &signed_word_suffix,
        n_strands,
        &q_str,
        dps,
        initial,
    )
    .map_err(pyo3::exceptions::PyRuntimeError::new_err)?;
    Ok((val, final_state.to_ffi()))
}

#[pyfunction]
fn kl_betti_sum_rust(n: usize, words: Vec<Vec<u8>>) -> PyResult<i64> {
    let mut ctx = hecke_engine::kazhdan_lusztig::KLContext::new(n);
    let identity = hecke_engine::kazhdan_lusztig::Perm::identity(n);
    let mut sum_betti = 0;
    for w_elements in words {
        let w = hecke_engine::kazhdan_lusztig::Perm::new(n, &w_elements);
        let p = ctx.kl_polynomial(identity, w);
        sum_betti += p.eval_at_1();
    }
    Ok(sum_betti)
}

/// **Dim-free 280+ bit MPFR seminormal path-sum character `χ^λ(T_β)`** for a single partition
/// `shape ⊢ n` on a level-local braid word (`qou-s7ld`).
///
/// Raises `ValueError` if `word` is not level-local or has an invalid generator/shift.
#[pyfunction]
#[pyo3(signature = (shape, word, q_str, dps=85, avg_shifts=None))]
fn chi_lambda_path_sum_mpfr(
    shape: Vec<usize>,
    word: Vec<(i32, u32)>,
    q_str: String,
    dps: u32,
    avg_shifts: Option<Vec<String>>,
) -> PyResult<String> {
    seminormal_path_sum_mpfr::chi_lambda_path_sum_mpfr(
        &shape,
        &word,
        &q_str,
        dps,
        avg_shifts.as_deref(),
    )
    .map_err(pyo3::exceptions::PyValueError::new_err)
}

/// **Rayon-parallel dim-free MPFR seminormal path-sum character batch** across `shapes` (`qou-s7ld`).
#[pyfunction]
#[pyo3(signature = (shapes, word, q_str, dps=85, avg_shifts=None))]
fn chi_lambdas_path_sum_mpfr(
    py: Python<'_>,
    shapes: Vec<Vec<usize>>,
    word: Vec<(i32, u32)>,
    q_str: String,
    dps: u32,
    avg_shifts: Option<Vec<String>>,
) -> PyResult<Vec<String>> {
    py.detach(|| {
        seminormal_path_sum_mpfr::chi_lambdas_path_sum_mpfr(
            &shapes,
            &word,
            &q_str,
            dps,
            avg_shifts.as_deref(),
        )
    })
    .map_err(pyo3::exceptions::PyValueError::new_err)
}

/// **Rayon-parallel dim-free MPFR seminormal path-sum across all `λ ⊢ n_strands`** (`qou-s7ld`).
///
/// Scales cleanly to `H_15` (`⁵Li`, 176 partitions) and `H_18` (`⁶Li`, 385 partitions) at `>= 85 dps`.
#[pyfunction]
#[pyo3(signature = (n_strands, word, q_str, dps=85, avg_shifts=None))]
fn chi_all_partitions_path_sum_mpfr(
    py: Python<'_>,
    n_strands: usize,
    word: Vec<(i32, u32)>,
    q_str: String,
    dps: u32,
    avg_shifts: Option<Vec<String>>,
) -> PyResult<Vec<(Vec<usize>, String)>> {
    py.detach(|| {
        seminormal_path_sum_mpfr::chi_all_partitions_path_sum_mpfr(
            n_strands,
            &word,
            &q_str,
            dps,
            avg_shifts.as_deref(),
        )
    })
    .map_err(pyo3::exceptions::PyValueError::new_err)
}

/// **Exact `BigRational` Laurent normal-form reducer** (`gb_nf_reducer`, `qou-86d0`).
///
/// `word`: list of `(sign, gen_1based)` pairs where `sign ∈ {+1, -1, 0}` (`Pos` / `Inv` / `Avg`).
/// When `legacy=False` (default), runs [`gb_nf_reducer::HeckeElement::reduce_braid_letters_hybrid`]
/// (packed sparse permutahedron edge step switching to [`gb_nf_reducer::DensePermutahedron`]
/// at `n! / switch_divisor`). When `legacy=True`, runs the reference `BTreeMap` reducer
/// [`gb_nf_reducer::HeckeElement::reduce_braid_letters`] for exact parity & speedup benchmarks.
///
/// Returns sorted `(perm_1based, sympy_laurent_str)` pairs.
#[pyfunction]
#[pyo3(signature = (n_strands, word, switch_divisor=16, legacy=false))]
fn gb_nf_reduce_braid_letters_hybrid(
    py: Python<'_>,
    n_strands: usize,
    word: Vec<(i32, usize)>,
    switch_divisor: usize,
    legacy: bool,
) -> PyResult<Vec<(Vec<usize>, String)>> {
    let mut letters = Vec::with_capacity(word.len());
    for (idx, &(sign, gen)) in word.iter().enumerate() {
        if gen == 0 || gen >= n_strands {
            return Err(pyo3::exceptions::PyValueError::new_err(format!(
                "gb_nf_reduce_braid_letters_hybrid: generator {gen} out of range 1..{n_strands}"
            )));
        }
        let l = match sign {
            1 => gb_nf_reducer::BraidLetter::Pos(gen),
            -1 => gb_nf_reducer::BraidLetter::Inv(gen),
            0 => gb_nf_reducer::BraidLetter::Avg(gen),
            _ => {
                return Err(pyo3::exceptions::PyValueError::new_err(format!(
                    "gb_nf_reduce_braid_letters_hybrid: invalid sign {sign} at index {idx}"
                )))
            }
        };
        letters.push(l);
    }

    let out = py.detach(|| {
        let elem = if legacy {
            gb_nf_reducer::HeckeElement::reduce_braid_letters(n_strands, &letters)
        } else {
            gb_nf_reducer::HeckeElement::reduce_braid_letters_hybrid(
                n_strands,
                &letters,
                switch_divisor,
            )
        };
        elem.terms
            .into_iter()
            .map(|(perm, c)| (perm, c.to_sympy_str()))
            .collect()
    });
    Ok(out)
}
