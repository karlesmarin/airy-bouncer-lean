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

## References — the two worlds this joins

This development sits on a bridge. On one side is the **mathematics** of the Airy function; on the
other, a **real experiment** with falling neutrons. The Lean proof is the girder between them: it
certifies that the heights a gravitationally bound neutron may occupy are exactly the (negatives of the)
zeros of Airy. So a fact proved about a power series *inside the kernel* is the same fact a spectrometer
measures *in the lab* — the theorem and the apparatus resolve one and the same discrete spectrum, which
this development proves to be infinite.

**The mathematics (theory).**
- O. Vallée & M. Soares, *Airy Functions and Applications to Physics*, 2nd ed., Imperial College Press /
  World Scientific (2010). DOI [10.1142/p709](https://doi.org/10.1142/p709). — the standard reference on
  the Airy function and its appearances across physics.

**The physics (experiment).**
- V. V. Nesvizhevsky *et al.*, *Quantum states of neutrons in the Earth's gravitational field*, Nature
  **415**, 297 (2002). DOI [10.1038/415297a](https://doi.org/10.1038/415297a). — the first observation
  of gravitationally bound quantum states of the neutron (GRANIT).
- T. Jenke *et al.*, *Realization of a gravity-resonance-spectroscopy technique*, Nature Physics **7**,
  468 (2011). DOI [10.1038/nphys1970](https://doi.org/10.1038/nphys1970). — **qBounce**: driving
  transitions between those gravitational levels.

The bouncer theorem in `AiryReal.lean` is the meeting point: what these experiments measure as the rungs
of a neutron's ladder, the kernel here proves to be the zero set of an entire function — and proves that
there are infinitely many of them.

## License & citation

Code: Apache-2.0. Paper PDFs: CC-BY-4.0. See `CITATION.cff`.

A large language model was used as a coding assistant; every statement was independently checked by the
Lean kernel, and all mathematical decisions and claims are the author's.
