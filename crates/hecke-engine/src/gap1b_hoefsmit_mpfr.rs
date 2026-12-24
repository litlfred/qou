//! 340-bit MPFR (`rug::Float`) Hoefsmit `S^{[A,A,A]}_{H_{3A}(q)}` operator,
//! conjugate-gradient, symmetric Lanczos, and Dekker–Brent Jacobi variational
//! pencil engine for `gap1b_4he_tetrahedral_k4_flux_ring_probe.py`.
//!
//! Strict invariants:
//! - **Zero `f64`** anywhere in the arithmetic path: every constant is parsed or
//!   constructed directly as a `rug::Float` at `prec` bits (default `340` bits
//!   ≈ `102.35` decimal digits, providing `22+` guard digits above `WORK_DPS = 80`).
//! - **Exact full-space residual certification**: every CG and Lanczos solve
//!   computes its $L_\infty$ residual directly against the unreduced `dim × dim`
//!   operator in `prec`-bit MPFR.
//! - **Single boundary crossing**: builds `A = 2, 3, 4` (`dim = 5, 42, 462`)
//!   operators, solves Part 2A static/BH2 models `M0..M4b`, and solves Part 2B
//!   `J_var_breath` + `J_var_micro_E0` variational root problems in one call.

use rug::{ops::Pow, Assign, Float};
use serde::{Deserialize, Serialize};
use std::collections::{BTreeMap, HashMap};

pub type BraidWord = Vec<(usize, bool)>;

const TAIT_EDGE_STRANDS: [((usize, usize), (usize, usize)); 6] = [
    ((0, 1), (2, 3)),
    ((2, 3), (8, 9)),
    ((0, 2), (1, 7)),
    ((1, 3), (4, 10)),
    ((0, 3), (0, 11)),
    ((1, 2), (5, 6)),
];

const K4_UNORIENTED_4CYCLES: [(usize, usize, usize, usize); 3] = [
    (0, 1, 2, 3),
    (0, 1, 3, 2),
    (0, 2, 1, 3),
];

const MODEL_NAMES: [&str; 13] = [
    "M0_w4_v2_baseline",
    "M1_kA_2body_boundary",
    "M2_kA_2body_tait_matched",
    "M3a_kA_plaquette_pos",
    "M3a_kA_plaquette_neg",
    "M3a_bnd_plaquette_pos",
    "M3a_bnd_plaquette_neg",
    "M3b_kA_connected_fierz_pos",
    "M3b_kA_connected_fierz_neg",
    "M4a_kA_cyclic_quark_raw_pos",
    "M4a_kA_cyclic_quark_raw_neg",
    "M4b_kA_cyclic_quark_cumulant_pos",
    "M4b_kA_cyclic_quark_cumulant_neg",
];

#[derive(Deserialize, Debug)]
pub struct Gap1bRequest {
    pub q0: String,
    pub e0_mev: String,
    pub eosc_mev: String,
    #[serde(default = "default_prec_bits")]
    pub prec_bits: u32,
}

fn default_prec_bits() -> u32 {
    304
}

#[derive(Serialize, Debug, Clone)]
pub struct StaticPerARaw {
    pub dim_singlet: usize,
    pub h0_fac_norm: String,
    pub v_leak_sq: String,
    pub delta_bh2: String,
    pub cg_res: String,
    pub e_ground: String,
    pub psi_fac: String,
    pub eig_res: String,
    pub e_glob: Option<String>,
    pub eig_glob: Option<String>,
}

#[derive(Serialize, Debug, Clone)]
pub struct BreathPerARaw {
    pub eta_opt: String,
    pub e_min_mev: String,
    pub grad_opt: String,
    pub eig_res: String,
}

#[derive(Serialize, Debug, Clone)]
pub struct MicroPerARaw {
    pub lam_fix: String,
    pub eig_fix: String,
    pub eta_m_opt: String,
    pub grad_m_res: String,
    pub lam_opt: String,
    pub psi_opt_fac: String,
    pub eig_opt: String,
}

#[derive(Serialize, Debug)]
pub struct Gap1bResponse {
    pub max_hecke_res: String,
    pub v3_plaq_3cluster_norm_sq: String,
    pub v4_plaq_4cluster_norm_sq: String,
    pub static_models: BTreeMap<String, BTreeMap<String, StaticPerARaw>>,
    pub breath_models: BTreeMap<String, BTreeMap<String, BreathPerARaw>>,
    pub g_e0_locked: String,
    pub g_lock_res: String,
    pub eta2_micro_star: String,
    pub micro_per_a: BTreeMap<String, MicroPerARaw>,
}

#[inline]
fn parse_mpfr(prec: u32, s: &str) -> Float {
    Float::with_val(prec, Float::parse(s).expect("valid MPFR decimal literal"))
}

#[inline]
fn fmt_mpfr_92(x: &Float) -> String {
    x.to_string_radix(10, Some(92))
}

const FX_LIMB_BITS: u32 = 52;
const FX_FRAC_BITS: u32 = 312; // 6 * 52 = 312 fractional bits (~93.92 decimal digits)
const FX_MASK52: i64 = (1i64 << FX_LIMB_BITS) - 1;
const FX_MASK52_128: i128 = (1i128 << FX_LIMB_BITS) - 1;
const FX_HALF_128: i128 = 1i128 << (FX_LIMB_BITS - 1);

/// Stack-allocated 364-bit signed fixed-point scalar (`6 × 52 = 312` fractional bits
/// + `52` signed integer bits; `0` heap allocations, `0` `f64`).
/// Represents $\sum_{k=0}^{6} d_k \\, 2^{52(k - 6)}$ with $d_0 \dots d_5 \in [0, 2^{52})$
/// and $d_6 \in [-2^{51}, 2^{51})$.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Fx312(pub [i64; 7]);

impl Fx312 {
    pub const ZERO: Self = Self([0; 7]);
    pub const ONE: Self = Self([0, 0, 0, 0, 0, 0, 1]);

    #[inline]
    pub fn is_zero(&self) -> bool {
        (self.0[0] | self.0[1] | self.0[2] | self.0[3] | self.0[4] | self.0[5] | self.0[6]) == 0
    }

    pub fn from_mpfr(x: &Float) -> Self {
        if x.is_zero() {
            return Self::ZERO;
        }
        let mut s = Float::with_val(384, x);
        s <<= FX_FRAC_BITS;
        let (mut cur, _) = s
            .to_integer_round(rug::float::Round::Nearest)
            .expect("finite MPFR value");
        let mask = rug::Integer::from(FX_MASK52);
        let mut d = [0i64; 7];
        for item in d.iter_mut().take(6) {
            let low = rug::Integer::from(&cur & &mask)
                .to_i64()
                .expect("52-bit limb fits in i64");
            *item = low;
            cur >>= FX_LIMB_BITS;
        }
        d[6] = cur.to_i64().expect("integer part fits in 52-bit signed i64");
        Self(d)
    }

    pub fn to_mpfr(self, prec: u32) -> Float {
        let mut acc = Float::with_val(prec.max(364), self.0[6]);
        for k in (0..6).rev() {
            acc <<= FX_LIMB_BITS;
            acc += self.0[k];
        }
        acc >>= FX_FRAC_BITS;
        Float::with_val(prec, acc)
    }

    #[inline]
    pub fn add(self, rhs: Self) -> Self {
        let mut d = [0i64; 7];
        let mut carry = 0i64;
        for k in 0..6 {
            let s = self.0[k] + rhs.0[k] + carry;
            d[k] = s & FX_MASK52;
            carry = s >> FX_LIMB_BITS;
        }
        d[6] = self.0[6] + rhs.0[6] + carry;
        Self(d)
    }

    #[inline]
    pub fn sub(self, rhs: Self) -> Self {
        let mut d = [0i64; 7];
        let mut carry = 0i64;
        for k in 0..6 {
            let s = self.0[k] - rhs.0[k] + carry;
            d[k] = s & FX_MASK52;
            carry = s >> FX_LIMB_BITS;
        }
        d[6] = self.0[6] - rhs.0[6] + carry;
        Self(d)
    }

    #[inline]
    pub fn shr1(self) -> Self {
        let mut d = [0i64; 7];
        for k in 0..6 {
            d[k] = ((self.0[k] >> 1) | ((self.0[k + 1] & 1) << (FX_LIMB_BITS - 1))) & FX_MASK52;
        }
        d[6] = self.0[6] >> 1;
        Self(d)
    }

    #[inline]
    pub fn mul(self, rhs: Self) -> Self {
        let a = self.0;
        let b = rhs.0;
        let mut acc = [0i128; 9];
        acc[0] = (a[0] as i128) * (b[4] as i128)
            + (a[1] as i128) * (b[3] as i128)
            + (a[2] as i128) * (b[2] as i128)
            + (a[3] as i128) * (b[1] as i128)
            + (a[4] as i128) * (b[0] as i128);
        acc[1] = (a[0] as i128) * (b[5] as i128)
            + (a[1] as i128) * (b[4] as i128)
            + (a[2] as i128) * (b[3] as i128)
            + (a[3] as i128) * (b[2] as i128)
            + (a[4] as i128) * (b[1] as i128)
            + (a[5] as i128) * (b[0] as i128);
        acc[2] = (a[0] as i128) * (b[6] as i128)
            + (a[1] as i128) * (b[5] as i128)
            + (a[2] as i128) * (b[4] as i128)
            + (a[3] as i128) * (b[3] as i128)
            + (a[4] as i128) * (b[2] as i128)
            + (a[5] as i128) * (b[1] as i128)
            + (a[6] as i128) * (b[0] as i128);
        acc[3] = (a[1] as i128) * (b[6] as i128)
            + (a[2] as i128) * (b[5] as i128)
            + (a[3] as i128) * (b[4] as i128)
            + (a[4] as i128) * (b[3] as i128)
            + (a[5] as i128) * (b[2] as i128)
            + (a[6] as i128) * (b[1] as i128);
        acc[4] = (a[2] as i128) * (b[6] as i128)
            + (a[3] as i128) * (b[5] as i128)
            + (a[4] as i128) * (b[4] as i128)
            + (a[5] as i128) * (b[3] as i128)
            + (a[6] as i128) * (b[2] as i128);
        acc[5] = (a[3] as i128) * (b[6] as i128)
            + (a[4] as i128) * (b[5] as i128)
            + (a[5] as i128) * (b[4] as i128)
            + (a[6] as i128) * (b[3] as i128);
        acc[6] = (a[4] as i128) * (b[6] as i128)
            + (a[5] as i128) * (b[5] as i128)
            + (a[6] as i128) * (b[4] as i128);
        acc[7] = (a[5] as i128) * (b[6] as i128) + (a[6] as i128) * (b[5] as i128);
        acc[8] = (a[6] as i128) * (b[6] as i128);
        Self::finish_acc(&mut acc)
    }

    #[inline]
    fn mac_into(acc: &mut [i128; 9], a: [i64; 7], b: [i64; 7]) {
        acc[0] += (a[0] as i128) * (b[4] as i128)
            + (a[1] as i128) * (b[3] as i128)
            + (a[2] as i128) * (b[2] as i128)
            + (a[3] as i128) * (b[1] as i128)
            + (a[4] as i128) * (b[0] as i128);
        acc[1] += (a[0] as i128) * (b[5] as i128)
            + (a[1] as i128) * (b[4] as i128)
            + (a[2] as i128) * (b[3] as i128)
            + (a[3] as i128) * (b[2] as i128)
            + (a[4] as i128) * (b[1] as i128)
            + (a[5] as i128) * (b[0] as i128);
        acc[2] += (a[0] as i128) * (b[6] as i128)
            + (a[1] as i128) * (b[5] as i128)
            + (a[2] as i128) * (b[4] as i128)
            + (a[3] as i128) * (b[3] as i128)
            + (a[4] as i128) * (b[2] as i128)
            + (a[5] as i128) * (b[1] as i128)
            + (a[6] as i128) * (b[0] as i128);
        acc[3] += (a[1] as i128) * (b[6] as i128)
            + (a[2] as i128) * (b[5] as i128)
            + (a[3] as i128) * (b[4] as i128)
            + (a[4] as i128) * (b[3] as i128)
            + (a[5] as i128) * (b[2] as i128)
            + (a[6] as i128) * (b[1] as i128);
        acc[4] += (a[2] as i128) * (b[6] as i128)
            + (a[3] as i128) * (b[5] as i128)
            + (a[4] as i128) * (b[4] as i128)
            + (a[5] as i128) * (b[3] as i128)
            + (a[6] as i128) * (b[2] as i128);
        acc[5] += (a[3] as i128) * (b[6] as i128)
            + (a[4] as i128) * (b[5] as i128)
            + (a[5] as i128) * (b[4] as i128)
            + (a[6] as i128) * (b[3] as i128);
        acc[6] += (a[4] as i128) * (b[6] as i128)
            + (a[5] as i128) * (b[5] as i128)
            + (a[6] as i128) * (b[4] as i128);
        acc[7] += (a[5] as i128) * (b[6] as i128) + (a[6] as i128) * (b[5] as i128);
        acc[8] += (a[6] as i128) * (b[6] as i128);
    }

    #[inline]
    fn finish_acc(acc: &mut [i128; 9]) -> Self {
        let c0 = acc[0] >> FX_LIMB_BITS;
        acc[1] += c0 + FX_HALF_128;
        let mut carry = acc[1] >> FX_LIMB_BITS;
        let mut d = [0i64; 7];
        for k in 0..6 {
            let s = acc[k + 2] + carry;
            d[k] = (s & FX_MASK52_128) as i64;
            carry = s >> FX_LIMB_BITS;
        }
        d[6] = (acc[8] + carry) as i64;
        Self(d)
    }

    #[inline]
    pub fn dot_sparse(entries: &[(usize, Fx312)], vec: &[Fx312]) -> Self {
        let mut acc = [0i128; 9];
        for &(j, val) in entries {
            let vj = vec[j];
            if !vj.is_zero() {
                Self::mac_into(&mut acc, val.0, vj.0);
            }
        }
        Self::finish_acc(&mut acc)
    }

    #[inline]
    pub fn dot_dense(a: &[Fx312], b: &[Fx312]) -> Self {
        let mut acc = [0i128; 9];
        for (va, vb) in a.iter().zip(b.iter()) {
            if !va.is_zero() && !vb.is_zero() {
                Self::mac_into(&mut acc, va.0, vb.0);
            }
        }
        Self::finish_acc(&mut acc)
    }
}

const FX208_FRAC_BITS: u32 = 208; // 4 * 52 = 208 fractional bits (~62.61 decimal digits)

/// Stack-allocated 260-bit signed fixed-point scalar (`4 × 52 = 208` fractional bits
/// + `52` signed integer bits; `0` heap allocations, `0` `f64`) used exclusively inside
/// RHS-normalized inner PCG steps where `||r_unit||_2` stays in `[10^{-24}, 1]`,
/// giving `+24` digits per outer 320-bit MPFR Newton refinement step.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Fx208(pub [i64; 5]);

impl Fx208 {
    pub const ZERO: Self = Self([0; 5]);

    #[inline]
    pub fn is_zero(&self) -> bool {
        (self.0[0] | self.0[1] | self.0[2] | self.0[3] | self.0[4]) == 0
    }

    pub fn try_from_mpfr(x: &Float) -> Option<Self> {
        if !x.is_finite() {
            return None;
        }
        if x.is_zero() {
            return Some(Self::ZERO);
        }
        let mut s = Float::with_val(288, x);
        s <<= FX208_FRAC_BITS;
        let (mut cur, _) = s.to_integer_round(rug::float::Round::Nearest)?;
        let mask = rug::Integer::from(FX_MASK52);
        let mut d = [0i64; 5];
        for item in d.iter_mut().take(4) {
            let low = rug::Integer::from(&cur & &mask).to_i64()?;
            *item = low;
            cur >>= FX_LIMB_BITS;
        }
        let hi = cur.to_i64()?;
        if !(-(1i64 << 46)..(1i64 << 46)).contains(&hi) {
            return None;
        }
        d[4] = hi;
        Some(Self(d))
    }

    pub fn from_mpfr(x: &Float) -> Self {
        Self::try_from_mpfr(x).expect("Fx208 value in [-2^46, 2^46)")
    }

    pub fn to_mpfr(self, prec: u32) -> Float {
        let mut acc = Float::with_val(prec.max(264), self.0[4]);
        for k in (0..4).rev() {
            acc <<= FX_LIMB_BITS;
            acc += self.0[k];
        }
        acc >>= FX208_FRAC_BITS;
        Float::with_val(prec, acc)
    }

