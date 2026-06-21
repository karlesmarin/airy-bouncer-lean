# The Airy function and the quantum bouncer, machine-checked in Lean 4

A `sorry`-free Lean 4 development of the Airy function from a three-line recurrence to the
quantum-bouncer spectrum. All headline theorems depend only on the three standard axioms of classical
Lean/Mathlib (`propext`, `Classical.choice`, `Quot.sound`); none uses `sorryAx`.

> Companion paper: **"How a Falling Particle Counts Its Floors: the Airy function as a verified entire
> solution of y″=xy, its oscillation, and the quantum-bouncer spectrum, machine-checked in Lean 4"**
> (Carles Marín, 2026).
> Paper PDFs: `airy-bouncer-lean.pdf` (EN), `…-es.pdf` (ES).
> Zenodo: **DOI [10.5281/zenodo.20787671](https://doi.org/10.5281/zenodo.20787671)** (draft; resolves on publication).

## What is verified

Starting from the recurrence c_{k+3} = c_k/((k+2)(k+3)), c₂ = 0:

- the generated power series is **entire** (radius of convergence ∞), with sum F : ℝ → ℝ;
- F satisfies the **Airy ODE** F″(x) = x·F(x) *as functions* on all of ℝ;
- on the negative axis F **oscillates** — infinitely many zeros — via a Sturm comparison with a sine,
  built from scratch on Rolle / the intermediate value theorem (Mathlib has no Sturm–Liouville theory);
- on the positive axis the dominant solutions **escape**; the **recessive** (decaying) solution is
  *constructed* by reduction of order, Ai_rec(x) = f(x)·∫ₓ^∞ f(t)⁻² dt, with no DLMF asymptotics, and
  extended to an entire Airy function;
- the **quantum bouncer** (a neutron above a mirror in gravity — GRANIT / qBounce) has its energy
  spectrum at the (negatives of the) Airy zeros, with **infinitely many** levels.

Files: `Airy.lean` (the formal recurrence and the power-series equation) and `AiryReal.lean` (the
real-analytic development: entire, the functional ODE, oscillation, the positive axis, the recessive
construction, the bouncer).

## Build

```sh
# Lean toolchain is pinned in lean-toolchain (leanprover/lean4:v4.30.0-rc2)
lake exe cache get      # fetch the matching Mathlib oleans
lake build              # builds Airy and AiryReal
```

`AiryReal.lean` ends with `#print axioms` for the headline theorems — including the recessive
construction — each reporting `[propext, Classical.choice, Quot.sound]`.

## Independent cross-checks

The numerical facts (the recurrence against the classical Airy series, y″=xy on truncations, the zeros,
the DLMF asymptotic match, the neutron energy levels) were cross-checked in `mpmath` / SageMath
(`validate_airy.sage`) before and after they were proved. Run via
`docker run --rm -v "$PWD:/work" sagemath/sagemath sage /work/validate_airy.sage`.

## License & citation

Code: Apache-2.0. Paper PDFs: CC-BY-4.0. See `CITATION.cff`.

A large language model was used as a coding assistant; every statement was independently checked by the
Lean kernel, and all mathematical decisions and claims are the author's.
