/- Airy.lean — the Airy function in Lean (first-in-ITP target): the recurrence and the power-series ODE.

   Author: Carles Marín  <karlesmarin@gmail.com>   (with Claude, Anthropic, as assistant)

   Motivation: the quantum bouncer
   H = −(ℏ²/2m)∂² + mgx on [0,∞), ψ(0)=0 → energies = zeros of Ai = neutron gravitational levels (qBounce).

   y'' = x y.  Power-series solution y=Σ cₖ xᵏ ⟹ (k+2)(k+1)c_{k+2} = c_{k-1}, c₂=0.
   ⟹ recurrence  c_{k+3} = cₖ / ((k+2)(k+3)),  with c₀,c₁ free (two independent entire solutions).

   Stage-0 = computable coefficients over ℚ, sanity-checked vs the known Airy series. NO proofs yet. -/
import Mathlib

namespace Airy

/-- Power-series coefficients of a solution of y''=xy with y(0)=c0, y'(0)=c1. -/
def coeff (c0 c1 : ℚ) : Nat → ℚ
  | 0       => c0
  | 1       => c1
  | 2       => 0
  | (k + 3) => coeff c0 c1 k / (((k : ℚ) + 2) * ((k : ℚ) + 3))

/-- First entire solution f:  f(0)=1, f'(0)=0.  f = 1 + x³/6 + x⁶/180 + x⁹/12960 + ⋯ -/
def f (k : Nat) : ℚ := coeff 1 0 k
/-- Second entire solution g:  g(0)=0, g'(0)=1.  g = x + x⁴/12 + x⁷/504 + ⋯ -/
def g (k : Nat) : ℚ := coeff 0 1 k

end Airy

open Airy
-- sanity: must match the classical Airy power series
#eval (List.range 13).map f   -- [1,0,0, 1/6,0,0, 1/180,0,0, 1/12960,0,0, ...]
#eval (List.range 13).map g   -- [0,1,0, 0,1/12,0, 0,1/504,0, 0,1/45360,0, ...]
-- recurrence spot-check: f₉ = f₆/(8·9) = (1/180)/72 = 1/12960
#eval f 9
#eval g 7

/- ── M1 (formal core) DONE 2026-06-20 : the Airy ODE y''=xy, verified at the PowerSeries level ──
   The defining recurrence IS the equation y''=xy in coefficient form; we prove the operator identity
   `d²/dX² (y) = X · y` in `ℚ⟦X⟧` for every solution, sorry-free. (The real-analytic upgrade — F:ℝ→ℝ
   entire with F''=x·F — is M1b, the convergence layer, still open.) -/
namespace Airy
open PowerSeries

/-- Definitional base case: `c₂ = 0`. -/
theorem coeff_two (c0 c1 : ℚ) : Airy.coeff c0 c1 2 = 0 := rfl

/-- Definitional recurrence: `c_{k+3} = c_k / ((k+2)(k+3))`. -/
theorem coeff_succ3 (c0 c1 : ℚ) (k : ℕ) :
    Airy.coeff c0 c1 (k + 3) = Airy.coeff c0 c1 k / (((k : ℚ) + 2) * ((k : ℚ) + 3)) := rfl

/-- The two entire solutions of `y''=xy`, as power series over ℚ. -/
noncomputable def Fps : ℚ⟦X⟧ := mk (Airy.coeff 1 0)
noncomputable def Gps : ℚ⟦X⟧ := mk (Airy.coeff 0 1)

/-- **The Airy equation `y'' = x·y`, verified at the power-series level**, for the solution with
`y(0)=c0`, `y'(0)=c1`. (First-in-ITP for the Airy ODE.) -/
theorem coeff_airy_ode (c0 c1 : ℚ) :
    d⁄dX ℚ (d⁄dX ℚ (mk (Airy.coeff c0 c1))) = X * mk (Airy.coeff c0 c1) := by
  ext n
  rw [coeff_derivative, coeff_derivative, coeff_mk]
  rcases n with _ | m
  · simp [coeff_two, coeff_zero_X_mul]
  · have h2 : ((m : ℚ) + 2) ≠ 0 := by positivity
    have h3 : ((m : ℚ) + 3) ≠ 0 := by positivity
    rw [coeff_succ_X_mul, coeff_mk, show m + 1 + 1 + 1 = m + 3 from rfl, coeff_succ3]
    push_cast
    field_simp
    ring