    #[inline]
    pub fn add(self, rhs: Self) -> Self {
        let mut d = [0i64; 5];
        let mut carry = 0i64;
        for k in 0..4 {
            let s = self.0[k] + rhs.0[k] + carry;
            d[k] = s & FX_MASK52;
            carry = s >> FX_LIMB_BITS;
        }
        d[4] = self.0[4] + rhs.0[4] + carry;
        Self(d)
    }

    #[inline]
    pub fn sub(self, rhs: Self) -> Self {
        let mut d = [0i64; 5];
        let mut carry = 0i64;
        for k in 0..4 {
            let s = self.0[k] - rhs.0[k] + carry;
            d[k] = s & FX_MASK52;
            carry = s >> FX_LIMB_BITS;
        }
        d[4] = self.0[4] - rhs.0[4] + carry;
        Self(d)
    }

    #[inline]
    fn mac_into(acc: &mut [i128; 7], a: [i64; 5], b: [i64; 5]) {
        acc[0] += (a[0] as i128) * (b[2] as i128)
            + (a[1] as i128) * (b[1] as i128)
            + (a[2] as i128) * (b[0] as i128);
        acc[1] += (a[0] as i128) * (b[3] as i128)
            + (a[1] as i128) * (b[2] as i128)
            + (a[2] as i128) * (b[1] as i128)
            + (a[3] as i128) * (b[0] as i128);
        acc[2] += (a[0] as i128) * (b[4] as i128)
            + (a[1] as i128) * (b[3] as i128)
            + (a[2] as i128) * (b[2] as i128)
            + (a[3] as i128) * (b[1] as i128)
            + (a[4] as i128) * (b[0] as i128);
        acc[3] += (a[1] as i128) * (b[4] as i128)
            + (a[2] as i128) * (b[3] as i128)
            + (a[3] as i128) * (b[2] as i128)
            + (a[4] as i128) * (b[1] as i128);
        acc[4] += (a[2] as i128) * (b[4] as i128)
            + (a[3] as i128) * (b[3] as i128)
            + (a[4] as i128) * (b[2] as i128);
        acc[5] += (a[3] as i128) * (b[4] as i128) + (a[4] as i128) * (b[3] as i128);
        acc[6] += (a[4] as i128) * (b[4] as i128);
    }

    #[inline]
    fn finish_acc(acc: &mut [i128; 7]) -> Self {
        let c0 = acc[0] >> FX_LIMB_BITS;
        acc[1] += c0 + FX_HALF_128;
        let mut carry = acc[1] >> FX_LIMB_BITS;
        let mut d = [0i64; 5];
        for k in 0..4 {
            let s = acc[k + 2] + carry;
            d[k] = (s & FX_MASK52_128) as i64;
            carry = s >> FX_LIMB_BITS;
        }
        d[4] = (acc[6] + carry) as i64;
        Self(d)
    }

    #[inline]
    pub fn mul(self, rhs: Self) -> Self {
        let mut acc = [0i128; 7];
        Self::mac_into(&mut acc, self.0, rhs.0);
        Self::finish_acc(&mut acc)
    }

    #[inline]
    pub fn dot_dense(a: &[Self], b: &[Self]) -> Self {
        let mut acc = [0i128; 7];
        for (va, vb) in a.iter().zip(b.iter()) {
            if !va.is_zero() && !vb.is_zero() {
                Self::mac_into(&mut acc, va.0, vb.0);
            }
        }
        Self::finish_acc(&mut acc)
    }

    #[inline]
    pub fn dot_sparse(entries: &[(usize, Self)], vec: &[Self]) -> Self {
        let mut acc = [0i128; 7];
        for &(j, val) in entries {
            let vj = vec[j];
            if !vj.is_zero() {
                Self::mac_into(&mut acc, val.0, vj.0);
            }
        }
        Self::finish_acc(&mut acc)
    }
}

pub enum FastPcgMat208 {
    Sparse(Vec<Vec<(usize, Fx208)>>),
    Dense { dim: usize, data: Vec<Fx208> },
}

impl FastPcgMat208 {
    pub fn from_srows_or_dense(srows: &SparseRows, mat: &[Float], dim: usize) -> Self {
        let nnz: usize = srows.iter().map(|r| r.len()).sum();
        if nnz * 2 < dim * dim {
            let rows = srows
                .iter()
                .map(|r| r.iter().map(|&(j, ref v)| (j, Fx208::from_mpfr(v))).collect())
                .collect();
            Self::Sparse(rows)
        } else {
            let data = mat
                .iter()
                .map(|v| if v.is_zero() { Fx208::ZERO } else { Fx208::from_mpfr(v) })
                .collect();
            Self::Dense { dim, data }
        }
    }

    pub fn from_pencil(
        h0_srows208: &[Vec<(usize, Fx208)>],
        h0_dense208: &[Fx208],
        v_srows: &SparseRows,
        v_dense208: &[Fx208],
        w_fx: Fx208,
        dim: usize,
    ) -> Self {
        let v_nnz: usize = v_srows.iter().map(|r| r.len()).sum();
        if v_nnz * 3 < dim * dim {
            // Merge two sorted sparse rows per row i
            let mut rows = Vec::with_capacity(dim);
            for i in 0..dim {
                let r0 = &h0_srows208[i];
                let rv = &v_srows[i];
                let mut merged = Vec::with_capacity(r0.len() + rv.len());
                let (mut p0, mut pv) = (0usize, 0usize);
                while p0 < r0.len() && pv < rv.len() {
                    let (j0, val0) = r0[p0];
                    let (jv, ref valv) = rv[pv];
                    if j0 < jv {
                        merged.push((j0, val0));
                        p0 += 1;
                    } else if jv < j0 {
                        let term = w_fx.mul(Fx208::from_mpfr(valv));
                        if !term.is_zero() {
                            merged.push((jv, term));
                        }
                        pv += 1;
                    } else {
                        let tot = val0.add(w_fx.mul(Fx208::from_mpfr(valv)));
                        if !tot.is_zero() {
                            merged.push((j0, tot));
                        }
                        p0 += 1;
                        pv += 1;
                    }
                }
                while p0 < r0.len() {
                    merged.push(r0[p0]);
                    p0 += 1;
                }
                while pv < rv.len() {
                    let (jv, ref valv) = rv[pv];
                    let term = w_fx.mul(Fx208::from_mpfr(valv));
                    if !term.is_zero() {
                        merged.push((jv, term));
                    }
                    pv += 1;
                }
                rows.push(merged);
            }
            Self::Sparse(rows)
        } else {
            let data = h0_dense208
                .iter()
                .zip(v_dense208.iter())
                .map(|(&va, &vb)| if vb.is_zero() { va } else { va.add(w_fx.mul(vb)) })
                .collect();
            Self::Dense { dim, data }
        }
    }

    #[inline]
    pub fn matvec(&self, x: &[Fx208], out: &mut [Fx208]) {
        match self {
            Self::Sparse(rows) => {
                for (i, row) in rows.iter().enumerate() {
                    out[i] = Fx208::dot_sparse(row, x);
                }
            }
            Self::Dense { dim, data } => {
                let d = *dim;
                for (i, out_i) in out.iter_mut().enumerate().take(d) {
                    *out_i = Fx208::dot_dense(&data[(i * d)..((i + 1) * d)], x);
                }
            }
        }
    }
}

pub struct DenseMatFx {
    pub dim: usize,
    pub data: Vec<Fx312>,
    pub pcg208: FastPcgMat208,
}

impl DenseMatFx {
    pub fn from_srows_and_mpfr(srows: &SparseRows, mat: &[Float], dim: usize) -> Self {
        let data = mat
            .iter()
            .map(|v| if v.is_zero() { Fx312::ZERO } else { Fx312::from_mpfr(v) })
            .collect();
        let pcg208 = FastPcgMat208::from_srows_or_dense(srows, mat, dim);
        Self { dim, data, pcg208 }
    }

    pub fn from_pencil(
        h0_dfx: &Self,
        h0_srows208: &[Vec<(usize, Fx208)>],
        h0_dense208: &[Fx208],
        v_dfx_data: &[Fx312],
        v_srows: &SparseRows,
        v_dense208: &[Fx208],
        w_val: &Float,
        dim: usize,
    ) -> Self {
        let w_fx312 = Fx312::from_mpfr(w_val);
        let w_fx208 = Fx208::from_mpfr(w_val);
        let data = h0_dfx
            .data
            .iter()
            .zip(v_dfx_data.iter())
            .map(|(&va, &vb)| {
                if vb.is_zero() {
                    va
                } else {
                    va.add(w_fx312.mul(vb))
                }
            })
            .collect();
        let pcg208 =
            FastPcgMat208::from_pencil(h0_srows208, h0_dense208, v_srows, v_dense208, w_fx208, dim);
        Self { dim, data, pcg208 }
    }

    #[inline]
    pub fn matvec(&self, x: &[Fx312], out: &mut [Fx312]) {
        let dim = self.dim;
        for (i, out_i) in out.iter_mut().enumerate().take(dim) {
            *out_i = Fx312::dot_dense(&self.data[(i * dim)..((i + 1) * dim)], x);
        }
    }
}

pub type SparseRowsFx = Vec<Vec<(usize, Fx312)>>;

pub fn srows_to_fx(srows: &SparseRows) -> SparseRowsFx {
    srows
        .iter()
        .map(|row| {
            row.iter()
                .map(|&(j, ref val)| (j, Fx312::from_mpfr(val)))
                .collect()
        })
        .collect()
}

#[inline]
fn q_bracket_mp(q: &Float, n: i32, prec: u32) -> Float {
    if n == 0 {
        return Float::with_val(prec, 0);
    }
    let qn = Float::with_val(prec, q.pow(n));
    let qmn = Float::with_val(prec, q.pow(-n));
    let num = Float::with_val(prec, &qn - &qmn);
    let qi = Float::with_val(prec, Float::with_val(prec, 1) / q);
    let den = Float::with_val(prec, q - &qi);
    num / den
}

pub fn enumerate_rect_three_syts(a_nuc: usize) -> Vec<[Vec<usize>; 3]> {
    let n_tot = 3 * a_nuc;
    let mut partial: Vec<[Vec<usize>; 3]> = vec![[Vec::new(), Vec::new(), Vec::new()]];
    for val in 1..=n_tot {
        let mut nxt: Vec<[Vec<usize>; 3]> = Vec::new();
        for [r0, r1, r2] in partial {
            if r0.len() < a_nuc {
                let mut nr0 = r0.clone();
                nr0.push(val);
                nxt.push([nr0, r1.clone(), r2.clone()]);
            }
            if r1.len() < r0.len() {
                let mut nr1 = r1.clone();
                nr1.push(val);
                nxt.push([r0.clone(), nr1, r2.clone()]);
            }
            if r2.len() < r1.len() {
                let mut nr2 = r2.clone();
                nr2.push(val);
                nxt.push([r0, r1, nr2]);
            }
        }
        partial = nxt;
    }
    partial.sort();
    partial
}

pub fn factorized_nucleon_syt(a_nuc: usize) -> [Vec<usize>; 3] {
    [
        (0..a_nuc).map(|k| 3 * k + 1).collect(),
        (0..a_nuc).map(|k| 3 * k + 2).collect(),
        (0..a_nuc).map(|k| 3 * k + 3).collect(),
    ]
}

#[derive(Clone)]
enum GenRowEntry {
    One { diag: Float },
    Two { diag: Float, partner: usize, off: Float },
}

#[derive(Clone, Copy)]
enum GenRowEntryFx {
    One { diag: Fx312 },
    Two { diag: Fx312, partner: usize, off: Fx312 },
}

pub struct SparseHoefsmitMpfr {
    pub a_nuc: usize,
    pub n_strands: usize,
    pub prec: u32,
    pub q: Float,
    pub q_inv: Float,
    pub h: Float,
    pub dim: usize,
    pub fac_idx: usize,
    gen_rows: Vec<Vec<GenRowEntry>>,
    inv_gen_rows: Vec<Vec<GenRowEntry>>,
    gen_rows_fx: Vec<Vec<GenRowEntryFx>>,
    inv_gen_rows_fx: Vec<Vec<GenRowEntryFx>>,
}

impl SparseHoefsmitMpfr {
    pub fn new(a_nuc: usize, q_in: &Float, prec: u32) -> Self {
        let n_strands = 3 * a_nuc;
        let q = Float::with_val(prec, q_in);
        let one = Float::with_val(prec, 1);
        let q_inv = Float::with_val(prec, &one / &q);
        let h = Float::with_val(prec, &q - &q_inv);
        let syts = enumerate_rect_three_syts(a_nuc);
        let dim = syts.len();
        let mut syt_to_idx: HashMap<[Vec<usize>; 3], usize> = HashMap::with_capacity(dim);
        for (idx, t) in syts.iter().enumerate() {
            syt_to_idx.insert(t.clone(), idx);
        }
        let fac_idx = syt_to_idx[&factorized_nucleon_syt(a_nuc)];

        let mut pos_list: Vec<Vec<(usize, usize)>> = Vec::with_capacity(dim);
        for t in &syts {
            let mut pos = vec![(0usize, 0usize); n_strands + 1];
            for r in 0..3 {
                for (c, &val) in t[r].iter().enumerate() {
                    pos[val] = (r, c);
                }
            }
            pos_list.push(pos);
        }

        let mut gen_rows = Vec::with_capacity(n_strands - 1);
        let mut inv_gen_rows = Vec::with_capacity(n_strands - 1);

        for k in 0..(n_strands - 1) {
            let v1 = k + 1;
            let v2 = k + 2;
            let mut rows_k = Vec::with_capacity(dim);
            let mut inv_rows_k = Vec::with_capacity(dim);
            for (i, t) in syts.iter().enumerate() {
                let (r1, c1) = pos_list[i][v1];
                let (r2, c2) = pos_list[i][v2];
                if r1 == r2 {
                    rows_k.push(GenRowEntry::One {
                        diag: q.clone(),
                    });
                    inv_rows_k.push(GenRowEntry::One {
                        diag: q_inv.clone(),
                    });
                } else if c1 == c2 {
                    rows_k.push(GenRowEntry::One {
                        diag: Float::with_val(prec, -&q_inv),
                    });
                    inv_rows_k.push(GenRowEntry::One {
                        diag: Float::with_val(prec, -&q),
                    });
                } else {
                    let d_ax: i32 = (c2 as i32 - r2 as i32) - (c1 as i32 - r1 as i32);
                    let abs_d = d_ax.abs();
                    let qd = q_bracket_mp(&q, abs_d, prec);
                    let denom =
                        Float::with_val(prec, &one - Float::with_val(prec, (&q).pow(-2 * d_ax)));
                    let diag = Float::with_val(prec, &h / &denom);
                    let qb_m = q_bracket_mp(&q, abs_d - 1, prec);
                    let qb_p = q_bracket_mp(&q, abs_d + 1, prec);
                    let off_num = Float::with_val(prec, &qb_m * &qb_p).sqrt();
                    let off = Float::with_val(prec, &off_num / &qd);
                    let mut grid = t.clone();
                    grid[r1][c1] = v2;
                    grid[r2][c2] = v1;
                    let j = syt_to_idx[&grid];
                    let inv_diag = Float::with_val(prec, &diag - &h);
                    rows_k.push(GenRowEntry::Two {
                        diag,
                        partner: j,
                        off: off.clone(),
                    });
                    inv_rows_k.push(GenRowEntry::Two {
                        diag: inv_diag,
                        partner: j,
                        off,
                    });
                }
            }
            gen_rows.push(rows_k);
            inv_gen_rows.push(inv_rows_k);
        }

        let to_fx_rows = |g_rows: &[Vec<GenRowEntry>]| -> Vec<Vec<GenRowEntryFx>> {
            g_rows
                .iter()
                .map(|rk| {
                    rk.iter()
                        .map(|e| match e {
                            GenRowEntry::One { diag } => GenRowEntryFx::One {
                                diag: Fx312::from_mpfr(diag),
                            },
                            GenRowEntry::Two { diag, partner, off } => GenRowEntryFx::Two {
                                diag: Fx312::from_mpfr(diag),
                                partner: *partner,
                                off: Fx312::from_mpfr(off),
                            },
                        })
                        .collect()
                })
                .collect()
        };
        let gen_rows_fx = to_fx_rows(&gen_rows);
        let inv_gen_rows_fx = to_fx_rows(&inv_gen_rows);

        Self {
            a_nuc,
            n_strands,
            prec,
            q,
            q_inv,
            h,
            dim,
            fac_idx,
            gen_rows,
            inv_gen_rows,
            gen_rows_fx,
            inv_gen_rows_fx,
        }
    }

