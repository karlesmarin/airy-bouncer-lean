# The Airy Function and the Quantum Bouncer — in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.20787671.svg)](https://doi.org/10.5281/zenodo.20787671)

A machine-checked formalization in **Lean 4 / Mathlib** of the **Airy function** — from a three-line
recurrence to the **quantum-bouncer spectrum**. Every headline result is **`sorry`-free**: `#print
axioms` reports only `propext`, `Classical.choice`, `Quot.sound`.

To the best of our knowledge (a focused search of the Lean/Mathlib, Isabelle/HOL **Archive of Formal
Proofs**, and Coq/Rocq ecosystems, June 2026) this is the **first machine-checked development of the Airy
function — or of the quantum-bouncer spectrum — in any interactive theorem prover**.

## The headline

> **Take the recurrence `c_{k+3} = c_k/((k+2)(k+3))`, `c₂ = 0`.** Its power series is the Airy function:
> *entire*, a genuine solution of `y'' = x·y` *as functions* on all of ℝ, *oscillating* on the negative
> axis, and *decaying* (recessively) on the positive — and its negative zeros are exactly the heights a
> gravitationally bound neutron is allowed to occupy.

| Lean name | Statement |
|---|---|
| `airyFun_entire` | the power series sums to an **entire** function `ℝ → ℝ` (radius `∞`) |
| `airyFun_unbounded_zeros` | it has zeros unbounded below — hence **infinitely many** (oscillation) |
| `sturm_unbounded_zeros` | the Sturm comparison, built from Rolle / IVT (Mathlib has no Sturm–Liouville) |
| `exists_recessive_solution` | the **decaying** solution `Ai_rec = f·∫ₓ^∞ f⁻²`, by reduction of order — no DLMF asymptotics |
| `exists_entire_recessive` | …extended to an **entire** Airy function (via Wronskian constancy, dodging ODE uniqueness) |
| `bouncer_levels_infinite` | the **quantum bouncer** has infinitely many gravitational energy levels |

The recessive construction crosses the usual "analytic wall" elementarily: reduction of order, a
convexity tangent bound, and half-line improper-integral FTC give the bound state directly, with no
recourse to the DLMF §9.7 asymptotics.

## The paper

**How a Falling Particle Counts Its Floors: the Airy function as a verified entire solution of
`y''=xy`, its oscillation, and the quantum-bouncer spectrum, machine-checked in Lean 4** — English
([`airy-bouncer-lean.pdf`](airy-bouncer-lean.pdf)) and Spanish
([`airy-bouncer-lean-es.pdf`](airy-bouncer-lean-es.pdf)). DOI `10.5281/zenodo.20787671`.

## What this is, and what it is not

The mathematics is **classical**; the contribution is the **formalization**, and in particular three
techniques that each work *around a gap in Mathlib*: a Sturm oscillation built from first principles
(no Sturm–Liouville library), a recessive solution without imported special-function asymptotics
(reduction of order + half-line FTC), and an entire extension by Wronskian constancy (no Gronwall /
`ℝ²` uniqueness). "First in a proof assistant" is a **focused search result, not a theorem**; pointers
to anything missed are welcome.

## Independent cross-checks

The numerical facts (the recurrence against the classical Airy series, `y''=xy` on truncations, the
zeros, the DLMF asymptotic match, the neutron energy levels) were cross-checked in `mpmath` / SageMath
([`validate_airy.sage`](validate_airy.sage)) before and after they were proved.

## Building

Requires [`elan`](https://github.com/leanprover/elan). The toolchain is pinned in `lean-toolchain`
(`leanprover/lean4:v4.30.0-rc2`); Mathlib is pinned in `lakefile.lean` (rev `701fb6e9c3`).

```bash
lake exe cache get      # prebuilt Mathlib oleans (recommended)
lake build Airy AiryReal
```

Verify the axiom footprint:

```lean
import AiryReal
#print axioms exists_entire_recessive   -- propext, Classical.choice, Quot.sound
```

`Airy.lean` (the formal recurrence and the power-series equation) and `AiryReal.lean` (the real-analytic
development) are self-contained.

## References — the two worlds this joins

This development sits on a bridge. On one side is the **mathematics** of the Airy function; on the
other, a **real experiment** with falling neutrons. The Lean proof is the girder between them: it
certifies that the heights a gravitationally bound neutron may occupy are exactly the (negatives of the)
zeros of Airy. So a fact proved about a power series *inside the kernel* is the same fact a spectrometer
measures *in the lab* — the theorem and the apparatus resolve one and the same discrete spectrum, which
this development proves to be infinite.

- **The mathematics (theory).** O. Vallée & M. Soares, *Airy Functions and Applications to Physics*, 2nd
  ed., Imperial College Press / World Scientific (2010),
  [10.1142/p709](https://doi.org/10.1142/p709) — the standard reference on the Airy function across
  physics.
- **The physics (experiment).** V. V. Nesvizhevsky *et al.*, *Quantum states of neutrons in the Earth's
  gravitational field*, Nature **415** (2002) 297, [10.1038/415297a](https://doi.org/10.1038/415297a) —
  the first observation of gravitationally bound quantum states of the neutron (GRANIT); T. Jenke *et
  al.*, *Realization of a gravity-resonance-spectroscopy technique*, Nature Physics **7** (2011) 468,
  [10.1038/nphys1970](https://doi.org/10.1038/nphys1970) — **qBounce**: driving transitions between
  those gravitational levels.

The `bouncer_levels_infinite` theorem is the meeting point: what these experiments measure as the rungs
of a neutron's ladder, the kernel here proves to be the zero set of an entire function — and proves
there are infinitely many of them.

## Citing

```bibtex
@misc{Marin2026AiryBouncerLean,
  author = {Mar\'in, Carles},
  title  = {How a Falling Particle Counts Its Floors: the Airy Function as a Verified Entire Solution of y''=xy, its Oscillation, and the Quantum-Bouncer Spectrum, Machine-Checked in Lean 4},
  year   = {2026},
  doi    = {10.5281/zenodo.20787671},
  note   = {\url{https://github.com/karlesmarin/airy-bouncer-lean}}
}
```

## Author and license

**Carles Marín** (independent researcher, `karlesmarin@gmail.com`). A large language model was used as a
coding assistant; every statement was independently verified by the Lean kernel, and all mathematics and
claims are the author's responsibility.

Licensed under the **Apache License 2.0** — see [`LICENSE`](LICENSE).
