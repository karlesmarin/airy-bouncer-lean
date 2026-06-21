import Lake
open Lake DSL

package «airy-bouncer-lean» where
  leanOptions := #[
    ⟨`pp.unicode.fun, true⟩,
    ⟨`autoImplicit, false⟩,
    ⟨`relaxedAutoImplicit, false⟩
  ]

-- Pinned to the exact Mathlib revision the development was built against
-- (Lean toolchain: see `lean-toolchain`). Run `lake exe cache get` before `lake build`.
require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "701fb6e9c3b9285968b375d19886bfc5ca134840"

@[default_target]
lean_lib «Airy» where
  -- The formal recurrence and the Airy equation at the level of formal power series.

@[default_target]
lean_lib «AiryReal» where
  -- Real-analytic development: entire, the functional ODE, oscillation, the positive axis,
  -- the recessive (decaying) construction, and the quantum-bouncer spectrum.