    #[inline]
    pub fn apply_gen_into(&self, k: usize, inverse: bool, vec: &[Float], out: &mut [Float], scratch: &mut Float) {
        let rows = if inverse {
            &self.inv_gen_rows[k]
        } else {
            &self.gen_rows[k]
        };
        // R_k is symmetric (`R_k[i, j] == R_k[j, i]`), so direct row-wise gather writes each
        // `out[i]` once without a pre-zeroing pass.
        for (i, entry) in rows.iter().enumerate() {
            match entry {
                GenRowEntry::One { diag } => {
                    if vec[i].is_zero() {
                        out[i].assign(0);
                    } else {
                        out[i].assign(diag * &vec[i]);
                    }
                }
                GenRowEntry::Two { diag, partner, off } => {
                    let vi = &vec[i];
                    let vp = &vec[*partner];
                    if vi.is_zero() && vp.is_zero() {
                        out[i].assign(0);
                    } else if vp.is_zero() {
                        out[i].assign(diag * vi);
                    } else if vi.is_zero() {
                        out[i].assign(off * vp);
                    } else {
                        out[i].assign(diag * vi);
                        scratch.assign(off * vp);
                        out[i] += &*scratch;
                    }
                }
            }
        }
    }

    pub fn apply_word(&self, word: &[(usize, bool)], vec: &[Float]) -> Vec<Float> {
        let mut cur: Vec<Float> = vec.iter().map(|x| Float::with_val(self.prec, x)).collect();
        let mut nxt: Vec<Float> = (0..self.dim).map(|_| Float::with_val(self.prec, 0)).collect();
        let mut scratch = Float::new(self.prec);
        for &(k, inv) in word.iter().rev() {
            self.apply_gen_into(k, inv, &cur, &mut nxt, &mut scratch);
            std::mem::swap(&mut cur, &mut nxt);
        }
        cur
    }

    pub fn apply_sym_word(&self, word: &[(usize, bool)], vec: &[Float]) -> Vec<Float> {
        let u_vec = self.apply_word(word, vec);
        let rev_word: Vec<(usize, bool)> = word.iter().copied().rev().collect();
        let ut_vec = self.apply_word(&rev_word, vec);
        let mut out = Vec::with_capacity(self.dim);
        for i in 0..self.dim {
            let mut s = Float::with_val(self.prec, &u_vec[i] + &ut_vec[i]);
            s >>= 1u32;
            out.push(s);
        }
        out
    }

    pub fn build_dense_from_op<F>(&self, mut op_fn: F) -> Vec<Float>
    where
        F: FnMut(&[Float]) -> Vec<Float>,
    {
        let mut ej: Vec<Float> = (0..self.dim).map(|_| Float::with_val(self.prec, 0)).collect();
        let mut dense: Vec<Float> = (0..(self.dim * self.dim))
            .map(|_| Float::with_val(self.prec, 0))
            .collect();
        for j in 0..self.dim {
            ej[j].assign(1);
            let col = op_fn(&ej);
            ej[j].assign(0);
            for i in 0..self.dim {
                dense[i * self.dim + j].assign(&col[i]);
            }
        }
        dense
    }

    #[inline]
    pub fn apply_gen_fx_into(&self, k: usize, inverse: bool, vec: &[Fx312], out: &mut [Fx312]) {
        let rows = if inverse {
            &self.inv_gen_rows_fx[k]
        } else {
            &self.gen_rows_fx[k]
        };
        for (i, entry) in rows.iter().enumerate() {
            match *entry {
                GenRowEntryFx::One { diag } => {
                    let vi = vec[i];
                    out[i] = if vi.is_zero() {
                        Fx312::ZERO
                    } else {
                        diag.mul(vi)
                    };
                }
                GenRowEntryFx::Two { diag, partner, off } => {
                    let vi = vec[i];
                    let vp = vec[partner];
                    if vi.is_zero() && vp.is_zero() {
                        out[i] = Fx312::ZERO;
                    } else if vp.is_zero() {
                        out[i] = diag.mul(vi);
                    } else if vi.is_zero() {
                        out[i] = off.mul(vp);
                    } else {
                        out[i] = diag.mul(vi).add(off.mul(vp));
                    }
                }
            }
        }
    }

    pub fn apply_word_fx(&self, word: &[(usize, bool)], vec: &[Fx312]) -> Vec<Fx312> {
        let mut cur = vec.to_vec();
        let mut nxt = vec![Fx312::ZERO; self.dim];
        for &(k, inv) in word.iter().rev() {
            self.apply_gen_fx_into(k, inv, &cur, &mut nxt);
            std::mem::swap(&mut cur, &mut nxt);
        }
        cur
    }

    pub fn apply_sym_word_fx(&self, word: &[(usize, bool)], vec: &[Fx312]) -> Vec<Fx312> {
        let u_vec = self.apply_word_fx(word, vec);
        let rev_word: Vec<(usize, bool)> = word.iter().copied().rev().collect();
        let ut_vec = self.apply_word_fx(&rev_word, vec);
        u_vec
            .into_iter()
            .zip(ut_vec)
            .map(|(a, b)| a.add(b).shr1())
            .collect()
    }

    pub fn build_dense_from_fx_op<F>(&self, mut op_fn: F) -> Vec<Float>
    where
        F: FnMut(&[Fx312]) -> Vec<Fx312>,
    {
        let mut ej = vec![Fx312::ZERO; self.dim];
        let mut dense: Vec<Float> = (0..(self.dim * self.dim))
            .map(|_| Float::with_val(self.prec, 0))
            .collect();
        for j in 0..self.dim {
            ej[j] = Fx312::ONE;
            let col = op_fn(&ej);
            ej[j] = Fx312::ZERO;
            for i in 0..self.dim {
                if !col[i].is_zero() {
                    dense[i * self.dim + j] = col[i].to_mpfr(self.prec);
                }
            }
        }
        dense
    }

    pub fn build_dense_from_word(&self, word: &[(usize, bool)]) -> Vec<Float> {
        let mut cur = vec![Fx312::ZERO; self.dim];
        let mut nxt = vec![Fx312::ZERO; self.dim];
        let mut dense: Vec<Float> = (0..(self.dim * self.dim))
            .map(|_| Float::with_val(self.prec, 0))
            .collect();
        for j in 0..self.dim {
            cur.fill(Fx312::ZERO);
            cur[j] = Fx312::ONE;
            for &(k, inv) in word.iter().rev() {
                self.apply_gen_fx_into(k, inv, &cur, &mut nxt);
                std::mem::swap(&mut cur, &mut nxt);
            }
            for i in 0..self.dim {
                if !cur[i].is_zero() {
                    dense[i * self.dim + j] = cur[i].to_mpfr(self.prec);
                }
            }
        }
        dense
    }

    pub fn verify_relations_and_symmetry_residual(&self) -> Float {
        let mut max_res = Float::with_val(self.prec, 0);
        let probe: Vec<Float> = (0..self.dim)
            .map(|i| Float::with_val(self.prec, 1) / Float::with_val(self.prec, (i + 2) as u32))
            .collect();
        let mut rk: Vec<Float> = (0..self.dim).map(|_| Float::with_val(self.prec, 0)).collect();
        let mut rk2: Vec<Float> = (0..self.dim).map(|_| Float::with_val(self.prec, 0)).collect();
        let mut scratch = Float::new(self.prec);

        for k in 0..(self.n_strands - 1) {
            self.apply_gen_into(k, false, &probe, &mut rk, &mut scratch);
            self.apply_gen_into(k, false, &rk, &mut rk2, &mut scratch);
            for i in 0..self.dim {
                let hrk = Float::with_val(self.prec, &self.h * &rk[i]);
                let diff = Float::with_val(self.prec, &rk2[i] - &hrk) - &probe[i];
                let ad = diff.abs();
                if ad > max_res {
                    max_res = ad;
                }
            }
            for (i, entry) in self.gen_rows[k].iter().enumerate() {
                if let GenRowEntry::Two { partner, off, .. } = entry {
                    let sym_off = match &self.gen_rows[k][*partner] {
                        GenRowEntry::Two {
                            partner: p2,
                            off: off2,
                            ..
                        } if *p2 == i => off2.clone(),
                        _ => Float::with_val(self.prec, 0),
                    };
                    let ad = Float::with_val(self.prec, off - &sym_off).abs();
                    if ad > max_res {
                        max_res = ad;
                    }
                }
            }
        }
        for k in 0..(self.n_strands - 2) {
            let lhs = self.apply_word(&[(k, false), (k + 1, false), (k, false)], &probe);
            let rhs = self.apply_word(&[(k + 1, false), (k, false), (k + 1, false)], &probe);
            for i in 0..self.dim {
                let ad = Float::with_val(self.prec, &lhs[i] - &rhs[i]).abs();
                if ad > max_res {
                    max_res = ad;
                }
            }
        }
        max_res
    }
}

pub fn transport_crossing_word(s_strand: usize, t_strand: usize) -> BraidWord {
    assert_ne!(s_strand, t_strand);
    let p_idx = s_strand.min(t_strand);
    let q_idx = s_strand.max(t_strand);
    let mut w = Vec::with_capacity(2 * (q_idx - p_idx) - 1);
    for g_idx in p_idx..(q_idx - 1) {
        w.push((g_idx, true));
    }
    w.push((q_idx - 1, false));
    for g_idx in (p_idx..(q_idx - 1)).rev() {
        w.push((g_idx, false));
    }
    w
}

pub fn legacy_w4_reversed_pair_word(a_idx: usize, b_idx: usize) -> BraidWord {
    let s_strand = 3 * a_idx + 2;
    let target_gen = 3 * b_idx - 1;
    let mut w = Vec::new();
    for g_idx in (s_strand..target_gen).rev() {
        w.push((g_idx, false));
    }
    w.push((target_gen, false));
    for g_idx in s_strand..target_gen {
        w.push((g_idx, true));
    }
    w
}

pub type SparseRows = Vec<Vec<(usize, Float)>>;

pub fn dense_to_srows(mat: &[Float], dim: usize, prec: u32) -> SparseRows {
    let dust = parse_mpfr(prec, "1e-90");
    let mut out = Vec::with_capacity(dim);
    for i in 0..dim {
        let row = &mat[(i * dim)..((i + 1) * dim)];
        let mut entries = Vec::new();
        for (j, val) in row.iter().enumerate() {
            if !val.is_zero() && Float::with_val(prec, val.abs_ref()) > dust {
                entries.push((j, Float::with_val(prec, val)));
            }
        }
        out.push(entries);
    }
    out
}

#[inline]
pub fn matvec_srows_into(srows: &SparseRows, vec: &[Float], out: &mut [Float], scratch: &mut Float) {
    for (i, entries) in srows.iter().enumerate() {
        out[i].assign(0);
        for (j, val) in entries {
            scratch.assign(val * &vec[*j]);
            out[i] += &*scratch;
        }
    }
}

pub fn matvec_srows_colskip(srows: &SparseRows, vec: &[Float], prec: u32) -> Vec<Float> {
    let dim = srows.len();
    let mut out: Vec<Float> = (0..dim).map(|_| Float::with_val(prec, 0)).collect();
    let mut scratch = Float::new(prec);
    for (j, vj) in vec.iter().enumerate() {
        if !vj.is_zero() {
            for (i, val) in &srows[j] {
                scratch.assign(val * vj);
                out[*i] += &scratch;
            }
        }
    }
    out
}

#[inline]
pub fn dot_mpfr_buf(u: &[Float], v: &[Float], acc: &mut Float, scratch: &mut Float) {
    acc.assign(0);
    for (x, y) in u.iter().zip(v.iter()) {
        if !x.is_zero() && !y.is_zero() {
            scratch.assign(x * y);
            *acc += &*scratch;
        }
    }
}

#[inline]
pub fn dot_mpfr(u: &[Float], v: &[Float], prec: u32) -> Float {
    let mut acc = Float::with_val(prec, 0);
    let mut scratch = Float::new(prec);
    dot_mpfr_buf(u, v, &mut acc, &mut scratch);
    acc
}

