import Mathlib

open scoped BigOperators InnerProductSpace
open Finset Module

universe u

structure BerezaNonminimalMeasurement {n : ℕ} {H : Type u}
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (S : Set H) (ψ : Fin n → H) (c : Fin n → ℝ) : Prop where
  compact : IsCompact S
  convex : Convex ℝ S
  zero_interior : (0 : H) ∈ interior S
  dual : ∀ i x, x ∈ S → -1 ≤ ⟪ψ i, x⟫_ℝ
  positive : ∀ i, 0 < c i
  normalized : ∑ i, c i = 1
  closure : ∑ i, c i • ψ i = 0

def BerezaNonminimalStrictSTight {n : ℕ} {H : Type u}
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] (ψ : Fin n → H) : Prop :=
  ∃ (s : Fin n → ℝ) (A : ℝ), (∀ i, 0 < s i) ∧ 0 < A ∧
    ∀ x : H, (∑ i, (s i ^ 2 * ⟪x, ψ i⟫_ℝ) • ψ i) = A • x

structure BerezaNonminimalSimplexLift {n : ℕ} {H : Type u}
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] [FiniteDimensional ℝ H]
    (ψ : Fin n → H) (c : Fin n → ℝ) where
  E : Type
  [normed : NormedAddCommGroup E]
  [innerProduct : InnerProductSpace ℝ E]
  [finiteDimensional : FiniteDimensional ℝ E]
  dimension : finrank ℝ E = Fintype.card (Fin n) - 1
  R : Fin n → E
  independent : AffineIndependent ℝ R
  p : Fin n → ℝ
  barycentric : (∀ i, 0 < p i) ∧ (∑ i, p i) = 1 ∧ (∑ i, p i • R i) = 0
  origin_interior : (0 : E) ∈ interior (convexHull ℝ (Set.range R))
  gram : ∃ σ : ℝ, 0 < σ ∧ ∀ i j,
    ⟪R i, R j⟫_ℝ = σ * ((if i = j then (p i)⁻¹ else 0) - 1)
  orthocentre : ∀ i, R i ∈ (vectorSpan ℝ (R '' {j | j ≠ i}))ᗮ
  acute : ∀ i j k, i ≠ j → i ≠ k → j ≠ k →
    InnerProductGeometry.angle (R i - R k) (R j - R k) ∈ Set.Ioo 0 (Real.pi / 2)
  Q : E →ₗ[ℝ] H
  coisometry : ∀ x, Q (Q.adjoint x) = x
  adjoint_isometry : Isometry Q.adjoint
  projection : Q.adjoint.comp Q = (LinearMap.range Q.adjoint).starProjection.toLinearMap
  image : ∀ i, Q (R i) = (c i / p i) • ψ i

def wishpool_target_prop : Prop :=
  ∀ (H : Type u) [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [FiniteDimensional ℝ H] (n : ℕ) (S : Set H) (ψ : Fin n → H) (c : Fin n → ℝ),
    BerezaNonminimalMeasurement S ψ c →
    Submodule.span ℝ (Set.range ψ) = ⊤ →
    finrank ℝ H + 1 < n →
    (BerezaNonminimalStrictSTight ψ ↔ Nonempty (BerezaNonminimalSimplexLift ψ c))