theorem Fps_airy : d⁄dX ℚ (d⁄dX ℚ Fps) = X * Fps := coeff_airy_ode 1 0
theorem Gps_airy : d⁄dX ℚ (d⁄dX ℚ Gps) = X * Gps := coeff_airy_ode 0 1

end Airy

/- ── Milestones ──
   M0  [done]  coeffs defined + ℚ-verified vs known series.
   M1  [done 2026-06-20]  the ODE y''=xy as a PowerSeries identity (`coeff_airy_ode`, sorry-free).
   M1b [done 2026-06-21, see AiryReal.lean] real F:ℝ→ℝ := (ofScalars ℝ coeffR).sum, sorry-free:
       M1b-core  ENTIRE (radius=∞): coeff bound |aₙ|≤M/⌊n/3⌋! ⟹ ∑|aₙ|rⁿ≤(1+r+r²)e^{r³} (airyFun_entire).
       M1b-ODE   (deriv^[2]) F x = x·F x as a real functional identity (airyFun_ode): term-by-term
                 differentiation (deriv_ofScalarsSum) + recurrence reindex (coeffR2_succ).
   M2  [done 2026-06-21, see AiryReal.lean] oscillation: airyFun_unbounded_zeros — every solution
       has zeros unbounded below (∀M ∃x<M, F x=0), infinitely many heading to −∞. Sturm comparison
       with sin(√c(x−a)) via Wronskian + IVT sign-constancy, from scratch (no Sturm–Liouville in Mathlib).
   M3  [partial, done 2026-06-21] x>0 behaviour: airyFun_not_decaying — a solution positive with
       slope≥0 at x0>0 stays positive & non-decreasing on [x0,∞), so does NOT decay (dominant
       solutions). The recessive Ai (the decaying one) needs DLMF asymptotics — the analytic wall, deferred.
   M4  [done 2026-06-21, see AiryReal.lean] quantum bouncer: ψ(x)=F(αx−β) solves ψ''=α²(αx−β)ψ
       (bouncer_ode), Dirichlet ψ(0)=0 ⟺ Ai(−β)=0 (bouncer_bc), and infinitely many energy levels
       bouncer_levels_infinite (∀B ∃β>B Ai(−β)=0), = negatives of Airy zeros, from M2. -/

/- ── Literature (spec + payoff) ──
   Airy (spec): DLMF Ch.9 (dlmf.nist.gov/9): §9.2 ODE, §9.7 asymptotics (M2 wall), §9.9 zeros aₖ<0,
     aₖ≈−[3π(4k−1)/8]^{2/3}. Abramowitz–Stegun Ch.10. Olver, Asymptotics & Special Functions (1974).
     Vallée–Soares, Airy Functions and Applications to Physics (2010).
   Quantum bouncer: Gibbs, Am.J.Phys. 43 (1975) 25 (Ai(−Eₙ′)=0); Gea-Banacloche, Am.J.Phys. 67 (1999) 776.
   Neutron states (intrigue): Nesvizhevsky et al., Nature 415 (2002) 297; Jenke–Geltenbort–Lemmel–Abele,
     Nature Physics 7 (2011) 468 (qBounce GRS); GRANIT, arXiv:2205.11130 (2022).
   Oscillation/zeros (M2): Sturm comparison (Coddington–Levinson); Mathlib Rolle/MVT + our Sturm.lean.
   Formalization status: Airy/Bessel ABSENT from Mathlib/AFP/Coq (checked 2026-06-17). DLMF = de-facto spec. -/
