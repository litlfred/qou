#![forbid(unsafe_code)]
#![warn(missing_docs)]
//! # `qou-modular` (skeleton)
//!
//! Residues modulo 31-bit primes, Chinese remaindering, rational reconstruction,
//! and the multi-modular driver for the "GPU proposes, exact CPU path checks"
//! rule of the GPU engine design (issue #11112, PR #11101 §10.1).
//!
//! Everything here is exact integer arithmetic. Nothing is a float except the
//! [`interval`] module, which exists only for on-screen readings and is never a
//! source of a value quoted as proved.

pub mod crt;
pub mod driver;
pub mod interval;
pub mod prime;

pub use crt::{crt_pair, rational_reconstruct, symmetric_lift};
pub use driver::{lift_vector, Certainty, Lifted};
pub use interval::Interval;
pub use prime::{rational_mod_p, PRIMES_31};
