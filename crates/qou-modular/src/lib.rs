#![forbid(unsafe_code)]
#![warn(missing_docs)]
//! # `qou-modular`
//!
//! Residues modulo 31-bit primes, Chinese remaindering, rational reconstruction,
//! and the multi-modular driver for the "GPU proposes, exact CPU path checks"
//! rule of the GPU engine design (issue #11112, PR #11101 §10.1).
//!
//! Everything here is integer arithmetic; there is no floating point. The
//! [`interval`] module rounds outward, exists only for on-screen readings and is
//! never a source of a value quoted as proved.

pub mod batch;
pub mod crt;
pub mod driver;
pub mod interval;
pub mod laurent;
pub mod prime;
pub mod prime_gen;

pub use batch::ResidueBatch;
pub use crt::{crt_pair, rational_reconstruct, symmetric_lift};
pub use driver::{lift_vector, Certainty, Lifted};
pub use interval::Interval;
pub use laurent::{lift_laurent, LiftedLaurent};
pub use prime::{rational_mod_p, PRIMES_31};
pub use prime_gen::{is_prime_31, primes_31, PrimesDown};