fn sym_centered_from_word(hoef: &SparseHoefsmitMpfr, word: &[(usize, bool)]) -> Vec<Float> {
    let dim = hoef.dim;
    let prec = hoef.prec;
    let u_mat = hoef.build_dense_from_word(word);
    let mut half_fac_diag = Float::with_val(prec, &u_mat[hoef.fac_idx * dim + hoef.fac_idx]);
    half_fac_diag >>= 1u32;
    let mut out: Vec<Float> = (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    for i in 0..dim {
        for j in i..dim {
            let mut v = Float::with_val(prec, &u_mat[i * dim + j] + &u_mat[j * dim + i]);
            v >>= 2u32; // * 1/4
            if i == j {
                v -= &half_fac_diag;
                out[i * dim + i].assign(&v);
            } else {
                out[i * dim + j].assign(&v);
                out[j * dim + i].assign(&v);
            }
        }
    }
    out
}

fn add_inplace_mat(acc: &mut [Float], mat: &[Float]) {
    for (a, b) in acc.iter_mut().zip(mat.iter()) {
        *a += b;
    }
}

pub fn cg_solve_spd_precomp_mpfr(
    srows: &SparseRows,
    srows_fx: &SparseRowsFx,
    inv_diag: &[Float],
    rhs: &[Float],
    tol: &Float,
    max_iter: usize,
    prec: u32,
) -> (Vec<Float>, Float) {
    let dim = srows.len();
    let mut x: Vec<Float> = (0..dim).map(|_| Float::with_val(prec, 0)).collect();
    let mut r: Vec<Float> = rhs.iter().map(|v| Float::with_val(prec, v)).collect();
    let mut z: Vec<Float> = (0..dim)
        .map(|i| Float::with_val(prec, &inv_diag[i] * &r[i]))
        .collect();
    let mut p: Vec<Float> = z.clone();
    let mut ap: Vec<Float> = (0..dim).map(|_| Float::with_val(prec, 0)).collect();
    let mut scratch = Float::new(prec);
    let mut acc_buf = Float::with_val(prec, 0);
    let tol_sq = Float::with_val(prec, tol * tol);
    let tiny_rz = parse_mpfr(prec, "1e-190");

    dot_mpfr_buf(&r, &r, &mut acc_buf, &mut scratch);
    if acc_buf.is_zero() {
        return (x, Float::with_val(prec, 0));
    }
    dot_mpfr_buf(&r, &z, &mut acc_buf, &mut scratch);
    let mut rz_old = acc_buf.clone();

    let mut p_unit_fx = vec![Fx312::ZERO; dim];
    for it in 0..max_iter {
        if it == 45 {
            // Exact MPFR residual refresh to eliminate any 312-bit fixed-point drift
            matvec_srows_into(srows, &x, &mut ap, &mut scratch);
            for i in 0..dim {
                r[i].assign(&rhs[i] - &ap[i]);
                z[i].assign(&inv_diag[i] * &r[i]);
                p[i].assign(&z[i]);
            }
            dot_mpfr_buf(&r, &z, &mut acc_buf, &mut scratch);
            rz_old.assign(&acc_buf);
        }
        srows_fx_matvec_scaled_mpfr(srows_fx, &p, &mut p_unit_fx, &mut ap, prec);
        dot_mpfr_buf(&p, &ap, &mut acc_buf, &mut scratch);
        if acc_buf <= tiny_rz {
            break;
        }
        let alpha = Float::with_val(prec, &rz_old / &acc_buf);
        let mut r_sq = Float::with_val(prec, 0);
        for i in 0..dim {
            scratch.assign(&alpha * &p[i]);
            x[i] += &scratch;
            scratch.assign(&alpha * &ap[i]);
            r[i] -= &scratch;
            scratch.assign(&r[i] * &r[i]);
            r_sq += &scratch;
        }
        if r_sq < tol_sq {
            break;
        }
        for i in 0..dim {
            z[i].assign(&inv_diag[i] * &r[i]);
        }
        dot_mpfr_buf(&r, &z, &mut acc_buf, &mut scratch);
        let rz_new = acc_buf.clone();
        let beta = Float::with_val(prec, &rz_new / &rz_old);
        for i in 0..dim {
            scratch.assign(&beta * &p[i]);
            p[i].assign(&z[i] + &scratch);
        }
        rz_old = rz_new;
    }
    matvec_srows_into(srows, &x, &mut ap, &mut scratch);
    let mut inf_res = Float::with_val(prec, 0);
    for i in 0..dim {
        let err = Float::with_val(prec, &ap[i] - &rhs[i]).abs();
        if err > inf_res {
            inf_res = err;
        }
    }
    (x, inf_res)
}

pub fn cg_solve_spd_mpfr(
    mat: &[Float],
    dim: usize,
    rhs: &[Float],
    tol: &Float,
    max_iter: usize,
    prec: u32,
) -> (Vec<Float>, Float) {
    let srows = dense_to_srows(mat, dim, prec);
    let srows_fx = srows_to_fx(&srows);
    let inv_diag: Vec<Float> = (0..dim)
        .map(|i| Float::with_val(prec, 1) / &mat[i * dim + i])
        .collect();
    cg_solve_spd_precomp_mpfr(&srows, &srows_fx, &inv_diag, rhs, tol, max_iter, prec)
}

pub fn tridiag_solve_gepp_mpfr(
    dl_in: &[Float],
    d_in: &[Float],
    du_in: &[Float],
    rhs_in: &[Float],
    prec: u32,
) -> Vec<Float> {
    let k = d_in.len();
    let tiny = parse_mpfr(prec, "1e-150");
    let dl: Vec<Float> = dl_in.iter().map(|v| Float::with_val(prec, v)).collect();
    let mut d: Vec<Float> = d_in.iter().map(|v| Float::with_val(prec, v)).collect();
    let mut du: Vec<Float> = du_in.iter().map(|v| Float::with_val(prec, v)).collect();
    let mut du2: Vec<Float> = (0..k.saturating_sub(2))
        .map(|_| Float::with_val(prec, 0))
        .collect();
    let mut rhs: Vec<Float> = rhs_in.iter().map(|v| Float::with_val(prec, v)).collect();

    for i in 0..k.saturating_sub(1) {
        let abs_d = Float::with_val(prec, d[i].abs_ref());
        let abs_dl = Float::with_val(prec, dl[i].abs_ref());
        if abs_d >= abs_dl {
            let piv = if d[i].is_zero() {
                tiny.clone()
            } else {
                d[i].clone()
            };
            d[i].assign(&piv);
            let fact = Float::with_val(prec, &dl[i] / &piv);
            let sub_d = Float::with_val(prec, &fact * &du[i]);
            d[i + 1] -= &sub_d;
            let sub_r = Float::with_val(prec, &fact * &rhs[i]);
            rhs[i + 1] -= &sub_r;
        } else {
            let piv = dl[i].clone();
            let fact = Float::with_val(prec, &d[i] / &piv);
            d[i].assign(&piv);
            let temp = d[i + 1].clone();
            let sub_du = Float::with_val(prec, &fact * &temp);
            d[i + 1].assign(&du[i] - &sub_du);
            du[i].assign(&temp);
            if i + 1 < k - 1 {
                du2[i].assign(&du[i + 1]);
                let next_du = -Float::with_val(prec, &fact * &du[i + 1]);
                du[i + 1].assign(next_du);
            }
            let r_tmp = rhs[i].clone();
            let r_next = rhs[i + 1].clone();
            rhs[i].assign(&r_next);
            let sub_r = Float::with_val(prec, &fact * &r_next);
            rhs[i + 1].assign(&r_tmp - &sub_r);
        }
    }
    if d[k - 1].is_zero() {
        d[k - 1].assign(&tiny);
    }
    let mut x: Vec<Float> = (0..k).map(|_| Float::with_val(prec, 0)).collect();
    x[k - 1].assign(&rhs[k - 1] / &d[k - 1]);
    if k >= 2 {
        let num = Float::with_val(prec, &rhs[k - 2] - Float::with_val(prec, &du[k - 2] * &x[k - 1]));
        x[k - 2].assign(&num / &d[k - 2]);
    }
    if k >= 3 {
        for i in (0..=(k - 3)).rev() {
            let t1 = Float::with_val(prec, &du[i] * &x[i + 1]);
            let t2 = Float::with_val(prec, &du2[i] * &x[i + 2]);
            let num = Float::with_val(prec, &rhs[i] - &t1) - &t2;
            x[i].assign(&num / &d[i]);
        }
    }
    x
}

pub fn tridiag_lowest_eigenpair_sturm_mpfr(
    alphas: &[Float],
    betas: &[Float],
    prec: u32,
) -> (Float, Vec<Float>) {
    let k_dim = alphas.len();
    let one = Float::with_val(prec, 1);
    if k_dim == 1 {
        return (alphas[0].clone(), vec![one]);
    }
    let zero = Float::with_val(prec, 0);
    let tiny_piv = parse_mpfr(prec, "1e-150");
    let b_sq: Vec<Float> = betas.iter().map(|b| Float::with_val(prec, b * b)).collect();

    let mut lo = Float::with_val(prec, &alphas[0]);
    for i in 0..k_dim {
        let mut g = Float::with_val(prec, &alphas[i]);
        if i > 0 {
            g -= Float::with_val(prec, betas[i - 1].abs_ref());
        }
        if i < k_dim - 1 {
            g -= Float::with_val(prec, betas[i].abs_ref());
        }
        if i == 0 || g < lo {
            lo = g;
        }
    }
    lo -= &one;
    let mut min_alpha = alphas[0].clone();
    for a in &alphas[1..] {
        if *a < min_alpha {
            min_alpha.assign(a);
        }
    }
    let mut hi = min_alpha + parse_mpfr(prec, "1e-80");

    let count_lt = |mu: &Float| -> usize {
        let mut cnt = 0usize;
        let mut d_val = Float::with_val(prec, &alphas[0] - mu);
        if d_val <= zero {
            cnt += 1;
            if d_val == zero {
                d_val.assign(-&tiny_piv);
            }
        }
        for i in 1..k_dim {
            let ratio = Float::with_val(prec, &b_sq[i - 1] / &d_val);
            d_val.assign(&alphas[i] - mu);
            d_val -= &ratio;
            if d_val <= zero {
                cnt += 1;
                if d_val == zero {
                    d_val.assign(-&tiny_piv);
                }
            }
        }
        cnt
    };

    for _ in 0..320 {
        let mut mid = Float::with_val(prec, &lo + &hi);
        mid >>= 1u32;
        if count_lt(&mid) >= 1 {
            hi = mid;
        } else {
            lo = mid;
        }
    }
    let mut lam_min = Float::with_val(prec, &lo + &hi);
    lam_min >>= 1u32;

    let shift = Float::with_val(prec, &lam_min - parse_mpfr(prec, "1e-90"));
    let d_shifted: Vec<Float> = alphas
        .iter()
        .map(|a| Float::with_val(prec, a - &shift))
        .collect();
    let mut u_vec: Vec<Float> = (0..k_dim)
        .map(|i| Float::with_val(prec, 1) / Float::with_val(prec, (i + 1) as u32))
        .collect();
    let nrm0 = dot_mpfr(&u_vec, &u_vec, prec).sqrt();
    for x in &mut u_vec {
        *x /= &nrm0;
    }
    for _ in 0..3 {
        u_vec = tridiag_solve_gepp_mpfr(betas, &d_shifted, betas, &u_vec, prec);
        let nrm = dot_mpfr(&u_vec, &u_vec, prec).sqrt();
        for x in &mut u_vec {
            *x /= &nrm;
        }
    }

    let mut rq = Float::with_val(
        prec,
        &u_vec[0]
            * Float::with_val(
                prec,
                Float::with_val(prec, &alphas[0] * &u_vec[0])
                    + Float::with_val(prec, &betas[0] * &u_vec[1]),
            ),
    );
    for i in 1..(k_dim - 1) {
        let s1 = Float::with_val(prec, &betas[i - 1] * &u_vec[i - 1]);
        let s2 = Float::with_val(prec, &alphas[i] * &u_vec[i]);
        let s3 = Float::with_val(prec, &betas[i] * &u_vec[i + 1]);
        let tot = Float::with_val(prec, s1 + s2) + s3;
        rq += Float::with_val(prec, &u_vec[i] * tot);
    }
    let sl = Float::with_val(
        prec,
        Float::with_val(prec, &betas[k_dim - 2] * &u_vec[k_dim - 2])
            + Float::with_val(prec, &alphas[k_dim - 1] * &u_vec[k_dim - 1]),
    );
    rq += Float::with_val(prec, &u_vec[k_dim - 1] * sl);
    (rq, u_vec)
}

/// Exact cyclic Jacobi eigensolver for small symmetric matrices (`dim <= 10`).
pub fn jacobi_eigsy_mpfr(mat: &[Float], dim: usize, prec: u32) -> (Float, Vec<Float>, Float) {
    let mut a: Vec<Float> = mat.iter().map(|v| Float::with_val(prec, v)).collect();
    let mut v: Vec<Float> = (0..(dim * dim))
        .map(|idx| Float::with_val(prec, if idx / dim == idx % dim { 1 } else { 0 }))
        .collect();
    let eps = parse_mpfr(prec, "1e-96");

    for _sweep in 0..35 {
        let mut max_off = Float::with_val(prec, 0);
        for p in 0..dim {
            for q in (p + 1)..dim {
                let apq_abs = Float::with_val(prec, a[p * dim + q].abs_ref());
                if apq_abs > max_off {
                    max_off = apq_abs;
                }
            }
        }
        if max_off <= eps {
            break;
        }
        for p in 0..dim {
            for q in (p + 1)..dim {
                let apq = a[p * dim + q].clone();
                if Float::with_val(prec, apq.abs_ref()) <= eps {
                    continue;
                }
                let app = a[p * dim + p].clone();
                let aqq = a[q * dim + q].clone();
                let diff = Float::with_val(prec, &aqq - &app);
                let two_apq = Float::with_val(prec, &apq << 1u32);
                let t = if diff.is_zero() {
                    Float::with_val(prec, if apq >= 0 { 1 } else { -1 })
                } else {
                    let tau = Float::with_val(prec, &diff / &two_apq);
                    let root = Float::with_val(prec, Float::with_val(prec, 1) + Float::with_val(prec, &tau * &tau)).sqrt();
                    let denom = if tau >= 0 {
                        Float::with_val(prec, &tau + &root)
                    } else {
                        Float::with_val(prec, &tau - &root)
                    };
                    Float::with_val(prec, 1) / denom
                };
                let c = Float::with_val(prec, 1)
                    / Float::with_val(prec, Float::with_val(prec, 1) + Float::with_val(prec, &t * &t)).sqrt();
                let s = Float::with_val(prec, &t * &c);

                a[p * dim + p].assign(&app - Float::with_val(prec, &t * &apq));
                a[q * dim + q].assign(&aqq + Float::with_val(prec, &t * &apq));
                a[p * dim + q].assign(0);
                a[q * dim + p].assign(0);

                for r in 0..dim {
                    if r != p && r != q {
                        let arp = a[r * dim + p].clone();
                        let arq = a[r * dim + q].clone();
                        let new_rp = Float::with_val(prec, &c * &arp) - Float::with_val(prec, &s * &arq);
                        let new_rq = Float::with_val(prec, &s * &arp) + Float::with_val(prec, &c * &arq);
                        a[r * dim + p].assign(&new_rp);
                        a[p * dim + r].assign(&new_rp);
                        a[r * dim + q].assign(&new_rq);
                        a[q * dim + r].assign(&new_rq);
                    }
                    let vrp = v[r * dim + p].clone();
                    let vrq = v[r * dim + q].clone();
                    v[r * dim + p].assign(
                        Float::with_val(prec, &c * &vrp) - Float::with_val(prec, &s * &vrq),
                    );
                    v[r * dim + q].assign(
                        Float::with_val(prec, &s * &vrp) + Float::with_val(prec, &c * &vrq),
                    );
                }
            }
        }
    }

    let mut min_idx = 0usize;
    for j in 1..dim {
        if a[j * dim + j] < a[min_idx * dim + min_idx] {
            min_idx = j;
        }
    }
    let lam = a[min_idx * dim + min_idx].clone();
    let vec: Vec<Float> = (0..dim).map(|i| v[i * dim + min_idx].clone()).collect();
    let srows = dense_to_srows(mat, dim, prec);
    let mut mv: Vec<Float> = (0..dim).map(|_| Float::with_val(prec, 0)).collect();
    let mut scratch = Float::new(prec);
    matvec_srows_into(&srows, &vec, &mut mv, &mut scratch);
    let mut res = Float::with_val(prec, 0);
    for i in 0..dim {
        let err = Float::with_val(prec, &mv[i] - Float::with_val(prec, &lam * &vec[i])).abs();
        if err > res {
            res = err;
        }
    }
    (lam, vec, res)
}

/// Quadratically-convergent Feshbach–Brillouin–Wigner Newton–PCG eigensolver
/// around `start_idx` (`x[start_idx] = 1`), using Jacobi diagonal preconditioning
/// on the `n - 1` hidden subspace `H_hid - lam * I`. Self-certifies full-space
/// $L_\infty$ residual `< 1e-80`; returns `None` if `H_hid - lam * I` is not
/// safely positive definite so caller falls back seamlessly to Lanczos.
fn try_feshbach_newton_pcg_mpfr<M>(
    n: usize,
    matvec_fn: &M,
    dense_fx: &DenseMatFx,
    diag: &[Float],
    start_idx: usize,
    warm_v0: Option<&[Float]>,
    prec: u32,
) -> Option<(Float, Vec<Float>, Float)>
where
    M: Fn(&[Float], &mut [Float], &mut Float),
{
    let min_gap = parse_mpfr(prec, "0.02");
    let min_fac = parse_mpfr(prec, "0.05");
    let tol_res = parse_mpfr(prec, "1e-81");
    let mut scratch = Float::new(prec);
    let mut acc_buf = Float::with_val(prec, 0);

    let mut x: Vec<Float> = (0..n).map(|_| Float::with_val(prec, 0)).collect();
    let mut ax: Vec<Float> = (0..n).map(|_| Float::with_val(prec, 0)).collect();

    let used_warm = if let Some(wv) = warm_v0 {
        let vf_abs = Float::with_val(prec, wv[start_idx].abs_ref());
        if vf_abs > min_fac {
            let inv_vf = Float::with_val(prec, 1) / &wv[start_idx];
            for i in 0..n {
                if i == start_idx {
                    x[i].assign(1);
                } else {
                    x[i].assign(&wv[i] * &inv_vf);
                }
            }
            true
        } else {
            false
        }
    } else {
        false
    };

    if !used_warm {
        x[start_idx].assign(1);
        matvec_fn(&x, &mut ax, &mut scratch); // ax = column `start_idx` of H
        let d0 = ax[start_idx].clone();
        for i in 0..n {
            if i != start_idx {
                let denom = Float::with_val(prec, &diag[i] - &d0);
                if denom <= min_gap {
                    return None;
                }
                // b_i = -H_{i, start_idx} = -ax[i]
                x[i].assign(-Float::with_val(prec, &ax[i] / &denom));
            }
        }
    }

    matvec_fn(&x, &mut ax, &mut scratch);
    dot_mpfr_buf(&x, &x, &mut acc_buf, &mut scratch);
    let mut xx = acc_buf.clone();
    dot_mpfr_buf(&x, &ax, &mut acc_buf, &mut scratch);
    let mut lam = Float::with_val(prec, &acc_buf / &xx);

    let mut r: Vec<Float> = (0..n).map(|_| Float::with_val(prec, 0)).collect();
    let mut r_u = vec![Fx208::ZERO; n];
    let mut z_u = vec![Fx208::ZERO; n];
    let mut p_u = vec![Fx208::ZERO; n];
    let mut du_u = vec![Fx208::ZERO; n];
    let mut ap_u = vec![Fx208::ZERO; n];
    let mut m_inv_u = vec![Fx208::ZERO; n];

    let dec = parse_mpfr(prec, "0.01");
    let tenth = parse_mpfr(prec, "0.1");
    let fx208_rel_floor = parse_mpfr(prec, "1e-25");
    let tiny_u = parse_mpfr(prec, "1e-56");

    for _newton_it in 0..24 {
        let norm_x = Float::with_val(prec, xx.sqrt_ref());
        let mut full_inf = Float::with_val(prec, 0);
        let mut hid_sq = Float::with_val(prec, 0);
        for i in 0..n {
            scratch.assign(&lam * &x[i]);
            let ri = Float::with_val(prec, &scratch - &ax[i]);
            let ri_abs = Float::with_val(prec, ri.abs_ref());
            if ri_abs > full_inf {
                full_inf = ri_abs;
            }
            if i == start_idx {
                r[i].assign(0);
            } else {
                scratch.assign(&ri * &ri);
                hid_sq += &scratch;
                r[i] = ri;
            }
        }
        full_inf /= &norm_x;
        if full_inf < tol_res {
            let mut psi = Vec::with_capacity(n);
            for xi in &x {
                psi.push(Float::with_val(prec, xi / &norm_x));
            }
            return Some((lam, psi, full_inf));
        }

        let hid_norm = Float::with_val(prec, hid_sq.sqrt_ref());
        if hid_norm.is_zero() {
            return None;
        }
        let inv_hid = Float::with_val(prec, 1) / &hid_norm;
        let lam_u = Fx208::try_from_mpfr(&lam)?;

        du_u.fill(Fx208::ZERO);
        for i in 0..n {
            if i == start_idx {
                r_u[i] = Fx208::ZERO;
                m_inv_u[i] = Fx208::ZERO;
                z_u[i] = Fx208::ZERO;
                p_u[i] = Fx208::ZERO;
            } else {
                let d_gap = Float::with_val(prec, &diag[i] - &lam);
                if d_gap <= min_gap {
                    return None;
                }
                let inv_g = Float::with_val(prec, 1) / &d_gap;
                scratch.assign(&r[i] * &inv_hid);
                r_u[i] = Fx208::try_from_mpfr(&scratch)?;
                m_inv_u[i] = Fx208::try_from_mpfr(&inv_g)?;
                z_u[i] = m_inv_u[i].mul(r_u[i]);
                p_u[i] = z_u[i];
            }
        }

        // Relative tolerance for RHS-unit-normalized inner PCG (`||r_u||_2 == 1`):
        // quadratic step `0.01 * hid_norm`, capped above by `0.1`, floored at `1e-25`
        // (`37` orders of magnitude above `2^-208 = 2.4e-63`) and at target residual.
        let quad_rel = Float::with_val(prec, &hid_norm * &dec);
        let mut rel_tol = if quad_rel < tenth { quad_rel } else { tenth.clone() };
        let goal_rel = Float::with_val(
            prec,
            Float::with_val(prec, Float::with_val(prec, &tol_res * &dec) * &norm_x) / &hid_norm,
        );
        if rel_tol < goal_rel {
            rel_tol = goal_rel;
        }
        if rel_tol < fx208_rel_floor {
            rel_tol = fx208_rel_floor.clone();
        }
        let rel_tol_sq = Float::with_val(prec, &rel_tol * &rel_tol);

        let mut rz_old_mp = Fx208::dot_dense(&r_u, &z_u).to_mpfr(prec);
        let mut ru_sq_mp = Float::with_val(prec, 1);

        for _cg_it in 0..160 {
            if ru_sq_mp <= rel_tol_sq || rz_old_mp <= tiny_u {
                break;
            }
            p_u[start_idx] = Fx208::ZERO;
            dense_fx.pcg208.matvec(&p_u, &mut ap_u);
            ap_u[start_idx] = Fx208::ZERO;
            for i in 0..n {
                if i != start_idx {
                    ap_u[i] = ap_u[i].sub(lam_u.mul(p_u[i]));
                }
            }
            let pap_mp = Fx208::dot_dense(&p_u, &ap_u).to_mpfr(prec);
            if pap_mp <= tiny_u {
                return None; // non-SPD on hidden subspace
            }
            let alpha_mp = Float::with_val(prec, &rz_old_mp / &pap_mp);
            let Some(alpha_u) = Fx208::try_from_mpfr(&alpha_mp) else {
                break;
            };
            for i in 0..n {
                if i != start_idx {
                    du_u[i] = du_u[i].add(alpha_u.mul(p_u[i]));
                    r_u[i] = r_u[i].sub(alpha_u.mul(ap_u[i]));
                }
            }
            ru_sq_mp = Fx208::dot_dense(&r_u, &r_u).to_mpfr(prec);
            if ru_sq_mp <= rel_tol_sq {
                break;
            }
            for i in 0..n {
                if i != start_idx {
                    z_u[i] = m_inv_u[i].mul(r_u[i]);
                }
            }
            let rz_new_mp = Fx208::dot_dense(&r_u, &z_u).to_mpfr(prec);
            if rz_new_mp <= tiny_u {
                break;
            }
            let beta_mp = Float::with_val(prec, &rz_new_mp / &rz_old_mp);
            let Some(beta_u) = Fx208::try_from_mpfr(&beta_mp) else {
                break;
            };
            for i in 0..n {
                if i != start_idx {
                    p_u[i] = z_u[i].add(beta_u.mul(p_u[i]));
                }
            }
            rz_old_mp = rz_new_mp;
        }

        for i in 0..n {
            if i != start_idx && !du_u[i].is_zero() {
                let du_mp = du_u[i].to_mpfr(prec);
                scratch.assign(&hid_norm * &du_mp);
                x[i] += &scratch;
            }
        }
        matvec_fn(&x, &mut ax, &mut scratch);
        dot_mpfr_buf(&x, &x, &mut acc_buf, &mut scratch);
        xx.assign(&acc_buf);
        dot_mpfr_buf(&x, &ax, &mut acc_buf, &mut scratch);
        lam.assign(&acc_buf / &xx);
    }
    None
}

/// Lowest eigenpair of a symmetric operator `matvec_fn` of dimension `n`,
/// using Feshbach Newton–PCG when `diag_opt` is provided and `!force_perturbed`,
/// with automatic certified fallback to Lanczos.
pub fn lowest_eigenpair_op_mpfr<M>(
    n: usize,
    matvec_fn: &M,
    dense_fx: &DenseMatFx,
    small_dense_opt: Option<&[Float]>,
    diag_opt: Option<&[Float]>,
    start_idx: usize,
    perturbed_start: bool,
    force_perturbed: bool,
    warm_v0: Option<&[Float]>,
    prec: u32,
) -> (Float, Vec<Float>, Float)
where
    M: Fn(&[Float], &mut [Float], &mut Float),
{
    if n <= 10 {
        if let Some(dmat) = small_dense_opt {
            return jacobi_eigsy_mpfr(dmat, n, prec);
        }
    }

    if !force_perturbed {
        if let Some(diag) = diag_opt {
            if let Some(res) = try_feshbach_newton_pcg_mpfr(
                n,
                matvec_fn,
                dense_fx,
                diag,
                start_idx,
                warm_v0,
                prec,
            ) {
                return res;
            }
        }
    }

    if let Some(w_init) = warm_v0 {
        let (lam_w, vec_w, res_w) =
            run_lanczos_core(n, matvec_fn, dense_fx, start_idx, false, false, Some(w_init), prec);
        let min_fac = parse_mpfr(prec, "0.05");
        let tol_cert = parse_mpfr(prec, "1e-80");
        if res_w < tol_cert && Float::with_val(prec, vec_w[start_idx].abs_ref()) > min_fac {
            return (lam_w, vec_w, res_w);
        }
    }
    run_lanczos_core(
        n,
        matvec_fn,
        dense_fx,
        start_idx,
        perturbed_start,
        force_perturbed,
        None,
        prec,
    )
}

fn run_lanczos_core<M>(
    n: usize,
    matvec_fn: &M,
    dense_fx: &DenseMatFx,
    start_idx: usize,
    perturbed_start: bool,
    force_perturbed: bool,
    custom_v0: Option<&[Float]>,
    prec: u32,
) -> (Float, Vec<Float>, Float)
where
    M: Fn(&[Float], &mut [Float], &mut Float),
{
    let mut v0: Vec<Float> = if let Some(cv) = custom_v0 {
        cv.iter().map(|x| Float::with_val(prec, x)).collect()
    } else {
        let use_pert = force_perturbed || (perturbed_start && n <= 60);
        if use_pert {
            let mut v: Vec<Float> = (0..n)
                .map(|i| Float::with_val(prec, 1) / Float::with_val(prec, (1000 * (i + 3)) as u32))
                .collect();
            v[start_idx].assign(1);
            v
        } else {
            let mut v: Vec<Float> = (0..n).map(|_| Float::with_val(prec, 0)).collect();
            v[start_idx].assign(1);
            v
        }
    };
    let nrm0 = dot_mpfr(&v0, &v0, prec).sqrt();
    for x in &mut v0 {
        *x /= &nrm0;
    }

    let m_steps = 220usize.min(n);
    let v0_fx: Vec<Fx312> = v0.iter().map(Fx312::from_mpfr).collect();
    let mut basis_fx: Vec<Vec<Fx312>> = Vec::with_capacity(m_steps);
    basis_fx.push(v0_fx);
    let mut alphas: Vec<Float> = Vec::with_capacity(m_steps);
    let mut betas: Vec<Float> = Vec::with_capacity(m_steps);
    let mut w_fx = vec![Fx312::ZERO; n];
    let tol_beta = parse_mpfr(prec, "1e-82");
    let tol_res = parse_mpfr(prec, "1e-80");
    let check_steps: [usize; 12] = [3, 6, 12, 20, 32, 48, 75, 110, 150, 185, 205, m_steps];

    let extract_ritz = |alphas_s: &[Float], betas_s: &[Float], basis_s: &[Vec<Fx312>]| -> (Float, Vec<Float>, Float) {
        let k_dim = alphas_s.len();
        let (_, t_vec) = tridiag_lowest_eigenpair_sturm_mpfr(alphas_s, &betas_s[..k_dim - 1], prec);
        let t_fx: Vec<Fx312> = t_vec.iter().map(Fx312::from_mpfr).collect();
        let mut vec_fx = vec![Fx312::ZERO; n];
        for s_idx in 0..k_dim {
            let cf = t_fx[s_idx];
            if !cf.is_zero() {
                let bs = &basis_s[s_idx];
                for i in 0..n {
                    vec_fx[i] = vec_fx[i].add(cf.mul(bs[i]));
                }
            }
        }
        let mut vec_cur: Vec<Float> = vec_fx.iter().map(|v| v.to_mpfr(prec)).collect();
        let vn = dot_mpfr(&vec_cur, &vec_cur, prec).sqrt();
        for x in &mut vec_cur {
            *x /= &vn;
        }
        let mut mv: Vec<Float> = (0..n).map(|_| Float::with_val(prec, 0)).collect();
        let mut sc = Float::new(prec);
        matvec_fn(&vec_cur, &mut mv, &mut sc);
        let lam_cur = dot_mpfr(&vec_cur, &mv, prec);
        let mut res_cur = Float::with_val(prec, 0);
        for i in 0..n {
            sc.assign(&lam_cur * &vec_cur[i]);
            let err = Float::with_val(prec, &mv[i] - &sc).abs();
            if err > res_cur {
                res_cur = err;
            }
        }
        (lam_cur, vec_cur, res_cur)
    };

    for step in 0..m_steps {
        dense_fx.matvec(&basis_fx[step], &mut w_fx);
        if step > 0 {
            let b_prev_fx = Fx312::from_mpfr(&betas[step - 1]);
            let prev = &basis_fx[step - 1];
            for i in 0..n {
                w_fx[i] = w_fx[i].sub(b_prev_fx.mul(prev[i]));
            }
        }
        let a_step_fx = Fx312::dot_dense(&basis_fx[step], &w_fx);
        for i in 0..n {
            w_fx[i] = w_fx[i].sub(a_step_fx.mul(basis_fx[step][i]));
        }
        alphas.push(a_step_fx.to_mpfr(prec));

        for _ in 0..2 {
            for qv in &basis_fx {
                let proj = Fx312::dot_dense(qv, &w_fx);
                if !proj.is_zero() {
                    for i in 0..n {
                        w_fx[i] = w_fx[i].sub(proj.mul(qv[i]));
                    }
                }
            }
        }

        let mut w_mp: Vec<Float> = w_fx.iter().map(|v| v.to_mpfr(prec)).collect();
        let b_next = dot_mpfr(&w_mp, &w_mp, prec).sqrt();
        if b_next < tol_beta {
            return extract_ritz(&alphas, &betas, &basis_fx);
        }
        if check_steps.contains(&(step + 1)) {
            if custom_v0.is_some() || step + 1 >= 20 || step + 1 == m_steps {
                let (lam_c, vec_c, res_c) = extract_ritz(&alphas, &betas, &basis_fx);
                if res_c < tol_res || step + 1 == m_steps {
                    return (lam_c, vec_c, res_c);
                }
            }
        }
        if step + 1 < m_steps {
            let inv_b = Float::with_val(prec, 1) / &b_next;
            for x in &mut w_mp {
                *x *= &inv_b;
            }
            let next_q: Vec<Fx312> = w_mp.iter().map(Fx312::from_mpfr).collect();
            betas.push(b_next);
            basis_fx.push(next_q);
        }
    }
    extract_ritz(&alphas, &betas, &basis_fx)
}

#[inline]
fn build_small_pencil_dense(
    h0_mat: &[Float],
    v_mat: &[Float],
    w_val: &Float,
    dim: usize,
    prec: u32,
) -> Vec<Float> {
    (0..(dim * dim))
        .map(|idx| Float::with_val(prec, &h0_mat[idx] + Float::with_val(prec, w_val * &v_mat[idx])))
        .collect()
}

#[inline]
fn pencil_srows_matvec_into(
    h0_srows: &SparseRows,
    v_srows: &SparseRows,
    w_val: &Float,
    vec: &[Float],
    out: &mut [Float],
    scratch: &mut Float,
) {
    let mut row_v = Float::with_val(out[0].prec(), 0);
    for i in 0..h0_srows.len() {
        out[i].assign(0);
        for &(j, ref val) in &h0_srows[i] {
            scratch.assign(val * &vec[j]);
            out[i] += &*scratch;
        }
        row_v.assign(0);
        for &(j, ref val) in &v_srows[i] {
            scratch.assign(val * &vec[j]);
            row_v += &*scratch;
        }
        scratch.assign(w_val * &row_v);
        out[i] += &*scratch;
    }
}

#[inline]
fn srows_fx_matvec_scaled_mpfr(
    srows_fx: &SparseRowsFx,
    p: &[Float],
    p_unit_fx: &mut [Fx312],
    out: &mut [Float],
    prec: u32,
) {
    let p_norm = dot_mpfr(p, p, prec).sqrt();
    if p_norm.is_zero() {
        for o in out.iter_mut() {
            o.assign(0);
        }
        return;
    }
    let inv_nrm = Float::with_val(prec, 1) / &p_norm;
    let mut sc = Float::new(prec);
    for (i, pi) in p.iter().enumerate() {
        if pi.is_zero() {
            p_unit_fx[i] = Fx312::ZERO;
        } else {
            sc.assign(pi * &inv_nrm);
            p_unit_fx[i] = Fx312::from_mpfr(&sc);
        }
    }
    for (i, row) in srows_fx.iter().enumerate() {
        let val = Fx312::dot_sparse(row, p_unit_fx);
        if val.is_zero() {
            out[i].assign(0);
        } else {
            let ym = val.to_mpfr(prec);
            out[i].assign(&ym * &p_norm);
        }
    }
}

pub fn safeguarded_root_1d_mpfr<F>(
    mut f_eval: F,
    lo_init: &Float,
    hi_init: &Float,
    tol_x: &Float,
    tol_f: &Float,
    max_iter: usize,
    prec: u32,
) -> (Float, Float)
where
    F: FnMut(&Float) -> Float,
{
    let mut a = Float::with_val(prec, lo_init);
    let mut b = Float::with_val(prec, hi_init);
    let mut fa = f_eval(&a);
    let mut fb = f_eval(&b);
    let zero = Float::with_val(prec, 0);

    if Float::with_val(prec, fa.abs_ref()) <= *tol_f {
        return (a, fa);
    }
    if Float::with_val(prec, fb.abs_ref()) <= *tol_f {
        return (b, fb);
    }
    assert!(
        fa < zero && zero < fb,
        "safeguarded_root_1d_mpfr requires fn(lo) < 0 < fn(hi)"
    );

    if Float::with_val(prec, fa.abs_ref()) < Float::with_val(prec, fb.abs_ref()) {
        std::mem::swap(&mut a, &mut b);
        std::mem::swap(&mut fa, &mut fb);
    }

    let mut c = a.clone();
    let mut fc = fa.clone();
    let mut prev_step = Float::with_val(prec, &b - &a).abs();

    for _ in 0..max_iter {
        let width = Float::with_val(prec, &a - &b).abs();
        if Float::with_val(prec, fb.abs_ref()) <= *tol_f || width <= *tol_x {
            return (b, fb);
        }

        let mut mid = Float::with_val(prec, &a + &b);
        mid >>= 1u32;
        let denom = Float::with_val(prec, &fb - &fc);
        let mut x_next = mid.clone();
        if !denom.is_zero() {
            let num = Float::with_val(prec, &fb * Float::with_val(prec, &b - &c));
            let cand = Float::with_val(prec, &b - Float::with_val(prec, num / denom));
            let (lo_ab, hi_ab) = if a < b { (&a, &b) } else { (&b, &a) };
            let mut half_prev = prev_step.clone();
            half_prev >>= 1u32;
            if *lo_ab < cand
                && cand < *hi_ab
                && Float::with_val(prec, &cand - &b).abs() <= half_prev
            {
                x_next = cand;
            }
        }

        let step_taken = Float::with_val(prec, &x_next - &b).abs();
        if step_taken < *tol_x {
            let mut half_tol = Float::with_val(prec, tol_x);
            half_tol >>= 1u32;
            x_next = if a > b {
                Float::with_val(prec, &b + &half_tol)
            } else {
                Float::with_val(prec, &b - &half_tol)
            };
            if !((a < x_next && x_next < b) || (b < x_next && x_next < a)) {
                x_next = mid.clone();
            }
        }

        let f_next = f_eval(&x_next);
        prev_step = if x_next != mid {
            Float::with_val(prec, &b - &c).abs()
        } else {
            width
        };
        c.assign(&b);
        fc.assign(&fb);

        if (f_next > zero && fb < zero) || (f_next < zero && fb > zero) {
            a.assign(&b);
            fa.assign(&fb);
        }
        b = x_next;
        fb = f_next;

        if Float::with_val(prec, fa.abs_ref()) < Float::with_val(prec, fb.abs_ref()) {
            std::mem::swap(&mut a, &mut b);
            std::mem::swap(&mut fa, &mut fb);
        }
    }
    (b, fb)
}

fn apply_left_srows_fx_mat(srows: &SparseRowsFx, mat: &[Fx312], dim: usize) -> Vec<Fx312> {
    let mut out = vec![Fx312::ZERO; dim * dim];
    let mut acc = [0i128; 9];
    for (i, entries) in srows.iter().enumerate() {
        let out_row = &mut out[(i * dim)..((i + 1) * dim)];
        if entries.len() == 1 {
            let (idx0, w0) = entries[0];
            if !w0.is_zero() {
                let src_row = &mat[(idx0 * dim)..((idx0 + 1) * dim)];
                for j in 0..dim {
                    let s = src_row[j];
                    if !s.is_zero() {
                        out_row[j] = w0.mul(s);
                    }
                }
            }
        } else if entries.len() > 1 {
            for j in 0..dim {
                acc.fill(0);
                let mut any = false;
                for &(idx_k, wk) in entries {
                    let s = mat[idx_k * dim + j];
                    if !wk.is_zero() && !s.is_zero() {
                        Fx312::mac_into(&mut acc, wk.0, s.0);
                        any = true;
                    }
                }
                if any {
                    out_row[j] = Fx312::finish_acc(&mut acc);
                }
            }
        }
    }
    out
}

fn build_gap1b_operators(
    hoef: &SparseHoefsmitMpfr,
) -> (Vec<Float>, HashMap<String, Vec<Float>>, HashMap<String, Float>) {
    let a_nuc = hoef.a_nuc;
    let dim = hoef.dim;
    let prec = hoef.prec;
    let q = &hoef.q;
    let h = &hoef.h;
    let one = Float::with_val(prec, 1);
    let q_m6 = Float::with_val(prec, q.pow(-6));
    let delta8 = Float::with_val(prec, Float::with_val(prec, &one - &q_m6) / h);
    let delta10 = Float::with_val(
        prec,
        Float::with_val(prec, Float::with_val(prec, q.pow(6)) - &q_m6) / h,
    );
    let q_m6_fx = Fx312::from_mpfr(&q_m6);
    let inv_h_fx = Fx312::from_mpfr(&Float::with_val(prec, &one / h));
    let inv_d10_fx = Fx312::from_mpfr(&Float::with_val(prec, &one / &delta10));
    let inv_d8_fx = Fx312::from_mpfr(&Float::with_val(prec, &one / &delta8));

    let ft_words: Vec<BraidWord> = (0..a_nuc)
        .map(|k| {
            let g0 = 3 * k;
            let g1 = 3 * k + 1;
            vec![
                (g0, false),
                (g1, false),
                (g0, false),
                (g0, false),
                (g1, false),
                (g0, false),
            ]
        })
        .collect();

    let apply_gk_fx = |k: usize, vec: &[Fx312]| -> Vec<Fx312> {
        let ft_v = hoef.apply_sym_word_fx(&ft_words[k], vec);
        (0..dim)
            .map(|i| ft_v[i].sub(q_m6_fx.mul(vec[i])).mul(inv_h_fx))
            .collect()
    };

    let apply_proj_singlet_fx = |k: usize, vec: &[Fx312]| -> Vec<Fx312> {
        let gk_v = apply_gk_fx(k, vec);
        let u: Vec<Fx312> = (0..dim)
            .map(|i| vec[i].sub(gk_v[i].mul(inv_d10_fx)))
            .collect();
        let gk_u = apply_gk_fx(k, &u);
        (0..dim)
            .map(|i| u[i].sub(gk_u[i].mul(inv_d8_fx)))
            .collect()
    };

    let sparse_cutoff = parse_mpfr(prec, "1e-76");
    let mut proj_sing_rows: Vec<SparseRows> = Vec::with_capacity(a_nuc);
    let mut proj_exc_rows: Vec<SparseRows> = Vec::with_capacity(a_nuc);
    let mut proj_sing_fx: Vec<SparseRowsFx> = Vec::with_capacity(a_nuc);
    let mut proj_exc_fx: Vec<SparseRowsFx> = Vec::with_capacity(a_nuc);
    for k in 0..a_nuc {
        let s_mat = hoef.build_dense_from_fx_op(|v| apply_proj_singlet_fx(k, v));
        let mut s_rows = Vec::with_capacity(dim);
        let mut e_rows = Vec::with_capacity(dim);
        for i in 0..dim {
            let mut sr = Vec::new();
            let mut er = Vec::new();
            for j in 0..dim {
                let sij = &s_mat[i * dim + j];
                if Float::with_val(prec, sij.abs_ref()) > sparse_cutoff {
                    sr.push((j, sij.clone()));
                }
                let diag_ij = if i == j { &one } else { &Float::with_val(prec, 0) };
                let ev = Float::with_val(prec, diag_ij - sij);
                if Float::with_val(prec, ev.abs_ref()) > sparse_cutoff {
                    er.push((j, ev));
                }
            }
            s_rows.push(sr);
            e_rows.push(er);
        }
        proj_sing_fx.push(srows_to_fx(&s_rows));
        proj_exc_fx.push(srows_to_fx(&e_rows));
        proj_sing_rows.push(s_rows);
        proj_exc_rows.push(e_rows);
    }

    let apply_cluster_projector_vec = |exc_mask: u32, vec: &[Float]| -> Vec<Float> {
        let mut cur = vec.to_vec();
        for cl in 0..a_nuc {
            let srows = if (exc_mask & (1 << cl)) != 0 {
                &proj_exc_rows[cl]
            } else {
                &proj_sing_rows[cl]
            };
            cur = matvec_srows_colskip(srows, &cur, prec);
        }
        cur
    };

    let build_cumulant_projected_mat = |c_mat: &[Float], exc_mask: u32| -> Vec<Float> {
        let fac = hoef.fac_idx;
        let c_fac_col: Vec<Float> = (0..dim).map(|k| c_mat[k * dim + fac].clone()).collect();
        let p_cfac = apply_cluster_projector_vec(exc_mask, &c_fac_col);

        let mut cur_m: Vec<Fx312> = c_mat
            .iter()
            .map(|v| if v.is_zero() { Fx312::ZERO } else { Fx312::from_mpfr(v) })
            .collect();
        for cl in 0..a_nuc {
            let srows = if (exc_mask & (1 << cl)) != 0 {
                &proj_exc_fx[cl]
            } else {
                &proj_sing_fx[cl]
            };
            cur_m = apply_left_srows_fx_mat(srows, &cur_m, dim);
        }

        let mut cur_mt = vec![Fx312::ZERO; dim * dim];
        for i in 0..dim {
            for j in 0..dim {
                cur_mt[i * dim + j] = cur_m[j * dim + i];
            }
        }
        for cl in 0..a_nuc {
            let srows = if (exc_mask & (1 << cl)) != 0 {
                &proj_exc_fx[cl]
            } else {
                &proj_sing_fx[cl]
            };
            cur_mt = apply_left_srows_fx_mat(srows, &cur_mt, dim);
        }

        let mut out: Vec<Float> = (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
        for i in 0..dim {
            for j in i..dim {
                let v_fx = cur_mt[i * dim + j].add(cur_mt[j * dim + i]).shr1();
                if !v_fx.is_zero() {
                    let v = v_fx.to_mpfr(prec);
                    out[i * dim + j].assign(&v);
                    out[j * dim + i].assign(&v);
                }
            }
        }
        for i in 0..dim {
            out[i * dim + fac] += &p_cfac[i];
            out[fac * dim + i] += &p_cfac[i];
        }
        out
    };

    let mut h_g2: Vec<Float> = (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    for k in 0..a_nuc {
        let gk_mat = hoef.build_dense_from_fx_op(|v| apply_gk_fx(k, v));
        add_inplace_mat(&mut h_g2, &gk_mat);
    }

    let mut v_m0: Vec<Float> = (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    let mut v_m1: Vec<Float> = (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    let mut v_m2: Vec<Float> = (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    let tait_map: HashMap<(usize, usize), (usize, usize)> = TAIT_EDGE_STRANDS.into_iter().collect();
    let mut tait_srows_fx: HashMap<(usize, usize), SparseRowsFx> = HashMap::new();

    for a_idx in 0..a_nuc {
        for b_idx in (a_idx + 1)..a_nuc {
            let w_leg = legacy_w4_reversed_pair_word(a_idx, b_idx);
            add_inplace_mat(&mut v_m0, &sym_centered_from_word(hoef, &w_leg));

            let w_bnd = transport_crossing_word(3 * a_idx + 2, 3 * b_idx);
            add_inplace_mat(&mut v_m1, &sym_centered_from_word(hoef, &w_bnd));

            let (s_left, s_right) = tait_map[&(a_idx, b_idx)];
            let w_tait = transport_crossing_word(s_left, s_right);
            let f_mat = sym_centered_from_word(hoef, &w_tait);
            add_inplace_mat(&mut v_m2, &f_mat);
            let sr_fx = srows_to_fx(&dense_to_srows(&f_mat, dim, prec));
            tait_srows_fx.insert((a_idx, b_idx), sr_fx.clone());
            tait_srows_fx.insert((b_idx, a_idx), sr_fx);
        }
    }

    let prod_sparse_mats = |edges: &[(usize, usize)]| -> Vec<Float> {
        let mut cur = vec![Fx312::ZERO; dim];
        let mut nxt = vec![Fx312::ZERO; dim];
        let mut dense: Vec<Float> = (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
        for j in 0..dim {
            cur.fill(Fx312::ZERO);
            cur[j] = Fx312::ONE;
            for &edge in edges.iter().rev() {
                let sr = &tait_srows_fx[&edge];
                for i in 0..dim {
                    nxt[i] = Fx312::dot_sparse(&sr[i], &cur);
                }
                std::mem::swap(&mut cur, &mut nxt);
            }
            for i in 0..dim {
                if !cur[i].is_zero() {
                    dense[i * dim + j] = cur[i].to_mpfr(prec);
                }
            }
        }
        dense
    };

    let mut plaq_3_sum: Vec<Float> = (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    let mut fierz_ring_3_sum: Vec<Float> =
        (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    let mut cyc_quark_3_raw: Vec<Float> =
        (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    let mut cyc_quark_3_cum: Vec<Float> =
        (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    let mut diagnostics: HashMap<String, Float> = HashMap::new();

    for a_idx in 0..a_nuc {
        for b_idx in (a_idx + 1)..a_nuc {
            for c_idx in (b_idx + 1)..a_nuc {
                let mut w_tri = transport_crossing_word(3 * a_idx + 2, 3 * b_idx);
                w_tri.extend(transport_crossing_word(3 * b_idx + 2, 3 * c_idx));
                w_tri.extend(transport_crossing_word(3 * a_idx, 3 * c_idx + 2));
                let p_tri = sym_centered_from_word(hoef, &w_tri);
                add_inplace_mat(&mut plaq_3_sum, &p_tri);

                let f3_prod = prod_sparse_mats(&[(a_idx, b_idx), (b_idx, c_idx), (c_idx, a_idx)]);
                let f3_diag = f3_prod[hoef.fac_idx * dim + hoef.fac_idx].clone();
                let mut f3_raw: Vec<Float> =
                    (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
                for i in 0..dim {
                    for j in i..dim {
                        let mut val =
                            Float::with_val(prec, &f3_prod[i * dim + j] + &f3_prod[j * dim + i]);
                        val >>= 1u32;
                        if i == j {
                            val -= &f3_diag;
                        }
                        f3_raw[i * dim + j].assign(&val);
                        f3_raw[j * dim + i].assign(&val);
                    }
                }
                add_inplace_mat(&mut fierz_ring_3_sum, &f3_raw);

                let mut w_cyc3 = transport_crossing_word(3 * a_idx + 2, 3 * b_idx + 2);
                w_cyc3.extend(transport_crossing_word(3 * b_idx + 2, 3 * c_idx + 2));
                let c3_mat = sym_centered_from_word(hoef, &w_cyc3);
                add_inplace_mat(&mut cyc_quark_3_raw, &c3_mat);

                let mask = (1u32 << a_idx) | (1u32 << b_idx) | (1u32 << c_idx);
                let c3_cum = build_cumulant_projected_mat(&c3_mat, mask);
                add_inplace_mat(&mut cyc_quark_3_cum, &c3_cum);

                if a_nuc == 3 && (a_idx, b_idx, c_idx) == (0, 1, 2) {
                    let col: Vec<Float> =
                        (0..dim).map(|k| p_tri[k * dim + hoef.fac_idx].clone()).collect();
                    let p_tri_3exc = apply_cluster_projector_vec(0b111, &col);
                    diagnostics.insert(
                        "v3_plaq_3cluster_norm_sq".to_string(),
                        dot_mpfr(&p_tri_3exc, &p_tri_3exc, prec),
                    );
                }
            }
        }
    }

    let mut plaq_4_sum: Vec<Float> = (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    let mut fierz_ring_4_sum: Vec<Float> =
        (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    let mut cyc_quark_4_raw: Vec<Float> =
        (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
    let mut cyc_quark_4_cum: Vec<Float> =
        (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();

    if a_nuc == 4 {
        for (cyc_idx, &(v0, v1, v2, v3)) in K4_UNORIENTED_4CYCLES.iter().enumerate() {
            let mut w_ring4 = transport_crossing_word(3 * v0 + 2, 3 * v1);
            w_ring4.extend(transport_crossing_word(3 * v1 + 2, 3 * v2));
            w_ring4.extend(transport_crossing_word(3 * v2 + 2, 3 * v3));
            w_ring4.extend(transport_crossing_word(3 * v3 + 2, 3 * v0));
            let p_ring4 = sym_centered_from_word(hoef, &w_ring4);
            add_inplace_mat(&mut plaq_4_sum, &p_ring4);

            let f4_prod =
                prod_sparse_mats(&[(v0, v1), (v1, v2), (v2, v3), (v3, v0)]);
            let f4_diag = f4_prod[hoef.fac_idx * dim + hoef.fac_idx].clone();
            let mut f4_raw: Vec<Float> =
                (0..(dim * dim)).map(|_| Float::with_val(prec, 0)).collect();
            for i in 0..dim {
                for j in i..dim {
                    let mut val =
                        Float::with_val(prec, &f4_prod[i * dim + j] + &f4_prod[j * dim + i]);
                    val >>= 1u32;
                    if i == j {
                        val -= &f4_diag;
                    }
                    f4_raw[i * dim + j].assign(&val);
                    f4_raw[j * dim + i].assign(&val);
                }
            }
            add_inplace_mat(&mut fierz_ring_4_sum, &f4_raw);

            let mut w_cyc4 = transport_crossing_word(3 * v0 + 2, 3 * v1 + 2);
            w_cyc4.extend(transport_crossing_word(3 * v1 + 2, 3 * v2 + 2));
            w_cyc4.extend(transport_crossing_word(3 * v2 + 2, 3 * v3 + 2));
            let c4_mat = sym_centered_from_word(hoef, &w_cyc4);
            add_inplace_mat(&mut cyc_quark_4_raw, &c4_mat);

            if cyc_idx == 0 {
                let col: Vec<Float> =
                    (0..dim).map(|k| p_ring4[k * dim + hoef.fac_idx].clone()).collect();
                let p_ring4_4exc = apply_cluster_projector_vec(0b1111, &col);
                diagnostics.insert(
                    "v4_plaq_4cluster_norm_sq".to_string(),
                    dot_mpfr(&p_ring4_4exc, &p_ring4_4exc, prec),
                );
            }
        }
        cyc_quark_4_cum = build_cumulant_projected_mat(&cyc_quark_4_raw, 0b1111);
    }

    let combine_mats = |base: &[Float], m3: &[Float], m4: &[Float], pos: bool| -> Vec<Float> {
        (0..(dim * dim))
            .map(|idx| {
                let sum34 = Float::with_val(prec, &m3[idx] + &m4[idx]);
                if pos {
                    Float::with_val(prec, &base[idx] + &sum34)
                } else {
                    Float::with_val(prec, &base[idx] - &sum34)
                }
            })
            .collect()
    };

    let mut v_models = HashMap::with_capacity(13);
    v_models.insert("M0_w4_v2_baseline".to_string(), v_m0);
    v_models.insert("M1_kA_2body_boundary".to_string(), v_m1.clone());
    v_models.insert("M2_kA_2body_tait_matched".to_string(), v_m2.clone());
    v_models.insert(
        "M3a_kA_plaquette_pos".to_string(),
        combine_mats(&v_m2, &plaq_3_sum, &plaq_4_sum, true),
    );
    v_models.insert(
        "M3a_kA_plaquette_neg".to_string(),
        combine_mats(&v_m2, &plaq_3_sum, &plaq_4_sum, false),
    );
    v_models.insert(
        "M3a_bnd_plaquette_pos".to_string(),
        combine_mats(&v_m1, &plaq_3_sum, &plaq_4_sum, true),
    );
    v_models.insert(
        "M3a_bnd_plaquette_neg".to_string(),
        combine_mats(&v_m1, &plaq_3_sum, &plaq_4_sum, false),
    );
    v_models.insert(
        "M3b_kA_connected_fierz_pos".to_string(),
        combine_mats(&v_m2, &fierz_ring_3_sum, &fierz_ring_4_sum, true),
    );
    v_models.insert(
        "M3b_kA_connected_fierz_neg".to_string(),
        combine_mats(&v_m2, &fierz_ring_3_sum, &fierz_ring_4_sum, false),
    );
    v_models.insert(
        "M4a_kA_cyclic_quark_raw_pos".to_string(),
        combine_mats(&v_m2, &cyc_quark_3_raw, &cyc_quark_4_raw, true),
    );
    v_models.insert(
        "M4a_kA_cyclic_quark_raw_neg".to_string(),
        combine_mats(&v_m2, &cyc_quark_3_raw, &cyc_quark_4_raw, false),
    );
    v_models.insert(
        "M4b_kA_cyclic_quark_cumulant_pos".to_string(),
        combine_mats(&v_m2, &cyc_quark_3_cum, &cyc_quark_4_cum, true),
    );
    v_models.insert(
        "M4b_kA_cyclic_quark_cumulant_neg".to_string(),
        combine_mats(&v_m2, &cyc_quark_3_cum, &cyc_quark_4_cum, false),
    );

    (h_g2, v_models, diagnostics)
}

#[inline]
fn pow_half_int(base: &Float, num: u32, prec: u32) -> Float {
    // base^(num / 2) = sqrt(base^num) for positive base
    Float::with_val(prec, base.pow(num)).sqrt()
}

pub fn evaluate_gap1b_mpfr(req: &Gap1bRequest) -> Gap1bResponse {
    let prec = req.prec_bits;
    let q0 = parse_mpfr(prec, &req.q0);
    let e0_mev = parse_mpfr(prec, &req.e0_mev);
    let eosc_mev = parse_mpfr(prec, &req.eosc_mev);

    let zero = Float::with_val(prec, 0);
    let one = Float::with_val(prec, 1);
    let two = Float::with_val(prec, 2);
    let three = Float::with_val(prec, 3);
    let four = Float::with_val(prec, 4);
    let six = Float::with_val(prec, 6);
    let sqrt2 = Float::with_val(prec, 2).sqrt();
    let three_quarters = Float::with_val(prec, &three / &four);
    let three_halves = Float::with_val(prec, &three / &two);

    let verbose = std::env::var("QOU_VERBOSE_GAP1B").as_deref() == Ok("1");
    let mut hoef_by_a: HashMap<usize, SparseHoefsmitMpfr> = HashMap::new();
    let mut h_g2_by_a: HashMap<usize, Vec<Float>> = HashMap::new();
    let mut h0_srows_by_a: HashMap<usize, SparseRows> = HashMap::new();
    let mut h0_srows208_by_a: HashMap<usize, Vec<Vec<(usize, Fx208)>>> = HashMap::new();
    let mut h0_dense208_by_a: HashMap<usize, Vec<Fx208>> = HashMap::new();
    let mut h0_dfx_by_a: HashMap<usize, DenseMatFx> = HashMap::new();
    let mut v_by_a: HashMap<usize, HashMap<String, Vec<Float>>> = HashMap::new();
    let mut diag_by_a: HashMap<usize, HashMap<String, Float>> = HashMap::new();
    let mut max_hecke_res = Float::with_val(prec, 0);

    let t_start = std::time::Instant::now();
    for a_nuc in [2usize, 3, 4] {
        let t_a = std::time::Instant::now();
        let hoef = SparseHoefsmitMpfr::new(a_nuc, &q0, prec);
        let h_res = hoef.verify_relations_and_symmetry_residual();
        if h_res > max_hecke_res {
            max_hecke_res = h_res;
        }
        let (h_g2, v_models, diags) = build_gap1b_operators(&hoef);
        if verbose {
            eprintln!(
                "[gap1b-mpfr] build A={} (dim={}) in {:.3}s",
                a_nuc,
                hoef.dim,
                t_a.elapsed().as_secs_f64()
            );
        }
        let h0_sr = dense_to_srows(&h_g2, hoef.dim, prec);
        let h0_sr208: Vec<Vec<(usize, Fx208)>> = h0_sr
            .iter()
            .map(|r| r.iter().map(|&(j, ref v)| (j, Fx208::from_mpfr(v))).collect())
            .collect();
        let h0_d208: Vec<Fx208> = h_g2
            .iter()
            .map(|v| if v.is_zero() { Fx208::ZERO } else { Fx208::from_mpfr(v) })
            .collect();
        h0_dfx_by_a.insert(a_nuc, DenseMatFx::from_srows_and_mpfr(&h0_sr, &h_g2, hoef.dim));
        h0_srows208_by_a.insert(a_nuc, h0_sr208);
        h0_dense208_by_a.insert(a_nuc, h0_d208);
        h0_srows_by_a.insert(a_nuc, h0_sr);
        hoef_by_a.insert(a_nuc, hoef);
        h_g2_by_a.insert(a_nuc, h_g2);
        v_by_a.insert(a_nuc, v_models);
        diag_by_a.insert(a_nuc, diags);
    }

    let cg_tol = parse_mpfr(prec, "1e-84");
    let mut hid_precomp_by_a: HashMap<usize, (Vec<usize>, SparseRows, SparseRowsFx, Vec<Float>)> =
        HashMap::new();
    for a_nuc in [2usize, 3, 4] {
        let hoef = &hoef_by_a[&a_nuc];
        let dim = hoef.dim;
        let fac = hoef.fac_idx;
        let g_mat = &h_g2_by_a[&a_nuc];
        let hid_indices: Vec<usize> = (0..dim).filter(|&i| i != fac).collect();
        let hid_dim = hid_indices.len();
        let mut h_hid = Vec::with_capacity(hid_dim * hid_dim);
        for &i in &hid_indices {
            for &j in &hid_indices {
                h_hid.push(g_mat[i * dim + j].clone());
            }
        }
        let srows = dense_to_srows(&h_hid, hid_dim, prec);
        let srows_fx = srows_to_fx(&srows);
        let inv_diag: Vec<Float> = (0..hid_dim)
            .map(|i| Float::with_val(prec, 1) / &h_hid[i * hid_dim + i])
            .collect();
        hid_precomp_by_a.insert(a_nuc, (hid_indices, srows, srows_fx, inv_diag));
    }

    let mut static_models: BTreeMap<String, BTreeMap<String, StaticPerARaw>> = BTreeMap::new();
    let mut b2_th_mev = Float::with_val(prec, 0);

    for &m_name in &MODEL_NAMES {
        let mut per_a_map: BTreeMap<String, StaticPerARaw> = BTreeMap::new();
        for a_nuc in [2usize, 3, 4] {
            let hoef = &hoef_by_a[&a_nuc];
            let dim = hoef.dim;
            let fac = hoef.fac_idx;
            let g_mat = &h_g2_by_a[&a_nuc];
            let v_mat = &v_by_a[&a_nuc][m_name];

            let mut h0_fac_norm = Float::with_val(prec, 0);
            for i in 0..dim {
                let av = Float::with_val(prec, g_mat[i * dim + fac].abs_ref());
                if av > h0_fac_norm {
                    h0_fac_norm = av;
                }
            }

            let (ref hid_indices, ref hid_srows, ref hid_fx, ref hid_inv_diag) =
                hid_precomp_by_a[&a_nuc];
            let b_vec: Vec<Float> = hid_indices
                .iter()
                .map(|&i| v_mat[i * dim + fac].clone())
                .collect();
            let v_leak_sq = dot_mpfr(&b_vec, &b_vec, prec);
            let (sol_hid, cg_res) = cg_solve_spd_precomp_mpfr(
                hid_srows,
                hid_fx,
                hid_inv_diag,
                &b_vec,
                &cg_tol,
                200,
                prec,
            );
            let delta_bh2 = Float::with_val(prec, -dot_mpfr(&b_vec, &sol_hid, prec));

            let h_tot: Vec<Float> = (0..(dim * dim))
                .map(|idx| Float::with_val(prec, &g_mat[idx] + &v_mat[idx]))
                .collect();
            let h_tot_diag: Vec<Float> = (0..dim).map(|i| h_tot[i * dim + i].clone()).collect();
            let h_tot_srows = dense_to_srows(&h_tot, dim, prec);
            let h_tot_dfx = DenseMatFx::from_srows_and_mpfr(&h_tot_srows, &h_tot, dim);
            let mv_tot = |x: &[Float], out: &mut [Float], sc: &mut Float| {
                matvec_srows_into(&h_tot_srows, x, out, sc);
            };
            let (e_ground, psi_ground, eig_res) = lowest_eigenpair_op_mpfr(
                dim,
                &mv_tot,
                &h_tot_dfx,
                if dim <= 10 { Some(h_tot.as_slice()) } else { None },
                Some(&h_tot_diag),
                fac,
                true,
                false,
                None,
                prec,
            );

            let (e_glob, eig_glob) = if a_nuc == 4 && m_name == "M1_kA_2body_boundary" {
                let (eg, _, rg) = lowest_eigenpair_op_mpfr(
                    dim,
                    &mv_tot,
                    &h_tot_dfx,
                    None,
                    None,
                    fac,
                    true,
                    true,
                    None,
                    prec,
                );
                (Some(fmt_mpfr_92(&eg)), Some(fmt_mpfr_92(&rg)))
            } else {
                (None, None)
            };

            if a_nuc == 2 && m_name == "M1_kA_2body_boundary" {
                b2_th_mev = Float::with_val(prec, e_ground.abs_ref()) * &eosc_mev;
            }

            per_a_map.insert(
                format!("A={a_nuc}"),
                StaticPerARaw {
                    dim_singlet: dim,
                    h0_fac_norm: fmt_mpfr_92(&h0_fac_norm),
                    v_leak_sq: fmt_mpfr_92(&v_leak_sq),
                    delta_bh2: fmt_mpfr_92(&delta_bh2),
                    cg_res: fmt_mpfr_92(&cg_res),
                    e_ground: fmt_mpfr_92(&e_ground),
                    psi_fac: fmt_mpfr_92(&psi_ground[fac]),
                    eig_res: fmt_mpfr_92(&eig_res),
                    e_glob,
                    eig_glob,
                },
            );
        }
        static_models.insert(m_name.to_string(), per_a_map);
    }
    if verbose {
        eprintln!(
            "[gap1b-mpfr] part 2A static models done at {:.3}s",
            t_start.elapsed().as_secs_f64()
        );
    }

    // Part 2B.1: J_var_breath
    let tol_x = parse_mpfr(prec, "1e-62");
    let tol_f = parse_mpfr(prec, "1e-60");
    let breath_specs = [
        ("M1_kA_2body_boundary", "J_var_breath__M1_boundary"),
        ("M2_kA_2body_tait_matched", "J_var_breath__M2_tait"),
        ("M3a_kA_plaquette_pos", "J_var_breath__M3a_plaq_pos"),
        ("M3a_kA_plaquette_neg", "J_var_breath__M3a_plaq_neg"),
    ];
    let mut breath_models: BTreeMap<String, BTreeMap<String, BreathPerARaw>> = BTreeMap::new();

    for (v_key, label) in breath_specs {
        let mut per_a_map: BTreeMap<String, BreathPerARaw> = BTreeMap::new();
        for a_nuc in [2usize, 3, 4] {
            let hoef = &hoef_by_a[&a_nuc];
            let dim = hoef.dim;
            let fac = hoef.fac_idx;
            let h0_dense = &h_g2_by_a[&a_nuc];
            let h0_srows = &h0_srows_by_a[&a_nuc];
            let h0_sr208 = &h0_srows208_by_a[&a_nuc];
            let h0_d208 = &h0_dense208_by_a[&a_nuc];
            let h0_dfx = &h0_dfx_by_a[&a_nuc];
            let v_mat = &v_by_a[&a_nuc][v_key];
            let v_srows = dense_to_srows(v_mat, dim, prec);
            let v_dfx_data: Vec<Fx312> = v_mat
                .iter()
                .map(|v| if v.is_zero() { Fx312::ZERO } else { Fx312::from_mpfr(v) })
                .collect();
            let v_d208: Vec<Fx208> = v_mat
                .iter()
                .map(|v| if v.is_zero() { Fx208::ZERO } else { Fx208::from_mpfr(v) })
                .collect();
            let mut warm_psi: Option<Vec<Float>> = None;
            let a_m1 = Float::with_val(prec, (a_nuc - 1) as u32);

            let mut eval_breath = |eta: &Float, use_warm: bool| -> (Float, Float, Float) {
                let eta2 = Float::with_val(prec, eta * eta);
                let op_u = Float::with_val(prec, &one + &eta2);
                let base_w = Float::with_val(prec, Float::with_val(prec, &two * &eta2) / &op_u);
                let w_val = pow_half_int(&base_w, 3, prec);
                let dw_num = Float::with_val(prec, Float::with_val(prec, &six * &sqrt2) * &eta2);
                let dw_den = pow_half_int(&op_u, 5, prec);
                let dw_deta = Float::with_val(prec, dw_num / dw_den);

                let small_d = if dim <= 10 {
                    Some(build_small_pencil_dense(h0_dense, v_mat, &w_val, dim, prec))
                } else {
                    None
                };
                let pen_diag: Vec<Float> = (0..dim)
                    .map(|i| {
                        Float::with_val(
                            prec,
                            &h0_dense[i * dim + i]
                                + Float::with_val(prec, &w_val * &v_mat[i * dim + i]),
                        )
                    })
                    .collect();
                let pen_dfx = DenseMatFx::from_pencil(
                    h0_dfx,
                    h0_sr208,
                    h0_d208,
                    &v_dfx_data,
                    &v_srows,
                    &v_d208,
                    &w_val,
                    dim,
                );
                let mv_pen = |x: &[Float], out: &mut [Float], sc: &mut Float| {
                    pencil_srows_matvec_into(h0_srows, &v_srows, &w_val, x, out, sc);
                };
                let warm_ref = if use_warm && dim > 10 {
                    warm_psi.as_deref()
                } else {
                    None
                };
                let (lam_e, psi_e, eig_r) = lowest_eigenpair_op_mpfr(
                    dim,
                    &mv_pen,
                    &pen_dfx,
                    small_d.as_deref(),
                    Some(&pen_diag),
                    fac,
                    true,
                    false,
                    warm_ref,
                    prec,
                );
                if use_warm {
                    warm_psi = Some(psi_e.clone());
                }

                let mut v_psi: Vec<Float> = (0..dim).map(|_| Float::with_val(prec, 0)).collect();
                let mut sc = Float::new(prec);
                matvec_srows_into(&v_srows, &psi_e, &mut v_psi, &mut sc);
                let v_exp = dot_mpfr(&psi_e, &v_psi, prec);

                let inv_eta = Float::with_val(prec, &one / eta);
                let diff_eta = Float::with_val(prec, eta - &inv_eta);
                let t_kin = Float::with_val(
                    prec,
                    Float::with_val(
                        prec,
                        Float::with_val(prec, &three_quarters * &a_m1) * &eosc_mev,
                    ) * Float::with_val(prec, &diff_eta * &diff_eta),
                );
                let sum_inv2 = Float::with_val(prec, &one + Float::with_val(prec, &one / &eta2));
                let dt_kin = Float::with_val(
                    prec,
                    Float::with_val(
                        prec,
                        Float::with_val(
                            prec,
                            Float::with_val(prec, &three_halves * &a_m1) * &eosc_mev,
                        ) * &diff_eta,
                    ) * sum_inv2,
                );
                let e_tot = Float::with_val(prec, &t_kin + Float::with_val(prec, &eosc_mev * &lam_e));
                let grad_tot = Float::with_val(
                    prec,
                    &dt_kin + Float::with_val(prec, Float::with_val(prec, &eosc_mev * &dw_deta) * &v_exp),
                );
                (e_tot, grad_tot, eig_r)
            };

            let mut hi_b = three.clone();
            while eval_breath(&hi_b, false).1 <= zero {
                hi_b *= &two;
            }
            let (eta_opt, _) = safeguarded_root_1d_mpfr(
                |x| eval_breath(x, true).1,
                &one,
                &hi_b,
                &tol_x,
                &tol_f,
                80,
                prec,
            );
            let (e_min_mev, grad_opt, eig_res_f) = eval_breath(&eta_opt, true);
            per_a_map.insert(
                format!("A={a_nuc}"),
                BreathPerARaw {
                    eta_opt: fmt_mpfr_92(&eta_opt),
                    e_min_mev: fmt_mpfr_92(&e_min_mev),
                    grad_opt: fmt_mpfr_92(&grad_opt),
                    eig_res: fmt_mpfr_92(&eig_res_f),
                },
            );
        }
        breath_models.insert(label.to_string(), per_a_map);
        if verbose {
            eprintln!(
                "[gap1b-mpfr] breath {} done at {:.3}s",
                label,
                t_start.elapsed().as_secs_f64()
            );
        }
    }

    // Part 2B.3: J_var_micro_E0
    let t_kin_e0 = Float::with_val(prec, &three_quarters * &e0_mev);
    let hoef2 = &hoef_by_a[&2];
    let h0_2_dense = &h_g2_by_a[&2];
    let v1_2_dense = &v_by_a[&2]["M1_kA_2body_boundary"];
    let v1_2_srows = dense_to_srows(v1_2_dense, hoef2.dim, prec);

    let min_a2_micro_for_g = |g_val: &Float| -> (Float, Float) {
        let mut grad_eta = |eta: &Float| -> Float {
            let eta2 = Float::with_val(prec, eta * eta);
            let op_u = Float::with_val(prec, &one + &eta2);
            let base = Float::with_val(prec, &eta2 / &op_u);
            let w_loc = Float::with_val(prec, g_val * pow_half_int(&base, 3, prec));
            let dw_num = Float::with_val(prec, g_val * Float::with_val(prec, &three * &eta2));
            let dw_loc = Float::with_val(prec, dw_num / pow_half_int(&op_u, 5, prec));
            let h_loc = build_small_pencil_dense(h0_2_dense, v1_2_dense, &w_loc, hoef2.dim, prec);
            let (_, psi_loc, _) = jacobi_eigsy_mpfr(&h_loc, hoef2.dim, prec);
            let mut v_psi: Vec<Float> = (0..hoef2.dim).map(|_| Float::with_val(prec, 0)).collect();
            let mut sc = Float::new(prec);
            matvec_srows_into(&v1_2_srows, &psi_loc, &mut v_psi, &mut sc);
            let v_exp = dot_mpfr(&psi_loc, &v_psi, prec);
            let t_part = Float::with_val(prec, Float::with_val(prec, &two * &t_kin_e0) * eta);
            let v_part = Float::with_val(prec, Float::with_val(prec, &eosc_mev * &dw_loc) * &v_exp);
            t_part + v_part
        };

        let mut lo_e = three_quarters.clone();
        let qtr = Float::with_val(prec, &one / &four);
        let seven_eighths = Float::with_val(prec, 7) / Float::with_val(prec, 8);
        while grad_eta(&lo_e) >= zero && lo_e > qtr {
            lo_e *= &seven_eighths;
        }
        let mut hi_e = two.clone();
        while grad_eta(&hi_e) <= zero {
            hi_e *= &two;
        }
        let (eta_s, _) =
            safeguarded_root_1d_mpfr(&mut grad_eta, &lo_e, &hi_e, &tol_x, &tol_f, 80, prec);
        let eta2_s = Float::with_val(prec, &eta_s * &eta_s);
        let base_s = Float::with_val(prec, &eta2_s / Float::with_val(prec, &one + &eta2_s));
        let w_s = Float::with_val(prec, g_val * pow_half_int(&base_s, 3, prec));
        let h_s = build_small_pencil_dense(h0_2_dense, v1_2_dense, &w_s, hoef2.dim, prec);
        let (lam_s, _, _) = jacobi_eigsy_mpfr(&h_s, hoef2.dim, prec);
        let b2_s = -Float::with_val(
            prec,
            Float::with_val(prec, &t_kin_e0 * &eta2_s)
                + Float::with_val(prec, &eosc_mev * &lam_s),
        );
        (b2_s, eta_s)
    };

    let mut g_lo = three.clone();
    while min_a2_micro_for_g(&g_lo).0 >= b2_th_mev {
        g_lo >>= 1u32;
    }
    let mut g_hi = six.clone();
    while min_a2_micro_for_g(&g_hi).0 <= b2_th_mev {
        g_hi *= &two;
    }
    let (g_e0_locked, g_lock_res) = safeguarded_root_1d_mpfr(
        |g| Float::with_val(prec, min_a2_micro_for_g(g).0 - &b2_th_mev),
        &g_lo,
        &g_hi,
        &tol_x,
        &tol_f,
        80,
        prec,
    );
    let (_, eta2_micro_star) = min_a2_micro_for_g(&g_e0_locked);
    if verbose {
        eprintln!(
            "[gap1b-mpfr] g_e0_locked done at {:.3}s",
            t_start.elapsed().as_secs_f64()
        );
    }

    let mut micro_per_a: BTreeMap<String, MicroPerARaw> = BTreeMap::new();
    for a_nuc in [2usize, 3, 4] {
        let hoef = &hoef_by_a[&a_nuc];
        let dim = hoef.dim;
        let fac = hoef.fac_idx;
        let h0_dense = &h_g2_by_a[&a_nuc];
        let h0_srows = &h0_srows_by_a[&a_nuc];
        let h0_sr208 = &h0_srows208_by_a[&a_nuc];
        let h0_d208 = &h0_dense208_by_a[&a_nuc];
        let h0_dfx = &h0_dfx_by_a[&a_nuc];
        let v_mat = &v_by_a[&a_nuc]["M1_kA_2body_boundary"];
        let v_srows = dense_to_srows(v_mat, dim, prec);
        let v_dfx_data: Vec<Fx312> = v_mat
            .iter()
            .map(|v| if v.is_zero() { Fx312::ZERO } else { Fx312::from_mpfr(v) })
            .collect();
        let v_d208: Vec<Fx208> = v_mat
            .iter()
            .map(|v| if v.is_zero() { Fx208::ZERO } else { Fx208::from_mpfr(v) })
            .collect();

        let u2_m = Float::with_val(prec, &eta2_micro_star * &eta2_micro_star);
        let base_fix = Float::with_val(prec, &u2_m / Float::with_val(prec, &one + &u2_m));
        let w_fixed = Float::with_val(prec, &g_e0_locked * pow_half_int(&base_fix, 3, prec));
        let small_fix = if dim <= 10 {
            Some(build_small_pencil_dense(h0_dense, v_mat, &w_fixed, dim, prec))
        } else {
            None
        };
        let fix_diag: Vec<Float> = (0..dim)
            .map(|i| {
                Float::with_val(
                    prec,
                    &h0_dense[i * dim + i]
                        + Float::with_val(prec, &w_fixed * &v_mat[i * dim + i]),
                )
            })
            .collect();
        let fix_dfx = DenseMatFx::from_pencil(
            h0_dfx,
            h0_sr208,
            h0_d208,
            &v_dfx_data,
            &v_srows,
            &v_d208,
            &w_fixed,
            dim,
        );
        let mv_fix = |x: &[Float], out: &mut [Float], sc: &mut Float| {
            pencil_srows_matvec_into(h0_srows, &v_srows, &w_fixed, x, out, sc);
        };
        let (lam_fix, _psi_fix, eig_fix) = lowest_eigenpair_op_mpfr(
            dim,
            &mv_fix,
            &fix_dfx,
            small_fix.as_deref(),
            Some(&fix_diag),
            fac,
            true,
            false,
            None,
            prec,
        );

        let (eta_m_opt, grad_m_res) = if a_nuc == 2 {
            (eta2_micro_star.clone(), Float::with_val(prec, 0))
        } else {
            let mut warm_psi: Option<Vec<Float>> = None;
            let a_m1 = Float::with_val(prec, (a_nuc - 1) as u32);
            let mut grad_micro = |eta: &Float, use_warm: bool| -> Float {
                let eta2 = Float::with_val(prec, eta * eta);
                let op_u = Float::with_val(prec, &one + &eta2);
                let base = Float::with_val(prec, &eta2 / &op_u);
                let w_loc = Float::with_val(prec, &g_e0_locked * pow_half_int(&base, 3, prec));
                let dw_num =
                    Float::with_val(prec, &g_e0_locked * Float::with_val(prec, &three * &eta2));
                let dw_loc = Float::with_val(prec, dw_num / pow_half_int(&op_u, 5, prec));
                let loc_diag: Vec<Float> = (0..dim)
                    .map(|i| {
                        Float::with_val(
                            prec,
                            &h0_dense[i * dim + i]
                                + Float::with_val(prec, &w_loc * &v_mat[i * dim + i]),
                        )
                    })
                    .collect();
                let loc_dfx = DenseMatFx::from_pencil(
                    h0_dfx,
                    h0_sr208,
                    h0_d208,
                    &v_dfx_data,
                    &v_srows,
                    &v_d208,
                    &w_loc,
                    dim,
                );
                let mv_loc = |x: &[Float], out: &mut [Float], sc: &mut Float| {
                    pencil_srows_matvec_into(h0_srows, &v_srows, &w_loc, x, out, sc);
                };
                let warm_ref = if use_warm { warm_psi.as_deref() } else { None };
                let (_, psi_loc, _) = lowest_eigenpair_op_mpfr(
                    dim,
                    &mv_loc,
                    &loc_dfx,
                    None,
                    Some(&loc_diag),
                    fac,
                    true,
                    false,
                    warm_ref,
                    prec,
                );
                if use_warm {
                    warm_psi = Some(psi_loc.clone());
                }
                let mut v_psi: Vec<Float> = (0..dim).map(|_| Float::with_val(prec, 0)).collect();
                let mut sc = Float::new(prec);
                matvec_srows_into(&v_srows, &psi_loc, &mut v_psi, &mut sc);
                let v_exp = dot_mpfr(&psi_loc, &v_psi, prec);
                let t_part = Float::with_val(
                    prec,
                    Float::with_val(prec, Float::with_val(prec, &two * &a_m1) * &t_kin_e0) * eta,
                );
                let v_part =
                    Float::with_val(prec, Float::with_val(prec, &eosc_mev * &dw_loc) * &v_exp);
                t_part + v_part
            };

            let mut lo_m = eta2_micro_star.clone();
            let qtr = Float::with_val(prec, &one / &four);
            let seven_eighths = Float::with_val(prec, 7) / Float::with_val(prec, 8);
            while grad_micro(&lo_m, false) >= zero && lo_m > qtr {
                lo_m *= &seven_eighths;
            }
            let mut hi_m = Float::with_val(prec, &eta2_micro_star * &two);
            while grad_micro(&hi_m, false) <= zero {
                hi_m *= &two;
            }
            safeguarded_root_1d_mpfr(
                |x| grad_micro(x, true),
                &lo_m,
                &hi_m,
                &tol_x,
                &tol_f,
                80,
                prec,
            )
        };

        let u_m_opt = Float::with_val(prec, &eta_m_opt * &eta_m_opt);
        let base_opt = Float::with_val(prec, &u_m_opt / Float::with_val(prec, &one + &u_m_opt));
        let w_opt = Float::with_val(prec, &g_e0_locked * pow_half_int(&base_opt, 3, prec));
        let small_opt = if dim <= 10 {
            Some(build_small_pencil_dense(h0_dense, v_mat, &w_opt, dim, prec))
        } else {
            None
        };
        let opt_diag: Vec<Float> = (0..dim)
            .map(|i| {
                Float::with_val(
                    prec,
                    &h0_dense[i * dim + i]
                        + Float::with_val(prec, &w_opt * &v_mat[i * dim + i]),
                )
            })
            .collect();
        let opt_dfx = DenseMatFx::from_pencil(
            h0_dfx,
            h0_sr208,
            h0_d208,
            &v_dfx_data,
            &v_srows,
            &v_d208,
            &w_opt,
            dim,
        );
        let mv_opt = |x: &[Float], out: &mut [Float], sc: &mut Float| {
            pencil_srows_matvec_into(h0_srows, &v_srows, &w_opt, x, out, sc);
        };
        let (lam_opt, psi_opt, eig_opt) = lowest_eigenpair_op_mpfr(
            dim,
            &mv_opt,
            &opt_dfx,
            small_opt.as_deref(),
            Some(&opt_diag),
            fac,
            true,
            false,
            None,
            prec,
        );

        micro_per_a.insert(
            format!("A={a_nuc}"),
            MicroPerARaw {
                lam_fix: fmt_mpfr_92(&lam_fix),
                eig_fix: fmt_mpfr_92(&eig_fix),
                eta_m_opt: fmt_mpfr_92(&eta_m_opt),
                grad_m_res: fmt_mpfr_92(&grad_m_res),
                lam_opt: fmt_mpfr_92(&lam_opt),
                psi_opt_fac: fmt_mpfr_92(&psi_opt[fac]),
                eig_opt: fmt_mpfr_92(&eig_opt),
            },
        );
    }

    Gap1bResponse {
        max_hecke_res: fmt_mpfr_92(&max_hecke_res),
        v3_plaq_3cluster_norm_sq: fmt_mpfr_92(&diag_by_a[&3]["v3_plaq_3cluster_norm_sq"]),
        v4_plaq_4cluster_norm_sq: fmt_mpfr_92(&diag_by_a[&4]["v4_plaq_4cluster_norm_sq"]),
        static_models,
        breath_models,
        g_e0_locked: fmt_mpfr_92(&g_e0_locked),
        g_lock_res: fmt_mpfr_92(&g_lock_res),
        eta2_micro_star: fmt_mpfr_92(&eta2_micro_star),
        micro_per_a,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn fx312_roundtrip_and_mul_exactness() {
        let prec = 340;
        let vals = [
            "0",
            "1",
            "-1",
            "0.5",
            "-0.5",
            "-13.7359184726193847192837461928374619283746192837461928374619283746",
            "4.8192736451928374651928374651928374651928374651928374651928374651",
            "-0.00000000012345678901234567890123456789012345678901234567890123456",
        ];
        let tol = parse_mpfr(prec, "1e-92");
        for &sa in &vals {
            let a = parse_mpfr(prec, sa);
            let fa = Fx312::from_mpfr(&a);
            let a_back = fa.to_mpfr(prec);
            assert!(
                Float::with_val(prec, &a - &a_back).abs() < tol,
                "roundtrip failed for {sa}: got {a_back}"
            );
            for &sb in &vals {
                let b = parse_mpfr(prec, sb);
                let fb = Fx312::from_mpfr(&b);
                let prod_ref = Float::with_val(prec, &a * &b);
                let prod_fx = fa.mul(fb).to_mpfr(prec);
                assert!(
                    Float::with_val(prec, &prod_ref - &prod_fx).abs() < tol,
                    "mul failed for {sa} * {sb}: ref={prod_ref}, fx={prod_fx}"
                );
            }
        }
    }

    #[test]
    fn hoefsmit_relations_and_syt_dims_mpfr() {
        let prec = 300;
        let q = parse_mpfr(prec, "1.1099785827513808075916690956107688798744991218736");
        let h2 = SparseHoefsmitMpfr::new(2, &q, prec);
        let h3 = SparseHoefsmitMpfr::new(3, &q, prec);
        assert_eq!(h2.dim, 5);
        assert_eq!(h3.dim, 42);
        assert!(h2.verify_relations_and_symmetry_residual() < parse_mpfr(prec, "1e-85"));
        assert!(h3.verify_relations_and_symmetry_residual() < parse_mpfr(prec, "1e-85"));
    }
}
